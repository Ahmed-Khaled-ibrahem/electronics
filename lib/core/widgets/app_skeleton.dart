import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';

/// The single skeleton-loading look for the whole app.
///
/// [AppSkeletonConfig] is installed once above the router (see `app.dart`),
/// so every `Skeletonizer` / [AppSkeleton] shares the same shimmer colors in
/// light and dark mode.
///
/// Prefer [AsyncValueView] for provider-driven screens: it renders your real
/// layout with placeholder data under a skeleton while loading.
class AppSkeleton extends StatelessWidget {
  const AppSkeleton({super.key, required this.child, this.enabled = true});

  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) =>
      Skeletonizer(enabled: enabled, child: child);
}

/// Provides app-wide [SkeletonizerConfig] derived from the current theme.
class AppSkeletonConfig extends StatelessWidget {
  const AppSkeletonConfig({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return SkeletonizerConfig(
      data: SkeletonizerConfigData(
        effectResolver: (_) => ShimmerEffect(
          baseColor: colors.skeletonBase,
          highlightColor: colors.skeletonHighlight,
        ),
        textBorderRadius: const TextBoneBorderRadius(
          BorderRadius.all(Radius.circular(AppSizes.radiusSm / 2)),
        ),
        enableSwitchAnimation: true,
      ),
      child: child,
    );
  }
}
