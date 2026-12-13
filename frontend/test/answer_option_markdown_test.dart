import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/widgets/answer_option_markdown.dart';

void main() {
  testWidgets('feedback removes the code background but keeps Markdown', (
    tester,
  ) async {
    Future<void> pumpAnswer({required bool hasFeedback}) {
      return tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(cardTheme: const CardThemeData(color: Colors.blue)),
          home: Scaffold(
            body: AnswerOptionMarkdown(
              text: '`gewicht <= 2` and **bold**',
              textColor: Colors.black,
              hasFeedback: hasFeedback,
            ),
          ),
        ),
      );
    }

    TextStyle? styleFor(String text) {
      TextStyle? result;
      for (final widget in tester.widgetList<RichText>(find.byType(RichText))) {
        widget.text.visitChildren((span) {
          if (span is TextSpan && span.text == text) {
            result = span.style;
          }
          return true;
        });
      }
      return result;
    }

    await pumpAnswer(hasFeedback: false);
    expect(styleFor('gewicht <= 2')?.backgroundColor, Colors.blue);

    await pumpAnswer(hasFeedback: true);
    expect(styleFor('gewicht <= 2')?.backgroundColor, Colors.transparent);
    expect(styleFor('gewicht <= 2')?.fontFamily, 'monospace');
    expect(styleFor('bold')?.fontWeight, FontWeight.bold);
  });
}
