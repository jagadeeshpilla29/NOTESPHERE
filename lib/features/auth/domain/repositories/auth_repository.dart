import '../entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> observeAuthState();
  Future<AppUser> signIn({
    required String email,
    required String password,
  });
  Future<AppUser> signUp({
    required String email,
    required String password,
  });
  Future<void> signOut();
  AppUser? currentUser();
}
