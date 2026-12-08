import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/extensions/context_extensions.dart';
import '../reference_providers.dart';
import '../../../core/widgets/app_icon_button.dart';

/// Star toggle for a reference item; pops when it changes.
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(
      referenceFavoritesProvider.select((ids) => ids.contains(itemId)),
    );
    return AppIconButton(
      semanticLabel: isFavorite
          ? context.l10n.removeFavorite
          : context.l10n.addFavorite,
      onPressed: () =>
          ref.read(referenceFavoritesProvider.notifier).toggle(itemId),
      icon: AnimatedSwitcher(
        duration: AppDurations.normal,
        transitionBuilder: (child, a) => ScaleTransition(
          scale: CurvedAnimation(parent: a, curve: AppCurves.emphasized),
          child: child,
        ),
        child: Icon(
          isFavorite ? CupertinoIcons.star_fill : CupertinoIcons.star,
          key: ValueKey(isFavorite),
          color: context.colors.primary,
        ),
      ),
    );
  }
}
