import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/register/register_state.dart';
import 'package:academic_life/features/auth/presentation/components/auth_bottom_sheet_card.dart';
import 'package:academic_life/features/auth/presentation/components/auth_hero_header.dart';
import 'package:academic_life/features/auth/presentation/components/auth_text_field.dart';
import 'package:academic_life/features/auth/presentation/components/password_strength_indicator.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocConsumer<RegisterBloc, RegisterState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.error != current.error,
        listener: (context, state) {
          if (state.status == RegisterStatus.success) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(l10n.authRegisterSuccess),
                  backgroundColor: colorScheme.tertiary,
                ),
              );
            context.go(MainNavigation.disciplines);
          } else if (state.status == RegisterStatus.error &&
              state.error != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.error!.localize(l10n)),
                  backgroundColor: colorScheme.error,
                ),
              );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == RegisterStatus.loading;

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
                              Text(
                                l10n.authRegisterTitle,
                                style: AppTextStyle.bold20.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              const SizedBox(height: 16),
                              AuthTextField(
                                controller: _fullNameController,
                                label: l10n.authFullNameLabel,
                                hintText: l10n.authFullNameHint,
                                prefixIcon: Icons.person_outline,
                                isRequired: true,
                              ),
                              const SizedBox(height: 12),
                              AuthTextField(
                                controller: _emailController,
                                label: l10n.authEmailLabel,
                                hintText: l10n.authEmailHint,
                                prefixIcon: Icons.badge_outlined,
                                keyboardType: TextInputType.emailAddress,
                                isRequired: true,
                              ),
                              const SizedBox(height: 12),
                              AuthTextField(
                                controller: _passwordController,
                                label: l10n.authPasswordLabel,
                                hintText: '••••••••••••',
                                prefixIcon: Icons.lock_outline,
                                obscureText: state.obscurePassword,
                                isRequired: true,
                                onChanged: (value) {
                                  context.read<RegisterBloc>().add(
                                    RegisterPasswordChangedEvent(
                                      password: value,
                                    ),
                                  );
                                },
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    state.obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 20,
                                    color: colorScheme.outline,
                                  ),
                                  onPressed: () {
                                    context.read<RegisterBloc>().add(
                                      const RegisterPasswordVisibilityToggledEvent(),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 12),
                              AuthTextField(
                                controller: _confirmPasswordController,
                                label: l10n.authConfirmPasswordLabel,
                                hintText: '••••••••••••',
                                prefixIcon: Icons.lock_reset_outlined,
                                obscureText: state.obscureConfirmPassword,
                                isRequired: true,
                                textInputAction: TextInputAction.done,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    state.obscureConfirmPassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 20,
                                    color: colorScheme.outline,
                                  ),
                                  onPressed: () {
                                    context.read<RegisterBloc>().add(
                                      const RegisterConfirmPasswordVisibilityToggledEvent(),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 12),
                              PasswordStrengthIndicator(
                                strength: state.passwordStrength,
                              ),
                              const SizedBox(height: 12),
                              GestureDetector(
                                onTap: () {
                                  context.read<RegisterBloc>().add(
                                    RegisterTermsToggledEvent(
                                      accepted: !state.acceptedTerms,
                                    ),
                                  );
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: Checkbox(
                                        value: state.acceptedTerms,
                                        onChanged: (v) {
                                          context.read<RegisterBloc>().add(
                                            RegisterTermsToggledEvent(
                                              accepted: v ?? false,
                                            ),
                                          );
                                        },
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text.rich(
                                      TextSpan(
                                        text: l10n.authTermsPrefix,
                                        style: AppTextStyle.normal12.copyWith(
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: l10n.authTermsOfUse,
                                            style: AppTextStyle.bold12.copyWith(
                                              color: colorScheme.primary,
                                            ),
                                          ),
                                          TextSpan(text: l10n.authTermsAnd),
                                          TextSpan(
                                            text: l10n.authPrivacyPolicy,
                                            style: AppTextStyle.bold12.copyWith(
                                              color: colorScheme.primary,
                                            ),
                                          ),
                                          const TextSpan(text: '.'),
                                        ],
                                      ),
                                    ).expanded(),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                height: 48,
                                child: FilledButton(
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          context.read<RegisterBloc>().add(
                                            RegisterSubmittedEvent(
                                              fullName:
                                                  _fullNameController.text,
                                              email: _emailController.text,
                                              password:
                                                  _passwordController.text,
                                              confirmPassword:
                                                  _confirmPasswordController
                                                      .text,
                                            ),
                                          );
                                        },
                                  style: FilledButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: isLoading
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SizedBox(
                                              width: 18,
                                              height: 18,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: colorScheme.onPrimary,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              l10n.authRegisterLoading,
                                              style: AppTextStyle.bold14,
                                            ),
                                          ],
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              l10n.authRegisterSubmit,
                                              style: AppTextStyle.bold14,
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(
                                              Icons.arrow_forward,
                                              size: 18,
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    l10n.authAlreadyHaveAccount,
                                    style: AppTextStyle.normal12.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => context.pop(),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          l10n.authSignInNow,
                                          style: AppTextStyle.bold12.copyWith(
                                            color: colorScheme.primary,
                                          ),
                                        ),
                                        const SizedBox(width: 2),
                                        Icon(
                                          Icons.arrow_forward,
                                          size: 14,
                                          color: colorScheme.primary,
                                        ),
                                      ],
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
}
