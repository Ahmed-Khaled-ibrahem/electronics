import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/sliver_auto_grid.dart';
import '../models/app_feature.dart';
import 'feature_tile.dart';
import 'features_empty_state.dart';

/// Sliver grid of features: 3 columns on tablets, open foldables and phones
/// in landscape, otherwise as many as fit the width (max tile extent).
class FeaturesGrid extends StatelessWidget {
  const FeaturesGrid({super.key, required this.features});

  final List<AppFeature> features;

  @override
  Widget build(BuildContext context) {
    if (features.isEmpty) {
      return const SliverToBoxAdapter(child: FeaturesEmptyState());
    }

    return SliverAutoGrid(
      itemCount: features.length,
      maxItemWidth: 180,
      columns: isWideMobileDevice(context) ? 3 : null,
      spacing: AppSizes.md.r,
      itemBuilder: (context, i) => FeatureTile(
        key: ValueKey(features[i].id),
        feature: features[i],
      ).slideIn(index: i + 5),
    );
  }
}
