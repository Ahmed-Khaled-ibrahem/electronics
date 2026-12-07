import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../models/reference_index.dart';
import '../reference_providers.dart';
import 'item_tile.dart';

/// Sliver list of search hits across all folders, or an empty state.
class SearchResults extends ConsumerWidget {
  const SearchResults({super.key, required this.index});

  final ReferenceIndex index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(referenceSearchProvider);
    final lang = Localizations.localeOf(context).languageCode;

    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: AppSizes.xxxl.h),
          child: Column(
            children: [
              Icon(
                Symbols.search_off_rounded,
                size: 56.r,
                color: context.colors.outline,
              ).popIn(),
              AppSizes.md.verticalSpace,
              Text(
                context.l10n.searchResults(0),
                style: context.textTheme.titleMedium,
              ),
              AppSizes.xs.verticalSpace,
              Text(
                context.l10n.noResultsHint,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall?.copyWith(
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
            style: context.textTheme.labelLarge?.copyWith(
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
