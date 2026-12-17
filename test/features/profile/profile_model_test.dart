import 'package:academic_life/features/profile/data/models/profile_model.dart';
import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ProfileModel toJson includes uid, photoBase64, and academic fields', () {
    const model = ProfileModel(
      id: 'user-uid-123',
      name: 'Lucas Ferreira',
      email: 'lucas@usp.br',
      photoBase64: 'YWJj',
      institution: 'USP',
      campus: 'Butanta',
      course: 'Engenharia de Software',
      registrationNumber: '2022.10489-2',
      currentSemester: '6º Semestre',
      shiftModality: 'Integral • Presencial',
      expectedGraduation: 'Dezembro / 2025',
    );

    final json = model.toJson();

    expect(json['uid'], 'user-uid-123');
    expect(json['name'], 'Lucas Ferreira');
    expect(json['email'], 'lucas@usp.br');
    expect(json['photoBase64'], 'YWJj');
    expect(json['institution'], 'USP');
    expect(json['campus'], 'Butanta');
    expect(json['course'], 'Engenharia de Software');
    expect(json['registrationNumber'], '2022.10489-2');
    expect(json['currentSemester'], '6º Semestre');
    expect(json['shiftModality'], 'Integral • Presencial');
    expect(json['expectedGraduation'], 'Dezembro / 2025');
    expect(json['updatedAt'], isA<String>());
  });

  test('ProfileModel fromJson reads uid and converts to ProfileEntity', () {
    final model = ProfileModel.fromJson({
      'uid': 'uid-999',
      'name': 'Ana Souza',
      'email': 'ana@uni.br',
      'photoBase64': 'ZGVm',
      'course': 'Ciencia da Computacao',
    });

    final entity = model.toEntity();

    expect(entity, isA<ProfileEntity>());
    expect(entity.id, 'uid-999');
    expect(entity.name, 'Ana Souza');
    expect(entity.email, 'ana@uni.br');
    expect(entity.photoBase64, 'ZGVm');
    expect(entity.course, 'Ciencia da Computacao');
    expect(entity.hasPhoto, isTrue);
    expect(entity.initials, 'AS');
  });
}
