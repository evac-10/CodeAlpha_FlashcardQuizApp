// flashcard_editor.dart
import 'package:flutter/material.dart';

class FlashcardEditor extends StatefulWidget {
  final Map<String, String>? flashcard;
  final int? index;

  FlashcardEditor({this.flashcard, this.index});

  @override
  _FlashcardEditorState createState() => _FlashcardEditorState();
}

class _FlashcardEditorState extends State<FlashcardEditor> {
  late TextEditingController _questionController;
  late TextEditingController _answerController;

  @override
  void initState() {
    super.initState();
    _questionController = TextEditingController(
      text: widget.flashcard?['question'] ?? '',
    );
    _answerController = TextEditingController(
      text: widget.flashcard?['answer'] ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add/Edit Flashcard')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _questionController,
              decoration: InputDecoration(labelText: 'Question'),
            ),
            TextField(
              controller: _answerController,
              decoration: InputDecoration(labelText: 'Answer'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_questionController.text.isNotEmpty &&
                    _answerController.text.isNotEmpty) {
                  Map<String, String> newFlashcard = {
                    'question': _questionController.text,
                    'answer': _answerController.text,
                  };
                  Navigator.pop(
                    context,
                    newFlashcard,
                  ); // Return data to main screen
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please fill both fields')),
                  );
                }
              },
              child: Text(
                widget.index == null ? 'Add Flashcard' : 'Save Changes',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
