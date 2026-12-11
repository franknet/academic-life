import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';

class GradeModel {
  final String id;
  final String name;
  final String? grade;
  final int? weight;
  final String? type;
  final String? date;

  GradeModel({
    required this.id,
    required this.name,
    this.grade,
    this.weight,
    this.type,
    this.date,
  });

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(
      id: json['id'] as String? ?? '',
      name: (json['name'] ?? json['label'] ?? '') as String,
      grade: json['grade']?.toString(),
      weight: json['weight'] != null
          ? int.tryParse(json['weight'].toString())
          : null,
      type: json['type'] as String?,
      date: json['date'] as String?,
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
