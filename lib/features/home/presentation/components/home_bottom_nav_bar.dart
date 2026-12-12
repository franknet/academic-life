import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/home/domain/entities/home_tab.dart';
import 'package:academic_life/features/home/presentation/components/home_nav_destination.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class HomeBottomNavBar extends StatelessWidget {
  final List<HomeNavDestination> destinations;
  final HomeTab selectedTab;
  final ValueChanged<HomeTab> onTabSelected;

  const HomeBottomNavBar({
    super.key,
    required this.destinations,
    required this.selectedTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64.0,
          child: Row(
            children: destinations.map((item) {
              final isSelected = item.tab == selectedTab;
              final color = isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline;

              return InkWell(
                onTap: () => onTabSelected(item.tab),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: isSelected ? 32.0 : 0.0,
                      height: 2.0,
                      margin: const EdgeInsets.only(bottom: 6.0),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(2.0),
                      ),
                    ),
                    Icon(
                      isSelected ? item.selectedIcon : item.icon,
                      size: 22.0,
                      color: color,
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          (isSelected
                                  ? AppTextStyle.bold12
                                  : AppTextStyle.normal12)
                              .copyWith(color: color),
                    ),
                  ],
                ),
              ).expanded();
            }).toList(),
          ),
        ),
      ),
    );
  }
}
