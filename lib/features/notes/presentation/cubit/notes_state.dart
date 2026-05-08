import 'package:equatable/equatable.dart';

import '../../domain/entities/note.dart';

enum NotesStatus { initial, loading, loaded, failure }

class NotesState extends Equatable {
  const NotesState({
    this.status = NotesStatus.initial,
    this.notes = const [],
    this.filteredNotes = const [],
    this.searchQuery = '',
    this.errorMessage,
    this.userId,
  });

  final NotesStatus status;
  final List<Note> notes;
  final List<Note> filteredNotes;
  final String searchQuery;
  final String? errorMessage;
  final String? userId;

  NotesState copyWith({
    NotesStatus? status,
    List<Note>? notes,
    List<Note>? filteredNotes,
    String? searchQuery,
    String? errorMessage,
    String? userId,
    bool clearError = false,
  }) {
    return NotesState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      filteredNotes: filteredNotes ?? this.filteredNotes,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      userId: userId ?? this.userId,
    );
  }

  @override
  List<Object?> get props => [
        status,
        notes,
        filteredNotes,
        searchQuery,
        errorMessage,
        userId,
      ];
}
