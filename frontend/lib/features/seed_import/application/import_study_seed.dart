import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/features/seed_import/application/study_seed_parser.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';
import 'package:frontend/features/seed_import/application/study_seed_validation.dart';
import 'package:frontend/features/seed_import/application/seed_import_progress.dart';
import 'package:frontend/features/seed_import/application/seed_import_batch_writer.dart';
import 'package:frontend/features/seed_import/application/seed_import_checkpoint.dart';
import 'package:frontend/features/seed_import/application/seed_import_transaction.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/repositories/flashcards_repository.dart';
import 'package:frontend/features/quiz/domain/models/question.dart';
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
import 'package:frontend/features/exam/domain/models/practice_exam_question.dart';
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
    required this.flashcardsRepository,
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
    this.transaction = const DirectSeedImportTransaction(),
  });

  final StudySeedParser parser;
  final StudySeedValidation validation;
  final SubjectsRepository subjectsRepository;
  final TopicsRepository topicsRepository;
  final SubtopicsRepository subtopicsRepository;
  final StudyNotesRepository studyNotesRepository;
  final FlashcardsRepository flashcardsRepository;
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
  final SeedImportTransaction transaction;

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
    final message = error.toString().toLowerCase();
    return message.contains('could not create') ||
        message.contains('failed to generate primary key') ||
        message.contains('unable to generate id');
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
      throw validationError;
    }

    final totalItems = _countItems(seed);
    var processedItems = 0;
    var createdItems = 0;
    var skippedItems = 0;

    void report(
      SeedImportStep step, {
      String? itemName,
      required bool created,
    }) {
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
          step: step,
          itemName: itemName,
        ),
      );
    }

    final rollbackActions = <Future<void> Function()>[];

    try {
      await transaction.run(() async {
        await _importSubjects(seed, report, rollbackActions);
        await _importExamSections(seed, report, rollbackActions);
        await checkpoint.flush();
      });
    } catch (_) {
      if (!transaction.handlesRollback) {
        await _rollback(rollbackActions);
      }
      rethrow;
    }

    return SeedImportResult(
      createdItems: createdItems,
      skippedItems: skippedItems,
    );
  }

  Future<void> _importSubjects(
    StudySeed seed,
    void Function(
      SeedImportStep step, {
      String? itemName,
      required bool created,
    })
    report,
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
      report(
        SeedImportStep.subject,
        itemName: seedSubject.name,
        created: existingSubject == null,
      );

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
        report(
          SeedImportStep.topic,
          itemName: seedTopic.name,
          created: existingTopic == null,
        );

        final existingSubtopics = await subtopicsRepository
            .getSubtopicsByTopicId(topic.id);

        final missingSeedSubtopics = seedTopic.subtopics.where((seedSubtopic) {
          return _findByName(existingSubtopics, seedSubtopic.name) == null;
        }).toList();

        final createdSubtopics = await _addSubtopics(
          topic.id,
          missingSeedSubtopics,
          rollbackActions,
        );

        final subtopicsByName = <String, Subtopic>{
          for (final subtopic in [...existingSubtopics, ...createdSubtopics])
            _normalize(subtopic.name): subtopic,
        };

        final createdSubtopicNames = {
          for (final subtopic in missingSeedSubtopics)
            _normalize(subtopic.name),
        };

        for (final seedSubtopic in seedTopic.subtopics) {
          final normalizedName = _normalize(seedSubtopic.name);
          final subtopic = subtopicsByName[normalizedName]!;

          report(
            SeedImportStep.subtopic,
            itemName: seedSubtopic.name,
            created: createdSubtopicNames.contains(normalizedName),
          );

          final existingNotes = await studyNotesRepository
              .getStudyNotesBySubtopicId(subtopic.id);

          final missingNotes = seedSubtopic.studyNotes
              .where((note) => _findByName(existingNotes, note.name) == null)
              .toList();

          await _addStudyNotes(subtopic.id, missingNotes, rollbackActions);

          for (final seedNote in seedSubtopic.studyNotes) {
            report(
              SeedImportStep.studyNote,
              itemName: seedNote.name,
              created: missingNotes.contains(seedNote),
            );
          }

          final existingFlashcards = await flashcardsRepository
              .getFlashcardsBySubtopicId(subtopic.id);
          final missingFlashcards = <SeedFlashcard>[];
          for (final seedFlashcard in seedSubtopic.flashcards) {
            var existingFlashcard = _findByFrontMarkdown(
              existingFlashcards,
              seedFlashcard.frontMarkdown,
            );
            existingFlashcard ??= _findUniqueByBackMarkdown(
              existingFlashcards,
              seedFlashcard.backMarkdown,
            );
            if (existingFlashcard == null) {
              missingFlashcards.add(seedFlashcard);
            } else if (_normalize(existingFlashcard.frontMarkdown) !=
                    _normalize(seedFlashcard.frontMarkdown) ||
                _normalize(existingFlashcard.backMarkdown) !=
                    _normalize(seedFlashcard.backMarkdown)) {
              final matchedFlashcard = existingFlashcard;
              await flashcardsRepository.updateFlashcard(
                id: matchedFlashcard.id,
                subtopicId: subtopic.id,
                frontMarkdown: seedFlashcard.frontMarkdown,
                backMarkdown: seedFlashcard.backMarkdown,
              );
              rollbackActions.add(
                () => flashcardsRepository.updateFlashcard(
                  id: matchedFlashcard.id,
                  subtopicId: matchedFlashcard.subtopicId,
                  frontMarkdown: matchedFlashcard.frontMarkdown,
                  backMarkdown: matchedFlashcard.backMarkdown,
                ),
              );
            }
          }
          await _addFlashcards(subtopic.id, missingFlashcards, rollbackActions);
          for (final seedFlashcard in seedSubtopic.flashcards) {
            report(
              SeedImportStep.flashcard,
              created: missingFlashcards.contains(seedFlashcard),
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
          throw SeedInputIssue(
            SeedInputProblem.differentQuizAlreadyExists,
            name: seedTopic.name,
          );
        }
        final quiz = await _existingOrCreate(
          existing: existingQuiz,
          create: () =>
              quizzesRepository.addQuiz(topicId: topic.id, name: seedQuiz.name),
          remove: (item) => quizzesRepository.removeQuiz(item.id),
          rollbackActions: rollbackActions,
        );
        report(
          SeedImportStep.quiz,
          itemName: seedQuiz.name,
          created: existingQuiz == null,
        );

        final existingQuestions = await questionsRepository
            .getQuestionsByQuizId(quiz.id);
        final missingQuestionItems = <SeedQuizQuestionBatchItem>[];

        for (final seedQuestion in seedQuiz.questions) {
          final requestedSubtopicName = seedQuestion.subtopicName?.trim();
          final questionSubtopic =
              requestedSubtopicName == null || requestedSubtopicName.isEmpty
              ? subtopicsByName.values.single
              : subtopicsByName[_normalize(requestedSubtopicName)]!;
          final existingQuestion = _findByMarkdown(
            existingQuestions,
            seedQuestion.markdownText,
          );
          if (existingQuestion == null) {
            missingQuestionItems.add(
              SeedQuizQuestionBatchItem(
                question: seedQuestion,
                subtopicId: questionSubtopic.id,
              ),
            );
          }
        }

        final createdQuestions = await _addQuizQuestions(
          quiz.id,
          missingQuestionItems,
          rollbackActions,
        );
        final questionsByMarkdown = <String, Question>{
          for (final question in [...existingQuestions, ...createdQuestions])
            _normalize(question.markdownText): question,
        };
        final createdQuestionTexts = {
          for (final item in missingQuestionItems)
            _normalize(item.question.markdownText),
        };

        for (final seedQuestion in seedQuiz.questions) {
          final normalizedText = _normalize(seedQuestion.markdownText);
          final question = questionsByMarkdown[normalizedText]!;
          report(
            SeedImportStep.quizQuestion,
            created: createdQuestionTexts.contains(normalizedText),
          );

          final existingAnswers = await answerOptionsRepository
              .getAnswerOptionsByQuestionId(question.id);
          final missingAnswers = <SeedAnswerOption>[];
          for (final seedAnswerOption in seedQuestion.answerOptions) {
            final matchingAnswers = existingAnswers
                .where(
                  (answer) =>
                      _normalize(answer.markdownText) ==
                      _normalize(seedAnswerOption.markdownText),
                )
                .toList();
            if (matchingAnswers.isEmpty) {
              missingAnswers.add(seedAnswerOption);
            } else if (matchingAnswers.any(
              (answer) => answer.isCorrect != seedAnswerOption.isCorrect,
            )) {
              throw SeedInputIssue(
                SeedInputProblem.conflictingQuizAnswer,
                name: seedAnswerOption.markdownText,
              );
            } else {
              for (final duplicate in matchingAnswers.skip(1)) {
                await answerOptionsRepository.removeAnswerOption(duplicate.id);
                rollbackActions.add(
                  () => answerOptionsRepository.addAnswerOption(
                    questionId: duplicate.questionId,
                    markdownText: duplicate.markdownText,
                    isCorrect: duplicate.isCorrect,
                  ),
                );
              }
            }
          }
          await _addQuizAnswers(question.id, missingAnswers, rollbackActions);
          for (final seedAnswerOption in seedQuestion.answerOptions) {
            report(
              SeedImportStep.quizAnswer,
              created: missingAnswers.contains(seedAnswerOption),
            );
          }
        }
      }
    }
  }

  Future<void> _importExamSections(
    StudySeed seed,
    void Function(
      SeedImportStep step, {
      String? itemName,
      required bool created,
    })
    report,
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
        SeedImportStep.examSection,
        itemName: seedExamSection.name,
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
        report(
          SeedImportStep.examTip,
          itemName: seedTip.name,
          created: existingTip == null,
        );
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
          SeedImportStep.practiceExam,
          itemName: seedPracticeExam.name,
          created: existingExam == null,
        );

        final existingQuestions = await practiceExamQuestionsRepository
            .getQuestionsByPracticeExamId(practiceExam.id);
        final missingQuestionItems = <SeedPracticeExamQuestionBatchItem>[];

        for (final seedQuestion in seedPracticeExam.questions) {
          final existingQuestion = _findByMarkdown(
            existingQuestions,
            seedQuestion.markdownText,
          );
          if (existingQuestion == null) {
            missingQuestionItems.add(
              SeedPracticeExamQuestionBatchItem(
                question: seedQuestion,
                subtopicId: await _resolveSubtopicId(
                  seedQuestion.subtopicReference,
                ),
              ),
            );
          }
        }

        final createdQuestions = await _addPracticeExamQuestions(
          practiceExam.id,
          missingQuestionItems,
          rollbackActions,
        );
        final questionsByMarkdown = <String, PracticeExamQuestion>{
          for (final question in [...existingQuestions, ...createdQuestions])
            _normalize(question.markdownText): question,
        };
        final createdQuestionTexts = {
          for (final item in missingQuestionItems)
            _normalize(item.question.markdownText),
        };

        for (final seedQuestion in seedPracticeExam.questions) {
          final normalizedText = _normalize(seedQuestion.markdownText);
          final question = questionsByMarkdown[normalizedText]!;
          report(
            SeedImportStep.practiceExamQuestion,
            created: createdQuestionTexts.contains(normalizedText),
          );

          final existingAnswers = await practiceExamAnswerOptionsRepository
              .getAnswerOptionsByQuestionId(question.id);
          final missingAnswers = <SeedAnswerOption>[];
          for (final seedAnswer in seedQuestion.answerOptions) {
            final matchingAnswers = existingAnswers
                .where(
                  (answer) =>
                      _normalize(answer.markdownText) ==
                      _normalize(seedAnswer.markdownText),
                )
                .toList();
            if (matchingAnswers.isEmpty) {
              missingAnswers.add(seedAnswer);
            } else if (matchingAnswers.any(
              (answer) => answer.isCorrect != seedAnswer.isCorrect,
            )) {
              throw SeedInputIssue(
                SeedInputProblem.conflictingExamAnswer,
                name: seedAnswer.markdownText,
              );
            } else {
              for (final duplicate in matchingAnswers.skip(1)) {
                await practiceExamAnswerOptionsRepository.removeAnswerOption(
                  duplicate.id,
                );
                rollbackActions.add(
                  () => practiceExamAnswerOptionsRepository.addAnswerOption(
                    practiceExamQuestionId: duplicate.practiceExamQuestionId,
                    markdownText: duplicate.markdownText,
                    isCorrect: duplicate.isCorrect,
                  ),
                );
              }
            }
          }
          await _addPracticeExamAnswers(
            question.id,
            missingAnswers,
            rollbackActions,
          );
          for (final seedAnswer in seedQuestion.answerOptions) {
            report(
              SeedImportStep.practiceExamAnswer,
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
      throw SeedInputIssue(
        SeedInputProblem.unknownExamSubject,
        name: reference.subjectName,
      );
    }

    final topic = _findByName(
      await topicsRepository.getTopicsBySubjectId(subject.id),
      reference.topicName,
    );
    if (topic == null) {
      throw SeedInputIssue(
        SeedInputProblem.unknownExamTopic,
        name: reference.topicName,
      );
    }

    final subtopic = _findByName(
      await subtopicsRepository.getSubtopicsByTopicId(topic.id),
      reference.subtopicName,
    );
    if (subtopic == null) {
      throw SeedInputIssue(
        SeedInputProblem.unknownExamSubtopic,
        name: reference.subtopicName,
      );
    }

    return subtopic.id;
  }

  Future<List<Subtopic>> _addSubtopics(
    String topicId,
    List<SeedSubtopic> subtopics,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (subtopics.isEmpty) {
      return const [];
    }

    final writer = batchWriter;

    if (writer != null) {
      final ids = await writer.addSubtopics(
        topicId: topicId,
        subtopics: subtopics,
      );

      if (ids.length != subtopics.length) {
        throw Exception('Could not batch import all subtopics.');
      }

      final createdAt = DateTime.now();
      final createdSubtopics = <Subtopic>[];

      for (var index = 0; index < subtopics.length; index++) {
        final subtopic = Subtopic(
          id: ids[index],
          topicId: topicId,
          name: subtopics[index].name,
          createdAt: createdAt,
        );

        createdSubtopics.add(subtopic);
        rollbackActions.add(
          () => subtopicsRepository.removeSubtopic(subtopic.id),
        );
      }

      await checkpoint.flush();
      return createdSubtopics;
    }

    final createdSubtopics = <Subtopic>[];

    for (final seedSubtopic in subtopics) {
      final created = await _createWithRetry(
        () => subtopicsRepository.addSubtopic(
          topicId: topicId,
          name: seedSubtopic.name,
        ),
      );

      createdSubtopics.add(created);
      rollbackActions.add(() => subtopicsRepository.removeSubtopic(created.id));
    }

    await checkpoint.flush();
    return createdSubtopics;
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
      if (ids.length != notes.length) {
        throw Exception('Could not batch import all study notes.');
      }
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

  Future<void> _addFlashcards(
    String subtopicId,
    List<SeedFlashcard> flashcards,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (flashcards.isEmpty) return;
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addFlashcards(
        subtopicId: subtopicId,
        flashcards: flashcards,
      );
      if (ids.length != flashcards.length) {
        throw Exception('Could not batch import all flashcards.');
      }
      for (final id in ids) {
        rollbackActions.add(() => flashcardsRepository.removeFlashcard(id));
      }
      return;
    }
    for (final flashcard in flashcards) {
      final created = await _createWithRetry(
        () => flashcardsRepository.addFlashcard(
          subtopicId: subtopicId,
          frontMarkdown: flashcard.frontMarkdown,
          backMarkdown: flashcard.backMarkdown,
        ),
      );
      rollbackActions.add(
        () => flashcardsRepository.removeFlashcard(created.id),
      );
    }
  }

  Future<List<Question>> _addQuizQuestions(
    String quizId,
    List<SeedQuizQuestionBatchItem> questions,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (questions.isEmpty) return const [];
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addQuizQuestions(
        quizId: quizId,
        questions: questions,
      );
      if (ids.length != questions.length) {
        throw Exception('Could not batch import all quiz questions.');
      }
      final createdAt = DateTime.now();
      final createdQuestions = <Question>[];
      for (var index = 0; index < questions.length; index++) {
        final item = questions[index];
        final question = Question(
          id: ids[index],
          quizId: quizId,
          subtopicId: item.subtopicId,
          markdownText: item.question.markdownText,
          explanationMarkdown: item.question.explanationMarkdown,
          createdAt: createdAt,
        );
        createdQuestions.add(question);
        rollbackActions.add(
          () => questionsRepository.removeQuestion(question.id),
        );
      }
      await checkpoint.flush();
      return createdQuestions;
    }

    final createdQuestions = <Question>[];
    for (final item in questions) {
      final created = await _createWithRetry(
        () => questionsRepository.addQuestion(
          quizId: quizId,
          subtopicId: item.subtopicId,
          markdownText: item.question.markdownText,
          explanationMarkdown: item.question.explanationMarkdown,
        ),
      );
      createdQuestions.add(created);
      rollbackActions.add(() => questionsRepository.removeQuestion(created.id));
    }
    await checkpoint.flush();
    return createdQuestions;
  }

  Future<void> _addQuizAnswers(
    String questionId,
    List<SeedAnswerOption> answers,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (answers.isEmpty) return;
    // ToStore can report successful child batches before the FK rows are
    // durable. Answer sets are small, so regular inserts are safer here.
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
      if (ids.length != tips.length) {
        throw Exception('Could not batch import all exam tips.');
      }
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

  Future<List<PracticeExamQuestion>> _addPracticeExamQuestions(
    String practiceExamId,
    List<SeedPracticeExamQuestionBatchItem> questions,
    List<Future<void> Function()> rollbackActions,
  ) async {
    if (questions.isEmpty) return const [];
    final writer = batchWriter;
    if (writer != null) {
      final ids = await writer.addPracticeExamQuestions(
        practiceExamId: practiceExamId,
        questions: questions,
      );
      if (ids.length != questions.length) {
        throw Exception('Could not batch import all practice exam questions.');
      }
      final createdAt = DateTime.now();
      final createdQuestions = <PracticeExamQuestion>[];
      for (var index = 0; index < questions.length; index++) {
        final item = questions[index];
        final question = PracticeExamQuestion(
          id: ids[index],
          practiceExamId: practiceExamId,
          subtopicId: item.subtopicId,
          markdownText: item.question.markdownText,
          explanationMarkdown: item.question.explanationMarkdown,
          createdAt: createdAt,
        );
        createdQuestions.add(question);
        rollbackActions.add(
          () => practiceExamQuestionsRepository.removeQuestion(question.id),
        );
      }
      await checkpoint.flush();
      return createdQuestions;
    }

    final createdQuestions = <PracticeExamQuestion>[];
    for (final item in questions) {
      final created = await _createWithRetry(
        () => practiceExamQuestionsRepository.addQuestion(
          practiceExamId: practiceExamId,
          subtopicId: item.subtopicId,
          markdownText: item.question.markdownText,
          explanationMarkdown: item.question.explanationMarkdown,
        ),
      );
      createdQuestions.add(created);
      rollbackActions.add(
        () => practiceExamQuestionsRepository.removeQuestion(created.id),
      );
    }
    await checkpoint.flush();
    return createdQuestions;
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

  Flashcard? _findByFrontMarkdown(
    Iterable<Flashcard> items,
    String frontMarkdown,
  ) {
    final normalizedText = _normalize(frontMarkdown);
    for (final item in items) {
      if (_normalize(item.frontMarkdown) == normalizedText) {
        return item;
      }
    }
    return null;
  }

  Flashcard? _findUniqueByBackMarkdown(
    Iterable<Flashcard> items,
    String backMarkdown,
  ) {
    final normalizedText = _normalize(backMarkdown);
    final matches = items
        .where((item) => _normalize(item.backMarkdown) == normalizedText)
        .toList();

    return matches.length == 1 ? matches.single : null;
  }

  String _normalize(String value) => value.trim().toLowerCase();

  int _countItems(StudySeed seed) {
    var count = 0;
    for (final subject in seed.subjects) {
      count++;
      for (final topic in subject.topics) {
        count++;
        for (final subtopic in topic.subtopics) {
          count += 1 + subtopic.studyNotes.length + subtopic.flashcards.length;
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
