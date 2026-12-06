import 'dart:convert';

import 'package:frontend/features/seed_import/application/study_seed.dart';

class StudySeedParser {
  const StudySeedParser();

  StudySeed parse(String jsonText) {
    final decodedJson = jsonDecode(jsonText);

    if (decodedJson is! Map<String, dynamic>) {
      throw const FormatException('Seed JSON must be an object.');
    }

    return _parseStudySeed(decodedJson);
  }

  StudySeed _parseStudySeed(Map<String, dynamic> json) {
    return StudySeed(
      version: json['version'] as int,
      subjects: _parseSubjects(json['subjects']),
      examSections: _parseExamSections(json['examSections']),
    );
  }

  List<SeedSubject> _parseSubjects(Object? value) {
    if (value == null) {
      return [];
    }

    if (value is! List) {
      throw const FormatException('subjects must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each subject must be an object.');
      }

      return SeedSubject(
        name: item['name'] as String,
        topics: _parseTopics(item['topics']),
      );
    }).toList();
  }

  List<SeedExamSection> _parseExamSections(Object? value) {
    if (value == null) {
      return [];
    }

    if (value is! List) {
      throw const FormatException('examSections must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each exam section must be an object.');
      }

      return SeedExamSection(
        name: item['name'] as String,
        tips: _parseExamTips(item['tips']),
        practiceExams: _parsePracticeExams(item['practiceExams']),
      );
    }).toList();
  }

  List<SeedPracticeExam> _parsePracticeExams(Object? value) {
    if (value == null) {
      return [];
    }

    if (value is! List) {
      throw const FormatException('practiceExams must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each practice exam must be an object.');
      }

      return SeedPracticeExam(
        name: item['name'] as String,
        passingPercentage: item['passingPercentage'] as int,
        durationMinutes: item['durationMinutes'] as int?,
        questions: _parsePracticeExamQuestions(item['questions']),
      );
    }).toList();
  }

  List<SeedPracticeExamQuestion> _parsePracticeExamQuestions(Object? value) {
    if (value is! List) {
      throw const FormatException('Practice exam questions must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException(
          'Each practice exam question must be an object.',
        );
      }

      return SeedPracticeExamQuestion(
        markdownText: item['markdownText'] as String,
        explanationMarkdown: item['explanationMarkdown'] as String?,
        subtopicReference: _parseSubtopicReference(item['subtopic']),
        answerOptions: _parseAnswerOptions(item['answerOptions']),
      );
    }).toList();
  }

  SeedSubtopicReference? _parseSubtopicReference(Object? value) {
    if (value == null) {
      return null;
    }

    if (value is! Map<String, dynamic>) {
      throw const FormatException('Practice exam subtopic must be an object.');
    }

    return SeedSubtopicReference(
      subjectName: value['subject'] as String,
      topicName: value['topic'] as String,
      subtopicName: value['subtopic'] as String,
    );
  }

  List<SeedExamTip> _parseExamTips(Object? value) {
    if (value == null) {
      return [];
    }

    if (value is! List) {
      throw const FormatException('tips must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each exam tip must be an object.');
      }

      return SeedExamTip(
        name: item['name'] as String,
        markdownText: item['markdownText'] as String,
      );
    }).toList();
  }

  List<SeedTopic> _parseTopics(Object? value) {
    if (value is! List) {
      throw const FormatException('topics must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each topic must be an object.');
      }

      return SeedTopic(
        name: item['name'] as String,
        subtopics: _parseSubtopics(item),
        quiz: _parseQuiz(item['quiz']),
      );
    }).toList();
  }

  List<SeedSubtopic> _parseSubtopics(Map<String, dynamic> topicJson) {
    final value = topicJson['subtopics'];

    if (value == null) {
      return [
        SeedSubtopic(
          name: 'General',
          studyNotes: _parseStudyNotes(topicJson['studyNotes']),
          flashcards: _parseFlashcards(topicJson['flashcards']),
        ),
      ];
    }

    if (value is! List) {
      throw const FormatException('subtopics must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each subtopic must be an object.');
      }

      return SeedSubtopic(
        name: item['name'] as String,
        studyNotes: _parseStudyNotes(item['studyNotes']),
        flashcards: _parseFlashcards(item['flashcards']),
      );
    }).toList();
  }

  List<SeedFlashcard> _parseFlashcards(Object? value) {
    if (value == null) {
      return [];
    }

    if (value is! List) {
      throw const FormatException('flashcards must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each flashcard must be an object.');
      }

      return SeedFlashcard(
        frontMarkdown: item['frontMarkdown'] as String,
        backMarkdown: item['backMarkdown'] as String,
      );
    }).toList();
  }

  List<SeedStudyNote> _parseStudyNotes(Object? value) {
    if (value == null) {
      return [];
    }

    if (value is! List) {
      throw const FormatException('studyNotes must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each study note must be an object.');
      }

      return SeedStudyNote(
        name: item['name'] as String,
        markdownText: item['markdownText'] as String,
      );
    }).toList();
  }

  SeedQuiz? _parseQuiz(Object? value) {
    if (value == null) {
      return null;
    }

    if (value is! Map<String, dynamic>) {
      throw const FormatException('quiz must be an object.');
    }

    return SeedQuiz(
      name: value['name'] as String,
      questions: _parseQuestions(value['questions']),
    );
  }

  List<SeedQuestion> _parseQuestions(Object? value) {
    if (value is! List) {
      throw const FormatException('questions must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each question must be an object.');
      }

      return SeedQuestion(
        markdownText: item['markdownText'] as String,
        subtopicName: (item['subtopic'] ?? item['subtopicName']) as String?,
        explanationMarkdown: item['explanationMarkdown'] as String?,
        answerOptions: _parseAnswerOptions(item['answerOptions']),
      );
    }).toList();
  }

  List<SeedAnswerOption> _parseAnswerOptions(Object? value) {
    if (value is! List) {
      throw const FormatException('answerOptions must be a list.');
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Each answer option must be an object.');
      }

      return SeedAnswerOption(
        markdownText: item['markdownText'] as String,
        isCorrect: item['isCorrect'] as bool,
      );
    }).toList();
  }
}
