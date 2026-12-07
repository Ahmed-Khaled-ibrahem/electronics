import 'localized_text.dart';

/// A reference folder declared in `assets/reference/folders.yaml`.
class RefFolder {
  const RefFolder({
    required this.id,
    required this.icon,
    required this.order,
    required this.title,
    required this.description,
  });

  factory RefFolder.fromYaml(Map<dynamic, dynamic> map, int index) => RefFolder(
    id: '${map['id']}',
    icon: '${map['icon'] ?? 'folder'}',
    order: (map['order'] as num?)?.toInt() ?? index,
    title: LocalizedText.fromYaml(map['title']),
    description: LocalizedText.fromYaml(map['description']),
  );

  final String id;

  /// Key into `refIcon` (see `widgets/ref_icons.dart`).
  final String icon;
  final int order;
  final LocalizedText title;
  final LocalizedText description;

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
