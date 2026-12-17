import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';

class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final String? photoBase64;
  final String? institution;
  final String? campus;
  final String? course;
  final String? registrationNumber;
  final String? currentSemester;
  final String? shiftModality;
  final String? expectedGraduation;

  const ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.photoBase64,
    this.institution,
    this.campus,
    this.course,
    this.registrationNumber,
    this.currentSemester,
    this.shiftModality,
    this.expectedGraduation,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: (json['uid'] ?? json['id'])?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      avatarUrl: json['avatarUrl']?.toString(),
      photoBase64: json['photoBase64']?.toString(),
      institution: json['institution']?.toString(),
      campus: json['campus']?.toString(),
      course: json['course']?.toString(),
      registrationNumber: json['registrationNumber']?.toString(),
      currentSemester: json['currentSemester']?.toString(),
      shiftModality: json['shiftModality']?.toString(),
      expectedGraduation: json['expectedGraduation']?.toString(),
    );
  }

  factory ProfileModel.fromEntity(ProfileEntity entity) {
    return ProfileModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      avatarUrl: entity.avatarUrl,
      photoBase64: entity.photoBase64,
      institution: entity.institution,
      campus: entity.campus,
      course: entity.course,
      registrationNumber: entity.registrationNumber,
      currentSemester: entity.currentSemester,
      shiftModality: entity.shiftModality,
      expectedGraduation: entity.expectedGraduation,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': id,
      'name': name,
      'email': email,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      if (photoBase64 != null) 'photoBase64': photoBase64,
      if (institution != null) 'institution': institution,
      if (campus != null) 'campus': campus,
      if (course != null) 'course': course,
      if (registrationNumber != null) 'registrationNumber': registrationNumber,
      if (currentSemester != null) 'currentSemester': currentSemester,
      if (shiftModality != null) 'shiftModality': shiftModality,
      if (expectedGraduation != null) 'expectedGraduation': expectedGraduation,
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }

  ProfileEntity toEntity() {
    return ProfileEntity(
      id: id,
      name: name,
      email: email,
      avatarUrl: avatarUrl,
      photoBase64: photoBase64,
      institution: institution,
      campus: campus,
      course: course,
      registrationNumber: registrationNumber,
      currentSemester: currentSemester,
      shiftModality: shiftModality,
      expectedGraduation: expectedGraduation,
    );
  }

  ProfileModel copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    bool clearAvatarUrl = false,
    String? photoBase64,
    bool clearPhotoBase64 = false,
    String? institution,
    String? campus,
    String? course,
    String? registrationNumber,
    String? currentSemester,
    String? shiftModality,
    String? expectedGraduation,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: clearAvatarUrl ? null : (avatarUrl ?? this.avatarUrl),
      photoBase64: clearPhotoBase64 ? null : (photoBase64 ?? this.photoBase64),
      institution: institution ?? this.institution,
      campus: campus ?? this.campus,
      course: course ?? this.course,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      currentSemester: currentSemester ?? this.currentSemester,
      shiftModality: shiftModality ?? this.shiftModality,
      expectedGraduation: expectedGraduation ?? this.expectedGraduation,
    );
  }
}
