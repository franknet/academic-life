import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/features/auth/domain/usecases/register_use_case.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_state.dart';
import 'package:academic_life/features/auth/presentation/l10n/auth_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterBloc({required this.registerUseCase}) : super(const RegisterState()) {
    on<RegisterPasswordChangedEvent>(_onPasswordChanged);
    on<RegisterPasswordVisibilityToggledEvent>(_onPasswordVisibilityToggled);
    on<RegisterConfirmPasswordVisibilityToggledEvent>(
      _onConfirmPasswordVisibilityToggled,
    );
    on<RegisterTermsToggledEvent>(_onTermsToggled);
    on<RegisterSubmittedEvent>(_onSubmitted);
  }

  void _onPasswordChanged(
    RegisterPasswordChangedEvent event,
    Emitter<RegisterState> emit,
  ) {
    final strength = _evaluatePasswordStrength(event.password);
    emit(state.copyWith(passwordStrength: strength, clearError: true));
  }

  void _onPasswordVisibilityToggled(
    RegisterPasswordVisibilityToggledEvent event,
    Emitter<RegisterState> emit,
  ) {
    emit(state.copyWith(obscurePassword: !state.obscurePassword));
  }

  void _onConfirmPasswordVisibilityToggled(
    RegisterConfirmPasswordVisibilityToggledEvent event,
    Emitter<RegisterState> emit,
  ) {
    emit(state.copyWith(obscureConfirmPassword: !state.obscureConfirmPassword));
  }

  void _onTermsToggled(
    RegisterTermsToggledEvent event,
    Emitter<RegisterState> emit,
  ) {
    emit(state.copyWith(acceptedTerms: event.accepted, clearError: true));
  }

  Future<void> _onSubmitted(
    RegisterSubmittedEvent event,
    Emitter<RegisterState> emit,
  ) async {
    final fullName = event.fullName.trim();
    final email = event.email.trim();
    final password = event.password;
    final confirmPassword = event.confirmPassword;

    if (fullName.isEmpty || email.isEmpty || password.isEmpty) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          error: AuthUiError.emptyRequiredFields,
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          error: AuthUiError.passwordsDoNotMatch,
        ),
      );
      return;
    }

    if (!state.acceptedTerms) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          error: AuthUiError.termsNotAccepted,
        ),
      );
      return;
    }

    emit(state.copyWith(status: RegisterStatus.loading, clearError: true));
    try {
      final user = await registerUseCase(
        fullName: fullName,
        email: email,
        password: password,
      );
      emit(state.copyWith(status: RegisterStatus.success, user: user));
    } on AuthException catch (e) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          error: AuthUiError.fromRegisterError(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          error: AuthUiError.registerFailed,
        ),
      );
    }
  }

  PasswordStrength _evaluatePasswordStrength(String password) {
    if (password.isEmpty) return PasswordStrength.empty;
    int score = 0;
    if (password.length >= 6) score++;
    if (password.length >= 8 &&
        RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[0-9]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password) &&
        password.length >= 8) {
      score++;
    }
    return switch (score) {
      0 || 1 => PasswordStrength.weak,
      2 => PasswordStrength.medium,
      _ => PasswordStrength.strong,
    };
  }
}
