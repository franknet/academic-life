import 'package:academic_life/features/disciplines/domain/entities/discipline_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum DisciplineUiError {
  unauthenticated,
  loadFailed,
  saveFailed,
  updateFailed,
  deleteFailed,
  unknown;

  static DisciplineUiError fromException(DisciplineErrorType type) =>
      switch (type) {
        DisciplineErrorType.unauthenticated =>
          DisciplineUiError.unauthenticated,
        DisciplineErrorType.loadFailed => DisciplineUiError.loadFailed,
        DisciplineErrorType.saveFailed => DisciplineUiError.saveFailed,
        DisciplineErrorType.updateFailed => DisciplineUiError.updateFailed,
        DisciplineErrorType.deleteFailed => DisciplineUiError.deleteFailed,
        DisciplineErrorType.unknown => DisciplineUiError.unknown,
      };

  String localize(AppLocalizations l10n) => switch (this) {
    DisciplineUiError.unauthenticated => l10n.disciplinesErrorUnauthenticated,
    DisciplineUiError.loadFailed => l10n.disciplinesErrorLoadFailed,
    DisciplineUiError.saveFailed => l10n.disciplinesErrorSaveFailed,
    DisciplineUiError.updateFailed => l10n.disciplinesErrorUpdateFailed,
    DisciplineUiError.deleteFailed => l10n.disciplinesErrorDeleteFailed,
    DisciplineUiError.unknown => l10n.disciplinesErrorUnknown,
  };
}
