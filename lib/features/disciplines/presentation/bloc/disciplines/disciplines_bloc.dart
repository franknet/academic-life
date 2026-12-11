import 'dart:developer';

import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/add_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
  final GetDisciplinesUseCase getDisciplinesUseCase;
  final AddDisciplineUseCase addDisciplineUseCase;

  DisciplinesBloc({
    required this.getDisciplinesUseCase,
    required this.addDisciplineUseCase,
  }) : super(const DisciplinesInitialState()) {
    on<DisciplinesFetchEvent>(_onFetchDisciplines);
    on<DisciplinesFilterChangedEvent>(_onFilterChanged);
    on<DisciplinesSearchChangedEvent>(_onSearchChanged);
  }

  Future<void> _onFetchDisciplines(
    DisciplinesFetchEvent event,
    Emitter<DisciplinesState> emit,
  ) async {
    emit(const DisciplinesLoadingState());
    await emit.forEach<List<DisciplineEntity>>(
      getDisciplinesUseCase(),
      onData: (disciplines) => _buildLoadedState(disciplines, 'all', ''),
      onError: (error, stackTrace) {
        log(
          error.toString(),
          name: 'DisciplinesBloc: _onFetchDisciplines',
          stackTrace: stackTrace,
        );
        return DisciplinesErrorState(
          message: 'Erro ao carregar disciplinas: $error',
        );
      },
    );
  }

  void _onFilterChanged(
    DisciplinesFilterChangedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    if (state is DisciplinesLoadedState) {
      final current = state as DisciplinesLoadedState;
      emit(
        _buildLoadedState(
          current.disciplines,
          event.filter,
          current.searchQuery,
        ),
      );
    }
  }

  void _onSearchChanged(
    DisciplinesSearchChangedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    if (state is DisciplinesLoadedState) {
      final current = state as DisciplinesLoadedState;
      emit(
        _buildLoadedState(
          current.disciplines,
          current.activeFilter,
          event.query,
        ),
      );
    }
  }

  DisciplinesLoadedState _buildLoadedState(
    List<DisciplineEntity> disciplines,
    String filter,
    String query,
  ) {
    final lowerQuery = query.toLowerCase().trim();

    final filtered = disciplines.where((item) {
      final matchesFilter = switch (filter) {
        'atencao' => item.status == DisciplineStatus.attention,
        'aprovadas' => item.status == DisciplineStatus.approved,
        'andamento' => item.status == DisciplineStatus.inProgress,
        _ => true,
      };

      final matchesQuery =
          lowerQuery.isEmpty ||
          item.name.toLowerCase().contains(lowerQuery) ||
          item.code.toLowerCase().contains(lowerQuery) ||
          item.professor.toLowerCase().contains(lowerQuery);

      return matchesFilter && matchesQuery;
    }).toList();

    int approved = 0;
    int attention = 0;
    int inProgress = 0;
    double sumGrades = 0.0;
    int gradedCount = 0;

    for (final d in disciplines) {
      if (d.status == DisciplineStatus.approved) approved++;
      if (d.status == DisciplineStatus.attention) attention++;
      if (d.status == DisciplineStatus.inProgress) inProgress++;
      if (d.currentGrade != null) {
        sumGrades += d.currentGrade!;
        gradedCount++;
      }
    }

    final average = gradedCount > 0 ? (sumGrades / gradedCount) : 0.0;
    final progress = (average * 10).round().clamp(0, 100);

    return DisciplinesLoadedState(
      disciplines: disciplines,
      filteredDisciplines: filtered,
      activeFilter: filter,
      searchQuery: query,
      weightedAverage: double.parse(average.toStringAsFixed(1)),
      activeDisciplinesCount: disciplines.length,
      approvedCount: approved,
      attentionCount: attention,
      inProgressCount: inProgress,
      overallProgressPercentage: progress,
    );
  }
}
