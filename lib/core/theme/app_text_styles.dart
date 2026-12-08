import 'package:google_fonts/google_fonts.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

/// Digital "instrument" font for numeric results.
TextStyle digitalStyle({
  required double size,
  Color? color,
  FontWeight weight = FontWeight.w700,
}) => GoogleFonts.orbitron(
  fontSize: size,
  color: color,
  fontWeight: weight,
  letterSpacing: 0.5,
);

/// Monospace font for codes (SMD markings, hex/binary).
TextStyle monoStyle({
  required double size,
  Color? color,
  FontWeight weight = FontWeight.w600,
}) =>
    GoogleFonts.shareTechMono(fontSize: size, color: color, fontWeight: weight);
