import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/rendering.dart';

/// Lays [children] out side by side in equal-width columns, all as tall as
/// the tallest one.
///
/// Unlike `IntrinsicHeight` + `Row`, heights come from a real layout pass
/// (not intrinsic estimates), so a card can never be shorter than its
/// content, whatever the font, language or text scale. Children are laid out
/// twice: once at unbounded height to measure, once at the shared height.
///
/// Because of that first pass, a child must not use vertical flex
/// (`Spacer`/`Expanded` in a `Column`). To pin content to the bottom of a
/// stretched card, use `MainAxisAlignment.spaceBetween` instead.
class EqualHeightRow extends MultiChildRenderObjectWidget {
  const EqualHeightRow({super.key, required super.children, this.spacing = 0});

  final double spacing;

  @override
  RenderObject createRenderObject(BuildContext context) => RenderEqualHeightRow(
    spacing: spacing,
    textDirection: Directionality.of(context),
  );

  @override
  void updateRenderObject(
    BuildContext context,
    RenderEqualHeightRow renderObject,
  ) {
    renderObject
      ..spacing = spacing
      ..textDirection = Directionality.of(context);
  }
}

class _ParentData extends ContainerBoxParentData<RenderBox> {}

/// Render object of [EqualHeightRow].
class RenderEqualHeightRow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _ParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _ParentData> {
  RenderEqualHeightRow({
    required double spacing,
    required TextDirection textDirection,
  }) : _spacing = spacing, // ignore: prefer_initializing_formals
       _textDirection = textDirection; // ignore: prefer_initializing_formals

  double _spacing;
  set spacing(double value) {
    if (value == _spacing) return;
    _spacing = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _ParentData) child.parentData = _ParentData();
  }

  double _columnWidth(double width) => childCount == 0
      ? 0
      : math.max(0, (width - _spacing * (childCount - 1)) / childCount);

  @override
  double computeMinIntrinsicHeight(double width) =>
      _maxChild((c) => c.getMinIntrinsicHeight(_columnWidth(width)));

  @override
  double computeMaxIntrinsicHeight(double width) =>
      _maxChild((c) => c.getMaxIntrinsicHeight(_columnWidth(width)));

  @override
  double computeMinIntrinsicWidth(double height) =>
      _maxChild((c) => c.getMinIntrinsicWidth(height)) * childCount +
      _spacing * math.max(0, childCount - 1);

  @override
  double computeMaxIntrinsicWidth(double height) =>
      _maxChild((c) => c.getMaxIntrinsicWidth(height)) * childCount +
      _spacing * math.max(0, childCount - 1);

  double _maxChild(double Function(RenderBox child) measure) {
    var result = 0.0;
    var child = firstChild;
    while (child != null) {
      result = math.max(result, measure(child));
      child = childAfter(child);
    }
    return result;
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final width = constraints.maxWidth;
    final columnWidth = _columnWidth(width);
    final height = _maxChild(
      (c) => c.getDryLayout(BoxConstraints.tightFor(width: columnWidth)).height,
    );
    return constraints.constrain(Size(width, height));
  }

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    final columnWidth = _columnWidth(width);

    // Pass 1: natural heights.
    var height = 0.0;
    var child = firstChild;
    while (child != null) {
      child.layout(
        BoxConstraints.tightFor(width: columnWidth),
        parentUsesSize: true,
      );
      height = math.max(height, child.size.height);
      child = childAfter(child);
    }

    // Pass 2: stretch every child to the tallest, then position.
    //
    // The height is a minimum, not a tight value: tight constraints would
    // make each child a relayout boundary, so a later change inside it (a web
    // font finishing loading, a text-scale change) would re-lay it out alone
    // at the stale height and overflow. With loose constraints and
    // parentUsesSize, such changes re-run this whole layout instead.
    final rtl = _textDirection == TextDirection.rtl;
    final stretched = BoxConstraints(
      minWidth: columnWidth,
      maxWidth: columnWidth,
      minHeight: height,
    );
    var x = 0.0;
    var rowHeight = height;
    child = firstChild;
    while (child != null) {
      child.layout(stretched, parentUsesSize: true);
      rowHeight = math.max(rowHeight, child.size.height);
      final parentData = child.parentData! as _ParentData;
      parentData.offset = Offset(rtl ? width - x - columnWidth : x, 0);
      x += columnWidth + _spacing;
      child = childAfter(child);
    }
    size = constraints.constrain(Size(width, rowHeight));
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
