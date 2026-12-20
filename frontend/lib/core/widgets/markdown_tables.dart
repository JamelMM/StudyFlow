import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

/// Uses intrinsic widths so flutter_markdown scrolls wide tables horizontally.
class ReadableTableColumnWidth extends IntrinsicColumnWidth {
  const ReadableTableColumnWidth({this.maxWidth = 280});

  final double maxWidth;

  @override
  double maxIntrinsicWidth(Iterable<RenderBox> cells, double containerWidth) {
    final naturalWidth = super.maxIntrinsicWidth(cells, containerWidth);
    final longestWordWidth = super.minIntrinsicWidth(cells, containerWidth);
    return math.max(longestWordWidth, math.min(naturalWidth, maxWidth));
  }
}

const readableTableColumnWidth = ReadableTableColumnWidth();

final readableTablesStyleSheet = MarkdownStyleSheet(
  tableColumnWidth: readableTableColumnWidth,
  tableScrollbarThumbVisibility: true,
);
