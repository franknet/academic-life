import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class HomePlaceholderView extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? action;

  const HomePlaceholderView({
    super.key,
    required this.icon,
    required this.title,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(title, style: AppTextStyle.bold20),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72.0,
            height: 72.0,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 36.0, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 16.0),
          Text(title, style: AppTextStyle.bold18),
          const SizedBox(height: 8.0),
          Text(
            l10n.homePlaceholderSubtitle,
            style: AppTextStyle.normal14.copyWith(
              color: theme.colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[
            const SizedBox(height: 20.0),
            action!,
          ],
        ],
      ).withPadding(const EdgeInsets.all(24.0)).centered(),
    );
  }
}
