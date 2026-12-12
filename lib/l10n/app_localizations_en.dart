// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Academic Life';

  @override
  String get disciplinesTitle => 'Disciplines';

  @override
  String get disciplinesSubtitle => 'Track your disciplines and grades';

  @override
  String get disciplinesCurrentSemester => '2024.2 - Current Semester';

  @override
  String get importAction => 'Import';

  @override
  String get newAction => 'New';

  @override
  String get homeNavDashboard => 'Home';

  @override
  String get homeNavDisciplines => 'Disciplines';

  @override
  String get homeNavSchedule => 'Schedule';

  @override
  String get homeNavFinance => 'Finance';

  @override
  String get homeNavProfile => 'Profile';

  @override
  String get homeBrandSubtitle => 'University Portal';

  @override
  String get homePlaceholderSubtitle => 'This section will be available soon.';

  @override
  String get authHeroTitle => 'Organize your semester with precision';

  @override
  String get authHeroSubtitle =>
      'Your academic routine, grades, and disciplines all in one place.';

  @override
  String get authOrContinueWith => 'OR CONTINUE WITH';

  @override
  String get authProviderGoogle => 'Google';

  @override
  String get authProviderApple => 'Apple';

  @override
  String get authSwitchAccount => 'Switch';

  @override
  String authRegistrationPrefix(String number) {
    return 'ID: $number';
  }

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authEmailHint => 'student@university.edu';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authRememberCredentials => 'Remember credentials on this device';

  @override
  String get authForgotPassword => 'Forgot your password?';

  @override
  String authLoginAs(String name) {
    return 'Sign in as $name';
  }

  @override
  String get authLoginSubmit => 'Sign in to Academic Life';

  @override
  String get authNewHere => 'New to Academic Life? ';

  @override
  String get authCreateAccountLink => 'Create your free account';

  @override
  String get authRegisterSuccess => 'Account Created Successfully!';

  @override
  String get authRegisterTitle => 'Create your account';

  @override
  String get authFullNameLabel => 'Full Name';

  @override
  String get authFullNameHint => 'Your first and last name';

  @override
  String get authConfirmPasswordLabel => 'Confirm Password';

  @override
  String get authTermsPrefix => 'I agree to the ';

  @override
  String get authTermsOfUse => 'Terms of Use';

  @override
  String get authTermsAnd => ' and ';

  @override
  String get authPrivacyPolicy => 'Privacy Policy';

  @override
  String get authRegisterLoading => 'Setting up your semester...';

  @override
  String get authRegisterSubmit => 'Create Academic Life Account';

  @override
  String get authAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get authSignInNow => 'Sign in now';

  @override
  String get authPasswordStrengthLabel => 'Password Strength';

  @override
  String get authPasswordStrengthEmpty => 'Enter a password';

  @override
  String get authPasswordStrengthWeak => 'Weak';

  @override
  String get authPasswordStrengthMedium => 'Medium';

  @override
  String get authPasswordStrengthStrong => 'Recommended';

  @override
  String get authRecoverTitle => 'Recover access password';

  @override
  String get authRecoverSubtitle =>
      'Enter the institutional email or registration number (ID) linked to your university account.';

  @override
  String get authInstitutionalEmailLabel => 'Institutional Email';

  @override
  String get authRecoverProcessing => 'Processing...';

  @override
  String get authRecoverSubmit => 'Send recovery instructions';

  @override
  String get authRecoverSupportPrefix => 'Need help? Contact the ';

  @override
  String get authRecoverSupportOffice => 'Academic Office';

  @override
  String get authRecoverSupportSuffix => ' of your campus.';

  @override
  String get authBackToLogin => 'Back to login';

  @override
  String get authRecoverSuccessTitle => 'Instructions Sent!';

  @override
  String get authRecoverSuccessBodyPrefix =>
      'Check the inbox of your institutional email linked to ';

  @override
  String get authRecoverLinkValidityTitle => 'Link valid for 30 minutes';

  @override
  String get authRecoverLinkValidityDescription =>
      'Don\'t forget to check your spam or promotions folder if you don\'t receive it within 2 minutes.';

  @override
  String get authRecoverResend => 'Resend or fix ID';

  @override
  String get authRecoverHintDefault => 'e.g., 2024.12345';

  @override
  String get authRecoverHintEmail => 'Email detected';

  @override
  String get authRecoverHintRa => 'Numeric ID detected';

  @override
  String get authErrorEmptyCredentials => 'Enter your email and password.';

  @override
  String get authErrorEmptyRequiredFields => 'Fill in all required fields.';

  @override
  String get authErrorPasswordsDoNotMatch => 'The passwords do not match.';

  @override
  String get authErrorTermsNotAccepted =>
      'You must agree to the Terms of Use and Privacy Policy.';

  @override
  String get authErrorEmptyIdentifier =>
      'Enter your institutional email or ID.';

  @override
  String get authErrorInvalidEmail => 'Enter a valid email address.';

  @override
  String get authErrorInvalidEmailForRecovery =>
      'Enter a valid email address to receive instructions.';

  @override
  String get authErrorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get authErrorUserNotFound => 'No account found with this email.';

  @override
  String get authErrorUserDisabled => 'This account has been disabled.';

  @override
  String get authErrorTooManyRequests =>
      'Too many attempts. Please wait a few minutes and try again.';

  @override
  String get authErrorNetwork => 'No connection. Check your internet.';

  @override
  String get authErrorSessionExpired =>
      'Your session has expired. Sign in again with email and password.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'An account with this email already exists.';

  @override
  String get authErrorWeakPassword =>
      'Password is too weak. Choose a stronger password.';

  @override
  String get authErrorAccountExistsWithDifferentCredential =>
      'An account already exists with this email using a different sign-in method.';

  @override
  String get authErrorOperationNotAllowed =>
      'This sign-in method is currently disabled.';

  @override
  String get authErrorRegisterNotAllowed =>
      'Email registration is currently disabled.';

  @override
  String get authErrorSavedCredentialFailed =>
      'Failed to sign in with saved credentials.';

  @override
  String get authErrorSocialLoginFailed =>
      'Could not sign in with your social account.';

  @override
  String get authErrorLoginFailed =>
      'Could not sign in. Check your credentials.';

  @override
  String get authErrorRegisterFailed =>
      'Could not create your account. Please try again.';

  @override
  String get authErrorRecoverFailed => 'Could not send recovery instructions.';
}
