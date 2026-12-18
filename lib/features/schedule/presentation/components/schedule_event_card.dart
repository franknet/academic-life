import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/core/utils/server_color_parser.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_date_formatter.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ScheduleEventCard extends StatelessWidget {
  final ScheduleEventEntity event;
  final VoidCallback? onTap;
  final bool showDateAsSecondaryTime;
  final bool compact;

  const ScheduleEventCard({
    super.key,
    required this.event,
    this.onTap,
    this.showDateAsSecondaryTime = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final startText =
        (event.formattedStartTime != null &&
            event.formattedStartTime!.isNotEmpty)
        ? event.formattedStartTime!
        : ScheduleDateFormatter.formatTime(
            event.startAt,
            parsed: event.parsedStartDate,
          );

    final String secondaryTime;
    if (showDateAsSecondaryTime) {
      if (event.formattedDateLabel != null &&
          event.formattedDateLabel!.isNotEmpty) {
        secondaryTime = event.formattedDateLabel!;
      } else if (event.parsedStartDate != null) {
        secondaryTime = ScheduleDateFormatter.formatShortDayMonth(
          l10n,
          event.parsedStartDate!,
        );
      } else {
        secondaryTime = '';
      }
    } else {
      secondaryTime =
          (event.formattedEndTime != null &&
              event.formattedEndTime!.isNotEmpty)
          ? event.formattedEndTime!
          : ScheduleDateFormatter.formatTime(
              event.endAt,
              parsed: event.parsedEndDate,
            );
    }

    final badgeLabel =
        (event.categoryLabel != null && event.categoryLabel!.isNotEmpty)
        ? event.categoryLabel!
        : (event.category ?? '');
    final dotColor =
        parseServerHexColor(event.dotColorHex) ?? colorScheme.primary;
    final badgeBg =
        parseServerHexColor(event.badgeBackgroundHex) ??
        colorScheme.surfaceContainer;
    final badgeFg =
        parseServerHexColor(event.badgeColorHex) ?? colorScheme.onSurface;
    final badgeBorder =
        parseServerHexColor(event.badgeBorderHex) ??
        colorScheme.outlineVariant.withValues(alpha: 0.6);

    final subtitleText =
        (event.subtitle != null && event.subtitle!.isNotEmpty)
        ? event.subtitle!
        : (event.description ?? '');

    if (compact) {
      return Material(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.0),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.55),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (badgeLabel.isNotEmpty)
                      _buildCategoryBadge(
                        badgeLabel,
                        dotColor: dotColor,
                        bgColor: badgeBg,
                        fgColor: badgeFg,
                        borderColor: badgeBorder,
                      )
                    else
                      const SizedBox.shrink(),
                    if (startText.isNotEmpty)
                      Text(
                        startText,
                        style: AppTextStyle.bold12.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Text(
                  event.title,
                  style: AppTextStyle.bold14.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                if (subtitleText.isNotEmpty) ...[
                  const SizedBox(height: 3.0),
                  Text(
                    subtitleText,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Material(
      color: colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(14.0),
      elevation: 0.5,
      child: InkWell(
        borderRadius: BorderRadius.circular(14.0),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.0),
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56.0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 6.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      startText.isNotEmpty ? startText : '--:--',
                      style: AppTextStyle.bold12.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    if (secondaryTime.isNotEmpty) ...[
                      const SizedBox(height: 2.0),
                      Text(
                        secondaryTime,
                        style: AppTextStyle.normal12.copyWith(
                          fontSize: 10.0,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (badgeLabel.isNotEmpty) ...[
                    _buildCategoryBadge(
                      badgeLabel,
                      dotColor: dotColor,
                      bgColor: badgeBg,
                      fgColor: badgeFg,
                      borderColor: badgeBorder,
                    ),
                    const SizedBox(height: 6.0),
                  ],
                  Text(
                    event.title,
                    style: AppTextStyle.bold14.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (subtitleText.isNotEmpty) ...[
                    const SizedBox(height: 3.0),
                    Text(
                      subtitleText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.normal12.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ).expanded(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryBadge(
    String label, {
    required Color dotColor,
    required Color bgColor,
    required Color fgColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3.0),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999.0),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.0,
            height: 6.0,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5.0),
          Text(
            label,
            style: AppTextStyle.bold12.copyWith(
              fontSize: 10.5,
              color: fgColor,
            ),
          ),
        ],
      ),
    );
  }
}
