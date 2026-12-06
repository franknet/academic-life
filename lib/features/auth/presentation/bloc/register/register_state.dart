import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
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
  final String? errorMessage;

  const RegisterState({
    this.status = RegisterStatus.initial,
    this.passwordStrength = PasswordStrength.empty,
    this.obscurePassword = true,
    this.obscureConfirmPassword = true,
    this.acceptedTerms = false,
    this.user,
    this.errorMessage,
  });

  RegisterState copyWith({
    RegisterStatus? status,
    PasswordStrength? passwordStrength,
    bool? obscurePassword,
    bool? obscureConfirmPassword,
    bool? acceptedTerms,
    UserEntity? user,
    String? errorMessage,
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
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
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
    errorMessage,
  ];
}
