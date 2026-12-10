import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../extensions/context_extensions.dart';
import '../content_providers.dart';

/// Search field bound to [contentQueryProvider] of one [section].
class ContentSearchBar extends ConsumerStatefulWidget {
  const ContentSearchBar({
    super.key,
    required this.section,
    required this.placeholder,
  });

  final String section;
  final String placeholder;

  @override
  ConsumerState<ContentSearchBar> createState() => _ContentSearchBarState();
}

class _ContentSearchBarState extends ConsumerState<ContentSearchBar> {
  late final _controller = TextEditingController(
    text: ref.read(contentQueryProvider(widget.section)),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _set(String value) =>
      ref.read(contentQueryProvider(widget.section).notifier).set(value);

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
      placeholder: widget.placeholder,
      style: context.textTheme.bodyLarge,
    );
  }
}
