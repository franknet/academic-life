import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/features/auth/data/datasources/auth_request.dart';
import 'package:academic_life/features/auth/data/models/user_model.dart';

class AuthApi {
  final HttpClient client;

  AuthApi({required this.client});

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await client.request(
      LoginRequest(email: email, password: password),
    );
    if (response.isSuccessful && response.data is Map<String, dynamic>) {
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw Exception('Falha ao realizar login');
  }

  Future<UserModel> loginWithSocial({required String provider}) async {
    final response = await client.request(
      SocialLoginRequest(provider: provider),
    );
    if (response.isSuccessful && response.data is Map<String, dynamic>) {
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw Exception('Falha ao autenticar com $provider');
  }

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final response = await client.request(
      RegisterRequest(fullName: fullName, email: email, password: password),
    );
    if (response.isSuccessful && response.data is Map<String, dynamic>) {
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    }
    throw Exception('Falha ao criar conta');
  }

  Future<void> recoverPassword({required String identifier}) async {
    final response = await client.request(
      RecoverPasswordRequest(identifier: identifier),
    );
    if (!response.isSuccessful) {
      throw Exception('Falha ao enviar instruções de recuperação');
    }
  }
}
