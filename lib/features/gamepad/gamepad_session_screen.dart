import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/animations/app_animations.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/terminal/widgets/reconnect_banner.dart';
import '../../core/terminal/widgets/terminal_title.dart';
import 'gamepad_providers.dart';
import 'widgets/gamepad_controls.dart';
import 'widgets/gamepad_options_menu.dart';
import 'widgets/gamepad_status_strip.dart';

/// The gamepad for one BLE device. Connecting starts when the screen opens;
/// leaving the screen disconnects. Controls are disabled until the link can
/// send.
class GamepadSessionScreen extends ConsumerWidget {
  const GamepadSessionScreen({super.key, required this.deviceId, this.name});

  final String deviceId;
  final String? name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = gamepadSessionProvider(deviceId);
    final session = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final layout = ref.watch(gamepadLayoutProvider);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: TerminalTitle(
          name: name ?? context.l10n.unnamedDevice,
          status: session.status,
        ),
        trailing: GamepadOptionsMenu(deviceId: deviceId),
      ),
      child: SafeArea(
        child: Column(
          children: [
            ReconnectBanner(
              status: session.status,
              onReconnect: notifier.connect,
            ),
            GamepadStatusStrip(
              lastSent: session.lastSent,
              lastReceived: session.lastReceived,
              error: session.error,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: AnimatedOpacity(
                  // Dimmed (never hidden) while the link can't send.
                  opacity: session.canSend ? 1 : 0.55,
                  duration: AppDurations.normal,
                  // A new layout pops in instead of swapping silently.
                  child: KeyedSubtree(
                    key: ValueKey(layout),
                    child: GamepadControls(
                      layout: layout,
                      enabled: session.canSend,
                      onButton: (b, pressed) =>
                          notifier.button(b, pressed: pressed),
                      onStick: notifier.stick,
                    ).popIn(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
