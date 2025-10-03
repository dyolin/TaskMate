import 'package:flutter/material.dart';

class NoteInput extends StatelessWidget {
    final TextEditingController controller;
    final String hintText;
    final bool isMultiline;

    const NoteInput({
        super.key,
        required this.hintText,
        required this.controller,
        this.isMultiline = false,
    });

    @override
    Widget build(BuildContext context) {
        return TextField(
            controller: controller,
            keyboardType: isMultiline ? TextInputType.multiline : TextInputType.text,
            maxLines: isMultiline ? null : 1,
            minLines: isMultiline ? 5 : 1,
            decoration: InputDecoration(
                hintText: hintText,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                ),
            )
        );
    }
}