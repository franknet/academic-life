import 'package:academic_life/features/schedule/data/models/schedule_event_model.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'ScheduleEventModel.fromJson preserves server-computed fields and hex colors untouched',
    () {
      final model = ScheduleEventModel.fromJson({
        'id': 'ev-1',
        'uid': 'uid-1',
        'title': 'Avaliação Final P2',
        'description': 'Bloco C, Sala 102',
        'startAt': '2026-12-10T08:30',
        'endAt': '2026-12-10T10:30',
        'linkType': 'discipline',
        'linkedDisciplineId': 'disc-1',
        'category': 'exam',
        'categoryLabel': 'Prova',
        'iconKey': 'assignment_late',
        'dotColorHex': '#F43F5E',
        'badgeColorHex': '#9F1239',
        'badgeBackgroundHex': '#FFF1F2',
        'badgeBorderHex': '#FECDD3',
        'pillColorHex': '#9F1239',
        'pillBackgroundHex': '#FFF1F2',
        'pillBorderHex': '#FECDD3',
        'formattedStartTime': '08:30',
        'formattedEndTime': '10:30',
        'formattedDateLabel': '10 Dez',
        'subtitle': 'Bloco C, Sala 102 • Peso 4.0',
        'validationError': 'Horário em conflito',
      });

      final entity = model.toEntity();

      expect(entity.id, 'ev-1');
      expect(entity.userId, 'uid-1');
      expect(entity.linkType, ScheduleEventLinkType.discipline);
      expect(entity.linkedDisciplineId, 'disc-1');
      expect(entity.categoryLabel, 'Prova');
      expect(entity.dotColorHex, '#F43F5E');
      expect(entity.badgeBackgroundHex, '#FFF1F2');
      expect(entity.pillBorderHex, '#FECDD3');
      expect(entity.formattedStartTime, '08:30');
      expect(entity.subtitle, 'Bloco C, Sala 102 • Peso 4.0');
      expect(entity.validationError, 'Horário em conflito');
    },
  );

  test(
    'ScheduleEventModel.toJson serializes raw fields and omits server-computed fields',
    () {
      const model = ScheduleEventModel(
        id: 'ev-1',
        userId: 'uid-1',
        title: 'Mensalidade CD',
        description: 'Boleto bancário',
        startAt: '2026-12-10T23:59',
        endAt: '2026-12-10T23:59',
        linkType: ScheduleEventLinkType.payment,
        linkedPaymentId: 'pay-9',
        category: 'finance',
        categoryLabel: 'Financeiro',
        dotColorHex: '#F59E0B',
        badgeBackgroundHex: '#FEF3C7',
        formattedStartTime: '23:59',
      );

      final json = model.toJson();

      expect(json['uid'], 'uid-1');
      expect(json['userId'], 'uid-1');
      expect(json['title'], 'Mensalidade CD');
      expect(json['linkType'], 'payment');
      expect(json['linkedPaymentId'], 'pay-9');
      expect(json.containsKey('linkedDisciplineId'), isFalse);
      expect(json.containsKey('category'), isFalse);
      expect(json.containsKey('dotColorHex'), isFalse);
      expect(json.containsKey('badgeBackgroundHex'), isFalse);
      expect(json.containsKey('formattedStartTime'), isFalse);
    },
  );
}
