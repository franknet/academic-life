enum AuthErrorType {
  invalidEmail,
  invalidCredentials,
  userNotFound,
  userDisabled,
  tooManyRequests,
  network,
  sessionExpired,
  cancelled,
  emailAlreadyInUse,
  weakPassword,
  accountExistsWithDifferentCredential,
  operationNotAllowed,
  unknown,
}

/// Domain-level authentication failure, independent of the auth provider.
class AuthException implements Exception {
  final AuthErrorType type;
  final String? message;

  const AuthException(this.type, {this.message});

  @override
  String toString() => 'AuthException($type${message != null ? ': $message' : ''})';
}
