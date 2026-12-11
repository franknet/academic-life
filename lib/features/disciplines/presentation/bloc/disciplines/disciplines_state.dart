import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
abstract class DisciplinesState extends Equatable {
  const DisciplinesState();

  @override
  List<Object?> get props => [];
}

class DisciplinesInitialState extends DisciplinesState {
  const DisciplinesInitialState();
}

class DisciplinesLoadingState extends DisciplinesState {
  const DisciplinesLoadingState();
}

class DisciplinesLoadedState extends DisciplinesState {
  final List<DisciplineEntity> disciplines;
  final List<DisciplineEntity> filteredDisciplines;
  final String activeFilter; // 'all', 'atencao', 'aprovadas', 'andamento'
  final String searchQuery;
  final double weightedAverage;
  final int activeDisciplinesCount;
  final int approvedCount;
  final int attentionCount;
  final int inProgressCount;
  final int overallProgressPercentage;

  const DisciplinesLoadedState({
    required this.disciplines,
    required this.filteredDisciplines,
    this.activeFilter = 'all',
    this.searchQuery = '',
    this.weightedAverage = 8.4,
    this.activeDisciplinesCount = 6,
    this.approvedCount = 5,
    this.attentionCount = 1,
    this.inProgressCount = 1,
    this.overallProgressPercentage = 84,
  });

  DisciplinesLoadedState copyWith({
    List<DisciplineEntity>? disciplines,
    List<DisciplineEntity>? filteredDisciplines,
    String? activeFilter,
    String? searchQuery,
    double? weightedAverage,
    int? activeDisciplinesCount,
    int? approvedCount,
    int? attentionCount,
    int? inProgressCount,
    int? overallProgressPercentage,
  }) {
    return DisciplinesLoadedState(
      disciplines: disciplines ?? this.disciplines,
      filteredDisciplines: filteredDisciplines ?? this.filteredDisciplines,
      activeFilter: activeFilter ?? this.activeFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      weightedAverage: weightedAverage ?? this.weightedAverage,
      activeDisciplinesCount:
          activeDisciplinesCount ?? this.activeDisciplinesCount,
      approvedCount: approvedCount ?? this.approvedCount,
      attentionCount: attentionCount ?? this.attentionCount,
      inProgressCount: inProgressCount ?? this.inProgressCount,
      overallProgressPercentage:
          overallProgressPercentage ?? this.overallProgressPercentage,
    );
  }

  @override
  List<Object?> get props => [
    disciplines,
    filteredDisciplines,
    activeFilter,
    searchQuery,
    weightedAverage,
    activeDisciplinesCount,
    approvedCount,
    attentionCount,
    inProgressCount,
    overallProgressPercentage,
  ];
}

class DisciplinesErrorState extends DisciplinesState {
  final String message;
  const DisciplinesErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
