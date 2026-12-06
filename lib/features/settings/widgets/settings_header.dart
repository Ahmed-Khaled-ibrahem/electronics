import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/electronic_part_art.dart';
import '../settings_providers.dart';

/// App identity: the hero chip (flies in from the home welcome card), the app
/// name and the version read from pubspec.yaml.
class SettingsHeader extends ConsumerWidget {
  const SettingsHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final version = ref.watch(appVersionProvider);

    return Column(
      children: [
        Hero(
          tag: HeroTags.appLogo,
          child: ElectronicPartArt(size: 112.r.clamp(96.0, 140.0)),
        ),
        AppSizes.sm.verticalSpace,
        Text(
          context.l10n.appTitle,
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ).fadeSlideIn(index: 1),
        AppSizes.xxs.verticalSpace,
        Skeletonizer(
          enabled: version.isLoading,
          child: Text(
            context.l10n.version(version.value ?? '0.0.0 (0)'),
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ).fadeSlideIn(index: 1),
      ],
    );
  }
}
