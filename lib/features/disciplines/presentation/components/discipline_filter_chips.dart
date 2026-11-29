import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineFilterChips extends StatelessWidget {
  final String activeFilter;
  final int totalCount;
  final int attentionCount;
  final int approvedCount;
  final int inProgressCount;
  final ValueChanged<String> onFilterSelected;

  const DisciplineFilterChips({
    super.key,
    required this.activeFilter,
    required this.totalCount,
    required this.attentionCount,
    required this.approvedCount,
    required this.inProgressCount,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildChip(
            context,
            filterKey: 'all',
            label: 'Todas ($totalCount)',
            isSelected: activeFilter == 'all',
          ),
          const SizedBox(width: 8.0),
          _buildChip(
            context,
            filterKey: 'atencao',
            label: 'Em atenção ($attentionCount)',
            isSelected: activeFilter == 'atencao',
            dotColor: const Color(0xFFF59E0B),
            textColor: const Color(0xFFB45309),
          ),
          const SizedBox(width: 8.0),
          _buildChip(
            context,
            filterKey: 'aprovadas',
            label: 'Aprovadas ($approvedCount)',
            isSelected: activeFilter == 'aprovadas',
            dotColor: const Color(0xFF10B981),
            textColor: const Color(0xFF15803D),
          ),
          const SizedBox(width: 8.0),
          _buildChip(
            context,
            filterKey: 'andamento',
            label: 'Em andamento ($inProgressCount)',
            isSelected: activeFilter == 'andamento',
            dotColor: const Color(0xFF6366F1),
            textColor: const Color(0xFF4338CA),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String filterKey,
    required String label,
    required bool isSelected,
    Color? dotColor,
    Color? textColor,
  }) {
    final theme = Theme.of(context);

    if (isSelected) {
      return FilledButton(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
        ),
        onPressed: () => onFilterSelected(filterKey),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (dotColor != null) ...[
              Container(
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6.0),
            ],
            Text(label, style: AppTextStyle.bold12),
          ],
        ),
      );
    }

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        backgroundColor: theme.colorScheme.surface,
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
      onPressed: () => onFilterSelected(filterKey),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              width: 8.0,
              height: 8.0,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6.0),
          ],
          Text(
            label,
            style: AppTextStyle.normal12.copyWith(
              color: textColor ?? theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
