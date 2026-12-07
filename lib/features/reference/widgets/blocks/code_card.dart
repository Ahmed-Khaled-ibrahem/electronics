import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_toast.dart';

/// Code snippet card: language label, copy button, horizontally scrollable
/// monospaced code with line numbers. Always left-to-right.
class CodeCard extends StatelessWidget {
  const CodeCard({super.key, required this.language, required this.code});

  final String language;
  final String code;

  static const _background = Color(0xFF0F141C);
  static const _foreground = Color(0xFFE3E8EF);
  static const _muted = Color(0xFF6B7686);

  @override
  Widget build(BuildContext context) {
    final lines = code.split('\n');
    final size = 13.sp.clamp(12.0, 15.0);
    final lineStyle = monoStyle(
      size: size,
      color: _foreground,
      weight: FontWeight.w400,
    ).copyWith(height: 1.5);
    final numberStyle = lineStyle.copyWith(color: _muted);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: _background,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsetsDirectional.only(start: AppSizes.md.w),
              color: Colors.white.withValues(alpha: 0.05),
              child: Row(
                children: [
                  Text(
                    language.isEmpty ? 'code' : language,
                    style: monoStyle(size: 12.sp, color: _muted),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: context.l10n.copyCode,
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Symbols.content_copy_rounded, size: 18),
                    color: _foreground,
                    onPressed: () async {
                      final message = context.l10n.codeCopied;
                      await Clipboard.setData(ClipboardData(text: code));
                      AppToast.success(message);
                    },
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.all(AppSizes.md.r),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [for (var i = 1; i <= lines.length; i++) '$i'].join('\n'),
                    textAlign: TextAlign.right,
                    style: numberStyle,
                  ),
                  AppSizes.md.horizontalSpace,
                  SelectableText(code, style: lineStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
