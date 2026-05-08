import 'package:equatable/equatable.dart';

import '../../domain/entities/app_user.dart';

enum SessionStatus { loading, authenticated, unauthenticated }

class SessionState extends Equatable {
  const SessionState({
    this.status = SessionStatus.loading,
    this.user,
  });

  final SessionStatus status;
  final AppUser? user;

  SessionState copyWith({
    SessionStatus? status,
    AppUser? user,
    bool clearUser = false,
  }) {
    return SessionState(
      status: status ?? this.status,
      user: clearUser ? null : user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [status, user];
}
