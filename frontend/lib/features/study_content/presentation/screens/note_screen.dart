import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/presentation/screens/edit_study_note.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:frontend/features/study_content/application/controllers/study_notes_controller.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NoteScreen extends ConsumerStatefulWidget {
  const NoteScreen({super.key, required this.note});

  final StudyNote note;

  @override
  ConsumerState<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends ConsumerState<NoteScreen> {
  late StudyNote _note;

  @override
  void initState() {
    super.initState();
    _note = widget.note;
  }

  void _openEditStudyNoteOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      builder: (ctx) =>
          EditStudyNote(note: _note, onUpdateNote: _updateStudyNote),
    );
  }

  Future<void> _updateStudyNote(String name, String markdownText) async {
    await ref
        .read(studyNotesControllerProvider(_note.subtopicId))
        .updateStudyNote(id: _note.id, name: name, markdownText: markdownText);

    if (!mounted) {
      return;
    }

    setState(() {
      // local copy
      _note = StudyNote(
        id: _note.id,
        subtopicId: _note.subtopicId,
        name: name,
        markdownText: markdownText,
        createdAt: _note.createdAt,
        updatedAt: DateTime.now(),
      );
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      appSuccessSnackBar(AppLocalizations.of(context).noteSuccessfullyUpdated),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_note.name),
        actions: [
          IconButton(
            onPressed: _openEditStudyNoteOverlay,
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: ResponsiveContent(
        maxWidth: 900,
        padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                AppLocalizations.of(context).studyNote,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: SingleChildScrollView(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: MarkdownBody(data: _note.markdownText),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
