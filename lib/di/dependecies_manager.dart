import 'package:academic_life/core/networking/http_client.dart';
import 'package:academic_life/di/auth_di.dart';
import 'package:academic_life/di/dashboard_di.dart';
import 'package:academic_life/di/disciplines_di.dart';
import 'package:academic_life/di/finance_di.dart';
import 'package:academic_life/di/home_di.dart';
import 'package:academic_life/di/profile_di.dart';
import 'package:academic_life/di/schedule_di.dart';
import 'package:academic_life/di/subscription_di.dart';
import 'package:get_it/get_it.dart';

/// Manager for registering and resolving dependencies with GetIt.
class DependenciesManager {
  static final instance = DependenciesManager();

  final GetIt _getIt = GetIt.instance;

  T get<T extends Object>() => _getIt<T>();

  T getWithParam<T extends Object, P>(P param) => _getIt<T>(param1: param);

  void init() {
    // Core
    _getIt.registerLazySingleton<HttpClient>(() => HttpClientDio());

    // Auth Feature
    AuthDI.register(_getIt);

    // Subscription Feature
    SubscriptionDI.register(_getIt);

    // Profile Feature
    ProfileDI.register(_getIt);

    // Home Feature
    HomeDI.register(_getIt);

    // Disciplines Feature
    DisciplinesDI.register(_getIt);

    // Finance Feature
    FinanceDI.register(_getIt);

    // Schedule Feature
    ScheduleDI.register(_getIt);

    // Dashboard Feature
    DashboardDI.register(_getIt);
  }
}
