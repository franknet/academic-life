import 'dart:convert';

import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';

class SavedCredentialModel {
  final String email;
  final String name;
  final String? course;
  final String? institution;
  final String? registrationNumber;
  final String? avatarUrl;

  const SavedCredentialModel({
    required this.email,
    required this.name,
    this.course,
    this.institution,
    this.registrationNumber,
    this.avatarUrl,
  });

  factory SavedCredentialModel.fromJson(Map<String, dynamic> json) {
    return SavedCredentialModel(
      email: json['email']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      course: json['course']?.toString(),
      institution: json['institution']?.toString(),
      registrationNumber: json['registrationNumber']?.toString(),
      avatarUrl: json['avatarUrl']?.toString(),
    );
  }

  factory SavedCredentialModel.fromJsonString(String source) {
    return SavedCredentialModel.fromJson(
      jsonDecode(source) as Map<String, dynamic>,
    );
  }

  Map<String, dynamic> toJson() => {
    'email': email,
    'name': name,
    if (course != null) 'course': course,
    if (institution != null) 'institution': institution,
    if (registrationNumber != null) 'registrationNumber': registrationNumber,
    if (avatarUrl != null) 'avatarUrl': avatarUrl,
  };

  String toJsonString() => jsonEncode(toJson());

  SavedCredentialEntity toEntity() {
    return SavedCredentialEntity(
      email: email,
      name: name,
      course: course,
      institution: institution,
      registrationNumber: registrationNumber,
      avatarUrl: avatarUrl,
    );
  }
}
