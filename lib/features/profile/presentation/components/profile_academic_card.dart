import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';

class ProfileAcademicCard extends StatelessWidget {
  final ProfileEntity profile;
  final bool isTablet;

  const ProfileAcademicCard({
    super.key,
    required this.profile,
    required this.isTablet,
  });

  String _valueOrFallback(String? value, AppLocalizations l10n) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return l10n.profileNotInformed;
    return trimmed;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: EdgeInsets.all(isTablet ? 24.0 : 16.0),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: isTablet ? 40.0 : 36.0,
                height: isTablet ? 40.0 : 36.0,
                decoration: BoxDecoration(
                  color: colorScheme.primaryFixed.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Icon(
                  Icons.school,
                  size: isTablet ? 22.0 : 20.0,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileAcademicDataTitle,
                    style: (isTablet ? AppTextStyle.bold18 : AppTextStyle.bold14)
                        .copyWith(color: colorScheme.onSurface),
                  ),
                  Text(
                    isTablet
                        ? l10n.profileAcademicDataTabletSubtitle
                        : l10n.profileAcademicDataSubtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ).expanded(),
            ],
          ),
          const SizedBox(height: 16.0),
          if (isTablet)
            _buildTabletGrid(context, colorScheme, l10n)
          else
            _buildMobileList(context, colorScheme, l10n),
        ],
      ),
    );
  }

  Widget _buildMobileList(
    BuildContext context,
    ColorScheme colorScheme,
    AppLocalizations l10n,
  ) {
    return Column(
      children: [
        _MobileAcademicRow(
          label: l10n.profileInstitutionLabel,
          value: _valueOrFallback(profile.institution, l10n),
          boldValue: true,
        ),
        _divider(colorScheme),
        _MobileAcademicRow(
          label: l10n.profileCampusLabel,
          value: _valueOrFallback(profile.campus, l10n),
        ),
        _divider(colorScheme),
        _MobileAcademicRow(
          label: l10n.profileCourseLabel,
          value: _valueOrFallback(profile.course, l10n),
          boldValue: true,
        ),
        _divider(colorScheme),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.profileCurrentSemesterLabel,
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 12.0),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 4.0,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(9999.0),
                  ),
                  child: Text(
                    _valueOrFallback(profile.currentSemester, l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.bold12.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        _divider(colorScheme),
        _MobileAcademicRow(
          label: l10n.profileShiftModalityLabel,
          value: _valueOrFallback(profile.shiftModality, l10n),
        ),
        _divider(colorScheme),
        _MobileAcademicRow(
          label: l10n.profileExpectedGraduationLabel,
          value: _valueOrFallback(profile.expectedGraduation, l10n),
          isLast: true,
        ),
      ],
    );
  }

  Widget _buildTabletGrid(
    BuildContext context,
    ColorScheme colorScheme,
    AppLocalizations l10n,
  ) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TabletAcademicTile(
                label: l10n.profileInstitutionFullLabel,
                value: _valueOrFallback(profile.institution, l10n),
                subtitle: _valueOrFallback(profile.campus, l10n),
              ).expanded(),
              const SizedBox(width: 14.0),
              _TabletAcademicTile(
                label: l10n.profileCourseLabel,
                value: _valueOrFallback(profile.course, l10n),
                subtitle: profile.registrationNumber?.trim().isNotEmpty == true
                    ? l10n.profileRaBadge(profile.registrationNumber!.trim())
                    : l10n.profileNotInformed,
              ).expanded(),
            ],
          ),
        ),
        const SizedBox(height: 14.0),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TabletAcademicTile(
                label: l10n.profileCurrentSemesterLabel,
                value: _valueOrFallback(profile.currentSemester, l10n),
                subtitle: l10n.profileActiveEnrollment,
                highlightValue: true,
                highlightSubtitle: true,
              ).expanded(),
              const SizedBox(width: 14.0),
              _TabletAcademicTile(
                label: l10n.profileShiftModalityLabel,
                value: _valueOrFallback(profile.shiftModality, l10n),
                subtitle:
                    '${l10n.profileExpectedGraduationLabel}: ${_valueOrFallback(profile.expectedGraduation, l10n)}',
              ).expanded(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider(ColorScheme colorScheme) {
    return Divider(
      height: 1.0,
      color: colorScheme.outlineVariant.withValues(alpha: 0.45),
    );
  }
}

class _MobileAcademicRow extends StatelessWidget {
  final String label;
  final String value;
  final bool boldValue;
  final bool isLast;

  const _MobileAcademicRow({
    required this.label,
    required this.value,
    this.boldValue = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(top: 10.0, bottom: isLast ? 0.0 : 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 16.0),
          Text(
            value,
            textAlign: TextAlign.right,
            style: (boldValue ? AppTextStyle.bold14 : AppTextStyle.normal14)
                .copyWith(color: colorScheme.onSurface),
          ).expanded(),
        ],
      ),
    );
  }
}

class _TabletAcademicTile extends StatelessWidget {
  final String label;
  final String value;
  final String subtitle;
  final bool highlightValue;
  final bool highlightSubtitle;

  const _TabletAcademicTile({
    required this.label,
    required this.value,
    required this.subtitle,
    this.highlightValue = false,
    this.highlightSubtitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4.0),
          Text(
            value,
            style: AppTextStyle.bold14.copyWith(
              color: highlightValue
                  ? colorScheme.primary
                  : colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2.0),
          Text(
            subtitle,
            style: AppTextStyle.normal12.copyWith(
              color: highlightSubtitle
                  ? colorScheme.tertiary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
