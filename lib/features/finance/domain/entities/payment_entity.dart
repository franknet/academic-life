import 'package:academic_life/features/finance/domain/entities/payment_additional_field_entity.dart';
import 'package:equatable/equatable.dart';

class PaymentEntity extends Equatable {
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
  final List<PaymentAdditionalFieldEntity> additionalFields;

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

  const PaymentEntity({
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

  PaymentEntity copyWith({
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
    List<PaymentAdditionalFieldEntity>? additionalFields,
    String? typeLabel,
    String? typeColorHex,
    String? typeBackgroundHex,
    String? statusLabel,
    String? statusColorHex,
    String? statusBackgroundHex,
    String? formattedDocumentValue,
    String? formattedPaidValue,
    String? formattedDueDate,
    String? formattedPaidDate,
    String? paymentInfoLabel,
    String? paidValueColorHex,
    String? trendDirection,
    String? trendLabel,
    String? trendColorHex,
    String? trendBackgroundHex,
    String? validationError,
  }) {
    return PaymentEntity(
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
      typeLabel: typeLabel ?? this.typeLabel,
      typeColorHex: typeColorHex ?? this.typeColorHex,
      typeBackgroundHex: typeBackgroundHex ?? this.typeBackgroundHex,
      statusLabel: statusLabel ?? this.statusLabel,
      statusColorHex: statusColorHex ?? this.statusColorHex,
      statusBackgroundHex: statusBackgroundHex ?? this.statusBackgroundHex,
      formattedDocumentValue:
          formattedDocumentValue ?? this.formattedDocumentValue,
      formattedPaidValue: formattedPaidValue ?? this.formattedPaidValue,
      formattedDueDate: formattedDueDate ?? this.formattedDueDate,
      formattedPaidDate: formattedPaidDate ?? this.formattedPaidDate,
      paymentInfoLabel: paymentInfoLabel ?? this.paymentInfoLabel,
      paidValueColorHex: paidValueColorHex ?? this.paidValueColorHex,
      trendDirection: trendDirection ?? this.trendDirection,
      trendLabel: trendLabel ?? this.trendLabel,
      trendColorHex: trendColorHex ?? this.trendColorHex,
      trendBackgroundHex: trendBackgroundHex ?? this.trendBackgroundHex,
      validationError: validationError ?? this.validationError,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    seq,
    installment,
    type,
    paymentPlan,
    dueDate,
    documentValue,
    paidDate,
    paidValue,
    refund,
    status,
    notes,
    additionalFields,
    typeLabel,
    typeColorHex,
    typeBackgroundHex,
    statusLabel,
    statusColorHex,
    statusBackgroundHex,
    formattedDocumentValue,
    formattedPaidValue,
    formattedDueDate,
    formattedPaidDate,
    paymentInfoLabel,
    paidValueColorHex,
    trendDirection,
    trendLabel,
    trendColorHex,
    trendBackgroundHex,
    validationError,
  ];
}
