import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_logger.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/delete_note.dart';
import '../../domain/usecases/watch_notes.dart';
import 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit(
    this._watchNotes,
    this._deleteNote,
    this._authRepository,
  ) : super(const NotesState());

  final WatchNotes _watchNotes;
  final DeleteNote _deleteNote;
  final AuthRepository _authRepository;
  StreamSubscription<List<Note>>? _subscription;

  void bindCurrentUser({bool force = false}) {
    final user = _authRepository.currentUser();
    if (user == null) {
      AppLogger.log('NotesCubit', 'Cannot bind notes: no active user');
      emit(const NotesState(status: NotesStatus.failure, errorMessage: 'No active user.'));
      return;
    }

    if (!force && state.userId == user.id && _subscription != null) {
      return;
    }

    AppLogger.log(
      'NotesCubit',
      force
          ? 'Refreshing notes stream for uid=${user.id}'
          : 'Binding notes stream for uid=${user.id}',
    );
    emit(state.copyWith(status: NotesStatus.loading, userId: user.id));
    _subscription?.cancel();
    _subscription = _watchNotes(user.id).listen(
      (notes) {
        AppLogger.log('NotesCubit', 'Notes stream update: ${notes.length} notes');
        final filtered = _applyQuery(notes, state.searchQuery);
        emit(
          state.copyWith(
            status: NotesStatus.loaded,
            notes: notes,
            filteredNotes: filtered,
            clearError: true,
          ),
        );
      },
      onError: (error) {
        AppLogger.log('NotesCubit', 'Notes stream failed: $error');
        emit(
          state.copyWith(
            status: NotesStatus.failure,
            errorMessage: 'Unable to load notes right now.',
          ),
        );
      },
    );
  }

  void updateQuery(String value) {
    final query = value.trim().toLowerCase();
    emit(
      state.copyWith(
        searchQuery: value,
        filteredNotes: _applyQuery(state.notes, query),
      ),
    );
  }

  Future<bool> delete(String noteId) async {
    try {
      AppLogger.log('NotesCubit', 'Deleting note $noteId');
      await _deleteNote(noteId);
      return true;
    } catch (_) {
      AppLogger.log('NotesCubit', 'Delete failed for note $noteId');
      emit(
        state.copyWith(
          status: NotesStatus.failure,
          errorMessage: 'Unable to delete the note.',
        ),
      );
      return false;
    }
  }

  List<Note> _applyQuery(List<Note> notes, String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return notes;
    return notes
        .where((note) => note.title.toLowerCase().contains(normalized))
        .toList(growable: false);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
