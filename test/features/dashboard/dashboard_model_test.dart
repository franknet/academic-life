import 'package:academic_life/features/dashboard/data/models/dashboard_summary_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'DashboardSummaryModel.fromJson preserves server KPIs, chart points, events, payment, and hex colors',
    () {
      final model = DashboardSummaryModel.fromJson({
        'greetingName': 'Lucas',
        'greetingSubtitle': 'Você está a 3 semanas do fim do semestre.',
        'currentSemesterLabel': '2024.2 • 6º Semestre',
        'currentSemesterCaption': 'Semestre Corrente',
        'averageLabel': '8.4',
        'averageScaleLabel': '/ 10.0',
        'performanceBadgeLabel': 'Desempenho Excelente',
        'performanceBadgeColorHex': '#059669',
        'performanceBadgeBackgroundHex': '#ECFDF5',
        'trendLabel': '+0.6 vs 2024.1 (+7.7%)',
        'trendColorHex': '#047857',
        'trendBackgroundHex': '#ECFDF5',
        'progressRatio': 0.84,
        'progressLabel': '84%',
        'progressColorHex': '#4F46E5',
        'insightMessage': 'Sua média ponderada garante dispensa em 4 matérias!',
        'activeDisciplinesBadge': '100% OK',
        'activeDisciplinesBadgeColorHex': '#047857',
        'activeDisciplinesBadgeBackgroundHex': '#ECFDF5',
        'activeDisciplinesValue': '6 Matrículas',
        'activeDisciplinesSubtitle': 'Todas regulares',
        'approvalRateBadge': '5 de 6',
        'approvalRateBadgeColorHex': '#4338CA',
        'approvalRateBadgeBackgroundHex': '#EEF2FF',
        'approvalRateValue': '83.3%',
        'approvalRateSubtitle': '1 em atenção (6.2)',
        'approvalRateSubtitleColorHex': '#D97706',
        'gradeEvolutionSubtitle': 'Trajetória avaliativa do semestre',
        'gradeEvolutionAverageLabel': 'Média: 8.3',
        'gradeEvolutionMinLineRatio': 0.7,
        'gradeEvolutionLastGradeLabel': 'Última nota: 8.8',
        'gradeEvolutionLastGradeDateLabel': 'Projeto de Banco de Dados • 04/Jul',
        'gradeEvolutionMinPassingLabel': 'Mínimo para aprovação: 7.0',
        'gradeEvolutionLineColorHex': '#4F46E5',
        'gradeEvolutionPoints': [
          {
            'label': 'P1 (Mar)',
            'valueLabel': '8.0',
            'normalizedRatio': 0.8,
            'colorHex': '#4F46E5',
          },
          {
            'label': 'P2 (Mai)',
            'valueLabel': '8.8',
            'normalizedRatio': 0.88,
            'colorHex': '#10B981',
          },
        ],
        'upcomingEventsCount': 2,
        'totalUpcomingEventsCount': 8,
        'upcomingEvents': [
          {
            'id': 'ev-1',
            'title': 'Avaliação Final P2 — Cálculo Numérico',
            'description': 'Conteúdo cumulativo',
            'categoryLabel': 'Prova Presencial',
            'metaBadgeLabel': 'Meta: 6.0',
            'dateTimeLabel': '12 de Julho • 08:30',
            'locationLabel': 'Sala 304, Bloco B',
            'iconKey': 'assignment_late',
            'badgeColorHex': '#9F1239',
            'badgeBackgroundHex': '#FFF1F2',
            'badgeBorderHex': '#FECDD3',
            'metaColorHex': '#B45309',
            'metaBackgroundHex': '#FEF3C7',
          },
        ],
        'nextPayment': {
          'id': 'pay-1',
          'referenceLabel': 'Ref: Julho / 2024',
          'dueBadgeLabel': 'Vence em 5 dias',
          'dueBadgeColorHex': '#B45309',
          'dueBadgeBackgroundHex': '#FEF3C7',
          'formattedValue': 'R\$ 845,00',
          'dueDateLabel': 'Vencimento: 10 de Julho de 2024',
          'courseLabel': 'Curso Eng. de Software',
          'savingsMessage': 'Pague até o vencimento e economize 5%',
          'punctualityValueLabel': 'Valor com pontualidade: R\$ 802,75',
          'savingsColorHex': '#047857',
          'savingsBackgroundHex': '#ECFDF5',
          'paymentCode': '000201010212...',
        },
      });

      final entity = model.toEntity();

      expect(entity.hasData, isTrue);
      expect(entity.greetingName, 'Lucas');
      expect(entity.averageLabel, '8.4');
      expect(entity.progressRatio, 0.84);
      expect(entity.gradeEvolutionPoints.length, 2);
      expect(entity.gradeEvolutionPoints.last.colorHex, '#10B981');
      expect(entity.upcomingEvents.single.categoryLabel, 'Prova Presencial');
      expect(entity.nextPayment?.formattedValue, 'R\$ 845,00');
      expect(entity.nextPayment?.paymentCode, '000201010212...');
    },
  );
}
