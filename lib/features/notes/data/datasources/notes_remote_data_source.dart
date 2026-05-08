import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/utils/app_logger.dart';
import '../models/note_model.dart';

abstract class NotesRemoteDataSource {
  Stream<List<NoteModel>> watchNotes(String userId);
  Future<void> saveNote(NoteModel note);
  Future<void> deleteNote(String noteId);
}

class FirestoreNotesRemoteDataSource implements NotesRemoteDataSource {
  FirestoreNotesRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _notes =>
      _firestore.collection('notes');

  @override
  Future<void> deleteNote(String noteId) async {
    AppLogger.log('Firestore', 'Delete requested for notes/$noteId');
    await _notes.doc(noteId).delete();
    AppLogger.log('Firestore', 'Delete succeeded for notes/$noteId');
  }

  @override
  Future<void> saveNote(NoteModel note) async {
    final operation = note.createdAt == note.updatedAt ? 'create/update' : 'update';
    AppLogger.log(
      'Firestore',
      '$operation requested for notes/${note.id} user_id=${note.userId}',
    );
    await _notes.doc(note.id).set(note.toMap(), SetOptions(merge: true));
    AppLogger.log('Firestore', '$operation succeeded for notes/${note.id}');
  }

  @override
  Stream<List<NoteModel>> watchNotes(String userId) {
    AppLogger.log('Firestore', 'Listening to notes query for user_id=$userId');
    return _notes
        .where('user_id', isEqualTo: userId)
        .snapshots()
        .map(
          (snapshot) {
            final notes = snapshot.docs
                .map(NoteModel.fromFirestore)
                .toList(growable: false)
              ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
            AppLogger.log(
              'Firestore',
              'Received ${notes.length} notes for user_id=$userId',
            );
            return notes;
          },
        );
  }
}
