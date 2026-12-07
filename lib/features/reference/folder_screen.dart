import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/animations/app_animations.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/async_value_view.dart';
import 'models/reference_index.dart';
import 'reference_providers.dart';
import 'widgets/folder_card.dart';
import 'widgets/item_tile.dart';
import 'widgets/ref_icons.dart';
import 'widgets/reference_message.dart';

/// The items of one folder.
class FolderScreen extends ConsumerWidget {
  const FolderScreen({super.key, required this.folderId});

  final String folderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = Localizations.localeOf(context).languageCode;
    final padding = pageHorizontalPadding(context);

    return Scaffold(
      body: AsyncValueView<ReferenceIndex>(
        value: ref.watch(referenceIndexProvider),
        skeletonData: ReferenceIndex.placeholder,
        onRetry: () => ref.invalidate(referenceIndexProvider),
        builder: (index) {
          final folder =
              index.folder(folderId) ??
              (index == ReferenceIndex.placeholder
                  ? index.folders.first
                  : null);
          if (folder == null) {
            return Scaffold(
              appBar: AppBar(),
              body: ReferenceMessage(
                icon: Symbols.folder_off_rounded,
                text: context.l10n.notFound,
              ),
            );
          }
          final items = index == ReferenceIndex.placeholder
              ? index.items.values.toList()
              : index.itemsIn(folder.id);

          return CustomScrollView(
            slivers: [
              SliverAppBar.medium(
                title: Row(
                  children: [
                    Hero(
                      tag: FolderCard.heroTag(folder.id),
                      child: Container(
                        padding: EdgeInsets.all(AppSizes.xs.r),
                        decoration: BoxDecoration(
                          color: context.colors.primaryContainer,
                          borderRadius: BorderRadius.circular(
                            AppSizes.radiusSm.r,
                          ),
                        ),
                        child: Icon(
                          refIcon(folder.icon),
                          fill: 1,
                          size: AppSizes.iconSm.r,
                          color: context.colors.onPrimaryContainer,
                        ),
                      ),
                    ),
                    AppSizes.sm.horizontalSpace,
                    Flexible(
                      child: Text(
                        folder.title.resolve(lang),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              if (items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ReferenceMessage(
                    icon: Symbols.folder_open_rounded,
                    text: context.l10n.emptyFolder,
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    padding,
                    AppSizes.sm.h,
                    padding,
                    AppSizes.xxxl.h,
                  ),
                  sliver: SliverList.separated(
                    itemCount: items.length + 1,
                    separatorBuilder: (_, _) => AppSizes.sm.verticalSpace,
                    itemBuilder: (context, i) {
                      if (i == 0) {
                        return Text(
                          folder.description.resolve(lang),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ).slideIn();
                      }
                      final item = items[i - 1];
                      return ItemTile(
                        key: ValueKey(item.id),
                        item: item,
                      ).slideIn(index: i);
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
