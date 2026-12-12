// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'StudyFlow';

  @override
  String get tagline => 'Lernen. Organisieren. Erinnern.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get language => 'Sprache';

  @override
  String get systemLanguage => 'Gerätesprache verwenden';

  @override
  String get english => 'Englisch';

  @override
  String get german => 'Deutsch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get study => 'Lernen';

  @override
  String get studyMode => 'Lernmodus';

  @override
  String get studyModeSubtitle =>
      'Wissen organisieren und kontinuierlich lernen.';

  @override
  String get quizzes => 'Quizze';

  @override
  String get quizzesSubtitle =>
      'Ein Thema in wenigen konzentrierten Minuten üben.';

  @override
  String get cards => 'Karten';

  @override
  String get flashcards => 'Karteikarten';

  @override
  String get flashcardsSubtitle =>
      'Fällige Inhalte wiederholen und das Gedächtnis stärken.';

  @override
  String get exams => 'Prüfungen';

  @override
  String get examMode => 'Prüfungsmodus';

  @override
  String get examModeSubtitle =>
      'Prüfungen simulieren und Ergebnisse verstehen.';

  @override
  String get importJsonFile => 'JSON-Datei importieren';

  @override
  String get openStudyLibrary => 'Lernbibliothek öffnen';

  @override
  String get openQuizLibrary => 'Quizbibliothek öffnen';

  @override
  String get openFlashcardLibrary => 'Karteikartenbibliothek öffnen';

  @override
  String get openExamLibrary => 'Prüfungsbibliothek öffnen';

  @override
  String get notesOfTheDay => 'Notizen des Tages';

  @override
  String get noStudyNotesYet => 'Noch keine Lernnotizen vorhanden.';

  @override
  String get unknownSubtopic => 'Unbekanntes Unterthema';

  @override
  String get loadingSubtopic => 'Unterthema wird geladen...';

  @override
  String get couldNotLoadNotes => 'Notizen konnten nicht geladen werden.';

  @override
  String get quizzesOfTheDay => 'Quizze des Tages';

  @override
  String get loadingQuizzes => 'Quizze werden geladen';

  @override
  String get preparingTodaySelection => 'Heutige Auswahl wird vorbereitet';

  @override
  String get noQuizzesAvailable => 'Keine Quizze verfügbar';

  @override
  String get tryAnotherSubjectSelection => 'Wähle andere Fächer aus';

  @override
  String get unknownTopic => 'Unbekanntes Thema';

  @override
  String get quizSubjects => 'Quizfächer';

  @override
  String get allSubjects => 'Alle Fächer';

  @override
  String selectedSubjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fächer ausgewählt',
      one: '1 Fach ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get chooseTodayQuizzes => 'Wähle die Fächer für die heutigen Quizze';

  @override
  String get cardsOfTheDay => 'Karten des Tages';

  @override
  String get loadingFlashcards => 'Karteikarten werden geladen';

  @override
  String get noFlashcardsAvailable => 'Keine Karteikarten verfügbar';

  @override
  String cardOfToday(int index, int total) {
    return 'Karte $index von $total für heute';
  }

  @override
  String get readyToReview => 'Bereit zur Wiederholung';

  @override
  String get loadingReviewQueue => 'Wiederholungen werden geladen';

  @override
  String cardsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karten bereit',
      one: '1 Karte bereit',
    );
    return '$_temp0';
  }

  @override
  String get scheduledAndNewCards => 'Geplante und neue Karten';

  @override
  String get cardSubjects => 'Karteikartenfächer';

  @override
  String get chooseTodayCards => 'Wähle die Fächer für die heutigen Karten';

  @override
  String get recentActivity => 'Letzte Aktivität';

  @override
  String get examHistory => 'Prüfungsverlauf';

  @override
  String get latestAttemptsHere => 'Deine letzten Versuche erscheinen hier';

  @override
  String get weakTopics => 'Schwache Themen';

  @override
  String get areasNeedPractice => 'Bereiche, die mehr Übung benötigen';

  @override
  String get examOfTheDay => 'Prüfung des Tages';

  @override
  String get loadingPracticeExams => 'Übungsprüfungen werden geladen';

  @override
  String get preparingTodayExam => 'Heutige Prüfung wird vorbereitet';

  @override
  String get rotatingExamPlaceholder =>
      'Hier erscheint eine wechselnde Übungsprüfung';

  @override
  String passPercentage(int percentage) {
    return '$percentage% zum Bestehen';
  }

  @override
  String durationAndPass(int minutes, int percentage) {
    return '$minutes Min. · $percentage% zum Bestehen';
  }

  @override
  String get yourExams => 'Deine Prüfungen';

  @override
  String get loadingExamSections => 'Prüfungsbereiche werden geladen';

  @override
  String examSections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bereiche',
      one: '1 Bereich',
    );
    return '$_temp0';
  }

  @override
  String get practiceExamsTipsHistory => 'Übungsprüfungen, Tipps und Verlauf';

  @override
  String get couldNotStartExam =>
      'Die Übungsprüfung konnte nicht gestartet werden.';

  @override
  String get chooseSubjects => 'Fächer auswählen';

  @override
  String get useAll => 'Alle verwenden';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get apply => 'Übernehmen';
}
