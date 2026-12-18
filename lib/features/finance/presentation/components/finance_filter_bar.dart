import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/presentation/utils/server_color_parser.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class FinanceFilterBar extends StatelessWidget {
  final TextEditingController searchController;
  final String activeFilter;
  final List<FinanceFilterOptionEntity> serverFilters;
  final bool isTablet;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onFilterSelected;

  const FinanceFilterBar({
    super.key,
    required this.searchController,
    required this.activeFilter,
    required this.serverFilters,
    required this.isTablet,
    required this.onSearchChanged,
    required this.onFilterSelected,
  });

  List<FinanceFilterOptionEntity> _resolveFilters(AppLocalizations l10n) {
    if (serverFilters.isNotEmpty) return serverFilters;
    return [
      FinanceFilterOptionEntity(key: 'all', label: l10n.financeFilterAll),
      FinanceFilterOptionEntity(key: 'OK', label: l10n.financeFilterPaid),
      FinanceFilterOptionEntity(key: 'DEVE', label: l10n.financeFilterOpen),
      FinanceFilterOptionEntity(key: 'CD', label: l10n.financeFilterCd),
      FinanceFilterOptionEntity(key: 'TX', label: l10n.financeFilterTx),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filters = _resolveFilters(l10n);

    final searchField = _buildSearchField(context, l10n);
    final chipStrip = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.asMap().entries.map((entry) {
          final isLast = entry.key == filters.length - 1;
          final item = entry.value;
          return _FilterChipButton(
            option: item,
            isSelected: activeFilter == item.key,
            isTablet: isTablet,
            onTap: () => onFilterSelected(item.key),
          ).withPadding(EdgeInsets.only(right: isLast ? 0.0 : 8.0));
        }).toList(),
      ),
    );

    if (isTablet) {
      return LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 760) {
            return Row(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380.0),
                  child: searchField,
                ),
                const SizedBox(width: 16.0),
                Align(
                  alignment: Alignment.centerRight,
                  child: chipStrip,
                ).expanded(),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [searchField, const SizedBox(height: 12.0), chipStrip],
          );
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [searchField, const SizedBox(height: 10.0), chipStrip],
    );
  }

  Widget _buildSearchField(BuildContext context, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: isTablet
            ? colorScheme.surfaceContainerLow
            : colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.7),
        ),
      ),
      child: TextField(
        controller: searchController,
        onChanged: onSearchChanged,
        style: isTablet ? AppTextStyle.normal12 : AppTextStyle.normal14,
        decoration: InputDecoration(
          hintText: l10n.financeSearchHint,
          hintStyle: (isTablet ? AppTextStyle.normal12 : AppTextStyle.normal14)
              .copyWith(color: colorScheme.onSurfaceVariant),
          prefixIcon: Icon(
            Icons.search,
            size: 20.0,
            color: colorScheme.onSurfaceVariant,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12.0,
            vertical: 11.0,
          ),
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  final FinanceFilterOptionEntity option;
  final bool isSelected;
  final bool isTablet;
  final VoidCallback onTap;

  const _FilterChipButton({
    required this.option,
    required this.isSelected,
    required this.isTablet,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dotColor = parseServerHexColor(option.dotColorHex);
    final borderColor =
        parseServerHexColor(option.borderColorHex) ??
        colorScheme.outlineVariant.withValues(alpha: 0.7);
    final textColor =
        parseServerHexColor(option.textColorHex) ?? colorScheme.onSurface;

    final label = option.count != null
        ? '${option.label} (${option.count})'
        : option.label;

    return Material(
      color: isSelected
          ? colorScheme.primary
          : colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(isTablet ? 12.0 : 9999.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(isTablet ? 12.0 : 9999.0),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 14.0,
            vertical: isTablet ? 9.0 : 7.0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(isTablet ? 12.0 : 9999.0),
            border: isSelected ? null : Border.all(color: borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isSelected && dotColor != null) ...[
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
                style: AppTextStyle.bold12.copyWith(
                  color: isSelected ? colorScheme.onPrimary : textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
