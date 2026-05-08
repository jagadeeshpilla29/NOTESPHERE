import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_logger.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this._signIn,
    this._signUp,
  ) : super(const AuthState());

  final SignIn _signIn;
  final SignUp _signUp;

  Future<void> submit({
    required AuthMode mode,
    required String email,
    required String password,
  }) async {
    AppLogger.log('AuthCubit', 'Submitting ${mode.name} for $email');
    emit(state.copyWith(status: AuthStatus.submitting, mode: mode));
    try {
      if (mode == AuthMode.signIn) {
        await _signIn(email: email, password: password);
      } else {
        await _signUp(email: email, password: password);
      }

      AppLogger.log('AuthCubit', '${mode.name} completed successfully');
      emit(state.copyWith(status: AuthStatus.success, clearMessage: true));
    } catch (error) {
      AppLogger.log('AuthCubit', '${mode.name} failed: $error');
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          message: error.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }

  void reset() => emit(state.copyWith(status: AuthStatus.idle, clearMessage: true));
}
