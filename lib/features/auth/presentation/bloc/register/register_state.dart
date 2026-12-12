import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/presentation/l10n/auth_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum RegisterStatus { initial, loading, success, error }

enum PasswordStrength { empty, weak, medium, strong }

@immutable
class RegisterState extends Equatable {
  final RegisterStatus status;
  final PasswordStrength passwordStrength;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final bool acceptedTerms;
  final UserEntity? user;
  final AuthUiError? error;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.passwordStrength = PasswordStrength.empty,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.acceptedTerms = false,
    this.user,
    this.error,
  });

  RegisterState copyWith({
    RegisterStatus? status,
    PasswordStrength? passwordStrength,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    bool? acceptedTerms,
    UserEntity? user,
    AuthUiError? error,
    bool clearError = false,
  }) {
    return RegisterState(
      status: status ?? this.status,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      obscureConfirmPassword:
          obscureConfirmPassword ?? this.obscureConfirmPassword,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      user: user ?? this.user,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    status,
    passwordStrength,
    obscurePassword,
    obscureConfirmPassword,
    acceptedTerms,
    user,
    error,
  ];
}
