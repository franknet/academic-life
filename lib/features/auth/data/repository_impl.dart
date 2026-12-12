import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:academic_life/features/auth/data/models/saved_credential_model.dart';
import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/domain/repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthFirebaseDataSource firebaseDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.firebaseDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    final userModel = await firebaseDataSource.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (userModel.token != null) {
      await localDataSource.saveToken(userModel.token!);
    }

    if (rememberMe) {
      await localDataSource.saveCredential(
        SavedCredentialModel(
          email: userModel.email,
          name: userModel.name,
          course: userModel.course,
          institution: userModel.institution,
          registrationNumber: userModel.registrationNumber,
          avatarUrl: userModel.avatarUrl,
        ),
      );
    } else {
      await localDataSource.clearSavedCredential();
    }

    return userModel.toEntity();
  }

  @override
  Future<UserEntity> loginWithSavedCredential() async {
    final saved = await localDataSource.getSavedCredential();
    if (saved == null) {
      throw Exception('Nenhuma credencial salva encontrada');
    }

    final authenticated = await localDataSource.authenticateWithBiometrics();
    if (!authenticated) {
      throw Exception('Autenticação biométrica cancelada');
    }

    // Firebase persists the session; require it to still be valid.
    final current = await firebaseDataSource.getCurrentUser();
    if (current == null ||
        current.email.toLowerCase() != saved.email.toLowerCase()) {
      throw const AuthException(AuthErrorType.sessionExpired);
    }

    if (current.token != null) {
      await localDataSource.saveToken(current.token!);
    }

    return UserEntity(
      id: current.id,
      name: saved.name,
      email: current.email,
      course: saved.course,
      institution: saved.institution,
      registrationNumber: saved.registrationNumber,
      avatarUrl: current.avatarUrl ?? saved.avatarUrl,
      token: current.token,
    );
  }

  @override
  Future<UserEntity> loginWithSocial(SocialAuthProvider provider) async {
    final userModel = await firebaseDataSource.signInWithSocial(provider);

    if (userModel.token != null) {
      await localDataSource.saveToken(userModel.token!);
    }

    return userModel.toEntity();
  }

  @override
  Future<UserEntity> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final userModel = await firebaseDataSource.registerWithEmailAndPassword(
      fullName: fullName,
      email: email,
      password: password,
    );

    if (userModel.token != null) {
      await localDataSource.saveToken(userModel.token!);
    }

    return userModel.toEntity();
  }

  @override
  Future<void> recoverPassword({required String identifier}) async {
    final email = identifier.trim();
    // Firebase Auth resets passwords by e-mail only.
    if (!email.contains('@')) {
      throw const AuthException(AuthErrorType.invalidEmail);
    }
    await firebaseDataSource.sendPasswordResetEmail(email: email);
  }

  @override
  Future<SavedCredentialEntity?> getSavedCredential() async {
    final saved = await localDataSource.getSavedCredential();
    return saved?.toEntity();
  }

  @override
  Future<void> clearSavedCredential() async {
    await localDataSource.clearSavedCredential();
    await firebaseDataSource.signOut();
  }
}
