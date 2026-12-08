import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
import 'app_routes.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              CupertinoIcons.link,
              size: 64.r,
              color: context.colors.outline,
            ).popIn(),
            AppSizes.lg.verticalSpace,
            Text(
              context.l10n.pageNotFound,
              style: context.textTheme.titleLarge,
            ),
            AppSizes.xl.verticalSpace,
            CupertinoButton.filled(
              onPressed: () => context.goNamed(AppRoutes.home),
              child: Text(context.l10n.goHome),
            ),
          ],
        ).slideIn(),
      ),
    );
  }
}
