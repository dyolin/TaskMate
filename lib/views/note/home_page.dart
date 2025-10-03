import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_mate/cubit/note_cubit.dart';
import 'package:task_mate/cubit/note_state.dart';

import 'package:task_mate/services/auth_service.dart';

import 'package:task_mate/views/authentication/login_page.dart';
import 'package:task_mate/views/note/edit_note_page.dart';

import 'package:task_mate/model/note.dart';


class HomePage extends StatelessWidget {
    const HomePage({super.key});
    
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: Row(
                    mainAxisSize: MainAxisSize.min, // keeps content compact
                    children: const [
                        Icon(
                            Icons.task_alt,
                            color: Color(0xFFFFCC00), // same yellow as text
                        ),
                        
                        SizedBox(width: 8), // spacing between icon & text

                        Text(
                            "Task Mate",
                            style: TextStyle(
                                color: Color(0xFFFFCC00),
                                fontWeight: FontWeight.bold,
                            ),
                        ),
                    ],
                ),    

                actions: [
                    IconButton(
                        icon: const Icon(
                            Icons.logout,
                            color: Colors.red,
                        ),
                        tooltip: "Sign out",
                        onPressed: () async {
                            final authService = AuthService();
                            await authService.logout();
                        },
                    ),
                ],
            ),

            body: BlocBuilder<NotesCubit, NotesState>(
                builder: (context, state) {
                    if (state is NotesLoading) {
                        return const Center(child: CircularProgressIndicator());

                    } else if (state is NotesLoaded) {
                        final notes = state.notes;

                        if (notes.isEmpty) {
                            return const Center(child: Text("No notes yet."));
                        }
                        
                        return ListView.builder(
                            itemCount: notes.length,
                            itemBuilder: (context, index) {
                                final note = notes[index];
                                
                                return ListTile(
                                    title: Text(
                                        note.title,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                        ),
                                    ),
                                    subtitle: Text(note.content),
                                    
                                    trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                            IconButton(
                                                icon: const Icon(
                                                    Icons.edit,
                                                    color: Color(0xFFFFCC00),
                                                ),
                                                onPressed: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(builder: (_) => NoteEditPage(note: note)),
                                                    );
                                                },
                                            ),

                                            IconButton(
                                                icon: const Icon(
                                                    Icons.delete,
                                                    color: Colors.red,
                                                ),
                                                onPressed: () async {
                                                    try {
                                                        await context.read<NotesCubit>().deleteNote(note.id);

                                                        if (context.mounted) {
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                SnackBar(
                                                                    content: Text('${note.title} deleted successfully!'),
                                                                    backgroundColor: Colors.red,
                                                                    behavior: SnackBarBehavior.floating,
                                                                ),
                                                            );
                                                        }
                                                    } catch (e) {
                                                        if (context.mounted) {
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                SnackBar(
                                                                    content: Text('Failed to delete ${note.title}!'),
                                                                    backgroundColor: Colors.red,
                                                                    behavior: SnackBarBehavior.floating,
                                                                ),
                                                            );
                                                        }
                                                    }
                                                },
                                            ),
                                        ],
                                    ),
                                );
                            },
                        );
          
                    } else if (state is NotesError) {
                        return Center(child: Text(state.message));
                    }
                    
                    return const SizedBox();
                },
            ),

            floatingActionButton: FloatingActionButton(
                onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const NoteEditPage()),
                    );
                },
                child: const Icon(Icons.add),
            ),
        );
    }
}