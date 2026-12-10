/// The text lines the gamepad sends. Every message is one short line ending
/// in `\n`, so a sketch can read it with `readStringUntil('\n')` and it is
/// readable in any serial monitor. Keep in sync with the `ble-gamepad-esp32`
/// Reference article.
///
/// | Line        | Meaning                                         |
/// |-------------|-------------------------------------------------|
/// | `BA1` `BA0` | button A pressed / released                     |
/// | `JL:35,-80` | left stick at x = 35, y = −80 (−100…100, up = +) |
/// | `JR:0,0`    | right stick released (back to center)           |
abstract final class GamepadProtocol {
  static String button(GamepadButton b, {required bool pressed}) =>
      'B${b.code}${pressed ? 1 : 0}\n';

  static String stick(StickSide side, int x, int y) => 'J${side.code}:$x,$y\n';
}

/// Every button, with the single letter sent for it.
enum GamepadButton {
  up('U'),
  down('D'),
  left('L'),
  right('R'),
  a('A'),
  b('B'),
  x('X'),
  y('Y'),
  start('S'),
  select('E');

  const GamepadButton(this.code);

  final String code;
}

enum StickSide {
  left('L'),
  right('R');

  const StickSide(this.code);

  final String code;
}
