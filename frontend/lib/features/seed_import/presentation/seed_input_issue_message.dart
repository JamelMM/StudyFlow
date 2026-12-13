import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/l10n/app_localizations.dart';

String seedInputIssueMessage(
  AppLocalizations l10n,
  SeedInputIssue issue,
) => switch (issue.problem) {
  SeedInputProblem.unsupportedVersion => l10n.seedUnsupportedVersion,
  SeedInputProblem.emptySeed => l10n.seedEmptySeed,
  SeedInputProblem.duplicateSubject => l10n.seedDuplicateSubject(issue.name),
  SeedInputProblem.duplicateSection => l10n.seedDuplicateSection(issue.name),
  SeedInputProblem.emptySectionName => l10n.seedEmptySectionName,
  SeedInputProblem.duplicateTip => l10n.seedDuplicateTip(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.duplicatePracticeExam => l10n.seedDuplicatePracticeExam(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.emptyTipName => l10n.seedEmptyTipName(issue.name),
  SeedInputProblem.emptyTipContent => l10n.seedEmptyTipContent(issue.name),
  SeedInputProblem.emptyExamName => l10n.seedEmptyExamName(issue.name),
  SeedInputProblem.invalidPassingPercentage =>
    l10n.seedInvalidPassingPercentage(issue.name),
  SeedInputProblem.invalidDuration => l10n.seedInvalidDuration(issue.name),
  SeedInputProblem.examWithoutQuestions => l10n.seedExamWithoutQuestions(
    issue.name,
  ),
  SeedInputProblem.duplicateExamQuestion => l10n.seedDuplicateExamQuestion(
    issue.name,
  ),
  SeedInputProblem.emptyExamQuestion => l10n.seedEmptyExamQuestion(issue.name),
  SeedInputProblem.emptyExamExplanation => l10n.seedEmptyExamExplanation(
    issue.name,
  ),
  SeedInputProblem.emptyExamSubtopicReference =>
    l10n.seedEmptyExamSubtopicReference,
  SeedInputProblem.tooFewExamAnswers => l10n.seedTooFewExamAnswers(issue.name),
  SeedInputProblem.duplicateExamAnswer => l10n.seedDuplicateExamAnswer(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.invalidExamCorrectAnswers =>
    l10n.seedInvalidExamCorrectAnswers(issue.name),
  SeedInputProblem.emptyExamAnswer => l10n.seedEmptyExamAnswer(issue.name),
  SeedInputProblem.emptySubjectName => l10n.seedEmptySubjectName,
  SeedInputProblem.subjectWithoutTopics => l10n.seedSubjectWithoutTopics(
    issue.name,
  ),
  SeedInputProblem.duplicateTopic => l10n.seedDuplicateTopic(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.emptyTopicName => l10n.seedEmptyTopicName(issue.name),
  SeedInputProblem.topicWithoutSubtopics => l10n.seedTopicWithoutSubtopics(
    issue.name,
  ),
  SeedInputProblem.emptySubtopicName => l10n.seedEmptySubtopicName(issue.name),
  SeedInputProblem.duplicateSubtopic => l10n.seedDuplicateSubtopic(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.duplicateNote => l10n.seedDuplicateNote(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.duplicateFlashcard => l10n.seedDuplicateFlashcard(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.emptyFlashcard => l10n.seedEmptyFlashcard(issue.name),
  SeedInputProblem.emptyNoteName => l10n.seedEmptyNoteName(issue.name),
  SeedInputProblem.emptyNoteContent => l10n.seedEmptyNoteContent(issue.name),
  SeedInputProblem.emptyQuizName => l10n.seedEmptyQuizName(issue.name),
  SeedInputProblem.quizWithoutQuestions => l10n.seedQuizWithoutQuestions(
    issue.name,
  ),
  SeedInputProblem.duplicateQuizQuestion => l10n.seedDuplicateQuizQuestion(
    issue.name,
  ),
  SeedInputProblem.missingQuestionSubtopic => l10n.seedMissingQuestionSubtopic(
    issue.name,
  ),
  SeedInputProblem.unknownQuestionSubtopic => l10n.seedUnknownQuestionSubtopic(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.emptyQuizQuestion => l10n.seedEmptyQuizQuestion(issue.name),
  SeedInputProblem.emptyQuizExplanation => l10n.seedEmptyQuizExplanation(
    issue.name,
  ),
  SeedInputProblem.quizQuestionWithoutAnswers =>
    l10n.seedQuizQuestionWithoutAnswers(issue.name),
  SeedInputProblem.quizQuestionWithoutCorrectAnswer =>
    l10n.seedQuizQuestionWithoutCorrectAnswer(issue.name),
  SeedInputProblem.quizQuestionWithExtraCorrectAnswers =>
    l10n.seedQuizQuestionWithExtraCorrectAnswers(issue.name),
  SeedInputProblem.emptyQuizAnswer => l10n.seedEmptyQuizAnswer(issue.name),
  SeedInputProblem.duplicateQuizAnswer => l10n.seedDuplicateQuizAnswer(
    issue.name,
    issue.parent,
  ),
  SeedInputProblem.notJsonObject => l10n.seedNotJsonObject,
  SeedInputProblem.subjectsNotList => l10n.seedSubjectsNotList,
  SeedInputProblem.subjectNotObject => l10n.seedSubjectNotObject,
  SeedInputProblem.sectionsNotList => l10n.seedSectionsNotList,
  SeedInputProblem.sectionNotObject => l10n.seedSectionNotObject,
  SeedInputProblem.examsNotList => l10n.seedExamsNotList,
  SeedInputProblem.examNotObject => l10n.seedExamNotObject,
  SeedInputProblem.examQuestionsNotList => l10n.seedExamQuestionsNotList,
  SeedInputProblem.examQuestionNotObject => l10n.seedExamQuestionNotObject,
  SeedInputProblem.examSubtopicNotObject => l10n.seedExamSubtopicNotObject,
  SeedInputProblem.tipsNotList => l10n.seedTipsNotList,
  SeedInputProblem.tipNotObject => l10n.seedTipNotObject,
  SeedInputProblem.topicsNotList => l10n.seedTopicsNotList,
  SeedInputProblem.topicNotObject => l10n.seedTopicNotObject,
  SeedInputProblem.subtopicsNotList => l10n.seedSubtopicsNotList,
  SeedInputProblem.subtopicNotObject => l10n.seedSubtopicNotObject,
  SeedInputProblem.flashcardsNotList => l10n.seedFlashcardsNotList,
  SeedInputProblem.flashcardNotObject => l10n.seedFlashcardNotObject,
  SeedInputProblem.notesNotList => l10n.seedNotesNotList,
  SeedInputProblem.noteNotObject => l10n.seedNoteNotObject,
  SeedInputProblem.quizNotObject => l10n.seedQuizNotObject,
  SeedInputProblem.questionsNotList => l10n.seedQuestionsNotList,
  SeedInputProblem.questionNotObject => l10n.seedQuestionNotObject,
  SeedInputProblem.answersNotList => l10n.seedAnswersNotList,
  SeedInputProblem.answerNotObject => l10n.seedAnswerNotObject,
  SeedInputProblem.differentQuizAlreadyExists =>
    l10n.seedDifferentQuizAlreadyExists(issue.name),
  SeedInputProblem.conflictingQuizAnswer => l10n.seedConflictingQuizAnswer(
    issue.name,
  ),
  SeedInputProblem.conflictingExamAnswer => l10n.seedConflictingExamAnswer(
    issue.name,
  ),
  SeedInputProblem.unknownExamSubject => l10n.seedUnknownExamSubject(
    issue.name,
  ),
  SeedInputProblem.unknownExamTopic => l10n.seedUnknownExamTopic(issue.name),
  SeedInputProblem.unknownExamSubtopic => l10n.seedUnknownExamSubtopic(
    issue.name,
  ),
};
