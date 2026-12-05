import 'package:flutter/material.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';

class FlashcardForm extends StatefulWidget {
  const FlashcardForm({super.key, required this.onSubmit, this.flashcard});

  final Flashcard? flashcard;
  final Future<void> Function(String frontMarkdown, String backMarkdown)
  onSubmit;

  @override
  State<FlashcardForm> createState() => _FlashcardFormState();
}

class _FlashcardFormState extends State<FlashcardForm> {
  late final TextEditingController _frontController;
  late final TextEditingController _backController;
  var _isSaving = false;

  @override
  void initState() {
    super.initState();
    _frontController = TextEditingController(
      text: widget.flashcard?.frontMarkdown,
    );
    _backController = TextEditingController(
      text: widget.flashcard?.backMarkdown,
    );
  }

  Future<void> _submit() async {
    final frontMarkdown = _frontController.text.trim();
    final backMarkdown = _backController.text.trim();

    if (frontMarkdown.isEmpty || backMarkdown.isEmpty) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Invalid input'),
          content: const Text('Enter both the front and back of the card.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Okay'),
            ),
          ],
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await widget.onSubmit(frontMarkdown, backMarkdown);

      if (mounted) {
        Navigator.pop(context);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _frontController.dispose();
    _backController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 16 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.flashcard == null ? 'New flashcard' : 'Edit flashcard',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _frontController,
            enabled: !_isSaving,
            minLines: 3,
            maxLines: 6,
            maxLength: 1000,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Front',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _backController,
            enabled: !_isSaving,
            minLines: 4,
            maxLines: 8,
            maxLength: 2000,
            decoration: const InputDecoration(
              labelText: 'Back',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _isSaving ? null : () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 8),
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _isSaving ? null : _submit,
                child: Text(_isSaving ? 'Saving...' : 'Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
