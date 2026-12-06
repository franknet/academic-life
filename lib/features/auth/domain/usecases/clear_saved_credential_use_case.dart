import 'package:academic_life/features/auth/domain/repository.dart';

class ClearSavedCredentialUseCase {
  final AuthRepository repository;

  ClearSavedCredentialUseCase({required this.repository});

  Future<void> call() {
    return repository.clearSavedCredential();
  }
}
