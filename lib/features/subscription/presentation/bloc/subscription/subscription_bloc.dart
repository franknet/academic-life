import 'dart:async';

import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:academic_life/features/subscription/domain/entities/subscription_purchase_entity.dart';
import 'package:academic_life/features/subscription/domain/usecases/complete_subscription_purchase_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/get_subscription_products_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/purchase_subscription_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/restore_subscriptions_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/save_subscription_purchase_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_active_subscription_use_case.dart';
import 'package:academic_life/features/subscription/domain/usecases/watch_purchase_updates_use_case.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_event.dart';
import 'package:academic_life/features/subscription/presentation/bloc/subscription/subscription_state.dart';
import 'package:academic_life/features/subscription/presentation/l10n/subscription_error_localizer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final GetSubscriptionProductsUseCase getSubscriptionProductsUseCase;
  final PurchaseSubscriptionUseCase purchaseSubscriptionUseCase;
  final RestoreSubscriptionsUseCase restoreSubscriptionsUseCase;
  final WatchPurchaseUpdatesUseCase watchPurchaseUpdatesUseCase;
  final CompleteSubscriptionPurchaseUseCase completeSubscriptionPurchaseUseCase;
  final SaveSubscriptionPurchaseUseCase saveSubscriptionPurchaseUseCase;
  final WatchActiveSubscriptionUseCase watchActiveSubscriptionUseCase;

  StreamSubscription<SubscriptionPurchaseEntity>? _purchaseUpdatesSub;
  StreamSubscription<SubscriptionPurchaseEntity?>? _activeSubscriptionSub;

  SubscriptionBloc({
    required this.getSubscriptionProductsUseCase,
    required this.purchaseSubscriptionUseCase,
    required this.restoreSubscriptionsUseCase,
    required this.watchPurchaseUpdatesUseCase,
    required this.completeSubscriptionPurchaseUseCase,
    required this.saveSubscriptionPurchaseUseCase,
    required this.watchActiveSubscriptionUseCase,
  }) : super(const SubscriptionState()) {
    on<SubscriptionInitializedEvent>(_onInitialized);
    on<SubscriptionBillingCycleChangedEvent>(_onBillingCycleChanged);
    on<SubscriptionPurchaseRequestedEvent>(_onPurchaseRequested);
    on<SubscriptionRestoreRequestedEvent>(_onRestoreRequested);
    on<SubscriptionPurchaseUpdatedEvent>(_onPurchaseUpdated);
    on<SubscriptionActivePurchaseChangedEvent>(_onActivePurchaseChanged);
    on<SubscriptionFeedbackClearedEvent>(_onFeedbackCleared);
  }

  void _ensureListenersAttached() {
    _purchaseUpdatesSub ??= watchPurchaseUpdatesUseCase().listen(
      (purchase) => add(SubscriptionPurchaseUpdatedEvent(purchase)),
      onError: (_) {
        add(
          SubscriptionPurchaseUpdatedEvent(
            SubscriptionPurchaseEntity(
              productId: state.selectedProduct?.id ?? '',
              userId: '',
              status: SubscriptionPurchaseStatus.error,
              platform: 'unknown',
              updatedAt: DateTime.now().toUtc(),
            ),
          ),
        );
      },
    );

    _activeSubscriptionSub ??= watchActiveSubscriptionUseCase().listen(
      (purchase) => add(SubscriptionActivePurchaseChangedEvent(purchase)),
    );
  }

  Future<void> _onInitialized(
    SubscriptionInitializedEvent event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(
      state.copyWith(
        status: SubscriptionPageStatus.loading,
        clearError: true,
        clearFeedback: true,
      ),
    );

    _ensureListenersAttached();

    try {
      final products = await getSubscriptionProductsUseCase();
      emit(
        state.copyWith(
          status: state.isPremiumActive
              ? SubscriptionPageStatus.purchased
              : (state.isPurchasePending
                    ? SubscriptionPageStatus.pending
                    : SubscriptionPageStatus.loaded),
          products: products,
          isStoreAvailable: true,
          clearError: true,
        ),
      );
    } on SubscriptionException catch (e) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          isStoreAvailable: e.type != SubscriptionErrorType.storeUnavailable,
          error: SubscriptionUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.unknown,
        ),
      );
    }
  }

  void _onBillingCycleChanged(
    SubscriptionBillingCycleChangedEvent event,
    Emitter<SubscriptionState> emit,
  ) {
    emit(
      state.copyWith(
        selectedBillingCycle: event.billingCycle,
        clearError: true,
        clearFeedback: true,
      ),
    );
  }

  Future<void> _onPurchaseRequested(
    SubscriptionPurchaseRequestedEvent event,
    Emitter<SubscriptionState> emit,
  ) async {
    final product = state.selectedProduct;
    if (product == null) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.productsNotFound,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: SubscriptionPageStatus.purchasing,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await purchaseSubscriptionUseCase(product);
    } on SubscriptionException catch (e) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.purchaseFailed,
        ),
      );
    }
  }

  Future<void> _onRestoreRequested(
    SubscriptionRestoreRequestedEvent event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(
      state.copyWith(
        status: SubscriptionPageStatus.restoring,
        clearError: true,
        clearFeedback: true,
      ),
    );

    try {
      await restoreSubscriptionsUseCase();
      emit(
        state.copyWith(
          status: state.isPremiumActive
              ? SubscriptionPageStatus.purchased
              : SubscriptionPageStatus.loaded,
          feedback: SubscriptionUiFeedback.restoreCompleted,
        ),
      );
    } on SubscriptionException catch (e) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.restoreFailed,
        ),
      );
    }
  }

  Future<void> _onPurchaseUpdated(
    SubscriptionPurchaseUpdatedEvent event,
    Emitter<SubscriptionState> emit,
  ) async {
    final purchase = event.purchase;

    try {
      switch (purchase.status) {
        case SubscriptionPurchaseStatus.pending:
          await saveSubscriptionPurchaseUseCase(purchase);
          emit(
            state.copyWith(
              status: SubscriptionPageStatus.pending,
              activeSubscription: purchase,
              feedback: SubscriptionUiFeedback.purchasePending,
              clearError: true,
            ),
          );
        case SubscriptionPurchaseStatus.purchased:
        case SubscriptionPurchaseStatus.restored:
          await saveSubscriptionPurchaseUseCase(purchase);
          if (purchase.pendingCompletePurchase) {
            await completeSubscriptionPurchaseUseCase(purchase);
          }
          emit(
            state.copyWith(
              status: SubscriptionPageStatus.purchased,
              activeSubscription: purchase,
              feedback:
                  purchase.status == SubscriptionPurchaseStatus.restored
                  ? SubscriptionUiFeedback.restoreCompleted
                  : SubscriptionUiFeedback.purchaseSuccess,
              clearError: true,
            ),
          );
        case SubscriptionPurchaseStatus.canceled:
          if (purchase.pendingCompletePurchase) {
            await completeSubscriptionPurchaseUseCase(purchase);
          }
          emit(
            state.copyWith(
              status: SubscriptionPageStatus.loaded,
              feedback: SubscriptionUiFeedback.purchaseCanceled,
              clearError: true,
            ),
          );
        case SubscriptionPurchaseStatus.error:
          if (purchase.pendingCompletePurchase) {
            await completeSubscriptionPurchaseUseCase(purchase);
          }
          emit(
            state.copyWith(
              status: SubscriptionPageStatus.error,
              error: SubscriptionUiError.purchaseFailed,
            ),
          );
      }
    } on SubscriptionException catch (e) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.fromException(e.type),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SubscriptionPageStatus.error,
          error: SubscriptionUiError.unknown,
        ),
      );
    }
  }

  void _onActivePurchaseChanged(
    SubscriptionActivePurchaseChangedEvent event,
    Emitter<SubscriptionState> emit,
  ) {
    final purchase = event.purchase;
    if (purchase == null) {
      emit(state.copyWith(clearActiveSubscription: true));
      return;
    }

    final resolvedStatus = switch (purchase.status) {
      SubscriptionPurchaseStatus.purchased ||
      SubscriptionPurchaseStatus.restored => SubscriptionPageStatus.purchased,
      SubscriptionPurchaseStatus.pending => SubscriptionPageStatus.pending,
      _ => state.status,
    };

    emit(
      state.copyWith(
        status: state.isProcessing ? state.status : resolvedStatus,
        activeSubscription: purchase,
      ),
    );
  }

  void _onFeedbackCleared(
    SubscriptionFeedbackClearedEvent event,
    Emitter<SubscriptionState> emit,
  ) {
    emit(state.copyWith(clearError: true, clearFeedback: true));
  }

  @override
  Future<void> close() async {
    await _purchaseUpdatesSub?.cancel();
    await _activeSubscriptionSub?.cancel();
    return super.close();
  }
}
