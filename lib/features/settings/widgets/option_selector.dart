import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import 'settings_icon.dart';
import 'settings_section.dart';

typedef SelectorOption<T> = ({T value, IconData icon, String label});

/// iOS single-choice list: one row per option, with an animated check mark
/// on the selected one (like Settings › Display & Brightness).
/// Used for theme and language selection.
class OptionSelector<T> extends StatelessWidget {
  const OptionSelector({
    super.key,
    required this.header,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final String header;
  final List<SelectorOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SettingsSection(
      header: header,
      children: [
        for (final option in options)
          Semantics(
            selected: option.value == selected,
            child: CupertinoListTile(
              onTap: () => onSelected(option.value),
              leading: SettingsIcon(icon: option.icon),
              title: Text(option.label, style: context.textTheme.bodyLarge),
              trailing: AnimatedSwitcher(
                duration: AppDurations.normal,
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: CurvedAnimation(
                    parent: anim,
                    curve: AppCurves.emphasized,
                  ),
                  child: child,
                ),
                child: option.value == selected
                    ? Icon(
                        CupertinoIcons.checkmark_alt,
                        key: const ValueKey(true),
                        color: colors.primary,
                      )
                    : const SizedBox(key: ValueKey(false), width: 24),
              ),
            ),
          ),
      ],
    );
  }
}
