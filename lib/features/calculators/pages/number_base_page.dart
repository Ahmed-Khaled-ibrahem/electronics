import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../models/calculator_type.dart';
import '../widgets/common/calc_accent.dart';
import '../widgets/common/calc_section.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/common/calculator_page.dart';
import '../widgets/common/code_field.dart';
import '../widgets/common/mode_switch.dart';
import '../widgets/visuals/bit_grid.dart';

enum _Base {
  dec(10, 'DEC', r'[0-9]'),
  hex(16, 'HEX', r'[0-9a-fA-F]'),
  bin(2, 'BIN', r'[01]'),
  oct(8, 'OCT', r'[0-7]');

  const _Base(this.radix, this.short, this.allowed);

  final int radix;
  final String short;
  final String allowed;
}

class NumberBasePage extends StatefulWidget {
  const NumberBasePage({super.key});

  @override
  State<NumberBasePage> createState() => _NumberBasePageState();
}

class _NumberBasePageState extends State<NumberBasePage> {
  _Base _base = _Base.dec;
  int _bits = 8;
  int _value = 173;
  bool _overflow = false;
  bool _invalid = false;
  late final _text = TextEditingController(text: '$_value');

  int get _max => (1 << _bits) - 1;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _parse(String text) {
    if (text.isEmpty) {
      setState(() {
        _value = 0;
        _overflow = false;
        _invalid = false;
      });
      return;
    }
    final parsed = int.tryParse(text, radix: _base.radix);
    setState(() {
      _invalid = parsed == null;
      _overflow = parsed != null && (parsed > _max || parsed < 0);
      if (parsed != null && !_overflow) _value = parsed;
    });
  }

  void _syncText() =>
      _text.text = _value.toRadixString(_base.radix).toUpperCase();

  void _setBase(_Base b) {
    setState(() {
      _base = b;
      _overflow = false;
      _invalid = false;
    });
    _syncText();
  }

  void _setBits(int bits) {
    setState(() {
      _bits = bits;
      _value &= _max;
      _overflow = false;
    });
    _syncText();
  }

  void _toggle(int bit) {
    setState(() {
      _value ^= 1 << bit;
      _overflow = false;
      _invalid = false;
    });
    _syncText();
  }

  String _format(_Base b) {
    final raw = _value.toRadixString(b.radix).toUpperCase();
    if (b != _Base.bin) return raw;
    // Group binary into nibbles, padded to the bit width.
    final padded = raw.padLeft(_bits, '0');
    return [
      for (var i = 0; i < padded.length; i += 4) padded.substring(i, i + 4),
    ].join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accent = CalcAccent.of(context);
    final signed = _value >= (1 << (_bits - 1))
        ? _value - (1 << _bits)
        : _value;
    final names = {
      _Base.dec: l10n.decimal,
      _Base.hex: l10n.hexadecimal,
      _Base.bin: l10n.binary,
      _Base.oct: l10n.octal,
    };

    return CalculatorPage(
      type: CalculatorType.numberBase,
      formula: '173 = 0xAD = 0b1010 1101',
      children: [
        ModeSwitch(
          values: _Base.values,
          labels: [for (final b in _Base.values) b.short],
          selected: _base,
          onChanged: _setBase,
        ),
        CalcSection(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CodeField(
                controller: _text,
                allowed: RegExp(_base.allowed),
                keyboardType:
                    _base == _Base.dec ||
                        _base == _Base.bin ||
                        _base == _Base.oct
                    ? TextInputType.number
                    : TextInputType.text,
                error: _overflow || _invalid,
                onChanged: _parse,
              ),
              if (_overflow) ...[
                SizedBox(height: AppSizes.xs.h),
                Text(
                  l10n.tooLargeForBits(_bits),
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              ],
            ],
          ),
        ),
        CalcSection(
          title: l10n.tapBitsHint,
          trailing: SizedBox(
            width: 150.w.clamp(140.0, 200.0),
            child: ModeSwitch(
              values: const [8, 16, 32],
              labels: const ['8', '16', '32'],
              selected: _bits,
              onChanged: _setBits,
            ),
          ),
          child: BitGrid(
            value: _value,
            bits: _bits,
            color: accent,
            onToggle: _toggle,
          ),
        ),
        for (final b in _Base.values)
          _BaseRow(
            name: names[b]!,
            short: b.short,
            value: _format(b),
            highlighted: b == _base,
          ),
        _BaseRow(
          name: l10n.signedValue,
          short: 'INT$_bits',
          value: '$signed',
          highlighted: false,
        ),
      ],
    );
  }
}

class _BaseRow extends StatelessWidget {
  const _BaseRow({
    required this.name,
    required this.short,
    required this.value,
    required this.highlighted,
  });

  final String name;
  final String short;
  final String value;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final accent = CalcAccent.of(context);
    return PressableScale(
      onTap: () {
        Clipboard.setData(ClipboardData(text: value.replaceAll(' ', '')));
        AppToast.success(context.l10n.copied);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(AppSizes.md.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg.r),
          gradient: highlighted
              ? LinearGradient(
                  colors: [
                    accent.withValues(alpha: 0.25),
                    accent.withValues(alpha: 0.06),
                  ],
                )
              : null,
          color: highlighted ? null : context.colors.surfaceContainerLow,
          border: Border.all(
            color: highlighted
                ? accent
                : context.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 52.r,
              padding: EdgeInsets.symmetric(vertical: AppSizes.xs.h),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppSizes.radiusSm.r),
              ),
              child: Text(
                short,
                style: context.textTheme.labelSmall?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            AppSizes.md.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        value,
                        style: monoStyle(
                          size: 18.sp,
                          color: highlighted
                              ? accent
                              : context.colors.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Symbols.content_copy_rounded,
              size: 18.r,
              color: context.colors.outline,
            ),
          ],
        ),
      ),
    );
  }
}
