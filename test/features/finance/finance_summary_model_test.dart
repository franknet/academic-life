import 'package:academic_life/features/finance/data/models/finance_summary_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('FinanceSummaryModel parses server KPIs, colors, progress ratio, and filters', () {
    final model = FinanceSummaryModel.fromJson({
      'currentSemesterLabel': '2024.2 • 6º Semestre',
      'totalPaidKpi': {
        'title': 'Total Gasto',
        'value': 'R\$ 3.740,54',
        'subtitle': 'Plano 339/0',
        'badgeText': '6 pagos',
        'iconKey': 'payments',
        'iconColorHex': '#047857',
        'iconBackgroundHex': '#DCFCE7',
        'badgeColorHex': '#047857',
        'badgeBackgroundHex': '#DCFCE7',
      },
      'totalOpenKpi': {
        'title': 'Em Aberto',
        'value': 'R\$ 658,37',
        'subtitle': '1 mensal. + 2 taxas',
        'badgeText': '3 deve',
        'iconKey': 'receipt_long',
        'valueColorHex': '#BA1A1A',
      },
      'billsProgressKpi': {
        'title': 'Boletos',
        'value': '6 / 9',
        'badgeText': '67%',
        'iconKey': 'fact_check',
        'progressRatio': 0.67,
        'progressColorHex': '#059669',
      },
      'filters': [
        {'key': 'all', 'label': 'Todos', 'count': 9},
        {
          'key': 'OK',
          'label': 'Pagos',
          'count': 6,
          'dotColorHex': '#10B981',
          'borderColorHex': '#A7F3D0',
          'textColorHex': '#065F46',
        },
      ],
    });

    final entity = model.toEntity();

    expect(entity.currentSemesterLabel, '2024.2 • 6º Semestre');
    expect(entity.totalPaidKpi?.value, 'R\$ 3.740,54');
    expect(entity.totalPaidKpi?.iconColorHex, '#047857');
    expect(entity.totalOpenKpi?.valueColorHex, '#BA1A1A');
    expect(entity.billsProgressKpi?.progressRatio, 0.67);
    expect(entity.billsProgressKpi?.progressColorHex, '#059669');
    expect(entity.filters.length, 2);
    expect(entity.filters[1].dotColorHex, '#10B981');
    expect(entity.filters[1].count, 6);
  });
}
