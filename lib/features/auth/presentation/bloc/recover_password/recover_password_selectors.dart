import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef RecoverPasswordStatusSelector =
    BlocSelector<RecoverPasswordBloc, RecoverPasswordState, RecoverPasswordStatus>;
typedef RecoverPasswordHintSelector =
    BlocSelector<RecoverPasswordBloc, RecoverPasswordState, String>;
typedef RecoverPasswordHasInputSelector =
    BlocSelector<RecoverPasswordBloc, RecoverPasswordState, bool>;
