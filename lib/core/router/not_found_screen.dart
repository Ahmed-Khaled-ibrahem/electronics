import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
import 'app_routes.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Symbols.link_off_rounded,
              size: 64.r,
              color: context.colors.outline,
            ).popIn(),
            AppSizes.lg.verticalSpace,
            Text(
              context.l10n.pageNotFound,
              style: context.textTheme.titleLarge,
            ),
            AppSizes.xl.verticalSpace,
            FilledButton(
              onPressed: () => context.goNamed(AppRoutes.home),
              child: Text(context.l10n.goHome),
            ),
          ],
        ).fadeSlideIn(),
      ),
    );
  }
}
