import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';

class WatchPaymentsUseCase {
  final FinanceRepository repository;

  WatchPaymentsUseCase({required this.repository});

  Stream<List<PaymentEntity>> call() => repository.watchPayments();
}
