import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisciplineEmptyState extends StatelessWidget {
  final VoidCallback? onAddDiscipline;
  final VoidCallback? onImportPortal;

  const DisciplineEmptyState({
    super.key,
    this.onAddDiscipline,
    this.onImportPortal,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        Card(
          elevation: 0.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
            side: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 68.0,
                      height: 68.0,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Icon(
                        Icons.menu_book,
                        size: 34.0,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 22.0,
                        height: 22.0,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.auto_stories,
                          size: 13.0,
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18.0),
                Text(
                  l10n.disciplinesEmptyTitle,
                  style: AppTextStyle.bold18.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8.0),
                Text(
                  l10n.disciplinesEmptySubtitle,
                  style: AppTextStyle.normal14.copyWith(
                    color: theme.colorScheme.outline,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24.0),
                SizedBox(
                  width: double.infinity,
                  height: 44.0,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: onImportPortal,
                    icon: const Icon(Icons.cloud_download, size: 20.0),
                    label: Text(
                      l10n.disciplinesEmptyImportAction,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  width: double.infinity,
                  height: 44.0,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    onPressed: onAddDiscipline,
                    icon: Icon(
                      Icons.add,
                      size: 20.0,
                      color: theme.colorScheme.primary,
                    ),
                    label: Text(
                      l10n.disciplinesEmptyAddAction,
                      style: AppTextStyle.bold14.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16.0),
        Container(
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(14.0),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36.0,
                height: 36.0,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Icon(
                  Icons.cloud_sync_outlined,
                  size: 20.0,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.disciplinesEmptySyncTitle,
                    style: AppTextStyle.bold12.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    l10n.disciplinesEmptySyncSubtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ).expanded(),
              Icon(
                Icons.chevron_right,
                size: 20.0,
                color: theme.colorScheme.outline,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
