import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';

/// Four bars showing signal strength from an RSSI in dBm. Bars light up
/// with an animated color change as the reading moves.
class SignalBars extends StatelessWidget {
  const SignalBars({super.key, required this.rssi});

  final int? rssi;

  int get _level => switch (rssi) {
    null => 0,
    >= -60 => 4,
    >= -70 => 3,
    >= -80 => 2,
    >= -90 => 1,
    _ => 0,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final level = _level;
    return Semantics(
      label: rssi == null ? null : '$rssi dBm',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < 4; i++)
            AnimatedContainer(
              duration: AppDurations.normal,
              margin: const EdgeInsetsDirectional.only(start: 2),
              width: 3.5,
              height: 5.0 + i * 3,
              decoration: BoxDecoration(
                color: i < level ? colors.primary : colors.outlineVariant,
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
        ],
      ),
    );
  }
}
