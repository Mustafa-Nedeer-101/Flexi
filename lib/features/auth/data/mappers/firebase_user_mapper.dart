import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/auth_user.dart';

extension FirebaseUserMapper on User {
  AuthUser toDomain() {
    return AuthUser(
      id: uid,
      email: email,
      displayName: displayName,
      emailVerified: emailVerified,
    );
  }
}
