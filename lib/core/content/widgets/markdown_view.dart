import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:cupertino_ui/cupertino_ui.dart';

import '../../constants/app_sizes.dart';
import '../../extensions/context_extensions.dart';
import '../../router/app_routes.dart';
import '../../theme/app_text_styles.dart';
import '../../utils/launcher.dart';
import 'blocks/code_card.dart';
import 'ref_image.dart';
import '../../widgets/app_divider.dart';

/// Renders GitHub-flavored Markdown with the app's theme (no legacy
/// flutter/material packages). Supports headings, paragraphs, bold/italic/
/// strike, inline code, links, images, lists (nested), quotes, tables, rules.
///
/// The text is parsed once per change; link recognizers are owned and
/// disposed here.
class MarkdownView extends StatefulWidget {
  const MarkdownView({super.key, required this.markdown, this.textColor});

  final String markdown;

  /// Overrides the body text color (used inside callouts).
  final Color? textColor;

  @override
  State<MarkdownView> createState() => _MarkdownViewState();
}

class _MarkdownViewState extends State<MarkdownView> {
  late List<md.Node> _nodes = _parse();
  final List<TapGestureRecognizer> _recognizers = [];

  List<md.Node> _parse() => md.Document(
    extensionSet: md.ExtensionSet.gitHubFlavored,
    encodeHtml: false,
  ).parse(widget.markdown);

  @override
  void didUpdateWidget(MarkdownView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.markdown != widget.markdown) _nodes = _parse();
  }

  @override
  void dispose() {
    _disposeRecognizers();
    super.dispose();
  }

  void _disposeRecognizers() {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
  }

  @override
  Widget build(BuildContext context) {
    _disposeRecognizers();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: _blocks(context, _nodes),
    );
  }

  TextStyle get _body => context.textTheme.bodyLarge.copyWith(
    height: 1.6,
    color: widget.textColor ?? context.colors.onSurface,
  );

  List<Widget> _blocks(BuildContext context, List<md.Node> nodes) {
    final out = <Widget>[];
    for (final node in nodes) {
      final w = _block(context, node);
      if (w == null) continue;
      if (out.isNotEmpty) out.add(AppSizes.md.verticalSpace);
      out.add(w);
    }
    return out;
  }

  Widget? _block(BuildContext context, md.Node node) {
    if (node is md.Text) {
      final text = node.text.trim();
      return text.isEmpty ? null : Text(text, style: _body);
    }
    if (node is! md.Element) return null;
    final children = node.children ?? const <md.Node>[];
    final t = context.textTheme;

    switch (node.tag) {
      case 'h1' || 'h2' || 'h3' || 'h4' || 'h5' || 'h6':
        final style = switch (node.tag) {
          'h1' => t.headlineSmall,
          'h2' => t.titleLarge,
          'h3' => t.titleMedium,
          _ => t.titleSmall,
        }.copyWith(fontWeight: FontWeight.w800, color: widget.textColor);
        return Padding(
          padding: EdgeInsets.only(top: AppSizes.sm.h),
          child: Text.rich(TextSpan(children: _inline(children, style))),
        );
      case 'p':
        // A paragraph of only images (one per line) shows them full size.
        final images = children
            .whereType<md.Element>()
            .where((e) => e.tag == 'img')
            .toList();
        if (images.isNotEmpty &&
            children.every(
              (c) =>
                  (c is md.Element && c.tag == 'img') ||
                  (c is md.Text && c.text.trim().isEmpty),
            )) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSizes.md.h,
            children: [
              for (final img in images)
                RefImage(
                  src: img.attributes['src'] ?? '',
                  alt: img.attributes['alt'],
                ),
            ],
          );
        }
        return Text.rich(TextSpan(children: _inline(children, _body)));
      case 'ul' || 'ol':
        return _list(context, node);
      case 'blockquote':
        return Container(
          padding: EdgeInsetsDirectional.only(start: AppSizes.md.w),
          decoration: BoxDecoration(
            border: BorderDirectional(
              start: BorderSide(color: context.colors.primary, width: 3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _blocks(context, children),
          ),
        );
      case 'pre':
        final code = children.isNotEmpty ? children.first : null;
        final lang = code is md.Element
            ? (code.attributes['class'] ?? '').replaceFirst('language-', '')
            : '';
        return CodeCard(
          language: lang,
          code: (code?.textContent ?? '').trimRight(),
        );
      case 'table':
        return _table(context, node);
      case 'hr':
        return const AppDivider(height: 16);
      default:
        return Text.rich(TextSpan(children: _inline(children, _body)));
    }
  }

  Widget _list(BuildContext context, md.Element list) {
    final ordered = list.tag == 'ol';
    final start = int.tryParse(list.attributes['start'] ?? '') ?? 1;
    final items = (list.children ?? const []).whereType<md.Element>().toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, item) in items.indexed)
          Padding(
            padding: EdgeInsets.only(bottom: AppSizes.xs.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24.w,
                  child: ordered
                      ? Text(
                          '${start + i}.',
                          style: _body.copyWith(
                            color: context.colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.only(top: 10.h),
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: context.colors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                ),
                Expanded(child: _listItem(context, item)),
              ],
            ),
          ),
      ],
    );
  }

  /// A list item holds either inline nodes (tight list) or blocks.
  Widget _listItem(BuildContext context, md.Element item) {
    final children = item.children ?? const <md.Node>[];
    final inline = <md.Node>[];
    final widgets = <Widget>[];
    void flush() {
      if (inline.isEmpty) return;
      widgets.add(Text.rich(TextSpan(children: _inline(inline, _body))));
      inline.clear();
    }

    for (final c in children) {
      if (c is md.Element &&
          const {
            'p',
            'ul',
            'ol',
            'pre',
            'blockquote',
            'table',
          }.contains(c.tag)) {
        flush();
        final w = _block(context, c);
        if (w != null) widgets.add(w);
      } else {
        inline.add(c);
      }
    }
    flush();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: widgets,
    );
  }

  Widget _table(BuildContext context, md.Element table) {
    final rows = <(bool header, List<md.Element> cells)>[];
    for (final section
        in (table.children ?? const []).whereType<md.Element>()) {
      for (final tr in (section.children ?? const []).whereType<md.Element>()) {
        rows.add((
          section.tag == 'thead',
          (tr.children ?? const []).whereType<md.Element>().toList(),
        ));
      }
    }
    final colors = context.colors;
    final header = _body.copyWith(fontWeight: FontWeight.w700);
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd.r),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Table(
          defaultColumnWidth: const IntrinsicColumnWidth(),
          border: TableBorder.all(color: colors.outlineVariant),
          children: [
            for (final (i, (isHeader, cells)) in rows.indexed)
              TableRow(
                decoration: BoxDecoration(
                  color: isHeader
                      ? colors.primary.withValues(alpha: 0.08)
                      : i.isOdd
                      ? colors.surfaceContainerLow
                      : null,
                ),
                children: [
                  for (final cell in cells)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.md.w,
                        vertical: AppSizes.sm.h,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 240.w),
                        child: Text.rich(
                          TextSpan(
                            children: _inline(
                              cell.children ?? const [],
                              isHeader ? header : _body,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  /// [link] is passed down to the leaf spans: taps are hit-tested on the
  /// innermost span, so a recognizer on a parent span would never fire.
  List<InlineSpan> _inline(
    List<md.Node> nodes,
    TextStyle style, {
    TapGestureRecognizer? link,
  }) {
    final colors = context.colors;
    return [
      for (final node in nodes)
        if (node is md.Text)
          TextSpan(text: node.text, style: style, recognizer: link)
        else if (node is md.Element)
          switch (node.tag) {
            'strong' => TextSpan(
              children: _inline(
                node.children ?? const [],
                style.copyWith(fontWeight: FontWeight.w700),
                link: link,
              ),
            ),
            'em' => TextSpan(
              children: _inline(
                node.children ?? const [],
                style.copyWith(fontStyle: FontStyle.italic),
                link: link,
              ),
            ),
            'del' => TextSpan(
              children: _inline(
                node.children ?? const [],
                style.copyWith(decoration: TextDecoration.lineThrough),
                link: link,
              ),
            ),
            'code' => TextSpan(
              text: ' ${node.textContent} ',
              recognizer: link,
              style:
                  monoStyle(
                    size: (style.fontSize ?? 14) * 0.95,
                    color: colors.primary,
                  ).copyWith(
                    backgroundColor: colors.primary.withValues(alpha: 0.08),
                  ),
            ),
            'a' => TextSpan(
              children: _inline(
                node.children ?? const [],
                style.copyWith(
                  color: colors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: colors.primary,
                ),
                link: _link(node.attributes['href']),
              ),
            ),
            'br' => TextSpan(text: '\n', style: style, recognizer: link),
            'img' => WidgetSpan(
              child: RefImage(
                src: node.attributes['src'] ?? '',
                alt: node.attributes['alt'],
                height: 80.h,
              ),
            ),
            _ => TextSpan(
              children: _inline(node.children ?? const [], style, link: link),
            ),
          },
    ];
  }

  TapGestureRecognizer? _link(String? href) {
    if (href == null || href.isEmpty) return null;
    final l10n = context.l10n;
    // `ref:<item-id>` opens another article (see assets/reference/README.md).
    final itemId = href.startsWith('ref:') ? href.substring(4) : null;
    final r = TapGestureRecognizer()
      ..onTap = () => itemId != null
          ? context.pushNamed(
              AppRoutes.contentItem,
              pathParameters: {'itemId': itemId},
            )
          : Launcher.openUrl(href, l10n);
    _recognizers.add(r);
    return r;
  }
}
