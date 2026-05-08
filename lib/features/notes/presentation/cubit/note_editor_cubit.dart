import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_logger.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/save_note.dart';
import 'note_editor_state.dart';

class NoteEditorCubit extends Cubit<NoteEditorState> {
  NoteEditorCubit(
    this._saveNote,
    this._authRepository,
  ) : super(const NoteEditorState());

  final SaveNote _saveNote;
  final AuthRepository _authRepository;

  Future<void> save({
    String? existingId,
    DateTime? createdAt,
    required String title,
    required String content,
  }) async {
    final operation = existingId == null ? 'create' : 'update';
    final user = _authRepository.currentUser();
    if (user == null) {
      AppLogger.log(
        'NoteEditorCubit',
        'Cannot $operation note: no active user',
      );
      emit(
        state.copyWith(
          status: NoteEditorStatus.failure,
          errorMessage: 'Your session expired. Please sign in again.',
        ),
      );
      return;
    }

    AppLogger.log(
      'NoteEditorCubit',
      'Submitting $operation for userId=${user.id} existingId=$existingId',
    );
    emit(state.copyWith(status: NoteEditorStatus.saving, clearError: true));
    final now = DateTime.now();

    try {
      final noteId = existingId ?? _createId();
      await _saveNote(
        Note(
          id: noteId,
          title: title.trim(),
          content: content.trim(),
          createdAt: createdAt ?? now,
          updatedAt: now,
          userId: user.id,
        ),
      );
      AppLogger.log(
        'NoteEditorCubit',
        '$operation succeeded for noteId=$noteId',
      );
      emit(state.copyWith(status: NoteEditorStatus.success));
    } catch (error) {
      AppLogger.log(
        'NoteEditorCubit',
        '$operation failed for existingId=$existingId: $error',
      );
      emit(
        state.copyWith(
          status: NoteEditorStatus.failure,
          errorMessage: 'We could not save your note right now.',
        ),
      );
    }
  }

  void reset() {
    emit(const NoteEditorState());
  }

  String _createId() {
    final seed = DateTime.now().microsecondsSinceEpoch;
    return '${seed.toRadixString(16)}${Random().nextInt(99999)}';
  }
}
