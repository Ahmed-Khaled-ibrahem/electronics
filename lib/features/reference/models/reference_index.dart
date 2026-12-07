import 'ref_folder.dart';
import 'ref_item_meta.dart';

/// Everything in the reference library except the article bodies.
class ReferenceIndex {
  const ReferenceIndex({required this.folders, required this.items});

  /// Folders sorted by `order`.
  final List<RefFolder> folders;

  /// Items keyed by id, each sorted by `order` within its folder.
  final Map<String, RefItemMeta> items;

  List<RefItemMeta> itemsIn(String folderId) =>
      items.values.where((i) => i.folder == folderId).toList()
        ..sort((a, b) => a.order.compareTo(b.order));

  int countIn(String folderId) =>
      items.values.where((i) => i.folder == folderId).length;

  RefFolder? folder(String id) => folders.where((f) => f.id == id).firstOrNull;

  static final placeholder = ReferenceIndex(
    folders: RefFolder.placeholders,
    items: {for (final i in RefItemMeta.placeholders) i.id: i},
  );
}
