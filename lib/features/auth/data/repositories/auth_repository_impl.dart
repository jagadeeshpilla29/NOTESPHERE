import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/utils/app_logger.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  AppUser? currentUser() {
    final user = _remoteDataSource.currentUser();
    return user == null ? null : _mapUser(user);
  }

  @override
  Stream<AppUser?> observeAuthState() {
    return _remoteDataSource.authStateChanges().map(
          (user) => user == null ? null : _mapUser(user),
        );
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.signIn(
        email: email,
        password: password,
      );
      AppLogger.log(
        'AuthRepository',
        'Mapped sign in result to app user uid=${result.user?.uid}',
      );
      return _mapUser(result.user!);
    } on FirebaseAuthException catch (error) {
      AppLogger.log(
        'AuthRepository',
        'Firebase sign in failed: code=${error.code}, message=${error.message}',
      );
      throw Exception(_mapAuthError(error));
    }
  }

  @override
  Future<void> signOut() => _remoteDataSource.signOut();

  @override
  Future<AppUser> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.signUp(
        email: email,
        password: password,
      );
      AppLogger.log(
        'AuthRepository',
        'Mapped sign up result to app user uid=${result.user?.uid}',
      );
      return _mapUser(result.user!);
    } on FirebaseAuthException catch (error) {
      AppLogger.log(
        'AuthRepository',
        'Firebase sign up failed: code=${error.code}, message=${error.message}',
      );
      throw Exception(_mapAuthError(error));
    }
  }

  AppUser _mapUser(User user) {
    return AppUser(
      id: user.uid,
      email: user.email ?? '',
    );
  }

  String _mapAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'The email or password does not match our records.';
      case 'email-already-in-use':
        return 'An account already exists for this email.';
      case 'weak-password':
        return 'Choose a stronger password with at least 6 characters.';
      case 'network-request-failed':
        return 'Please check your connection and try again.';
      default:
        return error.message ?? 'Something went wrong. Please try again.';
    }
  }
}
