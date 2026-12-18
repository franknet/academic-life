import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_exception.dart';
import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/domain/usecases/add_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/delete_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/domain/usecases/update_discipline_use_case.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_event.dart';
import 'package:academic_life/features/disciplines/presentation/bloc/discipline/discipline_state.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DisciplineBloc extends Bloc<DisciplineEvent, DisciplinePageState> {
  final AddDisciplineUseCase addDisciplineUseCase;
  final UpdateDisciplineUseCase updateDisciplineUseCase;
  final DeleteDisciplineUseCase deleteDisciplineUseCase;
  final String? _editingId;
  final String _editingUserId;

  DisciplineBloc({
    required this.addDisciplineUseCase,
    required this.updateDisciplineUseCase,
    required this.deleteDisciplineUseCase,
    DisciplineEntity? initialDiscipline,
  }) : _editingId = (initialDiscipline?.id?.isNotEmpty == true)
           ? initialDiscipline!.id
           : (initialDiscipline?.code.isNotEmpty == true
                 ? initialDiscipline!.code
                 : null),
       _editingUserId = initialDiscipline?.userId ?? '',
       super(
         initialDiscipline != null
             ? DisciplinePageState(
                 status: DisciplinePageStatus.loaded,
                 disciplineName: initialDiscipline.name,
                 disciplineCode: initialDiscipline.code,
                 teacherName: initialDiscipline.professor,
                 semester: initialDiscipline.semester,
                 room: initialDiscipline.room ?? '',
                 workloadHours: initialDiscipline.workloadHours ?? '',
                 absenceLimit: initialDiscipline.absenceLimit ?? '',
                 minimumGrade: initialDiscipline.minimumGrade ?? '',
                 gradingSystem: initialDiscipline.gradingSystem ?? '',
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
    on<DisciplineFeedbackClearedEvent>(_onFeedbackClearedEvent);
  }

  void _onFetchEvent(
    DisciplineFetchEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(state.copyWith(status: DisciplinePageStatus.loaded, clearError: true));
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
        minimumGrade: event.text,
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
    if (event.index < 0 || event.index >= state.scheduleTimes.length) {
      emit(state.copyWith(status: state.status));
      return;
    }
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
    emit(
      state.copyWith(
        status: DisciplinePageStatus.update,
        grades: [...state.grades, event.grade],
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
    if (event.index < 0 || event.index >= state.grades.length) {
      emit(state.copyWith(status: state.status));
      return;
    }

    final updatedList = List<GradeEntity>.from(state.grades);
    updatedList[event.index] = event.grade;

    emit(
      state.copyWith(status: DisciplinePageStatus.update, grades: updatedList),
    );
  }

  Future<void> _onSaveEvent(
    DisciplineSaveEvent event,
    Emitter<DisciplinePageState> emit,
  ) async {
    emit(state.copyWith(status: DisciplinePageStatus.loading, clearError: true));

    try {
      final workload = state.workloadHours.trim();
      final room = state.room.trim();
      final absenceLimit = state.absenceLimit.trim();
      final minimumGrade = state.minimumGrade.trim();
      final gradingSystem = state.gradingSystem.trim();

      final discipline = DisciplineEntity(
        id: _editingId,
        userId: _editingUserId,
        name: state.disciplineName.trim(),
        code: state.disciplineCode.trim(),
        professor: state.teacherName.trim(),
        semester: state.semester.trim(),
        room: room.isEmpty ? null : room,
        workloadHours: workload.isEmpty ? null : workload,
        absenceLimit: absenceLimit.isEmpty ? null : absenceLimit,
        minimumGrade: minimumGrade.isEmpty ? null : minimumGrade,
        gradingSystem: gradingSystem.isEmpty ? null : gradingSystem,
        scheduleTimes: state.scheduleTimes,
        grades: state.grades,
      );

      if (_editingId != null && _editingId.isNotEmpty) {
        await updateDisciplineUseCase(discipline);
      } else {
        await addDisciplineUseCase(discipline);
      }
      emit(state.copyWith(status: DisciplinePageStatus.success));
    } on DisciplineException catch (e) {
      emit(
        state.copyWith(
          status: DisciplinePageStatus.error,
          error: DisciplineUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: DisciplinePageStatus.error,
          error: _editingId != null && _editingId.isNotEmpty
              ? DisciplineUiError.updateFailed
              : DisciplineUiError.saveFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onDeleteEvent(
    DisciplineDeleteEvent event,
    Emitter<DisciplinePageState> emit,
  ) async {
    final id = _editingId;
    if (id == null || id.isEmpty) {
      emit(
        state.copyWith(
          status: DisciplinePageStatus.error,
          error: DisciplineUiError.deleteFailed,
        ),
      );
      return;
    }

    emit(state.copyWith(status: DisciplinePageStatus.loading, clearError: true));

    try {
      await deleteDisciplineUseCase(id);
      emit(state.copyWith(status: DisciplinePageStatus.deleted));
    } on DisciplineException catch (e) {
      emit(
        state.copyWith(
          status: DisciplinePageStatus.error,
          error: DisciplineUiError.fromException(e.type),
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: DisciplinePageStatus.error,
          error: DisciplineUiError.deleteFailed,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onFeedbackClearedEvent(
    DisciplineFeedbackClearedEvent event,
    Emitter<DisciplinePageState> emit,
  ) {
    emit(state.copyWith(status: DisciplinePageStatus.loaded, clearError: true));
  }
}
