import 'package:academic_life/core/networking/http_client.dart';

class LoginRequest extends HttpPostRequest {
  LoginRequest({required String email, required String password})
    : super(url: '/auth/login', body: {'email': email, 'password': password});
}

class SocialLoginRequest extends HttpPostRequest {
  SocialLoginRequest({required String provider})
    : super(url: '/auth/social', body: {'provider': provider});
}

class RegisterRequest extends HttpPostRequest {
  RegisterRequest({
    required String fullName,
    required String email,
    required String password,
  }) : super(
         url: '/auth/register',
         body: {'name': fullName, 'email': email, 'password': password},
       );
}

class RecoverPasswordRequest extends HttpPostRequest {
  RecoverPasswordRequest({required String identifier})
    : super(url: '/auth/recover-password', body: {'identifier': identifier});
}
