import '../../../../core/utils/app_logger.dart';
import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class SaveNote {
  const SaveNote(this._repository);

  final NotesRepository _repository;

  Future<void> call(Note note) {
    AppLogger.log('SaveNote', 'Invoking save for noteId=${note.id}');
    return _repository.saveNote(note);
  }
}
