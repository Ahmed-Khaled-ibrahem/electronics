import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/utils/responsive.dart';
import 'app_features.dart';
import 'widgets/features_grid.dart';
import 'widgets/features_header.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/welcome_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontal = pageHorizontalPadding(context, min: AppSizes.lg.w);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const HomeAppBar(),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontal,
              AppSizes.sm.h,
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
            sliver: SliverToBoxAdapter(
              child: FeaturesHeader(count: appFeatures.length),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              horizontal,
              0,
              horizontal,
              AppSizes.xxl.h,
            ),
            sliver: FeaturesGrid(features: appFeatures),
          ),
        ],
      ),
    );
  }
}
