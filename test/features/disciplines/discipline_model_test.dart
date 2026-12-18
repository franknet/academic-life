import 'package:academic_life/features/disciplines/data/models/discipline_model.dart';
import 'package:academic_life/features/disciplines/data/models/grade_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'DisciplineModel.fromJson preserves server-computed fields and colors untouched',
    () {
      final model = DisciplineModel.fromJson({
        'id': 'disc-1',
        'uid': 'uid-1',
        'code': 'MAT011',
        'name': 'Cálculo I',
        'professor': 'Prof. Ana',
        'semester': '2026.1',
        'workloadHours': '60h',
        'room': 'B204',
        'absenceLimit': '15 faltas',
        'minimumGrade': '7.0',
        'gradingSystem': 'weighted',
        'scheduleTimes': ['Seg 19:00'],
        'status': 'attention',
        'statusLabel': 'Em atenção',
        'statusDescription': 'Nota próxima do limite',
        'statusColorHex': '#B45309',
        'statusBackgroundHex': '#FEF3C7',
        'statusBorderHex': '#FDE68A',
        'statusIconKey': 'warning',
        'currentGrade': 6.4,
        'formattedGrade': '6,4',
        'gradeScaleLabel': '/10',
        'gradeColorHex': '#D97706',
        'progressRatio': 0.64,
        'progressColorHex': '#F59E0B',
        'attendancePercentage': 80,
        'attendanceLabel': 'Presença: 80%',
        'attendanceColorHex': '#059669',
        'nextEvaluation': 'P2 em 15/11',
        'nextEvaluationColorHex': '#D97706',
        'validationError': 'Carga horária inválida',
        'grades': [
          {
            'id': 'g1',
            'name': 'P1',
            'grade': '6.4',
            'weight': '40%',
            'type': 'exam',
            'typeLabel': 'Prova',
            'typeColorHex': '#1D4ED8',
            'typeBackgroundHex': '#DBEAFE',
            'formattedWeight': 'Peso: 40%',
            'formattedGrade': '6,4',
            'gradeColorHex': '#D97706',
          },
        ],
      });

      final entity = model.toEntity();

      expect(entity.id, 'disc-1');
      expect(entity.userId, 'uid-1');
      expect(entity.status, 'attention');
      expect(entity.statusColorHex, '#B45309');
      expect(entity.statusBackgroundHex, '#FEF3C7');
      expect(entity.statusBorderHex, '#FDE68A');
      expect(entity.formattedGrade, '6,4');
      expect(entity.progressRatio, 0.64);
      expect(entity.validationError, 'Carga horária inválida');
      expect(entity.grades.single.typeLabel, 'Prova');
      expect(entity.grades.single.formattedWeight, 'Peso: 40%');
      expect(entity.grades.single.gradeColorHex, '#D97706');
    },
  );

  test(
    'DisciplineModel.toJson serializes raw user fields and omits server-computed fields',
    () {
      final model = DisciplineModel(
        id: 'disc-1',
        userId: 'uid-1',
        name: 'Cálculo I',
        code: 'MAT011',
        professor: 'Prof. Ana',
        semester: '2026.1',
        workloadHours: '60h',
        room: 'B204',
        absenceLimit: '25%',
        minimumGrade: '7.0',
        gradingSystem: 'arithmetic',
        scheduleTimes: const ['Seg 19:00'],
        status: 'approved',
        statusColorHex: '#047857',
        formattedGrade: '9,0',
        progressRatio: 0.9,
        grades: const [
          GradeModel(
            id: 'g1',
            name: 'P1',
            grade: '9.0',
            weight: '50%',
            type: 'exam',
            typeColorHex: '#1D4ED8',
            formattedGrade: '9,0',
          ),
        ],
      );

      final json = model.toJson();

      expect(json['uid'], 'uid-1');
      expect(json['userId'], 'uid-1');
      expect(json['name'], 'Cálculo I');
      expect(json['minimumGrade'], '7.0');
      expect(json['gradingSystem'], 'arithmetic');
      expect(json.containsKey('status'), isFalse);
      expect(json.containsKey('statusColorHex'), isFalse);
      expect(json.containsKey('formattedGrade'), isFalse);
      expect(json.containsKey('progressRatio'), isFalse);

      final serializedGrade = (json['grades'] as List).single as Map;
      expect(serializedGrade['id'], 'g1');
      expect(serializedGrade['weight'], '50%');
      expect(serializedGrade.containsKey('typeColorHex'), isFalse);
      expect(serializedGrade.containsKey('formattedGrade'), isFalse);
    },
  );
}
