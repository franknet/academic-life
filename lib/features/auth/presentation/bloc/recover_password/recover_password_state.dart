import 'package:academic_life/features/auth/presentation/l10n/auth_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum RecoverPasswordStatus { initial, loading, success, error }

@immutable
class RecoverPasswordState extends Equatable {
  final RecoverPasswordStatus status;
  final String identifier;
  final RecoverIdentifierHint identifierHint;
  final String? sentTarget;
  final AuthUiError? error;

  const RecoverPasswordState({
    this.status = RecoverPasswordStatus.initial,
    this.identifier = '',
    this.identifierHint = RecoverIdentifierHint.defaultHint,
    this.sentTarget,
    this.error,
  });

  bool get hasInput => identifier.trim().isNotEmpty;

  RecoverPasswordState copyWith({
    RecoverPasswordStatus? status,
    String? identifier,
    RecoverIdentifierHint? identifierHint,
    String? sentTarget,
    bool clearSentTarget = false,
    AuthUiError? error,
    bool clearError = false,
  }) {
    return RecoverPasswordState(
      status: status ?? this.status,
      identifier: identifier ?? this.identifier,
      identifierHint: identifierHint ?? this.identifierHint,
      sentTarget: clearSentTarget ? null : (sentTarget ?? this.sentTarget),
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    status,
    identifier,
    identifierHint,
    sentTarget,
    error,
  ];
}
