import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/assessment_issue_message.dart';
import 'package:frontend/features/quiz/application/controllers/quizzes_controller.dart';
import 'package:frontend/features/quiz/domain/models/quiz.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/quiz/application/providers/quizzes_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/subtopics_stream_provider.dart';
import 'package:frontend/features/quiz/application/providers/validate_quiz_can_start_provider.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_play_screen.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_questions_screen.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_subtopic_selection_sheet.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/l10n/app_localizations.dart';

class QuizzesScreen extends ConsumerStatefulWidget {
  const QuizzesScreen({super.key, required this.topic});

  final Topic topic;

  @override
  ConsumerState<QuizzesScreen> createState() {
    return _QuizzesScreenState();
  }
}

class _QuizzesScreenState extends ConsumerState<QuizzesScreen> {
  bool _useSideBySide(BoxConstraints constraints) =>
      constraints.maxWidth >= 600 && constraints.maxHeight < 500;

  bool _useCompactCard(BoxConstraints constraints) =>
      ResponsiveBreakpoints.isTabletOrWider(constraints.maxWidth) ||
      _useSideBySide(constraints);

  Future<void> _createQuiz() async {
    await ref
        .read(quizzesControllerProvider(widget.topic.id))
        .addQuiz(name: widget.topic.name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(AppLocalizations.of(context).quizSuccessfullyCreated),
    );
  }

  Future<void> _startQuiz(Quiz quiz) async {
    final subtopics = await ref.read(
      subtopicsStreamProvider(widget.topic.id).future,
    );

    if (!mounted) {
      return;
    }

    if (subtopics.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          appErrorSnackBar(AppLocalizations.of(context).createASubtopicFirst),
        );
      return;
    }

    final selectedSubtopicIds = await showModalBottomSheet<Set<String>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => QuizSubtopicSelectionSheet(subtopics: subtopics),
    );

    if (!mounted || selectedSubtopicIds == null) {
      return;
    }

    final validateQuizCanStart = ref.read(validateQuizCanStartProvider);

    final errorMessage = await validateQuizCanStart(
      quiz.id,
      selectedSubtopicIds: selectedSubtopicIds,
    );

    if (!mounted) {
      return;
    }

    if (errorMessage != null) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        appErrorSnackBar(
          assessmentIssueMessage(AppLocalizations.of(context), errorMessage),
        ),
      );

      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizPlayScreen(
          quiz: quiz,
          selectedSubtopicIds: selectedSubtopicIds,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final quizzesAsync = ref.watch(quizzesStreamProvider(widget.topic.id));
    final appBarTheme = Theme.of(context).appBarTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final quizContentColor = isDarkMode
        ? colorScheme.onSurface
        : colorScheme.secondaryContainer;

    final quizCardColor = isDarkMode
        ? colorScheme.surfaceContainerHigh
        : (appBarTheme.backgroundColor ?? colorScheme.primary);

    final mainContent = quizzesAsync.when(
      error: (error, stackTrace) =>
          Center(child: Text(AppLocalizations.of(context).couldNotLoadQuiz)),
      loading: () => const Center(child: CircularProgressIndicator()),
      data: (quiz) {
        if (quiz == null) {
          return EmptyStateMessage(
            icon: Icons.quiz_outlined,
            title: AppLocalizations.of(context).noQuizYet,
            message: AppLocalizations.of(
              context,
            ).createYourFirstQuizForThisTopic,
            buttonText: AppLocalizations.of(context).createQuiz,
            onPressed: _createQuiz,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final isCompactHeight = constraints.maxHeight < 360;
            final useSideBySide = _useSideBySide(constraints);
            final useCompactCard = _useCompactCard(constraints);
            final viewport = MediaQuery.sizeOf(context);
            final useCenteredCard =
                !useSideBySide &&
                ResponsiveBreakpoints.isDesktopOrWider(viewport.width);
            final cardHeight = useCompactCard
                ? null
                : isCompactHeight
                ? constraints.maxHeight.clamp(200.0, 360.0)
                : 360.0;
            final card = SizedBox(
              width: double.infinity,
              height: cardHeight,
              child: Card(
                margin: useCenteredCard ? EdgeInsets.zero : null,
                color: quizCardColor,
                elevation: useCompactCard ? 2 : 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(
                    useCompactCard ? 24 : (isCompactHeight ? 12 : 16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.quiz,
                        size: useCompactCard ? 48 : (isCompactHeight ? 56 : 80),
                        color: isDarkMode
                            ? colorScheme.primary
                            : quizContentColor,
                      ),
                      SizedBox(
                        height: useCompactCard || isCompactHeight ? 16 : 48,
                      ),
                      Text(
                        quiz.name,
                        textAlign: TextAlign.center,
                        maxLines: isCompactHeight ? 3 : 4,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: isCompactHeight ? 18 : 20,
                          fontWeight: FontWeight.bold,
                          color: quizContentColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
            final startButton = FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: isDarkMode
                    ? colorScheme.primary
                    : (appBarTheme.backgroundColor ?? colorScheme.primary),
                foregroundColor: isDarkMode
                    ? colorScheme.onPrimary
                    : (appBarTheme.foregroundColor ?? colorScheme.onPrimary),
              ),
              onPressed: () {
                _startQuiz(quiz);
              },
              child: Text(AppLocalizations.of(context).startQuiz),
            );
            final manageButton = FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                backgroundColor:
                    appBarTheme.backgroundColor ?? colorScheme.primary,
                foregroundColor:
                    appBarTheme.foregroundColor ?? colorScheme.onPrimary,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizQuestionsScreen(quiz: quiz),
                  ),
                );
              },
              label: Text(AppLocalizations.of(context).manageQuestions),
              icon: const Icon(Icons.settings),
            );
            final actions = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                startButton,
                SizedBox(height: useCompactCard ? 8 : 24),
                manageButton,
              ],
            );

            if (useCenteredCard) {
              const bottomPadding = 20.0;
              final aspectRatio = viewport.aspectRatio;
              final width = math.min(
                math.min(viewport.width * 0.5, 900.0),
                math.min(
                  constraints.maxWidth,
                  constraints.maxHeight * 0.65 * aspectRatio,
                ),
              );
              return SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: bottomPadding),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - bottomPadding,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: width,
                          maxWidth: width,
                          minHeight: width / aspectRatio,
                        ),
                        child: card,
                      ),
                      const SizedBox(height: 20),
                      SizedBox(width: 280, child: actions),
                    ],
                  ),
                ),
              );
            }

            if (useSideBySide) {
              return SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Expanded(child: card),
                    const SizedBox(width: 20),
                    SizedBox(width: 280, child: actions),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  if (useCompactCard)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: card,
                    )
                  else
                    card,
                  SizedBox(height: useCompactCard ? 16 : 36),
                  if (useCompactCard)
                    SizedBox(width: 280, child: actions)
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: actions,
                    ),
                ],
              ),
            );
          },
        );
      },
    );

    return ResponsiveContent(
      maxWidth: 960,
      padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!_useCompactCard(constraints)) ...[
                Center(
                  child: Text(
                    AppLocalizations.of(context).quiz,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
              Expanded(child: mainContent),
            ],
          );
        },
      ),
    );
  }
}
