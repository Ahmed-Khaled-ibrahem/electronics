import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../storage/preferences_provider.dart';
import 'models/terminal_settings.dart';

/// Settings of one terminal, keyed by an id such as `ble` or `classic`, so
/// each terminal remembers its own line ending and display mode.
final terminalSettingsProvider =
    NotifierProvider.family<TerminalSettingsNotifier, TerminalSettings, String>(
      TerminalSettingsNotifier.new,
    );

class TerminalSettingsNotifier extends Notifier<TerminalSettings> {
  TerminalSettingsNotifier(this.terminalId);

  final String terminalId;

  String get _key => '${PrefsKeys.terminalSettings}_$terminalId';

  @override
  TerminalSettings build() => TerminalSettings.decode(
    ref.read(sharedPreferencesProvider).getString(_key),
  );

  void update(TerminalSettings Function(TerminalSettings s) change) {
    state = change(state);
    ref.read(sharedPreferencesProvider).setString(_key, state.encode());
  }
}
