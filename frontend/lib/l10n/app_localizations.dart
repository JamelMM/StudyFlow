import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @exportContent.
  ///
  /// In en, this message translates to:
  /// **'Export content'**
  String get exportContent;

  /// No description provided for @exportContentReady.
  ///
  /// In en, this message translates to:
  /// **'JSON file ready.'**
  String get exportContentReady;

  /// No description provided for @couldNotExportContent.
  ///
  /// In en, this message translates to:
  /// **'Could not export the content.'**
  String get couldNotExportContent;

  /// No description provided for @couldNotExportContentDetails.
  ///
  /// In en, this message translates to:
  /// **'Could not export the content: {details}'**
  String couldNotExportContentDetails(String details);

  /// No description provided for @importQuizzesToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Import a JSON file with quizzes to start practicing.'**
  String get importQuizzesToGetStarted;

  /// No description provided for @importFlashcardsToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Import a JSON file with flashcards to start reviewing.'**
  String get importFlashcardsToGetStarted;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @systemAppearance.
  ///
  /// In en, this message translates to:
  /// **'Use device theme'**
  String get systemAppearance;

  /// No description provided for @lightAppearance.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get lightAppearance;

  /// No description provided for @darkAppearance.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkAppearance;

  /// No description provided for @reviewStudyNotes.
  ///
  /// In en, this message translates to:
  /// **'Review notes'**
  String get reviewStudyNotes;

  /// No description provided for @recommendedStudyNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes to review'**
  String get recommendedStudyNotes;

  /// No description provided for @markStudyNotesReviewed.
  ///
  /// In en, this message translates to:
  /// **'Mark as reviewed'**
  String get markStudyNotesReviewed;

  /// No description provided for @minutesUnit.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutesUnit;

  /// No description provided for @lowAccuracy.
  ///
  /// In en, this message translates to:
  /// **'50% accuracy or lower'**
  String get lowAccuracy;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'StudyFlow'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Learn. Organize. Remember.'**
  String get tagline;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get systemLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @study.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get study;

  /// No description provided for @studyMode.
  ///
  /// In en, this message translates to:
  /// **'Study Mode'**
  String get studyMode;

  /// No description provided for @studyModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organize knowledge and continue learning.'**
  String get studyModeSubtitle;

  /// No description provided for @quizzes.
  ///
  /// In en, this message translates to:
  /// **'Quizzes'**
  String get quizzes;

  /// No description provided for @quizzesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Practice a topic in a few focused minutes.'**
  String get quizzesSubtitle;

  /// No description provided for @cards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get cards;

  /// No description provided for @flashcards.
  ///
  /// In en, this message translates to:
  /// **'Flashcards'**
  String get flashcards;

  /// No description provided for @flashcardsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review what is ready and strengthen your memory.'**
  String get flashcardsSubtitle;

  /// No description provided for @exams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get exams;

  /// No description provided for @examMode.
  ///
  /// In en, this message translates to:
  /// **'Exam Mode'**
  String get examMode;

  /// No description provided for @examModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simulate exams and understand your results.'**
  String get examModeSubtitle;

  /// No description provided for @importJsonFile.
  ///
  /// In en, this message translates to:
  /// **'Import JSON file'**
  String get importJsonFile;

  /// No description provided for @openStudyLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open study library'**
  String get openStudyLibrary;

  /// No description provided for @openQuizLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open quiz library'**
  String get openQuizLibrary;

  /// No description provided for @openFlashcardLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open flashcard library'**
  String get openFlashcardLibrary;

  /// No description provided for @openExamLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open exam library'**
  String get openExamLibrary;

  /// No description provided for @notesOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Notes of the day'**
  String get notesOfTheDay;

  /// No description provided for @noStudyNotesYet.
  ///
  /// In en, this message translates to:
  /// **'No study notes yet.'**
  String get noStudyNotesYet;

  /// No description provided for @unknownSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Unknown subtopic'**
  String get unknownSubtopic;

  /// No description provided for @loadingSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Loading subtopic...'**
  String get loadingSubtopic;

  /// No description provided for @couldNotLoadNotes.
  ///
  /// In en, this message translates to:
  /// **'Could not load notes.'**
  String get couldNotLoadNotes;

  /// No description provided for @quizzesOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Quizzes of the day'**
  String get quizzesOfTheDay;

  /// No description provided for @loadingQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Loading quizzes'**
  String get loadingQuizzes;

  /// No description provided for @preparingTodaySelection.
  ///
  /// In en, this message translates to:
  /// **'Preparing today’s selection'**
  String get preparingTodaySelection;

  /// No description provided for @noQuizzesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No quizzes available'**
  String get noQuizzesAvailable;

  /// No description provided for @tryAnotherSubjectSelection.
  ///
  /// In en, this message translates to:
  /// **'Try another subject selection'**
  String get tryAnotherSubjectSelection;

  /// No description provided for @unknownTopic.
  ///
  /// In en, this message translates to:
  /// **'Unknown topic'**
  String get unknownTopic;

  /// No description provided for @quizSubjects.
  ///
  /// In en, this message translates to:
  /// **'Quiz subjects'**
  String get quizSubjects;

  /// No description provided for @allSubjects.
  ///
  /// In en, this message translates to:
  /// **'All subjects'**
  String get allSubjects;

  /// No description provided for @selectedSubjects.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 subject selected} other{{count} subjects selected}}'**
  String selectedSubjects(int count);

  /// No description provided for @chooseTodayQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Choose what appears in today’s quizzes'**
  String get chooseTodayQuizzes;

  /// No description provided for @cardsOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Cards of the day'**
  String get cardsOfTheDay;

  /// No description provided for @loadingFlashcards.
  ///
  /// In en, this message translates to:
  /// **'Loading flashcards'**
  String get loadingFlashcards;

  /// No description provided for @noFlashcardsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No flashcards available'**
  String get noFlashcardsAvailable;

  /// No description provided for @cardOfToday.
  ///
  /// In en, this message translates to:
  /// **'Card {index} of {total} today'**
  String cardOfToday(int index, int total);

  /// No description provided for @readyToReview.
  ///
  /// In en, this message translates to:
  /// **'Ready to review'**
  String get readyToReview;

  /// No description provided for @loadingReviewQueue.
  ///
  /// In en, this message translates to:
  /// **'Loading review queue'**
  String get loadingReviewQueue;

  /// No description provided for @cardsReady.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card ready} other{{count} cards ready}}'**
  String cardsReady(int count);

  /// No description provided for @scheduledFlashcardReviews.
  ///
  /// In en, this message translates to:
  /// **'Only cards due for a scheduled review'**
  String get scheduledFlashcardReviews;

  /// No description provided for @cardSubjects.
  ///
  /// In en, this message translates to:
  /// **'Card subjects'**
  String get cardSubjects;

  /// No description provided for @chooseTodayCards.
  ///
  /// In en, this message translates to:
  /// **'Choose what appears in today’s cards'**
  String get chooseTodayCards;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @examHistory.
  ///
  /// In en, this message translates to:
  /// **'Exam history'**
  String get examHistory;

  /// No description provided for @latestAttemptsHere.
  ///
  /// In en, this message translates to:
  /// **'Your latest attempts will appear here'**
  String get latestAttemptsHere;

  /// No description provided for @weakTopics.
  ///
  /// In en, this message translates to:
  /// **'Weak topics'**
  String get weakTopics;

  /// No description provided for @areasNeedPractice.
  ///
  /// In en, this message translates to:
  /// **'Areas that need more practice'**
  String get areasNeedPractice;

  /// No description provided for @examOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Exam of the day'**
  String get examOfTheDay;

  /// No description provided for @loadingPracticeExams.
  ///
  /// In en, this message translates to:
  /// **'Loading practice exams'**
  String get loadingPracticeExams;

  /// No description provided for @preparingTodayExam.
  ///
  /// In en, this message translates to:
  /// **'Preparing today’s exam'**
  String get preparingTodayExam;

  /// No description provided for @rotatingExamPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'A rotating practice exam will appear here'**
  String get rotatingExamPlaceholder;

  /// No description provided for @passPercentage.
  ///
  /// In en, this message translates to:
  /// **'{percentage}% to pass'**
  String passPercentage(int percentage);

  /// No description provided for @durationAndPass.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {percentage}% to pass'**
  String durationAndPass(int minutes, int percentage);

  /// No description provided for @yourExams.
  ///
  /// In en, this message translates to:
  /// **'Your exams'**
  String get yourExams;

  /// No description provided for @loadingExamSections.
  ///
  /// In en, this message translates to:
  /// **'Loading exam sections'**
  String get loadingExamSections;

  /// No description provided for @examSections.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 section} other{{count} sections}}'**
  String examSections(int count);

  /// No description provided for @practiceExamsTipsHistory.
  ///
  /// In en, this message translates to:
  /// **'Practice exams, tips and history'**
  String get practiceExamsTipsHistory;

  /// No description provided for @couldNotStartExam.
  ///
  /// In en, this message translates to:
  /// **'Could not start the practice exam.'**
  String get couldNotStartExam;

  /// No description provided for @chooseSubjects.
  ///
  /// In en, this message translates to:
  /// **'Choose subjects'**
  String get chooseSubjects;

  /// No description provided for @useAll.
  ///
  /// In en, this message translates to:
  /// **'Use all'**
  String get useAll;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @addAdviceAndRecommendationsForThisExam.
  ///
  /// In en, this message translates to:
  /// **'Add advice and recommendations for this exam.'**
  String get addAdviceAndRecommendationsForThisExam;

  /// No description provided for @addAnswer.
  ///
  /// In en, this message translates to:
  /// **'Add answer'**
  String get addAnswer;

  /// No description provided for @addExamSection.
  ///
  /// In en, this message translates to:
  /// **'Add exam section'**
  String get addExamSection;

  /// No description provided for @addFlashcard.
  ///
  /// In en, this message translates to:
  /// **'Add flashcard'**
  String get addFlashcard;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get addNote;

  /// No description provided for @addPracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Add practice exam'**
  String get addPracticeExam;

  /// No description provided for @addQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add question'**
  String get addQuestion;

  /// No description provided for @addSubject.
  ///
  /// In en, this message translates to:
  /// **'Add subject'**
  String get addSubject;

  /// No description provided for @addSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Add subtopic'**
  String get addSubtopic;

  /// No description provided for @addTip.
  ///
  /// In en, this message translates to:
  /// **'Add tip'**
  String get addTip;

  /// No description provided for @addTopic.
  ///
  /// In en, this message translates to:
  /// **'Add topic'**
  String get addTopic;

  /// No description provided for @again.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get again;

  /// No description provided for @answerDeleted.
  ///
  /// In en, this message translates to:
  /// **'Answer deleted'**
  String get answerDeleted;

  /// No description provided for @answerSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Answer successfully created'**
  String get answerSuccessfullyCreated;

  /// No description provided for @answerSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Answer successfully updated'**
  String get answerSuccessfullyUpdated;

  /// No description provided for @answerText.
  ///
  /// In en, this message translates to:
  /// **'Answer text'**
  String get answerText;

  /// No description provided for @answer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get answer;

  /// No description provided for @answers.
  ///
  /// In en, this message translates to:
  /// **'Answers'**
  String get answers;

  /// No description provided for @backToPracticeExams.
  ///
  /// In en, this message translates to:
  /// **'Back to practice exams'**
  String get backToPracticeExams;

  /// No description provided for @backToQuiz.
  ///
  /// In en, this message translates to:
  /// **'Back to quiz'**
  String get backToQuiz;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @between50And80Accuracy.
  ///
  /// In en, this message translates to:
  /// **'Between 50% and 80% accuracy'**
  String get between50And80Accuracy;

  /// No description provided for @chooseASubtopic.
  ///
  /// In en, this message translates to:
  /// **'Choose a subtopic'**
  String get chooseASubtopic;

  /// No description provided for @chooseSubtopics.
  ///
  /// In en, this message translates to:
  /// **'Choose subtopics'**
  String get chooseSubtopics;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @completeAPracticeExamToStartIdentifyingTopicsThatNeedMoreWork.
  ///
  /// In en, this message translates to:
  /// **'Complete a practice exam to start identifying topics that need more work.'**
  String get completeAPracticeExamToStartIdentifyingTopicsThatNeedMoreWork;

  /// No description provided for @completedExamAttemptsWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Completed exam attempts will appear here.'**
  String get completedExamAttemptsWillAppearHere;

  /// No description provided for @contentMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Content (Markdown)'**
  String get contentMarkdown;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @couldNotCreateAnswer.
  ///
  /// In en, this message translates to:
  /// **'Could not create answer.'**
  String get couldNotCreateAnswer;

  /// No description provided for @couldNotCreateExamSection.
  ///
  /// In en, this message translates to:
  /// **'Could not create exam section.'**
  String get couldNotCreateExamSection;

  /// No description provided for @couldNotCreatePracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Could not create practice exam.'**
  String get couldNotCreatePracticeExam;

  /// No description provided for @couldNotCreateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Could not create question.'**
  String get couldNotCreateQuestion;

  /// No description provided for @couldNotCreateSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Could not create subtopic.'**
  String get couldNotCreateSubtopic;

  /// No description provided for @couldNotCreateTip.
  ///
  /// In en, this message translates to:
  /// **'Could not create tip.'**
  String get couldNotCreateTip;

  /// No description provided for @couldNotDeleteAnswer.
  ///
  /// In en, this message translates to:
  /// **'Could not delete answer.'**
  String get couldNotDeleteAnswer;

  /// No description provided for @couldNotDeleteExamSection.
  ///
  /// In en, this message translates to:
  /// **'Could not delete exam section.'**
  String get couldNotDeleteExamSection;

  /// No description provided for @couldNotDeletePracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Could not delete practice exam.'**
  String get couldNotDeletePracticeExam;

  /// No description provided for @couldNotDeleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Could not delete question.'**
  String get couldNotDeleteQuestion;

  /// No description provided for @couldNotDeleteTip.
  ///
  /// In en, this message translates to:
  /// **'Could not delete tip.'**
  String get couldNotDeleteTip;

  /// No description provided for @couldNotLoadAnswers.
  ///
  /// In en, this message translates to:
  /// **'Could not load answers.'**
  String get couldNotLoadAnswers;

  /// No description provided for @couldNotLoadExamSections.
  ///
  /// In en, this message translates to:
  /// **'Could not load exam sections.'**
  String get couldNotLoadExamSections;

  /// No description provided for @couldNotLoadFlashcards.
  ///
  /// In en, this message translates to:
  /// **'Could not load flashcards.'**
  String get couldNotLoadFlashcards;

  /// No description provided for @couldNotLoadPracticeExams.
  ///
  /// In en, this message translates to:
  /// **'Could not load practice exams.'**
  String get couldNotLoadPracticeExams;

  /// No description provided for @couldNotLoadQuestions.
  ///
  /// In en, this message translates to:
  /// **'Could not load questions.'**
  String get couldNotLoadQuestions;

  /// No description provided for @couldNotLoadQuizData.
  ///
  /// In en, this message translates to:
  /// **'Could not load quiz data.'**
  String get couldNotLoadQuizData;

  /// No description provided for @couldNotLoadQuiz.
  ///
  /// In en, this message translates to:
  /// **'Could not load quiz.'**
  String get couldNotLoadQuiz;

  /// No description provided for @couldNotLoadStudyNotes.
  ///
  /// In en, this message translates to:
  /// **'Could not load study notes.'**
  String get couldNotLoadStudyNotes;

  /// No description provided for @couldNotLoadSubjects.
  ///
  /// In en, this message translates to:
  /// **'Could not load subjects.'**
  String get couldNotLoadSubjects;

  /// No description provided for @couldNotLoadSubtopics.
  ///
  /// In en, this message translates to:
  /// **'Could not load subtopics.'**
  String get couldNotLoadSubtopics;

  /// No description provided for @couldNotLoadTheExamHistory.
  ///
  /// In en, this message translates to:
  /// **'Could not load the exam history.'**
  String get couldNotLoadTheExamHistory;

  /// No description provided for @couldNotLoadThePracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Could not load the practice exam.'**
  String get couldNotLoadThePracticeExam;

  /// No description provided for @couldNotLoadTips.
  ///
  /// In en, this message translates to:
  /// **'Could not load tips.'**
  String get couldNotLoadTips;

  /// No description provided for @couldNotLoadTopics.
  ///
  /// In en, this message translates to:
  /// **'Could not load topics.'**
  String get couldNotLoadTopics;

  /// No description provided for @couldNotLoadWeakTopics.
  ///
  /// In en, this message translates to:
  /// **'Could not load weak topics'**
  String get couldNotLoadWeakTopics;

  /// No description provided for @couldNotLoadYourReviewQueue.
  ///
  /// In en, this message translates to:
  /// **'Could not load your review queue.'**
  String get couldNotLoadYourReviewQueue;

  /// No description provided for @couldNotReadSelectedFile.
  ///
  /// In en, this message translates to:
  /// **'Could not read selected file.'**
  String get couldNotReadSelectedFile;

  /// No description provided for @couldNotSaveFlashcardProgress.
  ///
  /// In en, this message translates to:
  /// **'Could not save flashcard progress.'**
  String get couldNotSaveFlashcardProgress;

  /// No description provided for @couldNotSaveTheExamResult.
  ///
  /// In en, this message translates to:
  /// **'Could not save the exam result.'**
  String get couldNotSaveTheExamResult;

  /// No description provided for @couldNotUpdateAnswer.
  ///
  /// In en, this message translates to:
  /// **'Could not update answer.'**
  String get couldNotUpdateAnswer;

  /// No description provided for @couldNotUpdateExamSection.
  ///
  /// In en, this message translates to:
  /// **'Could not update exam section.'**
  String get couldNotUpdateExamSection;

  /// No description provided for @couldNotUpdatePracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Could not update practice exam.'**
  String get couldNotUpdatePracticeExam;

  /// No description provided for @couldNotUpdateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Could not update question.'**
  String get couldNotUpdateQuestion;

  /// No description provided for @couldNotUpdateTip.
  ///
  /// In en, this message translates to:
  /// **'Could not update tip.'**
  String get couldNotUpdateTip;

  /// No description provided for @createACardForOneOfThisTopicSSubtopics.
  ///
  /// In en, this message translates to:
  /// **'Create a card for one of this topic\'s subtopics.'**
  String get createACardForOneOfThisTopicSSubtopics;

  /// No description provided for @createAPracticeExamForThisSection.
  ///
  /// In en, this message translates to:
  /// **'Create a practice exam for this section.'**
  String get createAPracticeExamForThisSection;

  /// No description provided for @createASectionSuchAsAp1Ap2OrWiso.
  ///
  /// In en, this message translates to:
  /// **'Create a section such as AP1, AP2, or WISO.'**
  String get createASectionSuchAsAp1Ap2OrWiso;

  /// No description provided for @createASubtopicFirst.
  ///
  /// In en, this message translates to:
  /// **'Create a subtopic first.'**
  String get createASubtopicFirst;

  /// No description provided for @createAnswerOptionsForThisQuestion.
  ///
  /// In en, this message translates to:
  /// **'Create answer options for this question.'**
  String get createAnswerOptionsForThisQuestion;

  /// No description provided for @createAnswer.
  ///
  /// In en, this message translates to:
  /// **'Create answer'**
  String get createAnswer;

  /// No description provided for @createExam.
  ///
  /// In en, this message translates to:
  /// **'Create exam'**
  String get createExam;

  /// No description provided for @createQuestion.
  ///
  /// In en, this message translates to:
  /// **'Create question'**
  String get createQuestion;

  /// No description provided for @createQuiz.
  ///
  /// In en, this message translates to:
  /// **'Create quiz'**
  String get createQuiz;

  /// No description provided for @createTheFirstQuestionForThisPracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Create the first question for this practice exam.'**
  String get createTheFirstQuestionForThisPracticeExam;

  /// No description provided for @createYourFirstNoteForThisSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Create your first note for this subtopic.'**
  String get createYourFirstNoteForThisSubtopic;

  /// No description provided for @createYourFirstQuestionForThisQuiz.
  ///
  /// In en, this message translates to:
  /// **'Create your first question for this quiz.'**
  String get createYourFirstQuestionForThisQuiz;

  /// No description provided for @createYourFirstQuizForThisTopic.
  ///
  /// In en, this message translates to:
  /// **'Create your first quiz for this topic.'**
  String get createYourFirstQuizForThisTopic;

  /// No description provided for @createYourFirstSubject.
  ///
  /// In en, this message translates to:
  /// **'Create your first subject.'**
  String get createYourFirstSubject;

  /// No description provided for @createYourFirstTopicForThisSubject.
  ///
  /// In en, this message translates to:
  /// **'Create your first topic for this subject.'**
  String get createYourFirstTopicForThisSubject;

  /// No description provided for @deleteAnswer.
  ///
  /// In en, this message translates to:
  /// **'Delete answer?'**
  String get deleteAnswer;

  /// No description provided for @deleteExamSection.
  ///
  /// In en, this message translates to:
  /// **'Delete exam section?'**
  String get deleteExamSection;

  /// No description provided for @deleteFlashcard.
  ///
  /// In en, this message translates to:
  /// **'Delete flashcard?'**
  String get deleteFlashcard;

  /// No description provided for @deleteNote.
  ///
  /// In en, this message translates to:
  /// **'Delete note?'**
  String get deleteNote;

  /// No description provided for @deletePracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Delete practice exam?'**
  String get deletePracticeExam;

  /// No description provided for @deleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete question?'**
  String get deleteQuestion;

  /// No description provided for @deleteSubject.
  ///
  /// In en, this message translates to:
  /// **'Delete subject?'**
  String get deleteSubject;

  /// No description provided for @deleteSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Delete subtopic?'**
  String get deleteSubtopic;

  /// No description provided for @deleteTip.
  ///
  /// In en, this message translates to:
  /// **'Delete tip?'**
  String get deleteTip;

  /// No description provided for @deleteTopic.
  ///
  /// In en, this message translates to:
  /// **'Delete topic?'**
  String get deleteTopic;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @divideThisTopicIntoFocusedLearningSections.
  ///
  /// In en, this message translates to:
  /// **'Divide this topic into focused learning sections.'**
  String get divideThisTopicIntoFocusedLearningSections;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @easy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get easy;

  /// No description provided for @editFlashcard.
  ///
  /// In en, this message translates to:
  /// **'Edit flashcard'**
  String get editFlashcard;

  /// No description provided for @editTip.
  ///
  /// In en, this message translates to:
  /// **'Edit tip'**
  String get editTip;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @enterADurationGreaterThanZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a duration greater than zero.'**
  String get enterADurationGreaterThanZero;

  /// No description provided for @enterAPercentageBetween1And100.
  ///
  /// In en, this message translates to:
  /// **'Enter a percentage between 1 and 100.'**
  String get enterAPercentageBetween1And100;

  /// No description provided for @enterAQuestionAndSelectASubtopic.
  ///
  /// In en, this message translates to:
  /// **'Enter a question and select a subtopic.'**
  String get enterAQuestionAndSelectASubtopic;

  /// No description provided for @enterAQuestion.
  ///
  /// In en, this message translates to:
  /// **'Enter a question.'**
  String get enterAQuestion;

  /// No description provided for @enterAnAnswer.
  ///
  /// In en, this message translates to:
  /// **'Enter an answer.'**
  String get enterAnAnswer;

  /// No description provided for @enterAnExamName.
  ///
  /// In en, this message translates to:
  /// **'Enter an exam name.'**
  String get enterAnExamName;

  /// No description provided for @enterBothTheFrontAndBackOfTheCard.
  ///
  /// In en, this message translates to:
  /// **'Enter both the front and back of the card.'**
  String get enterBothTheFrontAndBackOfTheCard;

  /// No description provided for @examName.
  ///
  /// In en, this message translates to:
  /// **'Exam name'**
  String get examName;

  /// No description provided for @examSectionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Exam section deleted'**
  String get examSectionDeleted;

  /// No description provided for @examSectionSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Exam section successfully created'**
  String get examSectionSuccessfullyCreated;

  /// No description provided for @examSectionSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Exam section successfully updated'**
  String get examSectionSuccessfullyUpdated;

  /// No description provided for @examSectionsMessage.
  ///
  /// In en, this message translates to:
  /// **'Exam sections'**
  String get examSectionsMessage;

  /// No description provided for @excellentWork.
  ///
  /// In en, this message translates to:
  /// **'Excellent work!'**
  String get excellentWork;

  /// No description provided for @explanationOptional.
  ///
  /// In en, this message translates to:
  /// **'Explanation (optional)'**
  String get explanationOptional;

  /// No description provided for @explanationAdded.
  ///
  /// In en, this message translates to:
  /// **'Explanation added'**
  String get explanationAdded;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanation;

  /// No description provided for @fewerThan3ClassifiedAnswers.
  ///
  /// In en, this message translates to:
  /// **'Fewer than 3 classified answers'**
  String get fewerThan3ClassifiedAnswers;

  /// No description provided for @finishQuiz.
  ///
  /// In en, this message translates to:
  /// **'Finish quiz'**
  String get finishQuiz;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @flashcardActions.
  ///
  /// In en, this message translates to:
  /// **'Flashcard actions'**
  String get flashcardActions;

  /// No description provided for @flashcardDeleted.
  ///
  /// In en, this message translates to:
  /// **'Flashcard deleted'**
  String get flashcardDeleted;

  /// No description provided for @flashcardLibrary.
  ///
  /// In en, this message translates to:
  /// **'Flashcard library'**
  String get flashcardLibrary;

  /// No description provided for @flashcardReview.
  ///
  /// In en, this message translates to:
  /// **'Flashcard review'**
  String get flashcardReview;

  /// No description provided for @flashcardSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Flashcard successfully created'**
  String get flashcardSuccessfullyCreated;

  /// No description provided for @flashcardSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Flashcard successfully updated'**
  String get flashcardSuccessfullyUpdated;

  /// No description provided for @front.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get front;

  /// No description provided for @goodProgress.
  ///
  /// In en, this message translates to:
  /// **'Good progress!'**
  String get goodProgress;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get good;

  /// No description provided for @hard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hard;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @importJsonSeed.
  ///
  /// In en, this message translates to:
  /// **'Import JSON seed'**
  String get importJsonSeed;

  /// No description provided for @importSeed.
  ///
  /// In en, this message translates to:
  /// **'Import seed'**
  String get importSeed;

  /// No description provided for @inThisSession.
  ///
  /// In en, this message translates to:
  /// **'In this session'**
  String get inThisSession;

  /// No description provided for @invalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid input'**
  String get invalidInput;

  /// No description provided for @jsonSeed.
  ///
  /// In en, this message translates to:
  /// **'JSON seed'**
  String get jsonSeed;

  /// No description provided for @keepPracticing.
  ///
  /// In en, this message translates to:
  /// **'Keep practicing!'**
  String get keepPracticing;

  /// No description provided for @keepPracticingMessage.
  ///
  /// In en, this message translates to:
  /// **'Keep practicing'**
  String get keepPracticingMessage;

  /// No description provided for @loadingFlashcardsMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading flashcards...'**
  String get loadingFlashcardsMessage;

  /// No description provided for @loadingQuiz.
  ///
  /// In en, this message translates to:
  /// **'Loading quiz...'**
  String get loadingQuiz;

  /// No description provided for @loadingTopics.
  ///
  /// In en, this message translates to:
  /// **'Loading topics...'**
  String get loadingTopics;

  /// No description provided for @manageQuestions.
  ///
  /// In en, this message translates to:
  /// **'Manage questions'**
  String get manageQuestions;

  /// No description provided for @markdownSupported.
  ///
  /// In en, this message translates to:
  /// **'Markdown supported'**
  String get markdownSupported;

  /// No description provided for @mastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get mastered;

  /// No description provided for @needAttention.
  ///
  /// In en, this message translates to:
  /// **'Need attention'**
  String get needAttention;

  /// No description provided for @needsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get needsAttention;

  /// No description provided for @needsMoreData.
  ///
  /// In en, this message translates to:
  /// **'Needs more data'**
  String get needsMoreData;

  /// No description provided for @newFlashcard.
  ///
  /// In en, this message translates to:
  /// **'New flashcard'**
  String get newFlashcard;

  /// No description provided for @nextCard.
  ///
  /// In en, this message translates to:
  /// **'Next card'**
  String get nextCard;

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get nextQuestion;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @noAnswersYet.
  ///
  /// In en, this message translates to:
  /// **'No answers yet.'**
  String get noAnswersYet;

  /// No description provided for @noAttemptsYet.
  ///
  /// In en, this message translates to:
  /// **'No attempts yet.'**
  String get noAttemptsYet;

  /// No description provided for @noExamResultsYet.
  ///
  /// In en, this message translates to:
  /// **'No exam results yet'**
  String get noExamResultsYet;

  /// No description provided for @noExamSectionsYet.
  ///
  /// In en, this message translates to:
  /// **'No exam sections yet.'**
  String get noExamSectionsYet;

  /// No description provided for @noFlashcardsYet.
  ///
  /// In en, this message translates to:
  /// **'No flashcards yet.'**
  String get noFlashcardsYet;

  /// No description provided for @noPracticeExamsYet.
  ///
  /// In en, this message translates to:
  /// **'No practice exams yet.'**
  String get noPracticeExamsYet;

  /// No description provided for @noQuestionsFoundForThisQuiz.
  ///
  /// In en, this message translates to:
  /// **'No questions found for this quiz.'**
  String get noQuestionsFoundForThisQuiz;

  /// No description provided for @noQuestionsFound.
  ///
  /// In en, this message translates to:
  /// **'No questions found.'**
  String get noQuestionsFound;

  /// No description provided for @noQuestionsYet.
  ///
  /// In en, this message translates to:
  /// **'No questions yet.'**
  String get noQuestionsYet;

  /// No description provided for @noQuizYet.
  ///
  /// In en, this message translates to:
  /// **'No quiz yet.'**
  String get noQuizYet;

  /// No description provided for @noSubjectsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No subjects available.'**
  String get noSubjectsAvailable;

  /// No description provided for @noSubjectsYet.
  ///
  /// In en, this message translates to:
  /// **'No subjects yet.'**
  String get noSubjectsYet;

  /// No description provided for @noSubtopic.
  ///
  /// In en, this message translates to:
  /// **'No subtopic'**
  String get noSubtopic;

  /// No description provided for @noSubtopicsYet.
  ///
  /// In en, this message translates to:
  /// **'No subtopics yet.'**
  String get noSubtopicsYet;

  /// No description provided for @noTimeLimit.
  ///
  /// In en, this message translates to:
  /// **'No time limit'**
  String get noTimeLimit;

  /// No description provided for @noTipsYet.
  ///
  /// In en, this message translates to:
  /// **'No tips yet.'**
  String get noTipsYet;

  /// No description provided for @noTopicsYet.
  ///
  /// In en, this message translates to:
  /// **'No topics yet.'**
  String get noTopicsYet;

  /// No description provided for @noWeakTopicsDetected.
  ///
  /// In en, this message translates to:
  /// **'No weak topics detected'**
  String get noWeakTopicsDetected;

  /// No description provided for @noteDeleted.
  ///
  /// In en, this message translates to:
  /// **'Note deleted'**
  String get noteDeleted;

  /// No description provided for @noteSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Note successfully created'**
  String get noteSuccessfullyCreated;

  /// No description provided for @noteSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Note successfully updated'**
  String get noteSuccessfullyUpdated;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay;

  /// No description provided for @optionalMarkdownSupported.
  ///
  /// In en, this message translates to:
  /// **'Optional, Markdown supported'**
  String get optionalMarkdownSupported;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @passingPercentage.
  ///
  /// In en, this message translates to:
  /// **'Passing percentage'**
  String get passingPercentage;

  /// No description provided for @pasteAJsonSeedBeforeImporting.
  ///
  /// In en, this message translates to:
  /// **'Paste a JSON seed before importing.'**
  String get pasteAJsonSeedBeforeImporting;

  /// No description provided for @performanceOverview.
  ///
  /// In en, this message translates to:
  /// **'Performance overview'**
  String get performanceOverview;

  /// No description provided for @pleaseEnterAValidSubtopicName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid subtopic name.'**
  String get pleaseEnterAValidSubtopicName;

  /// No description provided for @pleaseEnterAnAnswerText.
  ///
  /// In en, this message translates to:
  /// **'Please enter an answer text.'**
  String get pleaseEnterAnAnswerText;

  /// No description provided for @pleaseMakeSureAValidNameAndContentWereEntered.
  ///
  /// In en, this message translates to:
  /// **'Please make sure a valid name and content were entered.'**
  String get pleaseMakeSureAValidNameAndContentWereEntered;

  /// No description provided for @pleaseMakeSureAValidNameWasEntered.
  ///
  /// In en, this message translates to:
  /// **'Please make sure a valid name was entered.'**
  String get pleaseMakeSureAValidNameWasEntered;

  /// No description provided for @practiceExamDeleted.
  ///
  /// In en, this message translates to:
  /// **'Practice exam deleted'**
  String get practiceExamDeleted;

  /// No description provided for @practiceExamPassed.
  ///
  /// In en, this message translates to:
  /// **'Practice exam passed'**
  String get practiceExamPassed;

  /// No description provided for @practiceExamSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Practice exam successfully created'**
  String get practiceExamSuccessfullyCreated;

  /// No description provided for @practiceExamSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Practice exam successfully updated'**
  String get practiceExamSuccessfullyUpdated;

  /// No description provided for @practiceExams.
  ///
  /// In en, this message translates to:
  /// **'Practice exams'**
  String get practiceExams;

  /// No description provided for @preparingImport.
  ///
  /// In en, this message translates to:
  /// **'Preparing import'**
  String get preparingImport;

  /// No description provided for @previousCard.
  ///
  /// In en, this message translates to:
  /// **'Previous card'**
  String get previousCard;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @questionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Question deleted'**
  String get questionDeleted;

  /// No description provided for @questionSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Question successfully created'**
  String get questionSuccessfullyCreated;

  /// No description provided for @questionSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Question successfully updated'**
  String get questionSuccessfullyUpdated;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// No description provided for @questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questions;

  /// No description provided for @quizLibrary.
  ///
  /// In en, this message translates to:
  /// **'Quiz library'**
  String get quizLibrary;

  /// No description provided for @quizSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Quiz successfully created'**
  String get quizSuccessfullyCreated;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @resultsAreGroupedByTheSubtopicAssignedToEachExamQuestion.
  ///
  /// In en, this message translates to:
  /// **'Results are grouped by the subtopic assigned to each exam question.'**
  String get resultsAreGroupedByTheSubtopicAssignedToEachExamQuestion;

  /// No description provided for @retryPracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Retry practice exam'**
  String get retryPracticeExam;

  /// No description provided for @retryQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retry quiz'**
  String get retryQuiz;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @reviewAll.
  ///
  /// In en, this message translates to:
  /// **'Review all'**
  String get reviewAll;

  /// No description provided for @reviewComplete.
  ///
  /// In en, this message translates to:
  /// **'Review complete'**
  String get reviewComplete;

  /// No description provided for @reviewQueue.
  ///
  /// In en, this message translates to:
  /// **'Review queue'**
  String get reviewQueue;

  /// No description provided for @saveAnswer.
  ///
  /// In en, this message translates to:
  /// **'Save answer'**
  String get saveAnswer;

  /// No description provided for @saveNote.
  ///
  /// In en, this message translates to:
  /// **'Save Note'**
  String get saveNote;

  /// No description provided for @saveQuestion.
  ///
  /// In en, this message translates to:
  /// **'Save question'**
  String get saveQuestion;

  /// No description provided for @saveSection.
  ///
  /// In en, this message translates to:
  /// **'Save section'**
  String get saveSection;

  /// No description provided for @saveSubject.
  ///
  /// In en, this message translates to:
  /// **'Save Subject'**
  String get saveSubject;

  /// No description provided for @saveSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Save subtopic'**
  String get saveSubtopic;

  /// No description provided for @saveTip.
  ///
  /// In en, this message translates to:
  /// **'Save tip'**
  String get saveTip;

  /// No description provided for @saveTopic.
  ///
  /// In en, this message translates to:
  /// **'Save Topic'**
  String get saveTopic;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @savingMessage.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get savingMessage;

  /// No description provided for @sectionName.
  ///
  /// In en, this message translates to:
  /// **'Section name'**
  String get sectionName;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @selectOneForFocusedPracticeOrSeveralForAMixedQuiz.
  ///
  /// In en, this message translates to:
  /// **'Select one for focused practice or several for a mixed quiz.'**
  String get selectOneForFocusedPracticeOrSeveralForAMixedQuiz;

  /// No description provided for @selectedJsonFileIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Selected JSON file is empty.'**
  String get selectedJsonFileIsEmpty;

  /// No description provided for @showAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show answer'**
  String get showAnswer;

  /// No description provided for @showFront.
  ///
  /// In en, this message translates to:
  /// **'Show front'**
  String get showFront;

  /// No description provided for @startPracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Start practice exam'**
  String get startPracticeExam;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @startReview.
  ///
  /// In en, this message translates to:
  /// **'Start review'**
  String get startReview;

  /// No description provided for @stillLearning.
  ///
  /// In en, this message translates to:
  /// **'Still learning'**
  String get stillLearning;

  /// No description provided for @studyNote.
  ///
  /// In en, this message translates to:
  /// **'Study Note'**
  String get studyNote;

  /// No description provided for @subjectDeleted.
  ///
  /// In en, this message translates to:
  /// **'Subject deleted'**
  String get subjectDeleted;

  /// No description provided for @subjectName.
  ///
  /// In en, this message translates to:
  /// **'Subject name'**
  String get subjectName;

  /// No description provided for @subjectSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Subject successfully created'**
  String get subjectSuccessfullyCreated;

  /// No description provided for @subjectSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Subject successfully updated'**
  String get subjectSuccessfullyUpdated;

  /// No description provided for @subjects.
  ///
  /// In en, this message translates to:
  /// **'Subjects'**
  String get subjects;

  /// No description provided for @subtopicDeleted.
  ///
  /// In en, this message translates to:
  /// **'Subtopic deleted'**
  String get subtopicDeleted;

  /// No description provided for @subtopicName.
  ///
  /// In en, this message translates to:
  /// **'Subtopic name'**
  String get subtopicName;

  /// No description provided for @subtopicSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Subtopic successfully created'**
  String get subtopicSuccessfullyCreated;

  /// No description provided for @subtopicSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Subtopic successfully updated'**
  String get subtopicSuccessfullyUpdated;

  /// No description provided for @subtopic.
  ///
  /// In en, this message translates to:
  /// **'Subtopic'**
  String get subtopic;

  /// No description provided for @subtopics.
  ///
  /// In en, this message translates to:
  /// **'Subtopics'**
  String get subtopics;

  /// No description provided for @theCardAndItsReviewProgressWillBeDeletedPermanently.
  ///
  /// In en, this message translates to:
  /// **'The card and its review progress will be deleted permanently.'**
  String get theCardAndItsReviewProgressWillBeDeletedPermanently;

  /// No description provided for @theSavedExamResultsCouldNotBeEvaluated.
  ///
  /// In en, this message translates to:
  /// **'The saved exam results could not be evaluated.'**
  String get theSavedExamResultsCouldNotBeEvaluated;

  /// No description provided for @thereAreNoFlashcardsReadyForReview.
  ///
  /// In en, this message translates to:
  /// **'There are no flashcards ready for review.'**
  String get thereAreNoFlashcardsReadyForReview;

  /// No description provided for @thereIsNotEnoughEvidenceOfAWeakAreaYetCompleteMoreExamsToKeepTheReportUseful.
  ///
  /// In en, this message translates to:
  /// **'There is not enough evidence of a weak area yet. Complete more exams to keep the report useful.'**
  String
  get thereIsNotEnoughEvidenceOfAWeakAreaYetCompleteMoreExamsToKeepTheReportUseful;

  /// No description provided for @thisAnswerOptionWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'This answer option will be deleted.'**
  String get thisAnswerOptionWillBeDeleted;

  /// No description provided for @thisWillAlsoDeleteAllAnswerOptionsForThisQuestion.
  ///
  /// In en, this message translates to:
  /// **'This will also delete all answer options for this question.'**
  String get thisWillAlsoDeleteAllAnswerOptionsForThisQuestion;

  /// No description provided for @thisWillAlsoDeleteItsAnswerOptions.
  ///
  /// In en, this message translates to:
  /// **'This will also delete its answer options.'**
  String get thisWillAlsoDeleteItsAnswerOptions;

  /// No description provided for @thisWillAlsoDeleteItsNotesQuizQuestionsAndAnswers.
  ///
  /// In en, this message translates to:
  /// **'This will also delete its notes, quiz, questions, and answers.'**
  String get thisWillAlsoDeleteItsNotesQuizQuestionsAndAnswers;

  /// No description provided for @thisWillAlsoDeleteItsTopicsNotesQuizzesQuestionsAndAnswers.
  ///
  /// In en, this message translates to:
  /// **'This will also delete its topics, notes, quizzes, questions, and answers.'**
  String get thisWillAlsoDeleteItsTopicsNotesQuizzesQuestionsAndAnswers;

  /// No description provided for @thisWillDeleteItsNotesAndStudyModeQuestionsPracticeExamQuestionsWillBeKeptWithoutASubtopic.
  ///
  /// In en, this message translates to:
  /// **'This will delete its notes and Study Mode questions. Practice exam questions will be kept without a subtopic.'**
  String
  get thisWillDeleteItsNotesAndStudyModeQuestionsPracticeExamQuestionsWillBeKeptWithoutASubtopic;

  /// No description provided for @tipDeleted.
  ///
  /// In en, this message translates to:
  /// **'Tip deleted'**
  String get tipDeleted;

  /// No description provided for @tipSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Tip successfully created'**
  String get tipSuccessfullyCreated;

  /// No description provided for @tipSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Tip successfully updated'**
  String get tipSuccessfullyUpdated;

  /// No description provided for @tip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get tip;

  /// No description provided for @tipsRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Tips & recommendations'**
  String get tipsRecommendations;

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @topicDeleted.
  ///
  /// In en, this message translates to:
  /// **'Topic deleted'**
  String get topicDeleted;

  /// No description provided for @topicName.
  ///
  /// In en, this message translates to:
  /// **'Topic name'**
  String get topicName;

  /// No description provided for @topicSuccessfullyCreated.
  ///
  /// In en, this message translates to:
  /// **'Topic successfully created'**
  String get topicSuccessfullyCreated;

  /// No description provided for @topicSuccessfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Topic successfully updated'**
  String get topicSuccessfullyUpdated;

  /// No description provided for @topics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topics;

  /// No description provided for @tryLoadingTheFlashcardsAgain.
  ///
  /// In en, this message translates to:
  /// **'Try loading the flashcards again.'**
  String get tryLoadingTheFlashcardsAgain;

  /// No description provided for @validatingSeed.
  ///
  /// In en, this message translates to:
  /// **'Validating seed'**
  String get validatingSeed;

  /// No description provided for @youAreUpToDate.
  ///
  /// In en, this message translates to:
  /// **'You are up to date.'**
  String get youAreUpToDate;

  /// No description provided for @cardCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card} other{{count} cards}}'**
  String cardCount(int count);

  /// No description provided for @accuracyAndAnswers.
  ///
  /// In en, this message translates to:
  /// **'{accuracy}% · {count, plural, =1{1 answer} other{{count} answers}}'**
  String accuracyAndAnswers(int accuracy, int count);

  /// No description provided for @correctOutOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{correct}/{total} correct'**
  String correctOutOfTotal(int correct, int total);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// No description provided for @unclassifiedAnswers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 answer was not included because the question has no valid subtopic.} other{{count} answers were not included because their questions have no valid subtopic.}}'**
  String unclassifiedAnswers(int count);

  /// No description provided for @topicCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 topic} other{{count} topics}}'**
  String topicCount(int count);

  /// No description provided for @examScoreSummary.
  ///
  /// In en, this message translates to:
  /// **'{correct} correct | {incorrect} incorrect | Required: {requiredPercentage}%'**
  String examScoreSummary(int correct, int incorrect, int requiredPercentage);

  /// No description provided for @flashcardCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 flashcard} other{{count} flashcards}}'**
  String flashcardCount(int count);

  /// No description provided for @cardPosition.
  ///
  /// In en, this message translates to:
  /// **'Card {index} of {total}'**
  String cardPosition(int index, int total);

  /// No description provided for @couldNotImportSeedDetails.
  ///
  /// In en, this message translates to:
  /// **'Could not import seed: {details}'**
  String couldNotImportSeedDetails(String details);

  /// No description provided for @deleteNamedExamSection.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”? Its practice exams and results will also be deleted.'**
  String deleteNamedExamSection(String name);

  /// No description provided for @deleteNamedItem.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete “{name}”?'**
  String deleteNamedItem(String name);

  /// No description provided for @deleteNamedPracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete “{name}”? Its questions and results will also be deleted.'**
  String deleteNamedPracticeExam(String name);

  /// No description provided for @importComplete.
  ///
  /// In en, this message translates to:
  /// **'Import complete: {created} created, {skipped} already present.'**
  String importComplete(int created, int skipped);

  /// No description provided for @passingAndDuration.
  ///
  /// In en, this message translates to:
  /// **'Passing: {percentage}% | {duration}'**
  String passingAndDuration(int percentage, String duration);

  /// No description provided for @questionPosition.
  ///
  /// In en, this message translates to:
  /// **'Question {index} of {total}'**
  String questionPosition(int index, int total);

  /// No description provided for @questionNumber.
  ///
  /// In en, this message translates to:
  /// **'Question {index}'**
  String questionNumber(int index);

  /// No description provided for @reviewedFlashcards.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You reviewed 1 flashcard.} other{You reviewed {count} flashcards.}}'**
  String reviewedFlashcards(int count);

  /// No description provided for @examNeedsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add at least one question before starting the practice exam.'**
  String get examNeedsQuestion;

  /// No description provided for @examNeedsAnswerOptions.
  ///
  /// In en, this message translates to:
  /// **'Every question needs at least {count} answer options.'**
  String examNeedsAnswerOptions(int count);

  /// No description provided for @examNeedsOneCorrect.
  ///
  /// In en, this message translates to:
  /// **'Every question needs exactly one correct answer.'**
  String get examNeedsOneCorrect;

  /// No description provided for @quizNeedsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add at least one question before starting the quiz.'**
  String get quizNeedsQuestion;

  /// No description provided for @selectedSubtopicsNeedQuestions.
  ///
  /// In en, this message translates to:
  /// **'The selected subtopics do not contain any questions.'**
  String get selectedSubtopicsNeedQuestions;

  /// No description provided for @questionNeedsAnswer.
  ///
  /// In en, this message translates to:
  /// **'Every question needs at least one answer.'**
  String get questionNeedsAnswer;

  /// No description provided for @questionNeedsCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Every question needs one correct answer.'**
  String get questionNeedsCorrectAnswer;

  /// No description provided for @onlyOneCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'A question can only have one correct answer.'**
  String get onlyOneCorrectAnswer;

  /// No description provided for @maximumQuizAnswers.
  ///
  /// In en, this message translates to:
  /// **'A question can have a maximum of 4 answers.'**
  String get maximumQuizAnswers;

  /// No description provided for @importProgress.
  ///
  /// In en, this message translates to:
  /// **'{step} ({processed}/{total})'**
  String importProgress(String step, int processed, int total);

  /// No description provided for @importingNamedItem.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {name}'**
  String importingNamedItem(String kind, String name);

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @topic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get topic;

  /// No description provided for @flashcard.
  ///
  /// In en, this message translates to:
  /// **'Flashcard'**
  String get flashcard;

  /// No description provided for @quizQuestion.
  ///
  /// In en, this message translates to:
  /// **'Quiz question'**
  String get quizQuestion;

  /// No description provided for @quizAnswer.
  ///
  /// In en, this message translates to:
  /// **'Quiz answer'**
  String get quizAnswer;

  /// No description provided for @examSection.
  ///
  /// In en, this message translates to:
  /// **'Exam section'**
  String get examSection;

  /// No description provided for @examTip.
  ///
  /// In en, this message translates to:
  /// **'Exam tip'**
  String get examTip;

  /// No description provided for @practiceExam.
  ///
  /// In en, this message translates to:
  /// **'Practice exam'**
  String get practiceExam;

  /// No description provided for @practiceExamQuestion.
  ///
  /// In en, this message translates to:
  /// **'Practice exam question'**
  String get practiceExamQuestion;

  /// No description provided for @practiceExamAnswer.
  ///
  /// In en, this message translates to:
  /// **'Practice exam answer'**
  String get practiceExamAnswer;

  /// No description provided for @seedMalformedJson.
  ///
  /// In en, this message translates to:
  /// **'The file does not contain valid JSON.'**
  String get seedMalformedJson;

  /// No description provided for @seedInvalidField.
  ///
  /// In en, this message translates to:
  /// **'The file has an invalid value or is missing a required field.'**
  String get seedInvalidField;

  /// No description provided for @seedUnsupportedVersion.
  ///
  /// In en, this message translates to:
  /// **'Unsupported seed version.'**
  String get seedUnsupportedVersion;

  /// No description provided for @seedEmptySeed.
  ///
  /// In en, this message translates to:
  /// **'The seed must contain subjects or exam sections.'**
  String get seedEmptySeed;

  /// No description provided for @seedDuplicateSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject \"{name}\" is duplicated.'**
  String seedDuplicateSubject(String name);

  /// No description provided for @seedDuplicateSection.
  ///
  /// In en, this message translates to:
  /// **'Exam section \"{name}\" is duplicated.'**
  String seedDuplicateSection(String name);

  /// No description provided for @seedEmptySectionName.
  ///
  /// In en, this message translates to:
  /// **'Exam section name cannot be empty.'**
  String get seedEmptySectionName;

  /// No description provided for @seedDuplicateTip.
  ///
  /// In en, this message translates to:
  /// **'Tip \"{name}\" is duplicated in exam section \"{parent}\".'**
  String seedDuplicateTip(String name, String parent);

  /// No description provided for @seedDuplicatePracticeExam.
  ///
  /// In en, this message translates to:
  /// **'Practice exam \"{name}\" is duplicated in exam section \"{parent}\".'**
  String seedDuplicatePracticeExam(String name, String parent);

  /// No description provided for @seedEmptyTipName.
  ///
  /// In en, this message translates to:
  /// **'Tip name cannot be empty in exam section \"{name}\".'**
  String seedEmptyTipName(String name);

  /// No description provided for @seedEmptyTipContent.
  ///
  /// In en, this message translates to:
  /// **'Tip \"{name}\" cannot have empty markdown text.'**
  String seedEmptyTipContent(String name);

  /// No description provided for @seedEmptyExamName.
  ///
  /// In en, this message translates to:
  /// **'Practice exam name cannot be empty in exam section \"{name}\".'**
  String seedEmptyExamName(String name);

  /// No description provided for @seedInvalidPassingPercentage.
  ///
  /// In en, this message translates to:
  /// **'Practice exam \"{name}\" must have a passing percentage between 0 and 100.'**
  String seedInvalidPassingPercentage(String name);

  /// No description provided for @seedInvalidDuration.
  ///
  /// In en, this message translates to:
  /// **'Practice exam \"{name}\" must have a positive duration.'**
  String seedInvalidDuration(String name);

  /// No description provided for @seedExamWithoutQuestions.
  ///
  /// In en, this message translates to:
  /// **'Practice exam \"{name}\" must contain at least one question.'**
  String seedExamWithoutQuestions(String name);

  /// No description provided for @seedDuplicateExamQuestion.
  ///
  /// In en, this message translates to:
  /// **'Practice exam \"{name}\" contains a duplicated question.'**
  String seedDuplicateExamQuestion(String name);

  /// No description provided for @seedEmptyExamQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question text cannot be empty in practice exam \"{name}\".'**
  String seedEmptyExamQuestion(String name);

  /// No description provided for @seedEmptyExamExplanation.
  ///
  /// In en, this message translates to:
  /// **'Question explanation cannot be empty in practice exam \"{name}\".'**
  String seedEmptyExamExplanation(String name);

  /// No description provided for @seedEmptyExamSubtopicReference.
  ///
  /// In en, this message translates to:
  /// **'Practice exam subtopic references cannot contain empty names.'**
  String get seedEmptyExamSubtopicReference;

  /// No description provided for @seedTooFewExamAnswers.
  ///
  /// In en, this message translates to:
  /// **'Every question in practice exam \"{name}\" needs at least 3 answer options.'**
  String seedTooFewExamAnswers(String name);

  /// No description provided for @seedDuplicateExamAnswer.
  ///
  /// In en, this message translates to:
  /// **'Practice exam \"{name}\" contains duplicated answer \"{parent}\".'**
  String seedDuplicateExamAnswer(String name, String parent);

  /// No description provided for @seedInvalidExamCorrectAnswers.
  ///
  /// In en, this message translates to:
  /// **'Every question in practice exam \"{name}\" needs exactly one correct answer.'**
  String seedInvalidExamCorrectAnswers(String name);

  /// No description provided for @seedEmptyExamAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer text cannot be empty in practice exam \"{name}\".'**
  String seedEmptyExamAnswer(String name);

  /// No description provided for @seedEmptySubjectName.
  ///
  /// In en, this message translates to:
  /// **'Subject name cannot be empty.'**
  String get seedEmptySubjectName;

  /// No description provided for @seedSubjectWithoutTopics.
  ///
  /// In en, this message translates to:
  /// **'Subject \"{name}\" must contain at least one topic.'**
  String seedSubjectWithoutTopics(String name);

  /// No description provided for @seedDuplicateTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic \"{name}\" is duplicated in subject \"{parent}\".'**
  String seedDuplicateTopic(String name, String parent);

  /// No description provided for @seedEmptyTopicName.
  ///
  /// In en, this message translates to:
  /// **'Topic name cannot be empty in subject \"{name}\".'**
  String seedEmptyTopicName(String name);

  /// No description provided for @seedTopicWithoutSubtopics.
  ///
  /// In en, this message translates to:
  /// **'Topic \"{name}\" must contain at least one subtopic.'**
  String seedTopicWithoutSubtopics(String name);

  /// No description provided for @seedEmptySubtopicName.
  ///
  /// In en, this message translates to:
  /// **'Subtopic name cannot be empty in topic \"{name}\".'**
  String seedEmptySubtopicName(String name);

  /// No description provided for @seedDuplicateSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Subtopic \"{name}\" is duplicated in topic \"{parent}\".'**
  String seedDuplicateSubtopic(String name, String parent);

  /// No description provided for @seedDuplicateNote.
  ///
  /// In en, this message translates to:
  /// **'Study note \"{name}\" is duplicated in subtopic \"{parent}\".'**
  String seedDuplicateNote(String name, String parent);

  /// No description provided for @seedDuplicateFlashcard.
  ///
  /// In en, this message translates to:
  /// **'Flashcard \"{name}\" is duplicated in subtopic \"{parent}\".'**
  String seedDuplicateFlashcard(String name, String parent);

  /// No description provided for @seedEmptyFlashcard.
  ///
  /// In en, this message translates to:
  /// **'Flashcards in subtopic \"{name}\" cannot have empty front or back text.'**
  String seedEmptyFlashcard(String name);

  /// No description provided for @seedEmptyNoteName.
  ///
  /// In en, this message translates to:
  /// **'Study note name cannot be empty in subtopic \"{name}\".'**
  String seedEmptyNoteName(String name);

  /// No description provided for @seedEmptyNoteContent.
  ///
  /// In en, this message translates to:
  /// **'Study note \"{name}\" cannot have empty markdown text.'**
  String seedEmptyNoteContent(String name);

  /// No description provided for @seedEmptyQuizName.
  ///
  /// In en, this message translates to:
  /// **'Quiz name cannot be empty in topic \"{name}\".'**
  String seedEmptyQuizName(String name);

  /// No description provided for @seedQuizWithoutQuestions.
  ///
  /// In en, this message translates to:
  /// **'Quiz \"{name}\" must contain at least one question.'**
  String seedQuizWithoutQuestions(String name);

  /// No description provided for @seedDuplicateQuizQuestion.
  ///
  /// In en, this message translates to:
  /// **'Quiz \"{name}\" contains a duplicated question.'**
  String seedDuplicateQuizQuestion(String name);

  /// No description provided for @seedMissingQuestionSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Every question in topic \"{name}\" must specify a subtopic.'**
  String seedMissingQuestionSubtopic(String name);

  /// No description provided for @seedUnknownQuestionSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Question references unknown subtopic \"{name}\" in topic \"{parent}\".'**
  String seedUnknownQuestionSubtopic(String name, String parent);

  /// No description provided for @seedEmptyQuizQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question text cannot be empty in quiz \"{name}\".'**
  String seedEmptyQuizQuestion(String name);

  /// No description provided for @seedEmptyQuizExplanation.
  ///
  /// In en, this message translates to:
  /// **'Question explanation cannot be empty in quiz \"{name}\".'**
  String seedEmptyQuizExplanation(String name);

  /// No description provided for @seedQuizQuestionWithoutAnswers.
  ///
  /// In en, this message translates to:
  /// **'Every question in quiz \"{name}\" needs at least one answer.'**
  String seedQuizQuestionWithoutAnswers(String name);

  /// No description provided for @seedQuizQuestionWithoutCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Every question in quiz \"{name}\" needs one correct answer.'**
  String seedQuizQuestionWithoutCorrectAnswer(String name);

  /// No description provided for @seedQuizQuestionWithExtraCorrectAnswers.
  ///
  /// In en, this message translates to:
  /// **'Every question in quiz \"{name}\" can only have one correct answer.'**
  String seedQuizQuestionWithExtraCorrectAnswers(String name);

  /// No description provided for @seedEmptyQuizAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer text cannot be empty in quiz \"{name}\".'**
  String seedEmptyQuizAnswer(String name);

  /// No description provided for @seedDuplicateQuizAnswer.
  ///
  /// In en, this message translates to:
  /// **'Quiz \"{name}\" contains duplicated answer \"{parent}\".'**
  String seedDuplicateQuizAnswer(String name, String parent);

  /// No description provided for @seedNotJsonObject.
  ///
  /// In en, this message translates to:
  /// **'Seed JSON must be an object.'**
  String get seedNotJsonObject;

  /// No description provided for @seedSubjectsNotList.
  ///
  /// In en, this message translates to:
  /// **'subjects must be a list.'**
  String get seedSubjectsNotList;

  /// No description provided for @seedSubjectNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each subject must be an object.'**
  String get seedSubjectNotObject;

  /// No description provided for @seedSectionsNotList.
  ///
  /// In en, this message translates to:
  /// **'examSections must be a list.'**
  String get seedSectionsNotList;

  /// No description provided for @seedSectionNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each exam section must be an object.'**
  String get seedSectionNotObject;

  /// No description provided for @seedExamsNotList.
  ///
  /// In en, this message translates to:
  /// **'practiceExams must be a list.'**
  String get seedExamsNotList;

  /// No description provided for @seedExamNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each practice exam must be an object.'**
  String get seedExamNotObject;

  /// No description provided for @seedExamQuestionsNotList.
  ///
  /// In en, this message translates to:
  /// **'Practice exam questions must be a list.'**
  String get seedExamQuestionsNotList;

  /// No description provided for @seedExamQuestionNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each practice exam question must be an object.'**
  String get seedExamQuestionNotObject;

  /// No description provided for @seedExamSubtopicNotObject.
  ///
  /// In en, this message translates to:
  /// **'Practice exam subtopic must be an object.'**
  String get seedExamSubtopicNotObject;

  /// No description provided for @seedTipsNotList.
  ///
  /// In en, this message translates to:
  /// **'tips must be a list.'**
  String get seedTipsNotList;

  /// No description provided for @seedTipNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each exam tip must be an object.'**
  String get seedTipNotObject;

  /// No description provided for @seedTopicsNotList.
  ///
  /// In en, this message translates to:
  /// **'topics must be a list.'**
  String get seedTopicsNotList;

  /// No description provided for @seedTopicNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each topic must be an object.'**
  String get seedTopicNotObject;

  /// No description provided for @seedSubtopicsNotList.
  ///
  /// In en, this message translates to:
  /// **'subtopics must be a list.'**
  String get seedSubtopicsNotList;

  /// No description provided for @seedSubtopicNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each subtopic must be an object.'**
  String get seedSubtopicNotObject;

  /// No description provided for @seedFlashcardsNotList.
  ///
  /// In en, this message translates to:
  /// **'flashcards must be a list.'**
  String get seedFlashcardsNotList;

  /// No description provided for @seedFlashcardNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each flashcard must be an object.'**
  String get seedFlashcardNotObject;

  /// No description provided for @seedNotesNotList.
  ///
  /// In en, this message translates to:
  /// **'studyNotes must be a list.'**
  String get seedNotesNotList;

  /// No description provided for @seedNoteNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each study note must be an object.'**
  String get seedNoteNotObject;

  /// No description provided for @seedQuizNotObject.
  ///
  /// In en, this message translates to:
  /// **'quiz must be an object.'**
  String get seedQuizNotObject;

  /// No description provided for @seedQuestionsNotList.
  ///
  /// In en, this message translates to:
  /// **'questions must be a list.'**
  String get seedQuestionsNotList;

  /// No description provided for @seedQuestionNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each question must be an object.'**
  String get seedQuestionNotObject;

  /// No description provided for @seedAnswersNotList.
  ///
  /// In en, this message translates to:
  /// **'answerOptions must be a list.'**
  String get seedAnswersNotList;

  /// No description provided for @seedAnswerNotObject.
  ///
  /// In en, this message translates to:
  /// **'Each answer option must be an object.'**
  String get seedAnswerNotObject;

  /// No description provided for @seedDifferentQuizAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Topic \"{name}\" already has a different quiz.'**
  String seedDifferentQuizAlreadyExists(String name);

  /// No description provided for @importStarterContent.
  ///
  /// In en, this message translates to:
  /// **'Import FIAE material (notes, flashcards, quizzes, AP1 exam simulations)'**
  String get importStarterContent;

  /// No description provided for @importStudyMaterial.
  ///
  /// In en, this message translates to:
  /// **'Import study material'**
  String get importStudyMaterial;

  /// No description provided for @legalNotice.
  ///
  /// In en, this message translates to:
  /// **'Legal notice (Impressum)'**
  String get legalNotice;

  /// No description provided for @privacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get privacyNotice;

  /// No description provided for @couldNotLoadLegalDocument.
  ///
  /// In en, this message translates to:
  /// **'The document could not be loaded.'**
  String get couldNotLoadLegalDocument;

  /// No description provided for @deleteAllContent.
  ///
  /// In en, this message translates to:
  /// **'Delete all study content'**
  String get deleteAllContent;

  /// No description provided for @deleteAllContentConfirm.
  ///
  /// In en, this message translates to:
  /// **'All notes, quizzes, flashcards, practice exams and progress on this device will be deleted. Your language, appearance and exported files will be kept. This cannot be undone.'**
  String get deleteAllContentConfirm;

  /// No description provided for @allContentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Study content and progress were deleted.'**
  String get allContentDeleted;

  /// No description provided for @couldNotDeleteAllContent.
  ///
  /// In en, this message translates to:
  /// **'Deletion did not finish. Some content may already have been deleted.'**
  String get couldNotDeleteAllContent;

  /// No description provided for @importAp2Exams.
  ///
  /// In en, this message translates to:
  /// **'Import AP2 exam simulations'**
  String get importAp2Exams;

  /// No description provided for @importWisoExams.
  ///
  /// In en, this message translates to:
  /// **'Import WiSo exam simulations'**
  String get importWisoExams;

  /// No description provided for @importFiaeRequired.
  ///
  /// In en, this message translates to:
  /// **'Import the AP1 pack first. It contains the required study topics.'**
  String get importFiaeRequired;

  /// No description provided for @seedConflictingQuizAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer \"{name}\" already exists with a different correctness value.'**
  String seedConflictingQuizAnswer(String name);

  /// No description provided for @seedConflictingExamAnswer.
  ///
  /// In en, this message translates to:
  /// **'Practice exam answer \"{name}\" already exists with a different correctness value.'**
  String seedConflictingExamAnswer(String name);

  /// No description provided for @seedUnknownExamSubject.
  ///
  /// In en, this message translates to:
  /// **'Unknown subject \"{name}\" in practice exam question.'**
  String seedUnknownExamSubject(String name);

  /// No description provided for @seedUnknownExamTopic.
  ///
  /// In en, this message translates to:
  /// **'Unknown topic \"{name}\" in practice exam question.'**
  String seedUnknownExamTopic(String name);

  /// No description provided for @seedUnknownExamSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Unknown subtopic \"{name}\" in practice exam question.'**
  String seedUnknownExamSubtopic(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
