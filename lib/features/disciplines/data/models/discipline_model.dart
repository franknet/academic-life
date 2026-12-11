import 'package:academic_life/features/disciplines/data/models/grade_model.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

class DisciplineModel {
  final String id;
  final String name;
  final String? code;
  final String? professor;
  final String? semester;
  final String? color;
  final String? workloadHours;
  final String? room;
  final int? attendancePercentage;
  final String? status;
  final String? statusDescription;
  final String? nextEvaluation;
  final double? currentGrade;
  final double? minimumGrade;
  final String? gradingSystem;
  final List<String>? scheduleTimes;
  final List<GradeModel> grades;

  DisciplineModel({
    required this.id,
    required this.name,
    this.code,
    this.professor,
    this.semester,
    this.color,
    this.workloadHours,
    this.room,
    this.attendancePercentage,
    this.status,
    this.statusDescription,
    this.nextEvaluation,
    this.currentGrade,
    this.minimumGrade,
    this.gradingSystem,
    this.scheduleTimes,
    required this.grades,
  });

  factory DisciplineModel.fromJson(Map<String, dynamic> json) {
    return DisciplineModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      code: json['code'] as String?,
      professor: json['professor'] as String?,
      semester: json['semester'] as String?,
      color: json['color'] as String?,
      workloadHours: json['workloadHours'] as String?,
      room: json['room'] as String?,
      attendancePercentage: json['attendancePercentage'] as int?,
      status: json['status'] as String?,
      statusDescription: json['statusDescription'] as String?,
      nextEvaluation: json['nextEvaluation'] as String?,
      currentGrade: (json['currentGrade'] as num?)?.toDouble(),
      minimumGrade: (json['minimumGrade'] as num?)?.toDouble(),
      gradingSystem: json['gradingSystem'] as String?,
      scheduleTimes: (json['scheduleTimes'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      grades: (json['grades'] as List<dynamic>? ?? [])
          .map<GradeModel>(
            (grade) => GradeModel.fromJson(grade as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  factory DisciplineModel.fromEntity(DisciplineEntity entity) {
    return DisciplineModel(
      id: entity.id ?? entity.code,
      name: entity.name,
      code: entity.code,
      professor: entity.professor,
      semester: entity.semester,
      color: entity.color,
      workloadHours: entity.workloadHours,
      room: entity.room,
      attendancePercentage: entity.attendancePercentage,
      status: entity.status.name,
      statusDescription: entity.statusDescription,
      nextEvaluation: entity.nextEvaluation,
      currentGrade: entity.currentGrade,
      minimumGrade: entity.minimumGrade,
      gradingSystem: entity.gradingSystem,
      scheduleTimes: entity.scheduleTimes,
      grades: entity.grades
          .map((grade) => GradeModel.fromEntity(grade))
          .toList(),
    );
  }

  DisciplineEntity toEntity() {
    DisciplineStatus parsedStatus = DisciplineStatus.inProgress;
    if (status == 'atencao' || status == 'attention') {
      parsedStatus = DisciplineStatus.attention;
    } else if (status == 'aprovadas' || status == 'approved') {
      parsedStatus = DisciplineStatus.approved;
    }

    return DisciplineEntity(
      id: id.isNotEmpty ? id : null,
      code: code ?? id,
      name: name,
      professor: professor ?? '',
      semester: semester ?? '',
      color: color,
      workloadHours: workloadHours,
      room: room,
      attendancePercentage: attendancePercentage,
      status: parsedStatus,
      statusDescription: statusDescription,
      nextEvaluation: nextEvaluation,
      currentGrade: currentGrade,
      minimumGrade: minimumGrade ?? 7.0,
      gradingSystem: gradingSystem ?? 'arithmetic',
      scheduleTimes: scheduleTimes ?? const [],
      grades: grades.map((grade) => grade.toEntity()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (code != null) 'code': code,
      if (professor != null) 'professor': professor,
      if (semester != null) 'semester': semester,
      if (color != null) 'color': color,
      if (workloadHours != null) 'workloadHours': workloadHours,
      if (room != null) 'room': room,
      if (attendancePercentage != null)
        'attendancePercentage': attendancePercentage,
      if (status != null) 'status': status,
      if (statusDescription != null) 'statusDescription': statusDescription,
      if (nextEvaluation != null) 'nextEvaluation': nextEvaluation,
      if (currentGrade != null) 'currentGrade': currentGrade,
      if (minimumGrade != null) 'minimumGrade': minimumGrade,
      if (gradingSystem != null) 'gradingSystem': gradingSystem,
      if (scheduleTimes != null) 'scheduleTimes': scheduleTimes,
      'grades': grades.map((g) => g.toJson()).toList(),
    };
  }
}
