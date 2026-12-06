import 'package:academic_life/features/auth/data/datasources/auth_api.dart';
import 'package:academic_life/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:academic_life/features/auth/data/models/saved_credential_model.dart';
import 'package:academic_life/features/auth/data/models/user_model.dart';
import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/domain/repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi authApi;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({required this.authApi, required this.localDataSource});

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    UserModel userModel;
    try {
      userModel = await authApi.login(email: email, password: password);
    } catch (_) {
      // Offline / prototype fallback when no backend is configured
      userModel = _buildPrototypeUser(email: email);
    }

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

    final token = await localDataSource.getToken();
    return UserEntity(
      id: saved.registrationNumber ?? saved.email,
      name: saved.name,
      email: saved.email,
      course: saved.course,
      institution: saved.institution,
      registrationNumber: saved.registrationNumber,
      avatarUrl: saved.avatarUrl,
      token: token ?? 'saved-session-token',
    );
  }

  @override
  Future<UserEntity> loginWithSocial(SocialAuthProvider provider) async {
    UserModel userModel;
    try {
      userModel = await authApi.loginWithSocial(provider: provider.name);
    } catch (_) {
      userModel = _buildPrototypeUser(
        email: provider == SocialAuthProvider.google
            ? 'beatriz.oliveira@usp.br'
            : 'beatriz.apple@usp.br',
      );
    }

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
    UserModel userModel;
    try {
      userModel = await authApi.register(
        fullName: fullName,
        email: email,
        password: password,
      );
    } catch (_) {
      userModel = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: fullName.trim(),
        email: email.trim(),
        course: 'Engenharia de Software',
        institution: 'USP',
        registrationNumber: '2024.10892',
        token: 'prototype-register-token',
      );
    }

    if (userModel.token != null) {
      await localDataSource.saveToken(userModel.token!);
    }

    return userModel.toEntity();
  }

  @override
  Future<void> recoverPassword({required String identifier}) async {
    try {
      await authApi.recoverPassword(identifier: identifier);
    } catch (_) {
      // Prototype fallback when no backend is configured
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
  }

  @override
  Future<SavedCredentialEntity?> getSavedCredential() async {
    final saved = await localDataSource.getSavedCredential();
    return saved?.toEntity();
  }

  @override
  Future<void> clearSavedCredential() async {
    await localDataSource.clearSavedCredential();
  }

  UserModel _buildPrototypeUser({required String email}) {
    final normalized = email.trim();
    final namePart = normalized.split('@').first;
    final displayName = namePart.isEmpty
        ? 'Beatriz Oliveira'
        : namePart
              .split(RegExp(r'[._-]'))
              .where((s) => s.isNotEmpty)
              .map((s) => '${s[0].toUpperCase()}${s.substring(1)}')
              .join(' ');

    return UserModel(
      id: 'user-1',
      name: displayName,
      email: normalized.isEmpty ? 'aluno@universidade.br' : normalized,
      course: 'Engenharia de Software',
      institution: 'USP',
      registrationNumber: '2024.10892',
      token: 'prototype-jwt-token',
    );
  }
}
