import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/presentation/components/home_nav_destination.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class HomeNavigationRail extends StatelessWidget {
  final List<HomeNavDestination> destinations;
  final HomeTab selectedTab;
  final ValueChanged<HomeTab> onTabSelected;

  const HomeNavigationRail({
    super.key,
    required this.destinations,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedIndex = destinations.indexWhere((d) => d.tab == selectedTab);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          right: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: NavigationRail(
        backgroundColor: theme.colorScheme.surface,
        selectedIndex: selectedIndex >= 0 ? selectedIndex : 0,
        onDestinationSelected: (index) => onTabSelected(destinations[index].tab),
        labelType: NavigationRailLabelType.all,
        indicatorColor: theme.colorScheme.primaryContainer,
        selectedIconTheme: IconThemeData(color: theme.colorScheme.primary),
        unselectedIconTheme: IconThemeData(color: theme.colorScheme.outline),
        selectedLabelTextStyle: AppTextStyle.bold12.copyWith(
          color: theme.colorScheme.primary,
        ),
        unselectedLabelTextStyle: AppTextStyle.normal12.copyWith(
          color: theme.colorScheme.outline,
        ),
        leading: Padding(
          padding: const EdgeInsets.only(top: 12.0, bottom: 16.0),
          child: Container(
            width: 40.0,
            height: 40.0,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Icon(
              Icons.school,
              color: theme.colorScheme.primary,
              size: 22.0,
            ),
          ),
        ),
        destinations: destinations
            .map(
              (item) => NavigationRailDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: Text(item.label),
              ),
            )
            .toList(),
      ),
    );
  }
}
