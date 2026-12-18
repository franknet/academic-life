import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/features/dashboard/presentation/l10n/dashboard_error_localizer.dart';
import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class DashboardInitializedEvent extends DashboardEvent {
  const DashboardInitializedEvent();
}

class DashboardSummaryUpdatedEvent extends DashboardEvent {
  final DashboardSummaryEntity? summary;

  const DashboardSummaryUpdatedEvent(this.summary);

  @override
  List<Object?> get props => [summary];
}

class DashboardStreamErrorEvent extends DashboardEvent {
  final DashboardUiError error;
  final String? message;

  const DashboardStreamErrorEvent(this.error, {this.message});

  @override
  List<Object?> get props => [error, message];
}
