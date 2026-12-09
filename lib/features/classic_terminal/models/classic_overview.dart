import '../classic_bluetooth.dart';
import 'classic_device.dart';

/// What the device list screen shows: adapter state and paired devices.
class ClassicOverview {
  const ClassicOverview({required this.state, required this.devices});

  final ClassicState state;
  final List<ClassicDevice> devices;

  static const placeholder = ClassicOverview(
    state: ClassicState.on,
    devices: ClassicDevice.placeholders,
  );
}
