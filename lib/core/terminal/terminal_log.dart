import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'models/terminal_message.dart';

/// The message buffer behind a terminal screen.
///
/// - Incoming bytes arrive in arbitrary chunks (one BLE notification, one
///   socket read). They are joined and split into lines on `\n`; a partial
///   line is flushed after [idleFlush] of silence so prompts without a
///   newline (`> `) still show up.
/// - At most [maxMessages] are kept, so a chatty device can't grow memory
///   without bound.
/// - [onChanged] is throttled to one call per [notifyInterval], so a device
///   streaming hundreds of lines a second causes a handful of rebuilds, not
///   hundreds.
class TerminalLog {
  TerminalLog({
    required this.onChanged,
    this.maxMessages = 1000,
    this.idleFlush = const Duration(milliseconds: 120),
    this.notifyInterval = const Duration(milliseconds: 50),
  });

  final void Function(List<TerminalMessage> messages) onChanged;
  final int maxMessages;
  final Duration idleFlush;
  final Duration notifyInterval;

  /// A line longer than this without a newline is flushed as-is.
  static const int _maxPending = 2048;

  final List<TerminalMessage> _messages = [];
  final BytesBuilder _pending = BytesBuilder(copy: false);
  Timer? _flushTimer;
  Timer? _notifyTimer;
  int _nextId = 0;
  bool _disposed = false;

  List<TerminalMessage> get messages => List.unmodifiable(_messages);

  void addReceived(List<int> chunk) {
    if (_disposed || chunk.isEmpty) return;
    var start = 0;
    for (var i = 0; i < chunk.length; i++) {
      if (chunk[i] == 0x0A) {
        _pending.add(chunk.sublist(start, i + 1));
        _commitPending();
        start = i + 1;
      }
    }
    if (start < chunk.length) _pending.add(chunk.sublist(start));

    _flushTimer?.cancel();
    if (_pending.isEmpty) return;
    if (_pending.length >= _maxPending) {
      _commitPending();
    } else {
      _flushTimer = Timer(idleFlush, _commitPending);
    }
  }

  void addSent(List<int> bytes) =>
      _add(MessageKind.sent, Uint8List.fromList(bytes));

  void addInfo(String text) =>
      _add(MessageKind.info, Uint8List.fromList(utf8.encode(text)));

  void addError(String text) =>
      _add(MessageKind.error, Uint8List.fromList(utf8.encode(text)));

  void clear() {
    _flushTimer?.cancel();
    _pending.clear();
    _messages.clear();
    _notifyNow();
  }

  void dispose() {
    _disposed = true;
    _flushTimer?.cancel();
    _notifyTimer?.cancel();
  }

  void _commitPending() {
    _flushTimer?.cancel();
    if (_pending.isEmpty) return;
    _add(MessageKind.received, _pending.takeBytes());
  }

  void _add(MessageKind kind, Uint8List bytes) {
    if (_disposed) return;
    _messages.add(
      TerminalMessage(
        id: _nextId++,
        kind: kind,
        bytes: bytes,
        time: DateTime.now(),
      ),
    );
    final overflow = _messages.length - maxMessages;
    if (overflow > 0) _messages.removeRange(0, overflow);
    _scheduleNotify();
  }

  void _scheduleNotify() {
    _notifyTimer ??= Timer(notifyInterval, _notifyNow);
  }

  void _notifyNow() {
    _notifyTimer?.cancel();
    _notifyTimer = null;
    if (!_disposed) onChanged(messages);
  }
}
