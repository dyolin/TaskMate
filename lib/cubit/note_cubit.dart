import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:task_mate/model/note.dart';
import 'package:task_mate/cubit/note_state.dart';

import 'package:task_mate/services/notification_service.dart';

class NotesCubit extends Cubit<NotesState> {
    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

    NotesCubit() : super(NotesInitial()) {
        FirebaseAuth.instance.authStateChanges().listen((user) {
            if (user != null) {
                fetchNotes(); // fetch notes for new user
            } else {
                emit(NotesLoaded([])); // no user, empty list
            }
         });
    }

    void fetchNotes() {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid == null) return;

        emit(NotesLoading());
        print("🔔 Current User UID: $uid");

        _firestore.collection('users').doc(uid).collection('notes')
            .orderBy('createdAt', descending: true)
            .snapshots()
            .listen((snapshot) {
                final notes = snapshot.docs
                    .map((doc) => Note.fromMap(doc.id, doc.data()))
                    .toList();

                emit(NotesLoaded(notes));

            }, onError: (e) {
                emit(NotesError(e.toString()));
            });
    }

    Future<void> addNote(String title, String content) async {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid == null) return;
        print("🔔 Current User UID: $uid");

        try {
            final docRef = _firestore.collection('users').doc(uid).collection('notes').doc();

            final note = Note(
                id: docRef.id,
                title: title,
                content: content,
                createdAt: DateTime.now(),
            );
            
            await NotificationService().showLocalNotification(
                title: "New Note Added",
                body: "You have added a new note: ${note.title}",
            );

            await docRef.set(note.toMap());

        } catch (e) {
            emit(NotesError(e.toString()));
        }
    }

    Future<void> updateNote(String id, String title, String content) async {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid == null) return;
        print("🔔 Current User UID: $uid");

        try {
            await _firestore.collection('users').doc(uid).collection('notes').doc(id).update({
                'title': title,
                'content': content,
                'createdAt': DateTime.now(),
            });

        } catch (e) {
            emit(NotesError(e.toString()));
        }
    }

    Future<void> deleteNote(String id) async {
        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid == null) return;
        print("🔔 Current User UID: $uid");
        
        try {
            await _firestore.collection('users').doc(uid).collection('notes').doc(id).delete();
        } catch (e) {
            emit(NotesError(e.toString()));
        }
    }
}
