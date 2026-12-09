import 'dart:convert';
import 'dart:typed_data';

/// Who produced a line in the terminal.
enum MessageKind {
  /// Bytes this app sent to the device.
  sent,

  /// Bytes received from the device.
  received,

  /// A status line from the app ("Connected", "Disconnected").
  info,

  /// A failure reported by the app ("Write failed").
  error,
}

/// One line of the terminal log.
///
/// [bytes] keeps the raw payload, line ending included, so the hex view
/// shows exactly what went over the air; [text] is the decoded, trimmed
/// version for the text view.
class TerminalMessage {
  TerminalMessage({
    required this.id,
    required this.kind,
    required this.bytes,
    required this.time,
  });

  TerminalMessage.status({
    required this.id,
    required this.kind,
    required String text,
    required this.time,
  }) : bytes = Uint8List.fromList(utf8.encode(text));

  final int id;
  final MessageKind kind;
  final Uint8List bytes;
  final DateTime time;

  bool get isStatus => kind == MessageKind.info || kind == MessageKind.error;

  /// UTF-8 text without the trailing line ending. Invalid sequences are
  /// replaced instead of throwing, since devices send arbitrary bytes.
  late final String text = utf8
      .decode(bytes, allowMalformed: true)
      .replaceFirst(RegExp(r'[\r\n]+$'), '');

  /// Bytes as `48 65 6C 6C 6F`.
  late final String hex = bytes
      .map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase())
      .join(' ');
}
