import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/app_snack_bar.dart';
import 'package:frontend/core/widgets/empty_state_message.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/controllers/flashcards_controller.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_controller_provider.dart';
import 'package:frontend/features/flashcards/application/providers/flashcards_stream_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_form.dart';
import 'package:frontend/features/flashcards/presentation/screens/flashcard_study_screen.dart';
import 'package:frontend/features/study_content/domain/models/subtopic.dart';

class FlashcardsScreen extends ConsumerStatefulWidget {
  const FlashcardsScreen({
    super.key,
    required this.subtopic,
    required this.onAddFlashcardPressed,
  });

  final Subtopic subtopic;
  final VoidCallback onAddFlashcardPressed;

  @override
  ConsumerState<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends ConsumerState<FlashcardsScreen> {
  FlashcardsController get _controller =>
      ref.read(flashcardsControllerProvider(widget.subtopic.id));

  Future<void> _updateFlashcard(
    Flashcard flashcard,
    String frontMarkdown,
    String backMarkdown,
  ) async {
    await _controller.updateFlashcard(
      id: flashcard.id,
      frontMarkdown: frontMarkdown,
      backMarkdown: backMarkdown,
    );

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(appSuccessSnackBar('Flashcard successfully updated'));
  }

  void _openEditOverlay(Flashcard flashcard) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width),
      builder: (context) => FlashcardForm(
        flashcard: flashcard,
        onSubmit: (frontMarkdown, backMarkdown) =>
            _updateFlashcard(flashcard, frontMarkdown, backMarkdown),
      ),
    );
  }

  Future<void> _confirmRemove(Flashcard flashcard) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete flashcard?'),
        content: const Text(
          'The card and its review progress will be deleted permanently.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true) {
      return;
    }

    await _controller.removeFlashcard(flashcard.id);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(appDeleteSnackBar('Flashcard deleted'));
  }

  void _startStudy(List<Flashcard> flashcards, {int initialIndex = 0}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FlashcardStudyScreen(
          flashcards: List.unmodifiable(flashcards),
          subtopicName: widget.subtopic.name,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flashcardsAsync = ref.watch(
      flashcardsStreamProvider(widget.subtopic.id),
    );

    return flashcardsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) =>
          const Center(child: Text('Could not load flashcards.')),
      data: (flashcards) {
        if (flashcards.isEmpty) {
          return EmptyStateMessage(
            icon: Icons.style_outlined,
            title: 'No flashcards yet.',
            message: 'Create a card for this subtopic.',
            buttonText: 'Add flashcard',
            onPressed: widget.onAddFlashcardPressed,
          );
        }

        return ResponsiveContent(
          maxWidth: 1100,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${flashcards.length} ${flashcards.length == 1 ? 'card' : 'cards'}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => _startStudy(flashcards),
                    icon: const Icon(Icons.school_outlined),
                    label: const Text('Study'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = ResponsiveBreakpoints.gridColumns(
                      constraints.maxWidth,
                    );

                    return GridView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: flashcards.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisExtent: 118,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemBuilder: (context, index) {
                        final flashcard = flashcards[index];

                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () =>
                                _startStudy(flashcards, initialIndex: index),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
                              child: Row(
                                children: [
                                  const Icon(Icons.style_outlined),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: ClipRect(
                                      child: MarkdownBody(
                                        data: flashcard.frontMarkdown,
                                        shrinkWrap: true,
                                      ),
                                    ),
                                  ),
                                  PopupMenuButton<_FlashcardAction>(
                                    tooltip: 'Flashcard actions',
                                    onSelected: (action) {
                                      switch (action) {
                                        case _FlashcardAction.edit:
                                          _openEditOverlay(flashcard);
                                        case _FlashcardAction.delete:
                                          _confirmRemove(flashcard);
                                      }
                                    },
                                    itemBuilder: (context) => const [
                                      PopupMenuItem(
                                        value: _FlashcardAction.edit,
                                        child: ListTile(
                                          leading: Icon(Icons.edit_outlined),
                                          title: Text('Edit'),
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                      PopupMenuItem(
                                        value: _FlashcardAction.delete,
                                        child: ListTile(
                                          leading: Icon(Icons.delete_outline),
                                          title: Text('Delete'),
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

enum _FlashcardAction { edit, delete }
