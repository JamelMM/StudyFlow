import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';

class AnswerOptionMarkdown extends StatelessWidget {
  const AnswerOptionMarkdown({
    super.key,
    required this.text,
    required this.textColor,
    required this.hasFeedback,
  });

  final String text;
  final Color textColor;
  final bool hasFeedback;

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      data: text,
      styleSheet: MarkdownStyleSheet(
        tableColumnWidth: readableTableColumnWidth,
        tableScrollbarThumbVisibility: true,
        p: TextStyle(
          color: textColor,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        // Keep the monospace style but let the answer color show through.
        code: hasFeedback
            ? TextStyle(color: textColor, backgroundColor: Colors.transparent)
            : null,
      ),
    );
  }
}
