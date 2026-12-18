import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';

abstract class DashboardRepository {
  Stream<DashboardSummaryEntity?> watchSummary();

  String? getCurrentUserDisplayName();
}
