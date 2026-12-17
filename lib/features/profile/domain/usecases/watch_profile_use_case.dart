import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/domain/repository.dart';

class WatchProfileUseCase {
  final ProfileRepository repository;

  WatchProfileUseCase({required this.repository});

  Stream<ProfileEntity> call() => repository.watchProfile();
}
