import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_bloc.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_event.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_state.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_benefits_section.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_billing_toggle.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_comparison_table.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_footer.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_free_card.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_premium_card.dart';
import 'package:academic_life/features/subscription/presentation/components/subscription_status_banner.dart';
import 'package:academic_life/features/subscription/presentation/l10n/subscription_error_localizer.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().add(const SubscriptionInitializedEvent());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isTablet = screenWidth >= 768;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: _buildAppBar(context, isTablet: isTablet),
      body: BlocConsumer<SubscriptionBloc, SubscriptionState>(
        listenWhen: (previous, current) =>
            previous.error != current.error ||
            previous.feedback != current.feedback,
        listener: (context, state) {
          final error = state.error;
          final feedback = state.feedback;

          if (error != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(error.localize(l10n)),
                  backgroundColor: colorScheme.error,
                ),
              );
            context.read<SubscriptionBloc>().add(
              const SubscriptionFeedbackClearedEvent(),
            );
          } else if (feedback != null) {
            final isSuccess =
                feedback == SubscriptionUiFeedback.purchaseSuccess;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(feedback.localize(l10n)),
                  backgroundColor: isSuccess
                      ? colorScheme.tertiary
                      : colorScheme.primary,
                ),
              );
            context.read<SubscriptionBloc>().add(
              const SubscriptionFeedbackClearedEvent(),
            );
          }
        },
        builder: (context, state) {
          if (state.status == SubscriptionPageStatus.loading &&
              state.products.isEmpty) {
            return const CircularProgressIndicator().centered();
          }

          if (state.status == SubscriptionPageStatus.error &&
              state.products.isEmpty) {
            return _SubscriptionErrorView(
              message:
                  (state.error ?? SubscriptionUiError.unknown).localize(l10n),
              onRetry: () {
                context.read<SubscriptionBloc>().add(
                  const SubscriptionInitializedEvent(),
                );
              },
            );
          }

          final discount = state.annualProduct?.discountPercentage ?? 20;
          final showBanner = state.isPremiumActive || state.isPurchasePending;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 32.0 : 16.0,
              vertical: isTablet ? 28.0 : 16.0,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SubscriptionBillingToggle(
                    selectedCycle: state.selectedBillingCycle,
                    discountPercentage: discount,
                    isTablet: isTablet,
                    onChanged: (cycle) {
                      context.read<SubscriptionBloc>().add(
                        SubscriptionBillingCycleChangedEvent(cycle),
                      );
                    },
                  ).centered(),
                  if (showBanner) ...[
                    SizedBox(height: isTablet ? 24.0 : 20.0),
                    SubscriptionStatusBanner(
                      isPending: state.isPurchasePending,
                    ),
                  ],
                  SizedBox(height: isTablet ? 32.0 : 24.0),
                  if (isTablet)
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SubscriptionFreeCard(
                            isTablet: true,
                            isPremiumActive: state.isPremiumActive,
                          ).expanded(),
                          const SizedBox(width: 24.0),
                          SubscriptionPremiumCard(
                            selectedCycle: state.selectedBillingCycle,
                            selectedProduct: state.selectedProduct,
                            monthlyProduct: state.monthlyProduct,
                            annualProduct: state.annualProduct,
                            isTablet: true,
                            isProcessing: state.isProcessing,
                            isPremiumActive: state.isPremiumActive,
                            isPurchasePending: state.isPurchasePending,
                            onSubscribe: () => _requestPurchase(context),
                          ).expanded(),
                        ],
                      ),
                    )
                  else ...[
                    SubscriptionPremiumCard(
                      selectedCycle: state.selectedBillingCycle,
                      selectedProduct: state.selectedProduct,
                      monthlyProduct: state.monthlyProduct,
                      annualProduct: state.annualProduct,
                      isTablet: false,
                      isProcessing: state.isProcessing,
                      isPremiumActive: state.isPremiumActive,
                      isPurchasePending: state.isPurchasePending,
                      onSubscribe: () => _requestPurchase(context),
                    ),
                    const SizedBox(height: 20.0),
                    SubscriptionFreeCard(
                      isTablet: false,
                      isPremiumActive: state.isPremiumActive,
                    ),
                  ],
                  SizedBox(height: isTablet ? 32.0 : 24.0),
                  SubscriptionComparisonTable(isTablet: isTablet),
                  SizedBox(height: isTablet ? 32.0 : 24.0),
                  SubscriptionBenefitsSection(isTablet: isTablet),
                  SizedBox(height: isTablet ? 28.0 : 20.0),
                  SubscriptionFooter(
                    isRestoring:
                        state.status == SubscriptionPageStatus.restoring,
                    onRestorePurchases: () {
                      context.read<SubscriptionBloc>().add(
                        const SubscriptionRestoreRequestedEvent(),
                      );
                    },
                  ),
                ],
              ),
            ).centered().safeArea(),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context, {
    required bool isTablet,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return AppBar(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: isTablet,
      title: Column(
        crossAxisAlignment: isTablet
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Text(
            l10n.subscriptionTitle,
            style: isTablet
                ? AppTextStyle.bold20.copyWith(color: colorScheme.onSurface)
                : AppTextStyle.bold16.copyWith(color: colorScheme.onSurface),
          ),
          Text(
            l10n.subscriptionSubtitle,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        if (!isTablet)
          Container(
            width: 32.0,
            height: 32.0,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person,
              size: 18.0,
              color: colorScheme.onPrimary,
            ),
          ).withPadding(const EdgeInsets.only(right: 16.0)),
      ],
    );
  }

  void _requestPurchase(BuildContext context) {
    context.read<SubscriptionBloc>().add(
      const SubscriptionPurchaseRequestedEvent(),
    );
  }
}

class _SubscriptionErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _SubscriptionErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error_outline, size: 48.0, color: colorScheme.error),
        const SizedBox(height: 12.0),
        Text(
          message,
          textAlign: TextAlign.center,
          style: AppTextStyle.normal14.copyWith(color: colorScheme.onSurface),
        ),
        const SizedBox(height: 16.0),
        FilledButton(
          onPressed: onRetry,
          child: Text(l10n.subscriptionRetryAction, style: AppTextStyle.bold14),
        ),
      ],
    ).withPadding(const EdgeInsets.all(24.0)).centered();
  }
}
