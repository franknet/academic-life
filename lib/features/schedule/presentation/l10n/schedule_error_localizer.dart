import 'package:academic_life/features/schedule/domain/entities/schedule_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum ScheduleUiError {
  unauthenticated,
  loadFailed,
  saveFailed,
  updateFailed,
  deleteFailed,
  unknown;

  static ScheduleUiError fromException(ScheduleErrorType type) =>
      switch (type) {
        ScheduleErrorType.unauthenticated => ScheduleUiError.unauthenticated,
        ScheduleErrorType.loadFailed => ScheduleUiError.loadFailed,
        ScheduleErrorType.saveFailed => ScheduleUiError.saveFailed,
        ScheduleErrorType.updateFailed => ScheduleUiError.updateFailed,
        ScheduleErrorType.deleteFailed => ScheduleUiError.deleteFailed,
        ScheduleErrorType.unknown => ScheduleUiError.unknown,
      };

  String localize(AppLocalizations l10n) => switch (this) {
    ScheduleUiError.unauthenticated => l10n.scheduleErrorUnauthenticated,
    ScheduleUiError.loadFailed => l10n.scheduleErrorLoadFailed,
    ScheduleUiError.saveFailed => l10n.scheduleErrorSaveFailed,
    ScheduleUiError.updateFailed => l10n.scheduleErrorUpdateFailed,
    ScheduleUiError.deleteFailed => l10n.scheduleErrorDeleteFailed,
    ScheduleUiError.unknown => l10n.scheduleErrorUnknown,
  };
}

enum ScheduleUiFeedback {
  added,
  updated,
  deleted;

  String localize(AppLocalizations l10n) => switch (this) {
    ScheduleUiFeedback.added => l10n.scheduleFeedbackAdded,
    ScheduleUiFeedback.updated => l10n.scheduleFeedbackUpdated,
    ScheduleUiFeedback.deleted => l10n.scheduleFeedbackDeleted,
  };
}
