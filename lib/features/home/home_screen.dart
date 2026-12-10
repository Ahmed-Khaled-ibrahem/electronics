import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/utils/responsive.dart';
import 'app_features.dart';
import '../../core/animations/app_animations.dart';
import 'widgets/enjoy_app_card.dart';
import 'widgets/features_grid.dart';
import 'widgets/features_header.dart';
import 'widgets/welcome_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontal = pageHorizontalPadding(context, min: AppSizes.lg.w);

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            // No app bar: the welcome card starts right below the status bar.
            padding: EdgeInsets.fromLTRB(
              horizontal,
              MediaQuery.paddingOf(context).top + AppSizes.md.h,
              horizontal,
              0,
            ),
            sliver: const SliverToBoxAdapter(child: WelcomeCard()),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontal,
              AppSizes.xl.h,
              horizontal,
              0,
            ),
            sliver: const SliverToBoxAdapter(child: FeaturesHeader()),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(horizontal, 0, horizontal, 0),
            sliver: FeaturesGrid(features: appFeatures),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontal,
              AppSizes.xl.h,
              horizontal,
              MediaQuery.paddingOf(context).bottom + AppSizes.xxl.h,
            ),
            sliver: SliverToBoxAdapter(
              child: const EnjoyAppCard().slideIn(index: appFeatures.length),
            ),
          ),
        ],
      ),
    );
  }
}
