import 'package:academic_life/features/profile/domain/entities/profile_entity.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:academic_life/features/profile/presentation/bloc/profile/profile_state.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef ProfileStatusSelector =
    BlocSelector<ProfileBloc, ProfileState, ProfilePageStatus>;

typedef ProfileDataSelector =
    BlocSelector<ProfileBloc, ProfileState, ProfileEntity?>;

typedef ProfileSubscriptionSelector =
    BlocSelector<ProfileBloc, ProfileState, SubscriptionPurchaseEntity?>;
