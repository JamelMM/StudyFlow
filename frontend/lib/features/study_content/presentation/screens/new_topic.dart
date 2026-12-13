import 'package:flutter/Material.dart';
import 'package:frontend/core/widgets/app_button_styles.dart';
import 'package:frontend/l10n/app_localizations.dart';

class NewTopic extends StatefulWidget {
  const NewTopic({super.key, required this.onAddTopic});

  final Function(String name) onAddTopic;

  @override
  State<NewTopic> createState() => _NewTopicState();
}

class _NewTopicState extends State<NewTopic> {
  final _titleController = TextEditingController();

  void _submitTopicData() {
    if (_titleController.text.trim() == "") {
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
    widget.onAddTopic(_titleController.text.trim());
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            maxLength: 80,
            decoration: InputDecoration(
              label: Text(AppLocalizations.of(context).title),
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              FilledButton(
                style: appPrimaryButtonStyle(context),
                onPressed: _submitTopicData,
                child: Text(AppLocalizations.of(context).saveTopic),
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
