import 'package:frontend/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/quiz/application/providers/quizzes_repository_provider.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/quiz/domain/repositories/quizzes_repository.dart';
import 'package:frontend/features/quiz/presentation/screens/quizzes_screen.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

void main() {
  const quizName = 'Unternehmensverflechtungen Quiz';
  final quiz = Quiz(
    id: 'quiz-1',
    topicId: 'topic-1',
    name: quizName,
    createdAt: DateTime(2026),
  );

  Future<void> pumpQuiz(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizzesRepositoryProvider.overrideWithValue(
            _FakeQuizzesRepository(quiz),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: Scaffold(
            body: QuizzesScreen(
              topic: Topic(
                id: 'topic-1',
                subjectId: 'subject-1',
                name: 'APIs and communication',
                createdAt: DateTime(2026),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  for (final size in [const Size(640, 280), const Size(800, 360)]) {
    testWidgets('keeps quiz and actions compact side by side at $size', (
      tester,
    ) async {
      await pumpQuiz(tester, size);

      expect(find.text('Quiz'), findsNothing);
      expect(find.text(quizName), findsOneWidget);
      expect(find.text('Start quiz'), findsOneWidget);
      expect(find.text('Manage questions'), findsOneWidget);
      final card = tester.getRect(find.byType(Card));
      final actions = tester.widgetList<FilledButton>(
        find.byType(FilledButton),
      );
      expect(actions, hasLength(2));
      for (final action in tester.elementList(find.byType(FilledButton))) {
        final rect = tester.getRect(
          find.byElementPredicate((e) => e == action),
        );
        expect(rect.left, greaterThan(card.right));
        expect(rect.height, lessThanOrEqualTo(56));
      }
      expect(card.height, lessThan(220));
      expect(tester.takeException(), isNull);
    });
  }

  for (final size in [
    const Size(1600, 900),
    const Size(1910, 880),
    const Size(2560, 1440),
    const Size(1200, 1400),
  ]) {
    testWidgets('centers a proportional quiz card above the actions at $size', (
      tester,
    ) async {
      await pumpQuiz(tester, size);

      final card = tester.getRect(find.byType(Card));
      final start = tester.getRect(
        find.widgetWithText(FilledButton, 'Start quiz'),
      );
      final manage = tester.getRect(
        find.widgetWithText(FilledButton, 'Manage questions'),
      );
      expect(find.text('Quiz'), findsNothing);
      expect(card.width, lessThanOrEqualTo(900));
      expect(card.width / card.height, closeTo(size.aspectRatio, 0.01));
      expect(card.center.dx, closeTo(size.width / 2, 1));
      expect((card.top + manage.bottom) / 2, closeTo(size.height / 2, 8));
      expect(start.top, greaterThan(card.bottom));
      expect(manage.top, greaterThan(start.bottom));
      expect(start.center.dx, closeTo(card.center.dx, 1));
      expect(manage.center.dx, closeTo(card.center.dx, 1));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('keeps actions below the card in portrait on mobile', (
    tester,
  ) async {
    await pumpQuiz(tester, const Size(390, 844));

    expect(find.text('Quiz'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Start quiz')).dy,
      greaterThan(tester.getBottomLeft(find.byType(Card)).dy),
    );
    expect(tester.takeException(), isNull);
  });
}

class _FakeQuizzesRepository extends Fake implements QuizzesRepository {
  _FakeQuizzesRepository(this.quiz);

  final Quiz quiz;

  @override
  Stream<Quiz?> watchQuizByTopicId(String topicId) => Stream.value(quiz);
}
