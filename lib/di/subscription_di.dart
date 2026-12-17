import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/subscription/data/datasources/subscription_database.dart';
import 'package:academic_life/features/subscription/data/datasources/subscription_iap_data_source.dart';
import 'package:academic_life/features/subscription/data/repository_impl.dart';
import 'package:academic_life/features/subscription/data/subscription_mock_repository_impl.dart';
import 'package:academic_life/features/subscription/domain/repository.dart';
import 'package:academic_life/features/subscription/domain/usecases/complete_subscription_purchase_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/get_subscription_products_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/purchase_subscription_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/restore_subscriptions_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/save_subscription_purchase_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_active_subscription_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_purchase_updates_use_case.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:get_it/get_it.dart';

class SubscriptionDI {
  static const bool useMockRepository = bool.fromEnvironment(
    'USE_MOCK_SUBSCRIPTION',
    defaultValue: false,
  );

  static void register(GetIt getIt, {bool? useMock}) {
    final resolvedUseMock = useMock ?? useMockRepository;

    // Data Sources
    getIt.registerLazySingleton<SubscriptionDatabase>(
      () => SubscriptionDatabase(
        authDataSource: getIt<AuthFirebaseDataSource>(),
      ),
    );
    getIt.registerLazySingleton<SubscriptionIapDataSource>(
      () => SubscriptionIapDataSource(),
    );

    // Repositories
    getIt.registerLazySingleton<SubscriptionRepository>(() {
      if (resolvedUseMock) {
        return SubscriptionMockRepositoryImpl(
          subscriptionDatabase: getIt<SubscriptionDatabase>(),
          authDataSource: getIt<AuthFirebaseDataSource>(),
        );
      }
      return SubscriptionRepositoryImpl(
        iapDataSource: getIt<SubscriptionIapDataSource>(),
        subscriptionDatabase: getIt<SubscriptionDatabase>(),
        authDataSource: getIt<AuthFirebaseDataSource>(),
      );
    });

    // Use Cases
    getIt.registerLazySingleton<GetSubscriptionProductsUseCase>(
      () => GetSubscriptionProductsUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );
    getIt.registerLazySingleton<PurchaseSubscriptionUseCase>(
      () => PurchaseSubscriptionUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );
    getIt.registerLazySingleton<RestoreSubscriptionsUseCase>(
      () => RestoreSubscriptionsUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );
    getIt.registerLazySingleton<WatchPurchaseUpdatesUseCase>(
      () => WatchPurchaseUpdatesUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );
    getIt.registerLazySingleton<CompleteSubscriptionPurchaseUseCase>(
      () => CompleteSubscriptionPurchaseUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );
    getIt.registerLazySingleton<SaveSubscriptionPurchaseUseCase>(
      () => SaveSubscriptionPurchaseUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );
    getIt.registerLazySingleton<WatchActiveSubscriptionUseCase>(
      () => WatchActiveSubscriptionUseCase(
        repository: getIt<SubscriptionRepository>(),
      ),
    );

    // BLoCs
    getIt.registerFactory<SubscriptionBloc>(
      () => SubscriptionBloc(
        getSubscriptionProductsUseCase:
            getIt<GetSubscriptionProductsUseCase>(),
        purchaseSubscriptionUseCase: getIt<PurchaseSubscriptionUseCase>(),
        restoreSubscriptionsUseCase: getIt<RestoreSubscriptionsUseCase>(),
        watchPurchaseUpdatesUseCase: getIt<WatchPurchaseUpdatesUseCase>(),
        completeSubscriptionPurchaseUseCase:
            getIt<CompleteSubscriptionPurchaseUseCase>(),
        saveSubscriptionPurchaseUseCase:
            getIt<SaveSubscriptionPurchaseUseCase>(),
        watchActiveSubscriptionUseCase:
            getIt<WatchActiveSubscriptionUseCase>(),
      ),
    );
  }
}
