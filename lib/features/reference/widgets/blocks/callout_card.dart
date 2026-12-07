import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../models/ref_block.dart';
import '../markdown_view.dart';

/// Note / tip / warning box. Notes and tips use the accent; warnings use the
/// theme's warning color.
class CalloutCard extends StatelessWidget {
  const CalloutCard({super.key, required this.block});

  final CalloutBlock block;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (icon, label, color) = switch (block.kind) {
      CalloutKind.note => (
        Symbols.info_rounded,
        l10n.calloutNote,
        context.colors.primary,
      ),
      CalloutKind.tip => (
        Symbols.lightbulb_rounded,
        l10n.calloutTip,
        context.colors.primary,
      ),
      CalloutKind.warning => (
        Symbols.warning_rounded,
        l10n.calloutWarning,
        context.appColors.warning,
      ),
    };

    return Container(
      padding: EdgeInsets.all(AppSizes.md.r),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        border: BorderDirectional(start: BorderSide(color: color, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, fill: 1, color: color, size: AppSizes.iconSm.r),
              AppSizes.sm.horizontalSpace,
              Text(
                label,
                style: context.textTheme.labelLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          AppSizes.sm.verticalSpace,
          MarkdownView(markdown: block.markdown),
        ],
      ),
    );
  }
}
