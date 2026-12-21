// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get exportContent => 'Exportar contenido';

  @override
  String get exportContentReady => 'Archivo JSON listo.';

  @override
  String get couldNotExportContent => 'No se pudo exportar el contenido.';

  @override
  String couldNotExportContentDetails(String details) {
    return 'No se pudo exportar el contenido: $details';
  }

  @override
  String get importQuizzesToGetStarted =>
      'Importa un archivo JSON con cuestionarios para empezar a practicar.';

  @override
  String get importFlashcardsToGetStarted =>
      'Importa un archivo JSON con tarjetas para empezar a repasar.';

  @override
  String get appearance => 'Apariencia';

  @override
  String get systemAppearance => 'Usar el tema del dispositivo';

  @override
  String get lightAppearance => 'Modo claro';

  @override
  String get darkAppearance => 'Modo oscuro';

  @override
  String get reviewStudyNotes => 'Repasar notas';

  @override
  String get recommendedStudyNotes => 'Notas para repasar';

  @override
  String get markStudyNotesReviewed => 'Marcar como revisado';

  @override
  String get minutesUnit => 'minutos';

  @override
  String get lowAccuracy => '50 % de aciertos o menos';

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
  String get scheduledFlashcardReviews => 'Solo tarjetas cuyo repaso ya toca';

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

  @override
  String get addAdviceAndRecommendationsForThisExam =>
      'Añade consejos y recomendaciones para este examen.';

  @override
  String get addAnswer => 'Añadir respuesta';

  @override
  String get addExamSection => 'Añadir sección de exámenes';

  @override
  String get addFlashcard => 'Añadir tarjeta';

  @override
  String get addNote => 'Añadir nota';

  @override
  String get addPracticeExam => 'Añadir simulacro';

  @override
  String get addQuestion => 'Añadir pregunta';

  @override
  String get addSubject => 'Añadir asignatura';

  @override
  String get addSubtopic => 'Añadir subtema';

  @override
  String get addTip => 'Añadir consejo';

  @override
  String get addTopic => 'Añadir tema';

  @override
  String get again => 'Repetir';

  @override
  String get answerDeleted => 'Respuesta eliminada';

  @override
  String get answerSuccessfullyCreated => 'Respuesta creada';

  @override
  String get answerSuccessfullyUpdated => 'Respuesta actualizada';

  @override
  String get answerText => 'Texto de la respuesta';

  @override
  String get answer => 'Respuesta';

  @override
  String get answers => 'Respuestas';

  @override
  String get backToPracticeExams => 'Volver a simulacros';

  @override
  String get backToQuiz => 'Volver al cuestionario';

  @override
  String get back => 'Atrás';

  @override
  String get between50And80Accuracy => 'Entre el 50 % y el 80 % de aciertos';

  @override
  String get chooseASubtopic => 'Elegir un subtema';

  @override
  String get chooseSubtopics => 'Elegir subtemas';

  @override
  String get clearAll => 'Quitar selección';

  @override
  String get completeAPracticeExamToStartIdentifyingTopicsThatNeedMoreWork =>
      'Completa un simulacro para detectar qué temas necesitan más práctica.';

  @override
  String get completedExamAttemptsWillAppearHere =>
      'Aquí aparecerán los intentos de examen completados.';

  @override
  String get contentMarkdown => 'Contenido (Markdown)';

  @override
  String get content => 'Contenido';

  @override
  String get correctAnswer => 'Respuesta correcta';

  @override
  String get couldNotCreateAnswer => 'No se pudo crear la respuesta.';

  @override
  String get couldNotCreateExamSection =>
      'No se pudo crear la sección de exámenes.';

  @override
  String get couldNotCreatePracticeExam => 'No se pudo crear el simulacro.';

  @override
  String get couldNotCreateQuestion => 'No se pudo crear la pregunta.';

  @override
  String get couldNotCreateSubtopic => 'No se pudo crear el subtema.';

  @override
  String get couldNotCreateTip => 'No se pudo crear el consejo.';

  @override
  String get couldNotDeleteAnswer => 'No se pudo eliminar la respuesta.';

  @override
  String get couldNotDeleteExamSection =>
      'No se pudo eliminar la sección de exámenes.';

  @override
  String get couldNotDeletePracticeExam => 'No se pudo eliminar el simulacro.';

  @override
  String get couldNotDeleteQuestion => 'No se pudo eliminar la pregunta.';

  @override
  String get couldNotDeleteTip => 'No se pudo eliminar el consejo.';

  @override
  String get couldNotLoadAnswers => 'No se pudieron cargar las respuestas.';

  @override
  String get couldNotLoadExamSections =>
      'No se pudieron cargar las secciones de exámenes.';

  @override
  String get couldNotLoadFlashcards => 'No se pudieron cargar las tarjetas.';

  @override
  String get couldNotLoadPracticeExams =>
      'No se pudieron cargar los simulacros.';

  @override
  String get couldNotLoadQuestions => 'No se pudieron cargar las preguntas.';

  @override
  String get couldNotLoadQuizData =>
      'No se pudieron cargar los datos del cuestionario.';

  @override
  String get couldNotLoadQuiz => 'No se pudo cargar el cuestionario.';

  @override
  String get couldNotLoadStudyNotes =>
      'No se pudieron cargar las notas de estudio.';

  @override
  String get couldNotLoadSubjects => 'No se pudieron cargar las asignaturas.';

  @override
  String get couldNotLoadSubtopics => 'No se pudieron cargar los subtemas.';

  @override
  String get couldNotLoadTheExamHistory =>
      'No se pudo cargar el historial de exámenes.';

  @override
  String get couldNotLoadThePracticeExam => 'No se pudo cargar el simulacro.';

  @override
  String get couldNotLoadTips => 'No se pudieron cargar los consejos.';

  @override
  String get couldNotLoadTopics => 'No se pudieron cargar los temas.';

  @override
  String get couldNotLoadWeakTopics =>
      'No se pudieron cargar los temas por reforzar';

  @override
  String get couldNotLoadYourReviewQueue =>
      'No se pudo cargar la cola de repaso.';

  @override
  String get couldNotReadSelectedFile =>
      'No se pudo leer el archivo seleccionado.';

  @override
  String get couldNotSaveFlashcardProgress =>
      'No se pudo guardar el progreso de la tarjeta.';

  @override
  String get couldNotSaveTheExamResult =>
      'No se pudo guardar el resultado del examen.';

  @override
  String get couldNotUpdateAnswer => 'No se pudo actualizar la respuesta.';

  @override
  String get couldNotUpdateExamSection =>
      'No se pudo actualizar la sección de exámenes.';

  @override
  String get couldNotUpdatePracticeExam =>
      'No se pudo actualizar el simulacro.';

  @override
  String get couldNotUpdateQuestion => 'No se pudo actualizar la pregunta.';

  @override
  String get couldNotUpdateTip => 'No se pudo actualizar el consejo.';

  @override
  String get createACardForOneOfThisTopicSSubtopics =>
      'Crea una tarjeta para uno de los subtemas de este tema.';

  @override
  String get createAPracticeExamForThisSection =>
      'Crea un simulacro para esta sección.';

  @override
  String get createASectionSuchAsAp1Ap2OrWiso =>
      'Crea una sección, por ejemplo, AP1, AP2 o WISO.';

  @override
  String get createASubtopicFirst => 'Crea primero un subtema.';

  @override
  String get createAnswerOptionsForThisQuestion =>
      'Crea opciones de respuesta para esta pregunta.';

  @override
  String get createAnswer => 'Crear respuesta';

  @override
  String get createExam => 'Crear examen';

  @override
  String get createQuestion => 'Crear pregunta';

  @override
  String get createQuiz => 'Crear cuestionario';

  @override
  String get createTheFirstQuestionForThisPracticeExam =>
      'Crea la primera pregunta de este simulacro.';

  @override
  String get createYourFirstNoteForThisSubtopic =>
      'Crea tu primera nota para este subtema.';

  @override
  String get createYourFirstQuestionForThisQuiz =>
      'Crea tu primera pregunta para este cuestionario.';

  @override
  String get createYourFirstQuizForThisTopic =>
      'Crea tu primer cuestionario para este tema.';

  @override
  String get createYourFirstSubject => 'Crea tu primera asignatura.';

  @override
  String get createYourFirstTopicForThisSubject =>
      'Crea tu primer tema para esta asignatura.';

  @override
  String get deleteAnswer => '¿Eliminar respuesta?';

  @override
  String get deleteExamSection => '¿Eliminar sección de exámenes?';

  @override
  String get deleteFlashcard => '¿Eliminar tarjeta?';

  @override
  String get deleteNote => '¿Eliminar nota?';

  @override
  String get deletePracticeExam => '¿Eliminar simulacro?';

  @override
  String get deleteQuestion => '¿Eliminar pregunta?';

  @override
  String get deleteSubject => '¿Eliminar asignatura?';

  @override
  String get deleteSubtopic => '¿Eliminar subtema?';

  @override
  String get deleteTip => '¿Eliminar consejo?';

  @override
  String get deleteTopic => '¿Eliminar tema?';

  @override
  String get delete => 'Eliminar';

  @override
  String get divideThisTopicIntoFocusedLearningSections =>
      'Divide este tema en subtemas de estudio.';

  @override
  String get duration => 'Duración';

  @override
  String get easy => 'Fácil';

  @override
  String get editFlashcard => 'Editar tarjeta';

  @override
  String get editTip => 'Editar consejo';

  @override
  String get edit => 'Editar';

  @override
  String get enterADurationGreaterThanZero =>
      'Introduce una duración mayor que cero.';

  @override
  String get enterAPercentageBetween1And100 =>
      'Introduce un porcentaje entre 1 y 100.';

  @override
  String get enterAQuestionAndSelectASubtopic =>
      'Introduce una pregunta y elige un subtema.';

  @override
  String get enterAQuestion => 'Introduce una pregunta.';

  @override
  String get enterAnAnswer => 'Introduce una respuesta.';

  @override
  String get enterAnExamName => 'Introduce un nombre para el examen.';

  @override
  String get enterBothTheFrontAndBackOfTheCard =>
      'Rellena el anverso y el reverso de la tarjeta.';

  @override
  String get examName => 'Nombre del examen';

  @override
  String get examSectionDeleted => 'Sección de exámenes eliminada';

  @override
  String get examSectionSuccessfullyCreated => 'Sección de exámenes creada';

  @override
  String get examSectionSuccessfullyUpdated =>
      'Sección de exámenes actualizada';

  @override
  String get examSectionsMessage => 'Secciones de exámenes';

  @override
  String get excellentWork => '¡Excelente trabajo!';

  @override
  String get explanationOptional => 'Explicación (opcional)';

  @override
  String get explanationAdded => 'Con explicación';

  @override
  String get explanation => 'Explicación';

  @override
  String get fewerThan3ClassifiedAnswers =>
      'Menos de 3 respuestas clasificadas';

  @override
  String get finishQuiz => 'Terminar cuestionario';

  @override
  String get finish => 'Terminar';

  @override
  String get flashcardActions => 'Acciones de la tarjeta';

  @override
  String get flashcardDeleted => 'Tarjeta eliminada';

  @override
  String get flashcardLibrary => 'Biblioteca de tarjetas';

  @override
  String get flashcardReview => 'Repaso de tarjetas';

  @override
  String get flashcardSuccessfullyCreated => 'Tarjeta creada';

  @override
  String get flashcardSuccessfullyUpdated => 'Tarjeta actualizada';

  @override
  String get front => 'Anverso';

  @override
  String get goodProgress => '¡Vas por buen camino!';

  @override
  String get good => 'Bien';

  @override
  String get hard => 'Difícil';

  @override
  String get history => 'Historial';

  @override
  String get importJsonSeed => 'Importar contenido JSON';

  @override
  String get importSeed => 'Importar contenido';

  @override
  String get inThisSession => 'En esta sesión';

  @override
  String get invalidInput => 'Datos no válidos';

  @override
  String get jsonSeed => 'Contenido JSON';

  @override
  String get keepPracticing => '¡Sigue practicando!';

  @override
  String get keepPracticingMessage => 'Sigue practicando';

  @override
  String get loadingFlashcardsMessage => 'Cargando tarjetas…';

  @override
  String get loadingQuiz => 'Cargando cuestionario…';

  @override
  String get loadingTopics => 'Cargando temas…';

  @override
  String get manageQuestions => 'Gestionar preguntas';

  @override
  String get markdownSupported => 'Admite Markdown';

  @override
  String get mastered => 'Dominado';

  @override
  String get needAttention => 'Requieren atención';

  @override
  String get needsAttention => 'Requiere atención';

  @override
  String get needsMoreData => 'Faltan datos';

  @override
  String get newFlashcard => 'Nueva tarjeta';

  @override
  String get nextCard => 'Tarjeta siguiente';

  @override
  String get nextQuestion => 'Siguiente pregunta';

  @override
  String get next => 'Siguiente';

  @override
  String get noAnswersYet => 'Todavía no hay respuestas.';

  @override
  String get noAttemptsYet => 'Todavía no hay intentos.';

  @override
  String get noExamResultsYet => 'Todavía no hay resultados de exámenes';

  @override
  String get noExamSectionsYet => 'Todavía no hay secciones de exámenes.';

  @override
  String get noFlashcardsYet => 'Todavía no hay tarjetas.';

  @override
  String get noPracticeExamsYet => 'Todavía no hay simulacros.';

  @override
  String get noQuestionsFoundForThisQuiz =>
      'No se encontraron preguntas para este cuestionario.';

  @override
  String get noQuestionsFound => 'No se encontraron preguntas.';

  @override
  String get noQuestionsYet => 'Todavía no hay preguntas.';

  @override
  String get noQuizYet => 'Todavía no hay cuestionario.';

  @override
  String get noSubjectsAvailable => 'No hay asignaturas disponibles.';

  @override
  String get noSubjectsYet => 'Todavía no hay asignaturas.';

  @override
  String get noSubtopic => 'Sin subtema';

  @override
  String get noSubtopicsYet => 'Todavía no hay subtemas.';

  @override
  String get noTimeLimit => 'Sin límite de tiempo';

  @override
  String get noTipsYet => 'Todavía no hay consejos.';

  @override
  String get noTopicsYet => 'Todavía no hay temas.';

  @override
  String get noWeakTopicsDetected => 'No se detectaron temas por reforzar';

  @override
  String get noteDeleted => 'Nota eliminada';

  @override
  String get noteSuccessfullyCreated => 'Nota creada';

  @override
  String get noteSuccessfullyUpdated => 'Nota actualizada';

  @override
  String get notes => 'Notas';

  @override
  String get okay => 'Aceptar';

  @override
  String get optionalMarkdownSupported => 'Opcional, admite Markdown';

  @override
  String get optional => 'Opcional';

  @override
  String get passingPercentage => 'Porcentaje para aprobar';

  @override
  String get pasteAJsonSeedBeforeImporting =>
      'Pega contenido JSON antes de importar.';

  @override
  String get performanceOverview => 'Resumen de rendimiento';

  @override
  String get pleaseEnterAValidSubtopicName =>
      'Introduce un nombre válido para el subtema.';

  @override
  String get pleaseEnterAnAnswerText => 'Introduce el texto de la respuesta.';

  @override
  String get pleaseMakeSureAValidNameAndContentWereEntered =>
      'Introduce un nombre y un contenido válidos.';

  @override
  String get pleaseMakeSureAValidNameWasEntered =>
      'Introduce un nombre válido.';

  @override
  String get practiceExamDeleted => 'Simulacro eliminado';

  @override
  String get practiceExamPassed => 'Simulacro aprobado';

  @override
  String get practiceExamSuccessfullyCreated => 'Simulacro creado';

  @override
  String get practiceExamSuccessfullyUpdated => 'Simulacro actualizado';

  @override
  String get practiceExams => 'Simulacros';

  @override
  String get preparingImport => 'Preparando la importación';

  @override
  String get previousCard => 'Tarjeta anterior';

  @override
  String get previous => 'Anterior';

  @override
  String get questionDeleted => 'Pregunta eliminada';

  @override
  String get questionSuccessfullyCreated => 'Pregunta creada';

  @override
  String get questionSuccessfullyUpdated => 'Pregunta actualizada';

  @override
  String get question => 'Pregunta';

  @override
  String get questions => 'Preguntas';

  @override
  String get quizLibrary => 'Biblioteca de cuestionarios';

  @override
  String get quizSuccessfullyCreated => 'Cuestionario creado';

  @override
  String get quiz => 'Cuestionario';

  @override
  String get resultsAreGroupedByTheSubtopicAssignedToEachExamQuestion =>
      'Los resultados se agrupan por el subtema asignado a cada pregunta del examen.';

  @override
  String get retryPracticeExam => 'Repetir simulacro';

  @override
  String get retryQuiz => 'Repetir cuestionario';

  @override
  String get retry => 'Reintentar';

  @override
  String get reviewAll => 'Repasar todas';

  @override
  String get reviewComplete => 'Repaso completado';

  @override
  String get reviewQueue => 'Cola de repaso';

  @override
  String get saveAnswer => 'Guardar respuesta';

  @override
  String get saveNote => 'Guardar nota';

  @override
  String get saveQuestion => 'Guardar pregunta';

  @override
  String get saveSection => 'Guardar sección';

  @override
  String get saveSubject => 'Guardar asignatura';

  @override
  String get saveSubtopic => 'Guardar subtema';

  @override
  String get saveTip => 'Guardar consejo';

  @override
  String get saveTopic => 'Guardar tema';

  @override
  String get save => 'Guardar';

  @override
  String get saving => 'Guardando…';

  @override
  String get savingMessage => 'Guardando';

  @override
  String get sectionName => 'Nombre de la sección';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get selectOneForFocusedPracticeOrSeveralForAMixedQuiz =>
      'Elige un subtema para centrarte en él o varios para combinarlos.';

  @override
  String get selectedJsonFileIsEmpty =>
      'El archivo JSON seleccionado está vacío.';

  @override
  String get showAnswer => 'Mostrar respuesta';

  @override
  String get showFront => 'Mostrar anverso';

  @override
  String get startPracticeExam => 'Iniciar simulacro';

  @override
  String get startQuiz => 'Iniciar cuestionario';

  @override
  String get startReview => 'Empezar repaso';

  @override
  String get stillLearning => 'En aprendizaje';

  @override
  String get studyNote => 'Nota de estudio';

  @override
  String get subjectDeleted => 'Asignatura eliminada';

  @override
  String get subjectName => 'Nombre de la asignatura';

  @override
  String get subjectSuccessfullyCreated => 'Asignatura creada';

  @override
  String get subjectSuccessfullyUpdated => 'Asignatura actualizada';

  @override
  String get subjects => 'Asignaturas';

  @override
  String get subtopicDeleted => 'Subtema eliminado';

  @override
  String get subtopicName => 'Nombre del subtema';

  @override
  String get subtopicSuccessfullyCreated => 'Subtema creado';

  @override
  String get subtopicSuccessfullyUpdated => 'Subtema actualizado';

  @override
  String get subtopic => 'Subtema';

  @override
  String get subtopics => 'Subtemas';

  @override
  String get theCardAndItsReviewProgressWillBeDeletedPermanently =>
      'La tarjeta y su progreso de repaso se eliminarán definitivamente.';

  @override
  String get theSavedExamResultsCouldNotBeEvaluated =>
      'No se pudieron evaluar los resultados guardados.';

  @override
  String get thereAreNoFlashcardsReadyForReview =>
      'No hay tarjetas pendientes de repaso.';

  @override
  String
  get thereIsNotEnoughEvidenceOfAWeakAreaYetCompleteMoreExamsToKeepTheReportUseful =>
      'Aún faltan datos para detectar qué temas necesitan refuerzo. Completa más exámenes.';

  @override
  String get thisAnswerOptionWillBeDeleted =>
      'Se eliminará esta opción de respuesta.';

  @override
  String get thisWillAlsoDeleteAllAnswerOptionsForThisQuestion =>
      'También se eliminarán todas las opciones de respuesta de esta pregunta.';

  @override
  String get thisWillAlsoDeleteItsAnswerOptions =>
      'También se eliminarán sus opciones de respuesta.';

  @override
  String get thisWillAlsoDeleteItsNotesQuizQuestionsAndAnswers =>
      'También se eliminarán sus notas, el cuestionario, las preguntas y las respuestas.';

  @override
  String get thisWillAlsoDeleteItsTopicsNotesQuizzesQuestionsAndAnswers =>
      'También se eliminarán sus temas, notas, cuestionarios, preguntas y respuestas.';

  @override
  String
  get thisWillDeleteItsNotesAndStudyModeQuestionsPracticeExamQuestionsWillBeKeptWithoutASubtopic =>
      'Se eliminarán sus notas y preguntas del modo estudio. Las preguntas de simulacros se conservarán sin subtema.';

  @override
  String get tipDeleted => 'Consejo eliminado';

  @override
  String get tipSuccessfullyCreated => 'Consejo creado';

  @override
  String get tipSuccessfullyUpdated => 'Consejo actualizado';

  @override
  String get tip => 'Consejo';

  @override
  String get tipsRecommendations => 'Consejos y recomendaciones';

  @override
  String get tips => 'Consejos';

  @override
  String get title => 'Título';

  @override
  String get topicDeleted => 'Tema eliminado';

  @override
  String get topicName => 'Nombre del tema';

  @override
  String get topicSuccessfullyCreated => 'Tema creado';

  @override
  String get topicSuccessfullyUpdated => 'Tema actualizado';

  @override
  String get topics => 'Temas';

  @override
  String get tryLoadingTheFlashcardsAgain =>
      'Intenta cargar las tarjetas de nuevo.';

  @override
  String get validatingSeed => 'Validando el contenido';

  @override
  String get youAreUpToDate => 'Estás al día.';

  @override
  String cardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas',
      one: '1 tarjeta',
    );
    return '$_temp0';
  }

  @override
  String accuracyAndAnswers(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas',
      one: '1 respuesta',
    );
    return '$accuracy % · $_temp0';
  }

  @override
  String correctOutOfTotal(int correct, int total) {
    return '$correct/$total correctas';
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
          'Se omitieron $count respuestas porque sus preguntas no tienen un subtema válido.',
      one:
          'Se omitió 1 respuesta porque su pregunta no tiene un subtema válido.',
    );
    return '$_temp0';
  }

  @override
  String topicCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temas',
      one: '1 tema',
    );
    return '$_temp0';
  }

  @override
  String examScoreSummary(int correct, int incorrect, int requiredPercentage) {
    return '$correct correctas | $incorrect incorrectas | Mínimo: $requiredPercentage %';
  }

  @override
  String flashcardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarjetas',
      one: '1 tarjeta',
    );
    return '$_temp0';
  }

  @override
  String cardPosition(int index, int total) {
    return 'Tarjeta $index de $total';
  }

  @override
  String couldNotImportSeedDetails(String details) {
    return 'No se pudo importar el contenido: $details';
  }

  @override
  String deleteNamedExamSection(String name) {
    return '¿Eliminar «$name»? También se eliminarán sus simulacros y resultados.';
  }

  @override
  String deleteNamedItem(String name) {
    return '¿Quieres eliminar «$name»?';
  }

  @override
  String deleteNamedPracticeExam(String name) {
    return '¿Quieres eliminar «$name»? También se eliminarán sus preguntas y resultados.';
  }

  @override
  String importComplete(int created, int skipped) {
    return 'Importación completada: $created elementos nuevos y $skipped que ya existían.';
  }

  @override
  String passingAndDuration(int percentage, String duration) {
    return 'Para aprobar: $percentage % | $duration';
  }

  @override
  String questionPosition(int index, int total) {
    return 'Pregunta $index de $total';
  }

  @override
  String questionNumber(int index) {
    return 'Pregunta $index';
  }

  @override
  String reviewedFlashcards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Has repasado $count tarjetas.',
      one: 'Has repasado 1 tarjeta.',
    );
    return '$_temp0';
  }

  @override
  String get examNeedsQuestion =>
      'Añade al menos una pregunta antes de iniciar el simulacro.';

  @override
  String examNeedsAnswerOptions(int count) {
    return 'Cada pregunta necesita al menos $count opciones de respuesta.';
  }

  @override
  String get examNeedsOneCorrect =>
      'Cada pregunta debe tener exactamente una respuesta correcta.';

  @override
  String get quizNeedsQuestion =>
      'Añade al menos una pregunta antes de iniciar el cuestionario.';

  @override
  String get selectedSubtopicsNeedQuestions =>
      'Los subtemas seleccionados no tienen preguntas.';

  @override
  String get questionNeedsAnswer =>
      'Cada pregunta necesita al menos una respuesta.';

  @override
  String get questionNeedsCorrectAnswer =>
      'Cada pregunta necesita una respuesta correcta.';

  @override
  String get onlyOneCorrectAnswer =>
      'Una pregunta solo puede tener una respuesta correcta.';

  @override
  String get maximumQuizAnswers =>
      'Una pregunta puede tener como máximo 4 respuestas.';

  @override
  String importProgress(String step, int processed, int total) {
    return '$step ($processed/$total)';
  }

  @override
  String importingNamedItem(String kind, String name) {
    return '$kind: $name';
  }

  @override
  String get subject => 'Asignatura';

  @override
  String get topic => 'Tema';

  @override
  String get flashcard => 'Tarjeta';

  @override
  String get quizQuestion => 'Pregunta del cuestionario';

  @override
  String get quizAnswer => 'Respuesta del cuestionario';

  @override
  String get examSection => 'Sección de exámenes';

  @override
  String get examTip => 'Consejo de examen';

  @override
  String get practiceExam => 'Simulacro';

  @override
  String get practiceExamQuestion => 'Pregunta del simulacro';

  @override
  String get practiceExamAnswer => 'Respuesta del simulacro';

  @override
  String get seedMalformedJson => 'El archivo no contiene JSON válido.';

  @override
  String get seedInvalidField =>
      'El archivo tiene un valor no válido o le falta un campo obligatorio.';

  @override
  String get seedUnsupportedVersion => 'Versión de importación no compatible.';

  @override
  String get seedEmptySeed =>
      'El archivo debe contener asignaturas o secciones de exámenes.';

  @override
  String seedDuplicateSubject(String name) {
    return 'La asignatura «$name» está duplicada.';
  }

  @override
  String seedDuplicateSection(String name) {
    return 'La sección de exámenes «$name» está duplicada.';
  }

  @override
  String get seedEmptySectionName =>
      'El nombre de la sección no puede estar vacío.';

  @override
  String seedDuplicateTip(String name, String parent) {
    return 'El consejo «$name» está duplicado en la sección «$parent».';
  }

  @override
  String seedDuplicatePracticeExam(String name, String parent) {
    return 'El simulacro «$name» está duplicado en la sección «$parent».';
  }

  @override
  String seedEmptyTipName(String name) {
    return 'Falta el nombre de un consejo en la sección «$name».';
  }

  @override
  String seedEmptyTipContent(String name) {
    return 'El consejo «$name» no puede tener el contenido vacío.';
  }

  @override
  String seedEmptyExamName(String name) {
    return 'Falta el nombre de un simulacro en la sección «$name».';
  }

  @override
  String seedInvalidPassingPercentage(String name) {
    return 'El porcentaje para aprobar «$name» debe estar entre 0 y 100.';
  }

  @override
  String seedInvalidDuration(String name) {
    return 'La duración de «$name» debe ser mayor que cero.';
  }

  @override
  String seedExamWithoutQuestions(String name) {
    return 'El simulacro «$name» debe tener al menos una pregunta.';
  }

  @override
  String seedDuplicateExamQuestion(String name) {
    return 'El simulacro «$name» tiene una pregunta duplicada.';
  }

  @override
  String seedEmptyExamQuestion(String name) {
    return 'Hay una pregunta sin texto en el simulacro «$name».';
  }

  @override
  String seedEmptyExamExplanation(String name) {
    return 'Hay una explicación vacía en el simulacro «$name».';
  }

  @override
  String get seedEmptyExamSubtopicReference =>
      'Las referencias a subtemas de un simulacro no pueden tener nombres vacíos.';

  @override
  String seedTooFewExamAnswers(String name) {
    return 'Cada pregunta de «$name» necesita al menos 3 opciones de respuesta.';
  }

  @override
  String seedDuplicateExamAnswer(String name, String parent) {
    return 'El simulacro «$name» contiene una respuesta duplicada: «$parent».';
  }

  @override
  String seedInvalidExamCorrectAnswers(String name) {
    return 'Cada pregunta de «$name» debe tener exactamente una respuesta correcta.';
  }

  @override
  String seedEmptyExamAnswer(String name) {
    return 'Hay una respuesta sin texto en el simulacro «$name».';
  }

  @override
  String get seedEmptySubjectName =>
      'El nombre de la asignatura no puede estar vacío.';

  @override
  String seedSubjectWithoutTopics(String name) {
    return 'La asignatura «$name» debe tener al menos un tema.';
  }

  @override
  String seedDuplicateTopic(String name, String parent) {
    return 'El tema «$name» está duplicado en «$parent».';
  }

  @override
  String seedEmptyTopicName(String name) {
    return 'Falta el nombre de un tema en la asignatura «$name».';
  }

  @override
  String seedTopicWithoutSubtopics(String name) {
    return 'El tema «$name» debe tener al menos un subtema.';
  }

  @override
  String seedEmptySubtopicName(String name) {
    return 'Falta el nombre de un subtema en el tema «$name».';
  }

  @override
  String seedDuplicateSubtopic(String name, String parent) {
    return 'El subtema «$name» está duplicado en «$parent».';
  }

  @override
  String seedDuplicateNote(String name, String parent) {
    return 'La nota «$name» está duplicada en «$parent».';
  }

  @override
  String seedDuplicateFlashcard(String name, String parent) {
    return 'La tarjeta «$name» está duplicada en «$parent».';
  }

  @override
  String seedEmptyFlashcard(String name) {
    return 'Las tarjetas del subtema «$name» necesitan texto en ambas caras.';
  }

  @override
  String seedEmptyNoteName(String name) {
    return 'Falta el nombre de una nota en el subtema «$name».';
  }

  @override
  String seedEmptyNoteContent(String name) {
    return 'La nota «$name» no puede tener el contenido vacío.';
  }

  @override
  String seedEmptyQuizName(String name) {
    return 'Falta el nombre del cuestionario del tema «$name».';
  }

  @override
  String seedQuizWithoutQuestions(String name) {
    return 'El cuestionario «$name» debe tener al menos una pregunta.';
  }

  @override
  String seedDuplicateQuizQuestion(String name) {
    return 'El cuestionario «$name» tiene una pregunta duplicada.';
  }

  @override
  String seedMissingQuestionSubtopic(String name) {
    return 'Cada pregunta del tema «$name» debe indicar un subtema.';
  }

  @override
  String seedUnknownQuestionSubtopic(String name, String parent) {
    return 'Una pregunta hace referencia al subtema desconocido «$name» en el tema «$parent».';
  }

  @override
  String seedEmptyQuizQuestion(String name) {
    return 'Hay una pregunta sin texto en el cuestionario «$name».';
  }

  @override
  String seedEmptyQuizExplanation(String name) {
    return 'Hay una explicación vacía en el cuestionario «$name».';
  }

  @override
  String seedQuizQuestionWithoutAnswers(String name) {
    return 'Cada pregunta de «$name» necesita al menos una respuesta.';
  }

  @override
  String seedQuizQuestionWithoutCorrectAnswer(String name) {
    return 'Cada pregunta de «$name» necesita una respuesta correcta.';
  }

  @override
  String seedQuizQuestionWithExtraCorrectAnswers(String name) {
    return 'Cada pregunta de «$name» solo puede tener una respuesta correcta.';
  }

  @override
  String seedEmptyQuizAnswer(String name) {
    return 'Hay una respuesta sin texto en el cuestionario «$name».';
  }

  @override
  String seedDuplicateQuizAnswer(String name, String parent) {
    return 'El cuestionario «$name» contiene una respuesta duplicada: «$parent».';
  }

  @override
  String get seedNotJsonObject => 'El contenido JSON debe ser un objeto.';

  @override
  String get seedSubjectsNotList => '«subjects» debe ser una lista.';

  @override
  String get seedSubjectNotObject => 'Cada asignatura debe ser un objeto.';

  @override
  String get seedSectionsNotList => '«examSections» debe ser una lista.';

  @override
  String get seedSectionNotObject =>
      'Cada sección de exámenes debe ser un objeto.';

  @override
  String get seedExamsNotList => '«practiceExams» debe ser una lista.';

  @override
  String get seedExamNotObject => 'Cada simulacro debe ser un objeto.';

  @override
  String get seedExamQuestionsNotList =>
      'Las preguntas del simulacro deben ser una lista.';

  @override
  String get seedExamQuestionNotObject =>
      'Cada pregunta del simulacro debe ser un objeto.';

  @override
  String get seedExamSubtopicNotObject =>
      'La referencia al subtema de un simulacro debe ser un objeto.';

  @override
  String get seedTipsNotList => '«tips» debe ser una lista.';

  @override
  String get seedTipNotObject => 'Cada consejo debe ser un objeto.';

  @override
  String get seedTopicsNotList => '«topics» debe ser una lista.';

  @override
  String get seedTopicNotObject => 'Cada tema debe ser un objeto.';

  @override
  String get seedSubtopicsNotList => '«subtopics» debe ser una lista.';

  @override
  String get seedSubtopicNotObject => 'Cada subtema debe ser un objeto.';

  @override
  String get seedFlashcardsNotList => '«flashcards» debe ser una lista.';

  @override
  String get seedFlashcardNotObject => 'Cada tarjeta debe ser un objeto.';

  @override
  String get seedNotesNotList => '«studyNotes» debe ser una lista.';

  @override
  String get seedNoteNotObject => 'Cada nota de estudio debe ser un objeto.';

  @override
  String get seedQuizNotObject => '«quiz» debe ser un objeto.';

  @override
  String get seedQuestionsNotList => '«questions» debe ser una lista.';

  @override
  String get seedQuestionNotObject => 'Cada pregunta debe ser un objeto.';

  @override
  String get seedAnswersNotList => '«answerOptions» debe ser una lista.';

  @override
  String get seedAnswerNotObject =>
      'Cada opción de respuesta debe ser un objeto.';

  @override
  String seedDifferentQuizAlreadyExists(String name) {
    return 'El tema «$name» ya tiene otro cuestionario.';
  }

  @override
  String get importStarterContent =>
      'Importar material FIAE (notas, tarjetas, cuestionarios, simulacros AP1)';

  @override
  String get importStudyMaterial => 'Importar material de estudio';

  @override
  String get legalNotice => 'Aviso legal (Impressum)';

  @override
  String get privacyNotice => 'Política de privacidad';

  @override
  String get couldNotLoadLegalDocument => 'No se pudo cargar el documento.';

  @override
  String get deleteAllContent => 'Borrar todo el contenido';

  @override
  String get deleteAllContentConfirm =>
      'Se borrarán todos los apuntes, cuestionarios, tarjetas, simulacros y el progreso de este dispositivo. Se conservarán el idioma, la apariencia y los archivos exportados. No se puede deshacer.';

  @override
  String get allContentDeleted =>
      'Se borraron el contenido y el progreso de estudio.';

  @override
  String get couldNotDeleteAllContent =>
      'No se completó el borrado. Puede que se haya borrado parte del contenido.';

  @override
  String get importAp2Exams => 'Importar simulacros de AP2';

  @override
  String get importWisoExams => 'Importar simulacros de WiSo';

  @override
  String get importFiaeRequired =>
      'Importa primero el paquete AP1, que contiene los temas necesarios.';

  @override
  String seedConflictingQuizAnswer(String name) {
    return 'La respuesta «$name» ya existe con un valor de corrección distinto.';
  }

  @override
  String seedConflictingExamAnswer(String name) {
    return 'La respuesta del simulacro «$name» ya existe con un valor de corrección distinto.';
  }

  @override
  String seedUnknownExamSubject(String name) {
    return 'Una pregunta de simulacro hace referencia a la asignatura desconocida «$name».';
  }

  @override
  String seedUnknownExamTopic(String name) {
    return 'Una pregunta de simulacro hace referencia al tema desconocido «$name».';
  }

  @override
  String seedUnknownExamSubtopic(String name) {
    return 'Una pregunta de simulacro hace referencia al subtema desconocido «$name».';
  }
}
