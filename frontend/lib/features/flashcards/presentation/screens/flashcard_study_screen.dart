import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/widgets/responsive_layout.dart';
import 'package:frontend/features/flashcards/application/providers/flashcard_progress_controller_provider.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard_rating.dart';

enum FlashcardSessionMode { review, browse }

class FlashcardStudyScreen extends ConsumerStatefulWidget {
  const FlashcardStudyScreen({
    super.key,
    required this.flashcards,
    required this.subtopicName,
    this.initialIndex = 0,
    this.sessionMode = FlashcardSessionMode.review,
  }) : assert(flashcards.length > 0);

  final List<Flashcard> flashcards;
  final String subtopicName;
  final int initialIndex;
  final FlashcardSessionMode sessionMode;

  @override
  ConsumerState<FlashcardStudyScreen> createState() =>
      _FlashcardStudyScreenState();
}

class _FlashcardStudyScreenState extends ConsumerState<FlashcardStudyScreen> {
  late int _currentIndex;
  var _showBack = false;
  var _isSavingRating = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex
        .clamp(0, widget.flashcards.length - 1)
        .toInt();
  }

  void _showPrevious() {
    if (_currentIndex == 0) {
      return;
    }

    setState(() {
      _currentIndex--;
      _showBack = false;
    });
  }

  void _showNext() {
    if (_currentIndex == widget.flashcards.length - 1) {
      return;
    }

    setState(() {
      _currentIndex++;
      _showBack = false;
    });
  }

  void _toggleSide() {
    setState(() {
      _showBack = !_showBack;
    });
  }

  Future<void> _rateFlashcard(FlashcardRating rating) async {
    if (widget.sessionMode != FlashcardSessionMode.review) {
      return;
    }
    if (_isSavingRating) {
      return;
    }

    final flashcard = widget.flashcards[_currentIndex];
    setState(() => _isSavingRating = true);

    try {
      await ref
          .read(flashcardProgressControllerProvider(flashcard.id))
          .rateFlashcard(rating: rating, reviewedAt: DateTime.now());

      if (!mounted) {
        return;
      }

      if (_currentIndex < widget.flashcards.length - 1) {
        setState(() {
          _currentIndex++;
          _showBack = false;
        });
        return;
      }

      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Review complete'),
          content: Text('You reviewed ${widget.flashcards.length} flashcards.'),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Finish'),
            ),
          ],
        ),
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (error, stackTrace) {
      debugPrint('Could not save flashcard progress: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save flashcard progress.')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSavingRating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final flashcard = widget.flashcards[_currentIndex];
    final isLastCard = _currentIndex == widget.flashcards.length - 1;

    return Scaffold(
      appBar: AppBar(title: Text(widget.subtopicName)),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 1100,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final useLandscapeLayout =
                  constraints.maxWidth >= 700 &&
                  constraints.maxWidth > constraints.maxHeight;
              final progress = Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Card ${_currentIndex + 1} of ${widget.flashcards.length}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (_currentIndex + 1) / widget.flashcards.length,
                  ),
                ],
              );
              final card = Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 700,
                    maxHeight: 520,
                  ),
                  child: AspectRatio(
                    aspectRatio: 1.35,
                    child: _FlipCard(
                      flashcard: flashcard,
                      showBack: _showBack,
                      onTap: _toggleSide,
                    ),
                  ),
                ),
              );
              final revealButton = FilledButton.icon(
                onPressed: _toggleSide,
                icon: Icon(_showBack ? Icons.visibility_off : Icons.visibility),
                label: Text(_showBack ? 'Show front' : 'Show answer'),
              );
              final previousButton = IconButton.filledTonal(
                tooltip: 'Previous card',
                onPressed: _currentIndex == 0 ? null : _showPrevious,
                icon: const Icon(Icons.arrow_back),
              );
              final nextButton = IconButton.filledTonal(
                tooltip: isLastCard ? 'Finish' : 'Next card',
                onPressed: isLastCard
                    ? widget.sessionMode == FlashcardSessionMode.browse
                          ? () => Navigator.pop(context)
                          : null
                    : _showNext,
                icon: Icon(
                  isLastCard &&
                          widget.sessionMode == FlashcardSessionMode.browse
                      ? Icons.check
                      : Icons.arrow_forward,
                ),
              );

              if (useLandscapeLayout) {
                return Column(
                  children: [
                    progress,
                    const SizedBox(height: 12),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 5, child: card),
                          const SizedBox(width: 20),
                          Expanded(
                            flex: 4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                revealButton,
                                if (_showBack &&
                                    widget.sessionMode ==
                                        FlashcardSessionMode.review) ...[
                                  const SizedBox(height: 12),
                                  _RatingButtons(
                                    isSaving: _isSavingRating,
                                    onRatingSelected: _rateFlashcard,
                                  ),
                                ],
                                const Spacer(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [previousButton, nextButton],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }

              return Column(
                children: [
                  progress,
                  const SizedBox(height: 16),
                  Expanded(child: card),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      previousButton,
                      const SizedBox(width: 12),
                      Expanded(child: revealButton),
                      const SizedBox(width: 12),
                      nextButton,
                    ],
                  ),
                  if (_showBack &&
                      widget.sessionMode == FlashcardSessionMode.review) ...[
                    const SizedBox(height: 12),
                    _RatingButtons(
                      isSaving: _isSavingRating,
                      onRatingSelected: _rateFlashcard,
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RatingButtons extends StatelessWidget {
  const _RatingButtons({
    required this.isSaving,
    required this.onRatingSelected,
  });

  final bool isSaving;
  final ValueChanged<FlashcardRating> onRatingSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 600 ? 4 : 2;
        const spacing = 8.0;
        final buttonWidth =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            _RatingButton(
              width: buttonWidth,
              label: 'Again',
              icon: Icons.replay,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.again),
            ),
            _RatingButton(
              width: buttonWidth,
              label: 'Hard',
              icon: Icons.sentiment_dissatisfied_outlined,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.hard),
            ),
            _RatingButton(
              width: buttonWidth,
              label: 'Good',
              icon: Icons.sentiment_satisfied_outlined,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.good),
            ),
            _RatingButton(
              width: buttonWidth,
              label: 'Easy',
              icon: Icons.sentiment_very_satisfied_outlined,
              onPressed: isSaving
                  ? null
                  : () => onRatingSelected(FlashcardRating.easy),
            ),
          ],
        );
      },
    );
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.width,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final double width;
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: FilledButton.tonalIcon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}

class _FlipCard extends StatelessWidget {
  const _FlipCard({
    required this.flashcard,
    required this.showBack,
    required this.onTap,
  });

  final Flashcard flashcard;
  final bool showBack;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: showBack ? math.pi : 0),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      builder: (context, angle, child) {
        final showingBack = angle >= math.pi / 2;
        final visibleAngle = showingBack ? angle - math.pi : angle;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(visibleAngle),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(
                          showingBack
                              ? Icons.lightbulb_outline
                              : Icons.help_outline,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          showingBack ? 'Answer' : 'Question',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const Divider(height: 28),
                    Expanded(
                      child: SingleChildScrollView(
                        child: MarkdownBody(
                          data: showingBack
                              ? flashcard.backMarkdown
                              : flashcard.frontMarkdown,
                          selectable: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
