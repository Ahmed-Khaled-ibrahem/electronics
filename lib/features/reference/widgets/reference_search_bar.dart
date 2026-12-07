import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/animations/app_animations.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../reference_providers.dart';

/// Search field bound to [referenceQueryProvider], with an animated clear button.
class ReferenceSearchBar extends ConsumerStatefulWidget {
  const ReferenceSearchBar({super.key});

  @override
  ConsumerState<ReferenceSearchBar> createState() => _ReferenceSearchBarState();
}

class _ReferenceSearchBarState extends ConsumerState<ReferenceSearchBar> {
  late final _controller = TextEditingController(
    text: ref.read(referenceQueryProvider),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _set(String value) =>
      ref.read(referenceQueryProvider.notifier).set(value);

  @override
  Widget build(BuildContext context) {
    final hasText = ref.watch(referenceQueryProvider).isNotEmpty;
    return TextField(
      controller: _controller,
      onChanged: _set,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: context.l10n.referenceSearchHint,
        prefixIcon: const Icon(Symbols.search_rounded),
        suffixIcon: AnimatedScale(
          scale: hasText ? 1 : 0,
          duration: AppDurations.normal,
          curve: AppCurves.emphasized,
          child: IconButton(
            tooltip: context.l10n.clearSearch,
            icon: const Icon(Symbols.close_rounded),
            onPressed: () {
              _controller.clear();
              _set('');
              FocusScope.of(context).unfocus();
            },
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSizes.lg.w,
          vertical: AppSizes.md.h,
        ),
      ),
    );
  }
}
