import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_mate/components/note_input.dart';

import 'package:task_mate/cubit/note_cubit.dart';
import 'package:task_mate/model/note.dart';

class NoteEditPage extends StatefulWidget {
    final Note? note; // null = add new, not null = update

    const NoteEditPage({super.key, this.note});

    @override
    State<NoteEditPage> createState() => _NoteEditPageState();
}

class _NoteEditPageState extends State<NoteEditPage> {
    late TextEditingController _titleController;
    late TextEditingController _contentController;

    @override
    void initState() {
        super.initState();
        _titleController = TextEditingController(text: widget.note?.title ?? '');
        _contentController = TextEditingController(text: widget.note?.content ?? '');
    }

    @override
    void dispose() {
        _titleController.dispose();
        _contentController.dispose();
        super.dispose();
    }

    void _saveNote() {
        final title = _titleController.text.trim();
        final content = _contentController.text.trim();

        if (title.isEmpty || content.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text("Title and Content cannot be empty"),
                    backgroundColor: Colors.red,
                ),
            );
            return;
        }

        final cubit = context.read<NotesCubit>();
        
        if (widget.note == null) {
            cubit.addNote(title, content);
        } else {
            cubit.updateNote(widget.note!.id, title, content);
        }

        Navigator.pop(context); // go back to notes list
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: Text(
                    widget.note == null ? "Add Note" : "Edit Note",
                    style: TextStyle(
                        color: Color(0xFFFFCC00),
                        fontWeight: FontWeight.bold,
                    ),
                ),
            ),

            body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text(
                            "Title",
                            style: TextStyle(
                                color: Color(0xFFFFCC00),
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                            )
                        ),

                        SizedBox(height: 12.0),

                        NoteInput(
                            controller: _titleController,
                            hintText: "Enter the note title",
                        ),

                        const SizedBox(height: 40.0),

                        Text(
                            "Content",
                            style: TextStyle(
                                color: Color(0xFFFFCC00),
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                            )
                        ),

                        SizedBox(height: 12.0),

                        NoteInput(
                            controller: _contentController,
                            hintText: "Enter the note content",
                            isMultiline: true,
                        ),

                        const SizedBox(height: 16),

                        ElevatedButton(
                            onPressed: _saveNote,
                            child: Text(widget.note == null ? "Add Note" : "Update Note"),
                            style: ElevatedButton.styleFrom(
                                minimumSize: Size(double.infinity, 48), // full width button
                                backgroundColor: Color(0xFFFFCC00),
                                foregroundColor: Colors.white,
                                textStyle: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                ),
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}
