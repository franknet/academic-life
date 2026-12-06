import 'package:academic_life/features/auth/presentation/bloc/register/register_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef RegisterStatusSelector =
    BlocSelector<RegisterBloc, RegisterState, RegisterStatus>;
typedef RegisterStrengthSelector =
    BlocSelector<RegisterBloc, RegisterState, PasswordStrength>;
typedef RegisterTermsSelector = BlocSelector<RegisterBloc, RegisterState, bool>;
