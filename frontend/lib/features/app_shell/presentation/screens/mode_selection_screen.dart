import 'package:frontend/core/widgets/assessment_issue_message.dart';
import 'package:flutter/material.dart';
import 'package:frontend/features/exam/presentation/widgets/practice_exam_title.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/app_shell/presentation/widgets/subject_selection_dialog.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_stream_provider.dart';
import 'package:frontend/features/exam/application/providers/practice_exams_stream_provider.dart';
import 'package:frontend/features/exam/application/providers/validate_practice_exam_can_start_provider.dart';
import 'package:frontend/features/exam/application/use_cases/select_daily_practice_exam.dart';
import 'package:frontend/features/exam/domain/models/practice_exam.dart';
import 'package:frontend/features/exam/presentation/screens/exam_sections_screen.dart';
import 'package:frontend/features/exam/presentation/screens/exam_attempts_screen.dart';
import 'package:frontend/features/exam/presentation/screens/practice_exam_play_screen.dart';
import 'package:frontend/features/exam/presentation/screens/weak_topics_screen.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_review_queue_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_library_screen.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_review_screen.dart';
import 'package:frontend/features/quiz/application/providers/all_quizzes_stream_provider.dart';
import 'package:frontend/features/quiz/application/use_cases/select_daily_quizzes.dart';
import 'package:frontend/features/quiz/presentation/screens/quiz_library_screen.dart';
import 'package:frontend/features/study_content/application/providers/subtopic_by_id_provider.dart';
import 'package:frontend/features/study_content/domain/models/subject.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/study_content/presentation/screens/note_screen.dart';
import 'package:frontend/features/study_content/presentation/screens/subject_screen.dart';
import 'package:frontend/features/study_content/presentation/screens/topic_detail_screen.dart';
import 'package:frontend/features/seed_import/presentation/import_seed_screen.dart';
import 'package:frontend/features/study_content/application/providers/daily_study_notes_stream_provider.dart';
import 'package:frontend/features/flashcards/domain/services/daily_flashcard_selection_service.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';
import 'package:frontend/features/study_content/application/providers/all_subtopics_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/all_topics_stream_provider.dart';
import 'package:frontend/features/study_content/application/providers/subjects_stream_provider.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/features/settings/presentation/screens/settings_screen.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/study_content/presentation/widgets/recommended_study_notes.dart';

class ModeSelectionScreen extends ConsumerStatefulWidget {
  const ModeSelectionScreen({super.key});

  @override
  ConsumerState<ModeSelectionScreen> createState() =>
      _ModeSelectionScreenState();
}

class _ModeSelectionScreenState extends ConsumerState<ModeSelectionScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Set<String> _selectedQuizSubjectIds = {};
  Set<String> _selectedFlashcardSubjectIds = {};

  List<_WorkspaceMode> _buildModes(AppLocalizations l10n) => [
    _WorkspaceMode(
      label: l10n.study,
      title: l10n.studyMode,
      subtitle: l10n.studyModeSubtitle,
      icon: Icons.auto_stories_outlined,
      lightBackground: Color(0xFFDCE5FF),
      lightForeground: Color(0xFF304C89),
      darkBackground: Color(0xFF2A2E35),
      darkForeground: Color(0xFF9DB4DC),
    ),
    _WorkspaceMode(
      label: l10n.quizzes,
      title: l10n.quizzes,
      subtitle: l10n.quizzesSubtitle,
      icon: Icons.quiz_outlined,
      lightBackground: Color(0xFFD8F0E8),
      lightForeground: Color(0xFF155E52),
      darkBackground: Color(0xFF2A2E35),
      darkForeground: Color(0xFFA2BEAD),
    ),
    _WorkspaceMode(
      label: l10n.cards,
      title: l10n.flashcards,
      subtitle: l10n.flashcardsSubtitle,
      icon: Icons.style_outlined,
      lightBackground: Color(0xFFFFE7A8),
      lightForeground: Color(0xFF704800),
      darkBackground: Color(0xFF2A2E35),
      darkForeground: Color(0xFFD5B987),
    ),
    _WorkspaceMode(
      label: l10n.exams,
      title: l10n.examMode,
      subtitle: l10n.examModeSubtitle,
      icon: Icons.assignment_outlined,
      lightBackground: Color(0xFFDDE3EA),
      lightForeground: Color(0xFF344054),
      darkBackground: Color(0xFF2A2E35),
      darkForeground: Color(0xFFB8BCCC),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int? _countItems<T>(AsyncValue<List<T>> value) {
    return value.when(
      data: (items) => items.length,
      error: (error, stackTrace) => null,
      loading: () => null,
    );
  }

  void _selectPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  Future<void> _chooseQuizSubjects(List<Subject> subjects) async {
    final selectedSubjectIds = await showDialog<Set<String>>(
      context: context,
      builder: (context) => SubjectSelectionDialog(
        subjects: subjects,
        initialSelectedSubjectIds: _selectedQuizSubjectIds,
      ),
    );

    if (!mounted || selectedSubjectIds == null) {
      return;
    }

    setState(() => _selectedQuizSubjectIds = selectedSubjectIds);
  }

  Future<void> _chooseFlashcardSubjects(List<Subject> subjects) async {
    final selectedSubjectIds = await showDialog<Set<String>>(
      context: context,
      builder: (context) => SubjectSelectionDialog(
        subjects: subjects,
        initialSelectedSubjectIds: _selectedFlashcardSubjectIds,
      ),
    );

    if (!mounted || selectedSubjectIds == null) {
      return;
    }

    setState(() => _selectedFlashcardSubjectIds = selectedSubjectIds);
  }

  void _openDailyFlashcards(
    List<Flashcard> dailyCards, {
    int initialIndex = 0,
  }) {
    if (dailyCards.isEmpty) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FlashcardStudyScreen(
          flashcards: dailyCards,
          subtopicName: AppLocalizations.of(context).cardsOfTheDay,
          initialIndex: initialIndex,
          sessionMode: FlashcardSessionMode.browse,
        ),
      ),
    );
  }

  Future<void> _startPracticeExam(PracticeExam practiceExam) async {
    try {
      final validatePracticeExamCanStart = ref.read(
        validatePracticeExamCanStartProvider,
      );
      final errorMessage = await validatePracticeExamCanStart(practiceExam.id);

      if (!mounted) {
        return;
      }

      if (errorMessage != null) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            appErrorSnackBar(
              assessmentIssueMessage(
                AppLocalizations.of(context),
                errorMessage,
              ),
            ),
          );
        return;
      }

      _open(context, PracticeExamPlayScreen(practiceExam: practiceExam));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            appErrorSnackBar(AppLocalizations.of(context).couldNotStartExam),
          );
      }
    }
  }

  Topic? _findTopic(List<Topic> topics, String topicId) {
    for (final topic in topics) {
      if (topic.id == topicId) {
        return topic;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final modes = _buildModes(l10n);
    final subjectsAsync = ref.watch(subjectsStreamProvider);
    final flashcardsAsync = ref.watch(allFlashcardsStreamProvider);
    final subtopicsAsync = ref.watch(allSubtopicsStreamProvider);
    final topicsAsync = ref.watch(allTopicsStreamProvider);
    final quizzesAsync = ref.watch(allQuizzesStreamProvider);
    final examSectionsAsync = ref.watch(examSectionsStreamProvider);
    final reviewCount = _countItems(ref.watch(flashcardReviewQueueProvider));
    final dailyNotesAsync = ref.watch(dailyStudyNotesProvider);

    final subjects = subjectsAsync.asData?.value;
    final flashcards = flashcardsAsync.asData?.value;
    final subtopics = subtopicsAsync.asData?.value;
    final topics = topicsAsync.asData?.value;
    final quizzes = quizzesAsync.asData?.value;
    final examSections = examSectionsAsync.asData?.value;
    List<PracticeExam>? practiceExams;

    if (examSections != null) {
      final loadedPracticeExams = <PracticeExam>[];
      var allSectionsLoaded = true;

      for (final section in examSections) {
        final sectionExams = ref
            .watch(practiceExamsStreamProvider(section.id))
            .asData
            ?.value;

        if (sectionExams == null) {
          allSectionsLoaded = false;
          break;
        }

        loadedPracticeExams.addAll(sectionExams);
      }

      practiceExams = allSectionsLoaded ? loadedPracticeExams : null;
    }

    final dailyCards = flashcards == null || subtopics == null || topics == null
        ? null
        : const DailyFlashcardSelectionService().selectCardsForDate(
            flashcards: flashcards,
            subtopics: subtopics,
            topics: topics,
            selectedSubjectIds: _selectedFlashcardSubjectIds,
            date: DateTime.now(),
          );

    final dailyQuizzes = quizzes == null || topics == null
        ? null
        : const SelectDailyQuizzes()(
            quizzes: quizzes,
            topics: topics,
            selectedSubjectIds: _selectedQuizSubjectIds,
            date: DateTime.now(),
          );
    final dailyPracticeExam = practiceExams == null
        ? null
        : const SelectDailyPracticeExam()(
            practiceExams: practiceExams,
            date: DateTime.now(),
          );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            tooltip: l10n.settings,
            onPressed: () => _open(context, const SettingsScreen()),
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            tooltip: l10n.importJsonFile,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ImportSeedScreen(),
                ),
              );
            },
            icon: const Icon(Icons.upload_file),
          ),
        ],
      ),
      body: SafeArea(
        child: _WorkspaceFrame(
          modes: modes,
          selectedIndex: _currentPage,
          onSelected: _selectPage,
          page: PageView(
            controller: _pageController,
            onPageChanged: (page) => setState(() => _currentPage = page),
            children: [
              _WorkspacePage(
                mode: modes[0],
                actionLabel: l10n.openStudyLibrary,
                onAction: () => _open(context, const SubjectScreen()),
                sections: [
                  _WorkspaceSection(
                    title: l10n.notesOfTheDay,
                    groupChildren: false,
                    children: [
                      dailyNotesAsync.when(
                        data: (notes) {
                          if (notes.isEmpty) {
                            final colors = Theme.of(context).colorScheme;
                            final isDark = colors.brightness == Brightness.dark;
                            final importForeground = isDark
                                ? colors.onPrimary
                                : colors.onSecondaryContainer;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Card(
                                  margin: EdgeInsets.zero,
                                  elevation: 3,
                                  shadowColor: Colors.black26,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: ListTile(
                                    leading: const Icon(
                                      Icons.description_outlined,
                                    ),
                                    title: Text(l10n.noStudyNotesYet),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Card(
                                  margin: EdgeInsets.zero,
                                  elevation: 0,
                                  clipBehavior: Clip.antiAlias,
                                  color: isDark
                                      ? colors.primary
                                      : colors.secondaryContainer,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: ListTile(
                                    onTap: () => _open(
                                      context,
                                      const ImportSeedScreen(),
                                    ),
                                    leading: const Icon(
                                      Icons.library_books_outlined,
                                    ),
                                    title: Text(l10n.importStudyMaterial),
                                    trailing: const Icon(Icons.arrow_forward),
                                    textColor: importForeground,
                                    iconColor: importForeground,
                                    titleTextStyle: TextStyle(
                                      color: importForeground,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }

                          return Column(
                            children: [
                              ...notes.map((note) {
                                final subtopicAsync = ref.watch(
                                  subtopicByIdProvider(note.subtopicId),
                                );

                                return Card(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  elevation: 3,
                                  shadowColor: Colors.black26,
                                  clipBehavior: Clip.antiAlias,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: _WorkspaceTile(
                                    icon: Icons.description_outlined,
                                    title: note.name,
                                    subtitle: subtopicAsync.when(
                                      data: (subtopic) =>
                                          subtopic?.name ??
                                          l10n.unknownSubtopic,
                                      loading: () => l10n.loadingSubtopic,
                                      error: (error, stackTrace) =>
                                          l10n.couldNotLoadNotes,
                                    ),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              NoteScreen(note: note),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              }),
                            ],
                          );
                        },
                        loading: () => const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                        error: (error, stackTrace) => Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(l10n.couldNotLoadNotes),
                        ),
                      ),
                    ],
                  ),
                  const PendingStudyReviewSection(),
                ],
              ),
              _WorkspacePage(
                mode: modes[1],
                actionLabel: l10n.openQuizLibrary,
                onAction: () => _open(context, const QuizLibraryScreen()),
                sections: [
                  _WorkspaceSection(
                    title: l10n.quizzesOfTheDay,
                    groupChildren: false,
                    separateChildren: true,
                    children: dailyQuizzes == null
                        ? [
                            _WorkspaceTile(
                              icon: Icons.hourglass_top,
                              title: l10n.loadingQuizzes,
                              subtitle: l10n.preparingTodaySelection,
                            ),
                          ]
                        : dailyQuizzes.isEmpty
                        ? [
                            _WorkspaceTile(
                              icon: Icons.quiz_outlined,
                              title: l10n.noQuizzesAvailable,
                              subtitle: l10n.tryAnotherSubjectSelection,
                            ),
                          ]
                        : [
                            for (final quiz in dailyQuizzes)
                              _WorkspaceTile(
                                icon: Icons.quiz_outlined,
                                title: quiz.name,
                                subtitle:
                                    _findTopic(topics!, quiz.topicId)?.name ??
                                    l10n.unknownTopic,
                                onTap: () {
                                  final topic = _findTopic(
                                    topics,
                                    quiz.topicId,
                                  );
                                  if (topic != null) {
                                    _open(
                                      context,
                                      TopicDetailScreen(
                                        topic: topic,
                                        initialPageIndex: 1,
                                      ),
                                    );
                                  }
                                },
                              ),
                          ],
                  ),
                  _WorkspaceSection(
                    title: l10n.quizSubjects,
                    children: [
                      _WorkspaceTile(
                        icon: Icons.tune,
                        title: _selectedQuizSubjectIds.isEmpty
                            ? l10n.allSubjects
                            : l10n.selectedSubjects(
                                _selectedQuizSubjectIds.length,
                              ),
                        subtitle: l10n.chooseTodayQuizzes,
                        onTap: subjects == null
                            ? null
                            : () => _chooseQuizSubjects(subjects),
                      ),
                    ],
                  ),
                ],
              ),
              _WorkspacePage(
                mode: modes[2],
                actionLabel: l10n.openFlashcardLibrary,
                onAction: () => _open(context, const FlashcardLibraryScreen()),
                sections: [
                  _WorkspaceSection(
                    title: l10n.cardsOfTheDay,
                    groupChildren: false,
                    separateChildren: true,
                    children: dailyCards == null
                        ? [
                            _WorkspaceTile(
                              icon: Icons.hourglass_top,
                              title: l10n.loadingFlashcards,
                              subtitle: l10n.preparingTodaySelection,
                            ),
                          ]
                        : dailyCards.isEmpty
                        ? [
                            _WorkspaceTile(
                              icon: Icons.style_outlined,
                              title: l10n.noFlashcardsAvailable,
                              subtitle: l10n.tryAnotherSubjectSelection,
                            ),
                          ]
                        : [
                            for (
                              var index = 0;
                              index < dailyCards.length && index < 3;
                              index++
                            )
                              _WorkspaceTile(
                                icon: Icons.style_outlined,
                                title: dailyCards[index].frontMarkdown,
                                subtitle: l10n.cardOfToday(
                                  index + 1,
                                  dailyCards.length,
                                ),
                                onTap: () => _openDailyFlashcards(
                                  dailyCards,
                                  initialIndex: index,
                                ),
                              ),
                          ],
                  ),
                  _WorkspaceSection(
                    title: l10n.readyToReview,
                    children: [
                      _WorkspaceTile(
                        icon: Icons.schedule,
                        title: reviewCount == null
                            ? l10n.loadingReviewQueue
                            : l10n.cardsReady(reviewCount),
                        subtitle: l10n.scheduledFlashcardReviews,
                        onTap: () =>
                            _open(context, const FlashcardReviewScreen()),
                      ),
                    ],
                  ),
                  _WorkspaceSection(
                    title: l10n.cardSubjects,
                    children: [
                      _WorkspaceTile(
                        icon: Icons.tune,
                        title: _selectedFlashcardSubjectIds.isEmpty
                            ? l10n.allSubjects
                            : l10n.selectedSubjects(
                                _selectedFlashcardSubjectIds.length,
                              ),
                        subtitle: l10n.chooseTodayCards,
                        onTap: subjects == null
                            ? null
                            : () => _chooseFlashcardSubjects(subjects),
                      ),
                    ],
                  ),
                ],
              ),
              _WorkspacePage(
                mode: modes[3],
                actionLabel: l10n.openExamLibrary,
                onAction: () => _open(context, const ExamSectionsScreen()),
                sections: [
                  _WorkspaceSection(
                    title: l10n.recentActivity,
                    children: [
                      _WorkspaceTile(
                        icon: Icons.history,
                        title: l10n.examHistory,
                        subtitle: l10n.latestAttemptsHere,
                        onTap: () =>
                            _open(context, const ExamAttemptsScreen.all()),
                      ),
                      _WorkspaceTile(
                        icon: Icons.trending_up,
                        title: l10n.weakTopics,
                        subtitle: l10n.areasNeedPractice,
                        onTap: () => _open(context, const WeakTopicsScreen()),
                      ),
                    ],
                  ),
                  _WorkspaceSection(
                    title: l10n.examOfTheDay,
                    children: practiceExams == null
                        ? [
                            _WorkspaceTile(
                              icon: Icons.hourglass_top,
                              title: l10n.loadingPracticeExams,
                              subtitle: l10n.preparingTodayExam,
                            ),
                          ]
                        : dailyPracticeExam == null
                        ? [
                            _WorkspaceTile(
                              icon: Icons.assignment_outlined,
                              title: l10n.examOfTheDay,
                              subtitle: l10n.rotatingExamPlaceholder,
                            ),
                          ]
                        : [
                            _WorkspaceTile(
                              icon: Icons.assignment_outlined,
                              title: PracticeExamTitle.labelFor(
                                dailyPracticeExam.name,
                              ),
                              subtitle:
                                  dailyPracticeExam.durationMinutes == null
                                  ? l10n.passPercentage(
                                      dailyPracticeExam.passingPercentage,
                                    )
                                  : l10n.durationAndPass(
                                      dailyPracticeExam.durationMinutes!,
                                      dailyPracticeExam.passingPercentage,
                                    ),
                              onTap: () =>
                                  _startPracticeExam(dailyPracticeExam),
                            ),
                          ],
                  ),
                  _WorkspaceSection(
                    title: l10n.yourExams,
                    children: [
                      _WorkspaceTile(
                        icon: Icons.inventory_2_outlined,
                        title: examSections == null
                            ? l10n.loadingExamSections
                            : l10n.examSections(examSections.length),
                        subtitle: l10n.practiceExamsTipsHistory,
                        onTap: () => _open(context, const ExamSectionsScreen()),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkspaceFrame extends StatelessWidget {
  const _WorkspaceFrame({
    required this.modes,
    required this.selectedIndex,
    required this.onSelected,
    required this.page,
  });

  final List<_WorkspaceMode> modes;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktopOrWider(
      MediaQuery.sizeOf(context).width,
    );
    return Flex(
      direction: isDesktop ? Axis.horizontal : Axis.vertical,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isDesktop)
          _DesktopModeSelector(
            modes: modes,
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          )
        else
          _ModeSelector(
            modes: modes,
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
        Expanded(child: page),
      ],
    );
  }
}

class _DesktopModeSelector extends StatelessWidget {
  const _DesktopModeSelector({
    required this.modes,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_WorkspaceMode> modes;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return SizedBox(
      width: 224,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          children: [
            for (final (index, mode) in modes.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  leading: Icon(mode.icon, size: 22),
                  title: Text(mode.label),
                  selected: index == selectedIndex,
                  selectedColor: isDark
                      ? mode.darkForeground
                      : mode.lightForeground,
                  selectedTileColor: isDark
                      ? mode.darkBackground
                      : mode.lightBackground,
                  onTap: () => onSelected(index),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ModeSelector extends StatelessWidget {
  const _ModeSelector({
    required this.modes,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_WorkspaceMode> modes;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Row(
            children: List.generate(modes.length, (index) {
              final item = modes[index];
              final selected = index == selectedIndex;
              final itemBackground = isDarkMode
                  ? item.darkBackground
                  : item.lightBackground;
              final itemForeground = selected
                  ? isDarkMode
                        ? item.darkForeground
                        : item.lightForeground
                  : colorScheme.onSurfaceVariant;
              return Expanded(
                child: Tooltip(
                  message: item.title,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => onSelected(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      height: 56,
                      decoration: BoxDecoration(
                        color: selected ? itemBackground : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item.icon, size: 23, color: itemForeground),
                          const SizedBox(height: 3),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                item.label,
                                maxLines: 1,
                                style: TextStyle(
                                  color: itemForeground,
                                  fontSize: 12,
                                  fontWeight: selected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _WorkspacePage extends StatelessWidget {
  const _WorkspacePage({
    required this.mode,
    required this.actionLabel,
    required this.onAction,
    required this.sections,
  });

  final _WorkspaceMode mode;
  final String actionLabel;
  final VoidCallback onAction;
  final List<Widget> sections;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final modeBackground = isDarkMode
        ? mode.darkBackground
        : mode.lightBackground;
    final modeForeground = isDarkMode
        ? mode.darkForeground
        : mode.lightForeground;
    final baseTheme = Theme.of(context);
    final pageBackground = baseTheme.scaffoldBackgroundColor;
    final sectionTheme = baseTheme.copyWith(
      cardTheme: baseTheme.cardTheme.copyWith(
        color: isDarkMode ? baseTheme.colorScheme.surface : modeBackground,
      ),
      iconTheme: baseTheme.iconTheme.copyWith(color: modeForeground),
      listTileTheme: baseTheme.listTileTheme.copyWith(
        iconColor: modeForeground,
        textColor: isDarkMode
            ? baseTheme.colorScheme.onSurface
            : modeForeground,
      ),
      dividerTheme: baseTheme.dividerTheme.copyWith(
        color: modeForeground.withValues(alpha: 0.22),
      ),
      textTheme: baseTheme.textTheme.copyWith(
        titleMedium: baseTheme.textTheme.titleMedium?.copyWith(
          color: isDarkMode ? baseTheme.colorScheme.onSurface : modeForeground,
        ),
      ),
    );

    if (ResponsiveBreakpoints.isDesktopOrWider(
      MediaQuery.sizeOf(context).width,
    )) {
      return Theme(
        data: sectionTheme,
        child: LayoutBuilder(
          builder: (context, constraints) {
            const maxPanelWidth = 1520.0;
            const minGutter = 44.0;
            final gutter = ((constraints.maxWidth - maxPanelWidth) / 2).clamp(
              minGutter,
              double.infinity,
            );
            final padding = EdgeInsets.fromLTRB(gutter, 20, gutter, 32);
            const gap = 16.0;
            final availableWidth = constraints.maxWidth - padding.horizontal;
            final columns = availableWidth >= 1480 && sections.length >= 3
                ? 3
                : availableWidth >= 720
                ? 2
                : 1;
            final sectionWidth =
                (availableWidth - gap * (columns - 1)) / columns;
            return ListView(
              padding: padding,
              children: [
                Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  color: modeBackground,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    leading: Icon(mode.icon, size: 28),
                    title: Text(
                      mode.title,
                      style: sectionTheme.textTheme.titleMedium,
                    ),
                    subtitle: Text(mode.subtitle),
                    trailing: const Icon(Icons.arrow_forward, size: 20),
                    onTap: onAction,
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: gap,
                  runSpacing: 24,
                  children: [
                    for (final section in sections)
                      SizedBox(width: sectionWidth, child: section),
                  ],
                ),
              ],
            );
          },
        ),
      );
    }

    return ColoredBox(
      color: pageBackground,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final useLandscapeLayout =
                  constraints.maxWidth >= 700 &&
                  MediaQuery.orientationOf(context) == Orientation.landscape;
              final sectionList = ColoredBox(
                color: pageBackground,
                child: Theme(
                  data: sectionTheme,
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      for (final section in sections) ...[
                        const SizedBox(height: 24),
                        section,
                      ],
                    ],
                  ),
                ),
              );
              final header = ColoredBox(
                color: pageBackground,
                child: _WorkspaceHeader(
                  mode: mode,
                  actionLabel: actionLabel,
                  onAction: onAction,
                  fillHeight: useLandscapeLayout,
                ),
              );

              if (useLandscapeLayout) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 360),
                          child: header,
                        ),
                      ),
                    ),
                    Expanded(flex: 6, child: sectionList),
                  ],
                );
              }

              return Column(
                children: [
                  header,
                  Expanded(child: sectionList),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _WorkspaceHeader extends StatelessWidget {
  const _WorkspaceHeader({
    required this.mode,
    required this.actionLabel,
    required this.onAction,
    this.fillHeight = false,
  });

  final _WorkspaceMode mode;
  final String actionLabel;
  final VoidCallback onAction;
  final bool fillHeight;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final background = isDarkMode ? mode.darkBackground : mode.lightBackground;
    final foreground = isDarkMode
        ? Theme.of(context).colorScheme.onSurface
        : mode.lightForeground;

    return Padding(
      padding: fillHeight
          ? const EdgeInsets.fromLTRB(12, 24, 6, 12)
          : const EdgeInsets.fromLTRB(12, 6, 12, 0),
      child: SizedBox(
        width: double.infinity,
        height: fillHeight ? double.infinity : 170,
        child: Tooltip(
          message: actionLabel,
          child: Card(
            margin: EdgeInsets.zero,
            elevation: 3,
            shadowColor: Colors.black26,
            color: background,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: InkWell(
              onTap: onAction,
              child: Padding(
                padding: EdgeInsets.all(fillHeight ? 16 : 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      mode.icon,
                      size: fillHeight ? 32 : 40,
                      color: isDarkMode ? mode.darkForeground : foreground,
                    ),
                    const Spacer(),
                    Text(
                      mode.title,
                      style:
                          (fillHeight
                                  ? Theme.of(context).textTheme.titleMedium
                                  : Theme.of(context).textTheme.titleLarge)
                              ?.copyWith(
                                color: foreground,
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      mode.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: foreground),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkspaceSection extends StatelessWidget {
  const _WorkspaceSection({
    required this.title,
    required this.children,
    this.groupChildren = true,
    this.separateChildren = false,
  });

  final String title;
  final List<Widget> children;
  final bool groupChildren;
  final bool separateChildren;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),

          if (groupChildren)
            Card(
              margin: EdgeInsets.zero,
              elevation: 3,
              shadowColor: Colors.black26,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  for (var index = 0; index < children.length; index++) ...[
                    children[index],
                    if (index < children.length - 1) const Divider(height: 1),
                  ],
                ],
              ),
            )
          else if (separateChildren)
            Column(
              children: [
                for (var index = 0; index < children.length; index++) ...[
                  Card(
                    margin: EdgeInsets.zero,
                    elevation: 3,
                    shadowColor: Colors.black26,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: children[index],
                  ),
                  if (index < children.length - 1) const SizedBox(height: 12),
                ],
              ],
            )
          else
            Column(children: children),
        ],
      ),
    );
  }
}

class _WorkspaceTile extends StatelessWidget {
  const _WorkspaceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
    );
  }
}

class _WorkspaceMode {
  const _WorkspaceMode({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.lightBackground,
    required this.lightForeground,
    required this.darkBackground,
    required this.darkForeground,
  });

  final String label;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color lightBackground;
  final Color lightForeground;
  final Color darkBackground;
  final Color darkForeground;
}
