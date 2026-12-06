import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/auth/domain/repository.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_selectors.dart';
import 'package:academic_life/features/auth/presentation/bloc/login/login_state.dart';
import 'package:academic_life/features/auth/presentation/components/auth_bottom_sheet_card.dart';
import 'package:academic_life/features/auth/presentation/components/auth_hero_header.dart';
import 'package:academic_life/features/auth/presentation/components/auth_social_buttons.dart';
import 'package:academic_life/features/auth/presentation/components/auth_text_field.dart';
import 'package:academic_life/features/auth/presentation/components/saved_credential_card.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<LoginBloc>().add(const LoginCheckSavedCredentialEvent());
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocConsumer<LoginBloc, LoginState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.status == LoginStatus.success) {
            context.go(MainNavigation.disciplines);
          } else if (state.status == LoginStatus.error &&
              state.errorMessage != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: colorScheme.error,
                ),
              );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == LoginStatus.loading;
          final savedCredential = state.savedCredential;

          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AuthHeroHeader().centered(),
                      AuthBottomSheetCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (savedCredential != null) ...[
                                SavedCredentialCard(
                                  credential: savedCredential,
                                  onSwitchAccount: () {
                                    context.read<LoginBloc>().add(
                                      const LoginSwitchAccountEvent(),
                                    );
                                  },
                                ),
                              ] else ...[
                                AuthTextField(
                                  controller: _emailController,
                                  label: 'E-mail',
                                  hintText: 'aluno@universidade.br',
                                  prefixIcon: Icons.badge_outlined,
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                const SizedBox(height: 14),
                                LoginObscurePasswordBuilder(
                                  builder: (context, obscure) {
                                    return AuthTextField(
                                      controller: _passwordController,
                                      label: 'Senha de Acesso',
                                      hintText: '••••••••••••',
                                      prefixIcon: Icons.lock_outline,
                                      obscureText: obscure,
                                      textInputAction: TextInputAction.done,
                                      onSubmitted: (_) => _submitLogin(context),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          obscure
                                              ? Icons.visibility_outlined
                                              : Icons.visibility_off_outlined,
                                          size: 20,
                                          color: colorScheme.outline,
                                        ),
                                        onPressed: () {
                                          context.read<LoginBloc>().add(
                                            const LoginPasswordVisibilityToggledEvent(),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ],
                              const SizedBox(height: 10),
                              _RememberAndForgotRow(
                                rememberMe: state.rememberMe,
                                onRememberChanged: (value) {
                                  context.read<LoginBloc>().add(
                                    LoginRememberMeToggledEvent(
                                      rememberMe: value,
                                    ),
                                  );
                                },
                                onForgotTap: () =>
                                    context.push(MainNavigation.forgotPassword),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                height: 48,
                                child: FilledButton.icon(
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          if (savedCredential != null) {
                                            context.read<LoginBloc>().add(
                                              const LoginWithSavedCredentialEvent(),
                                            );
                                          } else {
                                            _submitLogin(context);
                                          }
                                        },
                                  style: FilledButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  icon: isLoading
                                      ? SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: colorScheme.onPrimary,
                                          ),
                                        )
                                      : Icon(
                                          savedCredential != null
                                              ? Icons.fingerprint
                                              : Icons.login,
                                          size: 20,
                                        ),
                                  label: Text(
                                    savedCredential != null
                                        ? 'Entrar como ${savedCredential.firstName}'
                                        : 'Entrar no Academic Life',
                                    style: AppTextStyle.bold14,
                                  ),
                                ),
                              ),
                              if (savedCredential == null) ...[
                                const SizedBox(height: 16),
                                AuthSocialButtons(
                                  isLoading: isLoading,
                                  onGoogleTap: () {
                                    context.read<LoginBloc>().add(
                                      const LoginSocialSubmittedEvent(
                                        provider: SocialAuthProvider.google,
                                      ),
                                    );
                                  },
                                  onAppleTap: () {
                                    context.read<LoginBloc>().add(
                                      const LoginSocialSubmittedEvent(
                                        provider: SocialAuthProvider.apple,
                                      ),
                                    );
                                  },
                                ),
                              ],
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Novo no Academic Life? ',
                                    style: AppTextStyle.normal14.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () =>
                                        context.push(MainNavigation.register),
                                    child: Text(
                                      'Crie sua conta gratuitamente',
                                      style: AppTextStyle.bold12.copyWith(
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ).safeArea();
            },
          );
        },
      ),
    );
  }

  void _submitLogin(BuildContext context) {
    context.read<LoginBloc>().add(
      LoginSubmittedEvent(
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );
  }
}

class _RememberAndForgotRow extends StatelessWidget {
  final bool rememberMe;
  final ValueChanged<bool> onRememberChanged;
  final VoidCallback onForgotTap;

  const _RememberAndForgotRow({
    required this.rememberMe,
    required this.onRememberChanged,
    required this.onForgotTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => onRememberChanged(!rememberMe),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: Checkbox(
                  value: rememberMe,
                  onChanged: (v) => onRememberChanged(v ?? false),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Lembrar credenciais neste dispositivo',
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ).expanded(),
        TextButton(
          onPressed: onForgotTap,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Esqueceu sua senha?',
            style: AppTextStyle.bold12.copyWith(
              color: colorScheme.primary,
              fontSize: 11,
            ),
          ),
        ),
      ],
    );
  }
}
