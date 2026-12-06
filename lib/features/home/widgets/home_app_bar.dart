import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      centerTitle: false,
      title: Text(
        context.l10n.appTitle,
        style: context.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      ).fadeSlideIn(),
      actions: const [_SettingsButton(), SizedBox(width: 8)],
    );
  }
}

/// Gear that spins a quarter turn when tapped, then opens settings.
class _SettingsButton extends StatefulWidget {
  const _SettingsButton();

  @override
  State<_SettingsButton> createState() => _SettingsButtonState();
}

class _SettingsButtonState extends State<_SettingsButton> {
  double _turns = 0;

  void _open() {
    setState(() => _turns += 0.25);
    context.pushNamed(AppRoutes.settings);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
          tooltip: context.l10n.settings,
          onPressed: _open,
          icon: AnimatedRotation(
            turns: _turns,
            duration: AppDurations.slow,
            curve: AppCurves.emphasized,
            child: const Icon(Symbols.settings_rounded),
          ),
        )
        .animate()
        .fadeIn(duration: AppDurations.normal)
        .rotate(
          begin: -0.25,
          end: 0,
          duration: AppDurations.slow,
          curve: AppCurves.standard,
        );
  }
}
