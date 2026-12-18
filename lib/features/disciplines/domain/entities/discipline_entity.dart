import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';
import 'package:equatable/equatable.dart';

class DisciplineEntity extends Equatable {
  final String? id;
  final String userId;
  final String code;
  final String name;
  final String professor;
  final String semester;
  final String? workloadHours;
  final String? room;
  final String? absenceLimit;
  final String? minimumGrade;
  final String? gradingSystem;
  final List<String> scheduleTimes;
  final List<GradeEntity> grades;

  // Server-computed display & styling fields
  final String? color;
  final String? status;
  final String? statusLabel;
  final String? statusDescription;
  final String? statusColorHex;
  final String? statusBackgroundHex;
  final String? statusBorderHex;
  final String? statusIconKey;
  final double? currentGrade;
  final String? formattedGrade;
  final String? gradeScaleLabel;
  final String? gradeColorHex;
  final double? progressRatio;
  final String? progressColorHex;
  final int? attendancePercentage;
  final String? attendanceLabel;
  final String? attendanceColorHex;
  final String? nextEvaluation;
  final String? nextEvaluationColorHex;
  final String? validationError;

  const DisciplineEntity({
    this.id,
    this.userId = '',
    required this.name,
    required this.code,
    required this.professor,
    required this.semester,
    this.workloadHours,
    this.room,
    this.absenceLimit,
    this.minimumGrade,
    this.gradingSystem,
    this.scheduleTimes = const [],
    this.grades = const [],
    this.color,
    this.status,
    this.statusLabel,
    this.statusDescription,
    this.statusColorHex,
    this.statusBackgroundHex,
    this.statusBorderHex,
    this.statusIconKey,
    this.currentGrade,
    this.formattedGrade,
    this.gradeScaleLabel,
    this.gradeColorHex,
    this.progressRatio,
    this.progressColorHex,
    this.attendancePercentage,
    this.attendanceLabel,
    this.attendanceColorHex,
    this.nextEvaluation,
    this.nextEvaluationColorHex,
    this.validationError,
  });

  DisciplineEntity copyWith({
    String? id,
    String? userId,
    String? name,
    String? code,
    String? professor,
    String? semester,
    String? workloadHours,
    String? room,
    String? absenceLimit,
    String? minimumGrade,
    String? gradingSystem,
    List<String>? scheduleTimes,
    List<GradeEntity>? grades,
    String? color,
    String? status,
    String? statusLabel,
    String? statusDescription,
    String? statusColorHex,
    String? statusBackgroundHex,
    String? statusBorderHex,
    String? statusIconKey,
    double? currentGrade,
    String? formattedGrade,
    String? gradeScaleLabel,
    String? gradeColorHex,
    double? progressRatio,
    String? progressColorHex,
    int? attendancePercentage,
    String? attendanceLabel,
    String? attendanceColorHex,
    String? nextEvaluation,
    String? nextEvaluationColorHex,
    String? validationError,
  }) {
    return DisciplineEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      code: code ?? this.code,
      professor: professor ?? this.professor,
      semester: semester ?? this.semester,
      workloadHours: workloadHours ?? this.workloadHours,
      room: room ?? this.room,
      absenceLimit: absenceLimit ?? this.absenceLimit,
      minimumGrade: minimumGrade ?? this.minimumGrade,
      gradingSystem: gradingSystem ?? this.gradingSystem,
      scheduleTimes: scheduleTimes ?? this.scheduleTimes,
      grades: grades ?? this.grades,
      color: color ?? this.color,
      status: status ?? this.status,
      statusLabel: statusLabel ?? this.statusLabel,
      statusDescription: statusDescription ?? this.statusDescription,
      statusColorHex: statusColorHex ?? this.statusColorHex,
      statusBackgroundHex: statusBackgroundHex ?? this.statusBackgroundHex,
      statusBorderHex: statusBorderHex ?? this.statusBorderHex,
      statusIconKey: statusIconKey ?? this.statusIconKey,
      currentGrade: currentGrade ?? this.currentGrade,
      formattedGrade: formattedGrade ?? this.formattedGrade,
      gradeScaleLabel: gradeScaleLabel ?? this.gradeScaleLabel,
      gradeColorHex: gradeColorHex ?? this.gradeColorHex,
      progressRatio: progressRatio ?? this.progressRatio,
      progressColorHex: progressColorHex ?? this.progressColorHex,
      attendancePercentage: attendancePercentage ?? this.attendancePercentage,
      attendanceLabel: attendanceLabel ?? this.attendanceLabel,
      attendanceColorHex: attendanceColorHex ?? this.attendanceColorHex,
      nextEvaluation: nextEvaluation ?? this.nextEvaluation,
      nextEvaluationColorHex:
          nextEvaluationColorHex ?? this.nextEvaluationColorHex,
      validationError: validationError ?? this.validationError,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    code,
    name,
    professor,
    semester,
    workloadHours,
    room,
    absenceLimit,
    minimumGrade,
    gradingSystem,
    scheduleTimes,
    grades,
    color,
    status,
    statusLabel,
    statusDescription,
    statusColorHex,
    statusBackgroundHex,
    statusBorderHex,
    statusIconKey,
    currentGrade,
    formattedGrade,
    gradeScaleLabel,
    gradeColorHex,
    progressRatio,
    progressColorHex,
    attendancePercentage,
    attendanceLabel,
    attendanceColorHex,
    nextEvaluation,
    nextEvaluationColorHex,
    validationError,
  ];
}
