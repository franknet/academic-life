import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_date_formatter.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ScheduleMonthCalendar extends StatelessWidget {
  final DateTime focusedMonth;
  final DateTime selectedDate;
  final List<ScheduleEventEntity> Function(DateTime date) eventsForDate;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<ScheduleEventEntity>? onEventTap;
  final bool isTablet;

  const ScheduleMonthCalendar({
    super.key,
    required this.focusedMonth,
    required this.selectedDate,
    required this.eventsForDate,
    required this.onDateSelected,
    this.onEventTap,
    required this.isTablet,
  });

  List<DateTime?> _buildMonthCells() {
    final firstOfMonth = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final leadingBlanks = firstOfMonth.weekday % 7;
    final daysInMonth = DateTime(
      focusedMonth.year,
      focusedMonth.month + 1,
      0,
    ).day;
    final totalUsed = leadingBlanks + daysInMonth;
    final totalCells = ((totalUsed + 6) ~/ 7) * 7;

    return List<DateTime?>.generate(totalCells, (index) {
      final dayNumber = index - leadingBlanks + 1;
      if (dayNumber < 1 || dayNumber > daysInMonth) return null;
      return DateTime(focusedMonth.year, focusedMonth.month, dayNumber);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final weekdays = ScheduleDateFormatter.shortWeekdays(l10n);
    final cells = _buildMonthCells();
    final today = DateTime.now();

    return Column(
      children: [
        Row(
          children: weekdays
              .map(
                (label) => Padding(
                  padding: EdgeInsets.symmetric(vertical: isTablet ? 8.0 : 4.0),
                  child: Text(
                    label.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold12.copyWith(
                      fontSize: 10.5,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ).expanded(),
              )
              .toList(),
        ),
        SizedBox(height: isTablet ? 4.0 : 6.0),
        if (isTablet)
          _buildTabletGrid(context, l10n, cells, today)
        else
          _buildMobileGrid(context, cells, today),
      ],
    );
  }

  Widget _buildMobileGrid(
    BuildContext context,
    List<DateTime?> cells,
    DateTime today,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cells.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 4.0,
        crossAxisSpacing: 4.0,
        mainAxisExtent: 46.0,
      ),
      itemBuilder: (context, index) {
        final date = cells[index];
        if (date == null) return const SizedBox.shrink();

        final dayEvents = eventsForDate(date);
        final isSelected = ScheduleDateFormatter.isSameDay(date, selectedDate);
        final isToday = ScheduleDateFormatter.isSameDay(date, today);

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
              : (isToday
                    ? colorScheme.primaryContainer.withValues(alpha: 0.35)
                    : Colors.transparent),
          borderRadius: BorderRadius.circular(12.0),
          child: InkWell(
            borderRadius: BorderRadius.circular(12.0),
            onTap: () => onDateSelected(date),
            child: Container(
              decoration: isToday && !isSelected
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.45),
                      ),
                    )
                  : null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${date.day}',
                    style: (isSelected || isToday
                            ? AppTextStyle.bold12
                            : AppTextStyle.normal12)
                        .copyWith(
                          color: isSelected
                              ? colorScheme.onPrimary
                              : (isToday
                                    ? colorScheme.primary
                                    : colorScheme.onSurface),
                        ),
                  ),
                  const SizedBox(height: 3.0),
                  SizedBox(
                    height: 6.0,
                    child: dotColors.isEmpty
                        ? null
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: dotColors.asMap().entries.map((entry) {
                              return Container(
                                width: 5.0,
                                height: 5.0,
                                margin: EdgeInsets.only(
                                  right: entry.key == dotColors.length - 1
                                      ? 0.0
                                      : 2.0,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? colorScheme.onPrimary
                                      : entry.value,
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
        );
      },
    );
  }

  Widget _buildTabletGrid(
    BuildContext context,
    AppLocalizations l10n,
    List<DateTime?> cells,
    DateTime today,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final rowCount = (cells.length / 7).ceil();

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: List.generate(rowCount, (rowIndex) {
          final isLastRow = rowIndex == rowCount - 1;
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(7, (colIndex) {
                final date = cells[rowIndex * 7 + colIndex];
                final isLastCol = colIndex == 6;

                return Container(
                  constraints: const BoxConstraints(minHeight: 104.0),
                  decoration: BoxDecoration(
                    border: Border(
                      right: isLastCol
                          ? BorderSide.none
                          : BorderSide(
                              color: colorScheme.outlineVariant.withValues(
                                alpha: 0.45,
                              ),
                            ),
                      bottom: isLastRow
                          ? BorderSide.none
                          : BorderSide(
                              color: colorScheme.outlineVariant.withValues(
                                alpha: 0.45,
                              ),
                            ),
                    ),
                  ),
                  child: date == null
                      ? Container(
                          color: colorScheme.surfaceContainerLow.withValues(
                            alpha: 0.5,
                          ),
                        )
                      : _buildTabletCell(context, l10n, date, today),
                ).expanded();
              }),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTabletCell(
    BuildContext context,
    AppLocalizations l10n,
    DateTime date,
    DateTime today,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final dayEvents = eventsForDate(date);
    final isSelected = ScheduleDateFormatter.isSameDay(date, selectedDate);
    final isToday = ScheduleDateFormatter.isSameDay(date, today);

    final dotColors = dayEvents
        .map((ev) => parseServerHexColor(ev.dotColorHex) ?? colorScheme.primary)
        .toSet()
        .take(3)
        .toList();

    return Material(
      color: isSelected
          ? colorScheme.primaryContainer.withValues(alpha: 0.28)
          : colorScheme.surfaceContainerLowest,
      child: InkWell(
        onTap: () => onDateSelected(date),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 24.0,
                    height: 24.0,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colorScheme.primary
                          : (isToday
                                ? colorScheme.primaryContainer
                                : Colors.transparent),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${date.day}',
                      style: AppTextStyle.bold12.copyWith(
                        color: isSelected
                            ? colorScheme.onPrimary
                            : (isToday
                                  ? colorScheme.primary
                                  : colorScheme.onSurface),
                      ),
                    ),
                  ),
                  if (dotColors.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: dotColors.asMap().entries.map((entry) {
                        return Container(
                          width: 6.0,
                          height: 6.0,
                          margin: EdgeInsets.only(
                            right: entry.key == dotColors.length - 1 ? 0.0 : 2.0,
                          ),
                          decoration: BoxDecoration(
                            color: entry.value,
                            shape: BoxShape.circle,
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
              const SizedBox(height: 6.0),
              ...dayEvents.take(2).map((ev) {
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
                  padding: const EdgeInsets.only(bottom: 4.0),
                  child: InkWell(
                    onTap: onEventTap != null ? () => onEventTap!(ev) : null,
                    borderRadius: BorderRadius.circular(6.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6.0,
                        vertical: 3.0,
                      ),
                      decoration: BoxDecoration(
                        color: pillBg,
                        borderRadius: BorderRadius.circular(6.0),
                        border: Border.all(color: pillBorder),
                      ),
                      child: Text(
                        startTime.isNotEmpty
                            ? '$startTime ${ev.title}'
                            : ev.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bold12.copyWith(
                          fontSize: 10.5,
                          color: pillFg,
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (dayEvents.length > 2)
                Text(
                  l10n.scheduleMoreEventsCount(dayEvents.length - 2),
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 10.0,
                    color: colorScheme.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
