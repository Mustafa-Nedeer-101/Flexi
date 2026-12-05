import 'package:flexi/features/auth/domain/entities/auth_user.dart';

abstract interface class AuthenticationRepository {
  Stream<AuthUser?> get authStateChanges;

  Future<AuthUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<AuthUser> signUpWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<void> signOut();
}
