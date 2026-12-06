class SavedCredentialEntity {
  final String email;
  final String name;
  final String? course;
  final String? institution;
  final String? registrationNumber;
  final String? avatarUrl;

  const SavedCredentialEntity({
    required this.email,
    required this.name,
    this.course,
    this.institution,
    this.registrationNumber,
    this.avatarUrl,
  });

  String get firstName => name.trim().split(' ').first;
}
