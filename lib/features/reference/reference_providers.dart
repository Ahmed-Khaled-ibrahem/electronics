import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/localization/locale_provider.dart';
import '../../core/storage/preferences_provider.dart';
import 'data/reference_repository.dart';
import 'models/ref_block.dart';
import 'models/ref_item_meta.dart';
import 'models/reference_index.dart';

final referenceRepositoryProvider = Provider((ref) => ReferenceRepository());

/// Folders + item metadata. Loaded once and kept for the app's lifetime
/// (it's small); language changes don't reload it (texts carry every language).
final referenceIndexProvider = FutureProvider<ReferenceIndex>(
  (ref) => ref.watch(referenceRepositoryProvider).loadIndex(),
);

/// The parsed article for an item in the current language.
final referenceItemProvider = FutureProvider.autoDispose
    .family<List<RefBlock>, String>((ref, id) async {
      // The repository learns the file paths while loading the index.
      await ref.watch(referenceIndexProvider.future);
      final lang = ref.watch(localeProvider).languageCode;
      return ref.read(referenceRepositoryProvider).loadItem(id, lang);
    });

/// Current text in the reference search field.
final referenceQueryProvider = NotifierProvider<ReferenceQuery, String>(
  ReferenceQuery.new,
);

class ReferenceQuery extends Notifier<String> {
  @override
  String build() => '';

  void set(String query) => state = query;
}

/// Items matching the search query across every folder (empty when no query).
final referenceSearchProvider = Provider.autoDispose<List<RefItemMeta>>((ref) {
  final query = ref.watch(referenceQueryProvider).trim();
  final index = ref.watch(referenceIndexProvider).value;
  if (query.isEmpty || index == null) return const [];
  final lang = ref.watch(localeProvider).languageCode;
  final folderOrder = {for (final f in index.folders) f.id: f.order};
  return index.items.values.where((i) => i.matches(query, lang)).toList()..sort(
    (a, b) => (folderOrder[a.folder] ?? 0) != (folderOrder[b.folder] ?? 0)
        ? (folderOrder[a.folder] ?? 0).compareTo(folderOrder[b.folder] ?? 0)
        : a.order.compareTo(b.order),
  );
});

/// Favorite item ids, persisted. Newest first.
final referenceFavoritesProvider =
    NotifierProvider<ReferenceFavorites, List<String>>(ReferenceFavorites.new);

class ReferenceFavorites extends Notifier<List<String>> {
  static const _key = PrefsKeys.referenceFavorites;

  @override
  List<String> build() =>
      ref.read(sharedPreferencesProvider).getStringList(_key) ?? const [];

  bool contains(String id) => state.contains(id);

  Future<void> toggle(String id) async {
    state = state.contains(id)
        ? [...state.where((e) => e != id)]
        : [id, ...state];
    await ref.read(sharedPreferencesProvider).setStringList(_key, state);
  }
}
