import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';

class WatchFinanceSummaryUseCase {
  final FinanceRepository repository;

  WatchFinanceSummaryUseCase({required this.repository});

  Stream<FinanceSummaryEntity?> call() => repository.watchSummary();
}
