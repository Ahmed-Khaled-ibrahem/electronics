import 'package:cupertino_ui/cupertino_ui.dart';

import '../extensions/context_extensions.dart';

/// iOS hairline separator, optionally inset from the leading edge.
class AppDivider extends StatelessWidget {
  const AppDivider({super.key, this.indent = 0, this.height = 1});

  final double indent;

  /// Total vertical space taken; the line itself is a hairline.
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: indent),
          child: Container(
            height: 1 / MediaQuery.devicePixelRatioOf(context),
            color: context.colors.outlineVariant,
          ),
        ),
      ),
    );
  }
}
