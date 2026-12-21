// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get exportContent => 'Export content';

  @override
  String get exportContentReady => 'JSON file ready.';

  @override
  String get couldNotExportContent => 'Could not export the content.';

  @override
  String couldNotExportContentDetails(String details) {
    return 'Could not export the content: $details';
  }

  @override
  String get importQuizzesToGetStarted =>
      'Import a JSON file with quizzes to start practicing.';

  @override
  String get importFlashcardsToGetStarted =>
      'Import a JSON file with flashcards to start reviewing.';

  @override
  String get appearance => 'Appearance';

  @override
  String get systemAppearance => 'Use device theme';

  @override
  String get lightAppearance => 'Light mode';

  @override
  String get darkAppearance => 'Dark mode';

  @override
  String get reviewStudyNotes => 'Review notes';

  @override
  String get recommendedStudyNotes => 'Notes to review';

  @override
  String get markStudyNotesReviewed => 'Mark as reviewed';

  @override
  String get minutesUnit => 'minutes';

  @override
  String get lowAccuracy => '50% accuracy or lower';

  @override
  String get appName => 'StudyFlow';

  @override
  String get tagline => 'Learn. Organize. Remember.';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'Use device language';

  @override
  String get english => 'English';

  @override
  String get german => 'German';

  @override
  String get spanish => 'Spanish';

  @override
  String get study => 'Study';

  @override
  String get studyMode => 'Study Mode';

  @override
  String get studyModeSubtitle => 'Organize knowledge and continue learning.';

  @override
  String get quizzes => 'Quizzes';

  @override
  String get quizzesSubtitle => 'Practice a topic in a few focused minutes.';

  @override
  String get cards => 'Cards';

  @override
  String get flashcards => 'Flashcards';

  @override
  String get flashcardsSubtitle =>
      'Review what is ready and strengthen your memory.';

  @override
  String get exams => 'Exams';

  @override
  String get examMode => 'Exam Mode';

  @override
  String get examModeSubtitle => 'Simulate exams and understand your results.';

  @override
  String get importJsonFile => 'Import JSON file';

  @override
  String get openStudyLibrary => 'Open study library';

  @override
  String get openQuizLibrary => 'Open quiz library';

  @override
  String get openFlashcardLibrary => 'Open flashcard library';

  @override
  String get openExamLibrary => 'Open exam library';

  @override
  String get notesOfTheDay => 'Notes of the day';

  @override
  String get noStudyNotesYet => 'No study notes yet.';

  @override
  String get unknownSubtopic => 'Unknown subtopic';

  @override
  String get loadingSubtopic => 'Loading subtopic...';

  @override
  String get couldNotLoadNotes => 'Could not load notes.';

  @override
  String get quizzesOfTheDay => 'Quizzes of the day';

  @override
  String get loadingQuizzes => 'Loading quizzes';

  @override
  String get preparingTodaySelection => 'Preparing today’s selection';

  @override
  String get noQuizzesAvailable => 'No quizzes available';

  @override
  String get tryAnotherSubjectSelection => 'Try another subject selection';

  @override
  String get unknownTopic => 'Unknown topic';

  @override
  String get quizSubjects => 'Quiz subjects';

  @override
  String get allSubjects => 'All subjects';

  @override
  String selectedSubjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subjects selected',
      one: '1 subject selected',
    );
    return '$_temp0';
  }

  @override
  String get chooseTodayQuizzes => 'Choose what appears in today’s quizzes';

  @override
  String get cardsOfTheDay => 'Cards of the day';

  @override
  String get loadingFlashcards => 'Loading flashcards';

  @override
  String get noFlashcardsAvailable => 'No flashcards available';

  @override
  String cardOfToday(int index, int total) {
    return 'Card $index of $total today';
  }

  @override
  String get readyToReview => 'Ready to review';

  @override
  String get loadingReviewQueue => 'Loading review queue';

  @override
  String cardsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards ready',
      one: '1 card ready',
    );
    return '$_temp0';
  }

  @override
  String get scheduledFlashcardReviews =>
      'Only cards due for a scheduled review';

  @override
  String get cardSubjects => 'Card subjects';

  @override
  String get chooseTodayCards => 'Choose what appears in today’s cards';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get examHistory => 'Exam history';

  @override
  String get latestAttemptsHere => 'Your latest attempts will appear here';

  @override
  String get weakTopics => 'Weak topics';

  @override
  String get areasNeedPractice => 'Areas that need more practice';

  @override
  String get examOfTheDay => 'Exam of the day';

  @override
  String get loadingPracticeExams => 'Loading practice exams';

  @override
  String get preparingTodayExam => 'Preparing today’s exam';

  @override
  String get rotatingExamPlaceholder =>
      'A rotating practice exam will appear here';

  @override
  String passPercentage(int percentage) {
    return '$percentage% to pass';
  }

  @override
  String durationAndPass(int minutes, int percentage) {
    return '$minutes min · $percentage% to pass';
  }

  @override
  String get yourExams => 'Your exams';

  @override
  String get loadingExamSections => 'Loading exam sections';

  @override
  String examSections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sections',
      one: '1 section',
    );
    return '$_temp0';
  }

  @override
  String get practiceExamsTipsHistory => 'Practice exams, tips and history';

  @override
  String get couldNotStartExam => 'Could not start the practice exam.';

  @override
  String get chooseSubjects => 'Choose subjects';

  @override
  String get useAll => 'Use all';

  @override
  String get cancel => 'Cancel';

  @override
  String get apply => 'Apply';

  @override
  String get addAdviceAndRecommendationsForThisExam =>
      'Add advice and recommendations for this exam.';

  @override
  String get addAnswer => 'Add answer';

  @override
  String get addExamSection => 'Add exam section';

  @override
  String get addFlashcard => 'Add flashcard';

  @override
  String get addNote => 'Add note';

  @override
  String get addPracticeExam => 'Add practice exam';

  @override
  String get addQuestion => 'Add question';

  @override
  String get addSubject => 'Add subject';

  @override
  String get addSubtopic => 'Add subtopic';

  @override
  String get addTip => 'Add tip';

  @override
  String get addTopic => 'Add topic';

  @override
  String get again => 'Again';

  @override
  String get answerDeleted => 'Answer deleted';

  @override
  String get answerSuccessfullyCreated => 'Answer successfully created';

  @override
  String get answerSuccessfullyUpdated => 'Answer successfully updated';

  @override
  String get answerText => 'Answer text';

  @override
  String get answer => 'Answer';

  @override
  String get answers => 'Answers';

  @override
  String get backToPracticeExams => 'Back to practice exams';

  @override
  String get backToQuiz => 'Back to quiz';

  @override
  String get back => 'Back';

  @override
  String get between50And80Accuracy => 'Between 50% and 80% accuracy';

  @override
  String get chooseASubtopic => 'Choose a subtopic';

  @override
  String get chooseSubtopics => 'Choose subtopics';

  @override
  String get clearAll => 'Clear all';

  @override
  String get completeAPracticeExamToStartIdentifyingTopicsThatNeedMoreWork =>
      'Complete a practice exam to start identifying topics that need more work.';

  @override
  String get completedExamAttemptsWillAppearHere =>
      'Completed exam attempts will appear here.';

  @override
  String get contentMarkdown => 'Content (Markdown)';

  @override
  String get content => 'Content';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get couldNotCreateAnswer => 'Could not create answer.';

  @override
  String get couldNotCreateExamSection => 'Could not create exam section.';

  @override
  String get couldNotCreatePracticeExam => 'Could not create practice exam.';

  @override
  String get couldNotCreateQuestion => 'Could not create question.';

  @override
  String get couldNotCreateSubtopic => 'Could not create subtopic.';

  @override
  String get couldNotCreateTip => 'Could not create tip.';

  @override
  String get couldNotDeleteAnswer => 'Could not delete answer.';

  @override
  String get couldNotDeleteExamSection => 'Could not delete exam section.';

  @override
  String get couldNotDeletePracticeExam => 'Could not delete practice exam.';

  @override
  String get couldNotDeleteQuestion => 'Could not delete question.';

  @override
  String get couldNotDeleteTip => 'Could not delete tip.';

  @override
  String get couldNotLoadAnswers => 'Could not load answers.';

  @override
  String get couldNotLoadExamSections => 'Could not load exam sections.';

  @override
  String get couldNotLoadFlashcards => 'Could not load flashcards.';

  @override
  String get couldNotLoadPracticeExams => 'Could not load practice exams.';

  @override
  String get couldNotLoadQuestions => 'Could not load questions.';

  @override
  String get couldNotLoadQuizData => 'Could not load quiz data.';

  @override
  String get couldNotLoadQuiz => 'Could not load quiz.';

  @override
  String get couldNotLoadStudyNotes => 'Could not load study notes.';

  @override
  String get couldNotLoadSubjects => 'Could not load subjects.';

  @override
  String get couldNotLoadSubtopics => 'Could not load subtopics.';

  @override
  String get couldNotLoadTheExamHistory => 'Could not load the exam history.';

  @override
  String get couldNotLoadThePracticeExam => 'Could not load the practice exam.';

  @override
  String get couldNotLoadTips => 'Could not load tips.';

  @override
  String get couldNotLoadTopics => 'Could not load topics.';

  @override
  String get couldNotLoadWeakTopics => 'Could not load weak topics';

  @override
  String get couldNotLoadYourReviewQueue => 'Could not load your review queue.';

  @override
  String get couldNotReadSelectedFile => 'Could not read selected file.';

  @override
  String get couldNotSaveFlashcardProgress =>
      'Could not save flashcard progress.';

  @override
  String get couldNotSaveTheExamResult => 'Could not save the exam result.';

  @override
  String get couldNotUpdateAnswer => 'Could not update answer.';

  @override
  String get couldNotUpdateExamSection => 'Could not update exam section.';

  @override
  String get couldNotUpdatePracticeExam => 'Could not update practice exam.';

  @override
  String get couldNotUpdateQuestion => 'Could not update question.';

  @override
  String get couldNotUpdateTip => 'Could not update tip.';

  @override
  String get createACardForOneOfThisTopicSSubtopics =>
      'Create a card for one of this topic\'s subtopics.';

  @override
  String get createAPracticeExamForThisSection =>
      'Create a practice exam for this section.';

  @override
  String get createASectionSuchAsAp1Ap2OrWiso =>
      'Create a section such as AP1, AP2, or WISO.';

  @override
  String get createASubtopicFirst => 'Create a subtopic first.';

  @override
  String get createAnswerOptionsForThisQuestion =>
      'Create answer options for this question.';

  @override
  String get createAnswer => 'Create answer';

  @override
  String get createExam => 'Create exam';

  @override
  String get createQuestion => 'Create question';

  @override
  String get createQuiz => 'Create quiz';

  @override
  String get createTheFirstQuestionForThisPracticeExam =>
      'Create the first question for this practice exam.';

  @override
  String get createYourFirstNoteForThisSubtopic =>
      'Create your first note for this subtopic.';

  @override
  String get createYourFirstQuestionForThisQuiz =>
      'Create your first question for this quiz.';

  @override
  String get createYourFirstQuizForThisTopic =>
      'Create your first quiz for this topic.';

  @override
  String get createYourFirstSubject => 'Create your first subject.';

  @override
  String get createYourFirstTopicForThisSubject =>
      'Create your first topic for this subject.';

  @override
  String get deleteAnswer => 'Delete answer?';

  @override
  String get deleteExamSection => 'Delete exam section?';

  @override
  String get deleteFlashcard => 'Delete flashcard?';

  @override
  String get deleteNote => 'Delete note?';

  @override
  String get deletePracticeExam => 'Delete practice exam?';

  @override
  String get deleteQuestion => 'Delete question?';

  @override
  String get deleteSubject => 'Delete subject?';

  @override
  String get deleteSubtopic => 'Delete subtopic?';

  @override
  String get deleteTip => 'Delete tip?';

  @override
  String get deleteTopic => 'Delete topic?';

  @override
  String get delete => 'Delete';

  @override
  String get divideThisTopicIntoFocusedLearningSections =>
      'Divide this topic into focused learning sections.';

  @override
  String get duration => 'Duration';

  @override
  String get easy => 'Easy';

  @override
  String get editFlashcard => 'Edit flashcard';

  @override
  String get editTip => 'Edit tip';

  @override
  String get edit => 'Edit';

  @override
  String get enterADurationGreaterThanZero =>
      'Enter a duration greater than zero.';

  @override
  String get enterAPercentageBetween1And100 =>
      'Enter a percentage between 1 and 100.';

  @override
  String get enterAQuestionAndSelectASubtopic =>
      'Enter a question and select a subtopic.';

  @override
  String get enterAQuestion => 'Enter a question.';

  @override
  String get enterAnAnswer => 'Enter an answer.';

  @override
  String get enterAnExamName => 'Enter an exam name.';

  @override
  String get enterBothTheFrontAndBackOfTheCard =>
      'Enter both the front and back of the card.';

  @override
  String get examName => 'Exam name';

  @override
  String get examSectionDeleted => 'Exam section deleted';

  @override
  String get examSectionSuccessfullyCreated =>
      'Exam section successfully created';

  @override
  String get examSectionSuccessfullyUpdated =>
      'Exam section successfully updated';

  @override
  String get examSectionsMessage => 'Exam sections';

  @override
  String get excellentWork => 'Excellent work!';

  @override
  String get explanationOptional => 'Explanation (optional)';

  @override
  String get explanationAdded => 'Explanation added';

  @override
  String get explanation => 'Explanation';

  @override
  String get fewerThan3ClassifiedAnswers => 'Fewer than 3 classified answers';

  @override
  String get finishQuiz => 'Finish quiz';

  @override
  String get finish => 'Finish';

  @override
  String get flashcardActions => 'Flashcard actions';

  @override
  String get flashcardDeleted => 'Flashcard deleted';

  @override
  String get flashcardLibrary => 'Flashcard library';

  @override
  String get flashcardReview => 'Flashcard review';

  @override
  String get flashcardSuccessfullyCreated => 'Flashcard successfully created';

  @override
  String get flashcardSuccessfullyUpdated => 'Flashcard successfully updated';

  @override
  String get front => 'Front';

  @override
  String get goodProgress => 'Good progress!';

  @override
  String get good => 'Good';

  @override
  String get hard => 'Hard';

  @override
  String get history => 'History';

  @override
  String get importJsonSeed => 'Import JSON seed';

  @override
  String get importSeed => 'Import seed';

  @override
  String get inThisSession => 'In this session';

  @override
  String get invalidInput => 'Invalid input';

  @override
  String get jsonSeed => 'JSON seed';

  @override
  String get keepPracticing => 'Keep practicing!';

  @override
  String get keepPracticingMessage => 'Keep practicing';

  @override
  String get loadingFlashcardsMessage => 'Loading flashcards...';

  @override
  String get loadingQuiz => 'Loading quiz...';

  @override
  String get loadingTopics => 'Loading topics...';

  @override
  String get manageQuestions => 'Manage questions';

  @override
  String get markdownSupported => 'Markdown supported';

  @override
  String get mastered => 'Mastered';

  @override
  String get needAttention => 'Need attention';

  @override
  String get needsAttention => 'Needs attention';

  @override
  String get needsMoreData => 'Needs more data';

  @override
  String get newFlashcard => 'New flashcard';

  @override
  String get nextCard => 'Next card';

  @override
  String get nextQuestion => 'Next question';

  @override
  String get next => 'Next';

  @override
  String get noAnswersYet => 'No answers yet.';

  @override
  String get noAttemptsYet => 'No attempts yet.';

  @override
  String get noExamResultsYet => 'No exam results yet';

  @override
  String get noExamSectionsYet => 'No exam sections yet.';

  @override
  String get noFlashcardsYet => 'No flashcards yet.';

  @override
  String get noPracticeExamsYet => 'No practice exams yet.';

  @override
  String get noQuestionsFoundForThisQuiz => 'No questions found for this quiz.';

  @override
  String get noQuestionsFound => 'No questions found.';

  @override
  String get noQuestionsYet => 'No questions yet.';

  @override
  String get noQuizYet => 'No quiz yet.';

  @override
  String get noSubjectsAvailable => 'No subjects available.';

  @override
  String get noSubjectsYet => 'No subjects yet.';

  @override
  String get noSubtopic => 'No subtopic';

  @override
  String get noSubtopicsYet => 'No subtopics yet.';

  @override
  String get noTimeLimit => 'No time limit';

  @override
  String get noTipsYet => 'No tips yet.';

  @override
  String get noTopicsYet => 'No topics yet.';

  @override
  String get noWeakTopicsDetected => 'No weak topics detected';

  @override
  String get noteDeleted => 'Note deleted';

  @override
  String get noteSuccessfullyCreated => 'Note successfully created';

  @override
  String get noteSuccessfullyUpdated => 'Note successfully updated';

  @override
  String get notes => 'Notes';

  @override
  String get okay => 'Okay';

  @override
  String get optionalMarkdownSupported => 'Optional, Markdown supported';

  @override
  String get optional => 'Optional';

  @override
  String get passingPercentage => 'Passing percentage';

  @override
  String get pasteAJsonSeedBeforeImporting =>
      'Paste a JSON seed before importing.';

  @override
  String get performanceOverview => 'Performance overview';

  @override
  String get pleaseEnterAValidSubtopicName =>
      'Please enter a valid subtopic name.';

  @override
  String get pleaseEnterAnAnswerText => 'Please enter an answer text.';

  @override
  String get pleaseMakeSureAValidNameAndContentWereEntered =>
      'Please make sure a valid name and content were entered.';

  @override
  String get pleaseMakeSureAValidNameWasEntered =>
      'Please make sure a valid name was entered.';

  @override
  String get practiceExamDeleted => 'Practice exam deleted';

  @override
  String get practiceExamPassed => 'Practice exam passed';

  @override
  String get practiceExamSuccessfullyCreated =>
      'Practice exam successfully created';

  @override
  String get practiceExamSuccessfullyUpdated =>
      'Practice exam successfully updated';

  @override
  String get practiceExams => 'Practice exams';

  @override
  String get preparingImport => 'Preparing import';

  @override
  String get previousCard => 'Previous card';

  @override
  String get previous => 'Previous';

  @override
  String get questionDeleted => 'Question deleted';

  @override
  String get questionSuccessfullyCreated => 'Question successfully created';

  @override
  String get questionSuccessfullyUpdated => 'Question successfully updated';

  @override
  String get question => 'Question';

  @override
  String get questions => 'Questions';

  @override
  String get quizLibrary => 'Quiz library';

  @override
  String get quizSuccessfullyCreated => 'Quiz successfully created';

  @override
  String get quiz => 'Quiz';

  @override
  String get resultsAreGroupedByTheSubtopicAssignedToEachExamQuestion =>
      'Results are grouped by the subtopic assigned to each exam question.';

  @override
  String get retryPracticeExam => 'Retry practice exam';

  @override
  String get retryQuiz => 'Retry quiz';

  @override
  String get retry => 'Retry';

  @override
  String get reviewAll => 'Review all';

  @override
  String get reviewComplete => 'Review complete';

  @override
  String get reviewQueue => 'Review queue';

  @override
  String get saveAnswer => 'Save answer';

  @override
  String get saveNote => 'Save Note';

  @override
  String get saveQuestion => 'Save question';

  @override
  String get saveSection => 'Save section';

  @override
  String get saveSubject => 'Save Subject';

  @override
  String get saveSubtopic => 'Save subtopic';

  @override
  String get saveTip => 'Save tip';

  @override
  String get saveTopic => 'Save Topic';

  @override
  String get save => 'Save';

  @override
  String get saving => 'Saving...';

  @override
  String get savingMessage => 'Saving';

  @override
  String get sectionName => 'Section name';

  @override
  String get selectAll => 'Select all';

  @override
  String get selectOneForFocusedPracticeOrSeveralForAMixedQuiz =>
      'Select one for focused practice or several for a mixed quiz.';

  @override
  String get selectedJsonFileIsEmpty => 'Selected JSON file is empty.';

  @override
  String get showAnswer => 'Show answer';

  @override
  String get showFront => 'Show front';

  @override
  String get startPracticeExam => 'Start practice exam';

  @override
  String get startQuiz => 'Start quiz';

  @override
  String get startReview => 'Start review';

  @override
  String get stillLearning => 'Still learning';

  @override
  String get studyNote => 'Study Note';

  @override
  String get subjectDeleted => 'Subject deleted';

  @override
  String get subjectName => 'Subject name';

  @override
  String get subjectSuccessfullyCreated => 'Subject successfully created';

  @override
  String get subjectSuccessfullyUpdated => 'Subject successfully updated';

  @override
  String get subjects => 'Subjects';

  @override
  String get subtopicDeleted => 'Subtopic deleted';

  @override
  String get subtopicName => 'Subtopic name';

  @override
  String get subtopicSuccessfullyCreated => 'Subtopic successfully created';

  @override
  String get subtopicSuccessfullyUpdated => 'Subtopic successfully updated';

  @override
  String get subtopic => 'Subtopic';

  @override
  String get subtopics => 'Subtopics';

  @override
  String get theCardAndItsReviewProgressWillBeDeletedPermanently =>
      'The card and its review progress will be deleted permanently.';

  @override
  String get theSavedExamResultsCouldNotBeEvaluated =>
      'The saved exam results could not be evaluated.';

  @override
  String get thereAreNoFlashcardsReadyForReview =>
      'There are no flashcards ready for review.';

  @override
  String
  get thereIsNotEnoughEvidenceOfAWeakAreaYetCompleteMoreExamsToKeepTheReportUseful =>
      'There is not enough evidence of a weak area yet. Complete more exams to keep the report useful.';

  @override
  String get thisAnswerOptionWillBeDeleted =>
      'This answer option will be deleted.';

  @override
  String get thisWillAlsoDeleteAllAnswerOptionsForThisQuestion =>
      'This will also delete all answer options for this question.';

  @override
  String get thisWillAlsoDeleteItsAnswerOptions =>
      'This will also delete its answer options.';

  @override
  String get thisWillAlsoDeleteItsNotesQuizQuestionsAndAnswers =>
      'This will also delete its notes, quiz, questions, and answers.';

  @override
  String get thisWillAlsoDeleteItsTopicsNotesQuizzesQuestionsAndAnswers =>
      'This will also delete its topics, notes, quizzes, questions, and answers.';

  @override
  String
  get thisWillDeleteItsNotesAndStudyModeQuestionsPracticeExamQuestionsWillBeKeptWithoutASubtopic =>
      'This will delete its notes and Study Mode questions. Practice exam questions will be kept without a subtopic.';

  @override
  String get tipDeleted => 'Tip deleted';

  @override
  String get tipSuccessfullyCreated => 'Tip successfully created';

  @override
  String get tipSuccessfullyUpdated => 'Tip successfully updated';

  @override
  String get tip => 'Tip';

  @override
  String get tipsRecommendations => 'Tips & recommendations';

  @override
  String get tips => 'Tips';

  @override
  String get title => 'Title';

  @override
  String get topicDeleted => 'Topic deleted';

  @override
  String get topicName => 'Topic name';

  @override
  String get topicSuccessfullyCreated => 'Topic successfully created';

  @override
  String get topicSuccessfullyUpdated => 'Topic successfully updated';

  @override
  String get topics => 'Topics';

  @override
  String get tryLoadingTheFlashcardsAgain =>
      'Try loading the flashcards again.';

  @override
  String get validatingSeed => 'Validating seed';

  @override
  String get youAreUpToDate => 'You are up to date.';

  @override
  String cardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards',
      one: '1 card',
    );
    return '$_temp0';
  }

  @override
  String accuracyAndAnswers(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers',
      one: '1 answer',
    );
    return '$accuracy% · $_temp0';
  }

  @override
  String correctOutOfTotal(int correct, int total) {
    return '$correct/$total correct';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String unclassifiedAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count answers were not included because their questions have no valid subtopic.',
      one:
          '1 answer was not included because the question has no valid subtopic.',
    );
    return '$_temp0';
  }

  @override
  String topicCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics',
      one: '1 topic',
    );
    return '$_temp0';
  }

  @override
  String examScoreSummary(int correct, int incorrect, int requiredPercentage) {
    return '$correct correct | $incorrect incorrect | Required: $requiredPercentage%';
  }

  @override
  String flashcardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flashcards',
      one: '1 flashcard',
    );
    return '$_temp0';
  }

  @override
  String cardPosition(int index, int total) {
    return 'Card $index of $total';
  }

  @override
  String couldNotImportSeedDetails(String details) {
    return 'Could not import seed: $details';
  }

  @override
  String deleteNamedExamSection(String name) {
    return 'Delete “$name”? Its practice exams and results will also be deleted.';
  }

  @override
  String deleteNamedItem(String name) {
    return 'Do you want to delete “$name”?';
  }

  @override
  String deleteNamedPracticeExam(String name) {
    return 'Do you want to delete “$name”? Its questions and results will also be deleted.';
  }

  @override
  String importComplete(int created, int skipped) {
    return 'Import complete: $created created, $skipped already present.';
  }

  @override
  String passingAndDuration(int percentage, String duration) {
    return 'Passing: $percentage% | $duration';
  }

  @override
  String questionPosition(int index, int total) {
    return 'Question $index of $total';
  }

  @override
  String questionNumber(int index) {
    return 'Question $index';
  }

  @override
  String reviewedFlashcards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You reviewed $count flashcards.',
      one: 'You reviewed 1 flashcard.',
    );
    return '$_temp0';
  }

  @override
  String get examNeedsQuestion =>
      'Add at least one question before starting the practice exam.';

  @override
  String examNeedsAnswerOptions(int count) {
    return 'Every question needs at least $count answer options.';
  }

  @override
  String get examNeedsOneCorrect =>
      'Every question needs exactly one correct answer.';

  @override
  String get quizNeedsQuestion =>
      'Add at least one question before starting the quiz.';

  @override
  String get selectedSubtopicsNeedQuestions =>
      'The selected subtopics do not contain any questions.';

  @override
  String get questionNeedsAnswer => 'Every question needs at least one answer.';

  @override
  String get questionNeedsCorrectAnswer =>
      'Every question needs one correct answer.';

  @override
  String get onlyOneCorrectAnswer =>
      'A question can only have one correct answer.';

  @override
  String get maximumQuizAnswers =>
      'A question can have a maximum of 4 answers.';

  @override
  String importProgress(String step, int processed, int total) {
    return '$step ($processed/$total)';
  }

  @override
  String importingNamedItem(String kind, String name) {
    return '$kind: $name';
  }

  @override
  String get subject => 'Subject';

  @override
  String get topic => 'Topic';

  @override
  String get flashcard => 'Flashcard';

  @override
  String get quizQuestion => 'Quiz question';

  @override
  String get quizAnswer => 'Quiz answer';

  @override
  String get examSection => 'Exam section';

  @override
  String get examTip => 'Exam tip';

  @override
  String get practiceExam => 'Practice exam';

  @override
  String get practiceExamQuestion => 'Practice exam question';

  @override
  String get practiceExamAnswer => 'Practice exam answer';

  @override
  String get seedMalformedJson => 'The file does not contain valid JSON.';

  @override
  String get seedInvalidField =>
      'The file has an invalid value or is missing a required field.';

  @override
  String get seedUnsupportedVersion => 'Unsupported seed version.';

  @override
  String get seedEmptySeed =>
      'The seed must contain subjects or exam sections.';

  @override
  String seedDuplicateSubject(String name) {
    return 'Subject \"$name\" is duplicated.';
  }

  @override
  String seedDuplicateSection(String name) {
    return 'Exam section \"$name\" is duplicated.';
  }

  @override
  String get seedEmptySectionName => 'Exam section name cannot be empty.';

  @override
  String seedDuplicateTip(String name, String parent) {
    return 'Tip \"$name\" is duplicated in exam section \"$parent\".';
  }

  @override
  String seedDuplicatePracticeExam(String name, String parent) {
    return 'Practice exam \"$name\" is duplicated in exam section \"$parent\".';
  }

  @override
  String seedEmptyTipName(String name) {
    return 'Tip name cannot be empty in exam section \"$name\".';
  }

  @override
  String seedEmptyTipContent(String name) {
    return 'Tip \"$name\" cannot have empty markdown text.';
  }

  @override
  String seedEmptyExamName(String name) {
    return 'Practice exam name cannot be empty in exam section \"$name\".';
  }

  @override
  String seedInvalidPassingPercentage(String name) {
    return 'Practice exam \"$name\" must have a passing percentage between 0 and 100.';
  }

  @override
  String seedInvalidDuration(String name) {
    return 'Practice exam \"$name\" must have a positive duration.';
  }

  @override
  String seedExamWithoutQuestions(String name) {
    return 'Practice exam \"$name\" must contain at least one question.';
  }

  @override
  String seedDuplicateExamQuestion(String name) {
    return 'Practice exam \"$name\" contains a duplicated question.';
  }

  @override
  String seedEmptyExamQuestion(String name) {
    return 'Question text cannot be empty in practice exam \"$name\".';
  }

  @override
  String seedEmptyExamExplanation(String name) {
    return 'Question explanation cannot be empty in practice exam \"$name\".';
  }

  @override
  String get seedEmptyExamSubtopicReference =>
      'Practice exam subtopic references cannot contain empty names.';

  @override
  String seedTooFewExamAnswers(String name) {
    return 'Every question in practice exam \"$name\" needs at least 3 answer options.';
  }

  @override
  String seedDuplicateExamAnswer(String name, String parent) {
    return 'Practice exam \"$name\" contains duplicated answer \"$parent\".';
  }

  @override
  String seedInvalidExamCorrectAnswers(String name) {
    return 'Every question in practice exam \"$name\" needs exactly one correct answer.';
  }

  @override
  String seedEmptyExamAnswer(String name) {
    return 'Answer text cannot be empty in practice exam \"$name\".';
  }

  @override
  String get seedEmptySubjectName => 'Subject name cannot be empty.';

  @override
  String seedSubjectWithoutTopics(String name) {
    return 'Subject \"$name\" must contain at least one topic.';
  }

  @override
  String seedDuplicateTopic(String name, String parent) {
    return 'Topic \"$name\" is duplicated in subject \"$parent\".';
  }

  @override
  String seedEmptyTopicName(String name) {
    return 'Topic name cannot be empty in subject \"$name\".';
  }

  @override
  String seedTopicWithoutSubtopics(String name) {
    return 'Topic \"$name\" must contain at least one subtopic.';
  }

  @override
  String seedEmptySubtopicName(String name) {
    return 'Subtopic name cannot be empty in topic \"$name\".';
  }

  @override
  String seedDuplicateSubtopic(String name, String parent) {
    return 'Subtopic \"$name\" is duplicated in topic \"$parent\".';
  }

  @override
  String seedDuplicateNote(String name, String parent) {
    return 'Study note \"$name\" is duplicated in subtopic \"$parent\".';
  }

  @override
  String seedDuplicateFlashcard(String name, String parent) {
    return 'Flashcard \"$name\" is duplicated in subtopic \"$parent\".';
  }

  @override
  String seedEmptyFlashcard(String name) {
    return 'Flashcards in subtopic \"$name\" cannot have empty front or back text.';
  }

  @override
  String seedEmptyNoteName(String name) {
    return 'Study note name cannot be empty in subtopic \"$name\".';
  }

  @override
  String seedEmptyNoteContent(String name) {
    return 'Study note \"$name\" cannot have empty markdown text.';
  }

  @override
  String seedEmptyQuizName(String name) {
    return 'Quiz name cannot be empty in topic \"$name\".';
  }

  @override
  String seedQuizWithoutQuestions(String name) {
    return 'Quiz \"$name\" must contain at least one question.';
  }

  @override
  String seedDuplicateQuizQuestion(String name) {
    return 'Quiz \"$name\" contains a duplicated question.';
  }

  @override
  String seedMissingQuestionSubtopic(String name) {
    return 'Every question in topic \"$name\" must specify a subtopic.';
  }

  @override
  String seedUnknownQuestionSubtopic(String name, String parent) {
    return 'Question references unknown subtopic \"$name\" in topic \"$parent\".';
  }

  @override
  String seedEmptyQuizQuestion(String name) {
    return 'Question text cannot be empty in quiz \"$name\".';
  }

  @override
  String seedEmptyQuizExplanation(String name) {
    return 'Question explanation cannot be empty in quiz \"$name\".';
  }

  @override
  String seedQuizQuestionWithoutAnswers(String name) {
    return 'Every question in quiz \"$name\" needs at least one answer.';
  }

  @override
  String seedQuizQuestionWithoutCorrectAnswer(String name) {
    return 'Every question in quiz \"$name\" needs one correct answer.';
  }

  @override
  String seedQuizQuestionWithExtraCorrectAnswers(String name) {
    return 'Every question in quiz \"$name\" can only have one correct answer.';
  }

  @override
  String seedEmptyQuizAnswer(String name) {
    return 'Answer text cannot be empty in quiz \"$name\".';
  }

  @override
  String seedDuplicateQuizAnswer(String name, String parent) {
    return 'Quiz \"$name\" contains duplicated answer \"$parent\".';
  }

  @override
  String get seedNotJsonObject => 'Seed JSON must be an object.';

  @override
  String get seedSubjectsNotList => 'subjects must be a list.';

  @override
  String get seedSubjectNotObject => 'Each subject must be an object.';

  @override
  String get seedSectionsNotList => 'examSections must be a list.';

  @override
  String get seedSectionNotObject => 'Each exam section must be an object.';

  @override
  String get seedExamsNotList => 'practiceExams must be a list.';

  @override
  String get seedExamNotObject => 'Each practice exam must be an object.';

  @override
  String get seedExamQuestionsNotList =>
      'Practice exam questions must be a list.';

  @override
  String get seedExamQuestionNotObject =>
      'Each practice exam question must be an object.';

  @override
  String get seedExamSubtopicNotObject =>
      'Practice exam subtopic must be an object.';

  @override
  String get seedTipsNotList => 'tips must be a list.';

  @override
  String get seedTipNotObject => 'Each exam tip must be an object.';

  @override
  String get seedTopicsNotList => 'topics must be a list.';

  @override
  String get seedTopicNotObject => 'Each topic must be an object.';

  @override
  String get seedSubtopicsNotList => 'subtopics must be a list.';

  @override
  String get seedSubtopicNotObject => 'Each subtopic must be an object.';

  @override
  String get seedFlashcardsNotList => 'flashcards must be a list.';

  @override
  String get seedFlashcardNotObject => 'Each flashcard must be an object.';

  @override
  String get seedNotesNotList => 'studyNotes must be a list.';

  @override
  String get seedNoteNotObject => 'Each study note must be an object.';

  @override
  String get seedQuizNotObject => 'quiz must be an object.';

  @override
  String get seedQuestionsNotList => 'questions must be a list.';

  @override
  String get seedQuestionNotObject => 'Each question must be an object.';

  @override
  String get seedAnswersNotList => 'answerOptions must be a list.';

  @override
  String get seedAnswerNotObject => 'Each answer option must be an object.';

  @override
  String seedDifferentQuizAlreadyExists(String name) {
    return 'Topic \"$name\" already has a different quiz.';
  }

  @override
  String get importStarterContent =>
      'Import FIAE material (notes, flashcards, quizzes, AP1 exam simulations)';

  @override
  String get importStudyMaterial => 'Import study material';

  @override
  String get legalNotice => 'Legal notice (Impressum)';

  @override
  String get privacyNotice => 'Privacy notice';

  @override
  String get couldNotLoadLegalDocument => 'The document could not be loaded.';

  @override
  String get deleteAllContent => 'Delete all study content';

  @override
  String get deleteAllContentConfirm =>
      'All notes, quizzes, flashcards, practice exams and progress on this device will be deleted. Your language, appearance and exported files will be kept. This cannot be undone.';

  @override
  String get allContentDeleted => 'Study content and progress were deleted.';

  @override
  String get couldNotDeleteAllContent =>
      'Deletion did not finish. Some content may already have been deleted.';

  @override
  String get importAp2Exams => 'Import AP2 exam simulations';

  @override
  String get importWisoExams => 'Import WiSo exam simulations';

  @override
  String get importFiaeRequired =>
      'Import the AP1 pack first. It contains the required study topics.';

  @override
  String seedConflictingQuizAnswer(String name) {
    return 'Answer \"$name\" already exists with a different correctness value.';
  }

  @override
  String seedConflictingExamAnswer(String name) {
    return 'Practice exam answer \"$name\" already exists with a different correctness value.';
  }

  @override
  String seedUnknownExamSubject(String name) {
    return 'Unknown subject \"$name\" in practice exam question.';
  }

  @override
  String seedUnknownExamTopic(String name) {
    return 'Unknown topic \"$name\" in practice exam question.';
  }

  @override
  String seedUnknownExamSubtopic(String name) {
    return 'Unknown subtopic \"$name\" in practice exam question.';
  }
}
