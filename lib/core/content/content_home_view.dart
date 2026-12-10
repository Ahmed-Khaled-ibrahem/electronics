import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
import '../utils/responsive.dart';
import '../widgets/app_sliver_nav_bar.dart';
import '../widgets/async_value_view.dart';
import '../widgets/section_header.dart';
import '../widgets/sliver_auto_grid.dart';
import 'content_providers.dart';
import 'models/reference_index.dart';
import 'widgets/content_search_bar.dart';
import 'widgets/credit_note.dart';
import 'widgets/favorites_strip.dart';
import 'widgets/folder_card.dart';
import 'widgets/search_results.dart';

/// Home of one content section (Reference or Learn): search, favorites, the
/// section's folder grid and, for adapted content, its credit line.
class ContentHomeView extends ConsumerWidget {
  const ContentHomeView({
    super.key,
    required this.section,
    required this.title,
    required this.searchHint,
  });

  /// `RefFolder.sectionReference` or `RefFolder.sectionLearn`.
  final String section;
  final String title;
  final String searchHint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searching = ref.watch(
      contentQueryProvider(section).select((q) => q.trim().isNotEmpty),
    );
    final padding = pageHorizontalPadding(context);
    final lang = Localizations.localeOf(context).languageCode;

    return CupertinoPageScaffold(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: AsyncValueView<ReferenceIndex>(
          value: ref.watch(referenceIndexProvider),
          skeletonData: ReferenceIndex.placeholder,
          onRetry: () => ref.invalidate(referenceIndexProvider),
          builder: (index) {
            final folders = index == ReferenceIndex.placeholder
                ? index.folders
                : index.foldersIn(section);
            final credits = {
              for (final f in folders)
                if (f.credit.resolve(lang) case final c when c.isNotEmpty) c,
            };

            return CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                AppSliverNavBar(title: title),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    padding,
                    AppSizes.sm.h,
                    padding,
                    AppSizes.lg.h,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: ContentSearchBar(
                      section: section,
                      placeholder: searchHint,
                    ),
                  ),
                ),
                if (searching)
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    sliver: SearchResults(index: index, section: section),
                  )
                else ...[
                  SliverToBoxAdapter(
                    child: FavoritesStrip(index: index, section: section),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    sliver: SliverToBoxAdapter(
                      child: SectionHeader(title: context.l10n.folders),
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: padding),
                    sliver: SliverAutoGrid(
                      itemCount: folders.length,
                      spacing: AppSizes.md.r,
                      itemBuilder: (context, i) {
                        final folder = folders[i];
                        return FolderCard(
                          key: ValueKey(folder.id),
                          folder: folder,
                          count: index.countIn(folder.id),
                        ).slideIn(index: i);
                      },
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      padding,
                      0,
                      padding,
                      AppSizes.xxxl.h,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final c in credits) CreditNote(text: c),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
