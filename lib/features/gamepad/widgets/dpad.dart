import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/gamepad_protocol.dart';
import 'pad_button.dart';

/// Four direction buttons in a cross. Several can be held at once
/// (up + right for a diagonal).
class Dpad extends StatelessWidget {
  const Dpad({
    super.key,
    required this.size,
    required this.onButton,
    required this.enabled,
  });

  final double size;
  final void Function(GamepadButton button, bool pressed) onButton;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final b = size / 3.1;
    Widget key(GamepadButton button, IconData icon, String label) => PadButton(
      size: b,
      square: true,
      icon: icon,
      semanticLabel: label,
      enabled: enabled,
      onChanged: (pressed) => onButton(button, pressed),
    );

    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: key(
              GamepadButton.up,
              CupertinoIcons.chevron_up,
              l10n.dpadUp,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: key(
              GamepadButton.down,
              CupertinoIcons.chevron_down,
              l10n.dpadDown,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: key(
              GamepadButton.left,
              CupertinoIcons.chevron_left,
              l10n.dpadLeft,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: key(
              GamepadButton.right,
              CupertinoIcons.chevron_right,
              l10n.dpadRight,
            ),
          ),
        ],
      ),
    );
  }
}
