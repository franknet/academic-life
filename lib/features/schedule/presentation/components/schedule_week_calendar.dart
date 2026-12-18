import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_date_formatter.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ScheduleWeekCalendar extends StatelessWidget {
  final DateTime selectedDate;
  final List<ScheduleEventEntity> Function(DateTime date) eventsForDate;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<ScheduleEventEntity>? onEventTap;
  final bool isTablet;

  const ScheduleWeekCalendar({
    super.key,
    required this.selectedDate,
    required this.eventsForDate,
    required this.onDateSelected,
    this.onEventTap,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weekDays = ScheduleDateFormatter.weekDaysFor(selectedDate);
    final shortWeekdays = ScheduleDateFormatter.shortWeekdays(l10n);

    if (isTablet) {
      return _buildTabletWeekGrid(context, weekDays, shortWeekdays);
    }
    return _buildMobileWeekStrip(context, weekDays, shortWeekdays);
  }

  Widget _buildMobileWeekStrip(
    BuildContext context,
    List<DateTime> weekDays,
    List<String> shortWeekdays,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: weekDays.asMap().entries.map((entry) {
        final index = entry.key;
        final date = entry.value;
        final dayEvents = eventsForDate(date);
        final isSelected = ScheduleDateFormatter.isSameDay(date, selectedDate);
        final dotColors = dayEvents
            .map(
              (ev) =>
                  parseServerHexColor(ev.dotColorHex) ?? colorScheme.primary,
            )
            .toSet()
            .take(3)
            .toList();

        return Material(
          color: isSelected
              ? colorScheme.primary
              : colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12.0),
          child: InkWell(
            borderRadius: BorderRadius.circular(12.0),
            onTap: () => onDateSelected(date),
            child: Container(
              height: 64.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                border: isSelected
                    ? null
                    : Border.all(
                        color: colorScheme.outlineVariant.withValues(
                          alpha: 0.6,
                        ),
                      ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    shortWeekdays[index].toUpperCase(),
                    style: AppTextStyle.bold12.copyWith(
                      fontSize: 10.0,
                      color: isSelected
                          ? colorScheme.onPrimary.withValues(alpha: 0.85)
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    '${date.day}',
                    style: AppTextStyle.bold14.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimary
                          : colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  SizedBox(
                    height: 6.0,
                    child: dotColors.isEmpty
                        ? null
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: dotColors.asMap().entries.map((dot) {
                              return Container(
                                width: 5.0,
                                height: 5.0,
                                margin: EdgeInsets.only(
                                  right: dot.key == dotColors.length - 1
                                      ? 0.0
                                      : 2.0,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? colorScheme.onPrimary
                                      : dot.value,
                                  shape: BoxShape.circle,
                                ),
                              );
                            }).toList(),
                          ),
                  ),
                ],
              ),
            ),
          ),
        )
            .withPadding(
              EdgeInsets.only(right: index == weekDays.length - 1 ? 0.0 : 6.0),
            )
            .expanded();
      }).toList(),
    );
  }

  Widget _buildTabletWeekGrid(
    BuildContext context,
    List<DateTime> weekDays,
    List<String> shortWeekdays,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            color: colorScheme.surfaceContainerLow,
            child: Row(
              children: weekDays.asMap().entries.map((entry) {
                final index = entry.key;
                final date = entry.value;
                final isSelected = ScheduleDateFormatter.isSameDay(
                  date,
                  selectedDate,
                );

                return InkWell(
                  onTap: () => onDateSelected(date),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colorScheme.primaryContainer.withValues(alpha: 0.3)
                          : null,
                      border: Border(
                        right: index == 6
                            ? BorderSide.none
                            : BorderSide(
                                color: colorScheme.outlineVariant.withValues(
                                  alpha: 0.45,
                                ),
                              ),
                        bottom: BorderSide(
                          color: colorScheme.outlineVariant.withValues(
                            alpha: 0.45,
                          ),
                        ),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          shortWeekdays[index].toUpperCase(),
                          style: AppTextStyle.bold12.copyWith(
                            fontSize: 10.5,
                            color: isSelected
                                ? colorScheme.primary
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Container(
                          width: 28.0,
                          height: 28.0,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? colorScheme.primary
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${date.day}',
                            style: AppTextStyle.bold14.copyWith(
                              color: isSelected
                                  ? colorScheme.onPrimary
                                  : colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ).expanded();
              }).toList(),
            ),
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: weekDays.asMap().entries.map((entry) {
                final index = entry.key;
                final date = entry.value;
                final dayEvents = eventsForDate(date);
                final isSelected = ScheduleDateFormatter.isSameDay(
                  date,
                  selectedDate,
                );

                return Container(
                  constraints: const BoxConstraints(minHeight: 320.0),
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorScheme.primaryContainer.withValues(alpha: 0.14)
                        : colorScheme.surfaceContainerLowest,
                    border: index == 6
                        ? null
                        : Border(
                            right: BorderSide(
                              color: colorScheme.outlineVariant.withValues(
                                alpha: 0.45,
                              ),
                            ),
                          ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: dayEvents.map((ev) {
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

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6.0),
                        child: InkWell(
                          onTap: onEventTap != null
                              ? () => onEventTap!(ev)
                              : null,
                          borderRadius: BorderRadius.circular(8.0),
                          child: Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: pillBg,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: pillBorder),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (startTime.isNotEmpty)
                                  Text(
                                    startTime,
                                    style: AppTextStyle.bold12.copyWith(
                                      fontSize: 10.5,
                                      color: pillFg,
                                    ),
                                  ),
                                Text(
                                  ev.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.bold12.copyWith(
                                    color: pillFg,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ).expanded();
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
