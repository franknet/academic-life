import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class DisiciplinesInsightItem extends StatelessWidget {
  const DisiciplinesInsightItem({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyle.normal12),
          const SizedBox(height: 8.0),
          Text(value, style: AppTextStyle.bold24),
        ],
      ).withPadding(const EdgeInsets.all(8.0)),
    );
  }
}
