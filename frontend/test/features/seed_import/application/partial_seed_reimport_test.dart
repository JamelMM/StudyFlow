import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/exam/domain/repositories/exam_sections_repository.dart';
import 'package:frontend/features/exam/domain/repositories/exam_tips_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_answer_options_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_questions_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exams_repository.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';
import 'package:frontend/features/quiz/domain/models/answer_option.dart';
import 'package:frontend/features/quiz/domain/models/question.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/quiz/domain/repositories/answer_options_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/questions_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/quizzes_repository.dart';
import 'package:frontend/features/seed_import/application/import_study_seed.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/domain/repositories/study_notes_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/subjects_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/subtopics_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/topics_repository.dart';

void main() {
  test('a flashcard-only reimport preserves notes and quiz content', () async {
    final repositories = _MemoryStudyRepositories();
    final unusedExamRepositories = _UnusedExamRepositories();
    final importer = ImportStudySeed(
      parser: const StudySeedParser(),
      validation: const StudySeedValidation(),
      subjectsRepository: repositories,
      topicsRepository: repositories,
      subtopicsRepository: repositories,
      studyNotesRepository: repositories,
      flashcardsRepository: repositories,
      quizzesRepository: repositories,
      questionsRepository: repositories,
      answerOptionsRepository: repositories,
      examSectionsRepository: unusedExamRepositories,
      examTipsRepository: unusedExamRepositories,
      practiceExamsRepository: unusedExamRepositories,
      practiceExamQuestionsRepository: unusedExamRepositories,
      practiceExamAnswerOptionsRepository: unusedExamRepositories,
    );

    await importer.call(_completeSeed);
    final duplicatedAnswer = repositories.answers.first;
    repositories.answers.add(
      AnswerOption(
        id: 'duplicate-answer',
        questionId: duplicatedAnswer.questionId,
        markdownText: duplicatedAnswer.markdownText,
        isCorrect: duplicatedAnswer.isCorrect,
        createdAt: duplicatedAnswer.createdAt,
      ),
    );
    await importer.call(_completeSeed);
    await importer.call(_flashcardsOnlySeed);
    await importer.call(_updatedFlashcardsOnlySeed);
    await importer.call(_renamedFlashcardsOnlySeed);

    expect(repositories.notes, hasLength(1));
    expect(repositories.quizzes, hasLength(1));
    expect(repositories.questions, hasLength(1));
    expect(repositories.answers, hasLength(4));
    expect(repositories.flashcards, hasLength(1));
    expect(repositories.flashcards.single.backMarkdown, 'Updated CPU storage.');
    expect(
      repositories.flashcards.single.frontMarkdown,
      'How would you define a register?',
    );
  });
}

const _completeSeed = '''
{
  "version": 1,
  "subjects": [{
    "name": "IT-Grundlagen",
    "topics": [{
      "name": "Hardware",
      "subtopics": [{
        "name": "CPU",
        "studyNotes": [{"name": "Registers", "markdownText": "Fast storage."}],
        "flashcards": []
      }],
      "quiz": {
        "name": "Hardware Quiz",
        "questions": [{
          "subtopic": "CPU",
          "markdownText": "What stores values closest to the CPU?",
          "answerOptions": [
            {"markdownText": "Registers", "isCorrect": true},
            {"markdownText": "HDD", "isCorrect": false},
            {"markdownText": "Tape", "isCorrect": false},
            {"markdownText": "DVD", "isCorrect": false}
          ]
        }]
      }
    }]
  }]
}
''';

const _flashcardsOnlySeed = '''
{
  "version": 1,
  "subjects": [{
    "name": "IT-Grundlagen",
    "topics": [{
      "name": "Hardware",
      "subtopics": [{
        "name": "CPU",
        "studyNotes": null,
        "flashcards": [{
          "frontMarkdown": "What is a register?",
          "backMarkdown": "Very fast CPU storage."
        }]
      }],
      "quiz": null
    }]
  }]
}
''';

const _updatedFlashcardsOnlySeed = '''
{
  "version": 1,
  "subjects": [{
    "name": "IT-Grundlagen",
    "topics": [{
      "name": "Hardware",
      "subtopics": [{
        "name": "CPU",
        "studyNotes": null,
        "flashcards": [{
          "frontMarkdown": "What is a register?",
          "backMarkdown": "Updated CPU storage."
        }]
      }],
      "quiz": null
    }]
  }]
}
''';

const _renamedFlashcardsOnlySeed = '''
{
  "version": 1,
  "subjects": [{
    "name": "IT-Grundlagen",
    "topics": [{
      "name": "Hardware",
      "subtopics": [{
        "name": "CPU",
        "studyNotes": null,
        "flashcards": [{
          "frontMarkdown": "How would you define a register?",
          "backMarkdown": "Updated CPU storage."
        }]
      }],
      "quiz": null
    }]
  }]
}
''';

class _MemoryStudyRepositories
    implements
        SubjectsRepository,
        TopicsRepository,
        SubtopicsRepository,
        StudyNotesRepository,
        FlashcardsRepository,
        QuizzesRepository,
        QuestionsRepository,
        AnswerOptionsRepository {
  final subjects = <Subject>[];
  final topics = <Topic>[];
  final subtopics = <Subtopic>[];
  final notes = <StudyNote>[];
  final flashcards = <Flashcard>[];
  final quizzes = <Quiz>[];
  final questions = <Question>[];
  final answers = <AnswerOption>[];
  var _nextId = 0;

  String _id() => '${++_nextId}';
  DateTime get _now => DateTime(2026);

  @override
  Future<List<Subject>> getSubjects() async => List.of(subjects);

  @override
  Future<Subject> addSubject(String name) async {
    final item = Subject(id: _id(), name: name, createdAt: _now);
    subjects.add(item);
    return item;
  }

  @override
  Future<void> removeSubject(String id) async =>
      subjects.removeWhere((item) => item.id == id);

  @override
  Future<List<Topic>> getTopicsBySubjectId(String subjectId) async =>
      topics.where((item) => item.subjectId == subjectId).toList();

  @override
  Future<Topic> addTopic({
    required String subjectId,
    required String name,
  }) async {
    final item = Topic(
      id: _id(),
      subjectId: subjectId,
      name: name,
      createdAt: _now,
    );
    topics.add(item);
    return item;
  }

  @override
  Future<void> removeTopic(String id) async =>
      topics.removeWhere((item) => item.id == id);

  @override
  Future<List<Subtopic>> getSubtopicsByTopicId(String topicId) async =>
      subtopics.where((item) => item.topicId == topicId).toList();

  @override
  Future<Subtopic> addSubtopic({
    required String topicId,
    required String name,
  }) async {
    final item = Subtopic(
      id: _id(),
      topicId: topicId,
      name: name,
      createdAt: _now,
    );
    subtopics.add(item);
    return item;
  }

  @override
  Future<void> removeSubtopic(String id) async =>
      subtopics.removeWhere((item) => item.id == id);

  @override
  Future<List<StudyNote>> getStudyNotesBySubtopicId(String subtopicId) async =>
      notes.where((item) => item.subtopicId == subtopicId).toList();

  @override
  Future<StudyNote> addStudyNote({
    required String subtopicId,
    required String name,
    required String markdownText,
  }) async {
    final item = StudyNote(
      id: _id(),
      subtopicId: subtopicId,
      name: name,
      markdownText: markdownText,
      createdAt: _now,
    );
    notes.add(item);
    return item;
  }

  @override
  Future<void> removeStudyNote(String id) async =>
      notes.removeWhere((item) => item.id == id);

  @override
  Future<List<Flashcard>> getFlashcardsBySubtopicId(String subtopicId) async =>
      flashcards.where((item) => item.subtopicId == subtopicId).toList();

  @override
  Future<Flashcard> addFlashcard({
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  }) async {
    final item = Flashcard(
      id: _id(),
      subtopicId: subtopicId,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
      createdAt: _now,
    );
    flashcards.add(item);
    return item;
  }

  @override
  Future<void> removeFlashcard(String id) async =>
      flashcards.removeWhere((item) => item.id == id);

  @override
  Future<void> updateFlashcard({
    required String id,
    required String subtopicId,
    required String frontMarkdown,
    required String backMarkdown,
  }) async {
    final index = flashcards.indexWhere((item) => item.id == id);
    final current = flashcards[index];
    flashcards[index] = Flashcard(
      id: current.id,
      subtopicId: subtopicId,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
      createdAt: current.createdAt,
      updatedAt: _now,
    );
  }

  @override
  Future<Quiz?> getQuizByTopicId(String topicId) async =>
      quizzes.where((item) => item.topicId == topicId).firstOrNull;

  @override
  Future<Quiz> addQuiz({required String topicId, required String name}) async {
    final item = Quiz(id: _id(), topicId: topicId, name: name, createdAt: _now);
    quizzes.add(item);
    return item;
  }

  @override
  Future<void> removeQuiz(String id) async =>
      quizzes.removeWhere((item) => item.id == id);

  @override
  Future<List<Question>> getQuestionsByQuizId(String quizId) async =>
      questions.where((item) => item.quizId == quizId).toList();

  @override
  Future<Question> addQuestion({
    required String quizId,
    required String subtopicId,
    required String markdownText,
    String? explanationMarkdown,
  }) async {
    final item = Question(
      id: _id(),
      quizId: quizId,
      subtopicId: subtopicId,
      markdownText: markdownText,
      explanationMarkdown: explanationMarkdown,
      createdAt: _now,
    );
    questions.add(item);
    return item;
  }

  @override
  Future<void> removeQuestion(String id) async =>
      questions.removeWhere((item) => item.id == id);

  @override
  Future<List<AnswerOption>> getAnswerOptionsByQuestionId(String id) async =>
      answers.where((item) => item.questionId == id).toList();

  @override
  Future<AnswerOption> addAnswerOption({
    required String questionId,
    required String markdownText,
    required bool isCorrect,
  }) async {
    final item = AnswerOption(
      id: _id(),
      questionId: questionId,
      markdownText: markdownText,
      isCorrect: isCorrect,
      createdAt: _now,
    );
    answers.add(item);
    return item;
  }

  @override
  Future<void> removeAnswerOption(String id) async =>
      answers.removeWhere((item) => item.id == id);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _UnusedExamRepositories
    implements
        ExamSectionsRepository,
        ExamTipsRepository,
        PracticeExamsRepository,
        PracticeExamQuestionsRepository,
        PracticeExamAnswerOptionsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    throw UnsupportedError('Exam repositories are not used by this test.');
  }
}
