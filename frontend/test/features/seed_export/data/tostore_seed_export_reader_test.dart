import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/database/studyflow_schemas.dart';
import 'package:frontend/features/seed_export/data/tostore_seed_export_reader.dart';
import 'package:frontend/features/seed_import/application/study_seed_encoder.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:tostore/tostore.dart';

void main() {
  test(
    'exports all pages of cards and resolves exam subtopic references',
    () async {
      final db = await ToStore.memory();
      addTearDown(db.close);
      final schemas = await db.createTables(studyFlowSchemas);
      expect(schemas.hasErrors, isFalse, reason: schemas.message);

      final subject = await _insert(db, 'subjects', {'name': 'Development'});
      final topic = await _insert(db, 'topics', {
        'subjectId': subject,
        'name': 'OOP',
      });
      final subtopic = await _insert(db, 'subtopics', {
        'topicId': topic,
        'name': 'Encapsulation',
      });
      final now = DateTime(2026, 12, 16).toIso8601String();
      for (final (start, end) in [(0, 500), (500, 1000), (1000, 1001)]) {
        final cards = await _writeWithRetry(
          () => db.batchInsert('flashcards', [
            for (var index = start; index < end; index++)
              {
                'subtopicId': subtopic,
                'frontMarkdown': 'Question $index',
                'backMarkdown': 'Answer $index',
                'createdAt': now,
              },
          ], allowPartialErrors: false),
        );
        expect(cards.successCount, end - start);
      }

      final section = await _insert(db, 'exam_sections', {'name': 'AP1'});
      final exam = await _insert(db, 'practice_exams', {
        'examSectionId': section,
        'name': 'Practice',
        'passingPercentage': 50,
      });
      final question = await _insert(db, 'practice_exam_questions', {
        'practiceExamId': exam,
        'markdownText': 'Explain encapsulation.',
        'subtopicId': subtopic,
      });
      for (var index = 0; index < 3; index++) {
        await _insert(db, 'practice_exam_answer_options', {
          'practiceExamQuestionId': question,
          'markdownText': 'Option $index',
          'isCorrect': index == 0,
        });
      }

      final seed = await ToStoreSeedExportReader(db).read();
      final json = const StudySeedEncoder().encode(seed);
      final restored = const StudySeedParser().parse(json);
      expect(const StudySeedValidation().validate(restored), isNull);
      final cards =
          restored.subjects.single.topics.single.subtopics.single.flashcards;
      expect(
        cards.map((card) => card.frontMarkdown),
        unorderedEquals([
          for (var index = 0; index < 1001; index++) 'Question $index',
        ]),
      );
      final restoredQuestion =
          restored.examSections.single.practiceExams.single.questions.single;
      expect(restoredQuestion.subtopicReference?.subjectName, 'Development');
      expect(restoredQuestion.subtopicReference?.topicName, 'OOP');
      expect(restoredQuestion.subtopicReference?.subtopicName, 'Encapsulation');
      expect(
        restoredQuestion.answerOptions.where((option) => option.isCorrect),
        hasLength(1),
      );
    },
  );
}

Future<String> _insert(
  ToStore db,
  String table,
  Map<String, Object?> row,
) async {
  final result = await _writeWithRetry(
    () => db.insert(table, {
      ...row,
      'createdAt': DateTime(2026, 12, 16).toIso8601String(),
    }),
  );
  return result.firstPrimaryKey!;
}

Future<DbResult> _writeWithRetry(Future<DbResult> Function() write) async {
  for (var attempt = 0; attempt < 3; attempt++) {
    final result = await write();
    if (!result.hasErrors) return result;
    if (!result.message.toLowerCase().contains('primary key') || attempt == 2) {
      fail(result.message);
    }
    await Future<void>.delayed(const Duration(milliseconds: 120));
  }
  throw StateError('Unreachable');
}
