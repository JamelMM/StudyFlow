import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/quiz/application/use_cases/quiz_play_data.dart';
import 'package:frontend/features/quiz/domain/models/answer_option.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/quiz/application/providers/load_quiz_play_data_provider.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_result_screen.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/core/widgets/question_explanation_card.dart';
import 'package:frontend/core/widgets/answer_option_markdown.dart';
import 'package:frontend/features/study_content/presentation/widgets/recommended_study_notes.dart';
import 'package:frontend/features/study_content/application/providers/pending_study_review_provider.dart';
import 'package:frontend/l10n/app_localizations.dart';

class QuizPlayScreen extends ConsumerStatefulWidget {
  const QuizPlayScreen({
    super.key,
    required this.quiz,
    required this.selectedSubtopicIds,
  });

  final Quiz quiz;
  final Set<String> selectedSubtopicIds;

  @override
  ConsumerState<QuizPlayScreen> createState() {
    return _QuizPlayScreenState();
  }
}

class _QuizPlayScreenState extends ConsumerState<QuizPlayScreen> {
  int _currentQuestionIndex = 0;
  final Map<String, String> _selectedAnswerOptionIdsByQuestionId = {};
  int _correctAnswersCount = 0;

  void _selectAnswer({
    required String questionId,
    required String subtopicId,
    required AnswerOption answerOption,
  }) {
    if (_selectedAnswerOptionIdsByQuestionId.containsKey(questionId)) {
      return;
    }

    setState(() {
      _selectedAnswerOptionIdsByQuestionId[questionId] = answerOption.id;

      if (answerOption.isCorrect) {
        _correctAnswersCount++;
      }
    });

    if (!answerOption.isCorrect) {
      unawaited(
        ref.read(pendingStudyReviewProvider.notifier).addMissedSubtopics([
          subtopicId,
        ]),
      );
    }
  }

  void _goToPreviousQuestion() {
    if (_currentQuestionIndex == 0) {
      return;
    }

    setState(() {
      _currentQuestionIndex--;
    });
  }

  void _goToNextQuestion(QuizPlayData quizPlayData) {
    final nextQuestionIndex = _currentQuestionIndex + 1;

    if (nextQuestionIndex >= quizPlayData.questions.length) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => QuizResultScreen(
            quiz: widget.quiz,
            correctAnswersCount: _correctAnswersCount,
            totalQuestions: quizPlayData.questions.length,
            selectedSubtopicIds: widget.selectedSubtopicIds,
          ),
        ),
      );
      return;
    }

    setState(() {
      _currentQuestionIndex = nextQuestionIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizPlayDataAsync = ref.watch(quizPlayDataProvider(widget.quiz.id));
    final appBarTheme = Theme.of(context).appBarTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;

    final mainContent = quizPlayDataAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(
        child: Text(AppLocalizations.of(context).couldNotLoadQuizData),
      ),
      data: (quizPlayData) {
        final filteredQuizPlayData = QuizPlayData(
          questions: quizPlayData.questions
              .where(
                (question) =>
                    widget.selectedSubtopicIds.contains(question.subtopicId),
              )
              .toList(),
          answerOptionsByQuestionId: quizPlayData.answerOptionsByQuestionId,
        );

        if (filteredQuizPlayData.questions.isEmpty) {
          return Center(
            child: Text(
              AppLocalizations.of(context).noQuestionsFoundForThisQuiz,
            ),
          );
        }

        final currentQuestion =
            filteredQuizPlayData.questions[_currentQuestionIndex];
        final explanationMarkdown = currentQuestion.explanationMarkdown?.trim();
        final selectedAnswerOptionId =
            _selectedAnswerOptionIdsByQuestionId[currentQuestion.id];
        final hasAnswered = selectedAnswerOptionId != null;

        final currentAnswerOptions =
            filteredQuizPlayData.answerOptionsByQuestionId[currentQuestion
                .id] ??
            [];
        final hasMissedQuestion = currentAnswerOptions.any(
          (answer) => answer.id == selectedAnswerOptionId && !answer.isCorrect,
        );

        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = ResponsiveBreakpoints.isDesktopOrWider(
              constraints.maxWidth,
            );
            final useCenteredLayout =
                ResponsiveBreakpoints.isDesktopOrWider(
                  MediaQuery.sizeOf(context).width,
                ) &&
                constraints.maxHeight >= 500;
            const verticalPadding = 12.0;
            final questionTextColor =
                appBarTheme.foregroundColor ?? colorScheme.onPrimary;
            final questionCard = Card(
              color: isDark
                  ? colorScheme.surfaceContainerHigh
                  : (appBarTheme.backgroundColor ?? colorScheme.primary),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: MarkdownBody(
                  data: currentQuestion.markdownText,
                  styleSheet: MarkdownStyleSheet(
                    tableColumnWidth: readableTableColumnWidth,
                    tableScrollbarThumbVisibility: true,
                    p: GoogleFonts.sourceSans3(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                      color: questionTextColor,
                    ),
                    code: TextStyle(
                      color: questionTextColor,
                      backgroundColor: Colors.transparent,
                    ),
                    listBullet: TextStyle(color: questionTextColor),
                  ),
                ),
              ),
            );
            final answers = ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: currentAnswerOptions.length,
              itemBuilder: (context, index) {
                final answerOption = currentAnswerOptions[index];

                final isSelected = selectedAnswerOptionId == answerOption.id;
                final isCorrect = answerOption.isCorrect;

                final hasFeedbackColor =
                    hasAnswered && (isCorrect || isSelected);
                final cardColor = !hasFeedbackColor
                    ? null
                    : isCorrect
                    ? (isDark
                          ? const Color(0xFF29342D)
                          : const Color(0xFFD1FAE5))
                    : (isDark
                          ? const Color(0xFF382D30)
                          : const Color(0xFFFEE2E2));
                final answerTextColor = hasFeedbackColor
                    ? (isDark ? colorScheme.onSurface : Colors.black)
                    : colorScheme.onPrimaryContainer;
                final answerIconColor = hasAnswered && isCorrect
                    ? (isDark
                          ? const Color(0xFF9AC4AC)
                          : const Color(0xFF2F855A))
                    : hasAnswered && isSelected && !isCorrect
                    ? (isDark ? colorScheme.error : const Color(0xFFB91C1C))
                    : colorScheme.onPrimaryContainer;

                return Card(
                  color: cardColor,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    leading: Icon(
                      hasAnswered && isCorrect
                          ? Icons.check_circle
                          : isDark && hasFeedbackColor
                          ? Icons.cancel_outlined
                          : isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: answerIconColor,
                    ),
                    title: AnswerOptionMarkdown(
                      text: answerOption.markdownText,
                      textColor: answerTextColor,
                      hasFeedback: hasFeedbackColor,
                    ),
                    onTap: () {
                      _selectAnswer(
                        questionId: currentQuestion.id,
                        subtopicId: currentQuestion.subtopicId,
                        answerOption: answerOption,
                      );
                    },
                  ),
                );
              },
            );
            final nextButton = FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: isDark
                    ? colorScheme.primary
                    : (appBarTheme.backgroundColor ?? colorScheme.primary),
                foregroundColor: isDark
                    ? colorScheme.onPrimary
                    : (appBarTheme.foregroundColor ?? colorScheme.onPrimary),
              ),
              onPressed: hasAnswered
                  ? () => _goToNextQuestion(filteredQuizPlayData)
                  : null,
              child: Text(
                _currentQuestionIndex ==
                        filteredQuizPlayData.questions.length - 1
                    ? AppLocalizations.of(context).finishQuiz
                    : AppLocalizations.of(context).nextQuestion,
              ),
            );
            final hasExplanation =
                explanationMarkdown != null && explanationMarkdown.isNotEmpty;
            final explanationSection = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasAnswered && hasExplanation) ...[
                  QuestionExplanationCard(
                    explanationMarkdown: explanationMarkdown,
                  ),
                  const SizedBox(height: 12),
                ],
                if (hasMissedQuestion)
                  ReviewStudyNotesButton(
                    subtopicId: currentQuestion.subtopicId,
                  ),
              ],
            );
            final navigationButtons = SafeArea(
              top: false,
              left: false,
              right: false,
              child: Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _currentQuestionIndex == 0
                            ? null
                            : _goToPreviousQuestion,
                        icon: const Icon(Icons.arrow_back),
                        label: Text(AppLocalizations.of(context).previous),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: nextButton),
                  ],
                ),
              ),
            );

            if (!useCenteredLayout &&
                MediaQuery.orientationOf(context) == Orientation.portrait) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            AppLocalizations.of(context).questionPosition(
                              _currentQuestionIndex + 1,
                              filteredQuizPlayData.questions.length,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          questionCard,
                          const SizedBox(height: 16),
                          answers,
                        ],
                      ),
                    ),
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (hasAnswered) ...[
                            const SizedBox(height: 12),
                            explanationSection,
                          ],
                          navigationButtons,
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            final content = Column(
              mainAxisAlignment: useCenteredLayout
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  AppLocalizations.of(context).questionPosition(
                    _currentQuestionIndex + 1,
                    filteredQuizPlayData.questions.length,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                if (isWide && !useCenteredLayout)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: questionCard),
                      const SizedBox(width: 16),
                      Expanded(child: answers),
                    ],
                  )
                else ...[
                  questionCard,
                  const SizedBox(height: 16),
                  answers,
                ],
                if (hasAnswered) ...[
                  const SizedBox(height: 12),
                  explanationSection,
                ],
                navigationButtons,
              ],
            );
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: verticalPadding),
              child: SingleChildScrollView(
                child: useCenteredLayout
                    ? Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: 840,
                            minHeight:
                                constraints.maxHeight - 2 * verticalPadding,
                          ),
                          child: content,
                        ),
                      )
                    : content,
              ),
            );
          },
        );
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.name)),
      body: SafeArea(
        top: false,
        bottom: false,
        child: ResponsiveContent(
          maxWidth: 1100,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: mainContent,
        ),
      ),
    );
  }
}
