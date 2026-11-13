import 'package:academic_life/features/disciplines/data/models/grade_model.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';

class DisciplineModel {
  final String id;
  final String name;
  final List<GradeModel> grades;

  DisciplineModel({required this.id, required this.name, required this.grades});

  factory DisciplineModel.fromJson(Map<String, dynamic> json) {
    return DisciplineModel(
      id: json['id'],
      name: json['name'],
      grades: json['grades']
          .map<GradeModel>((grade) => GradeModel.fromJson(grade))
          .toList(),
    );
  }

  DisciplineEntity toEntity() {
    return DisciplineEntity(
      code: id,
      name: name,
      professor: "",
      semester: "",
      grades: grades.map((grade) => grade.toEntity()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
