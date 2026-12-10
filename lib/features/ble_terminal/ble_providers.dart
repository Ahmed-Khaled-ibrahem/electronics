import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/ble/ble_providers.dart';
import '../../core/ble/ble_uart_link.dart';
import '../../core/ble/models/uart_channel.dart';
import '../../core/localization/generated/app_localizations.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/terminal/models/terminal_status.dart';
import '../../core/terminal/terminal_log.dart';
import 'models/ble_session_state.dart';

/// One terminal connection to one device, keyed by device id. Connects when
/// first read and disconnects when the terminal screen is closed.
final bleSessionProvider = NotifierProvider.autoDispose
    .family<BleSessionNotifier, BleSessionState, String>(
      BleSessionNotifier.new,
    );

class BleSessionNotifier extends Notifier<BleSessionState> {
  BleSessionNotifier(this.deviceId);

  final String deviceId;

  /// Display name, set by the screen; used in status lines.
  String name = '';

  late final TerminalLog _log;
  late final BleUartLink _link;
  bool _connecting = false;

  AppLocalizations get _l10n =>
      lookupAppLocalizations(ref.read(localeProvider));

  @override
  BleSessionState build() {
    _log = TerminalLog(
      onChanged: (messages) {
        if (ref.mounted) state = state.copyWith(messages: messages);
      },
    );
    _link = BleUartLink(deviceId, onBytes: _log.addReceived, onLost: _onLost);
    ref.onDispose(() {
      _log.dispose();
      _link.dispose();
    });
    Future(connect);
    return const BleSessionState();
  }

  Future<void> connect() async {
    if (!ref.mounted || _connecting) return;
    _connecting = true;
    state = state.copyWith(status: TerminalStatus.connecting);
    try {
      final channel = await _link.connect(preferred: state.channel);
      if (!ref.mounted) return;
      state = state.copyWith(
        status: TerminalStatus.connected,
        services: _link.services,
        mtu: _link.mtu,
      );
      _log.addInfo(_l10n.connectedTo(name));
      if (channel == null) {
        _log.addError(_l10n.noUartFound);
      } else {
        await setChannel(channel);
      }
    } on Object catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(status: TerminalStatus.failed);
      _log.addError(_l10n.connectFailed(describeBleError(e)));
    } finally {
      _connecting = false;
    }
  }

  Future<void> disconnect() async {
    await _link.disconnect();
    if (!ref.mounted) return;
    state = state.copyWith(status: TerminalStatus.disconnected);
    _log.addInfo(_l10n.disconnectedFrom(name));
  }

  /// Switches to [channel] (auto-detected or picked by the user).
  Future<void> setChannel(UartChannel channel) async {
    state = state.copyWith(channel: () => channel);
    try {
      await _link.setChannel(channel);
      _log.addInfo(
        _l10n.channelInfo(channel.profile ?? _l10n.customChannel, state.mtu),
      );
    } on Object catch (e) {
      if (ref.mounted) _log.addError(describeBleError(e));
    }
  }

  /// Writes [bytes], split into MTU-sized packets. Returns true on success.
  Future<bool> send(List<int> bytes) async {
    if (!state.canSend) return false;
    try {
      await _link.write(bytes);
      _log.addSent(bytes);
      return true;
    } on Object catch (e) {
      if (ref.mounted) _log.addError(_l10n.sendFailed(describeBleError(e)));
      return false;
    }
  }

  void clear() => _log.clear();

  void _onLost() {
    if (!ref.mounted || !state.status.isConnected) return;
    state = state.copyWith(status: TerminalStatus.disconnected);
    _log.addError(_l10n.connectionLost);
  }
}
