import 'package:flutter/material.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NewSubject extends StatefulWidget {
  const NewSubject({super.key, required this.onAddSubject});

  final Function(String name) onAddSubject;

  @override
  State<NewSubject> createState() => _NewSubjectState();
}

class _NewSubjectState extends State<NewSubject> {
  final _nameController = TextEditingController();

  void _submitSubjectData() {
    if (_nameController.text.trim() == "") {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(AppLocalizations.of(context).invalidInput),
          content: Text(
            AppLocalizations.of(context).pleaseMakeSureAValidNameWasEntered,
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

    widget.onAddSubject(_nameController.text.trim());
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _nameController,
            maxLength: 50,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).subjectName,
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _submitSubjectData,
                child: Text(AppLocalizations.of(context).saveSubject),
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
