import '../../../../core/utils/app_logger.dart';
import '../repositories/notes_repository.dart';

class DeleteNote {
  const DeleteNote(this._repository);

  final NotesRepository _repository;

  Future<void> call(String noteId) {
    AppLogger.log('DeleteNote', 'Invoking delete for noteId=$noteId');
    return _repository.deleteNote(noteId);
  }
}
