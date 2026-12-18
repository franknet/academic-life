import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ScheduleEmptyState extends StatelessWidget {
  final VoidCallback onAddEvent;
  final VoidCallback onImport;

  const ScheduleEmptyState({
    super.key,
    required this.onAddEvent,
    required this.onImport,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 28.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52.0,
            height: 52.0,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(14.0),
            ),
            child: Icon(
              Icons.event_busy,
              size: 28.0,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14.0),
          Text(
            l10n.scheduleEmptyTitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 6.0),
          Text(
            l10n.scheduleEmptySubtitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onPressed: onAddEvent,
                icon: const Icon(Icons.add, size: 18.0),
                label: Text(
                  l10n.scheduleEmptyNewEventAction,
                  style: AppTextStyle.bold12,
                ),
              ),
              const SizedBox(width: 10.0),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                onPressed: onImport,
                icon: const Icon(Icons.upload, size: 18.0),
                label: Text(
                  l10n.scheduleImportAction,
                  style: AppTextStyle.bold12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ScheduleDayEmptyCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const ScheduleDayEmptyCard({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(
              Icons.event_available,
              size: 22.0,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.bold14.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 4.0),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ).centered(),
    );
  }
}
