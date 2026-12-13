import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/controllers/subtopics_controller.dart';
import 'package:frontend/features/study_content/application/providers/subtopics_stream_provider.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_controller_provider.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_form.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcards_screen.dart';
import 'package:frontend/features/study_content/presentation/screens/new_subtopic.dart';
import 'package:frontend/features/quiz/presentation/screens/quizzes_screen.dart';
import 'package:frontend/features/study_content/presentation/screens/subtopics_screen.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/l10n/app_localizations.dart';

class TopicDetailScreen extends ConsumerStatefulWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    this.initialPageIndex = 0,
  });

  final Topic topic;
  final int initialPageIndex;

  @override
  ConsumerState<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends ConsumerState<TopicDetailScreen> {
  late int _selectedPageIndex;

  @override
  void initState() {
    super.initState();
    _selectedPageIndex = widget.initialPageIndex;
  }

  void _onSelectedPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _openAddSubtopicOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      builder: (ctx) => NewSubtopic(onAddSubtopic: _addSubtopic),
    );
  }

  Future<void> _addSubtopic(String name) async {
    await ref
        .read(subtopicsControllerProvider(widget.topic.id))
        .addSubtopic(name: name);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(
        AppLocalizations.of(context).subtopicSuccessfullyCreated,
      ),
    );
  }

  Future<void> _addFlashcard(
    String subtopicId,
    String frontMarkdown,
    String backMarkdown,
  ) async {
    await ref
        .read(flashcardsControllerProvider(subtopicId))
        .addFlashcard(frontMarkdown: frontMarkdown, backMarkdown: backMarkdown);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).flashcardSuccessfullyCreated,
        ),
      );
  }

  Future<void> _openAddFlashcardOverlay() async {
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

    final selectedSubtopic = subtopics.length == 1
        ? subtopics.single
        : await showDialog<Subtopic>(
            context: context,
            builder: (context) => SimpleDialog(
              title: Text(AppLocalizations.of(context).chooseASubtopic),
              children: [
                for (final subtopic in subtopics)
                  SimpleDialogOption(
                    onPressed: () => Navigator.pop(context, subtopic),
                    child: Text(subtopic.name),
                  ),
              ],
            ),
          );

    if (!mounted || selectedSubtopic == null) {
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => FlashcardForm(
        onSubmit: (frontMarkdown, backMarkdown) =>
            _addFlashcard(selectedSubtopic.id, frontMarkdown, backMarkdown),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      SubtopicsScreen(
        topic: widget.topic,
        onAddSubtopicPressed: _openAddSubtopicOverlay,
      ),
      QuizzesScreen(topic: widget.topic),
      FlashcardsScreen(
        topicId: widget.topic.id,
        collectionName: widget.topic.name,
        onAddFlashcardPressed: _openAddFlashcardOverlay,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.topic.name),
        actions: [
          if (_selectedPageIndex != 1)
            IconButton(
              tooltip: _selectedPageIndex == 0
                  ? AppLocalizations.of(context).addSubtopic
                  : AppLocalizations.of(context).addFlashcard,
              onPressed: _selectedPageIndex == 0
                  ? _openAddSubtopicOverlay
                  : _openAddFlashcardOverlay,
              icon: const Icon(Icons.add),
            ),
        ],
      ),
      body: IndexedStack(index: _selectedPageIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedPageIndex,
        onTap: _onSelectedPage,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.account_tree_outlined),
            label: AppLocalizations.of(context).subtopics,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: AppLocalizations.of(context).quiz,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.style_outlined),
            activeIcon: Icon(Icons.style),
            label: AppLocalizations.of(context).flashcards,
          ),
        ],
      ),
    );
  }
}
