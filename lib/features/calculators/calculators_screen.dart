import 'package:material_ui/material_ui.dart';

import '../../core/extensions/context_extensions.dart';
import 'models/calculator_type.dart';
import 'widgets/calculator_selector.dart';
import 'widgets/calculator_stack.dart';

class CalculatorsScreen extends StatefulWidget {
  const CalculatorsScreen({super.key, this.initial = CalculatorType.ohmsLaw});

  final CalculatorType initial;

  @override
  State<CalculatorsScreen> createState() => _CalculatorsScreenState();
}

class _CalculatorsScreenState extends State<CalculatorsScreen> {
  late CalculatorType _selected = widget.initial;

  void _select(CalculatorType type) {
    if (type == _selected) return;
    FocusScope.of(context).unfocus();
    setState(() => _selected = type);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.calculators)),
      body: Column(
        children: [
          CalculatorSelector(selected: _selected, onSelected: _select),
          Expanded(child: CalculatorStack(selected: _selected)),
        ],
      ),
    );
  }
}
