import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/dashboard/domain/entities/dashboard_summary_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DashboardUpcomingEventsSection extends StatelessWidget {
  final DashboardSummaryEntity? summary;
  final VoidCallback onViewSchedule;

  const DashboardUpcomingEventsSection({
    super.key,
    required this.summary,
    required this.onViewSchedule,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final events = summary?.upcomingEvents ?? const [];
    final count = summary?.upcomingEventsCount ?? events.length;
    final totalCount = summary?.totalUpcomingEventsCount;

    final viewScheduleLabel = totalCount != null
        ? l10n.dashboardViewFullScheduleWithCount(totalCount)
        : l10n.dashboardViewFullScheduleAction;

    return Container(
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      l10n.dashboardUpcomingEventsTitle,
                      style: AppTextStyle.bold16.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 2.0,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(
                        alpha: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(9999.0),
                    ),
                    child: Text(
                      '$count',
                      style: AppTextStyle.bold12.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ).expanded(),
              InkWell(
                onTap: onViewSchedule,
                borderRadius: BorderRadius.circular(8.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4.0,
                    vertical: 4.0,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        viewScheduleLabel,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 2.0),
                      Icon(
                        Icons.chevron_right,
                        size: 16.0,
                        color: colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14.0),
          if (events.isEmpty)
            _buildEmptyCard(context, l10n)
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: events.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10.0),
              itemBuilder: (context, index) =>
                  _buildEventTile(context, events[index]),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyCard(BuildContext context, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(
              Icons.event_busy,
              size: 22.0,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            l10n.dashboardUpcomingEmptyTitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.bold14.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 4.0),
          Text(
            l10n.dashboardUpcomingEmptySubtitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14.0),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            onPressed: onViewSchedule,
            icon: const Icon(Icons.add_circle_outline, size: 18.0),
            label: Text(
              l10n.dashboardAddEventAction,
              style: AppTextStyle.bold12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventTile(
    BuildContext context,
    DashboardUpcomingEventEntity event,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final badgeBg =
        parseServerHexColor(event.badgeBackgroundHex) ??
        colorScheme.surfaceContainer;
    final badgeFg =
        parseServerHexColor(event.badgeColorHex) ?? colorScheme.onSurface;
    final badgeBorder =
        parseServerHexColor(event.badgeBorderHex) ??
        colorScheme.outlineVariant.withValues(alpha: 0.6);

    final metaBg =
        parseServerHexColor(event.metaBackgroundHex) ??
        colorScheme.surfaceContainer;
    final metaFg =
        parseServerHexColor(event.metaColorHex) ?? colorScheme.onSurfaceVariant;

    final icon = switch (event.iconKey) {
      'assignment' => Icons.assignment_outlined,
      'payments' => Icons.payments_outlined,
      'science' => Icons.science_outlined,
      _ => Icons.assignment_late_outlined,
    };

    return InkWell(
      onTap: onViewSchedule,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (event.categoryLabel != null &&
                    event.categoryLabel!.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 3.0,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(9999.0),
                      border: Border.all(color: badgeBorder),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 13.0, color: badgeFg),
                        const SizedBox(width: 4.0),
                        Text(
                          event.categoryLabel!,
                          style: AppTextStyle.bold12.copyWith(
                            fontSize: 10.5,
                            color: badgeFg,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  const SizedBox.shrink(),
                if (event.metaBadgeLabel != null &&
                    event.metaBadgeLabel!.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 3.0,
                    ),
                    decoration: BoxDecoration(
                      color: metaBg,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Text(
                      event.metaBadgeLabel!,
                      style: AppTextStyle.bold12.copyWith(
                        fontSize: 10.5,
                        color: metaFg,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8.0),
            Text(
              event.title,
              style: AppTextStyle.bold14.copyWith(color: colorScheme.onSurface),
            ),
            if (event.description != null && event.description!.isNotEmpty) ...[
              const SizedBox(height: 2.0),
              Text(
                event.description!,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if ((event.dateTimeLabel?.isNotEmpty ?? false) ||
                (event.locationLabel?.isNotEmpty ?? false)) ...[
              const SizedBox(height: 8.0),
              Wrap(
                spacing: 12.0,
                runSpacing: 4.0,
                children: [
                  if (event.dateTimeLabel != null &&
                      event.dateTimeLabel!.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 13.0,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          event.dateTimeLabel!,
                          style: AppTextStyle.normal12.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  if (event.locationLabel != null &&
                      event.locationLabel!.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 13.0,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          event.locationLabel!,
                          style: AppTextStyle.normal12.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
