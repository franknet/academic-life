import 'package:academic_life/features/auth/domain/repository.dart';

class RecoverPasswordUseCase {
  final AuthRepository repository;

  RecoverPasswordUseCase({required this.repository});

  Future<void> call({required String identifier}) {
    return repository.recoverPassword(identifier: identifier);
  }
}
