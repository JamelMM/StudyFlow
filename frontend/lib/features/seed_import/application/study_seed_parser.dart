import 'dart:convert';

import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';

class StudySeedParser {
  const StudySeedParser();

  StudySeed parse(String jsonText) {
    final decodedJson = jsonDecode(jsonText);

    if (decodedJson is! Map<String, dynamic>) {
      throw const SeedInputIssue(SeedInputProblem.notJsonObject);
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
      throw const SeedInputIssue(SeedInputProblem.subjectsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.subjectNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.sectionsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.sectionNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.examsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.examNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.examQuestionsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.examQuestionNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.examSubtopicNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.tipsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.tipNotObject);
      }

      return SeedExamTip(
        name: item['name'] as String,
        markdownText: item['markdownText'] as String,
      );
    }).toList();
  }

  List<SeedTopic> _parseTopics(Object? value) {
    if (value is! List) {
      throw const SeedInputIssue(SeedInputProblem.topicsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.topicNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.subtopicsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.subtopicNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.flashcardsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.flashcardNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.notesNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.noteNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.quizNotObject);
    }

    return SeedQuiz(
      name: value['name'] as String,
      questions: _parseQuestions(value['questions']),
    );
  }

  List<SeedQuestion> _parseQuestions(Object? value) {
    if (value is! List) {
      throw const SeedInputIssue(SeedInputProblem.questionsNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.questionNotObject);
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
      throw const SeedInputIssue(SeedInputProblem.answersNotList);
    }

    return value.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const SeedInputIssue(SeedInputProblem.answerNotObject);
      }

      return SeedAnswerOption(
        markdownText: item['markdownText'] as String,
        isCorrect: item['isCorrect'] as bool,
      );
    }).toList();
  }
}
