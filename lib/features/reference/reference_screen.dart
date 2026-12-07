import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/section_header.dart';
import 'models/reference_index.dart';
import 'reference_providers.dart';
import 'widgets/favorites_strip.dart';
import 'widgets/folder_card.dart';
import 'widgets/reference_search_bar.dart';
import 'widgets/search_results.dart';

/// Reference home: search, favorites, and the folder grid. All content comes
/// from `assets/reference/` (see its README).
class ReferenceScreen extends ConsumerWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searching = ref.watch(
      referenceQueryProvider.select((q) => q.trim().isNotEmpty),
    );
    final padding = pageHorizontalPadding(context);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.reference)),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: AsyncValueView<ReferenceIndex>(
          value: ref.watch(referenceIndexProvider),
          skeletonData: ReferenceIndex.placeholder,
          onRetry: () => ref.invalidate(referenceIndexProvider),
          builder: (index) => CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  padding,
                  AppSizes.sm.h,
                  padding,
                  AppSizes.lg.h,
                ),
                sliver: const SliverToBoxAdapter(child: ReferenceSearchBar()),
              ),
              if (searching)
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  sliver: SearchResults(index: index),
                )
              else ...[
                SliverToBoxAdapter(child: FavoritesStrip(index: index)),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  sliver: SliverToBoxAdapter(
                    child: SectionHeader(title: context.l10n.folders),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    padding,
                    0,
                    padding,
                    AppSizes.xxxl.h,
                  ),
                  sliver: SliverGrid.builder(
                    itemCount: index.folders.length,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      mainAxisExtent: 168.h.clamp(150.0, 190.0),
                      mainAxisSpacing: AppSizes.md.h,
                      crossAxisSpacing: AppSizes.md.w,
                    ),
                    itemBuilder: (context, i) {
                      final folder = index.folders[i];
                      return FolderCard(
                        key: ValueKey(folder.id),
                        folder: folder,
                        count: index.countIn(folder.id),
                      ).slideIn(index: i);
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
