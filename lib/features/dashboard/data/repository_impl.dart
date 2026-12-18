import 'package:academic_life/features/dashboard/data/datasources/dashboard_database.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/domain/repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardDatabase dashboardDatabase;

  DashboardRepositoryImpl({required this.dashboardDatabase});

  @override
  Stream<DashboardSummaryEntity?> watchSummary() {
    return dashboardDatabase.watchSummary().map((model) => model?.toEntity());
  }

  @override
  String? getCurrentUserDisplayName() {
    return dashboardDatabase.getCurrentUserDisplayName();
  }
}
