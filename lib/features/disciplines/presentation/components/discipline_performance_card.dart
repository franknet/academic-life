import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplinePerformanceCard extends StatelessWidget {
  final double average;
  final int activeCount;
  final int approvedCount;
  final int attentionCount;
  final int progressPercentage;
  final bool isEmpty;

  const DisciplinePerformanceCard({
    super.key,
    required this.average,
    required this.activeCount,
    required this.approvedCount,
    required this.attentionCount,
    required this.progressPercentage,
    this.isEmpty = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;

        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: isWide
                ? _buildTabletLayout(context)
                : _buildMobileLayout(context),
          ),
        );
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeroTop(context),
        const SizedBox(height: 16.0),
        _buildSubMetrics(context),
      ],
    );
  }

  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      children: [
        _buildHeroTop(context).expanded(flex: 5),
        Container(
          height: 100,
          width: 1,
          color: Theme.of(context).colorScheme.outlineVariant
              .withValues(alpha: 0.5),
          margin: const EdgeInsets.symmetric(horizontal: 24.0),
        ),
        _buildSubMetrics(context).expanded(flex: 6),
      ],
    );
  }

  Widget _buildHeroTop(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MÉDIA PONDERADA SEMESTRAL',
              style: AppTextStyle.bold12.copyWith(
                color: theme.colorScheme.outline,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4.0),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  isEmpty ? '--' : average.toStringAsFixed(1),
                  style: AppTextStyle.bold24.copyWith(
                    fontSize: 32.0,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 4.0),
                Text(
                  '/ 10.0',
                  style: AppTextStyle.normal14.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6.0),
            if (!isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.trending_up,
                      size: 16.0,
                      color: Color(0xFF059669),
                    ),
                    const SizedBox(width: 4.0),
                    Flexible(
                      child: Text(
                        '+0.6 vs 2024.1 (+7.7%)',
                        style: AppTextStyle.bold12.copyWith(
                          color: const Color(0xFF059669),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              )
            else
              Text(
                'Sem registros',
                style: AppTextStyle.normal12.copyWith(
                  color: theme.colorScheme.outline,
                ),
              ),
          ],
        ).expanded(),
        _buildCircularIndicator(context),
      ],
    );
  }

  Widget _buildCircularIndicator(BuildContext context) {
    final theme = Theme.of(context);
    final displayPercent = isEmpty ? 0 : progressPercentage;

    return SizedBox(
      width: 50.0,
      height: 50.0,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: displayPercent / 100.0,
            strokeWidth: 4.0,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            color: isEmpty
                ? theme.colorScheme.outline
                : const Color(0xFF059669),
          ),
          Text(
            '$displayPercent%',
            style: AppTextStyle.bold14.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ).centered(),
        ],
      ),
    );
  }

  Widget _buildSubMetrics(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        _buildMetricBox(
          context,
          title: 'DISCIPLINAS ATIVAS',
          value: isEmpty ? '0 Matrículas' : '$activeCount Matrículas',
          subtitle: isEmpty
              ? 'Sem disciplinas ativas'
              : 'Frequência 100% regular',
          subtitleColor: isEmpty
              ? theme.colorScheme.outline
              : const Color(0xFF059669),
          icon: Icons.auto_stories,
          iconColor: theme.colorScheme.primary,
        ).expanded(),
        const SizedBox(width: 12.0),
        _buildMetricBox(
          context,
          title: 'APROVAÇÕES',
          value: isEmpty
              ? '0 de 0'
              : '$approvedCount de $activeCount Aprovadas',
          subtitle: isEmpty
              ? 'Nenhuma avaliação'
              : '${((approvedCount / (activeCount > 0 ? activeCount : 1)) * 100).toStringAsFixed(1)}% • $attentionCount em atenção',
          subtitleColor: isEmpty
              ? theme.colorScheme.outline
              : (attentionCount > 0
                    ? const Color(0xFFD97706)
                    : const Color(0xFF059669)),
          icon: Icons.verified,
          iconColor: const Color(0xFFD97706),
        ).expanded(),
      ],
    );
  }

  Widget _buildMetricBox(
    BuildContext context, {
    required String title,
    required String value,
    required String subtitle,
    required Color subtitleColor,
    required IconData icon,
    required Color iconColor,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 10.0,
                    color: theme.colorScheme.outline,
                    letterSpacing: 0.4,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4.0),
              Icon(icon, size: 18.0, color: iconColor),
            ],
          ),
          const SizedBox(height: 6.0),
          Text(
            value,
            style: AppTextStyle.bold16.copyWith(
              color: theme.colorScheme.onSurface,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 2.0),
          Text(
            subtitle,
            style: AppTextStyle.normal12.copyWith(
              fontSize: 11.0,
              color: subtitleColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
