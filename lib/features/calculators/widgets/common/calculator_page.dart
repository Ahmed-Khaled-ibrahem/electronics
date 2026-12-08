import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../models/calculator_type.dart';
import 'calc_header.dart';

/// Scrollable page scaffold shared by every calculator: header + sections,
/// staggered entrance, centered max width.
class CalculatorPage extends StatelessWidget {
  const CalculatorPage({
    super.key,
    required this.type,
    required this.children,
    this.formula,
  });

  final CalculatorType type;
  final String? formula;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            AppSizes.lg.w,
            AppSizes.md.h,
            AppSizes.lg.w,
            AppSizes.xxxl.h,
          ),
          children: [
            if (formula case final formula?) ...[
              CalcHeader(formula: formula).slideIn(),
              AppSizes.lg.verticalSpace,
            ],
            for (final (i, child) in children.indexed) ...[
              if (i > 0) AppSizes.lg.verticalSpace,
              child.slideIn(index: i + 1),
            ],
          ],
        ),
      ),
    );
  }
}
