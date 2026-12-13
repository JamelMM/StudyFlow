import 'package:frontend/core/assessment/assessment_issue.dart';
import 'package:frontend/l10n/app_localizations.dart';

String assessmentIssueMessage(AppLocalizations l10n, AssessmentIssue issue) =>
    switch (issue) {
      AssessmentIssue.examNeedsQuestion => l10n.examNeedsQuestion,
      AssessmentIssue.examNeedsAnswerOptions => l10n.examNeedsAnswerOptions(
        minimumPracticeExamAnswerOptions,
      ),
      AssessmentIssue.examNeedsOneCorrect => l10n.examNeedsOneCorrect,
      AssessmentIssue.quizNeedsQuestion => l10n.quizNeedsQuestion,
      AssessmentIssue.selectedSubtopicsNeedQuestions =>
        l10n.selectedSubtopicsNeedQuestions,
      AssessmentIssue.questionNeedsAnswer => l10n.questionNeedsAnswer,
      AssessmentIssue.questionNeedsCorrectAnswer =>
        l10n.questionNeedsCorrectAnswer,
      AssessmentIssue.onlyOneCorrectAnswer => l10n.onlyOneCorrectAnswer,
      AssessmentIssue.maximumQuizAnswers => l10n.maximumQuizAnswers,
    };
