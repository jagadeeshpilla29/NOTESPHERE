import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/utils/app_logger.dart';

abstract class AuthRemoteDataSource {
  Stream<User?> authStateChanges();
  Future<UserCredential> signIn({
    required String email,
    required String password,
  });
  Future<UserCredential> signUp({
    required String email,
    required String password,
  });
  Future<void> signOut();
  User? currentUser();
}

class FirebaseAuthRemoteDataSource implements AuthRemoteDataSource {
  FirebaseAuthRemoteDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  @override
  Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges().map((
    user,
  ) {
    AppLogger.log(
      'FirebaseAuth',
      user == null
          ? 'Auth state changed: signed out'
          : 'Auth state changed: uid=${user.uid}, email=${user.email}',
    );
    return user;
  });

  @override
  User? currentUser() => _firebaseAuth.currentUser;

  @override
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    AppLogger.log('FirebaseAuth', 'Sign in requested for $email');
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    AppLogger.log(
      'FirebaseAuth',
      'Sign in succeeded: uid=${credential.user?.uid}, email=${credential.user?.email}',
    );
    return credential;
  }

  @override
  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    AppLogger.log('FirebaseAuth', 'Sign up requested for $email');
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    AppLogger.log(
      'FirebaseAuth',
      'Sign up succeeded: uid=${credential.user?.uid}, email=${credential.user?.email}',
    );
    return credential;
  }

  @override
  Future<void> signOut() async {
    AppLogger.log('FirebaseAuth', 'Sign out requested');
    await _firebaseAuth.signOut();
    AppLogger.log('FirebaseAuth', 'Sign out succeeded');
  }
}
