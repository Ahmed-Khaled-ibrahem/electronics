import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import 'widgets/about_links.dart';
import 'widgets/developer_signature.dart';
import 'widgets/language_selector.dart';
import 'widgets/settings_header.dart';
import 'widgets/theme_selector.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final gap = AppSizes.xl.verticalSpace;

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: Text(l10n.settings),
            border: null,
          ),
          SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSizes.lg.w,
                    AppSizes.sm.h,
                    AppSizes.lg.w,
                    AppSizes.xxl.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SettingsHeader(),
                      gap,
                      const ThemeSelector().slideIn(index: 2),
                      gap,
                      const LanguageSelector().slideIn(index: 3),
                      gap,
                      const AboutLinks().slideIn(index: 4),
                      AppSizes.xxl.verticalSpace,
                      const DeveloperSignature(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
