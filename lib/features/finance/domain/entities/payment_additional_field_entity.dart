import 'package:equatable/equatable.dart';

class PaymentAdditionalFieldEntity extends Equatable {
  final String label;
  final String value;

  const PaymentAdditionalFieldEntity({
    required this.label,
    required this.value,
  });

  PaymentAdditionalFieldEntity copyWith({String? label, String? value}) {
    return PaymentAdditionalFieldEntity(
      label: label ?? this.label,
      value: value ?? this.value,
    );
  }

  @override
  List<Object?> get props => [label, value];
}
