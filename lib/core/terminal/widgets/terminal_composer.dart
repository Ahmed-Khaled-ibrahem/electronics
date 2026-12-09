import 'dart:convert';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../animations/app_animations.dart';
import '../../extensions/context_extensions.dart';
import '../../theme/app_text_styles.dart';
import '../terminal_settings_provider.dart';
import 'line_ending_button.dart';

/// Input row: line-ending picker, text field and send button. The text is
/// encoded as UTF-8 with the chosen line ending appended.
class TerminalComposer extends ConsumerStatefulWidget {
  const TerminalComposer({
    super.key,
    required this.terminalId,
    required this.enabled,
    required this.onSend,
  });

  final String terminalId;
  final bool enabled;

  /// Returns true when the bytes were written, so the field is cleared.
  final Future<bool> Function(List<int> bytes) onSend;

  @override
  ConsumerState<TerminalComposer> createState() => _TerminalComposerState();
}

class _TerminalComposerState extends ConsumerState<TerminalComposer> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  bool get _canSend =>
      widget.enabled && !_sending && _controller.text.isNotEmpty;

  Future<void> _send() async {
    if (!_canSend) return;
    final ending = ref
        .read(terminalSettingsProvider(widget.terminalId))
        .lineEnding;
    setState(() => _sending = true);
    final ok = await widget.onSend(
      utf8.encode(_controller.text + ending.value),
    );
    if (!mounted) return;
    setState(() => _sending = false);
    if (ok) _controller.clear();
    _focus.requestFocus(); // keep typing commands without tapping again
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.bar,
        border: Border(
          top: BorderSide(color: colors.outlineVariant, width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 6),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 4, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              LineEndingButton(terminalId: widget.terminalId),
              Expanded(
                child: CupertinoTextField(
                  controller: _controller,
                  focusNode: _focus,
                  enabled: widget.enabled,
                  placeholder: widget.enabled
                      ? context.l10n.terminalMessageHint
                      : context.l10n.terminalNotConnected,
                  textDirection: TextDirection.ltr,
                  autocorrect: false,
                  enableSuggestions: false,
                  textCapitalization: TextCapitalization.none,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _send(),
                  minLines: 1,
                  maxLines: 4,
                  style: monoStyle(
                    size: 16,
                    color: colors.onSurface,
                    weight: FontWeight.w500,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: colors.outlineVariant,
                      width: 0.5,
                    ),
                  ),
                ),
              ),
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                minimumSize: const Size(44, 40),
                onPressed: _canSend ? _send : null,
                child: AnimatedScale(
                  scale: _canSend ? 1 : 0.85,
                  duration: AppDurations.normal,
                  curve: AppCurves.emphasized,
                  child: _sending
                      ? const CupertinoActivityIndicator()
                      : Icon(
                          CupertinoIcons.arrow_up_circle_fill,
                          size: 32,
                          semanticLabel: context.l10n.terminalSend,
                          color: _canSend ? colors.primary : colors.outline,
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
