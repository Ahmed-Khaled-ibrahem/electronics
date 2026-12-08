import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../models/calculator_type.dart';
import '../pages/calculator_pages.dart';

/// Shows the selected calculator page.
///
/// Performance: pages are built lazily on first visit and then kept alive
/// (inputs survive switching). Hidden pages have their tickers disabled, so
/// their animations stop. Switching plays a directional slide without
/// rebuilding the page.
class CalculatorStack extends StatefulWidget {
  const CalculatorStack({super.key, required this.selected});

  final CalculatorType selected;

  @override
  State<CalculatorStack> createState() => _CalculatorStackState();
}

class _CalculatorStackState extends State<CalculatorStack>
    with SingleTickerProviderStateMixin {
  late final Set<CalculatorType> _visited = {widget.selected};
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.normal,
    value: 1,
  );
  double _direction = 1;

  @override
  void didUpdateWidget(CalculatorStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _visited.add(widget.selected);
      _direction = widget.selected.index > oldWidget.selected.index ? 1 : -1;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppCurves.standard,
    );
    return SlideTransition(
      position: Tween(
        begin: Offset(0.06 * _direction * (rtl ? -1 : 1), 0),
        end: Offset.zero,
      ).animate(curved),
      child: IndexedStack(
        index: widget.selected.index,
        sizing: StackFit.expand,
        children: [
          for (final type in CalculatorType.values)
            _visited.contains(type)
                ? TickerMode(
                    enabled: type == widget.selected,
                    child: calculatorPage(type),
                  )
                : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
