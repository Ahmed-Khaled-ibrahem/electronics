import 'dart:convert';

/// Bytes appended to every sent message.
enum LineEnding {
  none(''),
  lf('\n'),
  cr('\r'),
  crlf('\r\n');

  const LineEnding(this.value);

  final String value;

  /// Short label shown in the composer (`LF`, `CR+LF`, …).
  String get label => switch (this) {
    none => '—',
    lf => 'LF',
    cr => 'CR',
    crlf => 'CR+LF',
  };

  /// The escape sequence, shown next to the label in menus.
  String get escaped => switch (this) {
    none => '',
    lf => r'\n',
    cr => r'\r',
    crlf => r'\r\n',
  };
}

/// How message payloads are shown.
enum DisplayMode { text, hex }

/// Per-terminal preferences, persisted by `terminalSettingsProvider`.
class TerminalSettings {
  const TerminalSettings({
    this.lineEnding = LineEnding.lf,
    this.displayMode = DisplayMode.text,
    this.showTimestamps = false,
  });

  final LineEnding lineEnding;
  final DisplayMode displayMode;
  final bool showTimestamps;

  TerminalSettings copyWith({
    LineEnding? lineEnding,
    DisplayMode? displayMode,
    bool? showTimestamps,
  }) => TerminalSettings(
    lineEnding: lineEnding ?? this.lineEnding,
    displayMode: displayMode ?? this.displayMode,
    showTimestamps: showTimestamps ?? this.showTimestamps,
  );

  String encode() => jsonEncode({
    'lineEnding': lineEnding.name,
    'displayMode': displayMode.name,
    'showTimestamps': showTimestamps,
  });

  static TerminalSettings decode(String? raw) {
    if (raw == null) return const TerminalSettings();
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return TerminalSettings(
        lineEnding:
            LineEnding.values.asNameMap()[map['lineEnding']] ?? LineEnding.lf,
        displayMode:
            DisplayMode.values.asNameMap()[map['displayMode']] ??
            DisplayMode.text,
        showTimestamps: map['showTimestamps'] == true,
      );
    } on Object {
      return const TerminalSettings();
    }
  }
}
