import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ble/ble_providers.dart';
import '../../core/ble/ble_uart_link.dart';
import '../../core/ble/models/uart_channel.dart';
import '../../core/constants/app_constants.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/storage/preferences_provider.dart';
import '../../core/terminal/models/terminal_status.dart';
import 'logic/gamepad_protocol.dart';
import 'models/gamepad_layout.dart';
import 'models/gamepad_session_state.dart';

/// The chosen pad layout, persisted across launches.
final gamepadLayoutProvider =
    NotifierProvider<GamepadLayoutNotifier, GamepadLayout>(
      GamepadLayoutNotifier.new,
    );

class GamepadLayoutNotifier extends Notifier<GamepadLayout> {
  @override
  GamepadLayout build() {
    final saved = ref
        .read(sharedPreferencesProvider)
        .getString(PrefsKeys.gamepadLayout);
    return GamepadLayout.values.asNameMap()[saved] ??
        GamepadLayout.joystickButtons;
  }

  Future<void> set(GamepadLayout layout) async {
    state = layout;
    await ref
        .read(sharedPreferencesProvider)
        .setString(PrefsKeys.gamepadLayout, layout.name);
  }
}

/// One gamepad connection, keyed by device id. Connects when the pad opens
/// and disconnects when it closes.
final gamepadSessionProvider = NotifierProvider.autoDispose
    .family<GamepadSessionNotifier, GamepadSessionState, String>(
      GamepadSessionNotifier.new,
    );

class GamepadSessionNotifier extends Notifier<GamepadSessionState> {
  GamepadSessionNotifier(this.deviceId);

  final String deviceId;

  /// Stick updates go out at most this often (per stick, latest value wins).
  static const _stickInterval = Duration(milliseconds: 50);

  late final BleUartLink _link;
  bool _connecting = false;

  /// Button events: never dropped, sent in order.
  final List<String> _buttons = [];

  /// Latest unsent line per stick: older positions are simply replaced.
  final Map<StickSide, String> _sticks = {};
  final Map<StickSide, String> _lastStickSent = {};
  DateTime _lastStickWrite = DateTime(0);
  Timer? _stickTimer;
  bool _writing = false;

  /// Incoming bytes until a full line arrives.
  final StringBuffer _rx = StringBuffer();

  AppLocalizations get _l10n =>
      lookupAppLocalizations(ref.read(localeProvider));

  @override
  GamepadSessionState build() {
    _link = BleUartLink(deviceId, onBytes: _onBytes, onLost: _onLost);
    ref.onDispose(() {
      _stickTimer?.cancel();
      _link.dispose();
    });
    Future(connect);
    return const GamepadSessionState();
  }

  Future<void> connect() async {
    if (!ref.mounted || _connecting) return;
    _connecting = true;
    state = state.copyWith(
      status: TerminalStatus.connecting,
      error: () => null,
    );
    try {
      final channel = await _link.connect(preferred: state.channel);
      if (!ref.mounted) return;
      state = state.copyWith(
        status: TerminalStatus.connected,
        services: _link.services,
      );
      if (channel == null) {
        state = state.copyWith(error: () => _l10n.noUartFound);
      } else {
        await setChannel(channel);
      }
    } on Object catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: TerminalStatus.failed,
        error: () => _l10n.connectFailed(describeBleError(e)),
      );
    } finally {
      _connecting = false;
    }
  }

  Future<void> disconnect() async {
    _resetQueue();
    await _link.disconnect();
    if (ref.mounted) {
      state = state.copyWith(status: TerminalStatus.disconnected);
    }
  }

  Future<void> setChannel(UartChannel channel) async {
    state = state.copyWith(channel: () => channel, error: () => null);
    try {
      await _link.setChannel(channel);
    } on Object catch (e) {
      if (ref.mounted) {
        state = state.copyWith(error: () => describeBleError(e));
      }
    }
  }

  // ------------------------------------------------------------- controls

  void button(GamepadButton b, {required bool pressed}) {
    if (!state.canSend) return;
    _buttons.add(GamepadProtocol.button(b, pressed: pressed));
    _pump();
  }

  /// [x] and [y] in −100…100. Repeated identical positions are skipped.
  void stick(StickSide side, int x, int y) {
    if (!state.canSend) return;
    final line = GamepadProtocol.stick(side, x, y);
    if (line == (_sticks[side] ?? _lastStickSent[side])) return;
    _sticks[side] = line;
    _pump();
  }

  /// Sends queued lines, one write at a time. Button lines go out at once;
  /// stick lines are batched in with them or wait for the stick interval.
  Future<void> _pump() async {
    if (_writing) return;
    _writing = true;
    try {
      while (ref.mounted && _link.isConnected) {
        final batch = StringBuffer()..writeAll(_buttons);
        _buttons.clear();
        if (_sticks.isNotEmpty) {
          final wait =
              _stickInterval - DateTime.now().difference(_lastStickWrite);
          if (wait <= Duration.zero) {
            batch.writeAll(_sticks.values);
            _lastStickSent.addAll(_sticks);
            _sticks.clear();
            _lastStickWrite = DateTime.now();
          } else if (batch.isEmpty) {
            _stickTimer ??= Timer(wait, () {
              _stickTimer = null;
              _pump();
            });
            break;
          }
        }
        if (batch.isEmpty) break;
        final text = batch.toString();
        await _link.write(utf8.encode(text));
        if (!ref.mounted) return;
        final lines = text.trimRight().split('\n');
        state = state.copyWith(lastSent: lines.last);
      }
    } on Object catch (e) {
      _resetQueue();
      if (ref.mounted) {
        state = state.copyWith(
          error: () => _l10n.sendFailed(describeBleError(e)),
        );
      }
    } finally {
      _writing = false;
    }
  }

  void _resetQueue() {
    _buttons.clear();
    _sticks.clear();
    _lastStickSent.clear();
    _stickTimer?.cancel();
    _stickTimer = null;
  }

  // ------------------------------------------------------------- incoming

  void _onBytes(Uint8List bytes) {
    _rx.write(utf8.decode(bytes, allowMalformed: true));
    final text = _rx.toString();
    final end = text.lastIndexOf('\n');
    if (end < 0) {
      // A device that never sends newlines: show it anyway, but cap it.
      if (text.length > 200) _rx.clear();
      return;
    }
    final lines = text
        .substring(0, end)
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty);
    _rx
      ..clear()
      ..write(text.substring(end + 1));
    if (lines.isNotEmpty && ref.mounted) {
      state = state.copyWith(lastReceived: lines.last);
    }
  }

  void _onLost() {
    _resetQueue();
    if (!ref.mounted || !state.status.isConnected) return;
    state = state.copyWith(
      status: TerminalStatus.disconnected,
      error: () => _l10n.connectionLost,
    );
  }
}
