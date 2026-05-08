import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import '../../../../core/utils/app_logger.dart';
import '../datasources/notes_remote_data_source.dart';
import '../models/note_model.dart';

class NotesRepositoryImpl implements NotesRepository {
  NotesRepositoryImpl(this._remoteDataSource);

  final NotesRemoteDataSource _remoteDataSource;

  @override
  Future<void> deleteNote(String noteId) {
    AppLogger.log('NotesRepository', 'Forwarding delete for noteId=$noteId');
    return _remoteDataSource.deleteNote(noteId);
  }

  @override
  Future<void> saveNote(Note note) {
    AppLogger.log(
      'NotesRepository',
      'Forwarding save for noteId=${note.id} userId=${note.userId}',
    );
    return _remoteDataSource.saveNote(NoteModel.fromEntity(note));
  }

  @override
  Stream<List<Note>> watchNotes(String userId) {
    AppLogger.log(
      'NotesRepository',
      'Forwarding watch request for userId=$userId',
    );
    return _remoteDataSource.watchNotes(userId);
  }
}
