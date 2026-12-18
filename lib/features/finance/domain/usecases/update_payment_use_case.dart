import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';

class UpdatePaymentUseCase {
  final FinanceRepository repository;

  UpdatePaymentUseCase({required this.repository});

  Future<void> call(PaymentEntity payment) => repository.updatePayment(payment);
}
