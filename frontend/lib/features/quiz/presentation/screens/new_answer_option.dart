import 'package:flutter/material.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NewAnswerOption extends StatefulWidget {
  const NewAnswerOption({super.key, required this.onAddAnswerOption});

  final void Function(String markdownText, bool isCorrect) onAddAnswerOption;

  @override
  State<NewAnswerOption> createState() {
    return _NewAnswerOptionState();
  }
}

class _NewAnswerOptionState extends State<NewAnswerOption> {
  final _markdownTextController = TextEditingController();
  bool _isCorrect = false;

  @override
  void dispose() {
    _markdownTextController.dispose();
    super.dispose();
  }

  void _submitAnswerOptionData() {
    final enteredText = _markdownTextController.text.trim();

    if (enteredText.isEmpty) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(AppLocalizations.of(context).invalidInput),
          content: Text(AppLocalizations.of(context).pleaseEnterAnAnswerText),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
              },
              child: Text(AppLocalizations.of(context).okay),
            ),
          ],
        ),
      );
      return;
    }

    widget.onAddAnswerOption(enteredText, _isCorrect);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _markdownTextController,
            maxLength: 300,
            maxLines: 3,
            decoration: InputDecoration(
              label: Text(AppLocalizations.of(context).answerText),
            ),
          ),
          CheckboxListTile(
            value: _isCorrect,
            onChanged: (value) {
              setState(() {
                _isCorrect = value ?? false;
              });
            },
            title: Text(AppLocalizations.of(context).correctAnswer),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(AppLocalizations.of(context).cancel),
              ),
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _submitAnswerOptionData,
                child: Text(AppLocalizations.of(context).saveAnswer),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
