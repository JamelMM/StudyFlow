import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
import 'package:google_fonts/google_fonts.dart';

class QuizzesScreen extends ConsumerStatefulWidget {
  const QuizzesScreen({super.key, required this.topic});

  final Topic topic;

  @override
  ConsumerState<QuizzesScreen> createState() {
    return _QuizzesScreenState();
  }
}

class _QuizzesScreenState extends ConsumerState<QuizzesScreen> {
  Future<void> _createQuiz() async {
    await ref
        .read(quizzesControllerProvider(widget.topic.id))
        .addQuiz(name: widget.topic.name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(appSuccessSnackBar('Quiz successfully created'));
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
        ..showSnackBar(appErrorSnackBar('Create a subtopic first.'));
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(appErrorSnackBar(errorMessage));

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
        ? const Color(0xFF344E41)
        : colorScheme.secondaryContainer;

    final quizCardColor = isDarkMode
        ? const Color.fromARGB(255, 182, 204, 184)
        : (appBarTheme.backgroundColor ?? colorScheme.primary);

    final mainContent = quizzesAsync.when(
      error: (error, stackTrace) =>
          const Center(child: Text('Could not load quiz.')),
      loading: () => const Center(child: CircularProgressIndicator()),
      data: (quiz) {
        if (quiz == null) {
          return EmptyStateMessage(
            icon: Icons.quiz_outlined,
            title: 'No quiz yet.',
            message: 'Create your first quiz for this topic.',
            buttonText: 'Create quiz',
            onPressed: _createQuiz,
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = ResponsiveBreakpoints.isTabletOrWider(
              constraints.maxWidth,
            );
            final useLandscapeLayout =
                constraints.maxWidth >= 600 &&
                constraints.maxWidth > constraints.maxHeight;
            final isCompactHeight = constraints.maxHeight < 360;
            final cardHeight = useLandscapeLayout
                ? constraints.maxHeight
                : isCompactHeight
                ? constraints.maxHeight
                : isWide
                ? 320.0
                : 360.0;
            final card = SizedBox(
              width: double.infinity,
              height: cardHeight,
              child: Card(
                color: quizCardColor,
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(isCompactHeight ? 12 : 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.quiz,
                        size: isCompactHeight ? 56 : 80,
                        color: quizContentColor,
                      ),
                      SizedBox(height: isCompactHeight ? 16 : 48),
                      Text(
                        quiz.name,
                        textAlign: TextAlign.center,
                        maxLines: isCompactHeight ? 3 : 4,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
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
                backgroundColor:
                    appBarTheme.backgroundColor ?? colorScheme.primary,
                foregroundColor:
                    appBarTheme.foregroundColor ?? colorScheme.onPrimary,
              ),
              onPressed: () {
                _startQuiz(quiz);
              },
              child: const Text('Start quiz'),
            );
            final manageButton = FilledButton.tonalIcon(
              style: FilledButton.styleFrom(
                elevation: 24,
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
              label: const Text('Manage questions'),
              icon: const Icon(Icons.settings),
            );
            final actions = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [startButton, const SizedBox(height: 24), manageButton],
            );

            if (useLandscapeLayout) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 3, child: card),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: startButton),
                        const SizedBox(height: 16),
                        Expanded(child: manageButton),
                      ],
                    ),
                  ),
                ],
              );
            }

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 3, child: card),
                  const SizedBox(width: 32),
                  SizedBox(width: 280, child: actions),
                ],
              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  card,
                  const SizedBox(height: 36),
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
      maxWidth: 1100,
      padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final useLandscapeLayout =
              constraints.maxWidth >= 600 &&
              constraints.maxWidth > constraints.maxHeight;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!useLandscapeLayout) ...[
                Center(
                  child: Text(
                    'Quiz',
                    style: GoogleFonts.inter(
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
