import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef FinancePaymentDetailStatusSelector =
    BlocSelector<
      FinancePaymentDetailBloc,
      FinancePaymentDetailState,
      FinancePaymentDetailStatus
    >;

typedef FinancePaymentDetailPaymentSelector =
    BlocSelector<
      FinancePaymentDetailBloc,
      FinancePaymentDetailState,
      PaymentEntity
    >;
