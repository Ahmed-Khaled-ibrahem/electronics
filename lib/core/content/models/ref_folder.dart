import 'localized_text.dart';

/// A reference folder declared in `assets/reference/folders.yaml`.
class RefFolder {
  const RefFolder({
    required this.id,
    required this.icon,
    required this.order,
    required this.title,
    required this.description,
    this.section = sectionReference,
    this.credit = const LocalizedText({}),
  });

  /// Which home a folder appears on (`section:` in `folders.yaml`).
  static const sectionReference = 'reference';
  static const sectionLearn = 'learn';

  factory RefFolder.fromYaml(Map<dynamic, dynamic> map, int index) => RefFolder(
    id: '${map['id']}',
    icon: '${map['icon'] ?? 'folder'}',
    order: (map['order'] as num?)?.toInt() ?? index,
    title: LocalizedText.fromYaml(map['title']),
    description: LocalizedText.fromYaml(map['description']),
    section: '${map['section'] ?? sectionReference}',
    credit: LocalizedText.fromYaml(map['credit']),
  );

  final String id;

  /// Key into `refIcon` (see `widgets/ref_icons.dart`).
  final String icon;
  final int order;
  final LocalizedText title;
  final LocalizedText description;

  /// [sectionReference] or [sectionLearn].
  final String section;

  /// Attribution for adapted content, shown under the folder's items and
  /// at the end of each of its articles. Empty for original content.
  final LocalizedText credit;

  static final placeholders = [
    for (var i = 0; i < 6; i++)
      RefFolder(
        id: 'placeholder-$i',
        icon: 'folder',
        order: i,
        title: const LocalizedText({'en': 'Loading folder'}),
        description: const LocalizedText({'en': 'Loading the description'}),
      ),
  ];
}
