import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../../core/animations/app_animations.dart';
import '../../../../core/theme/app_text_styles.dart';

/// A 0805-style SMD resistor with its marking printed on top.
class SmdChipView extends StatelessWidget {
  const SmdChipView({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.4,
      child: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth * 0.7;
          final h = w / 2;
          return Center(
            child: Container(
              width: w,
              height: h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x61000000),
                    blurRadius: 16,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const _EndCap(),
                  Expanded(
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF2B2B2B),
                            Color(0xFF111111),
                            Color(0xFF1C1C1C),
                          ],
                        ),
                      ),
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: AppDurations.normal,
                          transitionBuilder: (child, a) => FadeTransition(
                            opacity: a,
                            child: ScaleTransition(
                              scale: Tween(begin: 0.8, end: 1.0).animate(a),
                              child: child,
                            ),
                          ),
                          child: Text(
                            code.isEmpty ? '---' : code,
                            key: ValueKey(code),
                            style:
                                monoStyle(
                                  size: (h * 0.42).clamp(16.0, 64.0),
                                  color: const Color(0xFFF2F2F2),
                                ).copyWith(
                                  letterSpacing: 3,
                                  shadows: const [
                                    Shadow(
                                      color: Color(0x3DFFFFFF),
                                      blurRadius: 6,
                                    ),
                                  ],
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const _EndCap(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EndCap extends StatelessWidget {
  const _EndCap();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22.r,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF5F5F5), Color(0xFFA8A8A8), Color(0xFFDADADA)],
        ),
      ),
    );
  }
}
