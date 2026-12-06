import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/home_repository.dart';
import '../../domain/tool_category.dart';

final toolCategoriesProvider = FutureProvider<List<ToolCategory>>(
  (ref) => ref.watch(homeRepositoryProvider).getCategories(),
);
