import 'package:equatable/equatable.dart';

enum NoteEditorStatus { idle, saving, success, failure }

class NoteEditorState extends Equatable {
  const NoteEditorState({
    this.status = NoteEditorStatus.idle,
    this.errorMessage,
  });

  final NoteEditorStatus status;
  final String? errorMessage;

  NoteEditorState copyWith({
    NoteEditorStatus? status,
    String? errorMessage,
    bool clearError = false,
  }) {
    return NoteEditorState(
      status: status ?? this.status,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
