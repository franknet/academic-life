import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/bloc/schedule/schedule_event.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_date_formatter.dart';
import 'package:academic_life/features/schedule/presentation/components/schedule_view_switcher.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class SchedulePeriodBar extends StatelessWidget {
  final ScheduleViewMode viewMode;
  final DateTime selectedDate;
  final DateTime focusedMonth;
  final ValueChanged<ScheduleNavigationDirection> onNavigate;
  final ValueChanged<ScheduleViewMode> onViewModeChanged;
  final bool isTablet;

  const SchedulePeriodBar({
    super.key,
    required this.viewMode,
    required this.selectedDate,
    required this.focusedMonth,
    required this.onNavigate,
    required this.onViewModeChanged,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final periodTitle = ScheduleDateFormatter.formatPeriodHeading(
      l10n,
      viewMode: viewMode,
      selectedDate: selectedDate,
      focusedMonth: focusedMonth,
    );

    if (isTablet) {
      return Wrap(
        spacing: 12.0,
        runSpacing: 10.0,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _navIconButton(
                context,
                icon: Icons.chevron_left,
                onPressed: () => onNavigate(ScheduleNavigationDirection.previous),
              ),
              const SizedBox(width: 6.0),
              _navIconButton(
                context,
                icon: Icons.chevron_right,
                onPressed: () => onNavigate(ScheduleNavigationDirection.next),
              ),
              const SizedBox(width: 12.0),
              Text(
                periodTitle,
                style: AppTextStyle.bold18.copyWith(color: colorScheme.onSurface),
              ),
              const SizedBox(width: 12.0),
              _todayButton(context, l10n),
            ],
          ),
          ScheduleViewSwitcher(
            selectedMode: viewMode,
            onModeChanged: onViewModeChanged,
            isTablet: true,
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            periodTitle,
            style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _todayButton(context, l10n),
            const SizedBox(width: 8.0),
            _navIconButton(
              context,
              icon: Icons.chevron_left,
              onPressed: () => onNavigate(ScheduleNavigationDirection.previous),
            ),
            const SizedBox(width: 6.0),
            _navIconButton(
              context,
              icon: Icons.chevron_right,
              onPressed: () => onNavigate(ScheduleNavigationDirection.next),
            ),
          ],
        ),
      ],
    );
  }

  Widget _todayButton(BuildContext context, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 34),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.7),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
      onPressed: () => onNavigate(ScheduleNavigationDirection.today),
      child: Text(
        l10n.scheduleTodayAction,
        style: AppTextStyle.bold12.copyWith(color: colorScheme.primary),
      ),
    );
  }

  Widget _navIconButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 34.0,
      height: 34.0,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.7),
        ),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        iconSize: 18.0,
        color: colorScheme.onSurface,
        icon: Icon(icon),
        onPressed: onPressed,
      ),
    );
  }
}
