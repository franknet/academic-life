import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/finance/domain/entities/payment_additional_field_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_event.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinancePaymentFormDialog extends StatefulWidget {
  final PaymentEntity? initialPayment;
  final bool isTablet;

  const FinancePaymentFormDialog({
    super.key,
    this.initialPayment,
    required this.isTablet,
  });

  static Future<void> show(
    BuildContext context, {
    PaymentEntity? initialPayment,
    required bool isTablet,
  }) {
    final bloc = context.read<FinanceBloc>();

    if (isTablet) {
      return showDialog<void>(
        context: context,
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: FinancePaymentFormDialog(
            initialPayment: initialPayment,
            isTablet: true,
          ),
        ),
      );
    }

    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: FinancePaymentFormDialog(
            initialPayment: initialPayment,
            isTablet: false,
          ),
        ),
      ),
    );
  }

  @override
  State<FinancePaymentFormDialog> createState() =>
      _FinancePaymentFormDialogState();
}

class _AdditionalFieldControllers {
  final TextEditingController labelController;
  final TextEditingController valueController;

  _AdditionalFieldControllers({String label = '', String value = ''})
    : labelController = TextEditingController(text: label),
      valueController = TextEditingController(text: value);

  void dispose() {
    labelController.dispose();
    valueController.dispose();
  }
}

class _FinancePaymentFormDialogState extends State<FinancePaymentFormDialog> {
  static const List<String> _typeValues = ['CD', 'TX', 'OUT'];
  static const List<String> _statusValues = ['DEVE', 'OK'];

  late String _selectedType;
  late String _selectedStatus;
  late final TextEditingController _docValueController;
  late final TextEditingController _dueDateController;
  late final TextEditingController _paidValueController;
  late final TextEditingController _paidDateController;
  late final List<_AdditionalFieldControllers> _additionalFields;

  bool _confirmDelete = false;

  bool get _isEditing => widget.initialPayment != null;

  @override
  void initState() {
    super.initState();
    final p = widget.initialPayment;

    _selectedType = (p != null && _typeValues.contains(p.type))
        ? p.type
        : 'CD';
    _selectedStatus = (p != null && _statusValues.contains(p.status))
        ? p.status
        : 'DEVE';

    _docValueController = TextEditingController(text: p?.documentValue ?? '');
    _dueDateController = TextEditingController(text: p?.dueDate ?? '');
    _paidValueController = TextEditingController(text: p?.paidValue ?? '');
    _paidDateController = TextEditingController(text: p?.paidDate ?? '');

    _additionalFields = p != null && p.additionalFields.isNotEmpty
        ? p.additionalFields
              .map(
                (f) => _AdditionalFieldControllers(
                  label: f.label,
                  value: f.value,
                ),
              )
              .toList()
        : <_AdditionalFieldControllers>[];
  }

  @override
  void dispose() {
    _docValueController.dispose();
    _dueDateController.dispose();
    _paidValueController.dispose();
    _paidDateController.dispose();
    for (final field in _additionalFields) {
      field.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (widget.isTablet) {
      return Dialog(
        backgroundColor: colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660.0, maxHeight: 760.0),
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isEditing
                  ? l10n.financeEditPaymentTitle
                  : l10n.financeNewPaymentTitle,
              style: AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
            ),
            Text(
              _isEditing
                  ? l10n.financeEditPaymentSubtitle
                  : l10n.financeNewPaymentSubtitle,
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
            child: _buildFormBody(context, isTablet: false),
          ).expanded(),
          _buildActionFooter(context, isTablet: false),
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
                    _isEditing
                        ? l10n.financeEditPaymentTitle
                        : l10n.financeNewPaymentTitle,
                    style: AppTextStyle.bold20.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    _isEditing
                        ? l10n.financeEditPaymentSubtitle
                        : l10n.financeNewPaymentSubtitle,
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
            child: _buildFormBody(context, isTablet: true),
          ),
        ),
        _buildActionFooter(context, isTablet: true),
      ],
    );
  }

  Widget _buildFormBody(BuildContext context, {required bool isTablet}) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.financeFormMainDataSection.toUpperCase(),
          style: AppTextStyle.bold12.copyWith(
            fontSize: 11.0,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDropdown(
              context,
              label: l10n.financeFormTypeLabel,
              value: _selectedType,
              items: {
                'CD': l10n.financeFormTypeCd,
                'TX': l10n.financeFormTypeTx,
                'OUT': l10n.financeFormTypeOther,
              },
              onChanged: (v) {
                if (v != null) setState(() => _selectedType = v);
              },
            ).expanded(),
            const SizedBox(width: 12.0),
            _buildDropdown(
              context,
              label: l10n.financeFormStatusLabel,
              value: _selectedStatus,
              items: {
                'DEVE': l10n.financeFormStatusOpen,
                'OK': l10n.financeFormStatusPaid,
              },
              onChanged: (v) {
                if (v != null) setState(() => _selectedStatus = v);
              },
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInputField(
              context,
              controller: _docValueController,
              label: l10n.financeFormDocValueLabel,
              hintText: '0,00',
              prefixText: 'R\$ ',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ).expanded(),
            const SizedBox(width: 12.0),
            _buildInputField(
              context,
              controller: _dueDateController,
              label: l10n.financeFormDueDateLabel,
              hintText: 'YYYY-MM-DD',
              suffixIcon: IconButton(
                icon: const Icon(Icons.calendar_today_outlined, size: 18.0),
                onPressed: () => _pickDate(_dueDateController),
              ),
            ).expanded(),
          ],
        ),
        const SizedBox(height: 14.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInputField(
              context,
              controller: _paidValueController,
              label: l10n.financeFormPaidValueLabel,
              optionalTag: l10n.financeFormOptionalTag,
              hintText: '0,00',
              prefixText: 'R\$ ',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ).expanded(),
            const SizedBox(width: 12.0),
            _buildInputField(
              context,
              controller: _paidDateController,
              label: l10n.financeFormPaidDateLabel,
              optionalTag: l10n.financeFormOptionalTag,
              hintText: 'YYYY-MM-DD',
              suffixIcon: IconButton(
                icon: const Icon(Icons.calendar_today_outlined, size: 18.0),
                onPressed: () => _pickDate(_paidDateController),
              ),
            ).expanded(),
          ],
        ),
        const SizedBox(height: 20.0),
        Divider(
          height: 1.0,
          color: colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
        const SizedBox(height: 16.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.financeFormAdditionalSection.toUpperCase(),
                  style: AppTextStyle.bold12.copyWith(
                    fontSize: 11.0,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  l10n.financeFormAdditionalSubtitle,
                  style: AppTextStyle.normal12.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ).expanded(),
            if (isTablet)
              TextButton.icon(
                onPressed: _addAdditionalField,
                icon: const Icon(Icons.add, size: 18.0),
                label: Text(
                  l10n.financeFormAddFieldAction,
                  style: AppTextStyle.bold12,
                ),
              ),
          ],
        ),
        const SizedBox(height: 12.0),
        ..._additionalFields.asMap().entries.map((entry) {
          final index = entry.key;
          final field = entry.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 10.0),
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                _buildCompactInput(
                  context,
                  controller: field.labelController,
                  hint: l10n.financeFormFieldNameHint,
                ).expanded(),
                const SizedBox(width: 8.0),
                _buildCompactInput(
                  context,
                  controller: field.valueController,
                  hint: l10n.financeFormFieldValueHint,
                ).expanded(),
                const SizedBox(width: 6.0),
                IconButton(
                  tooltip: l10n.financeFormRemoveFieldTooltip,
                  icon: Icon(
                    Icons.delete_outline,
                    size: 18.0,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  onPressed: () => _removeAdditionalField(index),
                ),
              ],
            ),
          );
        }),
        if (!isTablet)
          OutlinedButton.icon(
            onPressed: _addAdditionalField,
            style: OutlinedButton.styleFrom(
              foregroundColor: colorScheme.primary,
              side: BorderSide(
                color: colorScheme.primary.withValues(alpha: 0.45),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            icon: const Icon(Icons.add, size: 18.0),
            label: Text(
              l10n.financeFormAddFieldAction,
              style: AppTextStyle.bold14,
            ),
          ),
      ],
    );
  }

  Widget _buildActionFooter(BuildContext context, {required bool isTablet}) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 24.0 : 16.0,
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
          if (_isEditing)
            SizedBox(
              height: 46.0,
              child: FilledButton.icon(
                onPressed: _handleDelete,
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
                      ? l10n.financeFormDeleteConfirmAction
                      : l10n.financeFormDeleteAction,
                  style: AppTextStyle.bold14,
                ),
              ),
            ).expanded()
          else
            SizedBox(
              height: 46.0,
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
                  l10n.financeFormCancelAction,
                  style: AppTextStyle.bold14,
                ),
              ),
            ).expanded(),
          const SizedBox(width: 12.0),
          SizedBox(
            height: 46.0,
            child: FilledButton.icon(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              icon: const Icon(Icons.check, size: 18.0),
              label: Text(
                _isEditing
                    ? l10n.financeFormUpdateAction
                    : l10n.financeFormSaveAction,
                style: AppTextStyle.bold14,
              ),
            ),
          ).expanded(),
        ],
      ).safeArea(),
    );
  }

  Widget _buildDropdown(
    BuildContext context, {
    required String label,
    required String value,
    required Map<String, String> items,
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
          items: items.entries
              .map(
                (entry) => DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value, overflow: TextOverflow.ellipsis),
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
    String? prefixText,
    TextInputType? keyboardType,
    Widget? suffixIcon,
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
          keyboardType: keyboardType,
          style: AppTextStyle.normal14.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyle.normal14.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            prefixText: prefixText,
            prefixStyle: AppTextStyle.bold12.copyWith(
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

  Widget _buildCompactInput(
    BuildContext context, {
    required TextEditingController controller,
    required String hint,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextField(
      controller: controller,
      style: AppTextStyle.normal12.copyWith(color: colorScheme.onSurface),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyle.normal12.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10.0,
          vertical: 10.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: colorScheme.primary),
        ),
      ),
    );
  }

  Future<void> _pickDate(TextEditingController controller) async {
    final initial =
        DateTime.tryParse(controller.text.trim()) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      final yyyy = picked.year.toString().padLeft(4, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      final dd = picked.day.toString().padLeft(2, '0');
      controller.text = '$yyyy-$mm-$dd';
    }
  }

  void _addAdditionalField() {
    setState(() {
      _additionalFields.add(_AdditionalFieldControllers());
    });
  }

  void _removeAdditionalField(int index) {
    setState(() {
      _additionalFields[index].dispose();
      _additionalFields.removeAt(index);
    });
  }

  void _handleDelete() {
    final id = widget.initialPayment?.id;
    if (id == null || id.isEmpty) return;

    if (!_confirmDelete) {
      setState(() => _confirmDelete = true);
      return;
    }

    context.read<FinanceBloc>().add(FinancePaymentDeletedEvent(id));
    Navigator.of(context).pop();
  }

  void _submit() {
    final fields = _additionalFields
        .map(
          (f) => PaymentAdditionalFieldEntity(
            label: f.labelController.text.trim(),
            value: f.valueController.text.trim(),
          ),
        )
        .where((f) => f.label.isNotEmpty || f.value.isNotEmpty)
        .toList();

    final paidValue = _paidValueController.text.trim();
    final paidDate = _paidDateController.text.trim();

    final existing = widget.initialPayment;
    final payload = PaymentEntity(
      id: existing?.id,
      userId: existing?.userId ?? '',
      seq: existing?.seq,
      installment: existing?.installment,
      type: _selectedType,
      paymentPlan: existing?.paymentPlan,
      dueDate: _dueDateController.text.trim(),
      documentValue: _docValueController.text.trim(),
      paidValue: paidValue.isEmpty ? null : paidValue,
      paidDate: paidDate.isEmpty ? null : paidDate,
      refund: existing?.refund,
      status: _selectedStatus,
      notes: existing?.notes,
      additionalFields: fields,
    );

    if (_isEditing) {
      context.read<FinanceBloc>().add(FinancePaymentUpdatedEvent(payload));
    } else {
      context.read<FinanceBloc>().add(FinancePaymentAddedEvent(payload));
    }
    Navigator.of(context).pop();
  }
}
