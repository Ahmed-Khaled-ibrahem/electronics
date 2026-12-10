import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../logic/gamepad_protocol.dart';
import '../models/gamepad_layout.dart';
import 'dpad.dart';
import 'face_buttons.dart';
import 'joystick.dart';
import 'pad_button.dart';

/// The pad itself: a left and a right cluster chosen by [layout], with
/// Select and Start between them. Always laid out left-to-right (a gamepad
/// doesn't mirror in Arabic) and sized to the space it gets, so it works in
/// portrait and landscape.
class GamepadControls extends StatelessWidget {
  const GamepadControls({
    super.key,
    required this.layout,
    required this.enabled,
    required this.onButton,
    required this.onStick,
  });

  final GamepadLayout layout;
  final bool enabled;
  final void Function(GamepadButton button, bool pressed) onButton;
  final void Function(StickSide side, int x, int y) onStick;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: LayoutBuilder(
        builder: (context, box) {
          // Two clusters plus a narrow middle column share the width.
          final cluster = math.min(
            math.min(box.maxWidth * 0.40, box.maxHeight * 0.92),
            260.0,
          );
          final small = (cluster * 0.22).clamp(36.0, 52.0);

          Widget stick(StickSide side) => Joystick(
            size: cluster,
            enabled: enabled,
            semanticLabel: l10n.joystickLabel(
              side == StickSide.left ? l10n.joystickLeft : l10n.joystickRight,
            ),
            onChanged: (x, y) => onStick(side, x, y),
          );

          final left = switch (layout) {
            GamepadLayout.dpadButtons => Dpad(
              size: cluster,
              enabled: enabled,
              onButton: onButton,
            ),
            _ => stick(StickSide.left),
          };
          final right = switch (layout) {
            GamepadLayout.twoJoysticks => stick(StickSide.right),
            _ => FaceButtons(
              size: cluster,
              enabled: enabled,
              onButton: onButton,
            ),
          };

          Widget centerKey(GamepadButton b, IconData icon, String label) =>
              PadButton(
                size: small,
                square: true,
                icon: icon,
                semanticLabel: label,
                enabled: enabled,
                onChanged: (pressed) => onButton(b, pressed),
              );

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              left,
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  centerKey(
                    GamepadButton.select,
                    CupertinoIcons.square_grid_2x2,
                    l10n.gamepadSelect,
                  ),
                  SizedBox(height: small * 0.4),
                  centerKey(
                    GamepadButton.start,
                    CupertinoIcons.play_fill,
                    l10n.gamepadStart,
                  ),
                ],
              ),
              right,
            ],
          );
        },
      ),
    );
  }
}
