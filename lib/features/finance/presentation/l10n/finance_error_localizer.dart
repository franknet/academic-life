import 'package:academic_life/features/finance/domain/entities/finance_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum FinanceUiError {
  unauthenticated,
  loadFailed,
  saveFailed,
  updateFailed,
  deleteFailed,
  unknown;

  static FinanceUiError fromException(FinanceErrorType type) => switch (type) {
    FinanceErrorType.unauthenticated => FinanceUiError.unauthenticated,
    FinanceErrorType.loadFailed => FinanceUiError.loadFailed,
    FinanceErrorType.saveFailed => FinanceUiError.saveFailed,
    FinanceErrorType.updateFailed => FinanceUiError.updateFailed,
    FinanceErrorType.deleteFailed => FinanceUiError.deleteFailed,
    FinanceErrorType.unknown => FinanceUiError.unknown,
  };

  String localize(AppLocalizations l10n) => switch (this) {
    FinanceUiError.unauthenticated => l10n.financeErrorUnauthenticated,
    FinanceUiError.loadFailed => l10n.financeErrorLoadFailed,
    FinanceUiError.saveFailed => l10n.financeErrorSaveFailed,
    FinanceUiError.updateFailed => l10n.financeErrorUpdateFailed,
    FinanceUiError.deleteFailed => l10n.financeErrorDeleteFailed,
    FinanceUiError.unknown => l10n.financeErrorUnknown,
  };
}

enum FinanceUiFeedback {
  added,
  updated,
  deleted;

  String localize(AppLocalizations l10n) => switch (this) {
    FinanceUiFeedback.added => l10n.financeFeedbackAdded,
    FinanceUiFeedback.updated => l10n.financeFeedbackUpdated,
    FinanceUiFeedback.deleted => l10n.financeFeedbackDeleted,
  };
}
