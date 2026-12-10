import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:yaml/yaml.dart';

import '../models/localized_text.dart';
import '../models/ref_block.dart';
import '../models/ref_folder.dart';
import '../models/ref_item_meta.dart';
import '../models/reference_index.dart';
import 'block_parser.dart';
import 'frontmatter.dart';

/// Reads the reference library from bundled assets.
///
/// * folders come from `assets/reference/folders.yaml`;
/// * items are every `assets/reference/items/<id>.<lang>.md`, discovered via
///   the asset manifest, so adding a file needs no code or pubspec change.
class ReferenceRepository {
  ReferenceRepository([AssetBundle? bundle]) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const root = 'assets/reference';
  static const _itemsDir = '$root/items/';
  static final _itemFile = RegExp(r'^([\w-]+)\.([a-z]{2})\.md$');

  /// Item id → language code → asset path. Filled by [loadIndex].
  final Map<String, Map<String, String>> _files = {};

  Future<ReferenceIndex> loadIndex() async {
    final folderYaml = loadYaml(await _bundle.loadString('$root/folders.yaml'));
    final folders = [
      for (final (i, f) in ((folderYaml as List?) ?? const []).indexed)
        if (f is Map && f['id'] != null) RefFolder.fromYaml(f, i),
    ]..sort((a, b) => a.order.compareTo(b.order));

    final manifest = await AssetManifest.loadFromAssetBundle(_bundle);
    final assets = manifest.listAssets();
    final assetSet = assets.toSet();
    _files.clear();
    for (final path in assets) {
      if (!path.startsWith(_itemsDir)) continue;
      final match = _itemFile.firstMatch(path.substring(_itemsDir.length));
      if (match == null) continue;
      (_files[match.group(1)!] ??= {})[match.group(2)!] = path;
    }

    // Frontmatter is merged across languages so each file only needs to
    // carry its own title/summary; shared fields can live in the .en file.
    final items = <String, RefItemMeta>{};
    final folderIds = {for (final f in folders) f.id};
    await Future.wait([
      for (final MapEntry(key: id, value: langs) in _files.entries)
        _loadMeta(id, langs, assetSet).then((meta) {
          if (meta != null && folderIds.contains(meta.folder)) {
            items[id] = meta;
          }
        }),
    ]);
    return ReferenceIndex(folders: folders, items: items);
  }

  Future<RefItemMeta?> _loadMeta(
    String id,
    Map<String, String> langs,
    Set<String> assets,
  ) async {
    final titles = <String, String>{};
    final summaries = <String, String>{};
    final shared = <dynamic, dynamic>{};
    for (final MapEntry(key: lang, value: path) in langs.entries) {
      try {
        final meta = splitFrontmatter(await _bundle.loadString(path)).meta;
        if (lang == 'en' || shared.isEmpty) shared.addAll(meta);
        if (meta['title'] != null) titles[lang] = '${meta['title']}';
        if (meta['summary'] != null) summaries[lang] = '${meta['summary']}';
      } on Object catch (e) {
        debugPrint('Reference: skipping $path ($e)');
      }
    }
    if (shared['folder'] == null) return null;
    final image = shared['image'] as String?;
    return RefItemMeta(
      id: id,
      folder: '${shared['folder']}',
      order: (shared['order'] as num?)?.toInt() ?? 999,
      title: titles.isEmpty ? LocalizedText({'en': id}) : LocalizedText(titles),
      summary: LocalizedText(summaries),
      tags: [for (final t in (shared['tags'] as List?) ?? const []) '$t'],
      image: image,
      imageExists: image != null && assets.contains('$root/$image'),
    );
  }

  /// The parsed body of [id] in [languageCode], falling back to English.
  Future<List<RefBlock>> loadItem(String id, String languageCode) async {
    final langs = _files[id];
    final path = langs?[languageCode] ?? langs?['en'] ?? langs?.values.first;
    if (path == null) throw StateError('Unknown reference item "$id"');
    final body = splitFrontmatter(await _bundle.loadString(path)).body;
    // Small articles parse faster than an isolate hop.
    return body.length < 4000 ? parseBlocks(body) : compute(parseBlocks, body);
  }
}
