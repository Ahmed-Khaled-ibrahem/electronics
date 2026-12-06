import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../models/app_feature.dart';

class FeatureTile extends StatelessWidget {
  const FeatureTile({super.key, required this.feature});

  final AppFeature feature;

  void _open(BuildContext context) {
    final route = feature.routeName;
    if (route == null) {
      AppToast.info(context.l10n.comingSoon);
    } else {
      context.pushNamed(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      onTap: () => _open(context),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.md.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(AppSizes.md.r),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  feature.icon,
                  fill: 1,
                  size: AppSizes.iconLg.r,
                  color: colors.onPrimaryContainer,
                ),
              ),
              AppSizes.md.verticalSpace,
              Text(
                feature.title(context.l10n),
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
