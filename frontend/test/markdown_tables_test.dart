import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';

const _wideTable = '''
| Protocol | OSI layer | Standard port | Typical use in a company network |
| --- | --- | --- | --- |
| HTTPS | Application layer | 443 | Encrypted transfer of webpages and REST API requests between a client and a server |
| SSH | Application layer | 22 | Secure remote administration of servers and network equipment |
''';

const _smallTable = '''
| Prefix | Hosts |
| --- | --- |
| /24 | 254 |
| /26 | 62 |
''';

Future<void> _pumpMarkdown(
  WidgetTester tester, {
  required String markdown,
  required double width,
}) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: MarkdownBody(
            data: markdown,
            styleSheet: readableTablesStyleSheet,
          ),
        ),
      ),
    ),
  );
}

Finder _horizontalScrollView() => find.byWidgetPredicate(
  (widget) =>
      widget is SingleChildScrollView &&
      widget.scrollDirection == Axis.horizontal,
);

ScrollPosition _tableScrollPosition(WidgetTester tester) {
  return tester
      .state<ScrollableState>(
        find.descendant(
          of: _horizontalScrollView(),
          matching: find.byType(Scrollable),
        ),
      )
      .position;
}

void _expectNoWordIsSplit(WidgetTester tester) {
  final table = tester.renderObject<RenderTable>(find.byType(Table));
  void visit(RenderObject node) {
    if (node is RenderParagraph) {
      expect(
        node.size.width,
        greaterThanOrEqualTo(node.getMinIntrinsicWidth(double.infinity) - 0.5),
        reason: 'Table cell splits a word in "${node.text.toPlainText()}".',
      );
    }
    node.visitChildren(visit);
  }

  table.visitChildren(visit);
}

void main() {
  testWidgets('a wide table scrolls horizontally on a phone', (tester) async {
    await _pumpMarkdown(tester, markdown: _wideTable, width: 360);
    expect(tester.takeException(), isNull);
    final position = _tableScrollPosition(tester);
    expect(position.maxScrollExtent, greaterThan(0));
    await tester.drag(_horizontalScrollView(), const Offset(-160, 0));
    await tester.pumpAndSettle();
    expect(position.pixels, greaterThan(0));
    _expectNoWordIsSplit(tester);
  });

  testWidgets('a small table fits a phone without scrolling', (tester) async {
    await _pumpMarkdown(tester, markdown: _smallTable, width: 360);
    expect(tester.takeException(), isNull);
    expect(_tableScrollPosition(tester).maxScrollExtent, 0);
    _expectNoWordIsSplit(tester);
  });

  testWidgets('long cells wrap on desktop', (tester) async {
    await _pumpMarkdown(tester, markdown: _wideTable, width: 1400);
    expect(tester.takeException(), isNull);
    expect(_tableScrollPosition(tester).maxScrollExtent, 0);
    final paragraph = tester.renderObject<RenderParagraph>(
      find.textContaining('Encrypted transfer', findRichText: true),
    );
    expect(paragraph.size.width, lessThanOrEqualTo(280));
    expect(
      paragraph.getMaxIntrinsicWidth(double.infinity),
      greaterThan(paragraph.size.width),
    );
    _expectNoWordIsSplit(tester);
  });
}
