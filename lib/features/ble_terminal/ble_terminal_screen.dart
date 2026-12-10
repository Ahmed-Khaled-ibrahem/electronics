import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/ble/ble_device_picker_screen.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/router/app_routes.dart';

/// BLE Terminal home: scans for nearby devices (UART bridges first) and
/// opens a chat-style terminal on the one the user taps.
class BleTerminalScreen extends StatelessWidget {
  const BleTerminalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BleDevicePickerScreen(
      title: l10n.bleTerminal,
      steps: [l10n.bleStep1, l10n.bleStep2, l10n.bleStep3],
      guideItemId: 'ble-uart-esp32',
      onOpen: (context, device) {
        final name = device.name;
        context.pushNamed(
          AppRoutes.bleSession,
          pathParameters: {'deviceId': device.deviceId},
          queryParameters: {if (name != null && name.isNotEmpty) 'name': name},
        );
      },
    );
  }
}
