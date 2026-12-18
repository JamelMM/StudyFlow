import 'dart:convert';

import 'package:frontend/features/seed_import/application/study_seed.dart';

class StudySeedEncoder {
  const StudySeedEncoder();

  String encode(StudySeed seed) {
    final exportSeed = <String, Object?>{
      'version': seed.version,
      'subjects': seed.subjects.map(_subject).toList(),
      'examSections': seed.examSections.map(_examSection).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(exportSeed);
  }

  Map<String, Object?> _subject(SeedSubject subject) => {
    'name': subject.name,
    'topics': subject.topics.map(_topic).toList(),
  };

  Map<String, Object?> _topic(SeedTopic topic) {
    final quiz = topic.quiz;
    return {
      'name': topic.name,
      'subtopics': topic.subtopics.map(_subtopic).toList(),
      if (quiz != null)
        'quiz': {
          'name': quiz.name,
          'questions': quiz.questions.map(_quizQuestion).toList(),
        },
    };
  }

  Map<String, Object?> _subtopic(SeedSubtopic subtopic) => {
    'name': subtopic.name,
    'studyNotes': [
      for (final note in subtopic.studyNotes)
        {'name': note.name, 'markdownText': note.markdownText},
    ],
    'flashcards': [
      for (final card in subtopic.flashcards)
        {
          'frontMarkdown': card.frontMarkdown,
          'backMarkdown': card.backMarkdown,
        },
    ],
  };

  Map<String, Object?> _quizQuestion(SeedQuestion question) => {
    'markdownText': question.markdownText,
    if (question.subtopicName != null) 'subtopic': question.subtopicName,
    if (question.explanationMarkdown != null)
      'explanationMarkdown': question.explanationMarkdown,
    'answerOptions': question.answerOptions.map(_answerOption).toList(),
  };

  Map<String, Object?> _examSection(SeedExamSection section) => {
    'name': section.name,
    'tips': [
      for (final tip in section.tips)
        {'name': tip.name, 'markdownText': tip.markdownText},
    ],
    'practiceExams': [
      for (final exam in section.practiceExams)
        {
          'name': exam.name,
          'passingPercentage': exam.passingPercentage,
          if (exam.durationMinutes != null)
            'durationMinutes': exam.durationMinutes,
          'questions': exam.questions.map(_examQuestion).toList(),
        },
    ],
  };

  Map<String, Object?> _examQuestion(SeedPracticeExamQuestion question) {
    final reference = question.subtopicReference;
    return {
      'markdownText': question.markdownText,
      if (question.explanationMarkdown != null)
        'explanationMarkdown': question.explanationMarkdown,
      if (reference != null)
        'subtopic': {
          'subject': reference.subjectName,
          'topic': reference.topicName,
          'subtopic': reference.subtopicName,
        },
      'answerOptions': question.answerOptions.map(_answerOption).toList(),
    };
  }

  Map<String, Object?> _answerOption(SeedAnswerOption option) => {
    'markdownText': option.markdownText,
    'isCorrect': option.isCorrect,
  };
}
