import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../models/ref_block.dart';
import 'blocks/callout_card.dart';
import 'blocks/code_card.dart';
import 'blocks/pinout_view.dart';
import 'blocks/pins_table.dart';
import 'blocks/truth_table_view.dart';
import 'markdown_view.dart';

/// Picks the widget for a parsed content block.
class RefBlockView extends StatelessWidget {
  const RefBlockView({super.key, required this.block});

  final RefBlock block;

  @override
  Widget build(BuildContext context) => switch (block) {
    final MarkdownBlock b => MarkdownView(markdown: b.markdown),
    final CodeBlock b => CodeCard(language: b.language, code: b.code),
    final CalloutBlock b => CalloutCard(block: b),
    final PinsBlock b => PinsTable(block: b),
    final TruthBlock b => TruthTableView(block: b),
    final PinoutBlock b => PinoutView(block: b),
    final InvalidBlock b => _InvalidBlockCard(block: b),
  };
}

class _InvalidBlockCard extends StatelessWidget {
  const _InvalidBlockCard({required this.block});

  final InvalidBlock block;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: EdgeInsets.all(AppSizes.md.r),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd.r),
      ),
      child: Row(
        children: [
          Icon(
            CupertinoIcons.exclamationmark_circle_fill,
            color: colors.onErrorContainer,
          ),
          AppSizes.sm.horizontalSpace,
          Expanded(
            child: Text(
              '${context.l10n.invalidBlock} (${block.kind})',
              style: context.textTheme.bodySmall.copyWith(
                color: colors.onErrorContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
