import '../entities/note.dart';

abstract class NotesRepository {
  Stream<List<Note>> watchNotes(String userId);
  Future<void> saveNote(Note note);
  Future<void> deleteNote(String noteId);
}
