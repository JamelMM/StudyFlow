import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/application/controllers/study_notes_controller.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';
import 'package:frontend/features/study_content/presentation/screens/new_study_note.dart';
import 'package:frontend/features/study_content/presentation/screens/study_notes_screen.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SubtopicDetailScreen extends ConsumerStatefulWidget {
  const SubtopicDetailScreen({super.key, required this.subtopic});

  final Subtopic subtopic;

  @override
  ConsumerState<SubtopicDetailScreen> createState() =>
      _SubtopicDetailScreenState();
}

class _SubtopicDetailScreenState extends ConsumerState<SubtopicDetailScreen> {
  Future<void> _addStudyNote(String title, String markdownText) async {
    await ref
        .read(studyNotesControllerProvider(widget.subtopic.id))
        .addStudyNote(name: title, markdownText: markdownText);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        appSuccessSnackBar(
          AppLocalizations.of(context).noteSuccessfullyCreated,
        ),
      );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subtopic.name),
        actions: [
          IconButton(
            tooltip: AppLocalizations.of(context).addNote,
            onPressed: _openAddStudyNoteOverlay,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: StudyNotesScreen(
        subtopic: widget.subtopic,
        onAddStudyNotePressed: _openAddStudyNoteOverlay,
      ),
    );
  }
}
