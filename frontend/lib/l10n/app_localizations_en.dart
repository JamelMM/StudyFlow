// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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
  String get scheduledAndNewCards => 'Scheduled and new cards';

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
}
