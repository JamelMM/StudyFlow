import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:frontend/core/widgets/markdown_tables.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/study_content/application/controllers/study_notes_controller.dart';
import 'package:frontend/features/study_content/domain/models/study_note.dart';
import 'package:frontend/features/study_content/presentation/screens/edit_study_note.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NoteScreen extends ConsumerStatefulWidget {
  const NoteScreen({super.key, required this.note});

  final StudyNote note;

  @override
  ConsumerState<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends ConsumerState<NoteScreen> {
  static final _leadingTitle = RegExp(
    r'^(?:[ \t]*\r?\n)* {0,3}#[ \t]+([^\r\n]+)(?:\r?\n|$)',
  );

  late StudyNote _note;

  String get _readingMarkdown {
    final markdown = _note.markdownText;
    final title = _leadingTitle.firstMatch(markdown);
    if (title != null && title.group(1)?.trim() == _note.name.trim()) {
      return markdown.substring(title.end);
    }
    return markdown;
  }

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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final compact = MediaQuery.sizeOf(context).width < 600;
    final bodyStyle = theme.textTheme.bodyLarge?.copyWith(
      color: colors.onSurface,
      height: 1.6,
    );
    final sectionStyle = theme.textTheme.titleLarge?.copyWith(
      color: colors.primary,
      fontWeight: FontWeight.w600,
    );
    final subsectionStyle = theme.textTheme.titleMedium?.copyWith(
      color: colors.primary,
      fontWeight: FontWeight.w600,
    );
    final smallHeadingStyle = theme.textTheme.titleSmall?.copyWith(
      color: colors.primary,
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).studyNote),
        actions: [
          IconButton(
            onPressed: _openEditStudyNoteOverlay,
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ResponsiveContent(
          maxWidth: 800,
          padding: EdgeInsets.symmetric(horizontal: compact ? 20 : 32),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(0, compact ? 24 : 40, 0, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    _note.name,
                    style:
                        (compact
                                ? theme.textTheme.headlineSmall
                                : theme.textTheme.headlineMedium)
                            ?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                  ),
                ),
                const SizedBox(height: 12),
                Divider(color: colors.outlineVariant),
                const SizedBox(height: 16),
                MarkdownBody(
                  data: _readingMarkdown,
                  selectable: true,
                  styleSheet: MarkdownStyleSheet(
                    tableColumnWidth: readableTableColumnWidth,
                    tableScrollbarThumbVisibility: true,
                    p: bodyStyle,
                    h1: sectionStyle,
                    h2: sectionStyle,
                    h3: subsectionStyle,
                    h4: subsectionStyle,
                    h5: smallHeadingStyle,
                    h6: smallHeadingStyle,
                    listBullet: bodyStyle,
                    blockSpacing: 12,
                    listIndent: 24,
                    blockquote: bodyStyle,
                    blockquotePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    blockquoteDecoration: BoxDecoration(
                      color: Color.alphaBlend(
                        colors.onSurface.withValues(alpha: 0.06),
                        theme.scaffoldBackgroundColor,
                      ),
                      border: BorderDirectional(
                        start: BorderSide(color: colors.primary, width: 3),
                      ),
                    ),
                    code: TextStyle(
                      color: colors.onSurface,
                      backgroundColor: Colors.transparent,
                    ),
                    codeblockDecoration: BoxDecoration(
                      color: colors.onSurface.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
