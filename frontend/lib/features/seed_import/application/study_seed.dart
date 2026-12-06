class StudySeed {
  const StudySeed({
    required this.version,
    required this.subjects,
    required this.examSections,
  });

  final int version;
  final List<SeedSubject> subjects;
  final List<SeedExamSection> examSections;
}

class SeedExamSection {
  const SeedExamSection({
    required this.name,
    required this.tips,
    required this.practiceExams,
  });

  final String name;
  final List<SeedExamTip> tips;
  final List<SeedPracticeExam> practiceExams;
}

class SeedExamTip {
  const SeedExamTip({required this.name, required this.markdownText});

  final String name;
  final String markdownText;
}

class SeedPracticeExam {
  const SeedPracticeExam({
    required this.name,
    required this.passingPercentage,
    required this.questions,
    this.durationMinutes,
  });

  final String name;
  final int passingPercentage;
  final int? durationMinutes;
  final List<SeedPracticeExamQuestion> questions;
}

class SeedPracticeExamQuestion {
  const SeedPracticeExamQuestion({
    required this.markdownText,
    required this.answerOptions,
    this.explanationMarkdown,
    this.subtopicReference,
  });

  final String markdownText;
  final String? explanationMarkdown;
  final SeedSubtopicReference? subtopicReference;
  final List<SeedAnswerOption> answerOptions;
}

class SeedSubtopicReference {
  const SeedSubtopicReference({
    required this.subjectName,
    required this.topicName,
    required this.subtopicName,
  });

  final String subjectName;
  final String topicName;
  final String subtopicName;
}

class SeedSubject {
  const SeedSubject({required this.name, required this.topics});

  final String name;
  final List<SeedTopic> topics;
}

class SeedTopic {
  const SeedTopic({required this.name, required this.subtopics, this.quiz});

  final String name;
  final List<SeedSubtopic> subtopics;
  final SeedQuiz? quiz;
}

class SeedSubtopic {
  const SeedSubtopic({
    required this.name,
    required this.studyNotes,
    required this.flashcards,
  });

  final String name;
  final List<SeedStudyNote> studyNotes;
  final List<SeedFlashcard> flashcards;
}

class SeedFlashcard {
  const SeedFlashcard({
    required this.frontMarkdown,
    required this.backMarkdown,
  });

  final String frontMarkdown;
  final String backMarkdown;
}

class SeedStudyNote {
  const SeedStudyNote({required this.name, required this.markdownText});

  final String name;
  final String markdownText;
}

class SeedQuiz {
  const SeedQuiz({required this.name, required this.questions});

  final String name;
  final List<SeedQuestion> questions;
}

class SeedQuestion {
  const SeedQuestion({
    required this.markdownText,
    required this.answerOptions,
    this.subtopicName,
    this.explanationMarkdown,
  });

  final String markdownText;
  final String? subtopicName;
  final String? explanationMarkdown;
  final List<SeedAnswerOption> answerOptions;
}

class SeedAnswerOption {
  const SeedAnswerOption({required this.markdownText, required this.isCorrect});

  final String markdownText;
  final bool isCorrect;
}
