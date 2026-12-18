import 'dart:async';

import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_exception.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/watch_disciplines_summary_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/disciplines/disciplines_state.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplinesBloc extends Bloc<DisciplinesEvent, DisciplinesState> {
  final GetDisciplinesUseCase getDisciplinesUseCase;
  final WatchDisciplinesSummaryUseCase watchDisciplinesSummaryUseCase;

  StreamSubscription<List<DisciplineEntity>>? _disciplinesSub;
  StreamSubscription<DisciplinesSummaryEntity?>? _summarySub;

  DisciplinesBloc({
    required this.getDisciplinesUseCase,
    required this.watchDisciplinesSummaryUseCase,
  }) : super(const DisciplinesState()) {
    on<DisciplinesFetchEvent>(_onFetchDisciplines);
    on<DisciplinesDataUpdatedEvent>(_onDisciplinesUpdated);
    on<DisciplinesSummaryUpdatedEvent>(_onSummaryUpdated);
    on<DisciplinesStreamErrorEvent>(_onStreamError);
    on<DisciplinesFilterChangedEvent>(_onFilterChanged);
    on<DisciplinesSearchChangedEvent>(_onSearchChanged);
  }

  Future<void> _onFetchDisciplines(
    DisciplinesFetchEvent event,
    Emitter<DisciplinesState> emit,
  ) async {
    emit(
      state.copyWith(
        status: DisciplinesPageStatus.loading,
        clearError: true,
      ),
    );

    await _disciplinesSub?.cancel();
    await _summarySub?.cancel();

    _disciplinesSub = getDisciplinesUseCase().listen(
      (disciplines) => add(DisciplinesDataUpdatedEvent(disciplines)),
      onError: (Object error) {
        if (error is DisciplineException) {
          add(
            DisciplinesStreamErrorEvent(
              DisciplineUiError.fromException(error.type),
              message: error.message,
            ),
          );
        } else {
          add(
            DisciplinesStreamErrorEvent(
              DisciplineUiError.loadFailed,
              message: error.toString(),
            ),
          );
        }
      },
    );

    _summarySub = watchDisciplinesSummaryUseCase().listen(
      (summary) => add(DisciplinesSummaryUpdatedEvent(summary)),
      onError: (_) {},
    );
  }

  void _onDisciplinesUpdated(
    DisciplinesDataUpdatedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    final filtered = _applyViewFilter(
      event.disciplines,
      state.activeFilter,
      state.searchQuery,
    );
    emit(
      state.copyWith(
        status: DisciplinesPageStatus.loaded,
        disciplines: event.disciplines,
        filteredDisciplines: filtered,
        clearError: true,
      ),
    );
  }

  void _onSummaryUpdated(
    DisciplinesSummaryUpdatedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    if (event.summary == null) {
      emit(state.copyWith(clearSummary: true));
      return;
    }
    emit(state.copyWith(summary: event.summary));
  }

  void _onStreamError(
    DisciplinesStreamErrorEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinesPageStatus.error,
        error: event.error,
        errorMessage: event.message,
      ),
    );
  }

  void _onFilterChanged(
    DisciplinesFilterChangedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    final filtered = _applyViewFilter(
      state.disciplines,
      event.filter,
      state.searchQuery,
    );
    emit(
      state.copyWith(
        activeFilter: event.filter,
        filteredDisciplines: filtered,
      ),
    );
  }

  void _onSearchChanged(
    DisciplinesSearchChangedEvent event,
    Emitter<DisciplinesState> emit,
  ) {
    final filtered = _applyViewFilter(
      state.disciplines,
      state.activeFilter,
      event.query,
    );
    emit(
      state.copyWith(
        searchQuery: event.query,
        filteredDisciplines: filtered,
      ),
    );
  }

  List<DisciplineEntity> _applyViewFilter(
    List<DisciplineEntity> disciplines,
    String filter,
    String query,
  ) {
    final lowerQuery = query.toLowerCase().trim();
    return disciplines.where((item) {
      final matchesFilter = filter == 'all' || (item.status ?? '') == filter;
      if (!matchesFilter) return false;
      if (lowerQuery.isEmpty) return true;

      final searchable = [
        item.name,
        item.code,
        item.professor,
        item.statusDescription ?? '',
        item.statusLabel ?? '',
      ].join(' ').toLowerCase();

      return searchable.contains(lowerQuery);
    }).toList();
  }

  @override
  Future<void> close() async {
    await _disciplinesSub?.cancel();
    await _summarySub?.cancel();
    return super.close();
  }
}
