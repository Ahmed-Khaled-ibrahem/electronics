import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../core/ble/ble_device_picker_screen.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/router/app_routes.dart';
import 'widgets/gamepad_options_menu.dart';

/// Gamepad home: scans for nearby BLE devices and opens the pad on the one
/// the user taps.
class GamepadScreen extends StatelessWidget {
  const GamepadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BleDevicePickerScreen(
      title: l10n.gamepad,
      steps: [l10n.gamepadStep1, l10n.gamepadStep2, l10n.gamepadStep3],
      guideItemId: GamepadOptionsMenu.guideItemId,
      onOpen: (context, device) {
        final name = device.name;
        context.pushNamed(
          AppRoutes.gamepadSession,
          pathParameters: {'deviceId': device.deviceId},
          queryParameters: {if (name != null && name.isNotEmpty) 'name': name},
        );
      },
    );
  }
}
