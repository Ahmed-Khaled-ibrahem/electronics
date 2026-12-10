import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
import '../utils/responsive.dart';
import '../widgets/async_value_view.dart';
import 'models/reference_index.dart';
import 'content_providers.dart';
import 'widgets/credit_note.dart';
import 'widgets/item_tile.dart';
import '../widgets/app_sliver_nav_bar.dart';
import 'widgets/reference_message.dart';

/// The items of one folder.
class FolderScreen extends ConsumerWidget {
  const FolderScreen({super.key, required this.folderId});

  final String folderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = Localizations.localeOf(context).languageCode;
    final padding = pageHorizontalPadding(context);

    return CupertinoPageScaffold(
      child: AsyncValueView<ReferenceIndex>(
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
            return CupertinoPageScaffold(
              navigationBar: const CupertinoNavigationBar(),
              child: ReferenceMessage(
                icon: CupertinoIcons.folder,
                text: context.l10n.notFound,
              ),
            );
          }
          final items = index == ReferenceIndex.placeholder
              ? index.items.values.toList()
              : index.itemsIn(folder.id);
          final credit = folder.credit.resolve(lang);

          return CustomScrollView(
            slivers: [
              AppSliverNavBar(title: folder.title.resolve(lang)),
              if (items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ReferenceMessage(
                    icon: CupertinoIcons.folder,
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
                    itemCount: items.length + (credit.isEmpty ? 1 : 2),
                    separatorBuilder: (_, _) => AppSizes.sm.verticalSpace,
                    itemBuilder: (context, i) {
                      if (i == 0) {
                        return Text(
                          folder.description.resolve(lang),
                          style: context.textTheme.bodyMedium.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ).slideIn();
                      }
                      if (i > items.length) return CreditNote(text: credit);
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
