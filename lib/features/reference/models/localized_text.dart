/// A piece of content text in several languages, read from YAML as either a
/// plain string (same in every language) or a map `{en: ..., ar: ...}`.
class LocalizedText {
  const LocalizedText(this.values);

  factory LocalizedText.fromYaml(Object? value) => switch (value) {
    final Map<dynamic, dynamic> map => LocalizedText({
      for (final e in map.entries) '${e.key}': '${e.value}',
    }),
    null => const LocalizedText({}),
    _ => LocalizedText({'en': '$value'}),
  };

  final Map<String, String> values;

  /// The text for [languageCode], falling back to English, then to any value.
  String resolve(String languageCode) =>
      values[languageCode] ?? values['en'] ?? values.values.firstOrNull ?? '';

  bool get isEmpty => values.isEmpty;
}
