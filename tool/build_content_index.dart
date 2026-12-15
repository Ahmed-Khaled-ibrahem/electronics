// Builds assets/reference/index.json: the frontmatter of every article, so
// the app reads one small file on first open instead of every Markdown file.
//
//   dart run tool/build_content_index.dart
//
// Run it after adding, removing or editing the frontmatter of an article.
// Debug builds warn in the console when the index is out of date.
import 'dart:convert';
import 'dart:io';

import 'package:electronics/core/content/data/frontmatter.dart';
import 'package:electronics/core/content/data/item_entry.dart';

final _itemFile = RegExp(r'^([\w-]+)\.([a-z]{2})\.md$');

void main() {
  final dir = Directory('assets/reference/items');
  if (!dir.existsSync()) {
    stderr.writeln('Run this from the project root.');
    exit(2);
  }

  final byId = <String, Map<String, Map<dynamic, dynamic>>>{};
  var errors = 0;
  for (final file in dir.listSync().whereType<File>()) {
    final name = file.uri.pathSegments.last;
    final match = _itemFile.firstMatch(name);
    if (match == null) continue;
    try {
      final meta = splitFrontmatter(file.readAsStringSync()).meta;
      (byId[match[1]!] ??= {})[match[2]!] = meta;
    } on Object catch (e) {
      errors++;
      stderr.writeln('$name: $e');
    }
  }

  final ids = byId.keys.toList()..sort();
  final items = <String, Object?>{};
  for (final id in ids) {
    final entry = buildItemEntry(byId[id]!);
    if (entry == null) {
      errors++;
      stderr.writeln('$id: no "folder" in its frontmatter');
    } else {
      items[id] = entry;
    }
  }

  // One article per line: small, and diffs stay readable.
  final out = StringBuffer('{"version":$contentIndexVersion,"items":{\n');
  for (final (i, MapEntry(:key, :value)) in items.entries.indexed) {
    out.write('${jsonEncode(key)}:${jsonEncode(value)}');
    out.write(i < items.length - 1 ? ',\n' : '\n');
  }
  out.write('}}\n');
  File('assets/reference/index.json').writeAsStringSync(out.toString());

  stdout.writeln('index.json: ${items.length} articles');
  if (errors > 0) {
    stderr.writeln('$errors problem(s), see above.');
    exit(1);
  }
}
