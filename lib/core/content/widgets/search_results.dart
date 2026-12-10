import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../animations/app_animations.dart';
import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../models/reference_index.dart';
import '../content_providers.dart';
import 'item_tile.dart';

/// Sliver list of search hits in one [section], or an empty state.
class SearchResults extends ConsumerWidget {
  const SearchResults({super.key, required this.index, required this.section});

  final ReferenceIndex index;
  final String section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(contentSearchProvider(section));
    final lang = Localizations.localeOf(context).languageCode;

    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: AppSizes.xxxl.h),
          child: Column(
            children: [
              Icon(
                CupertinoIcons.zoom_out,
                size: 56.r,
                color: context.colors.outline,
              ).popIn(),
              AppSizes.md.verticalSpace,
              Text(
                context.l10n.searchResults(0),
                style: context.textTheme.titleSmall,
              ),
              AppSizes.xs.verticalSpace,
              Text(
                context.l10n.noResultsHint,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverList.separated(
      itemCount: results.length + 1,
      separatorBuilder: (_, _) => AppSizes.sm.verticalSpace,
      itemBuilder: (context, i) {
        if (i == 0) {
          return Text(
            context.l10n.searchResults(results.length),
            style: context.textTheme.labelLarge.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          );
        }
        final item = results[i - 1];
        return ItemTile(
          key: ValueKey(item.id),
          item: item,
          folderLabel: index.folder(item.folder)?.title.resolve(lang),
        ).slideIn(index: i);
      },
    );
  }
}
