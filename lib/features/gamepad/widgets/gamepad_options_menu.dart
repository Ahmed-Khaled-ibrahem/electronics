import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/ble/widgets/channel_picker_sheet.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_icon_button.dart';
import '../gamepad_providers.dart';
import '../models/gamepad_layout.dart';

/// The pad's "…" pull-down: layout, reconnect/disconnect, data channel and
/// the setup guide.
class GamepadOptionsMenu extends ConsumerWidget {
  const GamepadOptionsMenu({super.key, required this.deviceId});

  final String deviceId;

  static const guideItemId = 'ble-gamepad-esp32';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.colors;
    final provider = gamepadSessionProvider(deviceId);
    final session = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final layout = ref.watch(gamepadLayoutProvider);

    return CupertinoMenuAnchor(
      menuChildren: [
        for (final l in GamepadLayout.values)
          CupertinoMenuItem(
            leading: Icon(switch (l) {
              GamepadLayout.joystickButtons => CupertinoIcons.gamecontroller,
              GamepadLayout.dpadButtons => CupertinoIcons.arrow_up_down_square,
              GamepadLayout.twoJoysticks => CupertinoIcons.circle_grid_hex,
            }),
            trailing: l == layout
                ? Icon(
                    CupertinoIcons.checkmark_alt,
                    size: 18,
                    color: colors.primary,
                  )
                : null,
            onPressed: () => ref.read(gamepadLayoutProvider.notifier).set(l),
            child: Text(l.label(l10n)),
          ),
        const CupertinoMenuDivider(),
        if (session.status.isConnected)
          CupertinoMenuItem(
            leading: const Icon(CupertinoIcons.xmark_circle),
            onPressed: notifier.disconnect,
            child: Text(l10n.disconnect),
          )
        else
          CupertinoMenuItem(
            leading: const Icon(CupertinoIcons.arrow_clockwise),
            onPressed: notifier.connect,
            child: Text(l10n.reconnect),
          ),
        if (session.services.isNotEmpty)
          CupertinoMenuItem(
            leading: const Icon(CupertinoIcons.arrow_right_arrow_left),
            onPressed: () => showChannelPicker(
              context,
              services: session.services,
              current: session.channel,
              onSelected: notifier.setChannel,
            ),
            child: Text(l10n.dataChannel),
          ),
        CupertinoMenuItem(
          leading: const Icon(CupertinoIcons.book),
          onPressed: () => context.pushNamed(
            AppRoutes.contentItem,
            pathParameters: {'itemId': guideItemId},
          ),
          child: Text(l10n.setupGuide),
        ),
      ],
      builder: (context, controller, child) => AppIconButton(
        icon: const Icon(CupertinoIcons.ellipsis_circle),
        semanticLabel: l10n.gamepadOptions,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}
