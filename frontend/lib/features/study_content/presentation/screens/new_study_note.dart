import 'package:flutter/material.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NewStudyNote extends StatefulWidget {
  const NewStudyNote({super.key, required this.onAddNote});

  final Future<void> Function(String name, String content) onAddNote;

  @override
  State<NewStudyNote> createState() => _NewStudyNoteState();
}

class _NewStudyNoteState extends State<NewStudyNote> {
  final _nameController = TextEditingController();
  final _markdownTextController = TextEditingController();

  Future<void> _submitNewStudyNoteData() async {
    if (_nameController.text.trim() == "" ||
        _markdownTextController.text.trim() == "") {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(AppLocalizations.of(context).invalidInput),
          content: Text(
            AppLocalizations.of(
              context,
            ).pleaseMakeSureAValidNameAndContentWereEntered,
          ),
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
    await widget.onAddNote(
      _nameController.text.trim(),
      _markdownTextController.text.trim(),
    );

    if (!mounted) {
      return;
    }
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _markdownTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(height: 50),
          TextField(
            controller: _nameController,
            maxLength: 80,
            decoration: InputDecoration(
              label: Text(AppLocalizations.of(context).title),
            ),
          ),
          TextField(
            controller: _markdownTextController,
            maxLength: 2000,
            maxLines: 8,
            decoration: InputDecoration(
              label: Text(AppLocalizations.of(context).content),
            ),
          ),

          SizedBox(height: 16),
          Row(
            children: [
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _submitNewStudyNoteData,
                child: Text(AppLocalizations.of(context).saveNote),
              ),
              TextButton(
                child: Text(AppLocalizations.of(context).cancel),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
