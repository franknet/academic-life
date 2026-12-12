import 'package:academic_life/features/auth/data/models/user_model.dart';
import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/features/auth/domain/repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

/// Remote authentication data source backed by Firebase Authentication.
class AuthFirebaseDataSource {
  final FirebaseAuth firebaseAuth;
  Future<void>? _googleInitFuture;

  AuthFirebaseDataSource({required this.firebaseAuth});

  Future<void> _ensureGoogleInitialized() {
    if (kIsWeb) return Future.value();
    return _googleInitFuture ??= GoogleSignIn.instance.initialize();
  }

  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return await _credentialToModel(credential);
    } on FirebaseAuthException catch (e) {
      throw _mapException(e);
    }
  }

  Future<UserModel> signInWithSocial(SocialAuthProvider provider) {
    return switch (provider) {
      SocialAuthProvider.google => _signInWithGoogle(),
      SocialAuthProvider.apple => _signInWithApple(),
    };
  }

  Future<UserModel> _signInWithGoogle() async {
    try {
      if (kIsWeb) {
        final credential = await firebaseAuth.signInWithPopup(
          GoogleAuthProvider(),
        );
        return await _credentialToModel(credential);
      }

      await _ensureGoogleInitialized();
      final googleUser = await GoogleSignIn.instance.authenticate();
      final idToken = googleUser.authentication.idToken;
      if (idToken == null) {
        throw const AuthException(AuthErrorType.unknown);
      }

      final credential = await firebaseAuth.signInWithCredential(
        GoogleAuthProvider.credential(idToken: idToken),
      );
      return await _credentialToModel(credential);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const AuthException(AuthErrorType.cancelled);
      }
      throw AuthException(AuthErrorType.unknown, message: e.description);
    } on FirebaseAuthException catch (e) {
      throw _mapException(e);
    }
  }

  Future<UserModel> _signInWithApple() async {
    try {
      final appleProvider = AppleAuthProvider()
        ..addScope('email')
        ..addScope('name');

      final credential = kIsWeb
          ? await firebaseAuth.signInWithPopup(appleProvider)
          : await firebaseAuth.signInWithProvider(appleProvider);
      return await _credentialToModel(credential);
    } on FirebaseAuthException catch (e) {
      throw _mapException(e);
    }
  }

  Future<UserModel> registerWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthException(AuthErrorType.unknown);
      }
      final trimmedName = fullName.trim();
      if (trimmedName.isNotEmpty) {
        await user.updateDisplayName(trimmedName);
      }
      return _toModel(
        user,
        token: await user.getIdToken(),
        fallbackName: trimmedName,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapException(e);
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _mapException(e);
    }
  }

  /// Returns the currently authenticated user without refreshing the ID token.
  UserModel? get currentUser {
    final user = firebaseAuth.currentUser;
    if (user == null) return null;
    return _toModel(user);
  }

  /// Returns the persisted Firebase session user, refreshing its ID token.
  Future<UserModel?> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user == null) return null;
    try {
      return _toModel(user, token: await user.getIdToken());
    } on FirebaseAuthException catch (e) {
      throw _mapException(e);
    }
  }

  Future<void> signOut() async {
    if (!kIsWeb && _googleInitFuture != null) {
      await GoogleSignIn.instance.signOut();
    }
    await firebaseAuth.signOut();
  }

  Future<UserModel> _credentialToModel(UserCredential credential) async {
    final user = credential.user;
    if (user == null) {
      throw const AuthException(AuthErrorType.unknown);
    }
    return _toModel(user, token: await user.getIdToken());
  }

  UserModel _toModel(User user, {String? token, String? fallbackName}) {
    final email = user.email ?? '';
    final displayName = user.displayName?.trim();
    final resolvedName = (displayName != null && displayName.isNotEmpty)
        ? displayName
        : (fallbackName != null && fallbackName.isNotEmpty)
        ? fallbackName
        : email.split('@').first;

    return UserModel(
      id: user.uid,
      name: resolvedName,
      email: email,
      avatarUrl: user.photoURL,
      token: token,
    );
  }

  AuthException _mapException(FirebaseAuthException e) {
    final type = switch (e.code) {
      'invalid-email' => AuthErrorType.invalidEmail,
      'invalid-credential' ||
      'wrong-password' ||
      'INVALID_LOGIN_CREDENTIALS' => AuthErrorType.invalidCredentials,
      'user-not-found' => AuthErrorType.userNotFound,
      'user-disabled' => AuthErrorType.userDisabled,
      'too-many-requests' => AuthErrorType.tooManyRequests,
      'network-request-failed' => AuthErrorType.network,
      'user-token-expired' ||
      'requires-recent-login' => AuthErrorType.sessionExpired,
      'popup-closed-by-user' ||
      'cancelled-popup-request' ||
      'web-context-cancelled' => AuthErrorType.cancelled,
      'email-already-in-use' => AuthErrorType.emailAlreadyInUse,
      'weak-password' => AuthErrorType.weakPassword,
      'account-exists-with-different-credential' =>
        AuthErrorType.accountExistsWithDifferentCredential,
      'operation-not-allowed' => AuthErrorType.operationNotAllowed,
      _ => AuthErrorType.unknown,
    };
    return AuthException(type, message: e.message);
  }
}
