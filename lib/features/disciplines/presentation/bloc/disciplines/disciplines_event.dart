import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:equatable/equatable.dart';

abstract class DisciplinesEvent extends Equatable {
  const DisciplinesEvent();

  @override
  List<Object?> get props => [];
}

class DisciplinesFetchEvent extends DisciplinesEvent {
  final bool forceRefresh;
  const DisciplinesFetchEvent({this.forceRefresh = false});

  @override
  List<Object?> get props => [forceRefresh];
}

class DisciplinesDataUpdatedEvent extends DisciplinesEvent {
  final List<DisciplineEntity> disciplines;

  const DisciplinesDataUpdatedEvent(this.disciplines);

  @override
  List<Object?> get props => [disciplines];
}

class DisciplinesSummaryUpdatedEvent extends DisciplinesEvent {
  final DisciplinesSummaryEntity? summary;

  const DisciplinesSummaryUpdatedEvent(this.summary);

  @override
  List<Object?> get props => [summary];
}

class DisciplinesStreamErrorEvent extends DisciplinesEvent {
  final DisciplineUiError error;
  final String? message;

  const DisciplinesStreamErrorEvent(this.error, {this.message});

  @override
  List<Object?> get props => [error, message];
}

class DisciplinesFilterChangedEvent extends DisciplinesEvent {
  final String filter;
  const DisciplinesFilterChangedEvent(this.filter);

  @override
  List<Object?> get props => [filter];
}

class DisciplinesSearchChangedEvent extends DisciplinesEvent {
  final String query;
  const DisciplinesSearchChangedEvent(this.query);

  @override
  List<Object?> get props => [query];
}
