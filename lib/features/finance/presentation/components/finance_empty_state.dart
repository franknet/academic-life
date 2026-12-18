import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class FinanceEmptyState extends StatelessWidget {
  final bool isTablet;
  final VoidCallback onImportPortal;
  final VoidCallback onAddPayment;

  const FinanceEmptyState({
    super.key,
    required this.isTablet,
    required this.onImportPortal,
    required this.onAddPayment,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: EdgeInsets.all(isTablet ? 40.0 : 24.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: isTablet ? 80.0 : 68.0,
            height: isTablet ? 80.0 : 68.0,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: isTablet ? 80.0 : 68.0,
                  height: isTablet ? 80.0 : 68.0,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Icon(
                    Icons.account_balance_wallet,
                    size: isTablet ? 38.0 : 32.0,
                    color: colorScheme.primary,
                  ),
                ),
                Positioned(
                  right: -4.0,
                  bottom: -4.0,
                  child: Container(
                    width: isTablet ? 28.0 : 24.0,
                    height: isTablet ? 28.0 : 24.0,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.receipt_long,
                      size: isTablet ? 15.0 : 13.0,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18.0),
          Text(
            l10n.financeEmptyTitle,
            textAlign: TextAlign.center,
            style: (isTablet ? AppTextStyle.bold22 : AppTextStyle.bold18)
                .copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 8.0),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isTablet ? 460.0 : 300.0),
            child: Text(
              l10n.financeEmptyDescription,
              textAlign: TextAlign.center,
              style: AppTextStyle.normal14.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 24.0),
          if (isTablet)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 44.0,
                  child: FilledButton.icon(
                    onPressed: onImportPortal,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    icon: const Icon(Icons.cloud_download, size: 18.0),
                    label: Text(
                      l10n.financeEmptyImportCta,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ),
                const SizedBox(width: 12.0),
                SizedBox(
                  height: 44.0,
                  child: FilledButton.tonalIcon(
                    onPressed: onAddPayment,
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.surfaceContainerLow,
                      foregroundColor: colorScheme.onSurface,
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    icon: Icon(Icons.add, size: 18.0, color: colorScheme.primary),
                    label: Text(
                      l10n.financeEmptyAddCta,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 44.0,
                  child: FilledButton.icon(
                    onPressed: onImportPortal,
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    icon: const Icon(Icons.cloud_download, size: 18.0),
                    label: Text(
                      l10n.financeEmptyImportCta,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  height: 44.0,
                  child: FilledButton.tonalIcon(
                    onPressed: onAddPayment,
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.surfaceContainerLow,
                      foregroundColor: colorScheme.onSurface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    icon: Icon(Icons.add, size: 18.0, color: colorScheme.primary),
                    label: Text(
                      l10n.financeEmptyAddCta,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ).centered(),
    );
  }
}
