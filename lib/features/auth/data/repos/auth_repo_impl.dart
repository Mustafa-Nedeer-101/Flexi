import 'package:firebase_auth/firebase_auth.dart';
import 'package:flexi/features/auth/domain/repos/auth_repo.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/failures/auth_failure.dart';
import '../datasources/firebase_auth_datasource.dart';
import '../mappers/firebase_user_mapper.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final FirebaseAuthDataSource _dataSource;

  AuthenticationRepositoryImpl(this._dataSource);

  @override
  Stream<AuthUser?> get authStateChanges {
    return _dataSource.userChanges.map((user) => user?.toDomain());
  }

  @override
  Future<AuthUser> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _dataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw const AuthFailure(AuthFailureType.unknown);
      }

      return user.toDomain();
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    }
  }

  @override
  Future<AuthUser> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _dataSource.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw const AuthFailure(AuthFailureType.unknown);
      }

      return user.toDomain();
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _dataSource.signOut();
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseException(e);
    }
  }

  AuthFailure _mapFirebaseException(FirebaseAuthException exception) {
    switch (exception.code) {
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return const AuthFailure(AuthFailureType.invalidCredentials);

      case 'email-already-in-use':
        return const AuthFailure(AuthFailureType.emailAlreadyInUse);

      case 'weak-password':
        return const AuthFailure(AuthFailureType.weakPassword);

      case 'network-request-failed':
        return const AuthFailure(AuthFailureType.network);

      default:
        return const AuthFailure(AuthFailureType.unknown);
    }
  }
}
