import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/controllers/study_notes_controller.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/presentation/screens/new_study_note.dart';
import 'package:frontend/features/study_content/presentation/screens/study_notes_screen.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_controller_provider.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_form.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcards_screen.dart';

class SubtopicDetailScreen extends ConsumerStatefulWidget {
  const SubtopicDetailScreen({super.key, required this.subtopic});

  final Subtopic subtopic;

  @override
  ConsumerState<SubtopicDetailScreen> createState() =>
      _SubtopicDetailScreenState();
}

class _SubtopicDetailScreenState extends ConsumerState<SubtopicDetailScreen> {
  var _selectedIndex = 0;

  Future<void> _addStudyNote(String title, String markdownText) async {
    await ref
        .read(studyNotesControllerProvider(widget.subtopic.id))
        .addStudyNote(name: title, markdownText: markdownText);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(appSuccessSnackBar('Note successfully created'));
  }

  Future<void> _addFlashcard(String frontMarkdown, String backMarkdown) async {
    await ref
        .read(flashcardsControllerProvider(widget.subtopic.id))
        .addFlashcard(frontMarkdown: frontMarkdown, backMarkdown: backMarkdown);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(appSuccessSnackBar('Flashcard successfully created'));
  }

  void _openAddStudyNoteOverlay() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => NewStudyNote(onAddNote: _addStudyNote),
    );
  }

  void _openAddFlashcardOverlay() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => FlashcardForm(onSubmit: _addFlashcard),
    );
  }

  @override
  Widget build(BuildContext context) {
    final addAction = _selectedIndex == 0
        ? _openAddStudyNoteOverlay
        : _openAddFlashcardOverlay;
    final addTooltip = _selectedIndex == 0 ? 'Add note' : 'Add flashcard';

    final screens = [
      StudyNotesScreen(
        subtopic: widget.subtopic,
        onAddStudyNotePressed: _openAddStudyNoteOverlay,
      ),
      FlashcardsScreen(
        subtopic: widget.subtopic,
        onAddFlashcardPressed: _openAddFlashcardOverlay,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subtopic.name),
        actions: [
          IconButton(
            tooltip: addTooltip,
            onPressed: addAction,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.notes_outlined),
            activeIcon: Icon(Icons.notes),
            label: 'Notes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.style_outlined),
            activeIcon: Icon(Icons.style),
            label: 'Flashcards',
          ),
        ],
      ),
    );
  }
}
