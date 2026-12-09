import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/localization/generated/app_localizations.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/terminal/models/terminal_status.dart';
import '../../core/terminal/terminal_log.dart';
import 'classic_bluetooth.dart';
import 'models/classic_overview.dart';
import 'models/classic_session_state.dart';

/// Adapter state + paired devices. Asks for the Bluetooth permission the
/// first time; invalidate it to refresh (after pairing or turning BT on).
final classicOverviewProvider = FutureProvider.autoDispose<ClassicOverview>((
  ref,
) async {
  var state = await ClassicBluetooth.state();
  if (state == ClassicState.unauthorized &&
      await ClassicBluetooth.requestPermission()) {
    state = await ClassicBluetooth.state();
  }
  final devices = state == ClassicState.on
      ? await ClassicBluetooth.bondedDevices()
      : const <Never>[];
  // Serial modules first, then by name (the native list is sorted by name).
  final sorted = [
    ...devices.where((d) => d.looksLikeSerialModule),
    ...devices.where((d) => !d.looksLikeSerialModule),
  ];
  return ClassicOverview(state: state, devices: sorted);
});

/// One SPP connection, keyed by MAC address. Connects when first read and
/// closes the socket when the terminal screen is closed.
final classicSessionProvider = NotifierProvider.autoDispose
    .family<ClassicSessionNotifier, ClassicSessionState, String>(
      ClassicSessionNotifier.new,
    );

class ClassicSessionNotifier extends Notifier<ClassicSessionState> {
  ClassicSessionNotifier(this.address);

  final String address;

  /// Display name, set by the screen; used in status lines.
  String name = '';

  late final TerminalLog _log;
  StreamSubscription<ClassicEvent>? _events;
  bool _connecting = false;

  AppLocalizations get _l10n =>
      lookupAppLocalizations(ref.read(localeProvider));

  @override
  ClassicSessionState build() {
    _log = TerminalLog(
      onChanged: (messages) {
        if (ref.mounted) state = state.copyWith(messages: messages);
      },
    );
    _events = ClassicBluetooth.events.listen(_onEvent);
    ref.onDispose(() {
      _log.dispose();
      _events?.cancel();
      ClassicBluetooth.disconnect().catchError((_) {});
    });
    Future(connect);
    return const ClassicSessionState();
  }

  Future<void> connect() async {
    if (!ref.mounted || _connecting) return;
    _connecting = true;
    state = state.copyWith(status: TerminalStatus.connecting);
    try {
      await ClassicBluetooth.connect(address);
      if (!ref.mounted) return;
      state = state.copyWith(status: TerminalStatus.connected);
      _log.addInfo(_l10n.connectedTo(name));
    } on Object catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(status: TerminalStatus.failed);
      _log.addError(_l10n.connectFailed(describeClassicError(e)));
    } finally {
      _connecting = false;
    }
  }

  Future<void> disconnect() async {
    await ClassicBluetooth.disconnect().catchError((_) {});
    if (!ref.mounted) return;
    state = state.copyWith(status: TerminalStatus.disconnected);
    _log.addInfo(_l10n.disconnectedFrom(name));
  }

  /// Writes [bytes] to the socket. Returns true on success.
  Future<bool> send(List<int> bytes) async {
    if (!state.status.isConnected) return false;
    try {
      await ClassicBluetooth.write(bytes);
      _log.addSent(bytes);
      return true;
    } on Object catch (e) {
      if (ref.mounted) _log.addError(_l10n.sendFailed(describeClassicError(e)));
      return false;
    }
  }

  void clear() => _log.clear();

  void _onEvent(ClassicEvent event) {
    if (!ref.mounted) return;
    switch (event) {
      case ClassicData(:final bytes):
        _log.addReceived(bytes);
      case ClassicDisconnected():
        if (!state.status.isConnected) return;
        state = state.copyWith(status: TerminalStatus.disconnected);
        _log.addError(_l10n.connectionLost);
    }
  }
}
