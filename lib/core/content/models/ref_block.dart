/// One renderable piece of an article body. Plain Markdown is kept as text and
/// rendered by `MarkdownView`; fenced blocks with a known language become
/// typed blocks with their own widgets.
sealed class RefBlock {
  const RefBlock();
}

class MarkdownBlock extends RefBlock {
  const MarkdownBlock(this.markdown);
  final String markdown;
}

/// ` ```code-lang ` → code card with copy button.
class CodeBlock extends RefBlock {
  const CodeBlock({required this.language, required this.code});
  final String language;
  final String code;
}

enum CalloutKind { note, tip, warning }

/// ` ```note ` / ` ```tip ` / ` ```warning ` (body is Markdown).
class CalloutBlock extends RefBlock {
  const CalloutBlock({required this.kind, required this.markdown});
  final CalloutKind kind;
  final String markdown;
}

/// ` ```pins `: `NAME: description` per line.
class PinsBlock extends RefBlock {
  const PinsBlock(this.pins);
  final List<({String name, String description})> pins;
}

/// ` ```truth `: first line `A B | Y`, then rows `0 0 | 1`.
class TruthBlock extends RefBlock {
  const TruthBlock({
    required this.inputs,
    required this.outputs,
    required this.rows,
  });
  final List<String> inputs;
  final List<String> outputs;

  /// Each row: input values followed by output values.
  final List<List<String>> rows;
}

/// Pin type, used for the small tag next to a pin in a pinout drawing.
enum PinKind { power, ground, gpio, analog, pwm, comm, control, nc, other }

class Pin {
  const Pin(this.label, this.kind);
  final String label;
  final PinKind kind;
}

/// ` ```pinout `: YAML with `name`, `package` (dip|board), `left`, `right`.
/// Pins are listed top to bottom on each side as `"LABEL | kind"`.
class PinoutBlock extends RefBlock {
  const PinoutBlock({
    required this.name,
    required this.isDip,
    required this.left,
    required this.right,
  });
  final String name;
  final bool isDip;
  final List<Pin> left;
  final List<Pin> right;
}

/// A fenced block that could not be parsed; shown as an inline error card
/// instead of breaking the whole article.
class InvalidBlock extends RefBlock {
  const InvalidBlock({required this.kind, required this.message});
  final String kind;
  final String message;
}
