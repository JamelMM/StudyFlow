import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:frontend/features/seed_import/application/seed_import_progress.dart';
import 'package:frontend/features/seed_import/application/seed_import_batch_writer.dart';
import 'package:frontend/features/seed_import/application/seed_import_checkpoint.dart';
import 'package:frontend/features/quiz/domain/repositories/answer_options_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/questions_repository.dart';
import 'package:frontend/features/quiz/domain/repositories/quizzes_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/study_notes_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/subjects_repository.dart';
import 'package:frontend/features/study_content/domain/repositories/topics_repository.dart';
import 'package:frontend/features/exam/domain/repositories/exam_sections_repository.dart';
import 'package:frontend/features/exam/domain/repositories/exam_tips_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_answer_options_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exam_questions_repository.dart';
import 'package:frontend/features/exam/domain/repositories/practice_exams_repository.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/repositories/subtopics_repository.dart';

class ImportStudySeed {
  const ImportStudySeed({
    required this.parser,
    required this.validation,
    required this.subjectsRepository,
    required this.topicsRepository,
    required this.subtopicsRepository,
    required this.studyNotesRepository,
    required this.quizzesRepository,
    required this.questionsRepository,
    required this.answerOptionsRepository,
    required this.examSectionsRepository,
    required this.examTipsRepository,
    required this.practiceExamsRepository,
    required this.practiceExamQuestionsRepository,
    required this.practiceExamAnswerOptionsRepository,
    this.batchWriter,
    this.checkpoint = const DirectSeedImportCheckpoint(),
  });

  final StudySeedParser parser;
  final StudySeedValidation validation;
  final SubjectsRepository subjectsRepository;
  final TopicsRepository topicsRepository;
  final SubtopicsRepository subtopicsRepository;
  final StudyNotesRepository studyNotesRepository;
  final QuizzesRepository quizzesRepository;
  final QuestionsRepository questionsRepository;
  final AnswerOptionsRepository answerOptionsRepository;
  final ExamSectionsRepository examSectionsRepository;
  final ExamTipsRepository examTipsRepository;
  final PracticeExamsRepository practiceExamsRepository;
  final PracticeExamQuestionsRepository practiceExamQuestionsRepository;
  final PracticeExamAnswerOptionsRepository practiceExamAnswerOptionsRepository;
  final SeedImportBatchWriter? batchWriter;
  final SeedImportCheckpoint checkpoint;

  static const _maxCreateAttempts = 8;

  Future<T> _createWithRetry<T>(Future<T> Function() create) async {
    Object? lastError;

    for (var attempt = 1; attempt <= _maxCreateAttempts; attempt++) {
      try {
        return await create();
      } catch (error) {
        lastError = error;

        if (!_isToStoreCreateError(error) || attempt == _maxCreateAttempts) {
          rethrow;
        }

        await Future.delayed(Duration(milliseconds: 120 * attempt));
      }
    }

    throw lastError ?? Exception('Could not create item.');
  }

  bool _isToStoreCreateError(Object error) {
    return error.toString().toLowerCase().contains('could not create');
  }

  Future<T> _existingOrCreate<T>({
    required T? existing,
    required Future<T> Function() create,
    required Future<void> Function(T item) remove,
    required List<Future<void> Function()> rollbackActions,
  }) async {
    if (existing != null) {
      return existing;
    }

    final created = await _createWithRetry(create);
    rollbackActions.add(() => remove(created));
    await checkpoint.flush();
    return created;
  }

  Future<SeedImportResult> call(
    String jsonText, {
    void Function(SeedImportProgress progress)? onProgress,
  }) async {
    final seed = parser.parse(jsonText);

    final validationError = validation.validate(seed);

    if (validationError != null) {
      throw FormatException(validationError);
    }

    final totalItems = _countItems(seed);
    var processedItems = 0;
    var createdItems = 0;
    var skippedItems = 0;

    void report(String step, {required bool created}) {
      processedItems++;
      if (created) {
        createdItems++;
      } else {
        skippedItems++;
      }
      onProgress?.call(
        SeedImportProgress(
          processedItems: processedItems,
          totalItems: totalItems,
          currentStep: step,
        ),
      );
    }

    final rollbackActions = <Future<void> Function()>[];

    try {
      await _importSubjects(seed, report, rollbackActions);
      await _importExamSections(seed, report, rollbackActions);
    } catch (_) {
      await _rollback(rollbackActions);
      rethrow;
    }

    return SeedImportResult(
      createdItems: createdItems,
      skippedItems: skippedItems,
    );
  }

  Future<void> _importSubjects(
    StudySeed seed,
    void Function(String step, {required bool created}) report,
    List<Future<void> Function()> rollbackActions,
  ) async {
    for (final seedSubject in seed.subjects) {
      final existingSubjects = await subjectsRepository.getSubjects();
      final existingSubject = _findByName(existingSubjects, seedSubject.name);
      final subject = await _existingOrCreate(
        existing: existingSubject,
        create: () => subjectsRepository.addSubject(seedSubject.name),
        remove: (item) => subjectsRepository.removeSubject(item.id),
        rollbackActions: rollbackActions,
      );
      report('Subject: ${seedSubject.name}', created: existingSubject == null);

      for (final seedTopic in seedSubject.topics) {
        final existingTopics = await topicsRepository.getTopicsBySubjectId(
          subject.id,
        );
        final existingTopic = _findByName(existingTopics, seedTopic.name);
        final topic = await _existingOrCreate(
          existing: existingTopic,
          create: () => topicsRepository.addTopic(
            subjectId: subject.id,
            name: seedTopic.name,
          ),
          remove: (item) => topicsRepository.removeTopic(item.id),
          rollbackActions: rollbackActions,
        );
        report('Topic: ${seedTopic.name}', created: existingTopic == null);

        final subtopicsByName = <String, Subtopic>{};

        for (final seedSubtopic in seedTopic.subtopics) {
          final existingSubtopics = await subtopicsRepository
              .getSubtopicsByTopicId(topic.id);
          final existingSubtopic = _findByName(
            existingSubtopics,
            seedSubtopic.name,
          );
          final subtopic = await _existingOrCreate(
            existing: existingSubtopic,
            create: () => subtopicsRepository.addSubtopic(
              topicId: topic.id,
              name: seedSubtopic.name,
            ),
            remove: (item) => subtopicsRepository.removeSubtopic(item.id),
            rollbackActions: rollbackActions,
          );
          subtopicsByName[seedSubtopic.name.trim().toLowerCase()] = subtopic;
          report(
            'Subtopic: ${seedSubtopic.name}',
            created: existingSubtopic == null,
          );

          final existingNotes = await studyNotesRepository
              .getStudyNotesBySubtopicId(subtopic.id);
          final missingNotes = seedSubtopic.studyNotes
              .where((note) => _findByName(existingNotes, note.name) == null)
              .toList();
          await _addStudyNotes(subtopic.id, missingNotes, rollbackActions);
          for (final seedNote in seedSubtopic.studyNotes) {
            report(
              'Study note: ${seedNote.name}',
              created: missingNotes.contains(seedNote),
            );
          }
        }

        final seedQuiz = seedTopic.quiz;

        if (seedQuiz == null) {
          continue;
        }

        final existingQuiz = await quizzesRepository.getQuizByTopicId(topic.id);
        if (existingQuiz != null &&
            _normalize(existingQuiz.name) != _normalize(seedQuiz.name)) {
          throw FormatException(
            'Topic "${seedTopic.name}" already has a different quiz.',
          );
        }
        final quiz = await _existingOrCreate(
          existing: existingQuiz,
          create: () =>
              quizzesRepository.addQuiz(topicId: topic.id, name: seedQuiz.name),
          remove: (item) => quizzesRepository.removeQuiz(item.id),
          rollbackActions: rollbackActions,
        );
        report('Quiz: ${seedQuiz.name}', created: existingQuiz == null);

        for (final seedQuestion in seedQuiz.questions) {
          final requestedSubtopicName = seedQuestion.subtopicName?.trim();
          final questionSubtopic =
              requestedSubtopicName == null || requestedSubtopicName.isEmpty
              ? subtopicsByName.values.single
              : subtopicsByName[requestedSubtopicName.toLowerCase()]!;

          final existingQuestions = await questionsRepository
              .getQuestionsByQuizId(quiz.id);
          final existingQuestion = _findByMarkdown(
            existingQuestions,
            seedQuestion.markdownText,
          );
          final question = await _existingOrCreate(
            existing: existingQuestion,
            create: () => questionsRepository.addQuestion(
              quizId: quiz.id,
              subtopicId: questionSubtopic.id,
              markdownText: seedQuestion.markdownText,
              explanationMarkdown: seedQuestion.explanationMarkdown,
            ),
            remove: (item) => questionsRepository.removeQuestion(item.id),
            rollbackActions: rollbackActions,
          );
          report('Quiz question', created: existingQuestion == null);

          final existingAnswers = await answerOptionsRepository
              .getAnswerOptionsByQuestionId(question.id);
          final missingAnswers = <SeedAnswerOption>[];
          for (final seedAnswerOption in seedQuestion.answerOptions) {
            final existingAnswer = _findByMarkdown(
              existingAnswers,
              seedAnswerOption.markdownText,
            );
            if (existingAnswer == null) {
              missingAnswers.add(seedAnswerOption);
            } else if (existingAnswer.isCorrect != seedAnswerOption.isCorrect) {
              throw FormatException(
                'Answer "${seedAnswerOption.markdownText}" already exists '
                'with a different correctness value.',
              );
            }
          }
          await _addQuizAnswers(question.id, missingAnswers, rollbackActions);
          for (final seedAnswerOption in seedQuestion.answerOptions) {
            report(
              'Quiz answer',
              created: missingAnswers.contains(seedAnswerOption),
            );
          }
        }
      }
    }
  }

  Future<void> _importExamSections(
    StudySeed seed,
    void Function(String step, {required bool created}) report,
    List<Future<void> Function()> rollbackActions,
  ) async {
    for (final seedExamSection in seed.examSections) {
      final existingSections = await examSectionsRepository.getExamSections();
      final existingSection = _findByName(
        existingSections,
        seedExamSection.name,
      );
      final examSection = await _existingOrCreate(
        existing: existingSection,
        create: () =>
            examSectionsRepository.addExamSection(seedExamSection.name),
        remove: (item) => examSectionsRepository.removeExamSection(item.id),
        rollbackActions: rollbackActions,
      );
      report(
        'Exam section: ${seedExamSection.name}',
        created: existingSection == null,
      );

      final existingTips = await examTipsRepository.getExamTipsBySectionId(
        examSection.id,
      );
      final missingTips = seedExamSection.tips
          .where((tip) => _findByName(existingTips, tip.name) == null)
          .toList();
      await _addExamTips(examSection.id, missingTips, rollbackActions);
      for (final seedTip in seedExamSection.tips) {
        final existingTip = _findByName(existingTips, seedTip.name);
        report('Exam tip: ${seedTip.name}', created: existingTip == null);
      }

      for (final seedPracticeExam in seedExamSection.practiceExams) {
        final existingExams = await practiceExamsRepository
            .getPracticeExamsBySectionId(examSection.id);
        final existingExam = _findByName(existingExams, seedPracticeExam.name);
        final practiceExam = await _existingOrCreate(
          existing: existingExam,
          create: () => practiceExamsRepository.addPracticeExam(
            examSectionId: examSection.id,
            name: seedPracticeExam.name,
            passingPercentage: seedPracticeExam.passingPercentage,
            durationMinutes: seedPracticeExam.durationMinutes,
          ),
          remove: (item) => practiceExamsRepository.removePracticeExam(item.id),
          rollbackActions: rollbackActions,
        );
        report(
          'Practice exam: ${seedPracticeExam.name}',
          created: existingExam == null,
        );

        for (final seedQuestion in seedPracticeExam.questions) {
          final subtopicId = await _resolveSubtopicId(
            seedQuestion.subtopicReference,
          );
          final existingQuestions = await practiceExamQuestionsRepository
              .getQuestionsByPracticeExamId(practiceExam.id);
          final existingQuestion = _findByMarkdown(
            existingQuestions,
            seedQuestion.markdownText,
          );
          final question = await _existingOrCreate(
            existing: existingQuestion,
            create: () => practiceExamQuestionsRepository.addQuestion(
              practiceExamId: practiceExam.id,
              subtopicId: subtopicId,
              markdownText: seedQuestion.markdownText,
              explanationMarkdown: seedQuestion.explanationMarkdown,
            ),
            remove: (item) =>
                practiceExamQuestionsRepository.removeQuestion(item.id),
            rollbackActions: rollbackActions,
          );
          report('Practice exam question', created: existingQuestion == null);

          final existingAnswers = await practiceExamAnswerOptionsRepository
              .getAnswerOptionsByQuestionId(question.id);
          final missingAnswers = <SeedAnswerOption>[];
          for (final seedAnswer in seedQuestion.answerOptions) {
            final existingAnswer = _findByMarkdown(
              existingAnswers,
              seedAnswer.markdownText,
            );
            if (existingAnswer == null) {
              missingAnswers.add(seedAnswer);
            } else if (existingAnswer.isCorrect != seedAnswer.isCorrect) {
              throw FormatException(
                'Practice exam answer "${seedAnswer.markdownText}" already '
                'exists with a different correctness value.',
              );
            }
          }
          await _addPracticeExamAnswers(
            question.id,
            missingAnswers,
            rollbackActions,
          );
          for (final seedAnswer in seedQuestion.answerOptions) {
            report(
              'Practice exam answer',
              created: missingAnswers.contains(seedAnswer),
            );
          }
        }
      }
    }
  }

  Future<String?> _resolveSubtopicId(SeedSubtopicReference? reference) async {
    if (reference == null) {
      return null;
    }

    final subject = _findByName(
      await subjectsRepository.getSubjects(),
      reference.subjectName,
    );
    if (subject == null) {
      throw FormatException(
        'Unknown subject "${reference.subjectName}" in practice exam question.',
      );
    }

    final topic = _findByName(
      await topicsRepository.getTopicsBySubjectId(subject.id),
      reference.topicName,
    );
    if (topic == null) {
      throw FormatException(
        'Unknown topic "${reference.topicName}" in practice exam question.',
      );
    }

    final subtopic = _findByName(
      await subtopicsRepository.getSubtopicsByTopicId(topic.id),
      reference.subtopicName,
    );
    if (subtopic == null) {
      throw FormatException(
        'Unknown subtopic "${reference.subtopicName}" in practice exam question.',
      );
    }

    return subtopic.id;
  }

  Future<void> _addStudyNotes(
    String subtopicId,
    List<SeedStudyNote> notes,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (notes.isEmpty) return;
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addStudyNotes(
        subtopicId: subtopicId,
        notes: notes,
      );
      for (final id in ids) {
        rollbackActions.add(() => studyNotesRepository.removeStudyNote(id));
      }
      return;
    }
    for (final note in notes) {
      final created = await _createWithRetry(
        () => studyNotesRepository.addStudyNote(
          subtopicId: subtopicId,
          name: note.name,
          markdownText: note.markdownText,
        ),
      );
      rollbackActions.add(
        () => studyNotesRepository.removeStudyNote(created.id),
      );
    }
  }

  Future<void> _addQuizAnswers(
    String questionId,
    List<SeedAnswerOption> answers,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (answers.isEmpty) return;
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addQuizAnswers(
        questionId: questionId,
        answers: answers,
      );
      for (final id in ids) {
        rollbackActions.add(
          () => answerOptionsRepository.removeAnswerOption(id),
        );
      }
      return;
    }
    for (final answer in answers) {
      final created = await _createWithRetry(
        () => answerOptionsRepository.addAnswerOption(
          questionId: questionId,
          markdownText: answer.markdownText,
          isCorrect: answer.isCorrect,
        ),
      );
      rollbackActions.add(
        () => answerOptionsRepository.removeAnswerOption(created.id),
      );
    }
  }

  Future<void> _addExamTips(
    String examSectionId,
    List<SeedExamTip> tips,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (tips.isEmpty) return;
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addExamTips(
        examSectionId: examSectionId,
        tips: tips,
      );
      for (final id in ids) {
        rollbackActions.add(() => examTipsRepository.removeExamTip(id));
      }
      return;
    }
    for (final tip in tips) {
      final created = await _createWithRetry(
        () => examTipsRepository.addExamTip(
          examSectionId: examSectionId,
          name: tip.name,
          markdownText: tip.markdownText,
        ),
      );
      rollbackActions.add(() => examTipsRepository.removeExamTip(created.id));
    }
  }

  Future<void> _addPracticeExamAnswers(
    String questionId,
    List<SeedAnswerOption> answers,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (answers.isEmpty) return;
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addPracticeExamAnswers(
        practiceExamQuestionId: questionId,
        answers: answers,
      );
      for (final id in ids) {
        rollbackActions.add(
          () => practiceExamAnswerOptionsRepository.removeAnswerOption(id),
        );
      }
      return;
    }
    for (final answer in answers) {
      final created = await _createWithRetry(
        () => practiceExamAnswerOptionsRepository.addAnswerOption(
          practiceExamQuestionId: questionId,
          markdownText: answer.markdownText,
          isCorrect: answer.isCorrect,
        ),
      );
      rollbackActions.add(
        () =>
            practiceExamAnswerOptionsRepository.removeAnswerOption(created.id),
      );
    }
  }

  Future<void> _rollback(List<Future<void> Function()> actions) async {
    Object? firstError;
    for (final action in actions.reversed) {
      try {
        await action();
      } catch (error) {
        firstError ??= error;
      }
    }
    if (firstError != null) {
      throw Exception('Seed import rollback failed: $firstError');
    }
  }

  T? _findByName<T>(Iterable<T> items, String name) {
    final normalizedName = _normalize(name);
    for (final item in items) {
      final itemName = (item as dynamic).name as String;
      if (_normalize(itemName) == normalizedName) {
        return item;
      }
    }
    return null;
  }

  T? _findByMarkdown<T>(Iterable<T> items, String markdownText) {
    final normalizedText = _normalize(markdownText);
    for (final item in items) {
      final itemText = (item as dynamic).markdownText as String;
      if (_normalize(itemText) == normalizedText) {
        return item;
      }
    }
    return null;
  }

  String _normalize(String value) => value.trim().toLowerCase();

  int _countItems(StudySeed seed) {
    var count = 0;
    for (final subject in seed.subjects) {
      count++;
      for (final topic in subject.topics) {
        count++;
        for (final subtopic in topic.subtopics) {
          count += 1 + subtopic.studyNotes.length;
        }
        final quiz = topic.quiz;
        if (quiz != null) {
          count++;
          for (final question in quiz.questions) {
            count += 1 + question.answerOptions.length;
          }
        }
      }
    }
    for (final section in seed.examSections) {
      count += 1 + section.tips.length;
      for (final exam in section.practiceExams) {
        count++;
        for (final question in exam.questions) {
          count += 1 + question.answerOptions.length;
        }
      }
    }
    return count;
  }
}
