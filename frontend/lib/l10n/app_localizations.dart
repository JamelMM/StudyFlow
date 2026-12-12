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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
  ];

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

  /// No description provided for @scheduledAndNewCards.
  ///
  /// In en, this message translates to:
  /// **'Scheduled and new cards'**
  String get scheduledAndNewCards;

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
