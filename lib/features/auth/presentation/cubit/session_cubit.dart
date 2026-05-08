import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/observe_auth_state.dart';
import '../../domain/usecases/sign_out.dart';
import 'session_state.dart';

class SessionCubit extends Cubit<SessionState> {
  SessionCubit(
    this._observeAuthState,
    this._signOut,
  ) : super(const SessionState());

  final ObserveAuthState _observeAuthState;
  final SignOut _signOut;
  StreamSubscription? _subscription;

  void startListening() {
    _subscription ??= _observeAuthState().listen((user) {
      if (user == null) {
        emit(
          state.copyWith(
            status: SessionStatus.unauthenticated,
            clearUser: true,
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: SessionStatus.authenticated,
          user: user,
        ),
      );
    });
  }

  Future<void> logout() => _signOut();

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
