import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/features/auth/domain/repository.dart';

class GetSavedCredentialUseCase {
  final AuthRepository repository;

  GetSavedCredentialUseCase({required this.repository});

  Future<SavedCredentialEntity?> call() {
    return repository.getSavedCredential();
  }
}
