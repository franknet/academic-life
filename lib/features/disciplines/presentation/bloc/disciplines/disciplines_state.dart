import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum DisciplinesPageStatus { initial, loading, loaded, error }

@immutable
class DisciplinesState extends Equatable {
  final DisciplinesPageStatus status;
  final List<DisciplineEntity> disciplines;
  final List<DisciplineEntity> filteredDisciplines;
  final DisciplinesSummaryEntity? summary;
  final String activeFilter;
  final String searchQuery;
  final DisciplineUiError? error;
  final String? errorMessage;

  const DisciplinesState({
    this.status = DisciplinesPageStatus.initial,
    this.disciplines = const [],
    this.filteredDisciplines = const [],
    this.summary,
    this.activeFilter = 'all',
    this.searchQuery = '',
    this.error,
    this.errorMessage,
  });

  DisciplinesState copyWith({
    DisciplinesPageStatus? status,
    List<DisciplineEntity>? disciplines,
    List<DisciplineEntity>? filteredDisciplines,
    DisciplinesSummaryEntity? summary,
    bool clearSummary = false,
    String? activeFilter,
    String? searchQuery,
    DisciplineUiError? error,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DisciplinesState(
      status: status ?? this.status,
      disciplines: disciplines ?? this.disciplines,
      filteredDisciplines: filteredDisciplines ?? this.filteredDisciplines,
      summary: clearSummary ? null : (summary ?? this.summary),
      activeFilter: activeFilter ?? this.activeFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    disciplines,
    filteredDisciplines,
    summary,
    activeFilter,
    searchQuery,
    error,
    errorMessage,
  ];
}
