import 'package:academic_life/features/subscription/domain/entities/subscription_billing_cycle.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef SubscriptionStatusSelector =
    BlocSelector<SubscriptionBloc, SubscriptionState, SubscriptionPageStatus>;

typedef SubscriptionBillingCycleSelector =
    BlocSelector<
      SubscriptionBloc,
      SubscriptionState,
      SubscriptionBillingCycle
    >;

typedef SubscriptionActivePlanSelector =
    BlocSelector<
      SubscriptionBloc,
      SubscriptionState,
      SubscriptionPurchaseEntity?
    >;
