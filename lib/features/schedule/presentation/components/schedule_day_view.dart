import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_date_formatter.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ScheduleDayView extends StatelessWidget {
  final DateTime selectedDate;
  final List<ScheduleEventEntity> dayEvents;
  final ValueChanged<ScheduleEventEntity>? onEventTap;
  final bool isTablet;

  const ScheduleDayView({
    super.key,
    required this.selectedDate,
    required this.dayEvents,
    this.onEventTap,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    if (isTablet) {
      return _buildTabletTimeline(context);
    }
    return _buildMobileDayBanner(context);
  }

  Widget _buildMobileDayBanner(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${selectedDate.day}',
                  style: AppTextStyle.bold14.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
                Text(
                  ScheduleDateFormatter.shortMonthName(l10n, selectedDate.month)
                      .toUpperCase(),
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 9.5,
                    color: colorScheme.onPrimary.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ScheduleDateFormatter.fullWeekday(l10n, selectedDate.weekday),
                style: AppTextStyle.bold14.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                l10n.scheduleEventsScheduledCount(dayEvents.length),
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ).expanded(),
        ],
      ),
    );
  }

  Widget _buildTabletTimeline(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const hours = [8, 9, 10, 12, 14, 15, 18, 19, 21, 23];

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: hours.asMap().entries.map((entry) {
          final isLast = entry.key == hours.length - 1;
          final hour = entry.value;
          final nextHour = isLast ? 24 : hours[entry.key + 1];

          final slotEvents = dayEvents.where((ev) {
            final start = ev.parsedStartDate;
            if (start == null) return entry.key == 0;
            if (entry.key == 0 && start.hour < hour) return true;
            return start.hour >= hour && start.hour < nextHour;
          }).toList();

          final hourLabel = '${hour.toString().padLeft(2, '0')}:00';

          return Container(
            constraints: const BoxConstraints(minHeight: 54.0),
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 10.0,
            ),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              border: isLast
                  ? null
                  : Border(
                      bottom: BorderSide(
                        color: colorScheme.outlineVariant.withValues(
                          alpha: 0.4,
                        ),
                      ),
                    ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 58.0,
                  child: Text(
                    hourLabel,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: slotEvents.map((ev) {
                    final pillBg =
                        parseServerHexColor(ev.pillBackgroundHex) ??
                        colorScheme.surfaceContainer;
                    final pillFg =
                        parseServerHexColor(ev.pillColorHex) ??
                        colorScheme.onSurface;
                    final pillBorder =
                        parseServerHexColor(ev.pillBorderHex) ??
                        colorScheme.outlineVariant.withValues(alpha: 0.6);
                    final startTime =
                        (ev.formattedStartTime != null &&
                            ev.formattedStartTime!.isNotEmpty)
                        ? ev.formattedStartTime!
                        : ScheduleDateFormatter.formatTime(
                            ev.startAt,
                            parsed: ev.parsedStartDate,
                          );
                    final sub =
                        (ev.subtitle != null && ev.subtitle!.isNotEmpty)
                        ? ev.subtitle!
                        : (ev.description ?? '');

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6.0),
                      child: InkWell(
                        onTap: onEventTap != null
                            ? () => onEventTap!(ev)
                            : null,
                        borderRadius: BorderRadius.circular(10.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 10.0,
                          ),
                          decoration: BoxDecoration(
                            color: pillBg,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(color: pillBorder),
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ev.title,
                                    style: AppTextStyle.bold12.copyWith(
                                      color: pillFg,
                                    ),
                                  ),
                                  if (sub.isNotEmpty) ...[
                                    const SizedBox(height: 2.0),
                                    Text(
                                      sub,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.normal12.copyWith(
                                        fontSize: 11.0,
                                        color: pillFg.withValues(alpha: 0.85),
                                      ),
                                    ),
                                  ],
                                ],
                              ).expanded(),
                              if (startTime.isNotEmpty) ...[
                                const SizedBox(width: 10.0),
                                Text(
                                  startTime,
                                  style: AppTextStyle.bold12.copyWith(
                                    color: pillFg,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).expanded(),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
