import 'package:flutter/material.dart';

class DisciplineColorSelector extends StatelessWidget {
  final String selectedColor;
  final ValueChanged<String> onColorSelected;

  const DisciplineColorSelector({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  static const Map<String, Color> colorOptions = {
    'indigo': Color(0xFF4F46E5),
    'sky': Color(0xFF0284C7),
    'emerald': Color(0xFF059669),
    'amber': Color(0xFFD97706),
    'rose': Color(0xFFE11D48),
    'dark': Color(0xFF334155),
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: colorOptions.entries.map((entry) {
          final isSelected = entry.key == selectedColor;
          return Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: GestureDetector(
              onTap: () => onColorSelected(entry.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 38.0,
                height: 38.0,
                decoration: BoxDecoration(
                  color: entry.value,
                  shape: BoxShape.circle,
                  border: isSelected
                      ? Border.all(
                          color: Theme.of(context).colorScheme.surface,
                          width: 3.0,
                        )
                      : null,
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: entry.value.withValues(alpha: 0.5),
                            blurRadius: 8.0,
                            spreadRadius: 2.0,
                          ),
                        ]
                      : null,
                ),
                child: isSelected
                    ? const Icon(Icons.check, color: Colors.white, size: 18.0)
                    : null,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
