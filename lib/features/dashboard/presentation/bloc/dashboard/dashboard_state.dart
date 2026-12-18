import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/presentation/l10n/dashboard_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum DashboardPageStatus { initial, loading, loaded, error }

@immutable
class DashboardState extends Equatable {
  final DashboardPageStatus status;
  final DashboardSummaryEntity? summary;
  final String? fallbackUserName;
  final DashboardUiError? error;
  final String? errorMessage;

  const DashboardState({
    this.status = DashboardPageStatus.initial,
    this.summary,
    this.fallbackUserName,
    this.error,
    this.errorMessage,
  });

  bool get isEmpty => !(summary?.hasData ?? false);

  String? get displayName {
    final serverName = summary?.greetingName;
    if (serverName != null && serverName.isNotEmpty) return serverName;
    final authName = fallbackUserName;
    if (authName != null && authName.isNotEmpty) return authName;
    return null;
  }

  DashboardState copyWith({
    DashboardPageStatus? status,
    DashboardSummaryEntity? summary,
    bool clearSummary = false,
    String? fallbackUserName,
    DashboardUiError? error,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DashboardState(
      status: status ?? this.status,
      summary: clearSummary ? null : (summary ?? this.summary),
      fallbackUserName: fallbackUserName ?? this.fallbackUserName,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    summary,
    fallbackUserName,
    error,
    errorMessage,
  ];
}
