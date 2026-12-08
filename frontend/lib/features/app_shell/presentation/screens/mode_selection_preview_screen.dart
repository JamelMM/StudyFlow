import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/exam/application/providers/exam_sections_stream_provider.dart';
import 'package:frontend/features/exam/presentation/screens/exam_sections_screen.dart';
import 'package:frontend/features/flashcards/application/providers/all_flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_review_queue_provider.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_review_screen.dart';
import 'package:frontend/features/study_content/application/providers/subjects_stream_provider.dart';
import 'package:frontend/features/study_content/presentation/screens/subject_screen.dart';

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

  void _showQuizLibraryPreview(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        const SnackBar(
          content: Text('The global quiz library will be connected next.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final subjectsCount = _countItems(ref.watch(subjectsStreamProvider));
    final examSectionsCount = _countItems(
      ref.watch(examSectionsStreamProvider),
    );
    final totalCards = _countItems(ref.watch(allFlashcardsStreamProvider));
    final reviewCount = _countItems(ref.watch(flashcardReviewQueueProvider));
    final currentMode = _modes[_currentPage];

    return Scaffold(
      appBar: AppBar(title: const Text('StudyFlow')),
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
                        title: 'Your study library',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.folder_outlined,
                            title: subjectsCount == null
                                ? 'Loading subjects'
                                : '$subjectsCount ${subjectsCount == 1 ? 'subject' : 'subjects'}',
                            subtitle: 'Topics, subtopics and notes',
                            onTap: () => _open(context, const SubjectScreen()),
                          ),
                        ],
                      ),
                      const _WorkspaceSection(
                        title: 'Recent notes',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.description_outlined,
                            title: 'Encapsulation',
                            subtitle: 'Object-oriented programming',
                          ),
                          _WorkspaceTile(
                            icon: Icons.description_outlined,
                            title: 'E-Commerce models',
                            subtitle: 'Last opened recently',
                          ),
                        ],
                      ),
                    ],
                  ),
                  _WorkspacePage(
                    mode: _modes[1],
                    actionLabel: 'Open quiz library',
                    onAction: () => _showQuizLibraryPreview(context),
                    sections: const [
                      _WorkspaceSection(
                        title: 'Favorite quizzes',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.star_outline,
                            title: 'IT-Grundlagen',
                            subtitle: '6 questions',
                          ),
                          _WorkspaceTile(
                            icon: Icons.star_outline,
                            title: 'OOP Basics',
                            subtitle: 'Quick practice',
                          ),
                        ],
                      ),
                      _WorkspaceSection(
                        title: 'Continue practicing',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.restore,
                            title: 'E-Commerce',
                            subtitle: 'Last played quiz',
                          ),
                        ],
                      ),
                    ],
                  ),
                  _WorkspacePage(
                    mode: _modes[2],
                    actionLabel: 'Open review queue',
                    onAction: () =>
                        _open(context, const FlashcardReviewScreen()),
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
                        title: 'Your collection',
                        children: [
                          _WorkspaceTile(
                            icon: Icons.style_outlined,
                            title: totalCards == null
                                ? 'Loading flashcards'
                                : '$totalCards ${totalCards == 1 ? 'flashcard' : 'flashcards'}',
                            subtitle: 'Organized by topic and subtopic',
                          ),
                          const _WorkspaceTile(
                            icon: Icons.bookmark_outline,
                            title: 'Favorite cards',
                            subtitle: 'Cards you want to keep close',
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
  const _WorkspaceSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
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
          ),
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
