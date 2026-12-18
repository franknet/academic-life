import 'package:academic_life/features/finance/data/datasources/finance_database.dart';
import 'package:academic_life/features/finance/data/models/payment_model.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';

class FinanceRepositoryImpl implements FinanceRepository {
  final FinanceDatabase financeDatabase;

  FinanceRepositoryImpl({required this.financeDatabase});

  @override
  Stream<List<PaymentEntity>> watchPayments() {
    return financeDatabase.watchPayments().map(
      (models) => models.map((model) => model.toEntity()).toList(),
    );
  }

  @override
  Stream<PaymentEntity?> watchPayment(String id) {
    return financeDatabase.watchPayment(id).map((model) => model?.toEntity());
  }

  @override
  Stream<FinanceSummaryEntity?> watchSummary() {
    return financeDatabase.watchSummary().map((model) => model?.toEntity());
  }

  @override
  Future<void> addPayment(PaymentEntity payment) {
    return financeDatabase.addPayment(PaymentModel.fromEntity(payment));
  }

  @override
  Future<void> updatePayment(PaymentEntity payment) {
    return financeDatabase.updatePayment(PaymentModel.fromEntity(payment));
  }

  @override
  Future<void> deletePayment(String id) {
    return financeDatabase.deletePayment(id);
  }
}
