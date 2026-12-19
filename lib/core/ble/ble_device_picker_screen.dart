import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:universal_ble/universal_ble.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../terminal/widgets/setup_steps_card.dart';
import '../utils/responsive.dart';
import '../widgets/app_sliver_nav_bar.dart';
import 'ble_providers.dart';
import 'models/ble_scan_state.dart';
import 'widgets/ble_availability_view.dart';
import 'widgets/ble_device_section.dart';
import 'widgets/scan_button.dart';

/// Home screen of a BLE feature: scans for nearby devices (UART bridges
/// first), explains Bluetooth problems (off, permission, unsupported), shows
/// the feature's setup steps and calls [onOpen] for the device the user taps.
class BleDevicePickerScreen extends ConsumerStatefulWidget {
  const BleDevicePickerScreen({
    super.key,
    required this.title,
    required this.steps,
    required this.guideItemId,
    required this.onOpen,
  });

  final String title;
  final List<String> steps;

  /// Reference article with the full setup guide.
  final String guideItemId;
  final void Function(BuildContext context, BleDevice device) onOpen;

  @override
  ConsumerState<BleDevicePickerScreen> createState() =>
      _BleDevicePickerScreenState();
}

class _BleDevicePickerScreenState extends ConsumerState<BleDevicePickerScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _recheckPermission);
    // Start scanning right away if access was granted, and again whenever Bluetooth comes on.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(bleScanProvider.notifier).start();
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  /// Back from the system settings, where access may have been allowed.
  /// Never shows the permission dialog.
  void _recheckPermission() {
    if (ref.read(bleScanProvider).problem == ScanProblem.permissionDenied) {
      ref.read(bleScanProvider.notifier).start();
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(bleAvailabilityProvider, (previous, next) {
      if (next.value == AvailabilityState.poweredOn &&
          previous?.value != AvailabilityState.poweredOn) {
        ref.read(bleScanProvider.notifier).start();
      }
    });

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
            title: widget.title,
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
                  BleDeviceSection(
                    onOpen: (device) => widget.onOpen(context, device),
                  ).slideIn(),
                AppSizes.xl.verticalSpace,
                SetupStepsCard(
                  steps: widget.steps,
                  guideItemId: widget.guideItemId,
                ).slideIn(index: 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
