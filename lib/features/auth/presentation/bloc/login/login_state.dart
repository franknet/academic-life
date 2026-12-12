import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/features/auth/domain/entities/user_entity.dart';
import 'package:academic_life/features/auth/presentation/l10n/auth_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum LoginStatus { initial, loading, success, error }

@immutable
class LoginState extends Equatable {
  final LoginStatus status;
  final SavedCredentialEntity? savedCredential;
  final UserEntity? user;
  final bool rememberMe;
  final bool obscurePassword;
  final AuthUiError? error;

  const LoginState({
    this.status = LoginStatus.initial,
    this.savedCredential,
    this.user,
    this.rememberMe = false,
    this.obscurePassword = true,
    this.error,
  });

  bool get hasSavedCredential => savedCredential != null;

  LoginState copyWith({
    LoginStatus? status,
    SavedCredentialEntity? savedCredential,
    bool clearSavedCredential = false,
    UserEntity? user,
    bool? rememberMe,
    bool? obscurePassword,
    AuthUiError? error,
    bool clearError = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      savedCredential: clearSavedCredential
          ? null
          : (savedCredential ?? this.savedCredential),
      user: user ?? this.user,
      rememberMe: rememberMe ?? this.rememberMe,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    status,
    savedCredential,
    user,
    rememberMe,
    obscurePassword,
    error,
  ];
}
