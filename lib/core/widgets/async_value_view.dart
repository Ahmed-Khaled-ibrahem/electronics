import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'error_view.dart';

/// Renders a Riverpod [AsyncValue] with the app's unified states:
///
/// * loading → [builder] called with [skeletonData], wrapped in a skeleton,
///   so the placeholder matches the real layout exactly;
/// * error → [ErrorView] with an optional retry;
/// * data → [builder].
///
/// ```dart
/// AsyncValueView(
///   value: ref.watch(itemsProvider),
///   skeletonData: Item.placeholders,
///   onRetry: () => ref.invalidate(itemsProvider),
///   builder: (items) => ItemsList(items),
/// )
/// ```
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    super.key,
    required this.value,
    required this.skeletonData,
    required this.builder,
    this.onRetry,
  });

  final AsyncValue<T> value;
  final T skeletonData;
  final Widget Function(T data) builder;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return value.when(
      skipLoadingOnRefresh: false,
      data: builder,
      loading: () => Skeletonizer(child: builder(skeletonData)),
      error: (error, _) => ErrorView(onRetry: onRetry),
    );
  }
}
