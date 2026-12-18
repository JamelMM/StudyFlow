import 'package:frontend/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';

void main() {
  testWidgets('centers the desktop card and keeps ratings beside it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: FlashcardStudyScreen(
            flashcards: [
              for (final index in [1, 2, 3])
                Flashcard(
                  id: 'flashcard-$index',
                  subtopicId: 'subtopic-1',
                  frontMarkdown: 'Question $index',
                  backMarkdown: 'Answer $index',
                  createdAt: DateTime(2026),
                ),
            ],
            initialIndex: 1,
            subtopicName: 'OOP',
          ),
        ),
      ),
    );

    final card = find.byType(Card);
    final front = tester.getRect(card);
    expect(front.width / front.height, closeTo(1.35, 0.01));
    expect(front.height, lessThan(500));
    expect(front.center.dx, 720);
    final bodyCenter = (tester.getBottomLeft(find.byType(AppBar)).dy + 900) / 2;
    expect(front.center.dy, closeTo(bodyCenter, 12));
    expect(find.text('Again'), findsNothing);

    await tester.tap(find.text('Show answer'));
    await tester.pumpAndSettle();

    final back = tester.getRect(card);
    expect(back, front);
    final previous = tester.getCenter(find.byTooltip('Previous card'));
    final reveal = tester.getCenter(find.text('Show front'));
    final next = tester.getCenter(find.byTooltip('Next card'));
    expect(previous.dx, lessThan(reveal.dx));
    expect(reveal.dx, lessThan(next.dx));
    expect(previous.dy, closeTo(reveal.dy, 1));
    expect(next.dy, closeTo(reveal.dy, 1));
    expect(reveal.dy, greaterThan(back.bottom));

    final firstRating = tester.getRect(
      find.widgetWithText(FilledButton, 'Again'),
    );
    expect(firstRating.left, greaterThan(back.right));
    expect(firstRating.top, closeTo(back.top, 8));
    for (final label in ['Hard', 'Good', 'Easy']) {
      expect(
        tester.getCenter(find.text(label)).dy,
        greaterThan(firstRating.bottom),
      );
      expect(
        tester.getRect(find.widgetWithText(FilledButton, label)).left,
        firstRating.left,
      );
    }

    await tester.tap(find.byTooltip('Next card'));
    await tester.pumpAndSettle();
    expect(find.text('Show answer'), findsOneWidget);
    expect(find.text('Again'), findsNothing);

    tester.view.physicalSize = const Size(1440, 480);
    await tester.pumpAndSettle();
    final resized = tester.getRect(card);
    expect(resized.width, lessThan(front.width));
    expect(resized.width / resized.height, closeTo(1.35, 0.01));
    expect(resized.center.dx, front.center.dx);
    expect(find.text('Show answer').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('uses the wide flashcard layout without overflowing', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: FlashcardStudyScreen(
            flashcards: [
              Flashcard(
                id: 'flashcard-1',
                subtopicId: 'subtopic-1',
                frontMarkdown: 'What is encapsulation?',
                backMarkdown: 'Protecting state behind a public interface.',
                createdAt: DateTime(2026),
              ),
            ],
            subtopicName: 'OOP',
          ),
        ),
      ),
    );

    expect(find.text('Show answer'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Show answer'));
    await tester.pumpAndSettle();

    expect(find.text('Again'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
