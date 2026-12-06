import 'package:academic_life/features/auth/domain/entities/user_entity.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String? course;
  final String? institution;
  final String? registrationNumber;
  final String? avatarUrl;
  final String? token;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.course,
    this.institution,
    this.registrationNumber,
    this.avatarUrl,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      course: json['course']?.toString(),
      institution: json['institution']?.toString(),
      registrationNumber: json['registrationNumber']?.toString(),
      avatarUrl: json['avatarUrl']?.toString(),
      token: json['token']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    if (course != null) 'course': course,
    if (institution != null) 'institution': institution,
    if (registrationNumber != null) 'registrationNumber': registrationNumber,
    if (avatarUrl != null) 'avatarUrl': avatarUrl,
    if (token != null) 'token': token,
  };

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      email: email,
      course: course,
      institution: institution,
      registrationNumber: registrationNumber,
      avatarUrl: avatarUrl,
      token: token,
    );
  }
}
