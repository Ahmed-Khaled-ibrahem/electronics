import 'package:cupertino_ui/cupertino_ui.dart';

import '../../logic/si.dart';

/// Holds a value field's text and selected SI prefix.
///
/// If the typed text carries its own SI letter ("4k7", "100n"), that wins
/// over the selected prefix.
class SiController extends ChangeNotifier {
  SiController({required this.prefixes, SiPrefix? prefix, String text = ''})
    : text = TextEditingController(text: text),
      _prefix =
          prefix ??
          (prefixes.contains(SiPrefix.none) ? SiPrefix.none : prefixes.first);

  final List<SiPrefix> prefixes;
  final TextEditingController text;
  SiPrefix _prefix;

  SiPrefix get prefix => _prefix;

  set prefix(SiPrefix value) {
    if (value == _prefix) return;
    _prefix = value;
    notifyListeners();
  }

  bool get isEmpty => text.text.trim().isEmpty;

  /// Value in base units, or null when empty/invalid.
  double? get value {
    final parsed = parseSi(text.text);
    if (parsed == null) return null;
    return parsed.hasPrefix ? parsed.value : parsed.value * _prefix.factor;
  }

  bool get isInvalid => !isEmpty && value == null;

  /// Writes a computed value, picking the best prefix. Does not count as a
  /// user edit (no onChanged).
  void setValue(double? v) {
    if (v == null || !v.isFinite) {
      text.text = '';
    } else {
      final (mantissa, p) = splitSi(v, prefixes);
      _prefix = p;
      text.text = formatPlain(mantissa);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }
}
