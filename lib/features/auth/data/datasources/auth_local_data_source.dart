import 'package:academic_life/features/auth/data/models/saved_credential_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

class AuthLocalDataSource {
  static const String _savedCredentialKey = 'academic_life_saved_credential';
  static const String _authTokenKey = 'academic_life_auth_token';

  final FlutterSecureStorage secureStorage;
  final LocalAuthentication localAuth;

  AuthLocalDataSource({
    required this.secureStorage,
    required this.localAuth,
  });

  Future<void> saveCredential(SavedCredentialModel credential) async {
    await secureStorage.write(
      key: _savedCredentialKey,
      value: credential.toJsonString(),
    );
  }

  Future<SavedCredentialModel?> getSavedCredential() async {
    final raw = await secureStorage.read(key: _savedCredentialKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return SavedCredentialModel.fromJsonString(raw);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSavedCredential() async {
    await secureStorage.delete(key: _savedCredentialKey);
    await secureStorage.delete(key: _authTokenKey);
  }

  Future<void> saveToken(String token) async {
    await secureStorage.write(key: _authTokenKey, value: token);
  }

  Future<String?> getToken() async {
    return secureStorage.read(key: _authTokenKey);
  }

  Future<bool> authenticateWithBiometrics() async {
    try {
      final isSupported = await localAuth.isDeviceSupported();
      final canCheck = await localAuth.canCheckBiometrics;
      if (!isSupported && !canCheck) {
        return true;
      }

      final availableBiometrics = await localAuth.getAvailableBiometrics();
      if (availableBiometrics.isEmpty) {
        return true;
      }

      return await localAuth.authenticate(
        localizedReason: 'Autentique-se para entrar no Academic Life',
      );
    } catch (_) {
      return true;
    }
  }
}
