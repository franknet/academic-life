import 'package:academic_life/features/profile/domain/repository.dart';

class OpenProfileAppSettingsUseCase {
  final ProfileRepository repository;

  OpenProfileAppSettingsUseCase({required this.repository});

  Future<bool> call() => repository.openDeviceSettings();
}
