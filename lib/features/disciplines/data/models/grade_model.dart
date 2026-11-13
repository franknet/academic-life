import 'package:academic_life/features/disciplines/domain/entities/grade_entity.dart';

class GradeModel {
  final String id;
  final String name;

  GradeModel({required this.id, required this.name});

  factory GradeModel.fromJson(Map<String, dynamic> json) {
    return GradeModel(id: json['id'], name: json['name']);
  }

  GradeEntity toEntity() {
    return GradeEntity(code: id, label: name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
