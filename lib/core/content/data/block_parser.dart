import 'package:yaml/yaml.dart';

import '../models/ref_block.dart';

/// Turns an article body into [RefBlock]s. Called through `compute()`.
///
/// Fenced blocks (```` ```kind ````) with a known kind become typed blocks,
/// any other fence becomes a [CodeBlock], and the Markdown between fences is
/// kept as [MarkdownBlock]s.
List<RefBlock> parseBlocks(String body) {
  final blocks = <RefBlock>[];
  final lines = body.split('\n');
  final prose = StringBuffer();

  void flushProse() {
    final text = prose.toString().trim();
    if (text.isNotEmpty) blocks.add(MarkdownBlock(text));
    prose.clear();
  }

  var i = 0;
  while (i < lines.length) {
    final line = lines[i];
    final fence = RegExp(r'^\s*(```+|~~~+)\s*([\w+#-]*)').firstMatch(line);
    if (fence == null) {
      prose.writeln(line);
      i++;
      continue;
    }
    final marker = fence.group(1)!;
    final kind = fence.group(2)!.toLowerCase();
    final content = <String>[];
    i++;
    while (i < lines.length && !lines[i].trimLeft().startsWith(marker)) {
      content.add(lines[i]);
      i++;
    }
    i++; // closing fence
    flushProse();
    blocks.add(_fenced(kind, content.join('\n')));
  }
  flushProse();
  return blocks;
}

RefBlock _fenced(String kind, String content) {
  try {
    return switch (kind) {
      'pins' => _pins(content),
      'truth' => _truth(content),
      'pinout' => _pinout(content),
      'note' => CalloutBlock(kind: CalloutKind.note, markdown: content.trim()),
      'tip' => CalloutBlock(kind: CalloutKind.tip, markdown: content.trim()),
      'warning' => CalloutBlock(
        kind: CalloutKind.warning,
        markdown: content.trim(),
      ),
      _ => CodeBlock(language: kind, code: content.trimRight()),
    };
  } on Object catch (e) {
    return InvalidBlock(kind: kind, message: '$e');
  }
}

PinsBlock _pins(String content) {
  final pins = [
    for (final line in content.split('\n'))
      if (line.trim().isNotEmpty)
        if (line.indexOf(':') case final c when c > 0)
          (
            name: line.substring(0, c).trim(),
            description: line.substring(c + 1).trim(),
          )
        else
          (name: line.trim(), description: ''),
  ];
  if (pins.isEmpty) throw const FormatException('pins block is empty');
  return PinsBlock(pins);
}

TruthBlock _truth(String content) {
  final rows = content
      .split('\n')
      .where((l) => l.trim().isNotEmpty)
      .map((l) => l.split('|'))
      .toList();
  if (rows.length < 2 || rows.first.length != 2) {
    throw const FormatException('truth needs "A B | Y" header and rows');
  }
  List<String> cells(String s) =>
      s.trim().split(RegExp(r'\s+')).where((c) => c.isNotEmpty).toList();
  final inputs = cells(rows.first[0]);
  final outputs = cells(rows.first[1]);
  final body = [
    for (final r in rows.skip(1))
      if (r.length == 2) [...cells(r[0]), ...cells(r[1])],
  ];
  if (body.any((r) => r.length != inputs.length + outputs.length)) {
    throw const FormatException('truth row width does not match header');
  }
  return TruthBlock(inputs: inputs, outputs: outputs, rows: body);
}

PinoutBlock _pinout(String content) {
  final yaml = loadYaml(content);
  if (yaml is! Map) throw const FormatException('pinout must be YAML');
  List<Pin> side(Object? list) => [
    for (final p in (list as List?) ?? const [])
      if ('$p'.split('|') case [final label, final kind])
        Pin(label.trim(), _kind(kind.trim()))
      else
        Pin('$p'.trim(), PinKind.other),
  ];
  final left = side(yaml['left']);
  final right = side(yaml['right']);
  if (left.isEmpty && right.isEmpty) {
    throw const FormatException('pinout has no pins');
  }
  return PinoutBlock(
    name: '${yaml['name'] ?? ''}',
    isDip: '${yaml['package'] ?? 'board'}'.toLowerCase() == 'dip',
    left: left,
    right: right,
  );
}

PinKind _kind(String s) =>
    PinKind.values.asNameMap()[s.toLowerCase()] ??
    switch (s.toLowerCase()) {
      'vcc' || 'pwr' || '5v' || '3v3' => PinKind.power,
      'gnd' => PinKind.ground,
      'adc' => PinKind.analog,
      'i2c' || 'spi' || 'uart' => PinKind.comm,
      'n/c' || 'none' => PinKind.nc,
      _ => PinKind.other,
    };
