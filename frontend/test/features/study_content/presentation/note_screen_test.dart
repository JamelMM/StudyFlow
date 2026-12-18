import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/presentation/screens/note_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';

void main() {
  for (final (size, brightness) in [
    (const Size(1440, 900), Brightness.light),
    (const Size(390, 600), Brightness.dark),
  ]) {
    testWidgets('presents a readable note at $size in $brightness', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const title = 'JSON serialization and DTO mapping';
      final markdown = [
        '## Best practices',
        '- Use **explicit DTOs** for `camelCase` keys.',
        '> **Tip:** Keep your DTOs explicit.',
        ...List.filled(24, 'A paragraph with useful study material.'),
      ].join('\n\n');
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: ThemeData(brightness: brightness),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: NoteScreen(
              note: StudyNote(
                id: 'note',
                subtopicId: 'subtopic',
                name: title,
                markdownText: '# $title\n\n$markdown',
                createdAt: DateTime(2026),
              ),
            ),
          ),
        ),
      );

      final body = find.byType(MarkdownBody);
      final reader = tester.widget<MarkdownBody>(body);
      expect(find.text(title), findsOneWidget);
      expect(find.byType(Card), findsNothing);
      expect(reader.data.trimLeft(), markdown);
      expect(reader.selectable, isTrue);
      final styles = reader.styleSheet!;
      expect(styles.code?.backgroundColor, Colors.transparent);
      final titleColor = tester.widget<Text>(find.text(title)).style?.color;
      expect(titleColor, isNotNull);
      for (final heading in [
        styles.h1,
        styles.h2,
        styles.h3,
        styles.h4,
        styles.h5,
        styles.h6,
      ]) {
        expect(heading?.color, titleColor);
      }
      final quote = styles.blockquoteDecoration! as BoxDecoration;
      expect(quote.border, isA<BorderDirectional>());
      final foreground = styles.blockquote!.color!.computeLuminance();
      final background = quote.color!.computeLuminance();
      final contrast =
          (math.max(foreground, background) + 0.05) /
          (math.min(foreground, background) + 0.05);
      expect(contrast, greaterThanOrEqualTo(4.5));
      expect(tester.getCenter(body).dx, closeTo(size.width / 2, 1));
      expect(tester.getSize(body).width, lessThanOrEqualTo(736));

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -250),
      );
      await tester.pumpAndSettle();
      expect(
        Scrollable.of(tester.element(body)).position.pixels,
        greaterThan(0),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
