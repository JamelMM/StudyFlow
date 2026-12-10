import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/seed_import/application/import_study_seed.dart';
import 'package:frontend/features/seed_import/application/seed_import_checkpoint.dart';
import 'package:frontend/features/seed_import/application/seed_import_progress.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:frontend/features/exam/domain/models/exam_section.dart';
import 'package:frontend/features/exam/domain/models/exam_tip.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_answer_option.dart';
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
import 'package:frontend/features/quiz/domain/repositories/answer_options_repository.dart';
import 'package:frontend/features/exam/domain/repositories/exam_sections_repository.dart';
import 'package:frontend/features/exam/domain/repositories/exam_tips_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_answer_options_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_questions_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exams_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/questions_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/quizzes_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/study_notes_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/subjects_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/subtopics_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/topics_repository.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';

void main() {
  test('imports an exam-only seed with Markdown tips', () async {
    final examSectionsRepository = _MemoryExamSectionsRepository();
    final examTipsRepository = _MemoryExamTipsRepository();
    final unusedRepositories = _UnusedStudyRepositories();
    final unusedPracticeRepositories = _UnusedPracticeRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: unusedRepositories,
      topicsRepository: unusedRepositories,
      subtopicsRepository: unusedRepositories,
      studyNotesRepository: unusedRepositories,
      flashcardsRepository: unusedRepositories,
      quizzesRepository: unusedRepositories,
      questionsRepository: unusedRepositories,
      answerOptionsRepository: unusedRepositories,
      examSectionsRepository: examSectionsRepository,
      examTipsRepository: examTipsRepository,
      practiceExamsRepository: unusedPracticeRepositories,
      practiceExamQuestionsRepository: unusedPracticeRepositories,
      practiceExamAnswerOptionsRepository: unusedPracticeRepositories,
    );

    await importer.call('''
      {
        "version": 1,
        "examSections": [
          {
            "name": "AP2",
            "tips": [
              {
                "name": "Time management",
                "markdownText": "## Before starting\\n\\nPlan your time."
              },
              {
                "name": "Final check",
                "markdownText": "Check every answer."
              }
            ]
          }
        ]
      }
    ''');

    expect(examSectionsRepository.items, hasLength(1));
    expect(examSectionsRepository.items.single.name, 'AP2');
    expect(examTipsRepository.items, hasLength(2));
    expect(
      examTipsRepository.items.first.markdownText,
      '## Before starting\n\nPlan your time.',
    );
  });

  test('keeps the previous subjects-only seed format valid', () {
    const parser = StudySeedParser();
    const validation = StudySeedValidation();
    final seed = parser.parse('''
      {
        "version": 1,
        "subjects": [
          {
            "name": "WISO",
            "topics": [
              {
                "name": "Arbeitsrecht",
                "studyNotes": [],
                "quiz": null
              }
            ]
          }
        ]
      }
    ''');

    expect(seed.examSections, isEmpty);
    expect(validation.validate(seed), isNull);
  });

  test('imports a Mini-AP1 and skips every item when reimported', () async {
    final examSectionsRepository = _MemoryExamSectionsRepository();
    final examTipsRepository = _MemoryExamTipsRepository();
    final practiceExamsRepository = _MemoryPracticeExamsRepository();
    final questionsRepository = _MemoryPracticeExamQuestionsRepository();
    final answersRepository = _MemoryPracticeExamAnswersRepository();
    final unusedRepositories = _UnusedStudyRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: unusedRepositories,
      topicsRepository: unusedRepositories,
      subtopicsRepository: unusedRepositories,
      studyNotesRepository: unusedRepositories,
      flashcardsRepository: unusedRepositories,
      quizzesRepository: unusedRepositories,
      questionsRepository: unusedRepositories,
      answerOptionsRepository: unusedRepositories,
      examSectionsRepository: examSectionsRepository,
      examTipsRepository: examTipsRepository,
      practiceExamsRepository: practiceExamsRepository,
      practiceExamQuestionsRepository: questionsRepository,
      practiceExamAnswerOptionsRepository: answersRepository,
    );

    final firstResult = await importer.call(_miniAp1Json);
    final secondResult = await importer.call(_miniAp1Json);

    expect(firstResult.createdItems, 7);
    expect(firstResult.skippedItems, 0);
    expect(secondResult.createdItems, 0);
    expect(secondResult.skippedItems, 7);
    expect(examSectionsRepository.items, hasLength(1));
    expect(practiceExamsRepository.items, hasLength(1));
    expect(questionsRepository.items, hasLength(1));
    expect(answersRepository.items, hasLength(4));
    expect(
      answersRepository.items
          .singleWhere((item) => item.isCorrect)
          .markdownText,
      '30',
    );
  });

  test('reports complete progress when an exam seed is reimported', () async {
    final examSectionsRepository = _MemoryExamSectionsRepository();
    final examTipsRepository = _MemoryExamTipsRepository();
    final practiceExamsRepository = _MemoryPracticeExamsRepository();
    final questionsRepository = _MemoryPracticeExamQuestionsRepository();
    final answersRepository = _MemoryPracticeExamAnswersRepository();
    final unusedRepositories = _UnusedStudyRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: unusedRepositories,
      topicsRepository: unusedRepositories,
      subtopicsRepository: unusedRepositories,
      studyNotesRepository: unusedRepositories,
      flashcardsRepository: unusedRepositories,
      quizzesRepository: unusedRepositories,
      questionsRepository: unusedRepositories,
      answerOptionsRepository: unusedRepositories,
      examSectionsRepository: examSectionsRepository,
      examTipsRepository: examTipsRepository,
      practiceExamsRepository: practiceExamsRepository,
      practiceExamQuestionsRepository: questionsRepository,
      practiceExamAnswerOptionsRepository: answersRepository,
    );

    await importer.call(_miniAp1Json);
    final progressUpdates = <SeedImportProgress>[];

    final result = await importer.call(
      _miniAp1Json,
      onProgress: progressUpdates.add,
    );

    expect(progressUpdates, isNotEmpty);
    expect(
      progressUpdates.map((progress) => progress.processedItems),
      orderedEquals(List.generate(7, (index) => index + 1)),
    );
    expect(progressUpdates.last.totalItems, 7);
    expect(progressUpdates.last.processedItems, 7);
    expect(progressUpdates.last.fraction, 1);
    expect(progressUpdates.every((progress) => progress.currentStep.isNotEmpty), isTrue);
    expect(result.createdItems, 0);
    expect(result.skippedItems, 7);
  });

  test('rolls back newly created Mini-AP1 data when an answer fails', () async {
    final examSectionsRepository = _MemoryExamSectionsRepository();
    final practiceExamsRepository = _MemoryPracticeExamsRepository();
    final questionsRepository = _MemoryPracticeExamQuestionsRepository();
    final answersRepository = _FailingPracticeExamAnswersRepository();
    final unusedRepositories = _UnusedStudyRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: unusedRepositories,
      topicsRepository: unusedRepositories,
      subtopicsRepository: unusedRepositories,
      studyNotesRepository: unusedRepositories,
      flashcardsRepository: unusedRepositories,
      quizzesRepository: unusedRepositories,
      questionsRepository: unusedRepositories,
      answerOptionsRepository: unusedRepositories,
      examSectionsRepository: examSectionsRepository,
      examTipsRepository: _MemoryExamTipsRepository(),
      practiceExamsRepository: practiceExamsRepository,
      practiceExamQuestionsRepository: questionsRepository,
      practiceExamAnswerOptionsRepository: answersRepository,
    );

    await expectLater(importer.call(_miniAp1Json), throwsException);

    expect(examSectionsRepository.items, isEmpty);
    expect(practiceExamsRepository.items, isEmpty);
    expect(questionsRepository.items, isEmpty);
    expect(answersRepository.items, isEmpty);
  });

  test('retries a transient ToStore primary key generation failure', () async {
    final examSectionsRepository = _RetryingExamSectionsRepository();
    final unusedRepositories = _UnusedStudyRepositories();
    final unusedPracticeRepositories = _UnusedPracticeRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: unusedRepositories,
      topicsRepository: unusedRepositories,
      subtopicsRepository: unusedRepositories,
      studyNotesRepository: unusedRepositories,
      flashcardsRepository: unusedRepositories,
      quizzesRepository: unusedRepositories,
      questionsRepository: unusedRepositories,
      answerOptionsRepository: unusedRepositories,
      examSectionsRepository: examSectionsRepository,
      examTipsRepository: _MemoryExamTipsRepository(),
      practiceExamsRepository: unusedPracticeRepositories,
      practiceExamQuestionsRepository: unusedPracticeRepositories,
      practiceExamAnswerOptionsRepository: unusedPracticeRepositories,
    );

    final result = await importer.call('''
      {
        "version": 1,
        "examSections": [
          {"name": "AP1", "tips": [], "practiceExams": []}
        ]
      }
    ''');

    expect(examSectionsRepository.addAttempts, 2);
    expect(examSectionsRepository.items.single.name, 'AP1');
    expect(result.createdItems, 1);
  });

  test('flushes pending writes before reporting a successful import', () async {
    final examSectionsRepository = _MemoryExamSectionsRepository();
    examSectionsRepository.items.add(
      ExamSection(id: 'section-1', name: 'AP1', createdAt: DateTime(2026)),
    );
    final checkpoint = _TrackingSeedImportCheckpoint();
    final unusedRepositories = _UnusedStudyRepositories();
    final unusedPracticeRepositories = _UnusedPracticeRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: unusedRepositories,
      topicsRepository: unusedRepositories,
      subtopicsRepository: unusedRepositories,
      studyNotesRepository: unusedRepositories,
      flashcardsRepository: unusedRepositories,
      quizzesRepository: unusedRepositories,
      questionsRepository: unusedRepositories,
      answerOptionsRepository: unusedRepositories,
      examSectionsRepository: examSectionsRepository,
      examTipsRepository: _MemoryExamTipsRepository(),
      practiceExamsRepository: unusedPracticeRepositories,
      practiceExamQuestionsRepository: unusedPracticeRepositories,
      practiceExamAnswerOptionsRepository: unusedPracticeRepositories,
      checkpoint: checkpoint,
    );

    await importer.call('''
      {
        "version": 1,
        "examSections": [
          {"name": "AP1", "tips": [], "practiceExams": []}
        ]
      }
    ''');

    expect(checkpoint.flushCount, 1);
  });
}

const _miniAp1Json = '''
{
  "version": 1,
  "examSections": [
    {
      "name": "AP1",
      "tips": [],
      "practiceExams": [
        {
          "name": "Mini-AP1 Networks",
          "passingPercentage": 60,
          "durationMinutes": 10,
          "questions": [
            {
              "markdownText": "How many usable addresses does a /27 provide?",
              "explanationMarkdown": "A /27 has 32 addresses, 30 traditionally usable.",
              "answerOptions": [
                {"markdownText": "14", "isCorrect": false},
                {"markdownText": "24", "isCorrect": false},
                {"markdownText": "30", "isCorrect": true},
                {"markdownText": "32", "isCorrect": false}
              ]
            }
          ]
        }
      ]
    }
  ]
}
''';

class _MemoryExamSectionsRepository implements ExamSectionsRepository {
  final List<ExamSection> items = [];

  @override
  Future<ExamSection> addExamSection(String name) async {
    final item = ExamSection(
      id: 'section-${items.length + 1}',
      name: name,
      createdAt: DateTime(2026),
    );
    items.add(item);
    return item;
  }

  @override
  Future<List<ExamSection>> getExamSections() async => List.of(items);

  @override
  Future<void> removeExamSection(String id) async {
    items.removeWhere((item) => item.id == id);
  }

  @override
  Future<void> updateExamSection({
    required String id,
    required String name,
  }) async {}

  @override
  Stream<List<ExamSection>> watchExamSections() => Stream.value(items);
}

class _MemoryExamTipsRepository implements ExamTipsRepository {
  final List<ExamTip> items = [];

  @override
  Future<ExamTip> addExamTip({
    required String examSectionId,
    required String name,
    required String markdownText,
  }) async {
    final item = ExamTip(
      id: 'tip-${items.length + 1}',
      examSectionId: examSectionId,
      name: name,
      markdownText: markdownText,
      createdAt: DateTime(2026),
    );
    items.add(item);
    return item;
  }

  @override
  Future<List<ExamTip>> getExamTipsBySectionId(String examSectionId) async {
    return items.where((item) => item.examSectionId == examSectionId).toList();
  }

  @override
  Future<void> removeExamTip(String id) async {
    items.removeWhere((item) => item.id == id);
  }

  @override
  Future<void> updateExamTip({
    required String id,
    required String name,
    required String markdownText,
  }) async {}

  @override
  Stream<List<ExamTip>> watchExamTipsBySectionId(String examSectionId) {
    return Stream.value(
      items.where((item) => item.examSectionId == examSectionId).toList(),
    );
  }
}

class _MemoryPracticeExamsRepository implements PracticeExamsRepository {
  final List<PracticeExam> items = [];

  @override
  Future<PracticeExam> addPracticeExam({
    required String examSectionId,
    required String name,
    required int passingPercentage,
    int? durationMinutes,
  }) async {
    final item = PracticeExam(
      id: 'exam-${items.length + 1}',
      examSectionId: examSectionId,
      name: name,
      passingPercentage: passingPercentage,
      durationMinutes: durationMinutes,
      createdAt: DateTime(2026),
    );
    items.add(item);
    return item;
  }

  @override
  Future<List<PracticeExam>> getPracticeExamsBySectionId(String id) async {
    return items.where((item) => item.examSectionId == id).toList();
  }

  @override
  Future<void> removePracticeExam(String id) async {
    items.removeWhere((item) => item.id == id);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MemoryPracticeExamQuestionsRepository
    implements PracticeExamQuestionsRepository {
  final List<PracticeExamQuestion> items = [];

  @override
  Future<PracticeExamQuestion> addQuestion({
    required String practiceExamId,
    required String markdownText,
    String? subtopicId,
    String? explanationMarkdown,
  }) async {
    final item = PracticeExamQuestion(
      id: 'question-${items.length + 1}',
      practiceExamId: practiceExamId,
      subtopicId: subtopicId,
      markdownText: markdownText,
      explanationMarkdown: explanationMarkdown,
      createdAt: DateTime(2026),
    );
    items.add(item);
    return item;
  }

  @override
  Future<List<PracticeExamQuestion>> getQuestionsByPracticeExamId(
    String id,
  ) async {
    return items.where((item) => item.practiceExamId == id).toList();
  }

  @override
  Future<void> removeQuestion(String id) async {
    items.removeWhere((item) => item.id == id);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MemoryPracticeExamAnswersRepository
    implements PracticeExamAnswerOptionsRepository {
  final List<PracticeExamAnswerOption> items = [];

  @override
  Future<PracticeExamAnswerOption> addAnswerOption({
    required String practiceExamQuestionId,
    required String markdownText,
    required bool isCorrect,
  }) async {
    final item = PracticeExamAnswerOption(
      id: 'answer-${items.length + 1}',
      practiceExamQuestionId: practiceExamQuestionId,
      markdownText: markdownText,
      isCorrect: isCorrect,
      createdAt: DateTime(2026),
    );
    items.add(item);
    return item;
  }

  @override
  Future<List<PracticeExamAnswerOption>> getAnswerOptionsByQuestionId(
    String id,
  ) async {
    return items.where((item) => item.practiceExamQuestionId == id).toList();
  }

  @override
  Future<void> removeAnswerOption(String id) async {
    items.removeWhere((item) => item.id == id);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FailingPracticeExamAnswersRepository
    extends _MemoryPracticeExamAnswersRepository {
  @override
  Future<PracticeExamAnswerOption> addAnswerOption({
    required String practiceExamQuestionId,
    required String markdownText,
    required bool isCorrect,
  }) {
    throw Exception('Simulated answer insert failure.');
  }
}

class _RetryingExamSectionsRepository extends _MemoryExamSectionsRepository {
  var addAttempts = 0;

  @override
  Future<ExamSection> addExamSection(String name) async {
    addAttempts++;
    if (addAttempts == 1) {
      throw Exception('Failed to generate primary key');
    }
    return super.addExamSection(name);
  }
}

class _TrackingSeedImportCheckpoint extends SeedImportCheckpoint {
  var flushCount = 0;

  @override
  Future<void> flush() async {
    flushCount++;
  }
}

class _UnusedStudyRepositories
    implements
        SubjectsRepository,
        TopicsRepository,
        SubtopicsRepository,
        StudyNotesRepository,
        FlashcardsRepository,
        QuizzesRepository,
        QuestionsRepository,
        AnswerOptionsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    throw UnsupportedError('Study repositories are not used by this test.');
  }
}

class _UnusedPracticeRepositories
    implements
        PracticeExamsRepository,
        PracticeExamQuestionsRepository,
        PracticeExamAnswerOptionsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    throw UnsupportedError('Practice exam repositories are not used.');
  }
}
