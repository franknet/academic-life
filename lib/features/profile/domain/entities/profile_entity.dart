import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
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

  const ProfileEntity({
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

  bool get hasPhoto =>
      (photoBase64 != null && photoBase64!.isNotEmpty) ||
      (avatarUrl != null && avatarUrl!.isNotEmpty);

  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  ProfileEntity copyWith({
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
    return ProfileEntity(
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

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    avatarUrl,
    photoBase64,
    institution,
    campus,
    course,
    registrationNumber,
    currentSemester,
    shiftModality,
    expectedGraduation,
  ];
}
