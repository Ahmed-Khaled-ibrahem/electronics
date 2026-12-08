import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/extensions/context_extensions.dart';
import 'calc_accent.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Big monospace input for part markings and number bases.
class CodeField extends StatelessWidget {
  const CodeField({
    super.key,
    required this.controller,
    required this.onChanged,
    this.label,
    this.hint,
    this.allowed,
    this.keyboardType = TextInputType.text,
    this.uppercase = true,
    this.error = false,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String? label;
  final String? hint;
  final RegExp? allowed;
  final TextInputType keyboardType;
  final bool uppercase;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    final colors = context.colors;
    final field = CupertinoTextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: keyboardType,
      autocorrect: false,
      enableSuggestions: false,
      textAlign: TextAlign.center,
      textCapitalization: uppercase
          ? TextCapitalization.characters
          : TextCapitalization.none,
      inputFormatters: [
        if (allowed != null) FilteringTextInputFormatter.allow(allowed!),
        if (uppercase) const _UpperCaseFormatter(),
      ],
      cursorColor: accent,
      style: monoStyle(size: 28.sp, color: accent).copyWith(letterSpacing: 4),
      placeholder: hint,
      placeholderStyle: monoStyle(
        size: 28.sp,
        color: colors.outline.withValues(alpha: 0.5),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.lg.w,
        vertical: AppSizes.md.h,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
        border: Border.all(
          color: error ? colors.error : accent.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: label == null
          ? field
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: AppSizes.xs.w,
                    bottom: AppSizes.xs.h,
                  ),
                  child: Text(
                    label!,
                    style: context.textTheme.labelMedium.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                field,
              ],
            ),
    );
  }
}

class _UpperCaseFormatter extends TextInputFormatter {
  const _UpperCaseFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toUpperCase());
}
