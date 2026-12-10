/// Common cell chemistries with their per-cell voltages.
enum BatteryChemistry {
  liIon(nominal: 3.6, full: 4.2, empty: 3.0),
  liFePo4(nominal: 3.2, full: 3.65, empty: 2.5),
  nimh(nominal: 1.2, full: 1.45, empty: 1.0),
  alkaline(nominal: 1.5, full: 1.6, empty: 0.9);

  const BatteryChemistry({
    required this.nominal,
    required this.full,
    required this.empty,
  });

  final double nominal;
  final double full;
  final double empty;
}
