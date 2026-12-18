import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:academic_life/features/disciplines/presentation/l10n/discipline_error_localizer.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

enum DisciplinePageStatus {
  initial,
  loading,
  loaded,
  update,
  success,
  deleted,
  error,
}

@immutable
class DisciplinePageState extends Equatable {
  final DisciplinePageStatus status;
  final String disciplineName;
  final String disciplineCode;
  final String teacherName;
  final String semester;
  final String room;
  final String workloadHours;
  final String absenceLimit;
  final String minimumGrade;
  final String gradingSystem;
  final List<String> scheduleTimes;
  final List<GradeEntity> grades;
  final DisciplineUiError? error;
  final String? errorMessage;

  const DisciplinePageState({
    required this.status,
    required this.disciplineName,
    this.disciplineCode = '',
    required this.teacherName,
    this.semester = '',
    this.room = '',
    this.workloadHours = '',
    this.absenceLimit = '',
    this.minimumGrade = '',
    this.gradingSystem = '',
    this.scheduleTimes = const [],
    required this.grades,
    this.error,
    this.errorMessage,
  });

  DisciplinePageState copyWith({
    DisciplinePageStatus? status,
    String? disciplineName,
    String? disciplineCode,
    String? teacherName,
    String? semester,
    String? room,
    String? workloadHours,
    String? absenceLimit,
    String? minimumGrade,
    String? gradingSystem,
    List<String>? scheduleTimes,
    List<GradeEntity>? grades,
    DisciplineUiError? error,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DisciplinePageState(
      status: status ?? this.status,
      disciplineName: disciplineName ?? this.disciplineName,
      disciplineCode: disciplineCode ?? this.disciplineCode,
      teacherName: teacherName ?? this.teacherName,
      semester: semester ?? this.semester,
      room: room ?? this.room,
      workloadHours: workloadHours ?? this.workloadHours,
      absenceLimit: absenceLimit ?? this.absenceLimit,
      minimumGrade: minimumGrade ?? this.minimumGrade,
      gradingSystem: gradingSystem ?? this.gradingSystem,
      scheduleTimes: scheduleTimes ?? this.scheduleTimes,
      grades: grades ?? this.grades,
      error: clearError ? null : (error ?? this.error),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    status,
    disciplineName,
    disciplineCode,
    teacherName,
    semester,
    room,
    workloadHours,
    absenceLimit,
    minimumGrade,
    gradingSystem,
    scheduleTimes,
    grades,
    error,
    errorMessage,
  ];
}
