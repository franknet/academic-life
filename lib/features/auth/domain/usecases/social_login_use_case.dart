import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/domain/repository.dart';

class SocialLoginUseCase {
  final AuthRepository repository;

  SocialLoginUseCase({required this.repository});

  Future<UserEntity> call(SocialAuthProvider provider) {
    return repository.loginWithSocial(provider);
  }
}
