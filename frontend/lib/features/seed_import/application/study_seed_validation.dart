import 'package:frontend/features/seed_import/application/seed_input_issue.dart';
import 'package:frontend/features/seed_import/application/study_seed.dart';

class StudySeedValidation {
  const StudySeedValidation();

  SeedInputIssue? validate(StudySeed seed) {
    if (seed.version != 1) {
      return const SeedInputIssue(SeedInputProblem.unsupportedVersion);
    }

    if (seed.subjects.isEmpty && seed.examSections.isEmpty) {
      return const SeedInputIssue(SeedInputProblem.emptySeed);
    }

    final duplicateSubject = _duplicateName(
      seed.subjects.map((subject) => subject.name),
    );
    if (duplicateSubject != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateSubject,
        name: duplicateSubject,
      );
    }

    final duplicateSection = _duplicateName(
      seed.examSections.map((section) => section.name),
    );
    if (duplicateSection != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateSection,
        name: duplicateSection,
      );
    }

    for (final subject in seed.subjects) {
      final subjectError = _validateSubject(subject);

      if (subjectError != null) {
        return subjectError;
      }
    }

    for (final examSection in seed.examSections) {
      final examSectionError = _validateExamSection(examSection);

      if (examSectionError != null) {
        return examSectionError;
      }
    }

    return null;
  }

  SeedInputIssue? _validateExamSection(SeedExamSection examSection) {
    if (examSection.name.trim().isEmpty) {
      return const SeedInputIssue(SeedInputProblem.emptySectionName);
    }

    final duplicateTip = _duplicateName(
      examSection.tips.map((tip) => tip.name),
    );
    if (duplicateTip != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateTip,
        name: duplicateTip,
        parent: examSection.name,
      );
    }

    final duplicateExam = _duplicateName(
      examSection.practiceExams.map((exam) => exam.name),
    );
    if (duplicateExam != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicatePracticeExam,
        name: duplicateExam,
        parent: examSection.name,
      );
    }

    for (final tip in examSection.tips) {
      if (tip.name.trim().isEmpty) {
        return SeedInputIssue(
          SeedInputProblem.emptyTipName,
          name: examSection.name,
        );
      }

      if (tip.markdownText.trim().isEmpty) {
        return SeedInputIssue(SeedInputProblem.emptyTipContent, name: tip.name);
      }
    }

    for (final practiceExam in examSection.practiceExams) {
      final error = _validatePracticeExam(practiceExam, examSection.name);

      if (error != null) {
        return error;
      }
    }

    return null;
  }

  SeedInputIssue? _validatePracticeExam(
    SeedPracticeExam practiceExam,
    String examSectionName,
  ) {
    if (practiceExam.name.trim().isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.emptyExamName,
        name: examSectionName,
      );
    }

    if (practiceExam.passingPercentage < 0 ||
        practiceExam.passingPercentage > 100) {
      return SeedInputIssue(
        SeedInputProblem.invalidPassingPercentage,
        name: practiceExam.name,
      );
    }

    final durationMinutes = practiceExam.durationMinutes;
    if (durationMinutes != null && durationMinutes <= 0) {
      return SeedInputIssue(
        SeedInputProblem.invalidDuration,
        name: practiceExam.name,
      );
    }

    if (practiceExam.questions.isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.examWithoutQuestions,
        name: practiceExam.name,
      );
    }

    final duplicateQuestion = _duplicateName(
      practiceExam.questions.map((question) => question.markdownText),
    );
    if (duplicateQuestion != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateExamQuestion,
        name: practiceExam.name,
      );
    }

    for (final question in practiceExam.questions) {
      if (question.markdownText.trim().isEmpty) {
        return SeedInputIssue(
          SeedInputProblem.emptyExamQuestion,
          name: practiceExam.name,
        );
      }

      final explanation = question.explanationMarkdown;
      if (explanation != null && explanation.trim().isEmpty) {
        return SeedInputIssue(
          SeedInputProblem.emptyExamExplanation,
          name: practiceExam.name,
        );
      }

      final reference = question.subtopicReference;
      if (reference != null &&
          (reference.subjectName.trim().isEmpty ||
              reference.topicName.trim().isEmpty ||
              reference.subtopicName.trim().isEmpty)) {
        return const SeedInputIssue(
          SeedInputProblem.emptyExamSubtopicReference,
        );
      }

      if (question.answerOptions.length < 3) {
        return SeedInputIssue(
          SeedInputProblem.tooFewExamAnswers,
          name: practiceExam.name,
        );
      }

      final duplicateAnswer = _duplicateName(
        question.answerOptions.map((answer) => answer.markdownText),
      );
      if (duplicateAnswer != null) {
        return SeedInputIssue(
          SeedInputProblem.duplicateExamAnswer,
          name: practiceExam.name,
          parent: duplicateAnswer,
        );
      }

      final correctAnswers = question.answerOptions
          .where((answer) => answer.isCorrect)
          .length;
      if (correctAnswers != 1) {
        return SeedInputIssue(
          SeedInputProblem.invalidExamCorrectAnswers,
          name: practiceExam.name,
        );
      }

      if (question.answerOptions.any(
        (answer) => answer.markdownText.trim().isEmpty,
      )) {
        return SeedInputIssue(
          SeedInputProblem.emptyExamAnswer,
          name: practiceExam.name,
        );
      }
    }

    return null;
  }

  SeedInputIssue? _validateSubject(SeedSubject subject) {
    if (subject.name.trim().isEmpty) {
      return const SeedInputIssue(SeedInputProblem.emptySubjectName);
    }

    if (subject.topics.isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.subjectWithoutTopics,
        name: subject.name,
      );
    }

    final duplicateTopic = _duplicateName(
      subject.topics.map((topic) => topic.name),
    );
    if (duplicateTopic != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateTopic,
        name: duplicateTopic,
        parent: subject.name,
      );
    }

    for (final topic in subject.topics) {
      final topicError = _validateTopic(topic, subject.name);

      if (topicError != null) {
        return topicError;
      }
    }

    return null;
  }

  SeedInputIssue? _validateTopic(SeedTopic topic, String subjectName) {
    if (topic.name.trim().isEmpty) {
      return SeedInputIssue(SeedInputProblem.emptyTopicName, name: subjectName);
    }

    if (topic.subtopics.isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.topicWithoutSubtopics,
        name: topic.name,
      );
    }

    final subtopicNames = <String>{};

    for (final subtopic in topic.subtopics) {
      if (subtopic.name.trim().isEmpty) {
        return SeedInputIssue(
          SeedInputProblem.emptySubtopicName,
          name: topic.name,
        );
      }

      final normalizedName = subtopic.name.trim().toLowerCase();

      if (!subtopicNames.add(normalizedName)) {
        return SeedInputIssue(
          SeedInputProblem.duplicateSubtopic,
          name: subtopic.name,
          parent: topic.name,
        );
      }

      for (final note in subtopic.studyNotes) {
        final noteError = _validateStudyNote(note, subtopic.name);

        if (noteError != null) {
          return noteError;
        }
      }

      final duplicateNote = _duplicateName(
        subtopic.studyNotes.map((note) => note.name),
      );
      if (duplicateNote != null) {
        return SeedInputIssue(
          SeedInputProblem.duplicateNote,
          name: duplicateNote,
          parent: subtopic.name,
        );
      }

      final duplicateFlashcard = _duplicateName(
        subtopic.flashcards.map((flashcard) => flashcard.frontMarkdown),
      );
      if (duplicateFlashcard != null) {
        return SeedInputIssue(
          SeedInputProblem.duplicateFlashcard,
          name: duplicateFlashcard,
          parent: subtopic.name,
        );
      }

      for (final flashcard in subtopic.flashcards) {
        if (flashcard.frontMarkdown.trim().isEmpty ||
            flashcard.backMarkdown.trim().isEmpty) {
          return SeedInputIssue(
            SeedInputProblem.emptyFlashcard,
            name: subtopic.name,
          );
        }
      }
    }

    final quiz = topic.quiz;

    if (quiz != null) {
      return _validateQuiz(quiz, topic);
    }

    return null;
  }

  SeedInputIssue? _validateStudyNote(SeedStudyNote note, String subtopicName) {
    if (note.name.trim().isEmpty) {
      return SeedInputIssue(SeedInputProblem.emptyNoteName, name: subtopicName);
    }

    if (note.markdownText.trim().isEmpty) {
      return SeedInputIssue(SeedInputProblem.emptyNoteContent, name: note.name);
    }

    return null;
  }

  SeedInputIssue? _validateQuiz(SeedQuiz quiz, SeedTopic topic) {
    if (quiz.name.trim().isEmpty) {
      return SeedInputIssue(SeedInputProblem.emptyQuizName, name: topic.name);
    }

    if (quiz.questions.isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.quizWithoutQuestions,
        name: quiz.name,
      );
    }

    final duplicateQuestion = _duplicateName(
      quiz.questions.map((question) => question.markdownText),
    );
    if (duplicateQuestion != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateQuizQuestion,
        name: quiz.name,
      );
    }

    for (final question in quiz.questions) {
      final subtopicError = _validateQuestionSubtopic(question, topic);

      if (subtopicError != null) {
        return subtopicError;
      }

      final questionError = _validateQuestion(question, quiz.name);

      if (questionError != null) {
        return questionError;
      }
    }

    return null;
  }

  SeedInputIssue? _validateQuestionSubtopic(
    SeedQuestion question,
    SeedTopic topic,
  ) {
    final subtopicName = question.subtopicName?.trim();

    if (subtopicName == null || subtopicName.isEmpty) {
      if (topic.subtopics.length == 1) {
        return null;
      }

      return SeedInputIssue(
        SeedInputProblem.missingQuestionSubtopic,
        name: topic.name,
      );
    }

    final exists = topic.subtopics.any(
      (subtopic) =>
          subtopic.name.trim().toLowerCase() == subtopicName.toLowerCase(),
    );

    if (!exists) {
      return SeedInputIssue(
        SeedInputProblem.unknownQuestionSubtopic,
        name: subtopicName,
        parent: topic.name,
      );
    }

    return null;
  }

  SeedInputIssue? _validateQuestion(SeedQuestion question, String quizName) {
    if (question.markdownText.trim().isEmpty) {
      return SeedInputIssue(SeedInputProblem.emptyQuizQuestion, name: quizName);
    }

    final explanationMarkdown = question.explanationMarkdown;

    if (explanationMarkdown != null && explanationMarkdown.trim().isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.emptyQuizExplanation,
        name: quizName,
      );
    }

    if (question.answerOptions.isEmpty) {
      return SeedInputIssue(
        SeedInputProblem.quizQuestionWithoutAnswers,
        name: quizName,
      );
    }

    final correctAnswersCount = question.answerOptions
        .where((answerOption) => answerOption.isCorrect)
        .length;

    if (correctAnswersCount == 0) {
      return SeedInputIssue(
        SeedInputProblem.quizQuestionWithoutCorrectAnswer,
        name: quizName,
      );
    }

    if (correctAnswersCount > 1) {
      return SeedInputIssue(
        SeedInputProblem.quizQuestionWithExtraCorrectAnswers,
        name: quizName,
      );
    }

    for (final answerOption in question.answerOptions) {
      if (answerOption.markdownText.trim().isEmpty) {
        return SeedInputIssue(SeedInputProblem.emptyQuizAnswer, name: quizName);
      }
    }

    final duplicateAnswer = _duplicateName(
      question.answerOptions.map((answer) => answer.markdownText),
    );
    if (duplicateAnswer != null) {
      return SeedInputIssue(
        SeedInputProblem.duplicateQuizAnswer,
        name: quizName,
        parent: duplicateAnswer,
      );
    }

    return null;
  }

  String? _duplicateName(Iterable<String> values) {
    final normalizedValues = <String>{};
    for (final value in values) {
      final normalized = value.trim().toLowerCase();
      if (!normalizedValues.add(normalized)) {
        return value.trim();
      }
    }
    return null;
  }
}
