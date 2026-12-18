import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/finance/data/datasources/finance_database.dart';
import 'package:academic_life/features/finance/data/repository_impl.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/domain/repository.dart';
import 'package:academic_life/features/finance/domain/usecases/add_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/delete_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/update_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_finance_summary_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payment_use_case.dart';
import 'package:academic_life/features/finance/domain/usecases/watch_payments_use_case.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_bloc.dart';
import 'package:get_it/get_it.dart';

class FinanceDI {
  static void register(GetIt getIt) {
    // Data Sources
    getIt.registerLazySingleton<FinanceDatabase>(
      () => FinanceDatabase(
        authDataSource: getIt<AuthFirebaseDataSource>(),
      ),
    );

    // Repositories
    getIt.registerLazySingleton<FinanceRepository>(
      () => FinanceRepositoryImpl(
        financeDatabase: getIt<FinanceDatabase>(),
      ),
    );

    // Use Cases
    getIt.registerLazySingleton<WatchPaymentsUseCase>(
      () => WatchPaymentsUseCase(repository: getIt<FinanceRepository>()),
    );
    getIt.registerLazySingleton<WatchPaymentUseCase>(
      () => WatchPaymentUseCase(repository: getIt<FinanceRepository>()),
    );
    getIt.registerLazySingleton<WatchFinanceSummaryUseCase>(
      () => WatchFinanceSummaryUseCase(
        repository: getIt<FinanceRepository>(),
      ),
    );
    getIt.registerLazySingleton<AddPaymentUseCase>(
      () => AddPaymentUseCase(repository: getIt<FinanceRepository>()),
    );
    getIt.registerLazySingleton<UpdatePaymentUseCase>(
      () => UpdatePaymentUseCase(repository: getIt<FinanceRepository>()),
    );
    getIt.registerLazySingleton<DeletePaymentUseCase>(
      () => DeletePaymentUseCase(repository: getIt<FinanceRepository>()),
    );

    // BLoCs
    getIt.registerFactory<FinanceBloc>(
      () => FinanceBloc(
        watchPaymentsUseCase: getIt<WatchPaymentsUseCase>(),
        watchFinanceSummaryUseCase: getIt<WatchFinanceSummaryUseCase>(),
        addPaymentUseCase: getIt<AddPaymentUseCase>(),
      ),
    );
    getIt.registerFactoryParam<FinancePaymentDetailBloc, PaymentEntity, void>(
      (initialPayment, _) => FinancePaymentDetailBloc(
        initialPayment: initialPayment,
        watchPaymentUseCase: getIt<WatchPaymentUseCase>(),
        updatePaymentUseCase: getIt<UpdatePaymentUseCase>(),
        deletePaymentUseCase: getIt<DeletePaymentUseCase>(),
      ),
    );
  }
}
