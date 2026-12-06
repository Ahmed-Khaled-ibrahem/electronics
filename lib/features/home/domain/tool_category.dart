/// A top-level section of the app shown on the home screen.
enum ToolCategoryType { calculators, reference, learning, tools }

class ToolCategory {
  const ToolCategory({required this.type, required this.itemCount});

  final ToolCategoryType type;
  final int itemCount;

  /// Fake data rendered under the skeleton while the real data loads.
  static const List<ToolCategory> placeholders = [
    ToolCategory(type: ToolCategoryType.calculators, itemCount: 0),
    ToolCategory(type: ToolCategoryType.reference, itemCount: 0),
    ToolCategory(type: ToolCategoryType.learning, itemCount: 0),
    ToolCategory(type: ToolCategoryType.tools, itemCount: 0),
  ];
}
