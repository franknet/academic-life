import 'package:academic_life/features/finance/domain/entities/finance_summary_entity.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef FinanceStatusSelector =
    BlocSelector<FinanceBloc, FinanceState, FinancePageStatus>;

typedef FinanceSummarySelector =
    BlocSelector<FinanceBloc, FinanceState, FinanceSummaryEntity?>;

typedef FinanceFilterSelector =
    BlocSelector<FinanceBloc, FinanceState, String>;
