import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../localization/locale_provider.dart';
import '../storage/preferences_provider.dart';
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

/// Current text in a section's search field (`RefFolder.sectionLearn` or
/// `RefFolder.sectionReference`), so each home screen searches separately.
final contentQueryProvider =
    NotifierProvider.family<ContentQuery, String, String>(ContentQuery.new);

class ContentQuery extends Notifier<String> {
  ContentQuery(this.section);

  final String section;

  @override
  String build() => '';

  void set(String query) => state = query;
}

/// Items of one section matching its search query (empty when no query).
final contentSearchProvider = Provider.autoDispose
    .family<List<RefItemMeta>, String>((ref, section) {
      final query = ref.watch(contentQueryProvider(section)).trim();
      final index = ref.watch(referenceIndexProvider).value;
      if (query.isEmpty || index == null) return const [];
      final lang = ref.watch(localeProvider).languageCode;
      final folderOrder = {
        for (final f in index.foldersIn(section)) f.id: f.order,
      };
      return index.items.values
          .where((i) => folderOrder.containsKey(i.folder))
          .where((i) => i.matches(query, lang))
          .toList()
        ..sort(
          (a, b) => folderOrder[a.folder] != folderOrder[b.folder]
              ? folderOrder[a.folder]!.compareTo(folderOrder[b.folder]!)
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
