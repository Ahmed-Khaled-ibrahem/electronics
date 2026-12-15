import 'dart:convert';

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
import 'item_entry.dart';

/// Reads the reference library from bundled assets.
///
/// * folders come from `assets/reference/folders.yaml`;
/// * items are every `assets/reference/items/<id>.<lang>.md`, discovered via
///   the asset manifest, so adding a file needs no code or pubspec change;
/// * their frontmatter comes from `index.json` (built by
///   `tool/build_content_index.dart`), so the first open reads one file
///   instead of every article. Files the index doesn't cover are read
///   directly, so a stale index only costs speed, never content.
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

    final folderIds = {for (final f in folders) f.id};
    final prebuilt = await _loadPrebuiltIndex();
    final items = <String, RefItemMeta>{};
    final scanned = <String, Map<String, Object?>>{};

    await Future.wait([
      for (final MapEntry(key: id, value: langs) in _files.entries)
        () async {
          // Release: trust the prebuilt entry when it covers the same
          // language files. Debug always reads the files, so edits show up
          // at once, and checks the index against them below.
          var entry = kDebugMode ? null : prebuilt?[id];
          if (entry == null || !_sameLangs(entry, langs)) {
            entry = await _scanEntry(id, langs);
            if (entry != null) scanned[id] = entry;
          }
          if (entry == null) return;
          final meta = _metaFrom(id, entry, assetSet);
          if (meta != null && folderIds.contains(meta.folder)) {
            items[id] = meta;
          }
        }(),
    ]);

    if (kDebugMode) _warnIfStale(prebuilt, scanned);
    return ReferenceIndex(folders: folders, items: items);
  }

  /// `index.json` items, or null when it is missing, unreadable or of
  /// another version (then every file is read, as before).
  Future<Map<String, Map<String, Object?>>?> _loadPrebuiltIndex() async {
    try {
      final json = jsonDecode(await _bundle.loadString('$root/index.json'));
      if (json is! Map || json['version'] != contentIndexVersion) return null;
      return {
        for (final MapEntry(:key, :value) in (json['items'] as Map).entries)
          '$key': (value as Map).cast<String, Object?>(),
      };
    } on Object {
      return null;
    }
  }

  static bool _sameLangs(
    Map<String, Object?> entry,
    Map<String, String> langs,
  ) {
    final indexed = (entry['langs'] as List?) ?? const [];
    return indexed.length == langs.length && indexed.every(langs.containsKey);
  }

  /// Reads the frontmatter of every language file of [id].
  Future<Map<String, Object?>?> _scanEntry(
    String id,
    Map<String, String> langs,
  ) async {
    final byLang = <String, Map<dynamic, dynamic>>{};
    for (final MapEntry(key: lang, value: path) in langs.entries) {
      try {
        byLang[lang] = splitFrontmatter(await _bundle.loadString(path)).meta;
      } on Object catch (e) {
        debugPrint('Reference: skipping $path ($e)');
      }
    }
    return buildItemEntry(byLang);
  }

  RefItemMeta? _metaFrom(
    String id,
    Map<String, Object?> entry,
    Set<String> assets,
  ) {
    final folder = entry['folder'];
    if (folder == null) return null;
    final title = LocalizedText.fromYaml(entry['title']);
    final image = entry['image'] as String?;
    return RefItemMeta(
      id: id,
      folder: '$folder',
      order: (entry['order'] as num?)?.toInt() ?? 999,
      title: title.values.isEmpty ? LocalizedText({'en': id}) : title,
      summary: LocalizedText.fromYaml(entry['summary']),
      tags: [for (final t in (entry['tags'] as List?) ?? const []) '$t'],
      image: image,
      imageExists: image != null && assets.contains('$root/$image'),
    );
  }

  /// Debug only: says so when index.json no longer matches the files.
  void _warnIfStale(
    Map<String, Map<String, Object?>>? prebuilt,
    Map<String, Map<String, Object?>> scanned,
  ) {
    final stale =
        prebuilt == null ||
        prebuilt.length != scanned.length ||
        scanned.entries.any(
          (e) => jsonEncode(prebuilt[e.key]) != jsonEncode(e.value),
        );
    if (stale) {
      debugPrint(
        '⚠️ assets/reference/index.json is out of date. '
        'Run: dart run tool/build_content_index.dart',
      );
    }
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
