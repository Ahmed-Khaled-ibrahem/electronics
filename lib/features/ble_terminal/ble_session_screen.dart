import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/router/app_routes.dart';
import '../../core/terminal/widgets/reconnect_banner.dart';
import '../../core/terminal/widgets/terminal_options_menu.dart';
import '../../core/terminal/widgets/terminal_title.dart';
import '../../core/terminal/widgets/terminal_view.dart';
import 'ble_providers.dart';
import '../../core/ble/widgets/channel_picker_sheet.dart';

/// Chat-style terminal for one BLE device. Connecting starts when the
/// screen opens; leaving the screen disconnects.
class BleSessionScreen extends ConsumerWidget {
  const BleSessionScreen({super.key, required this.deviceId, this.name});

  final String deviceId;
  final String? name;

  static const terminalId = 'ble';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = bleSessionProvider(deviceId);
    final title = name ?? l10n.unnamedDevice;
    final notifier = ref.read(provider.notifier)..name = title;
    final session = ref.watch(provider);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: TerminalTitle(name: title, status: session.status),
        trailing: TerminalOptionsMenu(
          terminalId: terminalId,
          onClear: notifier.clear,
          onGuide: () => context.pushNamed(
            AppRoutes.contentItem,
            pathParameters: {'itemId': 'ble-uart-esp32'},
          ),
          leadingItems: [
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
          ],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ReconnectBanner(
              status: session.status,
              onReconnect: notifier.connect,
            ),
            Expanded(
              child: TerminalView(
                terminalId: terminalId,
                messages: session.messages,
                connected: session.canSend,
                onSend: notifier.send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
