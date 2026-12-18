import 'package:academic_life/features/finance/data/models/payment_model.dart';
import 'package:academic_life/features/finance/domain/entities/payment_additional_field_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('PaymentModel toJson serializes uid, raw fields, and additionalFields', () {
    final model = PaymentModel.fromEntity(
      const PaymentEntity(
        userId: 'user-uid-42',
        type: 'CD',
        dueDate: '2026-10-27',
        documentValue: '648,37',
        status: 'DEVE',
        additionalFields: [
          PaymentAdditionalFieldEntity(label: 'Plano de pgto', value: '339/0'),
          PaymentAdditionalFieldEntity(label: 'Parcela', value: '07/08'),
        ],
      ),
    );

    final json = model.toJson();

    expect(json['uid'], 'user-uid-42');
    expect(json['type'], 'CD');
    expect(json['dueDate'], '2026-10-27');
    expect(json['documentValue'], '648,37');
    expect(json['status'], 'DEVE');
    expect(json['additionalFields'], [
      {'label': 'Plano de pgto', 'value': '339/0'},
      {'label': 'Parcela', 'value': '07/08'},
    ]);
    expect(json['updatedAt'], isA<String>());
  });

  test('PaymentModel fromJson preserves server-computed labels, trend, and hex colors untouched', () {
    final model = PaymentModel.fromJson({
      'id': 'pay-1',
      'uid': 'user-uid-42',
      'seq': '01/07',
      'installment': '07/08',
      'type': 'CD',
      'paymentPlan': '339/0',
      'dueDate': '2026-10-27',
      'documentValue': '648.37',
      'status': 'DEVE',
      'typeLabel': 'CD • Mensalidade',
      'typeColorHex': '#3323CC',
      'typeBackgroundHex': '#E2DFFF',
      'statusLabel': '*DEVE',
      'statusColorHex': '#93000A',
      'statusBackgroundHex': '#FFDAD6',
      'formattedDocumentValue': 'R\$ 648,37',
      'formattedDueDate': '27/10/24',
      'paymentInfoLabel': 'Pagamento pendente',
      'trendDirection': 'up',
      'trendLabel': '+R\$ 24,94',
      'trendColorHex': '#93000A',
      'trendBackgroundHex': '#FFDAD6',
      'validationError': 'Valor divergente da regra institucional',
      'additionalFields': [
        {'label': 'Plano', 'value': '339/0'},
      ],
    });

    final entity = model.toEntity();

    expect(entity.id, 'pay-1');
    expect(entity.userId, 'user-uid-42');
    expect(entity.typeLabel, 'CD • Mensalidade');
    expect(entity.typeColorHex, '#3323CC');
    expect(entity.typeBackgroundHex, '#E2DFFF');
    expect(entity.statusLabel, '*DEVE');
    expect(entity.statusColorHex, '#93000A');
    expect(entity.statusBackgroundHex, '#FFDAD6');
    expect(entity.formattedDocumentValue, 'R\$ 648,37');
    expect(entity.formattedDueDate, '27/10/24');
    expect(entity.trendDirection, 'up');
    expect(entity.trendLabel, '+R\$ 24,94');
    expect(entity.validationError, 'Valor divergente da regra institucional');
    expect(entity.additionalFields.length, 1);
  });
}
