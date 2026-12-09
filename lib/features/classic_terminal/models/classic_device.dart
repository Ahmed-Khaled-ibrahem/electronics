/// A bonded (paired) Bluetooth Classic device.
class ClassicDevice {
  const ClassicDevice({required this.name, required this.address});

  final String name;

  /// MAC address, e.g. `98:D3:31:F5:2A:10`.
  final String address;

  /// Common SPP module names, listed first and marked in the UI.
  bool get looksLikeSerialModule {
    final n = name.toUpperCase();
    return n.startsWith('HC-0') ||
        n.startsWith('HC0') ||
        n.contains('LINVOR') ||
        n.contains('JDY') ||
        n.contains('ESP32') ||
        n.contains('SPP');
  }

  static const List<ClassicDevice> placeholders = [
    ClassicDevice(name: 'HC-05', address: '00:00:00:00:00:00'),
    ClassicDevice(name: 'HC-06', address: '00:00:00:00:00:01'),
  ];
}
