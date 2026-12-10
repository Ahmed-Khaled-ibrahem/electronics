import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';

/// A caption above a [CupertinoTextField], with an optional error line
/// under it that slides in.
class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.field,
    this.error,
  });

  final String label;
  final Widget field;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
          child: Text(
            label,
            style: text.labelMedium.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
        field,
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: AlignmentDirectional.topStart,
          child: error == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4, top: 6),
                  child: Text(
                    error!,
                    style: text.bodySmall.copyWith(color: colors.error),
                  ),
                ),
        ),
      ],
    );
  }
}
