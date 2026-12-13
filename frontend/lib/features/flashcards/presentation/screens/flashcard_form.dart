import 'package:flutter/material.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/features/flashcards/domain/models/flashcard.dart';
import 'package:frontend/l10n/app_localizations.dart';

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
          title: Text(AppLocalizations.of(context).invalidInput),
          content: Text(
            AppLocalizations.of(context).enterBothTheFrontAndBackOfTheCard,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.of(context).okay),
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
            widget.flashcard == null
                ? AppLocalizations.of(context).newFlashcard
                : AppLocalizations.of(context).editFlashcard,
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
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).front,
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
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).back,
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: _isSaving ? null : () => Navigator.pop(context),
                child: Text(AppLocalizations.of(context).cancel),
              ),
              const SizedBox(width: 8),
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _isSaving ? null : _submit,
                child: Text(
                  _isSaving
                      ? AppLocalizations.of(context).saving
                      : AppLocalizations.of(context).save,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
