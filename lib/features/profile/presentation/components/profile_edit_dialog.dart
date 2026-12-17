import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_event.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_state.dart';
import 'package:academic_life/features/profile/presentation/components/profile_avatar.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileEditDialog extends StatefulWidget {
  final ProfileEntity initialProfile;
  final bool isTablet;
  final VoidCallback onChangePhotoTap;

  const ProfileEditDialog({
    super.key,
    required this.initialProfile,
    required this.isTablet,
    required this.onChangePhotoTap,
  });

  static Future<void> show(
    BuildContext context, {
    required ProfileEntity profile,
    required bool isTablet,
    required VoidCallback onChangePhotoTap,
  }) {
    final bloc = context.read<ProfileBloc>();

    if (isTablet) {
      return showDialog<void>(
        context: context,
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: ProfileEditDialog(
            initialProfile: profile,
            isTablet: true,
            onChangePhotoTap: onChangePhotoTap,
          ),
        ),
      );
    }

    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: ProfileEditDialog(
            initialProfile: profile,
            isTablet: false,
            onChangePhotoTap: onChangePhotoTap,
          ),
        ),
      ),
    );
  }

  @override
  State<ProfileEditDialog> createState() => _ProfileEditDialogState();
}

class _ProfileEditDialogState extends State<ProfileEditDialog> {
  static const List<String> _semesterOptions = [
    '1º Semestre',
    '2º Semestre',
    '3º Semestre',
    '4º Semestre',
    '5º Semestre',
    '6º Semestre',
    '7º Semestre',
    '8º Semestre',
    '9º Semestre',
    '10º Semestre',
  ];

  static const List<String> _shiftOptions = [
    'Integral • Presencial',
    'Matutino • Presencial',
    'Vespertino • Presencial',
    'Noturno • Presencial',
    'EAD • Híbrido',
  ];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _institutionController;
  late final TextEditingController _campusController;
  late final TextEditingController _courseController;
  late final TextEditingController _raController;
  late final TextEditingController _graduationController;

  String? _selectedSemester;
  String? _selectedShift;

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    _nameController = TextEditingController(text: p.name);
    _emailController = TextEditingController(text: p.email);
    _institutionController = TextEditingController(text: p.institution ?? '');
    _campusController = TextEditingController(text: p.campus ?? '');
    _courseController = TextEditingController(text: p.course ?? '');
    _raController = TextEditingController(text: p.registrationNumber ?? '');
    _graduationController = TextEditingController(
      text: p.expectedGraduation ?? '',
    );

    _selectedSemester = p.currentSemester;
    _selectedShift = p.shiftModality;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _institutionController.dispose();
    _campusController.dispose();
    _courseController.dispose();
    _raController.dispose();
    _graduationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isTablet) {
      return Dialog(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640.0, maxHeight: 720.0),
          child: _buildTabletContent(context),
        ),
      );
    }

    return _buildMobileContent(context);
  }

  Widget _buildMobileContent(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        backgroundColor: colorScheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: l10n.profileCloseAction,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.profileEditTitle,
              style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
            ),
            Text(
              l10n.profileEditSubtitle,
              style: AppTextStyle.normal12.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: _buildForm(context, isTablet: false),
          ).expanded(),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              border: Border(
                top: BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  height: 48.0,
                  child: FilledButton.tonal(
                    onPressed: () => Navigator.of(context).pop(),
                    style: FilledButton.styleFrom(
                      backgroundColor: colorScheme.surfaceContainer,
                      foregroundColor: colorScheme.onSurface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    child: Text(
                      l10n.profileCancelAction,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ).expanded(),
                const SizedBox(width: 10.0),
                SizedBox(
                  height: 48.0,
                  child: FilledButton.icon(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    icon: const Icon(Icons.check, size: 18.0),
                    label: Text(
                      l10n.profileSaveAction,
                      style: AppTextStyle.bold14,
                    ),
                  ),
                ).expanded(),
              ],
            ).safeArea(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletContent(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 20.0, 16.0, 16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileEditTitle,
                    style: AppTextStyle.bold20.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    l10n.profileEditSubtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ).expanded(),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: l10n.profileCloseAction,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ),
        Divider(
          height: 1.0,
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: _buildForm(context, isTablet: true),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow.withValues(alpha: 0.45),
            border: Border(
              top: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.5),
              ),
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                height: 44.0,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: colorScheme.surfaceContainerLowest,
                    foregroundColor: colorScheme.onSurface,
                    side: BorderSide(color: colorScheme.outlineVariant),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  child: Text(
                    l10n.profileCancelAction,
                    style: AppTextStyle.bold14,
                  ),
                ),
              ).expanded(),
              const SizedBox(width: 12.0),
              SizedBox(
                height: 44.0,
                child: FilledButton.icon(
                  onPressed: _submit,
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  icon: const Icon(Icons.check, size: 18.0),
                  label: Text(
                    l10n.profileSaveChangesAction,
                    style: AppTextStyle.bold14,
                  ),
                ),
              ).expanded(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildForm(BuildContext context, {required bool isTablet}) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final semesterItems = {
      ..._semesterOptions,
      if (_selectedSemester != null && _selectedSemester!.isNotEmpty)
        _selectedSemester!,
    }.toList();

    final shiftItems = {
      ..._shiftOptions,
      if (_selectedShift != null && _selectedShift!.isNotEmpty)
        _selectedShift!,
    }.toList();

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Photo Row synced with ProfileBloc
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              final current = state.profile ?? widget.initialProfile;
              final isUpdatingPhoto =
                  state.status == ProfilePageStatus.updatingPhoto;

              return Container(
                padding: EdgeInsets.all(isTablet ? 16.0 : 12.0),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  children: [
                    ProfileAvatar(
                      name: current.name,
                      initials: current.initials,
                      photoBase64: current.photoBase64,
                      avatarUrl: current.avatarUrl,
                      size: isTablet ? 64.0 : 56.0,
                      isLoading: isUpdatingPhoto,
                    ),
                    const SizedBox(width: 14.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.profilePhotoSectionTitle,
                          style: AppTextStyle.bold14.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          l10n.profilePhotoHint,
                          style: AppTextStyle.normal12.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ).expanded(),
                    const SizedBox(width: 8.0),
                    OutlinedButton.icon(
                      onPressed: isUpdatingPhoto
                          ? null
                          : widget.onChangePhotoTap,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: colorScheme.surfaceContainerLowest,
                        foregroundColor: colorScheme.primary,
                        side: BorderSide(color: colorScheme.outlineVariant),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
                          vertical: 8.0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      icon: const Icon(Icons.photo_camera, size: 16.0),
                      label: Text(
                        isTablet
                            ? l10n.profilePhotoChangeFullAction
                            : l10n.profilePhotoChangeAction,
                        style: AppTextStyle.bold12,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 16.0),
          if (isTablet)
            _buildTwoColumnFields(
              context,
              l10n,
              semesterItems: semesterItems,
              shiftItems: shiftItems,
            )
          else
            _buildSingleColumnFields(
              context,
              l10n,
              semesterItems: semesterItems,
              shiftItems: shiftItems,
            ),
        ],
      ),
    );
  }

  Widget _buildSingleColumnFields(
    BuildContext context,
    AppLocalizations l10n, {
    required List<String> semesterItems,
    required List<String> shiftItems,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTextField(
          context,
          controller: _nameController,
          label: l10n.profileFullNameLabel,
          icon: Icons.person_outline,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.profileErrorEmptyName;
            }
            return null;
          },
        ),
        const SizedBox(height: 14.0),
        _buildTextField(
          context,
          controller: _emailController,
          label: l10n.profileInstitutionalEmailLabel,
          icon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
          readOnly: true,
        ),
        const SizedBox(height: 14.0),
        _buildTextField(
          context,
          controller: _institutionController,
          label: l10n.profileInstitutionFullLabel,
          icon: Icons.account_balance_outlined,
        ),
        const SizedBox(height: 14.0),
        _buildTextField(
          context,
          controller: _campusController,
          label: l10n.profileCampusLabel,
          icon: Icons.location_on_outlined,
        ),
        const SizedBox(height: 14.0),
        _buildTextField(
          context,
          controller: _courseController,
          label: l10n.profileCourseLabel,
          icon: Icons.school_outlined,
        ),
        const SizedBox(height: 14.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDropdownField(
              context,
              label: l10n.profileCurrentSemesterLabel,
              value: _selectedSemester,
              items: semesterItems,
              onChanged: (val) => setState(() => _selectedSemester = val),
            ).expanded(),
            const SizedBox(width: 10.0),
            _buildTextField(
              context,
              controller: _raController,
              label: l10n.profileRaFieldLabel,
              icon: Icons.badge_outlined,
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        _buildDropdownField(
          context,
          label: l10n.profileShiftModalityLabel,
          value: _selectedShift,
          items: shiftItems,
          onChanged: (val) => setState(() => _selectedShift = val),
        ),
        const SizedBox(height: 14.0),
        _buildTextField(
          context,
          controller: _graduationController,
          label: l10n.profileExpectedGraduationLabel,
          icon: Icons.event_outlined,
        ),
      ],
    );
  }

  Widget _buildTwoColumnFields(
    BuildContext context,
    AppLocalizations l10n, {
    required List<String> semesterItems,
    required List<String> shiftItems,
  }) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              context,
              controller: _nameController,
              label: l10n.profileFullNameLabel,
              icon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.profileErrorEmptyName;
                }
                return null;
              },
            ).expanded(),
            const SizedBox(width: 14.0),
            _buildTextField(
              context,
              controller: _emailController,
              label: l10n.profileInstitutionalEmailLabel,
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              readOnly: true,
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              context,
              controller: _institutionController,
              label: l10n.profileInstitutionFullLabel,
              icon: Icons.account_balance_outlined,
            ).expanded(),
            const SizedBox(width: 14.0),
            _buildTextField(
              context,
              controller: _campusController,
              label: l10n.profileCampusLabel,
              icon: Icons.location_on_outlined,
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              context,
              controller: _courseController,
              label: l10n.profileCourseLabel,
              icon: Icons.school_outlined,
            ).expanded(),
            const SizedBox(width: 14.0),
            _buildTextField(
              context,
              controller: _raController,
              label: l10n.profileRaFieldLabel,
              icon: Icons.badge_outlined,
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDropdownField(
              context,
              label: l10n.profileCurrentSemesterLabel,
              value: _selectedSemester,
              items: semesterItems,
              onChanged: (val) => setState(() => _selectedSemester = val),
            ).expanded(),
            const SizedBox(width: 14.0),
            _buildDropdownField(
              context,
              label: l10n.profileShiftModalityLabel,
              value: _selectedShift,
              items: shiftItems,
              onChanged: (val) => setState(() => _selectedShift = val),
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        _buildTextField(
          context,
          controller: _graduationController,
          label: l10n.profileExpectedGraduationLabel,
          icon: Icons.event_outlined,
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool readOnly = false,
    String? Function(String?)? validator,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.bold12.copyWith(color: colorScheme.onSurface),
        ),
        const SizedBox(height: 6.0),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          readOnly: readOnly,
          validator: validator,
          style: AppTextStyle.normal14.copyWith(
            color: readOnly
                ? colorScheme.onSurfaceVariant
                : colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              size: 18.0,
              color: colorScheme.onSurfaceVariant,
            ),
            filled: true,
            fillColor: colorScheme.surfaceContainerLow,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 12.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    BuildContext context, {
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.bold12.copyWith(color: colorScheme.onSurface),
        ),
        const SizedBox(height: 6.0),
        DropdownButtonFormField<String>(
          initialValue: (value != null && items.contains(value)) ? value : null,
          isExpanded: true,
          style: AppTextStyle.normal14.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            filled: true,
            fillColor: colorScheme.surfaceContainerLow,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 12.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
            ),
          ),
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final latest =
        context.read<ProfileBloc>().state.profile ?? widget.initialProfile;

    final updated = latest.copyWith(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      institution: _institutionController.text.trim(),
      campus: _campusController.text.trim(),
      course: _courseController.text.trim(),
      registrationNumber: _raController.text.trim(),
      currentSemester: _selectedSemester,
      shiftModality: _selectedShift,
      expectedGraduation: _graduationController.text.trim(),
    );

    context.read<ProfileBloc>().add(ProfileUpdateSubmittedEvent(updated));
    Navigator.of(context).pop();
  }
}
