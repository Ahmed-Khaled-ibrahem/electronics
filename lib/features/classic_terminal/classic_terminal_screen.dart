import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/permissions/bluetooth_permission.dart';
import '../../core/terminal/widgets/bluetooth_state_view.dart';
import '../../core/terminal/widgets/setup_steps_card.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/app_icon_button.dart';
import '../../core/widgets/async_value_view.dart';
import 'classic_bluetooth.dart';
import 'classic_providers.dart';
import 'models/classic_overview.dart';
import '../../core/widgets/app_sliver_nav_bar.dart';
import 'widgets/paired_devices_section.dart';

/// Bluetooth Classic (SPP) home, Android only: paired HC-05 / HC-06 /
/// ESP32 devices, tap one to open the terminal.
class ClassicTerminalScreen extends ConsumerStatefulWidget {
  const ClassicTerminalScreen({super.key});

  @override
  ConsumerState<ClassicTerminalScreen> createState() =>
      _ClassicTerminalScreenState();
}

class _ClassicTerminalScreenState extends ConsumerState<ClassicTerminalScreen> {
  late final AppLifecycleListener _lifecycle;

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  void initState() {
    super.initState();
    // Coming back from Android's Bluetooth settings (pairing, turning BT on)
    // refreshes the list.
    _lifecycle = AppLifecycleListener(onResume: _refresh);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _refresh() {
    if (_supported) ref.invalidate(classicOverviewProvider);
  }

  Future<void> _then(Future<void> action) async {
    await action;
    _refresh();
  }

  Widget _content(ClassicOverview overview) {
    final l10n = context.l10n;
    return switch (overview.state) {
      ClassicState.unsupported => BluetoothStateView(
        icon: CupertinoIcons.bluetooth,
        title: l10n.bluetoothUnsupported,
        message: l10n.bluetoothUnsupportedHint,
      ),
      ClassicState.off => BluetoothStateView(
        icon: CupertinoIcons.bluetooth,
        title: l10n.bluetoothOff,
        message: l10n.bluetoothOffHint,
        actionLabel: l10n.turnOn,
        onAction: () => _then(ClassicBluetooth.requestEnable()),
      ),
      ClassicState.unauthorized => BluetoothStateView(
        icon: CupertinoIcons.lock_shield,
        title: l10n.bluetoothDenied,
        message: l10n.bluetoothDeniedHint,
        actionLabel: l10n.allowAccess,
        onAction: () => _then(
          ref
              .read(bluetoothPermissionProvider)
              .ask(ClassicBluetooth.requestPermission),
        ),
      ),
      ClassicState.on => PairedDevicesSection(devices: overview.devices),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final padding = pageHorizontalPadding(context);

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          AppSliverNavBar(
            title: l10n.classicTerminal,
            trailing: _supported
                ? AppIconButton(
                    icon: const Icon(CupertinoIcons.arrow_clockwise),
                    semanticLabel: l10n.refresh,
                    onPressed: _refresh,
                  )
                : null,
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
                if (!_supported)
                  BluetoothStateView(
                    icon: CupertinoIcons.device_phone_portrait,
                    title: l10n.androidOnly,
                    message: l10n.androidOnlyHint,
                  ).slideIn()
                else
                  AsyncValueView<ClassicOverview>(
                    value: ref.watch(classicOverviewProvider),
                    skeletonData: ClassicOverview.placeholder,
                    onRetry: _refresh,
                    builder: _content,
                  ).slideIn(),
                AppSizes.xl.verticalSpace,
                SetupStepsCard(
                  steps: [
                    l10n.classicStep1,
                    l10n.classicStep2,
                    l10n.classicStep3,
                  ],
                  guideItemId: 'hc05-hc06',
                ).slideIn(index: 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
