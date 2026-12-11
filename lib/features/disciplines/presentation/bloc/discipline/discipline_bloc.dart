import 'dart:developer';

import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/add_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/delete_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/get_disciplines_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/update_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplineBloc extends Bloc<DisciplineEvent, DisciplinePageState> {
  final GetDisciplinesUseCase getDisciplinesUseCase;
  final AddDisciplineUseCase addDisciplineUseCase;
  final UpdateDisciplineUseCase updateDisciplineUseCase;
  final DeleteDisciplineUseCase deleteDisciplineUseCase;
  final String? _editingId;

  DisciplineBloc({
    required this.getDisciplinesUseCase,
    required this.addDisciplineUseCase,
    required this.updateDisciplineUseCase,
    required this.deleteDisciplineUseCase,
    DisciplineEntity? initialDiscipline,
  }) : _editingId = (initialDiscipline?.id?.isNotEmpty == true)
           ? initialDiscipline!.id
           : (initialDiscipline?.code.isNotEmpty == true
                 ? initialDiscipline!.code
                 : null),
       super(
         initialDiscipline != null
             ? DisciplinePageState(
                 status: DisciplinePageStatus.loaded,
                 disciplineName: initialDiscipline.name,
                 disciplineCode: initialDiscipline.code,
                 teacherName: initialDiscipline.professor,
                 semester: initialDiscipline.semester,
                 room: initialDiscipline.room ?? '',
                 color: initialDiscipline.color ?? 'indigo',
                 workloadHours: initialDiscipline.workloadHours ?? '60h',
                 absenceLimit: '15 faltas ou 25%',
                 minimumGrade: initialDiscipline.minimumGrade,
                 gradingSystem: initialDiscipline.gradingSystem,
                 scheduleTimes: initialDiscipline.scheduleTimes,
                 grades: initialDiscipline.grades,
               )
             : const DisciplinePageState(
                 status: DisciplinePageStatus.loaded,
                 disciplineName: '',
                 teacherName: '',
                 scheduleTimes: [],
                 grades: [],
               ),
       ) {
    on<DisciplineFetchEvent>(_onFetchEvent);
    on<DisciplineNameChangeEvent>(_onDisciplineNameChangedEvent);
    on<DisciplineCodeChangeEvent>(_onCodeChangedEvent);
    on<DisciplineTeacherNameChangeEvent>(_onTeacherNameChangedEvent);
    on<DisciplineSemesterChangeEvent>(_onSemesterChangedEvent);
    on<DisciplineRoomChangeEvent>(_onRoomChangedEvent);
    on<DisciplineColorChangeEvent>(_onColorChangedEvent);
    on<DisciplineWorkloadChangeEvent>(_onWorkloadChangedEvent);
    on<DisciplineAbsenceLimitChangeEvent>(_onAbsenceLimitChangedEvent);
    on<DisciplineMinimumGradeChangeEvent>(_onMinimumGradeChangedEvent);
    on<DisciplineGradingSystemChangeEvent>(_onGradingSystemChangedEvent);
    on<DisciplineAddScheduleTimeEvent>(_onAddScheduleTimeEvent);
    on<DisciplineRemoveScheduleTimeEvent>(_onRemoveScheduleTimeEvent);
    on<DisciplineAddGradeEvent>(_onAddGradeEvent);
    on<DisciplineGradeDeleteEvent>(_onDeleteGradeEvent);
    on<DisciplineGradeEditEvent>(_onEditGradeEvent);
    on<DisciplineSaveEvent>(_onSaveEvent);
    on<DisciplineDeleteEvent>(_onDeleteEvent);
  }

  void _onFetchEvent(
    DisciplineFetchEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(state.copyWith(status: DisciplinePageStatus.loaded));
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

  void _onCodeChangedEvent(
    DisciplineCodeChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        disciplineCode: event.text,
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

  void _onSemesterChangedEvent(
    DisciplineSemesterChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(status: DisciplinePageStatus.update, semester: event.text),
    );
  }

  void _onRoomChangedEvent(
    DisciplineRoomChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(state.copyWith(status: DisciplinePageStatus.update, room: event.text));
  }

  void _onColorChangedEvent(
    DisciplineColorChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(status: DisciplinePageStatus.update, color: event.color),
    );
  }

  void _onWorkloadChangedEvent(
    DisciplineWorkloadChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        workloadHours: event.text,
      ),
    );
  }

  void _onAbsenceLimitChangedEvent(
    DisciplineAbsenceLimitChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        absenceLimit: event.text,
      ),
    );
  }

  void _onMinimumGradeChangedEvent(
    DisciplineMinimumGradeChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        minimumGrade: event.grade,
      ),
    );
  }

  void _onGradingSystemChangedEvent(
    DisciplineGradingSystemChangeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        gradingSystem: event.system,
      ),
    );
  }

  void _onAddScheduleTimeEvent(
    DisciplineAddScheduleTimeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        scheduleTimes: [...state.scheduleTimes, event.time],
      ),
    );
  }

  void _onRemoveScheduleTimeEvent(
    DisciplineRemoveScheduleTimeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    final updated = List<String>.from(state.scheduleTimes)
      ..removeAt(event.index);
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        scheduleTimes: updated,
      ),
    );
  }

  void _onAddGradeEvent(
    DisciplineAddGradeEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    final newGrade =
        event.grade ??
        GradeEntity(
          code: 'g_${DateTime.now().millisecondsSinceEpoch}',
          label: 'Prova ${state.grades.length + 1}',
          type: 'Prova',
          weight: 30,
        );

    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        grades: [...state.grades, newGrade],
      ),
    );
  }

  void _onDeleteGradeEvent(
    DisciplineGradeDeleteEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    final updatedGrades = state.grades
        .where((g) => g.code != event.code)
        .toList();
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        grades: updatedGrades,
      ),
    );
  }

  void _onEditGradeEvent(
    DisciplineGradeEditEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    if (event.index < 0 || event.index >= state.grades.length) return;

    final target = state.grades[event.index];
    final updated = target.copyWith(
      label: event.label,
      grade: event.grade,
      weight: event.weight != null ? int.tryParse(event.weight!) : null,
      type: event.type,
      date: event.date,
    );

    final updatedList = List<GradeEntity>.from(state.grades);
    updatedList[event.index] = updated;

    emit(
      state.copyWith(status: DisciplinePageStatus.update, grades: updatedList),
    );
  }

  Future<void> _onSaveEvent(
    DisciplineSaveEvent event,
    Emitter<DisciplinePageState> emit,
  ) async {
    final name = state.disciplineName.trim();
    if (name.isEmpty) {
      emit(state.copyWith(status: DisciplinePageStatus.error));
      return;
    }

    emit(state.copyWith(status: DisciplinePageStatus.loading));

    try {
      final discipline = DisciplineEntity(
        name: name,
        code: state.disciplineCode.trim(),
        professor: state.teacherName.trim(),
        semester: state.semester.trim(),
        room: state.room.trim().isEmpty ? null : state.room.trim(),
        color: state.color,
        workloadHours: state.workloadHours.trim().isEmpty
            ? null
            : state.workloadHours.trim(),
        minimumGrade: state.minimumGrade,
        gradingSystem: state.gradingSystem,
        scheduleTimes: state.scheduleTimes,
        grades: state.grades,
      );

      if (_editingId != null && _editingId.isNotEmpty) {
        await updateDisciplineUseCase(discipline.copyWith(id: _editingId));
      } else {
        await addDisciplineUseCase(discipline);
      }
      emit(state.copyWith(status: DisciplinePageStatus.success));
    } catch (error, stackTrace) {
      log(
        error.toString(),
        name: 'DisciplineBloc: _onSaveEvent',
        stackTrace: stackTrace,
      );
      emit(state.copyWith(status: DisciplinePageStatus.error));
    }
  }

  Future<void> _onDeleteEvent(
    DisciplineDeleteEvent event,
    Emitter<DisciplinePageState> emit,
  ) async {
    final id = _editingId;
    if (id == null || id.isEmpty) {
      emit(state.copyWith(status: DisciplinePageStatus.error));
      return;
    }

    emit(state.copyWith(status: DisciplinePageStatus.loading));

    try {
      await deleteDisciplineUseCase(id);
      emit(state.copyWith(status: DisciplinePageStatus.deleted));
    } catch (error, stackTrace) {
      log(
        error.toString(),
        name: 'DisciplineBloc: _onDeleteEvent',
        stackTrace: stackTrace,
      );
      emit(state.copyWith(status: DisciplinePageStatus.error));
    }
  }
}
