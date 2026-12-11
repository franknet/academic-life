import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';

enum DisciplineStatus { attention, approved, inProgress }

class DisciplineEntity {
  final String? id;
  final String code;
  final String name;
  final String professor;
  final String semester;
  final String? color;
  final String? workloadHours;
  final String? room;
  final int? attendancePercentage;
  final DisciplineStatus status;
  final String? statusDescription;
  final String? nextEvaluation;
  final double? currentGrade;
  final double minimumGrade;
  final String gradingSystem;
  final List<String> scheduleTimes;
  final List<GradeEntity> grades;

  const DisciplineEntity({
    this.id,
    required this.name,
    required this.code,
    required this.professor,
    required this.semester,
    this.color,
    this.workloadHours,
    this.room,
    this.attendancePercentage,
    this.status = DisciplineStatus.inProgress,
    this.statusDescription,
    this.nextEvaluation,
    this.currentGrade,
    this.minimumGrade = 7.0,
    this.gradingSystem = 'arithmetic',
    this.scheduleTimes = const [],
    this.grades = const [],
  });

  DisciplineEntity copyWith({
    String? id,
    String? name,
    String? code,
    String? professor,
    String? semester,
    String? color,
    String? workloadHours,
    String? room,
    int? attendancePercentage,
    DisciplineStatus? status,
    String? statusDescription,
    String? nextEvaluation,
    double? currentGrade,
    double? minimumGrade,
    String? gradingSystem,
    List<String>? scheduleTimes,
    List<GradeEntity>? grades,
  }) {
    return DisciplineEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      professor: professor ?? this.professor,
      semester: semester ?? this.semester,
      color: color ?? this.color,
      workloadHours: workloadHours ?? this.workloadHours,
      room: room ?? this.room,
      attendancePercentage: attendancePercentage ?? this.attendancePercentage,
      status: status ?? this.status,
      statusDescription: statusDescription ?? this.statusDescription,
      nextEvaluation: nextEvaluation ?? this.nextEvaluation,
      currentGrade: currentGrade ?? this.currentGrade,
      minimumGrade: minimumGrade ?? this.minimumGrade,
      gradingSystem: gradingSystem ?? this.gradingSystem,
      scheduleTimes: scheduleTimes ?? this.scheduleTimes,
      grades: grades ?? this.grades,
    );
  }
}
