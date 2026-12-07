import 'localized_text.dart';

/// An item's frontmatter: everything needed for lists and search, without
/// the (larger) body. One item can have a file per language.
class RefItemMeta {
  const RefItemMeta({
    required this.id,
    required this.folder,
    required this.order,
    required this.title,
    required this.summary,
    required this.tags,
    this.image,
  });

  final String id;
  final String folder;
  final int order;
  final LocalizedText title;
  final LocalizedText summary;
  final List<String> tags;

  /// Optional image under `assets/reference/images/`, shown in lists.
  final String? image;

  bool matches(String query, String languageCode) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.resolve(languageCode).toLowerCase().contains(q) ||
        title.resolve('en').toLowerCase().contains(q) ||
        summary.resolve(languageCode).toLowerCase().contains(q) ||
        tags.any((t) => t.toLowerCase().contains(q));
  }

  static final placeholders = [
    for (var i = 0; i < 6; i++)
      RefItemMeta(
        id: 'placeholder-$i',
        folder: '',
        order: i,
        title: const LocalizedText({'en': 'Loading item'}),
        summary: const LocalizedText({'en': 'Loading a short summary line'}),
        tags: const ['tag', 'tag'],
      ),
  ];
}
