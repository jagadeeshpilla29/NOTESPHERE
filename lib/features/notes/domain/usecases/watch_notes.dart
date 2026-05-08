import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class WatchNotes {
  const WatchNotes(this._repository);

  final NotesRepository _repository;

  Stream<List<Note>> call(String userId) => _repository.watchNotes(userId);
}
