// Plain Dart (no Flutter): also used by tool/build_content_index.dart.

/// Version of `assets/reference/index.json`. Bump it when the entry shape
/// changes; the app ignores an index with another version.
const contentIndexVersion = 1;

/// Merges one item's frontmatter, per language, into its index entry:
///
/// ```json
/// {"langs": ["ar", "en"], "folder": "sensors", "order": 4,
///  "tags": ["..."], "image": "images/parts/x.jpg",
///  "title": {"en": "...", "ar": "..."}, "summary": {"en": "...", "ar": "..."}}
/// ```
///
/// Each language file only needs its own title/summary; the shared fields
/// (folder, order, tags, image) come from the English file, or from the
/// first language when there is no English one. Returns null when the item
/// has no folder.
Map<String, Object?>? buildItemEntry(
  Map<String, Map<dynamic, dynamic>> byLang,
) {
  final langs = byLang.keys.toList()..sort();
  if (langs.isEmpty) return null;
  final shared = byLang['en'] ?? byLang[langs.first]!;
  if (shared['folder'] == null) return null;

  Map<String, String> localized(String key) => {
    for (final lang in langs)
      if (byLang[lang]![key] != null) lang: '${byLang[lang]![key]}',
  };

  final image = shared['image'];
  return {
    'langs': langs,
    'folder': '${shared['folder']}',
    'order': (shared['order'] as num?)?.toInt() ?? 999,
    'tags': [for (final t in (shared['tags'] as List?) ?? const []) '$t'],
    if (image != null) 'image': '$image',
    'title': localized('title'),
    'summary': localized('summary'),
  };
}
