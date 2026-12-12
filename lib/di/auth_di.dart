import 'package:academic_life/features/auth/data/datasources/auth_firebase_data_source.dart';
import 'package:academic_life/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:academic_life/features/auth/data/repository_impl.dart';
import 'package:academic_life/features/auth/domain/repository.dart';
import 'package:academic_life/features/auth/domain/usecases/clear_saved_credential_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/get_saved_credential_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/login_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/login_with_saved_credential_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/recover_password_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/register_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/social_login_use_case.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';

class AuthDI {
  static void register(GetIt getIt) {
    // External / Storage
    getIt.registerLazySingleton<FlutterSecureStorage>(
      () => const FlutterSecureStorage(),
    );
    getIt.registerLazySingleton<LocalAuthentication>(
      () => LocalAuthentication(),
    );
    getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

    // Data Sources
    getIt.registerLazySingleton<AuthFirebaseDataSource>(
      () => AuthFirebaseDataSource(firebaseAuth: getIt<FirebaseAuth>()),
    );
    getIt.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSource(
        secureStorage: getIt<FlutterSecureStorage>(),
        localAuth: getIt<LocalAuthentication>(),
      ),
    );

    // Repositories
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        firebaseDataSource: getIt<AuthFirebaseDataSource>(),
        localDataSource: getIt<AuthLocalDataSource>(),
      ),
    );

    // Use Cases
    getIt.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(repository: getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<LoginWithSavedCredentialUseCase>(
      () =>
          LoginWithSavedCredentialUseCase(repository: getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<SocialLoginUseCase>(
      () => SocialLoginUseCase(repository: getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<RegisterUseCase>(
      () => RegisterUseCase(repository: getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<RecoverPasswordUseCase>(
      () => RecoverPasswordUseCase(repository: getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<GetSavedCredentialUseCase>(
      () => GetSavedCredentialUseCase(repository: getIt<AuthRepository>()),
    );
    getIt.registerLazySingleton<ClearSavedCredentialUseCase>(
      () => ClearSavedCredentialUseCase(repository: getIt<AuthRepository>()),
    );

    // BLoCs
    getIt.registerFactory<LoginBloc>(
      () => LoginBloc(
        loginUseCase: getIt<LoginUseCase>(),
        loginWithSavedCredentialUseCase:
            getIt<LoginWithSavedCredentialUseCase>(),
        socialLoginUseCase: getIt<SocialLoginUseCase>(),
        getSavedCredentialUseCase: getIt<GetSavedCredentialUseCase>(),
        clearSavedCredentialUseCase: getIt<ClearSavedCredentialUseCase>(),
      ),
    );
    getIt.registerFactory<RegisterBloc>(
      () => RegisterBloc(registerUseCase: getIt<RegisterUseCase>()),
    );
    getIt.registerFactory<RecoverPasswordBloc>(
      () => RecoverPasswordBloc(
        recoverPasswordUseCase: getIt<RecoverPasswordUseCase>(),
      ),
    );
  }
}
