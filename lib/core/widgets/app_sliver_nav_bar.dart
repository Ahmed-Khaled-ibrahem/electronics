import 'package:cupertino_ui/cupertino_ui.dart';

import '../extensions/context_extensions.dart';

/// iOS large-title navigation bar whose title wraps onto several lines
/// instead of being cut off (`CupertinoSliverNavigationBar` is single-line).
///
/// The title is measured with the real font, language and text scale, so
/// the header is exactly as tall as it needs to be. Scrolling slides the
/// large title under the pinned bar, and a one-line title fades into the
/// bar once it is collapsed, like the native large title.
class AppSliverNavBar extends StatelessWidget {
  const AppSliverNavBar({
    super.key,
    required this.title,
    this.trailing,
    this.maxTitleLines = 3,
  });

  final String title;
  final Widget? trailing;
  final int maxTitleLines;

  static const double _barHeight = 44;
  static const double _hPadding = 16;
  static const double _titleTop = 2;
  static const double _titleBottom = 8;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final style = CupertinoTheme.of(context).textTheme.navLargeTitleTextStyle;
    final direction = Directionality.of(context);

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final titleWidth =
            constraints.crossAxisExtent -
            2 * _hPadding -
            media.padding.horizontal;
        final painter = TextPainter(
          text: TextSpan(text: title, style: style),
          textDirection: direction,
          textScaler: media.textScaler,
          maxLines: maxTitleLines,
          ellipsis: '…',
        )..layout(maxWidth: titleWidth.clamp(0, double.infinity));
        final titleHeight = painter.height;
        painter.dispose();

        return SliverPersistentHeader(
          pinned: true,
          delegate: _NavBarDelegate(
            title: title,
            trailing: trailing,
            maxTitleLines: maxTitleLines,
            style: style,
            topPadding: media.padding.top,
            largeTitleExtent: _titleTop + titleHeight + _titleBottom,
            background: context.colors.surface,
            collapsedBackground: context.colors.bar,
            separator: context.colors.outlineVariant,
          ),
        );
      },
    );
  }
}

class _NavBarDelegate extends SliverPersistentHeaderDelegate {
  _NavBarDelegate({
    required this.title,
    required this.trailing,
    required this.maxTitleLines,
    required this.style,
    required this.topPadding,
    required this.largeTitleExtent,
    required this.background,
    required this.collapsedBackground,
    required this.separator,
  });

  final String title;
  final Widget? trailing;
  final int maxTitleLines;
  final TextStyle style;
  final double topPadding;
  final double largeTitleExtent;
  final Color background;
  final Color collapsedBackground;
  final Color separator;

  double get _bar => topPadding + AppSliverNavBar._barHeight;

  @override
  double get minExtent => _bar;

  @override
  double get maxExtent => _bar + largeTitleExtent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final progress = (shrinkOffset / largeTitleExtent).clamp(0.0, 1.0);
    final collapsed = progress >= 1;
    // The small title appears over the last part of the collapse.
    final smallTitleAlpha = ((progress - 0.7) / 0.3).clamp(0.0, 1.0);
    final textColor = style.color ?? context.colors.onSurface;

    return ClipRect(
      child: Stack(
        children: [
          Positioned.fill(child: ColoredBox(color: background)),
          // Large title: slides up under the bar as the page scrolls.
          PositionedDirectional(
            start: AppSliverNavBar._hPadding,
            end: AppSliverNavBar._hPadding,
            top: _bar + AppSliverNavBar._titleTop - shrinkOffset,
            child: SafeArea(
              top: false,
              bottom: false,
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  maxLines: maxTitleLines,
                  overflow: TextOverflow.ellipsis,
                  style: style.copyWith(
                    color: textColor.withValues(
                      alpha: textColor.a * (1 - progress),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: CupertinoNavigationBar(
              // Opaque while expanded (no blur cost); translucent and
              // separated from the content once pinned, like iOS.
              backgroundColor: collapsed ? collapsedBackground : background,
              border: collapsed
                  ? Border(bottom: BorderSide(color: separator, width: 0))
                  : null,
              middle: ExcludeSemantics(
                excluding: smallTitleAlpha == 0,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CupertinoTheme.of(context).textTheme.navTitleTextStyle
                      .copyWith(
                        color: textColor.withValues(
                          alpha: textColor.a * smallTitleAlpha,
                        ),
                      ),
                ),
              ),
              trailing: trailing,
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_NavBarDelegate old) =>
      title != old.title ||
      trailing != old.trailing ||
      maxTitleLines != old.maxTitleLines ||
      style != old.style ||
      topPadding != old.topPadding ||
      largeTitleExtent != old.largeTitleExtent ||
      background != old.background ||
      collapsedBackground != old.collapsedBackground ||
      separator != old.separator;
}
