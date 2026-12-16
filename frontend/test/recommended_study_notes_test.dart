import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/application/use_cases/practice_exam_play_data.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_answer_option.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_result_screen.dart';
import 'package:frontend/features/settings/application/providers/locale_provider.dart';
import 'package:frontend/features/study_content/application/providers/all_study_notes_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/all_subtopics_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/study_notes_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/pending_study_review_provider.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/presentation/widgets/recommended_study_notes.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('pending reviews are restored and can become pending again', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    ProviderContainer createContainer() => ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );

    final original = createContainer();
    final controller = original.read(pendingStudyReviewProvider.notifier);
    final firstWrite = controller.addMissedSubtopics(['http', 'http', 'sql']);
    final secondWrite = controller.markReviewed('sql');
    await Future.wait([firstWrite, secondWrite]);
    original.dispose();
    await preferences.reload();

    final restored = createContainer();
    addTearDown(restored.dispose);
    expect(restored.read(pendingStudyReviewProvider), {'http'});

    await restored
        .read(pendingStudyReviewProvider.notifier)
        .markReviewed('http');
    expect(restored.read(pendingStudyReviewProvider), isEmpty);

    await restored.read(pendingStudyReviewProvider.notifier).addMissedSubtopics(
      ['http'],
    );
    expect(restored.read(pendingStudyReviewProvider), {'http'});
  });

  testWidgets('pending review stays until it is explicitly marked reviewed', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        allStudyNotesStreamProvider.overrideWith(
          (ref) => Stream.value([_note('http', 'HTTP Methods')]),
        ),
        allSubtopicsStreamProvider.overrideWith(
          (ref) => Stream.value([_subtopic('http', 'HTTP')]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await container
        .read(pendingStudyReviewProvider.notifier)
        .addMissedSubtopics(['http']);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: _app(const Scaffold(body: PendingStudyReviewSection())),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.ancestor(of: find.text('HTTP'), matching: find.byType(Card)),
      findsOneWidget,
    );
    await tester.tap(find.text('HTTP'));
    await tester.pumpAndSettle();
    expect(find.text('HTTP Methods'), findsOneWidget);
    Navigator.of(tester.element(find.text('HTTP Methods'))).pop();
    await tester.pumpAndSettle();
    expect(container.read(pendingStudyReviewProvider), {'http'});

    await tester.tap(find.byTooltip('Marcar como revisado'));
    await tester.pumpAndSettle();
    expect(find.text('Notas para repasar'), findsNothing);
    expect(container.read(pendingStudyReviewProvider), isEmpty);
  });

  test('exam groups incorrect answers by their linked subtopic', () {
    final subtopicIdsByQuestion = {
      'wrong-1': 'http',
      'wrong-2': 'http',
      'correct': 'sql',
      'unclassified': null,
      'unanswered': 'uml',
    };
    final data = PracticeExamPlayData(
      questions: [
        for (final entry in subtopicIdsByQuestion.entries)
          PracticeExamQuestion(
            id: entry.key,
            practiceExamId: 'ap1',
            markdownText: entry.key,
            subtopicId: entry.value,
            createdAt: DateTime(2026),
          ),
      ],
      answerOptionsByQuestionId: {
        for (final id in subtopicIdsByQuestion.keys)
          id: [
            PracticeExamAnswerOption(
              id: 'answer-$id',
              practiceExamQuestionId: id,
              isCorrect: id == 'correct',
              markdownText: id,
              createdAt: DateTime(2026),
            ),
          ],
      },
    );

    expect(
      data.missedSubtopicIds({
        'wrong-1': 'answer-wrong-1',
        'wrong-2': 'answer-wrong-2',
        'correct': 'answer-correct',
        'unclassified': 'answer-unclassified',
      }),
      {'http'},
    );
  });

  testWidgets('AP1 result offers notes only for missed subtopics with notes', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          allStudyNotesStreamProvider.overrideWith(
            (ref) => Stream.value([
              _note('http', 'HTTP Methods'),
              _note('sql', 'SQL Joins'),
            ]),
          ),
          allSubtopicsStreamProvider.overrideWith(
            (ref) => Stream.value([
              _subtopic('http', 'HTTP'),
              _subtopic('sql', 'SQL'),
              _subtopic('uml', 'UML'),
            ]),
          ),
        ],
        child: _app(
          PracticeExamResultScreen(
            practiceExam: PracticeExam(
              id: 'ap1',
              examSectionId: 'section',
              name: 'AP1',
              passingPercentage: 50,
              createdAt: DateTime(2026),
            ),
            correctAnswersCount: 1,
            totalQuestions: 3,
            missedSubtopicIds: const {'http', 'uml'},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notas para repasar'), findsOneWidget);
    expect(find.text('HTTP'), findsOneWidget);
    expect(find.text('SQL'), findsNothing);
    expect(find.text('UML'), findsNothing);
    await tester.ensureVisible(find.text('HTTP'));
    await tester.tap(find.text('HTTP'));
    await tester.pumpAndSettle();
    expect(find.text('HTTP Methods'), findsOneWidget);
    expect(find.text('SQL Joins'), findsNothing);
  });

  testWidgets(
    'quiz note button opens its notes and hides for empty subtopics',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            studyNotesStreamProvider('http').overrideWith(
              (ref) => Stream.value([_note('http', 'HTTP Methods')]),
            ),
            studyNotesStreamProvider(
              'uml',
            ).overrideWith((ref) => Stream.value(const <StudyNote>[])),
          ],
          child: _app(
            const Scaffold(
              body: Column(
                children: [
                  ReviewStudyNotesButton(subtopicId: 'http'),
                  ReviewStudyNotesButton(subtopicId: 'uml'),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Repasar notas'), findsOneWidget);
      await tester.tap(find.text('Repasar notas'));
      await tester.pumpAndSettle();
      expect(find.text('HTTP Methods'), findsOneWidget);
    },
  );
}

Widget _app(Widget home) => MaterialApp(
  locale: const Locale('es'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

StudyNote _note(String subtopicId, String name) => StudyNote(
  id: name,
  subtopicId: subtopicId,
  name: name,
  markdownText: name,
  createdAt: DateTime(2026),
);

Subtopic _subtopic(String id, String name) =>
    Subtopic(id: id, topicId: 'topic', name: name, createdAt: DateTime(2026));
