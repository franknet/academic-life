class UserEntity {
  final String id;
  final String name;
  final String email;
  final String? course;
  final String? institution;
  final String? registrationNumber;
  final String? avatarUrl;
  final String? token;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.course,
    this.institution,
    this.registrationNumber,
    this.avatarUrl,
    this.token,
  });

  String get firstName => name.trim().split(' ').first;
}
