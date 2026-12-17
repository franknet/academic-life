import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_product_entity.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';

class GetSubscriptionProductsUseCase {
  final SubscriptionRepository repository;

  GetSubscriptionProductsUseCase({required this.repository});

  Future<List<SubscriptionProductEntity>> call() async {
    final available = await repository.isStoreAvailable();
    if (!available) {
      throw const SubscriptionException(SubscriptionErrorType.storeUnavailable);
    }
    return repository.getProducts();
  }
}
