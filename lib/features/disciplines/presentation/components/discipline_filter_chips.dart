import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/disciplines/domain/entities/disciplines_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineFilterChips extends StatelessWidget {
  final String activeFilter;
  final List<DisciplineFilterOptionEntity> serverFilters;
  final ValueChanged<String> onFilterSelected;

  const DisciplineFilterChips({
    super.key,
    required this.activeFilter,
    required this.serverFilters,
    required this.onFilterSelected,
  });

  List<DisciplineFilterOptionEntity> _resolveFilters(AppLocalizations l10n) {
    if (serverFilters.isNotEmpty) return serverFilters;
    return [
      DisciplineFilterOptionEntity(key: 'all', label: l10n.disciplinesFilterAll),
      DisciplineFilterOptionEntity(
        key: 'attention',
        label: l10n.disciplinesFilterAttention,
      ),
      DisciplineFilterOptionEntity(
        key: 'approved',
        label: l10n.disciplinesFilterApproved,
      ),
      DisciplineFilterOptionEntity(
        key: 'inProgress',
        label: l10n.disciplinesFilterInProgress,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filters = _resolveFilters(l10n);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.asMap().entries.map((entry) {
          final isLast = entry.key == filters.length - 1;
          final option = entry.value;
          return _buildChip(
            context,
            option: option,
            isSelected: activeFilter == option.key,
          ).withPadding(EdgeInsets.only(right: isLast ? 0.0 : 8.0));
        }).toList(),
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required DisciplineFilterOptionEntity option,
    required bool isSelected,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final dotColor = parseServerHexColor(option.dotColorHex);
    final borderColor =
        parseServerHexColor(option.borderColorHex) ??
        colorScheme.outlineVariant.withValues(alpha: 0.6);
    final textColor =
        parseServerHexColor(option.textColorHex) ?? colorScheme.onSurface;
    final label = option.count != null
        ? '${option.label} (${option.count})'
        : option.label;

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
        onPressed: () => onFilterSelected(option.key),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (dotColor != null) ...[
              Container(
                width: 8.0,
                height: 8.0,
                decoration: BoxDecoration(
                  color: colorScheme.onPrimary,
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
        backgroundColor: colorScheme.surface,
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
      onPressed: () => onFilterSelected(option.key),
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
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
