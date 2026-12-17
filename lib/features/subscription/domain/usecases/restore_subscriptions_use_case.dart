import 'package:academic_life/features/subscription/domain/repository.dart';

class RestoreSubscriptionsUseCase {
  final SubscriptionRepository repository;

  RestoreSubscriptionsUseCase({required this.repository});

  Future<void> call() async {
    return repository.restorePurchases();
  }
}
