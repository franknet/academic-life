import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum RecoverPasswordStatus { initial, loading, success, error }

@immutable
class RecoverPasswordState extends Equatable {
  final RecoverPasswordStatus status;
  final String identifier;
  final String hintText;
  final String? sentTarget;
  final String? errorMessage;

  const RecoverPasswordState({
    this.status = RecoverPasswordStatus.initial,
    this.identifier = '',
    this.hintText = 'Ex: 2024.12345',
    this.sentTarget,
    this.errorMessage,
  });

  bool get hasInput => identifier.trim().isNotEmpty;

  RecoverPasswordState copyWith({
    RecoverPasswordStatus? status,
    String? identifier,
    String? hintText,
    String? sentTarget,
    bool clearSentTarget = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RecoverPasswordState(
      status: status ?? this.status,
      identifier: identifier ?? this.identifier,
      hintText: hintText ?? this.hintText,
      sentTarget: clearSentTarget ? null : (sentTarget ?? this.sentTarget),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    identifier,
    hintText,
    sentTarget,
    errorMessage,
  ];
}
