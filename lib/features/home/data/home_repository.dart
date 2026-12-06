import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/tool_category.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepository(),
);

/// Local, offline data source for the home screen.
class HomeRepository {
  Future<List<ToolCategory>> getCategories() async {
    // Simulated latency so the skeleton state is visible; remove once real
    // data (local DB / assets) is wired in.
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return const [
      ToolCategory(type: ToolCategoryType.calculators, itemCount: 14),
      ToolCategory(type: ToolCategoryType.reference, itemCount: 7),
      ToolCategory(type: ToolCategoryType.learning, itemCount: 5),
      ToolCategory(type: ToolCategoryType.tools, itemCount: 8),
    ];
  }
}
