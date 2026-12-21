// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get exportContent => 'Inhalte exportieren';

  @override
  String get exportContentReady => 'JSON-Datei bereit.';

  @override
  String get couldNotExportContent =>
      'Die Inhalte konnten nicht exportiert werden.';

  @override
  String couldNotExportContentDetails(String details) {
    return 'Die Inhalte konnten nicht exportiert werden: $details';
  }

  @override
  String get importQuizzesToGetStarted =>
      'Importiere eine JSON-Datei mit Quizzen, um mit dem Üben zu beginnen.';

  @override
  String get importFlashcardsToGetStarted =>
      'Importiere eine JSON-Datei mit Karteikarten, um mit dem Wiederholen zu beginnen.';

  @override
  String get appearance => 'Darstellung';

  @override
  String get systemAppearance => 'Geräteeinstellung verwenden';

  @override
  String get lightAppearance => 'Heller Modus';

  @override
  String get darkAppearance => 'Dunkler Modus';

  @override
  String get reviewStudyNotes => 'Notizen wiederholen';

  @override
  String get recommendedStudyNotes => 'Notizen zum Wiederholen';

  @override
  String get markStudyNotesReviewed => 'Als wiederholt markieren';

  @override
  String get minutesUnit => 'Minuten';

  @override
  String get lowAccuracy => 'Höchstens 50 % richtig';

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
  String get scheduledFlashcardReviews =>
      'Nur Karten mit fälliger Wiederholung';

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

  @override
  String get addAdviceAndRecommendationsForThisExam =>
      'Füge Tipps und Empfehlungen für diese Prüfung hinzu.';

  @override
  String get addAnswer => 'Antwort hinzufügen';

  @override
  String get addExamSection => 'Prüfungsbereich hinzufügen';

  @override
  String get addFlashcard => 'Karte hinzufügen';

  @override
  String get addNote => 'Notiz hinzufügen';

  @override
  String get addPracticeExam => 'Probeprüfung hinzufügen';

  @override
  String get addQuestion => 'Frage hinzufügen';

  @override
  String get addSubject => 'Fach hinzufügen';

  @override
  String get addSubtopic => 'Unterthema hinzufügen';

  @override
  String get addTip => 'Tipp hinzufügen';

  @override
  String get addTopic => 'Thema hinzufügen';

  @override
  String get again => 'Wiederholen';

  @override
  String get answerDeleted => 'Antwort gelöscht';

  @override
  String get answerSuccessfullyCreated => 'Antwort erstellt';

  @override
  String get answerSuccessfullyUpdated => 'Antwort aktualisiert';

  @override
  String get answerText => 'Antworttext';

  @override
  String get answer => 'Antwort';

  @override
  String get answers => 'Antworten';

  @override
  String get backToPracticeExams => 'Zurück zu den Probeprüfungen';

  @override
  String get backToQuiz => 'Zurück zum Quiz';

  @override
  String get back => 'Zurück';

  @override
  String get between50And80Accuracy => 'Zwischen 50 % und 80 % richtig';

  @override
  String get chooseASubtopic => 'Unterthema auswählen';

  @override
  String get chooseSubtopics => 'Unterthemen auswählen';

  @override
  String get clearAll => 'Auswahl aufheben';

  @override
  String get completeAPracticeExamToStartIdentifyingTopicsThatNeedMoreWork =>
      'Schließe eine Probeprüfung ab, um Themen mit Übungsbedarf zu erkennen.';

  @override
  String get completedExamAttemptsWillAppearHere =>
      'Hier erscheinen abgeschlossene Prüfungsversuche.';

  @override
  String get contentMarkdown => 'Inhalt (Markdown)';

  @override
  String get content => 'Inhalt';

  @override
  String get correctAnswer => 'Richtige Antwort';

  @override
  String get couldNotCreateAnswer =>
      'Die Antwort konnte nicht erstellt werden.';

  @override
  String get couldNotCreateExamSection =>
      'Der Prüfungsbereich konnte nicht erstellt werden.';

  @override
  String get couldNotCreatePracticeExam =>
      'Die Probeprüfung konnte nicht erstellt werden.';

  @override
  String get couldNotCreateQuestion =>
      'Die Frage konnte nicht erstellt werden.';

  @override
  String get couldNotCreateSubtopic =>
      'Das Unterthema konnte nicht erstellt werden.';

  @override
  String get couldNotCreateTip => 'Der Tipp konnte nicht erstellt werden.';

  @override
  String get couldNotDeleteAnswer =>
      'Die Antwort konnte nicht gelöscht werden.';

  @override
  String get couldNotDeleteExamSection =>
      'Der Prüfungsbereich konnte nicht gelöscht werden.';

  @override
  String get couldNotDeletePracticeExam =>
      'Die Probeprüfung konnte nicht gelöscht werden.';

  @override
  String get couldNotDeleteQuestion =>
      'Die Frage konnte nicht gelöscht werden.';

  @override
  String get couldNotDeleteTip => 'Der Tipp konnte nicht gelöscht werden.';

  @override
  String get couldNotLoadAnswers =>
      'Die Antworten konnten nicht geladen werden.';

  @override
  String get couldNotLoadExamSections =>
      'Die Prüfungsbereiche konnten nicht geladen werden.';

  @override
  String get couldNotLoadFlashcards =>
      'Die Karten konnten nicht geladen werden.';

  @override
  String get couldNotLoadPracticeExams =>
      'Die Probeprüfungen konnten nicht geladen werden.';

  @override
  String get couldNotLoadQuestions =>
      'Die Fragen konnten nicht geladen werden.';

  @override
  String get couldNotLoadQuizData =>
      'Die Quizdaten konnten nicht geladen werden.';

  @override
  String get couldNotLoadQuiz => 'Das Quiz konnte nicht geladen werden.';

  @override
  String get couldNotLoadStudyNotes =>
      'Die Lernnotizen konnten nicht geladen werden.';

  @override
  String get couldNotLoadSubjects => 'Die Fächer konnten nicht geladen werden.';

  @override
  String get couldNotLoadSubtopics =>
      'Die Unterthemen konnten nicht geladen werden.';

  @override
  String get couldNotLoadTheExamHistory =>
      'Der Prüfungsverlauf konnte nicht geladen werden.';

  @override
  String get couldNotLoadThePracticeExam =>
      'Die Probeprüfung konnte nicht geladen werden.';

  @override
  String get couldNotLoadTips => 'Die Tipps konnten nicht geladen werden.';

  @override
  String get couldNotLoadTopics => 'Die Themen konnten nicht geladen werden.';

  @override
  String get couldNotLoadWeakTopics =>
      'Die Themen mit Übungsbedarf konnten nicht geladen werden';

  @override
  String get couldNotLoadYourReviewQueue =>
      'Die Wiederholungsliste konnte nicht geladen werden.';

  @override
  String get couldNotReadSelectedFile =>
      'Die ausgewählte Datei konnte nicht gelesen werden.';

  @override
  String get couldNotSaveFlashcardProgress =>
      'Der Kartenfortschritt konnte nicht gespeichert werden.';

  @override
  String get couldNotSaveTheExamResult =>
      'Das Prüfungsergebnis konnte nicht gespeichert werden.';

  @override
  String get couldNotUpdateAnswer =>
      'Die Antwort konnte nicht aktualisiert werden.';

  @override
  String get couldNotUpdateExamSection =>
      'Der Prüfungsbereich konnte nicht aktualisiert werden.';

  @override
  String get couldNotUpdatePracticeExam =>
      'Die Probeprüfung konnte nicht aktualisiert werden.';

  @override
  String get couldNotUpdateQuestion =>
      'Die Frage konnte nicht aktualisiert werden.';

  @override
  String get couldNotUpdateTip => 'Der Tipp konnte nicht aktualisiert werden.';

  @override
  String get createACardForOneOfThisTopicSSubtopics =>
      'Erstelle eine Karte für eines der Unterthemen dieses Themas.';

  @override
  String get createAPracticeExamForThisSection =>
      'Erstelle eine Probeprüfung für diesen Bereich.';

  @override
  String get createASectionSuchAsAp1Ap2OrWiso =>
      'Erstelle einen Bereich, z. B. AP1, AP2 oder WISO.';

  @override
  String get createASubtopicFirst => 'Erstelle zuerst ein Unterthema.';

  @override
  String get createAnswerOptionsForThisQuestion =>
      'Erstelle Antwortoptionen für diese Frage.';

  @override
  String get createAnswer => 'Antwort erstellen';

  @override
  String get createExam => 'Prüfung erstellen';

  @override
  String get createQuestion => 'Frage erstellen';

  @override
  String get createQuiz => 'Quiz erstellen';

  @override
  String get createTheFirstQuestionForThisPracticeExam =>
      'Erstelle die erste Frage für diese Probeprüfung.';

  @override
  String get createYourFirstNoteForThisSubtopic =>
      'Erstelle deine erste Notiz für dieses Unterthema.';

  @override
  String get createYourFirstQuestionForThisQuiz =>
      'Erstelle deine erste Frage für dieses Quiz.';

  @override
  String get createYourFirstQuizForThisTopic =>
      'Erstelle dein erstes Quiz für dieses Thema.';

  @override
  String get createYourFirstSubject => 'Erstelle dein erstes Fach.';

  @override
  String get createYourFirstTopicForThisSubject =>
      'Erstelle dein erstes Thema für dieses Fach.';

  @override
  String get deleteAnswer => 'Antwort löschen?';

  @override
  String get deleteExamSection => 'Prüfungsbereich löschen?';

  @override
  String get deleteFlashcard => 'Karte löschen?';

  @override
  String get deleteNote => 'Notiz löschen?';

  @override
  String get deletePracticeExam => 'Probeprüfung löschen?';

  @override
  String get deleteQuestion => 'Frage löschen?';

  @override
  String get deleteSubject => 'Fach löschen?';

  @override
  String get deleteSubtopic => 'Unterthema löschen?';

  @override
  String get deleteTip => 'Tipp löschen?';

  @override
  String get deleteTopic => 'Thema löschen?';

  @override
  String get delete => 'Löschen';

  @override
  String get divideThisTopicIntoFocusedLearningSections =>
      'Unterteile dieses Thema in kleinere Lerneinheiten.';

  @override
  String get duration => 'Dauer';

  @override
  String get easy => 'Leicht';

  @override
  String get editFlashcard => 'Karte bearbeiten';

  @override
  String get editTip => 'Tipp bearbeiten';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get enterADurationGreaterThanZero =>
      'Gib eine Dauer größer als null ein.';

  @override
  String get enterAPercentageBetween1And100 =>
      'Gib einen Prozentsatz zwischen 1 und 100 ein.';

  @override
  String get enterAQuestionAndSelectASubtopic =>
      'Gib eine Frage ein und wähle ein Unterthema aus.';

  @override
  String get enterAQuestion => 'Gib eine Frage ein.';

  @override
  String get enterAnAnswer => 'Gib eine Antwort ein.';

  @override
  String get enterAnExamName => 'Gib einen Prüfungsnamen ein.';

  @override
  String get enterBothTheFrontAndBackOfTheCard =>
      'Fülle Vorder- und Rückseite der Karte aus.';

  @override
  String get examName => 'Prüfungsname';

  @override
  String get examSectionDeleted => 'Prüfungsbereich gelöscht';

  @override
  String get examSectionSuccessfullyCreated => 'Prüfungsbereich erstellt';

  @override
  String get examSectionSuccessfullyUpdated => 'Prüfungsbereich aktualisiert';

  @override
  String get examSectionsMessage => 'Prüfungsbereiche';

  @override
  String get excellentWork => 'Sehr gut gemacht!';

  @override
  String get explanationOptional => 'Erklärung (optional)';

  @override
  String get explanationAdded => 'Mit Erklärung';

  @override
  String get explanation => 'Erklärung';

  @override
  String get fewerThan3ClassifiedAnswers =>
      'Weniger als 3 zugeordnete Antworten';

  @override
  String get finishQuiz => 'Quiz beenden';

  @override
  String get finish => 'Beenden';

  @override
  String get flashcardActions => 'Kartenaktionen';

  @override
  String get flashcardDeleted => 'Karte gelöscht';

  @override
  String get flashcardLibrary => 'Karteikartenbibliothek';

  @override
  String get flashcardReview => 'Karteikarten wiederholen';

  @override
  String get flashcardSuccessfullyCreated => 'Karte erstellt';

  @override
  String get flashcardSuccessfullyUpdated => 'Karte aktualisiert';

  @override
  String get front => 'Vorderseite';

  @override
  String get goodProgress => 'Guter Fortschritt!';

  @override
  String get good => 'Gut';

  @override
  String get hard => 'Schwer';

  @override
  String get history => 'Verlauf';

  @override
  String get importJsonSeed => 'Lerninhalte importieren';

  @override
  String get importSeed => 'Inhalte importieren';

  @override
  String get inThisSession => 'In dieser Sitzung';

  @override
  String get invalidInput => 'Ungültige Eingabe';

  @override
  String get jsonSeed => 'JSON-Lerninhalte';

  @override
  String get keepPracticing => 'Übe weiter!';

  @override
  String get keepPracticingMessage => 'Übe weiter';

  @override
  String get loadingFlashcardsMessage => 'Karteikarten werden geladen …';

  @override
  String get loadingQuiz => 'Quiz wird geladen …';

  @override
  String get loadingTopics => 'Themen werden geladen …';

  @override
  String get manageQuestions => 'Fragen verwalten';

  @override
  String get markdownSupported => 'Markdown wird unterstützt';

  @override
  String get mastered => 'Sicher beherrscht';

  @override
  String get needAttention => 'Mit Übungsbedarf';

  @override
  String get needsAttention => 'Übungsbedarf';

  @override
  String get needsMoreData => 'Zu wenige Daten';

  @override
  String get newFlashcard => 'Neue Karte';

  @override
  String get nextCard => 'Nächste Karte';

  @override
  String get nextQuestion => 'Nächste Frage';

  @override
  String get next => 'Weiter';

  @override
  String get noAnswersYet => 'Noch keine Antworten vorhanden.';

  @override
  String get noAttemptsYet => 'Noch keine Versuche vorhanden.';

  @override
  String get noExamResultsYet => 'Noch keine Prüfungsergebnisse';

  @override
  String get noExamSectionsYet => 'Noch keine Prüfungsbereiche vorhanden.';

  @override
  String get noFlashcardsYet => 'Noch keine Karteikarten vorhanden.';

  @override
  String get noPracticeExamsYet => 'Noch keine Probeprüfungen vorhanden.';

  @override
  String get noQuestionsFoundForThisQuiz =>
      'Für dieses Quiz wurden keine Fragen gefunden.';

  @override
  String get noQuestionsFound => 'Keine Fragen gefunden.';

  @override
  String get noQuestionsYet => 'Noch keine Fragen vorhanden.';

  @override
  String get noQuizYet => 'Noch kein Quiz vorhanden.';

  @override
  String get noSubjectsAvailable => 'Keine Fächer verfügbar.';

  @override
  String get noSubjectsYet => 'Noch keine Fächer vorhanden.';

  @override
  String get noSubtopic => 'Ohne Unterthema';

  @override
  String get noSubtopicsYet => 'Noch keine Unterthemen vorhanden.';

  @override
  String get noTimeLimit => 'Kein Zeitlimit';

  @override
  String get noTipsYet => 'Noch keine Tipps vorhanden.';

  @override
  String get noTopicsYet => 'Noch keine Themen vorhanden.';

  @override
  String get noWeakTopicsDetected => 'Keine Themen mit Übungsbedarf erkannt';

  @override
  String get noteDeleted => 'Notiz gelöscht';

  @override
  String get noteSuccessfullyCreated => 'Notiz erstellt';

  @override
  String get noteSuccessfullyUpdated => 'Notiz aktualisiert';

  @override
  String get notes => 'Notizen';

  @override
  String get okay => 'OK';

  @override
  String get optionalMarkdownSupported => 'Optional, Markdown wird unterstützt';

  @override
  String get optional => 'Optional';

  @override
  String get passingPercentage => 'Bestehensgrenze in Prozent';

  @override
  String get pasteAJsonSeedBeforeImporting =>
      'Füge vor dem Import JSON-Inhalte ein.';

  @override
  String get performanceOverview => 'Leistungsübersicht';

  @override
  String get pleaseEnterAValidSubtopicName =>
      'Gib einen gültigen Namen für das Unterthema ein.';

  @override
  String get pleaseEnterAnAnswerText => 'Gib einen Antworttext ein.';

  @override
  String get pleaseMakeSureAValidNameAndContentWereEntered =>
      'Gib einen gültigen Namen und Inhalt ein.';

  @override
  String get pleaseMakeSureAValidNameWasEntered =>
      'Gib einen gültigen Namen ein.';

  @override
  String get practiceExamDeleted => 'Probeprüfung gelöscht';

  @override
  String get practiceExamPassed => 'Probeprüfung bestanden';

  @override
  String get practiceExamSuccessfullyCreated => 'Probeprüfung erstellt';

  @override
  String get practiceExamSuccessfullyUpdated => 'Probeprüfung aktualisiert';

  @override
  String get practiceExams => 'Probeprüfungen';

  @override
  String get preparingImport => 'Import wird vorbereitet';

  @override
  String get previousCard => 'Vorherige Karte';

  @override
  String get previous => 'Zurück';

  @override
  String get questionDeleted => 'Frage gelöscht';

  @override
  String get questionSuccessfullyCreated => 'Frage erstellt';

  @override
  String get questionSuccessfullyUpdated => 'Frage aktualisiert';

  @override
  String get question => 'Frage';

  @override
  String get questions => 'Fragen';

  @override
  String get quizLibrary => 'Quizbibliothek';

  @override
  String get quizSuccessfullyCreated => 'Quiz erstellt';

  @override
  String get quiz => 'Quiz';

  @override
  String get resultsAreGroupedByTheSubtopicAssignedToEachExamQuestion =>
      'Die Ergebnisse werden nach den Unterthemen der Prüfungsfragen gruppiert.';

  @override
  String get retryPracticeExam => 'Probeprüfung wiederholen';

  @override
  String get retryQuiz => 'Quiz wiederholen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get reviewAll => 'Alle wiederholen';

  @override
  String get reviewComplete => 'Wiederholung abgeschlossen';

  @override
  String get reviewQueue => 'Wiederholungsliste';

  @override
  String get saveAnswer => 'Antwort speichern';

  @override
  String get saveNote => 'Notiz speichern';

  @override
  String get saveQuestion => 'Frage speichern';

  @override
  String get saveSection => 'Bereich speichern';

  @override
  String get saveSubject => 'Fach speichern';

  @override
  String get saveSubtopic => 'Unterthema speichern';

  @override
  String get saveTip => 'Tipp speichern';

  @override
  String get saveTopic => 'Thema speichern';

  @override
  String get save => 'Speichern';

  @override
  String get saving => 'Wird gespeichert …';

  @override
  String get savingMessage => 'Wird gespeichert';

  @override
  String get sectionName => 'Name des Bereichs';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get selectOneForFocusedPracticeOrSeveralForAMixedQuiz =>
      'Wähle ein Unterthema zum gezielten Üben oder mehrere für ein gemischtes Quiz.';

  @override
  String get selectedJsonFileIsEmpty => 'Die ausgewählte JSON-Datei ist leer.';

  @override
  String get showAnswer => 'Antwort anzeigen';

  @override
  String get showFront => 'Vorderseite anzeigen';

  @override
  String get startPracticeExam => 'Probeprüfung starten';

  @override
  String get startQuiz => 'Quiz starten';

  @override
  String get startReview => 'Wiederholung starten';

  @override
  String get stillLearning => 'Wird noch gelernt';

  @override
  String get studyNote => 'Lernnotiz';

  @override
  String get subjectDeleted => 'Fach gelöscht';

  @override
  String get subjectName => 'Name des Fachs';

  @override
  String get subjectSuccessfullyCreated => 'Fach erstellt';

  @override
  String get subjectSuccessfullyUpdated => 'Fach aktualisiert';

  @override
  String get subjects => 'Fächer';

  @override
  String get subtopicDeleted => 'Unterthema gelöscht';

  @override
  String get subtopicName => 'Name des Unterthemas';

  @override
  String get subtopicSuccessfullyCreated => 'Unterthema erstellt';

  @override
  String get subtopicSuccessfullyUpdated => 'Unterthema aktualisiert';

  @override
  String get subtopic => 'Unterthema';

  @override
  String get subtopics => 'Unterthemen';

  @override
  String get theCardAndItsReviewProgressWillBeDeletedPermanently =>
      'Die Karte und ihr Lernfortschritt werden endgültig gelöscht.';

  @override
  String get theSavedExamResultsCouldNotBeEvaluated =>
      'Die gespeicherten Prüfungsergebnisse konnten nicht ausgewertet werden.';

  @override
  String get thereAreNoFlashcardsReadyForReview =>
      'Es stehen keine Karteikarten zur Wiederholung an.';

  @override
  String
  get thereIsNotEnoughEvidenceOfAWeakAreaYetCompleteMoreExamsToKeepTheReportUseful =>
      'Es fehlen noch Daten, um Themen mit Übungsbedarf zu erkennen. Schließe weitere Prüfungen ab.';

  @override
  String get thisAnswerOptionWillBeDeleted =>
      'Diese Antwortoption wird gelöscht.';

  @override
  String get thisWillAlsoDeleteAllAnswerOptionsForThisQuestion =>
      'Alle Antwortoptionen zu dieser Frage werden ebenfalls gelöscht.';

  @override
  String get thisWillAlsoDeleteItsAnswerOptions =>
      'Die zugehörigen Antwortoptionen werden ebenfalls gelöscht.';

  @override
  String get thisWillAlsoDeleteItsNotesQuizQuestionsAndAnswers =>
      'Die zugehörigen Notizen, das Quiz sowie Fragen und Antworten werden ebenfalls gelöscht.';

  @override
  String get thisWillAlsoDeleteItsTopicsNotesQuizzesQuestionsAndAnswers =>
      'Die zugehörigen Themen, Notizen, Quizze, Fragen und Antworten werden ebenfalls gelöscht.';

  @override
  String
  get thisWillDeleteItsNotesAndStudyModeQuestionsPracticeExamQuestionsWillBeKeptWithoutASubtopic =>
      'Die zugehörigen Notizen und Lernfragen werden gelöscht. Fragen aus Probeprüfungen bleiben ohne Unterthema erhalten.';

  @override
  String get tipDeleted => 'Tipp gelöscht';

  @override
  String get tipSuccessfullyCreated => 'Tipp erstellt';

  @override
  String get tipSuccessfullyUpdated => 'Tipp aktualisiert';

  @override
  String get tip => 'Tipp';

  @override
  String get tipsRecommendations => 'Tipps und Empfehlungen';

  @override
  String get tips => 'Tipps';

  @override
  String get title => 'Titel';

  @override
  String get topicDeleted => 'Thema gelöscht';

  @override
  String get topicName => 'Name des Themas';

  @override
  String get topicSuccessfullyCreated => 'Thema erstellt';

  @override
  String get topicSuccessfullyUpdated => 'Thema aktualisiert';

  @override
  String get topics => 'Themen';

  @override
  String get tryLoadingTheFlashcardsAgain =>
      'Versuche, die Karteikarten erneut zu laden.';

  @override
  String get validatingSeed => 'Inhalte werden geprüft';

  @override
  String get youAreUpToDate => 'Du bist auf dem neuesten Stand.';

  @override
  String cardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karten',
      one: '1 Karte',
    );
    return '$_temp0';
  }

  @override
  String accuracyAndAnswers(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Antworten',
      one: '1 Antwort',
    );
    return '$accuracy % · $_temp0';
  }

  @override
  String correctOutOfTotal(int correct, int total) {
    return '$correct/$total richtig';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String unclassifiedAnswers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Antworten wurden nicht berücksichtigt, weil ihre Fragen kein gültiges Unterthema haben.',
      one:
          '1 Antwort wurde nicht berücksichtigt, weil die Frage kein gültiges Unterthema hat.',
    );
    return '$_temp0';
  }

  @override
  String topicCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Themen',
      one: '1 Thema',
    );
    return '$_temp0';
  }

  @override
  String examScoreSummary(int correct, int incorrect, int requiredPercentage) {
    return '$correct richtig | $incorrect falsch | Erforderlich: $requiredPercentage %';
  }

  @override
  String flashcardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karteikarten',
      one: '1 Karteikarte',
    );
    return '$_temp0';
  }

  @override
  String cardPosition(int index, int total) {
    return 'Karte $index von $total';
  }

  @override
  String couldNotImportSeedDetails(String details) {
    return 'Die Inhalte konnten nicht importiert werden: $details';
  }

  @override
  String deleteNamedExamSection(String name) {
    return '„$name“ löschen? Die zugehörigen Probeprüfungen und Ergebnisse werden ebenfalls gelöscht.';
  }

  @override
  String deleteNamedItem(String name) {
    return 'Möchtest du „$name“ löschen?';
  }

  @override
  String deleteNamedPracticeExam(String name) {
    return 'Möchtest du „$name“ löschen? Die zugehörigen Fragen und Ergebnisse werden ebenfalls gelöscht.';
  }

  @override
  String importComplete(int created, int skipped) {
    return 'Import abgeschlossen: $created neu, $skipped bereits vorhanden.';
  }

  @override
  String passingAndDuration(int percentage, String duration) {
    return 'Bestehensgrenze: $percentage % | $duration';
  }

  @override
  String questionPosition(int index, int total) {
    return 'Frage $index von $total';
  }

  @override
  String questionNumber(int index) {
    return 'Frage $index';
  }

  @override
  String reviewedFlashcards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hast $count Karteikarten wiederholt.',
      one: 'Du hast 1 Karteikarte wiederholt.',
    );
    return '$_temp0';
  }

  @override
  String get examNeedsQuestion =>
      'Füge vor dem Start der Probeprüfung mindestens eine Frage hinzu.';

  @override
  String examNeedsAnswerOptions(int count) {
    return 'Jede Frage benötigt mindestens $count Antwortoptionen.';
  }

  @override
  String get examNeedsOneCorrect =>
      'Jede Frage benötigt genau eine richtige Antwort.';

  @override
  String get quizNeedsQuestion =>
      'Füge vor dem Start des Quiz mindestens eine Frage hinzu.';

  @override
  String get selectedSubtopicsNeedQuestions =>
      'Die ausgewählten Unterthemen enthalten keine Fragen.';

  @override
  String get questionNeedsAnswer =>
      'Jede Frage benötigt mindestens eine Antwort.';

  @override
  String get questionNeedsCorrectAnswer =>
      'Jede Frage benötigt eine richtige Antwort.';

  @override
  String get onlyOneCorrectAnswer =>
      'Eine Frage darf nur eine richtige Antwort haben.';

  @override
  String get maximumQuizAnswers =>
      'Eine Frage darf höchstens 4 Antworten haben.';

  @override
  String importProgress(String step, int processed, int total) {
    return '$step ($processed/$total)';
  }

  @override
  String importingNamedItem(String kind, String name) {
    return '$kind: $name';
  }

  @override
  String get subject => 'Fach';

  @override
  String get topic => 'Thema';

  @override
  String get flashcard => 'Karteikarte';

  @override
  String get quizQuestion => 'Quizfrage';

  @override
  String get quizAnswer => 'Quizantwort';

  @override
  String get examSection => 'Prüfungsbereich';

  @override
  String get examTip => 'Prüfungstipp';

  @override
  String get practiceExam => 'Probeprüfung';

  @override
  String get practiceExamQuestion => 'Probeprüfungsfrage';

  @override
  String get practiceExamAnswer => 'Probeprüfungsantwort';

  @override
  String get seedMalformedJson => 'Die Datei enthält kein gültiges JSON.';

  @override
  String get seedInvalidField =>
      'Die Datei enthält einen ungültigen Wert oder ein Pflichtfeld fehlt.';

  @override
  String get seedUnsupportedVersion => 'Nicht unterstützte Importversion.';

  @override
  String get seedEmptySeed =>
      'Die Datei muss Fächer oder Prüfungsbereiche enthalten.';

  @override
  String seedDuplicateSubject(String name) {
    return 'Das Fach „$name“ ist doppelt vorhanden.';
  }

  @override
  String seedDuplicateSection(String name) {
    return 'Der Prüfungsbereich „$name“ ist doppelt vorhanden.';
  }

  @override
  String get seedEmptySectionName =>
      'Der Name des Prüfungsbereichs darf nicht leer sein.';

  @override
  String seedDuplicateTip(String name, String parent) {
    return 'Der Tipp „$name“ ist im Prüfungsbereich „$parent“ doppelt vorhanden.';
  }

  @override
  String seedDuplicatePracticeExam(String name, String parent) {
    return 'Die Probeprüfung „$name“ ist im Prüfungsbereich „$parent“ doppelt vorhanden.';
  }

  @override
  String seedEmptyTipName(String name) {
    return 'Im Prüfungsbereich „$name“ fehlt der Name eines Tipps.';
  }

  @override
  String seedEmptyTipContent(String name) {
    return 'Der Tipp „$name“ darf keinen leeren Inhalt haben.';
  }

  @override
  String seedEmptyExamName(String name) {
    return 'Im Prüfungsbereich „$name“ fehlt der Name einer Probeprüfung.';
  }

  @override
  String seedInvalidPassingPercentage(String name) {
    return 'Die Bestehensgrenze für „$name“ muss zwischen 0 und 100 liegen.';
  }

  @override
  String seedInvalidDuration(String name) {
    return 'Die Dauer von „$name“ muss größer als null sein.';
  }

  @override
  String seedExamWithoutQuestions(String name) {
    return 'Die Probeprüfung „$name“ muss mindestens eine Frage enthalten.';
  }

  @override
  String seedDuplicateExamQuestion(String name) {
    return 'Die Probeprüfung „$name“ enthält eine doppelte Frage.';
  }

  @override
  String seedEmptyExamQuestion(String name) {
    return 'Eine Frage in der Probeprüfung „$name“ hat keinen Text.';
  }

  @override
  String seedEmptyExamExplanation(String name) {
    return 'In der Probeprüfung „$name“ fehlt der Text einer Erklärung.';
  }

  @override
  String get seedEmptyExamSubtopicReference =>
      'Unterthemenverweise einer Probeprüfung dürfen keine leeren Namen enthalten.';

  @override
  String seedTooFewExamAnswers(String name) {
    return 'Jede Frage in „$name“ benötigt mindestens 3 Antwortoptionen.';
  }

  @override
  String seedDuplicateExamAnswer(String name, String parent) {
    return 'Die Probeprüfung „$name“ enthält die doppelte Antwort „$parent“.';
  }

  @override
  String seedInvalidExamCorrectAnswers(String name) {
    return 'Jede Frage in „$name“ muss genau eine richtige Antwort haben.';
  }

  @override
  String seedEmptyExamAnswer(String name) {
    return 'Eine Antwort in der Probeprüfung „$name“ hat keinen Text.';
  }

  @override
  String get seedEmptySubjectName => 'Der Name des Fachs darf nicht leer sein.';

  @override
  String seedSubjectWithoutTopics(String name) {
    return 'Das Fach „$name“ muss mindestens ein Thema enthalten.';
  }

  @override
  String seedDuplicateTopic(String name, String parent) {
    return 'Das Thema „$name“ ist im Fach „$parent“ doppelt vorhanden.';
  }

  @override
  String seedEmptyTopicName(String name) {
    return 'Im Fach „$name“ fehlt der Name eines Themas.';
  }

  @override
  String seedTopicWithoutSubtopics(String name) {
    return 'Das Thema „$name“ muss mindestens ein Unterthema enthalten.';
  }

  @override
  String seedEmptySubtopicName(String name) {
    return 'Im Thema „$name“ fehlt der Name eines Unterthemas.';
  }

  @override
  String seedDuplicateSubtopic(String name, String parent) {
    return 'Das Unterthema „$name“ ist im Thema „$parent“ doppelt vorhanden.';
  }

  @override
  String seedDuplicateNote(String name, String parent) {
    return 'Die Notiz „$name“ ist im Unterthema „$parent“ doppelt vorhanden.';
  }

  @override
  String seedDuplicateFlashcard(String name, String parent) {
    return 'Die Karte „$name“ ist im Unterthema „$parent“ doppelt vorhanden.';
  }

  @override
  String seedEmptyFlashcard(String name) {
    return 'Die Karten im Unterthema „$name“ benötigen Text auf beiden Seiten.';
  }

  @override
  String seedEmptyNoteName(String name) {
    return 'Im Unterthema „$name“ fehlt der Name einer Notiz.';
  }

  @override
  String seedEmptyNoteContent(String name) {
    return 'Die Notiz „$name“ darf keinen leeren Inhalt haben.';
  }

  @override
  String seedEmptyQuizName(String name) {
    return 'Im Thema „$name“ fehlt der Name des Quiz.';
  }

  @override
  String seedQuizWithoutQuestions(String name) {
    return 'Das Quiz „$name“ muss mindestens eine Frage enthalten.';
  }

  @override
  String seedDuplicateQuizQuestion(String name) {
    return 'Das Quiz „$name“ enthält eine doppelte Frage.';
  }

  @override
  String seedMissingQuestionSubtopic(String name) {
    return 'Jede Frage im Thema „$name“ muss ein Unterthema angeben.';
  }

  @override
  String seedUnknownQuestionSubtopic(String name, String parent) {
    return 'Eine Frage verweist auf das unbekannte Unterthema „$name“ im Thema „$parent“.';
  }

  @override
  String seedEmptyQuizQuestion(String name) {
    return 'Eine Frage im Quiz „$name“ hat keinen Text.';
  }

  @override
  String seedEmptyQuizExplanation(String name) {
    return 'Im Quiz „$name“ fehlt der Text einer Erklärung.';
  }

  @override
  String seedQuizQuestionWithoutAnswers(String name) {
    return 'Jede Frage im Quiz „$name“ benötigt mindestens eine Antwort.';
  }

  @override
  String seedQuizQuestionWithoutCorrectAnswer(String name) {
    return 'Jede Frage im Quiz „$name“ benötigt eine richtige Antwort.';
  }

  @override
  String seedQuizQuestionWithExtraCorrectAnswers(String name) {
    return 'Jede Frage im Quiz „$name“ darf nur eine richtige Antwort haben.';
  }

  @override
  String seedEmptyQuizAnswer(String name) {
    return 'Eine Antwort im Quiz „$name“ hat keinen Text.';
  }

  @override
  String seedDuplicateQuizAnswer(String name, String parent) {
    return 'Das Quiz „$name“ enthält die doppelte Antwort „$parent“.';
  }

  @override
  String get seedNotJsonObject => 'Die JSON-Inhalte müssen ein Objekt sein.';

  @override
  String get seedSubjectsNotList => '„subjects“ muss eine Liste sein.';

  @override
  String get seedSubjectNotObject => 'Jedes Fach muss ein Objekt sein.';

  @override
  String get seedSectionsNotList => '„examSections“ muss eine Liste sein.';

  @override
  String get seedSectionNotObject =>
      'Jeder Prüfungsbereich muss ein Objekt sein.';

  @override
  String get seedExamsNotList => '„practiceExams“ muss eine Liste sein.';

  @override
  String get seedExamNotObject => 'Jede Probeprüfung muss ein Objekt sein.';

  @override
  String get seedExamQuestionsNotList =>
      'Die Fragen der Probeprüfung müssen eine Liste sein.';

  @override
  String get seedExamQuestionNotObject =>
      'Jede Frage der Probeprüfung muss ein Objekt sein.';

  @override
  String get seedExamSubtopicNotObject =>
      'Der Unterthemenverweis einer Probeprüfung muss ein Objekt sein.';

  @override
  String get seedTipsNotList => '„tips“ muss eine Liste sein.';

  @override
  String get seedTipNotObject => 'Jeder Tipp muss ein Objekt sein.';

  @override
  String get seedTopicsNotList => '„topics“ muss eine Liste sein.';

  @override
  String get seedTopicNotObject => 'Jedes Thema muss ein Objekt sein.';

  @override
  String get seedSubtopicsNotList => '„subtopics“ muss eine Liste sein.';

  @override
  String get seedSubtopicNotObject => 'Jedes Unterthema muss ein Objekt sein.';

  @override
  String get seedFlashcardsNotList => '„flashcards“ muss eine Liste sein.';

  @override
  String get seedFlashcardNotObject => 'Jede Karteikarte muss ein Objekt sein.';

  @override
  String get seedNotesNotList => '„studyNotes“ muss eine Liste sein.';

  @override
  String get seedNoteNotObject => 'Jede Lernnotiz muss ein Objekt sein.';

  @override
  String get seedQuizNotObject => '„quiz“ muss ein Objekt sein.';

  @override
  String get seedQuestionsNotList => '„questions“ muss eine Liste sein.';

  @override
  String get seedQuestionNotObject => 'Jede Frage muss ein Objekt sein.';

  @override
  String get seedAnswersNotList => '„answerOptions“ muss eine Liste sein.';

  @override
  String get seedAnswerNotObject => 'Jede Antwortoption muss ein Objekt sein.';

  @override
  String seedDifferentQuizAlreadyExists(String name) {
    return 'Das Thema „$name“ hat bereits ein anderes Quiz.';
  }

  @override
  String get importStarterContent =>
      'FIAE-Lernmaterial importieren (Notizen, Karteikarten, Quizze, AP1-Prüfungssimulationen)';

  @override
  String get importStudyMaterial => 'Lernmaterial importieren';

  @override
  String get legalNotice => 'Impressum';

  @override
  String get privacyNotice => 'Datenschutzerklärung';

  @override
  String get couldNotLoadLegalDocument =>
      'Das Dokument konnte nicht geladen werden.';

  @override
  String get deleteAllContent => 'Alle Lerninhalte löschen';

  @override
  String get deleteAllContentConfirm =>
      'Alle Lerninhalte und Lernfortschritte werden auf diesem Gerät gelöscht. Sprache, Darstellung und exportierte Dateien bleiben erhalten. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get allContentDeleted =>
      'Lerninhalte und Lernfortschritte wurden gelöscht.';

  @override
  String get couldNotDeleteAllContent =>
      'Der Löschvorgang wurde nicht abgeschlossen. Ein Teil der Daten wurde möglicherweise bereits gelöscht.';

  @override
  String get importAp2Exams => 'AP2-Prüfungssimulationen importieren';

  @override
  String get importWisoExams => 'WiSo-Prüfungssimulationen importieren';

  @override
  String get importFiaeRequired =>
      'Importiere zuerst das AP1-Paket. Es enthält die benötigten Lernthemen.';

  @override
  String seedConflictingQuizAnswer(String name) {
    return 'Die Antwort „$name“ ist bereits anders als richtig oder falsch markiert.';
  }

  @override
  String seedConflictingExamAnswer(String name) {
    return 'Die Antwort „$name“ der Probeprüfung ist bereits anders als richtig oder falsch markiert.';
  }

  @override
  String seedUnknownExamSubject(String name) {
    return 'Eine Frage der Probeprüfung verweist auf das unbekannte Fach „$name“.';
  }

  @override
  String seedUnknownExamTopic(String name) {
    return 'Eine Frage der Probeprüfung verweist auf das unbekannte Thema „$name“.';
  }

  @override
  String seedUnknownExamSubtopic(String name) {
    return 'Eine Frage der Probeprüfung verweist auf das unbekannte Unterthema „$name“.';
  }
}
