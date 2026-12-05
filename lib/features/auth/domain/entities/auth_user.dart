class AuthUser {
  final String id;
  final String? email;
  final String? displayName;
  final bool emailVerified;

  const AuthUser({
    required this.id,
    this.email,
    this.displayName,
    required this.emailVerified,
  });
}
