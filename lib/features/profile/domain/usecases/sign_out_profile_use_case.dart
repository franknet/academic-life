import 'package:academic_life/features/profile/domain/repository.dart';

class SignOutProfileUseCase {
  final ProfileRepository repository;

  SignOutProfileUseCase({required this.repository});

  Future<void> call() => repository.signOut();
}
