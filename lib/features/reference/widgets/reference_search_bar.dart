import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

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
    // Native iOS search field (rounded gray capsule, built-in clear button).
    return CupertinoSearchTextField(
      controller: _controller,
      onChanged: _set,
      onSuffixTap: () {
        _controller.clear();
        _set('');
        FocusScope.of(context).unfocus();
      },
      placeholder: context.l10n.referenceSearchHint,
      style: context.textTheme.bodyLarge,
    );
  }
}
