import 'package:flutter/material.dart';
import 'package:frontend/features/study_content/domain/models/topic.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class EditTopic extends StatefulWidget {
  const EditTopic({
    super.key,
    required this.topic,
    required this.onUpdateTopic,
  });

  final Topic topic;
  final void Function(String name) onUpdateTopic;

  @override
  State<EditTopic> createState() => _EditTopicState();
}

class _EditTopicState extends State<EditTopic> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.topic.name);
  }

  void _submitTopicData() {
    final enteredName = _nameController.text.trim();

    if (enteredName.isEmpty) {
      return;
    }

    widget.onUpdateTopic(enteredName);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text(AppLocalizations.of(context).topicName),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _submitTopicData,
                child: Text(AppLocalizations.of(context).save),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(AppLocalizations.of(context).cancel),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
