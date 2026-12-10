import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/section_header.dart';
import '../models/mqtt_device.dart';
import '../mqtt_providers.dart';
import 'add_board_sheet.dart';
import 'mqtt_device_tile.dart';

/// "Your boards": the saved ESP32s (tap to chat, swipe to delete) or an
/// empty card, and the Add board button.
class SavedBoardsSection extends ConsumerWidget {
  const SavedBoardsSection({super.key});

  static void open(BuildContext context, MqttDevice device) {
    context.pushNamed(
      AppRoutes.mqttSession,
      pathParameters: {'mac': device.mac},
      queryParameters: {if (device.name.isNotEmpty) 'name': device.name},
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final device = await showAddBoardSheet(context);
    if (device == null || !context.mounted) return;
    ref.read(mqttDevicesProvider.notifier).save(device);
    open(context, device);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = context.l10n;
    final devices = ref.watch(mqttDevicesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.yourBoards),
        if (devices.isEmpty)
          AppCard(
            padding: EdgeInsets.all(AppSizes.xl.r),
            child: Column(
              children: [
                Icon(
                  CupertinoIcons.cloud,
                  size: 40.r,
                  color: colors.outline,
                ).popIn(),
                AppSizes.md.verticalSpace,
                Text(l10n.noBoards, style: context.textTheme.titleMedium),
                AppSizes.xs.verticalSpace,
                Text(
                  l10n.noBoardsHint,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodySmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
        else
          CupertinoListSection.insetGrouped(
            margin: EdgeInsets.zero,
            backgroundColor: colors.surface,
            children: [
              for (final (i, device) in devices.indexed)
                Dismissible(
                  key: ValueKey(device.mac),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: CupertinoColors.systemRed,
                    alignment: AlignmentDirectional.centerEnd,
                    padding: const EdgeInsetsDirectional.only(end: 20),
                    child: Text(
                      l10n.delete,
                      style: context.textTheme.bodyLarge.copyWith(
                        color: CupertinoColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  onDismissed: (_) =>
                      ref.read(mqttDevicesProvider.notifier).remove(device.mac),
                  child: MqttDeviceTile(
                    device: device,
                    onTap: () => open(context, device),
                  ),
                ).slideIn(index: i),
            ],
          ),
        AppSizes.md.verticalSpace,
        CupertinoButton.tinted(
          sizeStyle: CupertinoButtonSize.medium,
          onPressed: () => _add(context, ref),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(CupertinoIcons.add_circled, size: 18),
              const SizedBox(width: 6),
              Text(l10n.addBoard),
            ],
          ),
        ),
      ],
    );
  }
}
