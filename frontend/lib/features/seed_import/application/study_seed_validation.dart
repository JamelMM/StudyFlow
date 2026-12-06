import 'package:frontend/features/seed_import/application/study_seed.dart';

class StudySeedValidation {
  const StudySeedValidation();

  String? validate(StudySeed seed) {
    if (seed.version != 1) {
      return 'Unsupported seed version.';
    }

    if (seed.subjects.isEmpty && seed.examSections.isEmpty) {
      return 'The seed must contain subjects or exam sections.';
    }

    final duplicateSubject = _duplicateName(
      seed.subjects.map((subject) => subject.name),
    );
    if (duplicateSubject != null) {
      return 'Subject "$duplicateSubject" is duplicated.';
    }

    final duplicateSection = _duplicateName(
      seed.examSections.map((section) => section.name),
    );
    if (duplicateSection != null) {
      return 'Exam section "$duplicateSection" is duplicated.';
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

  String? _validateExamSection(SeedExamSection examSection) {
    if (examSection.name.trim().isEmpty) {
      return 'Exam section name cannot be empty.';
    }

    final duplicateTip = _duplicateName(
      examSection.tips.map((tip) => tip.name),
    );
    if (duplicateTip != null) {
      return 'Tip "$duplicateTip" is duplicated in exam section '
          '"${examSection.name}".';
    }

    final duplicateExam = _duplicateName(
      examSection.practiceExams.map((exam) => exam.name),
    );
    if (duplicateExam != null) {
      return 'Practice exam "$duplicateExam" is duplicated in exam section '
          '"${examSection.name}".';
    }

    for (final tip in examSection.tips) {
      if (tip.name.trim().isEmpty) {
        return 'Tip name cannot be empty in exam section "${examSection.name}".';
      }

      if (tip.markdownText.trim().isEmpty) {
        return 'Tip "${tip.name}" cannot have empty markdown text.';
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

  String? _validatePracticeExam(
    SeedPracticeExam practiceExam,
    String examSectionName,
  ) {
    if (practiceExam.name.trim().isEmpty) {
      return 'Practice exam name cannot be empty in exam section '
          '"$examSectionName".';
    }

    if (practiceExam.passingPercentage < 0 ||
        practiceExam.passingPercentage > 100) {
      return 'Practice exam "${practiceExam.name}" must have a passing '
          'percentage between 0 and 100.';
    }

    final durationMinutes = practiceExam.durationMinutes;
    if (durationMinutes != null && durationMinutes <= 0) {
      return 'Practice exam "${practiceExam.name}" must have a positive '
          'duration.';
    }

    if (practiceExam.questions.isEmpty) {
      return 'Practice exam "${practiceExam.name}" must contain at least '
          'one question.';
    }

    final duplicateQuestion = _duplicateName(
      practiceExam.questions.map((question) => question.markdownText),
    );
    if (duplicateQuestion != null) {
      return 'Practice exam "${practiceExam.name}" contains a duplicated '
          'question.';
    }

    for (final question in practiceExam.questions) {
      if (question.markdownText.trim().isEmpty) {
        return 'Question text cannot be empty in practice exam '
            '"${practiceExam.name}".';
      }

      final explanation = question.explanationMarkdown;
      if (explanation != null && explanation.trim().isEmpty) {
        return 'Question explanation cannot be empty in practice exam '
            '"${practiceExam.name}".';
      }

      final reference = question.subtopicReference;
      if (reference != null &&
          (reference.subjectName.trim().isEmpty ||
              reference.topicName.trim().isEmpty ||
              reference.subtopicName.trim().isEmpty)) {
        return 'Practice exam subtopic references cannot contain empty names.';
      }

      if (question.answerOptions.length < 3) {
        return 'Every question in practice exam "${practiceExam.name}" '
            'needs at least 3 answer options.';
      }

      final duplicateAnswer = _duplicateName(
        question.answerOptions.map((answer) => answer.markdownText),
      );
      if (duplicateAnswer != null) {
        return 'Practice exam "${practiceExam.name}" contains duplicated '
            'answer "$duplicateAnswer".';
      }

      final correctAnswers = question.answerOptions
          .where((answer) => answer.isCorrect)
          .length;
      if (correctAnswers != 1) {
        return 'Every question in practice exam "${practiceExam.name}" '
            'needs exactly one correct answer.';
      }

      if (question.answerOptions.any(
        (answer) => answer.markdownText.trim().isEmpty,
      )) {
        return 'Answer text cannot be empty in practice exam '
            '"${practiceExam.name}".';
      }
    }

    return null;
  }

  String? _validateSubject(SeedSubject subject) {
    if (subject.name.trim().isEmpty) {
      return 'Subject name cannot be empty.';
    }

    if (subject.topics.isEmpty) {
      return 'Subject "${subject.name}" must contain at least one topic.';
    }

    final duplicateTopic = _duplicateName(
      subject.topics.map((topic) => topic.name),
    );
    if (duplicateTopic != null) {
      return 'Topic "$duplicateTopic" is duplicated in subject '
          '"${subject.name}".';
    }

    for (final topic in subject.topics) {
      final topicError = _validateTopic(topic, subject.name);

      if (topicError != null) {
        return topicError;
      }
    }

    return null;
  }

  String? _validateTopic(SeedTopic topic, String subjectName) {
    if (topic.name.trim().isEmpty) {
      return 'Topic name cannot be empty in subject "$subjectName".';
    }

    if (topic.subtopics.isEmpty) {
      return 'Topic "${topic.name}" must contain at least one subtopic.';
    }

    final subtopicNames = <String>{};

    for (final subtopic in topic.subtopics) {
      if (subtopic.name.trim().isEmpty) {
        return 'Subtopic name cannot be empty in topic "${topic.name}".';
      }

      final normalizedName = subtopic.name.trim().toLowerCase();

      if (!subtopicNames.add(normalizedName)) {
        return 'Subtopic "${subtopic.name}" is duplicated in topic "${topic.name}".';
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
        return 'Study note "$duplicateNote" is duplicated in subtopic '
            '"${subtopic.name}".';
      }

      final duplicateFlashcard = _duplicateName(
        subtopic.flashcards.map((flashcard) => flashcard.frontMarkdown),
      );
      if (duplicateFlashcard != null) {
        return 'Flashcard "$duplicateFlashcard" is duplicated in subtopic '
            '"${subtopic.name}".';
      }

      for (final flashcard in subtopic.flashcards) {
        if (flashcard.frontMarkdown.trim().isEmpty ||
            flashcard.backMarkdown.trim().isEmpty) {
          return 'Flashcards in subtopic "${subtopic.name}" cannot have '
              'empty front or back text.';
        }
      }
    }

    final quiz = topic.quiz;

    if (quiz != null) {
      return _validateQuiz(quiz, topic);
    }

    return null;
  }

  String? _validateStudyNote(SeedStudyNote note, String subtopicName) {
    if (note.name.trim().isEmpty) {
      return 'Study note name cannot be empty in subtopic "$subtopicName".';
    }

    if (note.markdownText.trim().isEmpty) {
      return 'Study note "${note.name}" cannot have empty markdown text.';
    }

    return null;
  }

  String? _validateQuiz(SeedQuiz quiz, SeedTopic topic) {
    if (quiz.name.trim().isEmpty) {
      return 'Quiz name cannot be empty in topic "${topic.name}".';
    }

    if (quiz.questions.isEmpty) {
      return 'Quiz "${quiz.name}" must contain at least one question.';
    }

    final duplicateQuestion = _duplicateName(
      quiz.questions.map((question) => question.markdownText),
    );
    if (duplicateQuestion != null) {
      return 'Quiz "${quiz.name}" contains a duplicated question.';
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

  String? _validateQuestionSubtopic(SeedQuestion question, SeedTopic topic) {
    final subtopicName = question.subtopicName?.trim();

    if (subtopicName == null || subtopicName.isEmpty) {
      if (topic.subtopics.length == 1) {
        return null;
      }

      return 'Every question in topic "${topic.name}" must specify a subtopic.';
    }

    final exists = topic.subtopics.any(
      (subtopic) =>
          subtopic.name.trim().toLowerCase() == subtopicName.toLowerCase(),
    );

    if (!exists) {
      return 'Question references unknown subtopic "$subtopicName" in topic "${topic.name}".';
    }

    return null;
  }

  String? _validateQuestion(SeedQuestion question, String quizName) {
    if (question.markdownText.trim().isEmpty) {
      return 'Question text cannot be empty in quiz "$quizName".';
    }

    final explanationMarkdown = question.explanationMarkdown;

    if (explanationMarkdown != null && explanationMarkdown.trim().isEmpty) {
      return 'Question explanation cannot be empty in quiz "$quizName".';
    }

    if (question.answerOptions.isEmpty) {
      return 'Every question in quiz "$quizName" needs at least one answer.';
    }

    final correctAnswersCount = question.answerOptions
        .where((answerOption) => answerOption.isCorrect)
        .length;

    if (correctAnswersCount == 0) {
      return 'Every question in quiz "$quizName" needs one correct answer.';
    }

    if (correctAnswersCount > 1) {
      return 'Every question in quiz "$quizName" can only have one correct answer.';
    }

    for (final answerOption in question.answerOptions) {
      if (answerOption.markdownText.trim().isEmpty) {
        return 'Answer text cannot be empty in quiz "$quizName".';
      }
    }

    final duplicateAnswer = _duplicateName(
      question.answerOptions.map((answer) => answer.markdownText),
    );
    if (duplicateAnswer != null) {
      return 'Quiz "$quizName" contains duplicated answer '
          '"$duplicateAnswer".';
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
