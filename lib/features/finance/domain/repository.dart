import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';

abstract class FinanceRepository {
  Stream<List<PaymentEntity>> watchPayments();

  Stream<PaymentEntity?> watchPayment(String id);

  Stream<FinanceSummaryEntity?> watchSummary();

  Future<void> addPayment(PaymentEntity payment);

  Future<void> updatePayment(PaymentEntity payment);

  Future<void> deletePayment(String id);
}
