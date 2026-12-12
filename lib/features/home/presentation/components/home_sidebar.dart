import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/presentation/components/home_nav_destination.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class HomeSidebar extends StatelessWidget {
  final List<HomeNavDestination> destinations;
  final HomeTab selectedTab;
  final ValueChanged<HomeTab> onTabSelected;

  const HomeSidebar({
    super.key,
    required this.destinations,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Container(
      width: 256.0,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          right: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Brand Header
            Row(
              children: [
                Container(
                  width: 36.0,
                  height: 36.0,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Icon(
                    Icons.school,
                    color: theme.colorScheme.primary,
                    size: 20.0,
                  ),
                ),
                const SizedBox(width: 12.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.appTitle,
                      style: AppTextStyle.bold16.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      l10n.homeBrandSubtitle,
                      style: AppTextStyle.normal12.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ).expanded(),
              ],
            ).withPadding(const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 24.0)),

            // Navigation Items
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: destinations.map((item) {
                final isSelected = item.tab == selectedTab;
                final activeColor = theme.colorScheme.primary;
                final inactiveColor = theme.colorScheme.outline;

                return Material(
                  color: isSelected
                      ? theme.colorScheme.primaryContainer.withValues(
                          alpha: 0.65,
                        )
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12.0),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12.0),
                    onTap: () => onTabSelected(item.tab),
                    child: Row(
                      children: [
                        Icon(
                          isSelected ? item.selectedIcon : item.icon,
                          size: 22.0,
                          color: isSelected ? activeColor : inactiveColor,
                        ),
                        const SizedBox(width: 14.0),
                        Text(
                          item.label,
                          style:
                              (isSelected
                                      ? AppTextStyle.bold14
                                      : AppTextStyle.normal14)
                                  .copyWith(
                                    color: isSelected
                                        ? activeColor
                                        : theme.colorScheme.onSurface,
                                  ),
                        ).expanded(),
                      ],
                    ).withPadding(
                      const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                    ),
                  ),
                ).withPadding(const EdgeInsets.only(bottom: 4.0));
              }).toList(),
            ).withPadding(const EdgeInsets.symmetric(horizontal: 12.0)).expanded(),
          ],
        ),
      ),
    );
  }
}
