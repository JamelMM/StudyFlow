import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/database/studyflow_database.dart';
import 'package:frontend/features/exam/data/repositories/tostore_exam_sections_repository.dart';
import 'package:frontend/features/exam/data/repositories/tostore_practice_exam_questions_repository.dart';
import 'package:frontend/features/exam/data/repositories/tostore_practice_exams_repository.dart';
import 'package:frontend/features/seed_import/application/seed_import_batch_writer.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:frontend/features/seed_import/data/tostore_seed_import_batch_writer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('reads practice exam questions beyond the first 1000 rows', () async {
    final directory = await Directory.systemTemp.createTemp('studyflow_db_');
    addTearDown(() => directory.delete(recursive: true));
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => directory.path,
        );

    await StudyFlowDatabase.initialize();
    addTearDown(() => StudyFlowDatabase.db.close());

    final section = await _createWithRetry(
      () => ToStoreExamSectionsRepository().addExamSection('AP2'),
    );
    final exams = ToStorePracticeExamsRepository();
    final questions = ToStorePracticeExamQuestionsRepository();
    const writer = ToStoreSeedImportBatchWriter();

    Future<String> addExam(String name, int questionCount) async {
      final exam = await _createWithRetry(
        () => exams.addPracticeExam(
          examSectionId: section.id,
          name: name,
          passingPercentage: 50,
        ),
      );
      await StudyFlowDatabase.db.flush();
      await writer.addPracticeExamQuestions(
        practiceExamId: exam.id,
        questions: [
          for (var index = 0; index < questionCount; index++)
            SeedPracticeExamQuestionBatchItem(
              question: SeedPracticeExamQuestion(
                markdownText: '$name question $index',
                answerOptions: const [],
              ),
              subtopicId: null,
            ),
        ],
      );
      return exam.id;
    }

    await addExam('First', 1000);
    final lastExamId = await addExam('Last', 25);

    expect(
      await questions.getQuestionsByPracticeExamId(lastExamId),
      hasLength(25),
    );
    expect(
      await questions.watchQuestionsByPracticeExamId(lastExamId).first,
      hasLength(25),
    );
    expect(await questions.watchAllQuestions().first, hasLength(1025));
  });
}

// ToStore can reject the first inserts until its key generator is ready.
Future<T> _createWithRetry<T>(Future<T> Function() create) async {
  for (var attempt = 1; ; attempt++) {
    try {
      return await create();
    } catch (_) {
      if (attempt == 8) rethrow;
      await Future<void>.delayed(const Duration(milliseconds: 120));
    }
  }
}
