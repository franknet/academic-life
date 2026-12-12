import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_bloc.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_event.dart';
import 'package:academic_life/features/auth/presentation/bloc/recover_password/recover_password_state.dart';
import 'package:academic_life/features/auth/presentation/components/auth_bottom_sheet_card.dart';
import 'package:academic_life/features/auth/presentation/components/auth_hero_header.dart';
import 'package:academic_life/features/auth/presentation/components/auth_text_field.dart';
import 'package:academic_life/features/auth/presentation/components/recover_password_success_view.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RecoverPasswordPage extends StatefulWidget {
  const RecoverPasswordPage({super.key});

  @override
  State<RecoverPasswordPage> createState() => _RecoverPasswordPageState();
}

class _RecoverPasswordPageState extends State<RecoverPasswordPage> {
  final _identifierController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocConsumer<RecoverPasswordBloc, RecoverPasswordState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.error != current.error,
        listener: (context, state) {
          if (state.status == RecoverPasswordStatus.error &&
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
          final isLoading = state.status == RecoverPasswordStatus.loading;
          final isSuccess =
              state.status == RecoverPasswordStatus.success &&
              state.sentTarget != null;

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
                          child: isSuccess
                              ? RecoverPasswordSuccessView(
                                  sentTarget: state.sentTarget!,
                                  onReset: () {
                                    context.read<RecoverPasswordBloc>().add(
                                      const RecoverPasswordResetEvent(),
                                    );
                                  },
                                  onBackToLogin: () => context.pop(),
                                )
                              : Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Text(
                                      l10n.authRecoverTitle,
                                      style: AppTextStyle.bold20.copyWith(
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      l10n.authRecoverSubtitle,
                                      style: AppTextStyle.normal14.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    AuthTextField(
                                      controller: _identifierController,
                                      label: l10n.authInstitutionalEmailLabel,
                                      hintText: l10n.authEmailHint,
                                      prefixIcon: Icons.badge_outlined,
                                      keyboardType: TextInputType.emailAddress,
                                      textInputAction: TextInputAction.done,
                                      onChanged: (value) {
                                        context.read<RecoverPasswordBloc>().add(
                                          RecoverPasswordIdentifierChangedEvent(
                                            identifier: value,
                                          ),
                                        );
                                      },
                                      onSubmitted: (_) => _submit(context),
                                      suffixIcon: state.hasInput
                                          ? IconButton(
                                              icon: Icon(
                                                Icons.cancel,
                                                size: 18,
                                                color: colorScheme.outline,
                                              ),
                                              onPressed: () {
                                                _identifierController.clear();
                                                context
                                                    .read<RecoverPasswordBloc>()
                                                    .add(
                                                      const RecoverPasswordClearedEvent(),
                                                    );
                                              },
                                            )
                                          : null,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      state.identifierHint.localize(l10n),
                                      style: AppTextStyle.normal12.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                        fontSize: 11,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 48,
                                      child: FilledButton(
                                        onPressed: isLoading
                                            ? null
                                            : () => _submit(context),
                                        style: FilledButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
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
                                                    child:
                                                        CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          color: colorScheme
                                                              .onPrimary,
                                                        ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    l10n.authRecoverProcessing,
                                                    style: AppTextStyle.bold14,
                                                  ),
                                                ],
                                              )
                                            : Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    l10n.authRecoverSubmit,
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
                                    const SizedBox(height: 20),
                                    Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: colorScheme.surfaceContainer,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                              color: colorScheme
                                                  .surfaceContainerLowest,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Icon(
                                              Icons.support_agent,
                                              size: 18,
                                              color: colorScheme.primary,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Text.rich(
                                            TextSpan(
                                              text:
                                                  l10n.authRecoverSupportPrefix,
                                              style: AppTextStyle.normal12
                                                  .copyWith(
                                                    color:
                                                        colorScheme.onSurface,
                                                  ),
                                              children: [
                                                TextSpan(
                                                  text: l10n
                                                      .authRecoverSupportOffice,
                                                  style: AppTextStyle.bold12
                                                      .copyWith(
                                                        color:
                                                            colorScheme.primary,
                                                      ),
                                                ),
                                                TextSpan(
                                                  text: l10n
                                                      .authRecoverSupportSuffix,
                                                ),
                                              ],
                                            ),
                                          ).expanded(),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    TextButton.icon(
                                      onPressed: () => context.pop(),
                                      icon: const Icon(
                                        Icons.arrow_back,
                                        size: 18,
                                      ),
                                      label: Text(
                                        l10n.authBackToLogin,
                                        style: AppTextStyle.bold12.copyWith(
                                          color: colorScheme.primary,
                                        ),
                                      ),
                                    ).centered(),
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

  void _submit(BuildContext context) {
    context.read<RecoverPasswordBloc>().add(
      RecoverPasswordSubmittedEvent(identifier: _identifierController.text),
    );
  }
}
