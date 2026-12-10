import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../animations/app_animations.dart';
import '../constants/app_sizes.dart';
import '../extensions/context_extensions.dart';
import '../utils/responsive.dart';
import '../widgets/app_skeleton.dart';
import '../widgets/error_view.dart';
import 'content_providers.dart';
import 'widgets/credit_note.dart';
import 'widgets/favorite_button.dart';
import 'widgets/part_photo.dart';
import 'widgets/ref_block_view.dart';
import 'widgets/reference_message.dart';
import 'widgets/tag_chip.dart';
import '../widgets/app_sliver_nav_bar.dart';
import '../widgets/app_divider.dart';

/// One reference article: title, folder, tags, part photo, then its content
/// blocks.
class ItemScreen extends ConsumerWidget {
  const ItemScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = Localizations.localeOf(context).languageCode;
    final index = ref.watch(referenceIndexProvider).value;
    final meta = index?.items[itemId];
    final content = ref.watch(referenceItemProvider(itemId));
    final padding = pageHorizontalPadding(context);
    final credit = meta == null
        ? ''
        : index?.folder(meta.folder)?.credit.resolve(lang) ?? '';

    if (index != null && meta == null) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(),
        child: ReferenceMessage(
          icon: CupertinoIcons.doc_text_search,
          text: context.l10n.notFound,
        ),
      );
    }

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: [
          AppSliverNavBar(
            title: meta?.title.resolve(lang) ?? '',
            trailing: FavoriteButton(itemId: itemId),
          ),
          if (meta != null)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (index?.folder(meta.folder) case final folder?)
                      Text(
                        folder.title.resolve(lang),
                        style: context.textTheme.labelLarge.copyWith(
                          color: context.colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    if (meta.summary.resolve(lang) case final s
                        when s.isNotEmpty) ...[
                      AppSizes.xs.verticalSpace,
                      Text(
                        s,
                        style: context.textTheme.bodyLarge.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (meta.tags.isNotEmpty) ...[
                      AppSizes.sm.verticalSpace,
                      Wrap(
                        spacing: AppSizes.xs.w,
                        runSpacing: AppSizes.xs.h,
                        children: [
                          for (final t in meta.tags) TagChip(label: t),
                        ],
                      ),
                    ],
                    if (meta.image != null) ...[
                      AppSizes.lg.verticalSpace,
                      PartPhoto(item: meta),
                    ],
                    const AppDivider(height: 32),
                  ],
                ).slideIn(),
              ),
            ),
          ...switch (content) {
            AsyncData(:final value) => [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  padding,
                  0,
                  padding,
                  AppSizes.xxxl.h,
                ),
                sliver: SliverList.separated(
                  itemCount: value.length + (credit.isEmpty ? 0 : 1),
                  separatorBuilder: (_, _) => AppSizes.lg.verticalSpace,
                  itemBuilder: (context, i) => i == value.length
                      ? CreditNote(text: credit)
                      : RepaintBoundary(
                          child: RefBlockView(block: value[i])
                              .slideIn(index: i),
                        ),
                ),
              ),
            ],
            AsyncError() => [
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(
                  onRetry: () => ref.invalidate(referenceItemProvider(itemId)),
                ),
              ),
            ],
            _ => [
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                sliver: SliverToBoxAdapter(
                  child: AppSkeleton(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < 4; i++) ...[
                          Text(
                            'Loading the reference article content line',
                            style: context.textTheme.bodyLarge,
                          ),
                          AppSizes.sm.verticalSpace,
                        ],
                        Container(
                          height: 160.h,
                          decoration: BoxDecoration(
                            color: context.colors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(
                              AppSizes.radiusLg.r,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          },
        ],
      ),
    );
  }
}
