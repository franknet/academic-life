import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/features/auth/domain/entities/user_entity.dart';

enum SocialAuthProvider { google, apple }

abstract class AuthRepository {
  Future<UserEntity> login({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  Future<UserEntity> loginWithSavedCredential();

  Future<UserEntity> loginWithSocial(SocialAuthProvider provider);

  Future<UserEntity> register({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> recoverPassword({required String identifier});

  Future<SavedCredentialEntity?> getSavedCredential();

  Future<void> clearSavedCredential();
}
