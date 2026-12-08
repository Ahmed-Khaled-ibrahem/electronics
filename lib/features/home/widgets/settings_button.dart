import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_icon_button.dart';

/// Gear that spins a quarter turn when tapped, then opens settings.
class SettingsButton extends StatefulWidget {
  const SettingsButton({super.key});

  @override
  State<SettingsButton> createState() => _SettingsButtonState();
}

class _SettingsButtonState extends State<SettingsButton> {
  double _turns = 0;

  void _open() {
    setState(() => _turns += 0.25);
    context.pushNamed(AppRoutes.settings);
  }

  @override
  Widget build(BuildContext context) {
    return AppIconButton(
      semanticLabel: context.l10n.settings,
      onPressed: _open,
      filled: true,
      size: 20,
      icon: AnimatedRotation(
        turns: _turns,
        duration: AppDurations.slow,
        curve: AppCurves.emphasized,
        child: const Icon(CupertinoIcons.gear),
      ),
    ).animate().rotate(
      begin: -0.25,
      end: 0,
      duration: AppDurations.slow,
      curve: AppCurves.standard,
    );
  }
}
