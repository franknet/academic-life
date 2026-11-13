import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplineBloc extends Bloc<DisciplineEvent, DisciplinePageState> {
  final GetDisciplinesUseCase getDisciplinesUseCase;

  DisciplineBloc({required this.getDisciplinesUseCase})
    : super(
        DisciplinePageState(
          status: DisciplinePageStatus.initial,
          disciplineName: '',
          teacherName: '',
          grades: [],
        ),
      ) {
    on<DisciplineNameChangeEvent>(_onDisciplineNameChangedEvent);

    on<DisciplineTeacherNameChangeEvent>(_onTeacherNameChangedEvent);

    on<DisciplineAddGradeEvent>(_onAddGradeEvent);

    on<DisciplineGradeDeleteEvent>(_onDeleteGradeEvent);

    on<DisciplineGradeEditEvent>(_onEditGradeEvent);

    on<DisciplineFetchEvent>(_onFetchEvent);
  }

  void _onDisciplineNameChangedEvent(
    DisciplineNameChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        disciplineName: event.text,
      ),
    );
  }

  void _onTeacherNameChangedEvent(
    DisciplineTeacherNameChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        teacherName: event.text,
      ),
    );
  }

  void _onAddGradeEvent(
    DisciplineAddGradeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    GradeEntity grade = GradeEntity(code: UniqueKey().toString());
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        grades: [...state.grades, grade],
      ),
    );
  }

  void _onDeleteGradeEvent(
    DisciplineGradeDeleteEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    final grades = state.grades;
    grades.removeWhere((grade) => grade.code == event.code);
    emit(state.copyWith(grades: [...grades]));
  }

  void _onEditGradeEvent(
    DisciplineGradeEditEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    state.grades[event.index].update(
      label: event.label,
      grade: event.grade,
      weight: int.tryParse(event.weight ?? "0"),
    );
  }

  void _onFetchEvent(
    DisciplineFetchEvent event,
    Emitter<DisciplinePageState> emit,
  ) {}
}
