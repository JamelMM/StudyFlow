import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/quiz/application/providers/quizzes_repository_provider.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/quiz/domain/repositories/quizzes_repository.dart';
import 'package:frontend/features/quiz/presentation/screens/quizzes_screen.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';

void main() {
  testWidgets('expands quiz content and hides the heading in landscape', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final quiz = Quiz(
      id: 'quiz-1',
      topicId: 'topic-1',
      name: 'APIs and communication quiz',
      createdAt: DateTime(2026),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          quizzesRepositoryProvider.overrideWithValue(
            _FakeQuizzesRepository(quiz),
          ),
        ],
        child: MaterialApp(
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

    expect(find.text('Quiz'), findsNothing);
    expect(find.text('APIs and communication quiz'), findsOneWidget);
    expect(find.text('Start quiz'), findsOneWidget);
    expect(find.text('Manage questions'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _FakeQuizzesRepository extends Fake implements QuizzesRepository {
  _FakeQuizzesRepository(this.quiz);

  final Quiz quiz;

  @override
  Stream<Quiz?> watchQuizByTopicId(String topicId) => Stream.value(quiz);
}
