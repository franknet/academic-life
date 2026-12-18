import 'package:academic_life/features/finance/domain/entities/payment_additional_field_entity.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';

class PaymentAdditionalFieldModel {
  final String label;
  final String value;

  const PaymentAdditionalFieldModel({required this.label, required this.value});

  factory PaymentAdditionalFieldModel.fromJson(Map<String, dynamic> json) {
    return PaymentAdditionalFieldModel(
      label: json['label']?.toString() ?? '',
      value: json['value']?.toString() ?? '',
    );
  }

  factory PaymentAdditionalFieldModel.fromEntity(
    PaymentAdditionalFieldEntity entity,
  ) {
    return PaymentAdditionalFieldModel(
      label: entity.label,
      value: entity.value,
    );
  }

  Map<String, dynamic> toJson() => {'label': label, 'value': value};

  PaymentAdditionalFieldEntity toEntity() {
    return PaymentAdditionalFieldEntity(label: label, value: value);
  }
}

class PaymentModel {
  final String? id;
  final String userId;
  final String? seq;
  final String? installment;
  final String type;
  final String? paymentPlan;
  final String dueDate;
  final String documentValue;
  final String? paidDate;
  final String? paidValue;
  final String? refund;
  final String status;
  final String? notes;
  final List<PaymentAdditionalFieldModel> additionalFields;

  // Server-computed display & styling fields
  final String? typeLabel;
  final String? typeColorHex;
  final String? typeBackgroundHex;
  final String? statusLabel;
  final String? statusColorHex;
  final String? statusBackgroundHex;
  final String? formattedDocumentValue;
  final String? formattedPaidValue;
  final String? formattedDueDate;
  final String? formattedPaidDate;
  final String? paymentInfoLabel;
  final String? paidValueColorHex;
  final String? trendDirection;
  final String? trendLabel;
  final String? trendColorHex;
  final String? trendBackgroundHex;
  final String? validationError;

  const PaymentModel({
    this.id,
    required this.userId,
    this.seq,
    this.installment,
    required this.type,
    this.paymentPlan,
    required this.dueDate,
    required this.documentValue,
    this.paidDate,
    this.paidValue,
    this.refund,
    required this.status,
    this.notes,
    this.additionalFields = const [],
    this.typeLabel,
    this.typeColorHex,
    this.typeBackgroundHex,
    this.statusLabel,
    this.statusColorHex,
    this.statusBackgroundHex,
    this.formattedDocumentValue,
    this.formattedPaidValue,
    this.formattedDueDate,
    this.formattedPaidDate,
    this.paymentInfoLabel,
    this.paidValueColorHex,
    this.trendDirection,
    this.trendLabel,
    this.trendColorHex,
    this.trendBackgroundHex,
    this.validationError,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    final rawFields = json['additionalFields'];
    final parsedFields = rawFields is List
        ? rawFields
              .whereType<Map>()
              .map(
                (item) => PaymentAdditionalFieldModel.fromJson(
                  Map<String, dynamic>.from(item),
                ),
              )
              .toList()
        : <PaymentAdditionalFieldModel>[];

    return PaymentModel(
      id: json['id']?.toString(),
      userId: (json['uid'] ?? json['userId'])?.toString() ?? '',
      seq: json['seq']?.toString(),
      installment: json['installment']?.toString(),
      type: json['type']?.toString() ?? '',
      paymentPlan: json['paymentPlan']?.toString(),
      dueDate: json['dueDate']?.toString() ?? '',
      documentValue: json['documentValue']?.toString() ?? '',
      paidDate: json['paidDate']?.toString(),
      paidValue: json['paidValue']?.toString(),
      refund: json['refund']?.toString(),
      status: json['status']?.toString() ?? '',
      notes: json['notes']?.toString(),
      additionalFields: parsedFields,
      typeLabel: json['typeLabel']?.toString(),
      typeColorHex: json['typeColorHex']?.toString(),
      typeBackgroundHex: json['typeBackgroundHex']?.toString(),
      statusLabel: json['statusLabel']?.toString(),
      statusColorHex: json['statusColorHex']?.toString(),
      statusBackgroundHex: json['statusBackgroundHex']?.toString(),
      formattedDocumentValue: json['formattedDocumentValue']?.toString(),
      formattedPaidValue: json['formattedPaidValue']?.toString(),
      formattedDueDate: json['formattedDueDate']?.toString(),
      formattedPaidDate: json['formattedPaidDate']?.toString(),
      paymentInfoLabel: json['paymentInfoLabel']?.toString(),
      paidValueColorHex: json['paidValueColorHex']?.toString(),
      trendDirection: json['trendDirection']?.toString(),
      trendLabel: json['trendLabel']?.toString(),
      trendColorHex: json['trendColorHex']?.toString(),
      trendBackgroundHex: json['trendBackgroundHex']?.toString(),
      validationError: json['validationError']?.toString(),
    );
  }

  factory PaymentModel.fromEntity(PaymentEntity entity) {
    return PaymentModel(
      id: entity.id,
      userId: entity.userId,
      seq: entity.seq,
      installment: entity.installment,
      type: entity.type,
      paymentPlan: entity.paymentPlan,
      dueDate: entity.dueDate,
      documentValue: entity.documentValue,
      paidDate: entity.paidDate,
      paidValue: entity.paidValue,
      refund: entity.refund,
      status: entity.status,
      notes: entity.notes,
      additionalFields: entity.additionalFields
          .map(PaymentAdditionalFieldModel.fromEntity)
          .toList(),
      typeLabel: entity.typeLabel,
      typeColorHex: entity.typeColorHex,
      typeBackgroundHex: entity.typeBackgroundHex,
      statusLabel: entity.statusLabel,
      statusColorHex: entity.statusColorHex,
      statusBackgroundHex: entity.statusBackgroundHex,
      formattedDocumentValue: entity.formattedDocumentValue,
      formattedPaidValue: entity.formattedPaidValue,
      formattedDueDate: entity.formattedDueDate,
      formattedPaidDate: entity.formattedPaidDate,
      paymentInfoLabel: entity.paymentInfoLabel,
      paidValueColorHex: entity.paidValueColorHex,
      trendDirection: entity.trendDirection,
      trendLabel: entity.trendLabel,
      trendColorHex: entity.trendColorHex,
      trendBackgroundHex: entity.trendBackgroundHex,
      validationError: entity.validationError,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': userId,
      if (seq != null) 'seq': seq,
      if (installment != null) 'installment': installment,
      'type': type,
      if (paymentPlan != null) 'paymentPlan': paymentPlan,
      'dueDate': dueDate,
      'documentValue': documentValue,
      if (paidDate != null) 'paidDate': paidDate,
      if (paidValue != null) 'paidValue': paidValue,
      if (refund != null) 'refund': refund,
      'status': status,
      if (notes != null) 'notes': notes,
      'additionalFields': additionalFields.map((f) => f.toJson()).toList(),
      'updatedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }

  PaymentEntity toEntity() {
    return PaymentEntity(
      id: id,
      userId: userId,
      seq: seq,
      installment: installment,
      type: type,
      paymentPlan: paymentPlan,
      dueDate: dueDate,
      documentValue: documentValue,
      paidDate: paidDate,
      paidValue: paidValue,
      refund: refund,
      status: status,
      notes: notes,
      additionalFields: additionalFields.map((f) => f.toEntity()).toList(),
      typeLabel: typeLabel,
      typeColorHex: typeColorHex,
      typeBackgroundHex: typeBackgroundHex,
      statusLabel: statusLabel,
      statusColorHex: statusColorHex,
      statusBackgroundHex: statusBackgroundHex,
      formattedDocumentValue: formattedDocumentValue,
      formattedPaidValue: formattedPaidValue,
      formattedDueDate: formattedDueDate,
      formattedPaidDate: formattedPaidDate,
      paymentInfoLabel: paymentInfoLabel,
      paidValueColorHex: paidValueColorHex,
      trendDirection: trendDirection,
      trendLabel: trendLabel,
      trendColorHex: trendColorHex,
      trendBackgroundHex: trendBackgroundHex,
      validationError: validationError,
    );
  }

  PaymentModel copyWith({
    String? id,
    String? userId,
    String? seq,
    String? installment,
    String? type,
    String? paymentPlan,
    String? dueDate,
    String? documentValue,
    String? paidDate,
    String? paidValue,
    String? refund,
    String? status,
    String? notes,
    List<PaymentAdditionalFieldModel>? additionalFields,
  }) {
    return PaymentModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      seq: seq ?? this.seq,
      installment: installment ?? this.installment,
      type: type ?? this.type,
      paymentPlan: paymentPlan ?? this.paymentPlan,
      dueDate: dueDate ?? this.dueDate,
      documentValue: documentValue ?? this.documentValue,
      paidDate: paidDate ?? this.paidDate,
      paidValue: paidValue ?? this.paidValue,
      refund: refund ?? this.refund,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      additionalFields: additionalFields ?? this.additionalFields,
      typeLabel: typeLabel,
      typeColorHex: typeColorHex,
      typeBackgroundHex: typeBackgroundHex,
      statusLabel: statusLabel,
      statusColorHex: statusColorHex,
      statusBackgroundHex: statusBackgroundHex,
      formattedDocumentValue: formattedDocumentValue,
      formattedPaidValue: formattedPaidValue,
      formattedDueDate: formattedDueDate,
      formattedPaidDate: formattedPaidDate,
      paymentInfoLabel: paymentInfoLabel,
      paidValueColorHex: paidValueColorHex,
      trendDirection: trendDirection,
      trendLabel: trendLabel,
      trendColorHex: trendColorHex,
      trendBackgroundHex: trendBackgroundHex,
      validationError: validationError,
    );
  }
}
