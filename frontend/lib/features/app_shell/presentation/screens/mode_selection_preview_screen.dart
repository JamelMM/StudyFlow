import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/app_shell/presentation/widgets/subject_selection_dialog.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_stream_provider.dart';
import 'package:frontend/features/exam/presentation/screens/exam_sections_screen.dart';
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

class ModeSelectionPreviewScreen extends ConsumerStatefulWidget {
  const ModeSelectionPreviewScreen({super.key});

  @override
  ConsumerState<ModeSelectionPreviewScreen> createState() =>
      _ModeSelectionPreviewScreenState();
}

class _ModeSelectionPreviewScreenState
    extends ConsumerState<ModeSelectionPreviewScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Set<String> _selectedQuizSubjectIds = {};
  Set<String> _selectedFlashcardSubjectIds = {};

  static const _modes = [
    _WorkspaceMode(
      label: 'Study',
      title: 'Study Mode',
      subtitle: 'Organize knowledge and continue learning.',
      icon: Icons.auto_stories_outlined,
      lightBackground: Color(0xFFDCE5FF),
      lightForeground: Color(0xFF304C89),
      darkBackground: Color(0xFF263A6B),
      darkForeground: Color(0xFFE0E7FF),
    ),
    _WorkspaceMode(
      label: 'Quizzes',
      title: 'Quizzes',
      subtitle: 'Practice a topic in a few focused minutes.',
      icon: Icons.quiz_outlined,
      lightBackground: Color(0xFFD8F0E8),
      lightForeground: Color(0xFF155E52),
      darkBackground: Color(0xFF143D35),
      darkForeground: Color(0xFFC9F4E6),
    ),
    _WorkspaceMode(
      label: 'Cards',
      title: 'Karteikarten',
      subtitle: 'Review what is ready and strengthen your memory.',
      icon: Icons.style_outlined,
      lightBackground: Color(0xFFFFE7A8),
      lightForeground: Color(0xFF704800),
      darkBackground: Color(0xFF493712),
      darkForeground: Color(0xFFFFE7A8),
    ),
    _WorkspaceMode(
      label: 'Exams',
      title: 'Exam Mode',
      subtitle: 'Simulate exams and understand your results.',
      icon: Icons.assignment_outlined,
      lightBackground: Color(0xFFDDE3EA),
      lightForeground: Color(0xFF344054),
      darkBackground: Color(0xFF2D3642),
      darkForeground: Color(0xFFE7ECF2),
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
          subtopicName: 'Cards of the day',
          initialIndex: initialIndex,
          sessionMode: FlashcardSessionMode.browse,
        ),
      ),
    );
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
    final subjectsAsync = ref.watch(subjectsStreamProvider);
    final flashcardsAsync = ref.watch(allFlashcardsStreamProvider);
    final subtopicsAsync = ref.watch(allSubtopicsStreamProvider);
    final topicsAsync = ref.watch(allTopicsStreamProvider);
    final quizzesAsync = ref.watch(allQuizzesStreamProvider);
    final examSectionsCount = _countItems(
      ref.watch(examSectionsStreamProvider),
    );
    final reviewCount = _countItems(ref.watch(flashcardReviewQueueProvider));
    final currentMode = _modes[_currentPage];
    final dailyNotesAsync = ref.watch(dailyStudyNotesProvider);

    final subjects = subjectsAsync.asData?.value;
    final flashcards = flashcardsAsync.asData?.value;
    final subtopics = subtopicsAsync.asData?.value;
    final topics = topicsAsync.asData?.value;
    final quizzes = quizzesAsync.asData?.value;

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

    return Scaffold(
      appBar: AppBar(
        title: const Text('StudyFlow'),
        actions: [
          IconButton(
            tooltip: 'Import JSON file',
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
        child: Column(
          children: [
            _ModeSelector(
              modes: _modes,
              selectedIndex: _currentPage,
              mode: currentMode,
              onSelected: _selectPage,
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) => setState(() => _currentPage = page),
                children: [
                  _WorkspacePage(
                    mode: _modes[0],
                    actionLabel: 'Open study library',
                    onAction: () => _open(context, const SubjectScreen()),
                    sections: [
                      _WorkspaceSection(
                        title: 'Today\'s study notes',
                        groupChildren: false,
                        children: [
                          dailyNotesAsync.when(
                            data: (notes) {
                              if (notes.isEmpty) {
                                return const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Text('No study notes yet.'),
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
                                              'Unknown subtopic',
                                          loading: () => 'Loading subtopic...',
                                          error: (error, stackTrace) =>
                                              'Could not load recent notes.',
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
                            error: (error, stackTrace) => const Padding(
                              padding: EdgeInsets.all(16),
                              child: Text('Could not load recent notes.'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  _WorkspacePage(
                    mode: _modes[1],
                    actionLabel: 'Open quiz library',
                    onAction: () => _open(context, const QuizLibraryScreen()),
                    sections: [
                      _WorkspaceSection(
                        title: 'Quiz subjects',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.tune,
                            title: _selectedQuizSubjectIds.isEmpty
                                ? 'All subjects'
                                : '${_selectedQuizSubjectIds.length} ${_selectedQuizSubjectIds.length == 1 ? 'subject' : 'subjects'} selected',
                            subtitle: 'Choose what appears in today\'s quizzes',
                            onTap: subjects == null
                                ? null
                                : () => _chooseQuizSubjects(subjects),
                          ),
                        ],
                      ),
                      _WorkspaceSection(
                        title: 'Quizzes of the day',
                        groupChildren: false,
                        separateChildren: true,
                        children: dailyQuizzes == null
                            ? const [
                                _WorkspaceTile(
                                  icon: Icons.hourglass_top,
                                  title: 'Loading quizzes',
                                  subtitle: 'Preparing today\'s selection',
                                ),
                              ]
                            : dailyQuizzes.isEmpty
                            ? const [
                                _WorkspaceTile(
                                  icon: Icons.quiz_outlined,
                                  title: 'No quizzes available',
                                  subtitle: 'Try another subject selection',
                                ),
                              ]
                            : [
                                for (final quiz in dailyQuizzes)
                                  _WorkspaceTile(
                                    icon: Icons.quiz_outlined,
                                    title: quiz.name,
                                    subtitle:
                                        _findTopic(
                                          topics!,
                                          quiz.topicId,
                                        )?.name ??
                                        'Unknown topic',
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
                    ],
                  ),
                  _WorkspacePage(
                    mode: _modes[2],
                    actionLabel: 'Open flashcard library',
                    onAction: () =>
                        _open(context, const FlashcardLibraryScreen()),
                    sections: [
                      _WorkspaceSection(
                        title: 'Ready to review',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.schedule,
                            title: reviewCount == null
                                ? 'Loading review queue'
                                : '$reviewCount ${reviewCount == 1 ? 'card' : 'cards'} ready',
                            subtitle: 'Scheduled and new cards',
                            onTap: () =>
                                _open(context, const FlashcardReviewScreen()),
                          ),
                        ],
                      ),
                      _WorkspaceSection(
                        title: 'Card subjects',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.tune,
                            title: _selectedFlashcardSubjectIds.isEmpty
                                ? 'All subjects'
                                : '${_selectedFlashcardSubjectIds.length} ${_selectedFlashcardSubjectIds.length == 1 ? 'subject' : 'subjects'} selected',
                            subtitle: 'Choose what appears in today\'s cards',
                            onTap: subjects == null
                                ? null
                                : () => _chooseFlashcardSubjects(subjects),
                          ),
                        ],
                      ),
                      _WorkspaceSection(
                        title: 'Cards of the day',
                        groupChildren: false,
                        separateChildren: true,
                        children: dailyCards == null
                            ? const [
                                _WorkspaceTile(
                                  icon: Icons.hourglass_top,
                                  title: 'Loading flashcards',
                                  subtitle: 'Preparing today\'s selection',
                                ),
                              ]
                            : dailyCards.isEmpty
                            ? const [
                                _WorkspaceTile(
                                  icon: Icons.style_outlined,
                                  title: 'No flashcards available',
                                  subtitle: 'Try another subject selection',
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
                                    subtitle:
                                        'Card ${index + 1} of ${dailyCards.length} today',
                                    onTap: () => _openDailyFlashcards(
                                      dailyCards,
                                      initialIndex: index,
                                    ),
                                  ),
                              ],
                      ),
                    ],
                  ),
                  _WorkspacePage(
                    mode: _modes[3],
                    actionLabel: 'Open exam library',
                    onAction: () => _open(context, const ExamSectionsScreen()),
                    sections: [
                      _WorkspaceSection(
                        title: 'Your exams',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.inventory_2_outlined,
                            title: examSectionsCount == null
                                ? 'Loading exam sections'
                                : '$examSectionsCount ${examSectionsCount == 1 ? 'section' : 'sections'}',
                            subtitle: 'Practice exams, tips and history',
                            onTap: () =>
                                _open(context, const ExamSectionsScreen()),
                          ),
                        ],
                      ),
                      const _WorkspaceSection(
                        title: 'Recent activity',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.history,
                            title: 'Exam history',
                            subtitle: 'Your latest attempts will appear here',
                          ),
                          _WorkspaceTile(
                            icon: Icons.trending_up,
                            title: 'Weak topics',
                            subtitle: 'Areas that need more practice',
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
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
    required this.mode,
    required this.onSelected,
  });

  final List<_WorkspaceMode> modes;
  final int selectedIndex;
  final _WorkspaceMode mode;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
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
                      Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: itemForeground,
                          fontSize: 12,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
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
      cardTheme: baseTheme.cardTheme.copyWith(color: modeBackground),
      iconTheme: baseTheme.iconTheme.copyWith(color: modeForeground),
      listTileTheme: baseTheme.listTileTheme.copyWith(
        iconColor: modeForeground,
        textColor: modeForeground,
      ),
      dividerTheme: baseTheme.dividerTheme.copyWith(
        color: modeForeground.withValues(alpha: 0.22),
      ),
      textTheme: baseTheme.textTheme.copyWith(
        titleMedium: baseTheme.textTheme.titleMedium?.copyWith(
          color: modeForeground,
        ),
      ),
    );

    return ColoredBox(
      color: pageBackground,
      child: Column(
        children: [
          ColoredBox(
            color: pageBackground,
            child: _WorkspaceHeader(
              mode: mode,
              actionLabel: actionLabel,
              onAction: onAction,
            ),
          ),
          Expanded(
            child: ColoredBox(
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
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkspaceHeader extends StatelessWidget {
  const _WorkspaceHeader({
    required this.mode,
    required this.actionLabel,
    required this.onAction,
  });

  final _WorkspaceMode mode;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final background = isDarkMode ? mode.darkBackground : mode.lightBackground;
    final foreground = isDarkMode ? mode.darkForeground : mode.lightForeground;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
      child: SizedBox(
        width: double.infinity,
        height: 170,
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
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(mode.icon, size: 40, color: foreground),
                    const Spacer(),
                    Text(
                      mode.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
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
