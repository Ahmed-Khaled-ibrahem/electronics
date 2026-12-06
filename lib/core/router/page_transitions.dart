import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../animations/app_animations.dart';

/// Fade + slight slide page transition used by every pushed route.
///
/// Slides from the end side, so it follows the reading direction in RTL.
CustomTransitionPage<void> fadeSlidePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    name: state.name,
    child: child,
    transitionDuration: AppDurations.normal,
    reverseTransitionDuration: AppDurations.normal,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppCurves.standard,
        reverseCurve: Curves.easeInCubic,
      );
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween(
            begin: Offset(isRtl ? -0.08 : 0.08, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
