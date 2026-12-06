import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../models/app_feature.dart';
import 'feature_tile.dart';
import 'features_empty_state.dart';

/// Sliver grid of features. Columns adapt to the width automatically
/// (max tile extent), so it works from small phones to desktop.
class FeaturesGrid extends StatelessWidget {
  const FeaturesGrid({super.key, required this.features});

  final List<AppFeature> features;

  @override
  Widget build(BuildContext context) {
    if (features.isEmpty) {
      return const SliverToBoxAdapter(child: FeaturesEmptyState());
    }

    return SliverGrid.builder(
      itemCount: features.length,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 180,
        mainAxisSpacing: AppSizes.md.h,
        crossAxisSpacing: AppSizes.md.w,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, i) => FeatureTile(
        key: ValueKey(features[i].id),
        feature: features[i],
      ).fadeSlideIn(index: i + 5),
    );
  }
}
