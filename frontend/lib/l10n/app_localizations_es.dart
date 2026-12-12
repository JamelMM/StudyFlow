// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'StudyFlow';

  @override
  String get tagline => 'Aprende. Organiza. Recuerda.';

  @override
  String get settings => 'Ajustes';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Usar idioma del dispositivo';

  @override
  String get english => 'Inglés';

  @override
  String get german => 'Alemán';

  @override
  String get spanish => 'Español';

  @override
  String get study => 'Estudio';

  @override
  String get studyMode => 'Modo de estudio';

  @override
  String get studyModeSubtitle =>
      'Organiza el conocimiento y continúa aprendiendo.';

  @override
  String get quizzes => 'Cuestionarios';

  @override
  String get quizzesSubtitle =>
      'Practica un tema durante unos minutos de concentración.';

  @override
  String get cards => 'Tarjetas';

  @override
  String get flashcards => 'Tarjetas de memoria';

  @override
  String get flashcardsSubtitle =>
      'Repasa lo que corresponda y refuerza tu memoria.';

  @override
  String get exams => 'Exámenes';

  @override
  String get examMode => 'Modo examen';

  @override
  String get examModeSubtitle => 'Simula exámenes y comprende tus resultados.';

  @override
  String get importJsonFile => 'Importar archivo JSON';

  @override
  String get openStudyLibrary => 'Abrir biblioteca de estudio';

  @override
  String get openQuizLibrary => 'Abrir biblioteca de cuestionarios';

  @override
  String get openFlashcardLibrary => 'Abrir biblioteca de tarjetas';

  @override
  String get openExamLibrary => 'Abrir biblioteca de exámenes';

  @override
  String get notesOfTheDay => 'Notas del día';

  @override
  String get noStudyNotesYet => 'Todavía no hay notas de estudio.';

  @override
  String get unknownSubtopic => 'Subtema desconocido';

  @override
  String get loadingSubtopic => 'Cargando subtema...';

  @override
  String get couldNotLoadNotes => 'No se pudieron cargar las notas.';

  @override
  String get quizzesOfTheDay => 'Cuestionarios del día';

  @override
  String get loadingQuizzes => 'Cargando cuestionarios';

  @override
  String get preparingTodaySelection => 'Preparando la selección de hoy';

  @override
  String get noQuizzesAvailable => 'No hay cuestionarios disponibles';

  @override
  String get tryAnotherSubjectSelection =>
      'Prueba otra selección de asignaturas';

  @override
  String get unknownTopic => 'Tema desconocido';

  @override
  String get quizSubjects => 'Asignaturas de cuestionarios';

  @override
  String get allSubjects => 'Todas las asignaturas';

  @override
  String selectedSubjects(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count asignaturas seleccionadas',
      one: '1 asignatura seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get chooseTodayQuizzes =>
      'Elige qué aparece en los cuestionarios de hoy';

  @override
  String get cardsOfTheDay => 'Tarjetas del día';

  @override
  String get loadingFlashcards => 'Cargando tarjetas';

  @override
  String get noFlashcardsAvailable => 'No hay tarjetas disponibles';

  @override
  String cardOfToday(int index, int total) {
    return 'Tarjeta $index de $total para hoy';
  }

  @override
  String get readyToReview => 'Listas para repasar';

  @override
  String get loadingReviewQueue => 'Cargando cola de repaso';

  @override
  String cardsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas listas',
      one: '1 tarjeta lista',
    );
    return '$_temp0';
  }

  @override
  String get scheduledAndNewCards => 'Tarjetas programadas y nuevas';

  @override
  String get cardSubjects => 'Asignaturas de tarjetas';

  @override
  String get chooseTodayCards => 'Elige qué aparece en las tarjetas de hoy';

  @override
  String get recentActivity => 'Actividad reciente';

  @override
  String get examHistory => 'Historial de exámenes';

  @override
  String get latestAttemptsHere => 'Tus últimos intentos aparecerán aquí';

  @override
  String get weakTopics => 'Temas débiles';

  @override
  String get areasNeedPractice => 'Áreas que necesitan más práctica';

  @override
  String get examOfTheDay => 'Examen del día';

  @override
  String get loadingPracticeExams => 'Cargando exámenes de práctica';

  @override
  String get preparingTodayExam => 'Preparando el examen de hoy';

  @override
  String get rotatingExamPlaceholder =>
      'Aquí aparecerá un examen de práctica rotatorio';

  @override
  String passPercentage(int percentage) {
    return '$percentage% para aprobar';
  }

  @override
  String durationAndPass(int minutes, int percentage) {
    return '$minutes min · $percentage% para aprobar';
  }

  @override
  String get yourExams => 'Tus exámenes';

  @override
  String get loadingExamSections => 'Cargando secciones de examen';

  @override
  String examSections(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secciones',
      one: '1 sección',
    );
    return '$_temp0';
  }

  @override
  String get practiceExamsTipsHistory =>
      'Exámenes de práctica, consejos e historial';

  @override
  String get couldNotStartExam => 'No se pudo iniciar el examen de práctica.';

  @override
  String get chooseSubjects => 'Elegir asignaturas';

  @override
  String get useAll => 'Usar todas';

  @override
  String get cancel => 'Cancelar';

  @override
  String get apply => 'Aplicar';
}
