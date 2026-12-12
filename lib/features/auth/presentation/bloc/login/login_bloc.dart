import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/features/auth/domain/usecases/clear_saved_credential_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/get_saved_credential_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/login_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/login_with_saved_credential_use_case.dart';
import 'package:academic_life/features/auth/domain/usecases/social_login_use_case.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_state.dart';
import 'package:academic_life/features/auth/presentation/l10n/auth_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  final LoginWithSavedCredentialUseCase loginWithSavedCredentialUseCase;
  final SocialLoginUseCase socialLoginUseCase;
  final GetSavedCredentialUseCase getSavedCredentialUseCase;
  final ClearSavedCredentialUseCase clearSavedCredentialUseCase;

  LoginBloc({
    required this.loginUseCase,
    required this.loginWithSavedCredentialUseCase,
    required this.socialLoginUseCase,
    required this.getSavedCredentialUseCase,
    required this.clearSavedCredentialUseCase,
  }) : super(const LoginState()) {
    on<LoginCheckSavedCredentialEvent>(_onCheckSavedCredential);
    on<LoginSubmittedEvent>(_onLoginSubmitted);
    on<LoginWithSavedCredentialEvent>(_onLoginWithSavedCredential);
    on<LoginSocialSubmittedEvent>(_onSocialSubmitted);
    on<LoginRememberMeToggledEvent>(_onRememberMeToggled);
    on<LoginPasswordVisibilityToggledEvent>(_onPasswordVisibilityToggled);
    on<LoginSwitchAccountEvent>(_onSwitchAccount);
  }

  Future<void> _onCheckSavedCredential(
    LoginCheckSavedCredentialEvent event,
    Emitter<LoginState> emit,
  ) async {
    try {
      final saved = await getSavedCredentialUseCase();
      if (saved != null) {
        emit(state.copyWith(savedCredential: saved, rememberMe: true));
      }
    } catch (_) {
      emit(state.copyWith(clearSavedCredential: true));
    }
  }

  Future<void> _onLoginSubmitted(
    LoginSubmittedEvent event,
    Emitter<LoginState> emit,
  ) async {
    final email = event.email.trim();
    final password = event.password;

    if (email.isEmpty || password.isEmpty) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.emptyCredentials,
        ),
      );
      return;
    }

    emit(state.copyWith(status: LoginStatus.loading, clearError: true));
    try {
      final user = await loginUseCase(
        email: email,
        password: password,
        rememberMe: state.rememberMe,
      );
      emit(state.copyWith(status: LoginStatus.success, user: user));
    } on AuthException catch (e) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.fromLoginError(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.loginFailed,
        ),
      );
    }
  }

  Future<void> _onLoginWithSavedCredential(
    LoginWithSavedCredentialEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: LoginStatus.loading, clearError: true));
    try {
      final user = await loginWithSavedCredentialUseCase();
      emit(state.copyWith(status: LoginStatus.success, user: user));
    } on AuthException catch (e) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.fromLoginError(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.savedCredentialFailed,
        ),
      );
    }
  }

  Future<void> _onSocialSubmitted(
    LoginSocialSubmittedEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: LoginStatus.loading, clearError: true));
    try {
      final user = await socialLoginUseCase(event.provider);
      emit(state.copyWith(status: LoginStatus.success, user: user));
    } on AuthException catch (e) {
      if (e.type == AuthErrorType.cancelled) {
        emit(state.copyWith(status: LoginStatus.initial, clearError: true));
        return;
      }
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.fromLoginError(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          error: AuthUiError.socialLoginFailed,
        ),
      );
    }
  }

  void _onRememberMeToggled(
    LoginRememberMeToggledEvent event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(rememberMe: event.rememberMe, clearError: true));
  }

  void _onPasswordVisibilityToggled(
    LoginPasswordVisibilityToggledEvent event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  Future<void> _onSwitchAccount(
    LoginSwitchAccountEvent event,
    Emitter<LoginState> emit,
  ) async {
    await clearSavedCredentialUseCase();
    emit(
      state.copyWith(
        clearSavedCredential: true,
        rememberMe: false,
        clearError: true,
        status: LoginStatus.initial,
      ),
    );
  }
}
