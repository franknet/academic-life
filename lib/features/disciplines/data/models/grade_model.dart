import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';

class GradeModel {
  final String id;
  final String name;
  final String? grade;
  final String? weight;
  final String? type;
  final String? date;

  // Server-computed display & styling fields
  final String? typeLabel;
  final String? typeColorHex;
  final String? typeBackgroundHex;
  final String? formattedWeight;
  final String? formattedGrade;
  final String? gradeColorHex;

  const GradeModel({
    required this.id,
    required this.name,
    this.grade,
    this.weight,
    this.type,
    this.date,
    this.typeLabel,
    this.typeColorHex,
    this.typeBackgroundHex,
    this.formattedWeight,
    this.formattedGrade,
    this.gradeColorHex,
  });

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(
      id: json['id']?.toString() ?? '',
      name: (json['name'] ?? json['label'] ?? '').toString(),
      grade: json['grade']?.toString(),
      weight: json['weight']?.toString(),
      type: json['type']?.toString(),
      date: json['date']?.toString(),
      typeLabel: json['typeLabel']?.toString(),
      typeColorHex: json['typeColorHex']?.toString(),
      typeBackgroundHex: json['typeBackgroundHex']?.toString(),
      formattedWeight: json['formattedWeight']?.toString(),
      formattedGrade: json['formattedGrade']?.toString(),
      gradeColorHex: json['gradeColorHex']?.toString(),
    );
  }

  factory GradeModel.fromEntity(GradeEntity entity) {
    return GradeModel(
      id: entity.code,
      name: entity.label,
      grade: entity.grade,
      weight: entity.weight,
      type: entity.type,
      date: entity.date,
      typeLabel: entity.typeLabel,
      typeColorHex: entity.typeColorHex,
      typeBackgroundHex: entity.typeBackgroundHex,
      formattedWeight: entity.formattedWeight,
      formattedGrade: entity.formattedGrade,
      gradeColorHex: entity.gradeColorHex,
    );
  }

  GradeEntity toEntity() {
    return GradeEntity(
      code: id,
      label: name,
      grade: grade ?? '',
      weight: weight,
      type: type,
      date: date,
      typeLabel: typeLabel,
      typeColorHex: typeColorHex,
      typeBackgroundHex: typeBackgroundHex,
      formattedWeight: formattedWeight,
      formattedGrade: formattedGrade,
      gradeColorHex: gradeColorHex,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (grade != null) 'grade': grade,
      if (weight != null) 'weight': weight,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
    };
  }
}
