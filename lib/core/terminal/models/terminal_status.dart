/// Connection state shared by every terminal (BLE, Bluetooth Classic, …).
enum TerminalStatus {
  connecting,
  connected,
  disconnected,

  /// The last attempt failed; the screen offers a retry.
  failed;

  bool get isConnected => this == connected;
  bool get isBusy => this == connecting;
}
