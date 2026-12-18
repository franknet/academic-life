import 'package:academic_life/features/disciplines/data/models/grade_model.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

class DisciplineModel {
  final String id;
  final String userId;
  final String name;
  final String? code;
  final String? professor;
  final String? semester;
  final String? workloadHours;
  final String? room;
  final String? absenceLimit;
  final String? minimumGrade;
  final String? gradingSystem;
  final List<String>? scheduleTimes;
  final List<GradeModel> grades;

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

  const DisciplineModel({
    required this.id,
    this.userId = '',
    required this.name,
    this.code,
    this.professor,
    this.semester,
    this.workloadHours,
    this.room,
    this.absenceLimit,
    this.minimumGrade,
    this.gradingSystem,
    this.scheduleTimes,
    required this.grades,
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

  factory DisciplineModel.fromJson(Map<String, dynamic> json) {
    final rawGrades = json['grades'];
    final parsedGrades = rawGrades is List
        ? rawGrades
              .whereType<Map>()
              .map(
                (grade) => GradeModel.fromJson(Map<String, dynamic>.from(grade)),
              )
              .toList()
        : <GradeModel>[];

    return DisciplineModel(
      id: json['id']?.toString() ?? '',
      userId: (json['uid'] ?? json['userId'])?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      code: json['code']?.toString(),
      professor: json['professor']?.toString(),
      semester: json['semester']?.toString(),
      workloadHours: json['workloadHours']?.toString(),
      room: json['room']?.toString(),
      absenceLimit: json['absenceLimit']?.toString(),
      minimumGrade: json['minimumGrade']?.toString(),
      gradingSystem: json['gradingSystem']?.toString(),
      scheduleTimes: (json['scheduleTimes'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      grades: parsedGrades,
      color: json['color']?.toString(),
      status: json['status']?.toString(),
      statusLabel: json['statusLabel']?.toString(),
      statusDescription: json['statusDescription']?.toString(),
      statusColorHex: json['statusColorHex']?.toString(),
      statusBackgroundHex: json['statusBackgroundHex']?.toString(),
      statusBorderHex: json['statusBorderHex']?.toString(),
      statusIconKey: json['statusIconKey']?.toString(),
      currentGrade: (json['currentGrade'] as num?)?.toDouble(),
      formattedGrade: json['formattedGrade']?.toString(),
      gradeScaleLabel: json['gradeScaleLabel']?.toString(),
      gradeColorHex: json['gradeColorHex']?.toString(),
      progressRatio: (json['progressRatio'] as num?)?.toDouble(),
      progressColorHex: json['progressColorHex']?.toString(),
      attendancePercentage: (json['attendancePercentage'] as num?)?.toInt(),
      attendanceLabel: json['attendanceLabel']?.toString(),
      attendanceColorHex: json['attendanceColorHex']?.toString(),
      nextEvaluation: json['nextEvaluation']?.toString(),
      nextEvaluationColorHex: json['nextEvaluationColorHex']?.toString(),
      validationError: json['validationError']?.toString(),
    );
  }

  factory DisciplineModel.fromEntity(DisciplineEntity entity) {
    return DisciplineModel(
      id: entity.id ?? '',
      userId: entity.userId,
      name: entity.name,
      code: entity.code,
      professor: entity.professor,
      semester: entity.semester,
      workloadHours: entity.workloadHours,
      room: entity.room,
      absenceLimit: entity.absenceLimit,
      minimumGrade: entity.minimumGrade,
      gradingSystem: entity.gradingSystem,
      scheduleTimes: entity.scheduleTimes,
      grades: entity.grades.map(GradeModel.fromEntity).toList(),
      color: entity.color,
      status: entity.status,
      statusLabel: entity.statusLabel,
      statusDescription: entity.statusDescription,
      statusColorHex: entity.statusColorHex,
      statusBackgroundHex: entity.statusBackgroundHex,
      statusBorderHex: entity.statusBorderHex,
      statusIconKey: entity.statusIconKey,
      currentGrade: entity.currentGrade,
      formattedGrade: entity.formattedGrade,
      gradeScaleLabel: entity.gradeScaleLabel,
      gradeColorHex: entity.gradeColorHex,
      progressRatio: entity.progressRatio,
      progressColorHex: entity.progressColorHex,
      attendancePercentage: entity.attendancePercentage,
      attendanceLabel: entity.attendanceLabel,
      attendanceColorHex: entity.attendanceColorHex,
      nextEvaluation: entity.nextEvaluation,
      nextEvaluationColorHex: entity.nextEvaluationColorHex,
      validationError: entity.validationError,
    );
  }

  DisciplineEntity toEntity() {
    return DisciplineEntity(
      id: id.isNotEmpty ? id : null,
      userId: userId,
      code: code ?? id,
      name: name,
      professor: professor ?? '',
      semester: semester ?? '',
      workloadHours: workloadHours,
      room: room,
      absenceLimit: absenceLimit,
      minimumGrade: minimumGrade,
      gradingSystem: gradingSystem,
      scheduleTimes: scheduleTimes ?? const [],
      grades: grades.map((grade) => grade.toEntity()).toList(),
      color: color,
      status: status,
      statusLabel: statusLabel,
      statusDescription: statusDescription,
      statusColorHex: statusColorHex,
      statusBackgroundHex: statusBackgroundHex,
      statusBorderHex: statusBorderHex,
      statusIconKey: statusIconKey,
      currentGrade: currentGrade,
      formattedGrade: formattedGrade,
      gradeScaleLabel: gradeScaleLabel,
      gradeColorHex: gradeColorHex,
      progressRatio: progressRatio,
      progressColorHex: progressColorHex,
      attendancePercentage: attendancePercentage,
      attendanceLabel: attendanceLabel,
      attendanceColorHex: attendanceColorHex,
      nextEvaluation: nextEvaluation,
      nextEvaluationColorHex: nextEvaluationColorHex,
      validationError: validationError,
    );
  }

  DisciplineModel copyWith({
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
    List<GradeModel>? grades,
  }) {
    return DisciplineModel(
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
      color: color,
      status: status,
      statusLabel: statusLabel,
      statusDescription: statusDescription,
      statusColorHex: statusColorHex,
      statusBackgroundHex: statusBackgroundHex,
      statusBorderHex: statusBorderHex,
      statusIconKey: statusIconKey,
      currentGrade: currentGrade,
      formattedGrade: formattedGrade,
      gradeScaleLabel: gradeScaleLabel,
      gradeColorHex: gradeColorHex,
      progressRatio: progressRatio,
      progressColorHex: progressColorHex,
      attendancePercentage: attendancePercentage,
      attendanceLabel: attendanceLabel,
      attendanceColorHex: attendanceColorHex,
      nextEvaluation: nextEvaluation,
      nextEvaluationColorHex: nextEvaluationColorHex,
      validationError: validationError,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      'uid': userId,
      'userId': userId,
      'name': name,
      if (code != null) 'code': code,
      if (professor != null) 'professor': professor,
      if (semester != null) 'semester': semester,
      if (workloadHours != null) 'workloadHours': workloadHours,
      if (room != null) 'room': room,
      if (absenceLimit != null) 'absenceLimit': absenceLimit,
      if (minimumGrade != null) 'minimumGrade': minimumGrade,
      if (gradingSystem != null) 'gradingSystem': gradingSystem,
      if (scheduleTimes != null) 'scheduleTimes': scheduleTimes,
      'grades': grades.map((g) => g.toJson()).toList(),
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }
}
