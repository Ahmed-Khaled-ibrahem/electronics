/// The pair of characteristics used as a serial link: one we subscribe to
/// for incoming bytes, one we write outgoing bytes to.
class UartChannel {
  const UartChannel({
    required this.profile,
    required this.notifyService,
    required this.notifyChar,
    required this.useIndicate,
    required this.writeService,
    required this.writeChar,
    required this.writeWithoutResponse,
  });

  /// Display name of the detected profile ("Nordic UART"), or null for a
  /// channel the user picked by hand.
  final String? profile;

  final String notifyService;
  final String notifyChar;

  /// Subscribe with indications (acknowledged) instead of notifications.
  final bool useIndicate;

  final String writeService;
  final String writeChar;

  /// Use write-without-response: faster, and what most UART bridges expect.
  final bool writeWithoutResponse;
}
