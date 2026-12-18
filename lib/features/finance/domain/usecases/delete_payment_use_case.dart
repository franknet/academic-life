import 'package:academic_life/features/finance/domain/repository.dart';

class DeletePaymentUseCase {
  final FinanceRepository repository;

  DeletePaymentUseCase({required this.repository});

  Future<void> call(String id) => repository.deletePayment(id);
}
