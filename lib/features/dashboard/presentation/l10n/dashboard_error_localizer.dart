import 'package:academic_life/features/dashboard/domain/entities/dashboard_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum DashboardUiError {
  unauthenticated,
  loadFailed,
  unknown;

  static DashboardUiError fromException(DashboardErrorType type) =>
      switch (type) {
        DashboardErrorType.unauthenticated => DashboardUiError.unauthenticated,
        DashboardErrorType.loadFailed => DashboardUiError.loadFailed,
        DashboardErrorType.unknown => DashboardUiError.unknown,
      };

  String localize(AppLocalizations l10n) => switch (this) {
    DashboardUiError.unauthenticated => l10n.dashboardErrorUnauthenticated,
    DashboardUiError.loadFailed => l10n.dashboardErrorLoadFailed,
    DashboardUiError.unknown => l10n.dashboardErrorUnknown,
  };
}
