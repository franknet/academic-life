import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/domain/repository.dart';

class WatchDashboardSummaryUseCase {
  final DashboardRepository repository;

  WatchDashboardSummaryUseCase({required this.repository});

  Stream<DashboardSummaryEntity?> call() => repository.watchSummary();
}
