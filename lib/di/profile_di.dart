import 'package:academic_life/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:academic_life/features/profile/data/datasources/profile_firebase_data_source.dart';
import 'package:academic_life/features/profile/data/datasources/profile_image_picker_data_source.dart';
import 'package:academic_life/features/profile/data/datasources/profile_permission_data_source.dart';
import 'package:academic_life/features/profile/data/repository_impl.dart';
import 'package:academic_life/features/profile/domain/repository.dart';
import 'package:academic_life/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/open_profile_app_settings_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/pick_profile_image_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/remove_profile_photo_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/request_profile_media_permission_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/sign_out_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/update_profile_photo_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/update_profile_use_case.dart';
import 'package:academic_life/features/profile/domain/usecases/watch_profile_use_case.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_active_subscription_use_case.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

class ProfileDI {
  static void register(GetIt getIt) {
    // Data Sources
    getIt.registerLazySingleton<ProfileFirebaseDataSource>(
      () => ProfileFirebaseDataSource(
        firebaseAuth: getIt<FirebaseAuth>(),
        authLocalDataSource: getIt<AuthLocalDataSource>(),
      ),
    );
    getIt.registerLazySingleton<ProfilePermissionDataSource>(
      () => ProfilePermissionDataSource(),
    );
    getIt.registerLazySingleton<ProfileImagePickerDataSource>(
      () => ProfileImagePickerDataSource(),
    );

    // Repositories
    getIt.registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(
        firebaseDataSource: getIt<ProfileFirebaseDataSource>(),
        permissionDataSource: getIt<ProfilePermissionDataSource>(),
        imagePickerDataSource: getIt<ProfileImagePickerDataSource>(),
      ),
    );

    // Use Cases
    getIt.registerLazySingleton<GetProfileUseCase>(
      () => GetProfileUseCase(repository: getIt<ProfileRepository>()),
    );
    getIt.registerLazySingleton<WatchProfileUseCase>(
      () => WatchProfileUseCase(repository: getIt<ProfileRepository>()),
    );
    getIt.registerLazySingleton<UpdateProfileUseCase>(
      () => UpdateProfileUseCase(repository: getIt<ProfileRepository>()),
    );
    getIt.registerLazySingleton<RequestProfileMediaPermissionUseCase>(
      () => RequestProfileMediaPermissionUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );
    getIt.registerLazySingleton<OpenProfileAppSettingsUseCase>(
      () => OpenProfileAppSettingsUseCase(
        repository: getIt<ProfileRepository>(),
      ),
    );
    getIt.registerLazySingleton<PickProfileImageUseCase>(
      () => PickProfileImageUseCase(repository: getIt<ProfileRepository>()),
    );
    getIt.registerLazySingleton<UpdateProfilePhotoUseCase>(
      () => UpdateProfilePhotoUseCase(repository: getIt<ProfileRepository>()),
    );
    getIt.registerLazySingleton<RemoveProfilePhotoUseCase>(
      () => RemoveProfilePhotoUseCase(repository: getIt<ProfileRepository>()),
    );
    getIt.registerLazySingleton<SignOutProfileUseCase>(
      () => SignOutProfileUseCase(repository: getIt<ProfileRepository>()),
    );

    // BLoCs
    getIt.registerFactory<ProfileBloc>(
      () => ProfileBloc(
        getProfileUseCase: getIt<GetProfileUseCase>(),
        watchProfileUseCase: getIt<WatchProfileUseCase>(),
        updateProfileUseCase: getIt<UpdateProfileUseCase>(),
        requestMediaPermissionUseCase:
            getIt<RequestProfileMediaPermissionUseCase>(),
        openAppSettingsUseCase: getIt<OpenProfileAppSettingsUseCase>(),
        pickImageUseCase: getIt<PickProfileImageUseCase>(),
        updateProfilePhotoUseCase: getIt<UpdateProfilePhotoUseCase>(),
        removeProfilePhotoUseCase: getIt<RemoveProfilePhotoUseCase>(),
        signOutProfileUseCase: getIt<SignOutProfileUseCase>(),
        watchActiveSubscriptionUseCase:
            getIt<WatchActiveSubscriptionUseCase>(),
      ),
    );
  }
}
