import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';

/// Navigation bar action: "Scan", or a spinner + "Stop" while scanning.
class ScanButton extends StatelessWidget {
  const ScanButton({
    super.key,
    required this.scanning,
    required this.onScan,
    required this.onStop,
  });

  final bool scanning;
  final VoidCallback onScan;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: const Size(44, 44),
      onPressed: scanning ? onStop : onScan,
      child: AnimatedSwitcher(
        duration: AppDurations.normal,
        transitionBuilder: (child, a) =>
            ScaleTransition(scale: a, child: child),
        child: scanning
            ? Row(
                key: const ValueKey('stop'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CupertinoActivityIndicator(radius: 8),
                  const SizedBox(width: 6),
                  Text(l10n.stopScan),
                ],
              )
            : Text(l10n.scan, key: const ValueKey('scan')),
      ),
    );
  }
}
