import 'package:cupertino_ui/cupertino_ui.dart';

import '../logic/gamepad_protocol.dart';
import 'pad_button.dart';

/// A B X Y in a diamond (Y top, X left, B right, A bottom).
class FaceButtons extends StatelessWidget {
  const FaceButtons({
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
    final b = size / 3.1;
    Widget key(GamepadButton button) => PadButton(
      size: b,
      label: button.code,
      semanticLabel: button.code,
      enabled: enabled,
      onChanged: (pressed) => onButton(button, pressed),
    );

    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          Align(alignment: Alignment.topCenter, child: key(GamepadButton.y)),
          Align(alignment: Alignment.centerLeft, child: key(GamepadButton.x)),
          Align(alignment: Alignment.centerRight, child: key(GamepadButton.b)),
          Align(alignment: Alignment.bottomCenter, child: key(GamepadButton.a)),
        ],
      ),
    );
  }
}
