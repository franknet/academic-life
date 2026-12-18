import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/disciplines/domain/entities/discipline_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/schedule/domain/entities/schedule_event_entity.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_bloc.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_event.dart';
import 'package:academic_life/features/schedule/presentation/bloc/event_form/schedule_event_form_state.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScheduleEventFormPage extends StatefulWidget {
  final bool isTablet;

  const ScheduleEventFormPage({super.key, required this.isTablet});

  @override
  State<ScheduleEventFormPage> createState() => _ScheduleEventFormPageState();
}

class _ScheduleEventFormPageState extends State<ScheduleEventFormPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _startAtController;
  late final TextEditingController _endAtController;

  bool _confirmDelete = false;
  bool _hasPopped = false;

  @override
  void initState() {
    super.initState();
    final bloc = context.read<ScheduleEventFormBloc>();
    final initial = bloc.state;

    _titleController = TextEditingController(text: initial.title);
    _descriptionController = TextEditingController(text: initial.description);
    _startAtController = TextEditingController(text: initial.startAt);
    _endAtController = TextEditingController(text: initial.endAt);

    bloc.add(const ScheduleEventFormInitializedEvent());
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _startAtController.dispose();
    _endAtController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime({
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) async {
    final initial =
        DateTime.tryParse(controller.text.trim()) ?? DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null || !mounted) return;

    final yyyy = pickedDate.year.toString().padLeft(4, '0');
    final mm = pickedDate.month.toString().padLeft(2, '0');
    final dd = pickedDate.day.toString().padLeft(2, '0');
    final hh = pickedTime.hour.toString().padLeft(2, '0');
    final min = pickedTime.minute.toString().padLeft(2, '0');
    final formatted = '$yyyy-$mm-$dd' 'T' '$hh:$min';
    controller.text = formatted;
    onChanged(formatted);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<ScheduleEventFormBloc, ScheduleEventFormState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.error != current.error ||
          previous.errorMessage != current.errorMessage ||
          previous.feedback != current.feedback,
      listener: (context, state) {
        final error = state.error;
        final feedback = state.feedback;

        if (error != null) {
          final text =
              (state.errorMessage != null && state.errorMessage!.isNotEmpty)
              ? state.errorMessage!
              : error.localize(l10n);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(text), backgroundColor: colorScheme.error),
            );
          context.read<ScheduleEventFormBloc>().add(
            const ScheduleEventFormFeedbackClearedEvent(),
          );
        } else if (feedback != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(feedback.localize(l10n)),
                backgroundColor: colorScheme.tertiary,
              ),
            );
          context.read<ScheduleEventFormBloc>().add(
            const ScheduleEventFormFeedbackClearedEvent(),
          );
        }

        if ((state.status == ScheduleEventFormStatus.saved ||
                state.status == ScheduleEventFormStatus.deleted) &&
            !_hasPopped) {
          _hasPopped = true;
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        if (widget.isTablet) {
          return Dialog(
            backgroundColor: colorScheme.surfaceContainerLowest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 640.0,
                maxHeight: 740.0,
              ),
              child: _buildTabletContent(context, l10n, state),
            ),
          );
        }
        return _buildMobileContent(context, l10n, state);
      },
    );
  }

  Widget _buildMobileContent(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        backgroundColor: colorScheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              state.isEditing
                  ? l10n.scheduleFormEditTitle
                  : l10n.scheduleFormCreateTitle,
              style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
            ),
            Text(
              state.isEditing
                  ? l10n.scheduleFormEditSubtitle
                  : l10n.scheduleFormCreateSubtitle,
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
            child: _buildFormBody(context, l10n, state),
          ).expanded(),
          _buildActionFooter(context, l10n, state),
        ],
      ),
    );
  }

  Widget _buildTabletContent(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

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
                    state.isEditing
                        ? l10n.scheduleFormEditTitle
                        : l10n.scheduleFormCreateTabletTitle,
                    style: AppTextStyle.bold20.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    state.isEditing
                        ? l10n.scheduleFormEditSubtitle
                        : l10n.scheduleFormCreateTabletSubtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ).expanded(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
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
            child: _buildFormBody(context, l10n, state),
          ),
        ),
        _buildActionFooter(context, l10n, state),
      ],
    );
  }

  Widget _buildFormBody(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
  ) {
    final bloc = context.read<ScheduleEventFormBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildInputField(
          context,
          controller: _titleController,
          label: l10n.scheduleFormTitleLabel,
          hintText: l10n.scheduleFormTitleHint,
          onChanged: (val) => bloc.add(ScheduleEventFormTitleChangedEvent(val)),
        ),
        const SizedBox(height: 14.0),
        _buildInputField(
          context,
          controller: _descriptionController,
          label: l10n.scheduleFormDescriptionLabel,
          optionalTag: l10n.scheduleFormOptionalTag,
          hintText: l10n.scheduleFormDescriptionHint,
          maxLines: 3,
          onChanged: (val) =>
              bloc.add(ScheduleEventFormDescriptionChangedEvent(val)),
        ),
        const SizedBox(height: 14.0),
        if (widget.isTablet)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStartField(context, l10n, bloc).expanded(),
              const SizedBox(width: 12.0),
              _buildEndField(context, l10n, bloc).expanded(),
            ],
          )
        else ...[
          _buildStartField(context, l10n, bloc),
          const SizedBox(height: 14.0),
          _buildEndField(context, l10n, bloc),
        ],
        const SizedBox(height: 18.0),
        _buildLinkSection(context, l10n, state, bloc),
      ],
    );
  }

  Widget _buildStartField(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormBloc bloc,
  ) {
    return _buildInputField(
      context,
      controller: _startAtController,
      label: l10n.scheduleFormStartLabel,
      hintText: l10n.scheduleFormStartHint,
      onChanged: (val) => bloc.add(ScheduleEventFormStartAtChangedEvent(val)),
      suffixIcon: IconButton(
        icon: const Icon(Icons.calendar_today_outlined, size: 18.0),
        onPressed: () => _pickDateTime(
          controller: _startAtController,
          onChanged: (val) =>
              bloc.add(ScheduleEventFormStartAtChangedEvent(val)),
        ),
      ),
    );
  }

  Widget _buildEndField(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormBloc bloc,
  ) {
    return _buildInputField(
      context,
      controller: _endAtController,
      label: l10n.scheduleFormEndLabel,
      hintText: l10n.scheduleFormEndHint,
      onChanged: (val) => bloc.add(ScheduleEventFormEndAtChangedEvent(val)),
      suffixIcon: IconButton(
        icon: const Icon(Icons.calendar_today_outlined, size: 18.0),
        onPressed: () => _pickDateTime(
          controller: _endAtController,
          onChanged: (val) => bloc.add(ScheduleEventFormEndAtChangedEvent(val)),
        ),
      ),
    );
  }

  Widget _buildLinkSection(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
    ScheduleEventFormBloc bloc,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final sectionTitle = widget.isTablet
        ? l10n.scheduleFormLinkSectionTabletLabel
        : l10n.scheduleFormLinkSectionLabel;

    final linkTypes = [
      (ScheduleEventLinkType.none, l10n.scheduleFormLinkNone),
      (ScheduleEventLinkType.discipline, l10n.scheduleFormLinkDiscipline),
      (ScheduleEventLinkType.payment, l10n.scheduleFormLinkPayment),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              sectionTitle,
              style: AppTextStyle.bold12.copyWith(color: colorScheme.onSurface),
            ),
            Text(
              l10n.scheduleFormOptionalTag,
              style: AppTextStyle.normal12.copyWith(
                fontSize: 11.0,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8.0),
        Row(
          children: linkTypes.asMap().entries.map((entry) {
            final isLast = entry.key == linkTypes.length - 1;
            final type = entry.value.$1;
            final label = entry.value.$2;
            final isSelected = state.linkType == type;

            return Padding(
              padding: EdgeInsets.only(right: isLast ? 0.0 : 8.0),
              child: Material(
                color: isSelected
                    ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                    : colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(10.0),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10.0),
                  onTap: () => bloc.add(ScheduleEventFormLinkTypeChangedEvent(type)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.outlineVariant.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.bold12.copyWith(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
            ).expanded();
          }).toList(),
        ),
        if (state.linkType == ScheduleEventLinkType.discipline) ...[
          const SizedBox(height: 12.0),
          _buildDisciplineDropdown(context, l10n, state, bloc),
        ],
        if (state.linkType == ScheduleEventLinkType.payment) ...[
          const SizedBox(height: 12.0),
          _buildPaymentDropdown(context, l10n, state, bloc),
        ],
      ],
    );
  }

  Widget _buildDisciplineDropdown(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
    ScheduleEventFormBloc bloc,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final items = state.disciplines
        .where((d) => (d.id ?? d.code).isNotEmpty)
        .toList();

    if (items.isEmpty) {
      return Text(
        l10n.scheduleFormNoDisciplinesAvailable,
        style: AppTextStyle.normal12.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      );
    }

    final currentValue = items.any((d) => (d.id ?? d.code) == state.linkedDisciplineId)
        ? state.linkedDisciplineId
        : null;

    return _buildDropdown<DisciplineEntity>(
      context,
      label: l10n.scheduleFormSelectDisciplineLabel,
      hint: l10n.scheduleFormSelectDisciplineHint,
      value: currentValue,
      items: items,
      itemId: (d) => d.id ?? d.code,
      itemLabel: (d) => d.code.isNotEmpty ? '${d.name} (${d.code})' : d.name,
      onChanged: (id) =>
          bloc.add(ScheduleEventFormLinkedDisciplineChangedEvent(id)),
    );
  }

  Widget _buildPaymentDropdown(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
    ScheduleEventFormBloc bloc,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final items = state.payments
        .where((p) => p.id != null && p.id!.isNotEmpty)
        .toList();

    if (items.isEmpty) {
      return Text(
        l10n.scheduleFormNoPaymentsAvailable,
        style: AppTextStyle.normal12.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      );
    }

    final currentValue = items.any((p) => p.id == state.linkedPaymentId)
        ? state.linkedPaymentId
        : null;

    return _buildDropdown<PaymentEntity>(
      context,
      label: l10n.scheduleFormSelectPaymentLabel,
      hint: l10n.scheduleFormSelectPaymentHint,
      value: currentValue,
      items: items,
      itemId: (p) => p.id!,
      itemLabel: (p) {
        final type = (p.typeLabel != null && p.typeLabel!.isNotEmpty)
            ? p.typeLabel!
            : p.type;
        final value =
            (p.formattedDocumentValue != null &&
                p.formattedDocumentValue!.isNotEmpty)
            ? p.formattedDocumentValue!
            : p.documentValue;
        final due =
            (p.formattedDueDate != null && p.formattedDueDate!.isNotEmpty)
            ? p.formattedDueDate!
            : p.dueDate;
        return [type, value, due].where((part) => part.isNotEmpty).join(' • ');
      },
      onChanged: (id) =>
          bloc.add(ScheduleEventFormLinkedPaymentChangedEvent(id)),
    );
  }

  Widget _buildDropdown<T>(
    BuildContext context, {
    required String label,
    required String hint,
    required String? value,
    required List<T> items,
    required String Function(T) itemId,
    required String Function(T) itemLabel,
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
          initialValue: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: AppTextStyle.normal14.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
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
                  value: itemId(item),
                  child: Text(itemLabel(item), overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildInputField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    String? optionalTag,
    required String hintText,
    int maxLines = 1,
    Widget? suffixIcon,
    required ValueChanged<String> onChanged,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.bold12.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            if (optionalTag != null)
              Text(
                optionalTag,
                style: AppTextStyle.normal12.copyWith(
                  fontSize: 11.0,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        const SizedBox(height: 6.0),
        TextField(
          controller: controller,
          maxLines: maxLines,
          onChanged: onChanged,
          style: AppTextStyle.normal14.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyle.normal14.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            suffixIcon: suffixIcon,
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

  Widget _buildActionFooter(
    BuildContext context,
    AppLocalizations l10n,
    ScheduleEventFormState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final bloc = context.read<ScheduleEventFormBloc>();
    final isSubmitting = state.status == ScheduleEventFormStatus.submitting;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: widget.isTablet ? 24.0 : 16.0,
        vertical: 14.0,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border(
          top: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.45),
          ),
        ),
      ),
      child: Row(
        children: [
          if (state.isEditing)
            SizedBox(
              height: 46.0,
              child: FilledButton.icon(
                onPressed: isSubmitting
                    ? null
                    : () {
                        if (!_confirmDelete) {
                          setState(() => _confirmDelete = true);
                          return;
                        }
                        bloc.add(const ScheduleEventFormDeletedEvent());
                      },
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.error,
                  foregroundColor: colorScheme.onError,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                icon: Icon(
                  _confirmDelete ? Icons.delete_forever : Icons.delete_outline,
                  size: 18.0,
                ),
                label: Text(
                  _confirmDelete
                      ? l10n.scheduleFormDeleteConfirmAction
                      : l10n.scheduleFormDeleteAction,
                  style: AppTextStyle.bold14,
                ),
              ),
            ).expanded()
          else
            SizedBox(
              height: 46.0,
              child: FilledButton.tonal(
                onPressed: isSubmitting ? null : () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.surfaceContainer,
                  foregroundColor: colorScheme.onSurface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: Text(
                  l10n.scheduleFormCancelAction,
                  style: AppTextStyle.bold14,
                ),
              ),
            ).expanded(),
          const SizedBox(width: 12.0),
          SizedBox(
            height: 46.0,
            child: FilledButton.icon(
              onPressed: isSubmitting
                  ? null
                  : () => bloc.add(const ScheduleEventFormSubmittedEvent()),
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              icon: isSubmitting
                  ? SizedBox(
                      width: 18.0,
                      height: 18.0,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        color: colorScheme.onPrimary,
                      ),
                    )
                  : const Icon(Icons.check, size: 18.0),
              label: Text(
                state.isEditing
                    ? l10n.scheduleFormUpdateAction
                    : l10n.scheduleFormSaveAction,
                style: AppTextStyle.bold14,
              ),
            ),
          ).expanded(),
        ],
      ).safeArea(),
    );
  }
}
