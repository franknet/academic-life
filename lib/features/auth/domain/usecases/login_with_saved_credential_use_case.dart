import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/domain/repository.dart';

class LoginWithSavedCredentialUseCase {
  final AuthRepository repository;

  LoginWithSavedCredentialUseCase({required this.repository});

  Future<UserEntity> call() {
    return repository.loginWithSavedCredential();
  }
}
