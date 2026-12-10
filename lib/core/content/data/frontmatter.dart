import 'package:yaml/yaml.dart';

/// Splits a Markdown file into its YAML frontmatter (between the first two
/// `---` lines) and the body.
({Map<dynamic, dynamic> meta, String body}) splitFrontmatter(String source) {
  final text = source.replaceAll('\r\n', '\n').trimLeft();
  if (!text.startsWith('---\n')) return (meta: const {}, body: text);
  final end = text.indexOf('\n---', 4);
  if (end < 0) return (meta: const {}, body: text);
  final yaml = loadYaml(text.substring(4, end));
  final bodyStart = text.indexOf('\n', end + 1);
  return (
    meta: yaml is Map ? yaml : const {},
    body: bodyStart < 0 ? '' : text.substring(bodyStart + 1),
  );
}
