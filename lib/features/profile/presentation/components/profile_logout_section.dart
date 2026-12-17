import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ProfileLogoutSection extends StatefulWidget {
  final bool isSigningOut;
  final String versionLabel;
  final VoidCallback onConfirmSignOut;

  const ProfileLogoutSection({
    super.key,
    required this.isSigningOut,
    required this.versionLabel,
    required this.onConfirmSignOut,
  });

  @override
  State<ProfileLogoutSection> createState() => _ProfileLogoutSectionState();
}

class _ProfileLogoutSectionState extends State<ProfileLogoutSection> {
  bool _showConfirmation = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_showConfirmation)
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: colorScheme.errorContainer.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(14.0),
              border: Border.all(
                color: colorScheme.error.withValues(alpha: 0.25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.profileLogoutConfirmTitle,
                  style: AppTextStyle.bold14.copyWith(
                    color: colorScheme.onErrorContainer,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  l10n.profileLogoutConfirmMessage,
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.onErrorContainer.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 12.0),
                Row(
                  children: [
                    SizedBox(
                      height: 40.0,
                      child: OutlinedButton(
                        onPressed: widget.isSigningOut
                            ? null
                            : () => setState(() => _showConfirmation = false),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: colorScheme.surfaceContainerLowest,
                          foregroundColor: colorScheme.onSurface,
                          side: BorderSide(color: colorScheme.outlineVariant),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        child: Text(
                          l10n.profileCancelAction,
                          style: AppTextStyle.bold12,
                        ),
                      ),
                    ).expanded(),
                    const SizedBox(width: 8.0),
                    SizedBox(
                      height: 40.0,
                      child: FilledButton(
                        onPressed: widget.isSigningOut
                            ? null
                            : widget.onConfirmSignOut,
                        style: FilledButton.styleFrom(
                          backgroundColor: colorScheme.error,
                          foregroundColor: colorScheme.onError,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        child: widget.isSigningOut
                            ? SizedBox(
                                width: 16.0,
                                height: 16.0,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.0,
                                  color: colorScheme.onError,
                                ),
                              )
                            : Text(
                                l10n.profileLogoutConfirmAction,
                                style: AppTextStyle.bold12,
                              ),
                      ),
                    ).expanded(),
                  ],
                ),
              ],
            ),
          )
        else
          SizedBox(
            height: 48.0,
            child: OutlinedButton.icon(
              onPressed: widget.isSigningOut
                  ? null
                  : () => setState(() => _showConfirmation = true),
              style: OutlinedButton.styleFrom(
                backgroundColor: colorScheme.surfaceContainerLowest,
                foregroundColor: colorScheme.error,
                side: BorderSide(
                  color: colorScheme.error.withValues(alpha: 0.35),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.0),
                ),
              ),
              icon: const Icon(Icons.logout, size: 20.0),
              label: Text(
                l10n.profileLogoutAction,
                style: AppTextStyle.bold14,
              ),
            ),
          ),
        const SizedBox(height: 16.0),
        Text(
          l10n.profileVersionFooter(widget.versionLabel),
          textAlign: TextAlign.center,
          style: AppTextStyle.normal12.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
