import 'package:academic_life/features/dashboard/domain/repository.dart';

class GetDashboardUserNameUseCase {
  final DashboardRepository repository;

  GetDashboardUserNameUseCase({required this.repository});

  String? call() => repository.getCurrentUserDisplayName();
}
