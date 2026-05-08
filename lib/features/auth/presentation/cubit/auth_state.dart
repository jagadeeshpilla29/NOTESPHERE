import 'package:equatable/equatable.dart';

enum AuthMode { signIn, signUp }
enum AuthStatus { idle, submitting, success, failure }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.idle,
    this.mode = AuthMode.signIn,
    this.message,
  });

  final AuthStatus status;
  final AuthMode mode;
  final String? message;

  AuthState copyWith({
    AuthStatus? status,
    AuthMode? mode,
    String? message,
    bool clearMessage = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      mode: mode ?? this.mode,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, mode, message];
}
