import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/domain/repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<UserEntity> call({
    required String email,
    required String password,
    bool rememberMe = false,
  }) {
    return repository.login(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
  }
}
