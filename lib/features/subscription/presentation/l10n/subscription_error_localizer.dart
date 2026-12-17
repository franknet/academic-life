import 'package:academic_life/features/subscription/domain/entities/subscription_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum SubscriptionUiError {
  storeUnavailable,
  productsNotFound,
  purchaseFailed,
  purchaseCanceled,
  restoreFailed,
  unauthenticated,
  persistenceFailed,
  unknown;

  static SubscriptionUiError fromException(SubscriptionErrorType type) =>
      switch (type) {
        SubscriptionErrorType.storeUnavailable =>
          SubscriptionUiError.storeUnavailable,
        SubscriptionErrorType.productsNotFound =>
          SubscriptionUiError.productsNotFound,
        SubscriptionErrorType.purchaseFailed =>
          SubscriptionUiError.purchaseFailed,
        SubscriptionErrorType.purchaseCanceled =>
          SubscriptionUiError.purchaseCanceled,
        SubscriptionErrorType.restoreFailed =>
          SubscriptionUiError.restoreFailed,
        SubscriptionErrorType.unauthenticated =>
          SubscriptionUiError.unauthenticated,
        SubscriptionErrorType.persistenceFailed =>
          SubscriptionUiError.persistenceFailed,
        SubscriptionErrorType.unknown => SubscriptionUiError.unknown,
      };

  String localize(AppLocalizations l10n) => switch (this) {
    SubscriptionUiError.storeUnavailable =>
      l10n.subscriptionErrorStoreUnavailable,
    SubscriptionUiError.productsNotFound =>
      l10n.subscriptionErrorProductsNotFound,
    SubscriptionUiError.purchaseFailed => l10n.subscriptionErrorPurchaseFailed,
    SubscriptionUiError.purchaseCanceled =>
      l10n.subscriptionFeedbackPurchaseCanceled,
    SubscriptionUiError.restoreFailed => l10n.subscriptionErrorRestoreFailed,
    SubscriptionUiError.unauthenticated =>
      l10n.subscriptionErrorUnauthenticated,
    SubscriptionUiError.persistenceFailed =>
      l10n.subscriptionErrorPersistenceFailed,
    SubscriptionUiError.unknown => l10n.subscriptionErrorUnknown,
  };
}

enum SubscriptionUiFeedback {
  purchaseSuccess,
  purchasePending,
  purchaseCanceled,
  restoreCompleted;

  String localize(AppLocalizations l10n) => switch (this) {
    SubscriptionUiFeedback.purchaseSuccess =>
      l10n.subscriptionFeedbackPurchaseSuccess,
    SubscriptionUiFeedback.purchasePending =>
      l10n.subscriptionFeedbackPurchasePending,
    SubscriptionUiFeedback.purchaseCanceled =>
      l10n.subscriptionFeedbackPurchaseCanceled,
    SubscriptionUiFeedback.restoreCompleted =>
      l10n.subscriptionFeedbackRestoreCompleted,
  };
}
