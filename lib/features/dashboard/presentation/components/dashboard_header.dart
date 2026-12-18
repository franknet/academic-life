import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  final String? displayName;
  final DashboardSummaryEntity? summary;
  final bool isEmpty;
  final bool isTablet;

  const DashboardHeader({
    super.key,
    required this.displayName,
    required this.summary,
    required this.isEmpty,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final greeting = (displayName != null && displayName!.trim().isNotEmpty)
        ? l10n.dashboardGreetingNamed(displayName!.trim())
        : l10n.dashboardGreetingGeneric;

    final subtitle =
        (summary?.greetingSubtitle != null &&
            summary!.greetingSubtitle!.isNotEmpty)
        ? summary!.greetingSubtitle!
        : (isEmpty ? l10n.dashboardGreetingEmptySubtitle : '');

    final semesterLabel =
        (summary?.currentSemesterLabel != null &&
            summary!.currentSemesterLabel!.isNotEmpty)
        ? summary!.currentSemesterLabel!
        : l10n.disciplinesCurrentSemester;
    final semesterCaption =
        (summary?.currentSemesterCaption != null &&
            summary!.currentSemesterCaption!.isNotEmpty)
        ? summary!.currentSemesterCaption!
        : l10n.dashboardSemesterCaption;

    final greetingBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: (isTablet ? AppTextStyle.bold24 : AppTextStyle.bold20).copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 4.0),
          Text(
            subtitle,
            style: AppTextStyle.normal14.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );

    final semesterPill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 32.0,
            height: 32.0,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Icon(Icons.school, size: 18.0, color: colorScheme.primary),
          ),
          const SizedBox(width: 10.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                semesterCaption.toUpperCase(),
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 10.0,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                semesterLabel,
                style: AppTextStyle.bold12.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (isTablet) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          greetingBlock.expanded(),
          const SizedBox(width: 16.0),
          semesterPill,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [greetingBlock, const SizedBox(height: 12.0), semesterPill],
    );
  }
}
