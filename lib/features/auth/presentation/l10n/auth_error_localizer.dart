import 'package:academic_life/features/auth/domain/entities/auth_exception.dart';
import 'package:academic_life/l10n/app_localizations.dart';

enum AuthUiError {
  emptyCredentials,
  emptyRequiredFields,
  passwordsDoNotMatch,
  termsNotAccepted,
  emptyIdentifier,
  invalidEmail,
  invalidEmailForRecovery,
  invalidCredentials,
  userNotFound,
  userDisabled,
  tooManyRequests,
  network,
  sessionExpired,
  emailAlreadyInUse,
  weakPassword,
  accountExistsWithDifferentCredential,
  operationNotAllowed,
  registerNotAllowed,
  savedCredentialFailed,
  socialLoginFailed,
  loginFailed,
  registerFailed,
  recoverFailed;

  static AuthUiError fromLoginError(AuthErrorType type) => switch (type) {
    AuthErrorType.invalidEmail => AuthUiError.invalidEmail,
    AuthErrorType.invalidCredentials ||
    AuthErrorType.userNotFound => AuthUiError.invalidCredentials,
    AuthErrorType.userDisabled => AuthUiError.userDisabled,
    AuthErrorType.tooManyRequests => AuthUiError.tooManyRequests,
    AuthErrorType.network => AuthUiError.network,
    AuthErrorType.sessionExpired => AuthUiError.sessionExpired,
    AuthErrorType.accountExistsWithDifferentCredential =>
      AuthUiError.accountExistsWithDifferentCredential,
    AuthErrorType.operationNotAllowed => AuthUiError.operationNotAllowed,
    AuthErrorType.cancelled ||
    AuthErrorType.emailAlreadyInUse ||
    AuthErrorType.weakPassword ||
    AuthErrorType.unknown => AuthUiError.loginFailed,
  };

  static AuthUiError fromRegisterError(AuthErrorType type) => switch (type) {
    AuthErrorType.invalidEmail => AuthUiError.invalidEmail,
    AuthErrorType.emailAlreadyInUse => AuthUiError.emailAlreadyInUse,
    AuthErrorType.weakPassword => AuthUiError.weakPassword,
    AuthErrorType.network => AuthUiError.network,
    AuthErrorType.operationNotAllowed => AuthUiError.registerNotAllowed,
    _ => AuthUiError.registerFailed,
  };

  static AuthUiError fromRecoverError(AuthErrorType type) => switch (type) {
    AuthErrorType.invalidEmail => AuthUiError.invalidEmailForRecovery,
    AuthErrorType.userNotFound => AuthUiError.userNotFound,
    AuthErrorType.tooManyRequests => AuthUiError.tooManyRequests,
    AuthErrorType.network => AuthUiError.network,
    _ => AuthUiError.recoverFailed,
  };

  String localize(AppLocalizations l10n) => switch (this) {
    AuthUiError.emptyCredentials => l10n.authErrorEmptyCredentials,
    AuthUiError.emptyRequiredFields => l10n.authErrorEmptyRequiredFields,
    AuthUiError.passwordsDoNotMatch => l10n.authErrorPasswordsDoNotMatch,
    AuthUiError.termsNotAccepted => l10n.authErrorTermsNotAccepted,
    AuthUiError.emptyIdentifier => l10n.authErrorEmptyIdentifier,
    AuthUiError.invalidEmail => l10n.authErrorInvalidEmail,
    AuthUiError.invalidEmailForRecovery => l10n.authErrorInvalidEmailForRecovery,
    AuthUiError.invalidCredentials => l10n.authErrorInvalidCredentials,
    AuthUiError.userNotFound => l10n.authErrorUserNotFound,
    AuthUiError.userDisabled => l10n.authErrorUserDisabled,
    AuthUiError.tooManyRequests => l10n.authErrorTooManyRequests,
    AuthUiError.network => l10n.authErrorNetwork,
    AuthUiError.sessionExpired => l10n.authErrorSessionExpired,
    AuthUiError.emailAlreadyInUse => l10n.authErrorEmailAlreadyInUse,
    AuthUiError.weakPassword => l10n.authErrorWeakPassword,
    AuthUiError.accountExistsWithDifferentCredential =>
      l10n.authErrorAccountExistsWithDifferentCredential,
    AuthUiError.operationNotAllowed => l10n.authErrorOperationNotAllowed,
    AuthUiError.registerNotAllowed => l10n.authErrorRegisterNotAllowed,
    AuthUiError.savedCredentialFailed => l10n.authErrorSavedCredentialFailed,
    AuthUiError.socialLoginFailed => l10n.authErrorSocialLoginFailed,
    AuthUiError.loginFailed => l10n.authErrorLoginFailed,
    AuthUiError.registerFailed => l10n.authErrorRegisterFailed,
    AuthUiError.recoverFailed => l10n.authErrorRecoverFailed,
  };
}

enum RecoverIdentifierHint {
  defaultHint,
  emailDetected,
  raDetected;

  String localize(AppLocalizations l10n) => switch (this) {
    RecoverIdentifierHint.defaultHint => l10n.authRecoverHintDefault,
    RecoverIdentifierHint.emailDetected => l10n.authRecoverHintEmail,
    RecoverIdentifierHint.raDetected => l10n.authRecoverHintRa,
  };
}
