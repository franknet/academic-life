import 'package:academic_life/features/auth/domain/entities/saved_credential_entity.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef LoginStatusSelector = BlocSelector<LoginBloc, LoginState, LoginStatus>;
typedef LoginSavedCredentialSelector =
    BlocSelector<LoginBloc, LoginState, SavedCredentialEntity?>;
typedef LoginRememberMeSelector = BlocSelector<LoginBloc, LoginState, bool>;
typedef LoginObscurePasswordSelector =
    BlocSelector<LoginBloc, LoginState, bool>;

class LoginObscurePasswordBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool obscurePassword) builder;

  const LoginObscurePasswordBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return LoginObscurePasswordSelector(
      selector: (state) => state.obscurePassword,
      builder: builder,
    );
  }
}
