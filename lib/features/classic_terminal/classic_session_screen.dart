import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/extensions/context_extensions.dart';
import '../../core/router/app_routes.dart';
import '../../core/terminal/widgets/reconnect_banner.dart';
import '../../core/terminal/widgets/terminal_options_menu.dart';
import '../../core/terminal/widgets/terminal_title.dart';
import '../../core/terminal/widgets/terminal_view.dart';
import 'classic_providers.dart';

/// Chat-style terminal over Bluetooth Classic SPP. Connects when opened,
/// closes the socket when left.
class ClassicSessionScreen extends ConsumerWidget {
  const ClassicSessionScreen({super.key, required this.address, this.name});

  final String address;
  final String? name;

  static const terminalId = 'classic';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = classicSessionProvider(address);
    final title = name ?? address;
    final notifier = ref.read(provider.notifier)..name = title;
    final session = ref.watch(provider);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: TerminalTitle(name: title, status: session.status),
        trailing: TerminalOptionsMenu(
          terminalId: terminalId,
          onClear: notifier.clear,
          onGuide: () => context.pushNamed(
            AppRoutes.referenceItem,
            pathParameters: {'itemId': 'hc05-hc06'},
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
                connected: session.status.isConnected,
                onSend: notifier.send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
