import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';

class AddPaymentUseCase {
  final FinanceRepository repository;

  AddPaymentUseCase({required this.repository});

  Future<void> call(PaymentEntity payment) => repository.addPayment(payment);
}
