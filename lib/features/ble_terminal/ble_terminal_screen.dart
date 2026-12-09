import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:universal_ble/universal_ble.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/terminal/widgets/setup_steps_card.dart';
import '../../core/utils/responsive.dart';
import 'ble_providers.dart';
import 'widgets/ble_availability_view.dart';
import 'widgets/ble_device_section.dart';
import '../../core/widgets/app_sliver_nav_bar.dart';
import 'widgets/scan_button.dart';

/// BLE Terminal home: scans for nearby devices (UART bridges first) and
/// opens a chat-style terminal on the one the user taps.
class BleTerminalScreen extends ConsumerStatefulWidget {
  const BleTerminalScreen({super.key});

  @override
  ConsumerState<BleTerminalScreen> createState() => _BleTerminalScreenState();
}

class _BleTerminalScreenState extends ConsumerState<BleTerminalScreen> {
  @override
  void initState() {
    super.initState();
    // Start scanning right away, and again whenever Bluetooth comes on.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(bleScanProvider.notifier).start();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(bleAvailabilityProvider, (previous, next) {
      if (next.value == AvailabilityState.poweredOn &&
          previous?.value != AvailabilityState.poweredOn) {
        ref.read(bleScanProvider.notifier).start();
      }
    });

    final l10n = context.l10n;
    final availability = ref.watch(bleAvailabilityProvider).value;
    final scan = ref.watch(bleScanProvider);
    final notifier = ref.read(bleScanProvider.notifier);
    final problem = bleAvailabilityProblem(
      context,
      ref,
      state: availability,
      scanProblem: scan.problem,
    );
    final padding = pageHorizontalPadding(context);

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          AppSliverNavBar(
            title: l10n.bleTerminal,
            trailing: problem != null
                ? null
                : ScanButton(
                    scanning: scan.scanning,
                    onScan: notifier.start,
                    onStop: notifier.stop,
                  ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              padding,
              AppSizes.sm.h,
              padding,
              AppSizes.xxxl.h,
            ),
            sliver: SliverList.list(
              children: [
                if (problem != null)
                  problem.slideIn()
                else
                  const BleDeviceSection().slideIn(),
                AppSizes.xl.verticalSpace,
                SetupStepsCard(
                  steps: [l10n.bleStep1, l10n.bleStep2, l10n.bleStep3],
                  guideItemId: 'ble-uart-esp32',
                ).slideIn(index: 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
