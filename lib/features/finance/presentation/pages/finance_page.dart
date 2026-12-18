import 'package:academic_life/core/extensions/widget_extensions.dart';
import 'package:academic_life/di/dependecies_manager.dart';
import 'package:academic_life/features/finance/domain/entities/payment_entity.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_bloc.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_event.dart';
import 'package:academic_life/features/finance/presentation/bloc/finance/finance_state.dart';
import 'package:academic_life/features/finance/presentation/bloc/payment_detail/finance_payment_detail_bloc.dart';
import 'package:academic_life/features/finance/presentation/components/finance_empty_state.dart';
import 'package:academic_life/features/finance/presentation/components/finance_filter_bar.dart';
import 'package:academic_life/features/finance/presentation/components/finance_kpi_grid.dart';
import 'package:academic_life/features/finance/presentation/components/finance_payment_card.dart';
import 'package:academic_life/features/finance/presentation/components/finance_payment_form_dialog.dart';
import 'package:academic_life/features/finance/presentation/components/finance_payments_table.dart';
import 'package:academic_life/features/finance/presentation/l10n/finance_error_localizer.dart';
import 'package:academic_life/features/finance/presentation/pages/finance_payment_detail_page.dart';
import 'package:academic_life/l10n/app_localizations.dart';
import 'package:academic_life/main_navigation.dart';
import 'package:academic_life/ui/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends State<FinancePage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<FinanceBloc>().add(const FinanceInitializedEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final isTablet = MediaQuery.sizeOf(context).width >= 900;

    return BlocConsumer<FinanceBloc, FinanceState>(
      listenWhen: (previous, current) =>
          previous.error != current.error ||
          previous.errorMessage != current.errorMessage ||
          previous.feedback != current.feedback,
      listener: (context, state) {
        final error = state.error;
        final feedback = state.feedback;

        if (error != null) {
          final text =
              (state.errorMessage != null && state.errorMessage!.isNotEmpty)
              ? state.errorMessage!
              : error.localize(l10n);
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(text), backgroundColor: colorScheme.error),
            );
          context.read<FinanceBloc>().add(const FinanceFeedbackClearedEvent());
        } else if (feedback != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(feedback.localize(l10n)),
                backgroundColor: colorScheme.tertiary,
              ),
            );
          context.read<FinanceBloc>().add(const FinanceFeedbackClearedEvent());
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: isTablet
              ? _buildTabletAppBar(context, state)
              : _buildMobileAppBar(context),
          body: _buildBody(context, state, isTablet: isTablet),
        );
      },
    );
  }

  PreferredSizeWidget _buildMobileAppBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      title: Row(
        children: [
          Container(
            width: 36.0,
            height: 36.0,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(Icons.school, size: 20.0, color: colorScheme.primary),
          ),
          const SizedBox(width: 10.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appTitle.toUpperCase(),
                style: AppTextStyle.bold12.copyWith(
                  fontSize: 11.0,
                  color: colorScheme.primary,
                ),
              ),
              Text(
                l10n.financeTitle,
                style: AppTextStyle.bold18.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildTabletAppBar(
    BuildContext context,
    FinanceState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final semester = state.summary?.currentSemesterLabel;

    return AppBar(
      backgroundColor: colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 80.0,
      centerTitle: false,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.financeTitle,
            style: AppTextStyle.bold22.copyWith(color: colorScheme.onSurface),
          ),
          const SizedBox(height: 2.0),
          Text(
            l10n.financeTabletSubtitle,
            style: AppTextStyle.normal12.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        if (semester != null && semester.isNotEmpty)
          Container(
            margin: const EdgeInsets.symmetric(vertical: 18.0),
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.school, size: 18.0, color: colorScheme.primary),
                const SizedBox(width: 8.0),
                Text(
                  semester,
                  style: AppTextStyle.bold12.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(width: 10.0),
        OutlinedButton.icon(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerLowest,
            foregroundColor: colorScheme.onSurface,
            side: BorderSide(color: colorScheme.outlineVariant),
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 10.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          icon: const Icon(Icons.upload, size: 18.0),
          label: Text(l10n.financeImportAction, style: AppTextStyle.bold12),
        ),
        const SizedBox(width: 10.0),
        FilledButton.icon(
          onPressed: () => _openNewPayment(context, isTablet: true),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 10.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          icon: const Icon(Icons.add, size: 18.0),
          label: Text(l10n.financeNewAction, style: AppTextStyle.bold12),
        ).withPadding(const EdgeInsets.only(right: 24.0)),
      ],
    );
  }

  Widget _buildBody(
    BuildContext context,
    FinanceState state, {
    required bool isTablet,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    if (state.status == FinancePageStatus.loading && state.payments.isEmpty) {
      return const CircularProgressIndicator().centered();
    }

    if (state.status == FinancePageStatus.error && state.payments.isEmpty) {
      final message =
          (state.errorMessage != null && state.errorMessage!.isNotEmpty)
          ? state.errorMessage!
          : (state.error ?? FinanceUiError.loadFailed).localize(l10n);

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
            onPressed: () => context.read<FinanceBloc>().add(
              const FinanceInitializedEvent(),
            ),
            child: Text(
              l10n.subscriptionRetryAction,
              style: AppTextStyle.bold14,
            ),
          ),
        ],
      ).withPadding(const EdgeInsets.all(24.0)).centered();
    }

    if (isTablet) {
      return _buildTabletBody(context, state);
    }
    return _buildMobileBody(context, state);
  }

  Widget _buildMobileBody(BuildContext context, FinanceState state) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final hasNoPayments = state.payments.isEmpty;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title & quick actions
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.financeTitle,
                    style: AppTextStyle.bold24.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    l10n.financeMobileSubtitle,
                    style: AppTextStyle.normal12.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ).expanded(),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.surfaceContainerLowest,
                  foregroundColor: colorScheme.primary,
                  side: BorderSide(
                    color: colorScheme.primary.withValues(alpha: 0.25),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                tooltip: l10n.financeImportTooltip,
                icon: const Icon(Icons.upload, size: 18.0),
                onPressed: () {},
              ),
              const SizedBox(width: 6.0),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                tooltip: l10n.financeAddTooltip,
                icon: const Icon(Icons.add, size: 18.0),
                onPressed: () => _openNewPayment(context, isTablet: false),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          FinanceKpiGrid(summary: state.summary, isTablet: false),
          const SizedBox(height: 16.0),
          FinanceFilterBar(
            searchController: _searchController,
            activeFilter: state.activeFilter,
            serverFilters: state.summary?.filters ?? const [],
            isTablet: false,
            onSearchChanged: (query) => context.read<FinanceBloc>().add(
              FinanceSearchChangedEvent(query),
            ),
            onFilterSelected: (filter) => context.read<FinanceBloc>().add(
              FinanceFilterChangedEvent(filter),
            ),
          ),
          const SizedBox(height: 18.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.financeListTitle,
                style: AppTextStyle.bold16.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                l10n.financeRecordsCount(state.filteredPayments.length),
                style: AppTextStyle.normal12.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ).withPadding(const EdgeInsets.symmetric(horizontal: 4.0)),
          const SizedBox(height: 10.0),
          if (hasNoPayments)
            FinanceEmptyState(
              isTablet: false,
              onImportPortal: () {},
              onAddPayment: () => _openNewPayment(context, isTablet: false),
            )
          else if (state.filteredPayments.isEmpty)
            _buildEmptySearchCard(context, l10n)
          else
            ...state.filteredPayments.map(
              (payment) => FinancePaymentCard(
                payment: payment,
                onTap: () =>
                    _openPaymentDetail(context, payment, isTablet: false),
              ).withPadding(const EdgeInsets.only(bottom: 10.0)),
            ),
        ],
      ).safeArea(),
    );
  }

  Widget _buildTabletBody(BuildContext context, FinanceState state) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final hasNoPayments = state.payments.isEmpty;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FinanceKpiGrid(summary: state.summary, isTablet: true),
            const SizedBox(height: 24.0),
            Container(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Text(
                              l10n.financeHistoryTitle,
                              style: AppTextStyle.bold18.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 3.0,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainer,
                                borderRadius: BorderRadius.circular(9999.0),
                              ),
                              child: Text(
                                l10n.financeRecordsCount(
                                  state.filteredPayments.length,
                                ),
                                style: AppTextStyle.bold12.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        FinanceFilterBar(
                          searchController: _searchController,
                          activeFilter: state.activeFilter,
                          serverFilters: state.summary?.filters ?? const [],
                          isTablet: true,
                          onSearchChanged: (query) => context
                              .read<FinanceBloc>()
                              .add(FinanceSearchChangedEvent(query)),
                          onFilterSelected: (filter) => context
                              .read<FinanceBloc>()
                              .add(FinanceFilterChangedEvent(filter)),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    height: 1.0,
                    color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                  if (hasNoPayments)
                    FinanceEmptyState(
                      isTablet: true,
                      onImportPortal: () {},
                      onAddPayment: () =>
                          _openNewPayment(context, isTablet: true),
                    )
                  else if (state.filteredPayments.isEmpty)
                    _buildEmptySearchCard(context, l10n)
                  else
                    FinancePaymentsTable(
                      payments: state.filteredPayments,
                      onSelectPayment: (payment) =>
                          _openPaymentDetail(context, payment, isTablet: true),
                    ),
                ],
              ),
            ),
          ],
        ),
      ).centered(),
    );
  }

  Widget _buildEmptySearchCard(BuildContext context, AppLocalizations l10n) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Text(
        l10n.financeNoFilterResults,
        textAlign: TextAlign.center,
        style: AppTextStyle.normal14.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  void _openNewPayment(BuildContext context, {required bool isTablet}) {
    final bloc = context.read<FinanceBloc>();
    FinancePaymentFormDialog.show(
      context,
      isTablet: isTablet,
      onSubmit: (payment) => bloc.add(FinancePaymentAddedEvent(payment)),
    );
  }

  void _openPaymentDetail(
    BuildContext context,
    PaymentEntity payment, {
    required bool isTablet,
  }) {
    if (isTablet) {
      showDialog<void>(
        context: context,
        builder: (_) => BlocProvider(
          create: (_) => DependenciesManager.instance
              .getWithParam<FinancePaymentDetailBloc, PaymentEntity>(payment),
          child: const FinancePaymentDetailPage(isTablet: true),
        ),
      );
      return;
    }

    context.push(MainNavigation.financePaymentDetail, extra: payment);
  }
}
