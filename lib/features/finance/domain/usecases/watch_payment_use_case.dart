import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';

class WatchPaymentUseCase {
  final FinanceRepository repository;

  WatchPaymentUseCase({required this.repository});

  Stream<PaymentEntity?> call(String id) => repository.watchPayment(id);
}
