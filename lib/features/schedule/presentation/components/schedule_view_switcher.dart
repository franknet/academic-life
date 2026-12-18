import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ScheduleViewSwitcher extends StatelessWidget {
  final ScheduleViewMode selectedMode;
  final ValueChanged<ScheduleViewMode> onModeChanged;
  final bool isTablet;

  const ScheduleViewSwitcher({
    super.key,
    required this.selectedMode,
    required this.onModeChanged,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final options = [
      (ScheduleViewMode.month, l10n.scheduleViewMonth),
      (ScheduleViewMode.week, l10n.scheduleViewWeek),
      (ScheduleViewMode.day, l10n.scheduleViewDay),
    ];

    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Row(
        mainAxisSize: isTablet ? MainAxisSize.min : MainAxisSize.max,
        children: options.map((item) {
          final mode = item.$1;
          final label = item.$2;
          final isSelected = selectedMode == mode;

          final button = Material(
            color: isSelected
                ? colorScheme.surfaceContainerLowest
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8.0),
            elevation: isSelected ? 0.5 : 0.0,
            child: InkWell(
              borderRadius: BorderRadius.circular(8.0),
              onTap: () => onModeChanged(mode),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 16.0 : 8.0,
                  vertical: 8.0,
                ),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: (isSelected ? AppTextStyle.bold12 : AppTextStyle.normal12)
                      .copyWith(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
            ),
          );

          return isTablet ? button : button.expanded();
        }).toList(),
      ),
    );
  }
}
