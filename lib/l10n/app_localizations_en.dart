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

  @override
  String get subscriptionTitle => 'Choose your plan';

  @override
  String get subscriptionSubtitle =>
      'Take more control over your academic life.';

  @override
  String get subscriptionBillingMonthly => 'Monthly';

  @override
  String get subscriptionBillingAnnual => 'Annual';

  @override
  String subscriptionAnnualDiscountBadge(int percent) {
    return '-$percent%';
  }

  @override
  String subscriptionAnnualSavingsBadge(int percent) {
    return 'Save $percent%';
  }

  @override
  String subscriptionAnnualSavingsNote(int percent) {
    return 'Save $percent% by choosing the annual plan';
  }

  @override
  String get subscriptionFreeTitle => 'Free';

  @override
  String get subscriptionFreeBadge => 'Basic';

  @override
  String get subscriptionFreeSubtitle =>
      'The essentials to organize your academic life.';

  @override
  String get subscriptionFreePrice => 'Free';

  @override
  String get subscriptionFreePriceNote => 'Forever, no credit card required';

  @override
  String get subscriptionCurrentPlan => 'Current plan';

  @override
  String get subscriptionBasicPlanLabel => 'Basic plan';

  @override
  String get subscriptionFreeFeatureManualDisciplines =>
      'Manual discipline registration';

  @override
  String get subscriptionFreeFeatureGrades => 'Grades and assessments tracking';

  @override
  String get subscriptionFreeFeatureCalculator => 'Basic grade calculator';

  @override
  String get subscriptionFreeFeatureCalendar => 'Academic calendar';

  @override
  String get subscriptionFreeFeaturePayments => 'Basic payment tracking';

  @override
  String get subscriptionFreeFeatureDashboard => 'Basic academic dashboard';

  @override
  String get subscriptionPremiumTitle => 'Premium';

  @override
  String get subscriptionMostPopular => 'Most popular';

  @override
  String get subscriptionPremiumSubtitle =>
      'Get a complete view of your academic journey.';

  @override
  String get subscriptionPeriodYear => '/year';

  @override
  String get subscriptionPeriodMonth => '/month';

  @override
  String subscriptionAnnualSubnote(String monthlyPrice) {
    return 'or $monthlyPrice/month on the monthly plan';
  }

  @override
  String subscriptionMonthlySubnote(String annualPrice, int percent) {
    return 'or $annualPrice/year on the annual plan (save $percent%)';
  }

  @override
  String get subscriptionSubscribeCta => 'Subscribe to Premium';

  @override
  String get subscriptionProcessingCta => 'Processing...';

  @override
  String get subscriptionPendingCta => 'Payment pending';

  @override
  String get subscriptionPremiumFeatureAllFree => 'Everything in the Free plan';

  @override
  String get subscriptionPremiumFeatureAutoImport =>
      'Automatic import from university portal';

  @override
  String get subscriptionPremiumFeatureSync =>
      'Disciplines and grades synchronization';

  @override
  String get subscriptionPremiumFeatureAdvancedCharts =>
      'Advanced academic performance charts';

  @override
  String get subscriptionPremiumFeatureCourseHistory =>
      'Course progression history';

  @override
  String get subscriptionPremiumFeatureFinancialReports =>
      'Financial analyses and reports';

  @override
  String get subscriptionPremiumFeatureAdvancedIndicators =>
      'Advanced performance indicators';

  @override
  String get subscriptionPremiumFeatureAdFree => 'Ad-free experience';

  @override
  String get subscriptionComparisonTitle => 'Feature comparison';

  @override
  String get subscriptionComparisonSubtitle =>
      'See in detail what each plan offers for your routine.';

  @override
  String get subscriptionComparisonFeatureColumn => 'Feature';

  @override
  String get subscriptionComparisonAutoImport => 'Automatic import';

  @override
  String get subscriptionComparisonAdvancedAnalytics => 'Advanced analytics';

  @override
  String get subscriptionComparisonAcademicHistory => 'Academic history';

  @override
  String get subscriptionComparisonFinancialReports => 'Financial reports';

  @override
  String get subscriptionComparisonAdFree => 'Ad-free experience';

  @override
  String get subscriptionBenefitsTitle => 'Why choose Premium?';

  @override
  String get subscriptionBenefitSmartImportTitle => 'Smart import';

  @override
  String get subscriptionBenefitSmartImportDescription =>
      'Save time by automatically importing your academic data.';

  @override
  String get subscriptionBenefitPerformanceTitle => 'Academic performance';

  @override
  String get subscriptionBenefitPerformanceDescription =>
      'Track your progress and identify opportunities to improve.';

  @override
  String get subscriptionBenefitFinanceTitle => 'Financial control';

  @override
  String get subscriptionBenefitFinanceDescription =>
      'Get a complete view of your university-related expenses.';

  @override
  String get subscriptionCancelAnytime => 'Cancel anytime.';

  @override
  String get subscriptionTermsOfUse => 'Terms of use';

  @override
  String get subscriptionPrivacyPolicy => 'Privacy policy';

  @override
  String get subscriptionRestorePurchases => 'Restore purchases';

  @override
  String get subscriptionStoreProcessedNotice =>
      'Subscriptions are processed by the app store.';

  @override
  String get subscriptionRetryAction => 'Try again';

  @override
  String get subscriptionStatusPendingBanner =>
      'Your purchase is awaiting store confirmation. Your Premium access will be unlocked once approved.';

  @override
  String get subscriptionStatusActiveBanner =>
      'You already have an active Premium subscription on this account.';

  @override
  String get subscriptionFeedbackPurchaseSuccess =>
      'Premium subscription activated successfully!';

  @override
  String get subscriptionFeedbackPurchasePending =>
      'Purchase recorded as pending. Waiting for store confirmation.';

  @override
  String get subscriptionFeedbackPurchaseCanceled => 'Purchase canceled.';

  @override
  String get subscriptionFeedbackRestoreCompleted =>
      'Purchase restoration completed.';

  @override
  String get subscriptionErrorStoreUnavailable =>
      'The app store is not available on this device.';

  @override
  String get subscriptionErrorProductsNotFound =>
      'No subscription plans were found in the store.';

  @override
  String get subscriptionErrorPurchaseFailed =>
      'Could not complete your subscription. Please try again.';

  @override
  String get subscriptionErrorRestoreFailed =>
      'Could not restore your purchases.';

  @override
  String get subscriptionErrorUnauthenticated =>
      'You must be signed in to subscribe.';

  @override
  String get subscriptionErrorPersistenceFailed =>
      'Your purchase was processed, but failed to save to the database.';

  @override
  String get subscriptionErrorUnknown =>
      'An unexpected subscription error occurred.';

  @override
  String get subscriptionViewPlansAction => 'View Premium plans';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileStudentTitle => 'Student Profile';

  @override
  String get profileStudentSubtitle =>
      'Manage your personal data, academic affiliation, and subscription.';

  @override
  String get profileCurrentSemesterBadge => 'Current semester';

  @override
  String get profileEditPersonalData => 'Edit personal data';

  @override
  String get profileEditDataShort => 'Edit data';

  @override
  String get profileChangePhotoTooltip => 'Change profile photo';

  @override
  String get profileActiveEnrollment => 'Active Enrollment';

  @override
  String profileRaBadge(String number) {
    return 'ID $number';
  }

  @override
  String get profileAcademicDataTitle => 'Academic Data';

  @override
  String get profileAcademicDataSubtitle => 'Current institutional affiliation';

  @override
  String get profileAcademicDataTabletSubtitle =>
      'Institution and enrollment information';

  @override
  String get profileInstitutionLabel => 'Institution';

  @override
  String get profileInstitutionFullLabel => 'Educational Institution';

  @override
  String get profileCampusLabel => 'Campus';

  @override
  String get profileCourseLabel => 'Course';

  @override
  String get profileCurrentSemesterLabel => 'Current Semester';

  @override
  String get profileShiftModalityLabel => 'Shift / Modality';

  @override
  String get profileExpectedGraduationLabel => 'Expected Graduation';

  @override
  String get profileNotInformed => 'Not informed';

  @override
  String get profileContractedPlanTitle => 'Contracted Plan';

  @override
  String get profileContractedPlanSubtitle => 'Your subscription details';

  @override
  String get profilePlanStatusActive => 'Active';

  @override
  String get profilePlanStatusPending => 'Pending';

  @override
  String get profilePlanStatusFree => 'Free';

  @override
  String get profilePlanPremiumName => 'Academic Life Premium';

  @override
  String get profilePlanFreeName => 'Academic Life Free';

  @override
  String get profilePlanFreePrice => 'Free';

  @override
  String get profilePlanFreeHint =>
      'Upgrade to unlock automatic import and advanced reports.';

  @override
  String get profilePlanPendingHint => 'Payment awaiting store confirmation.';

  @override
  String get profilePlanActiveStoreHint =>
      'Active subscription managed by the app store.';

  @override
  String get profileManageSubscription => 'Manage subscription';

  @override
  String get profileLogoutAction => 'Sign out';

  @override
  String get profileLogoutShort => 'Sign out';

  @override
  String get profileLogoutConfirmTitle => 'Are you sure you want to sign out?';

  @override
  String get profileLogoutConfirmMessage =>
      'Your academic data will remain safely stored in the cloud.';

  @override
  String get profileLogoutConfirmAction => 'Confirm sign out';

  @override
  String get profileCancelAction => 'Cancel';

  @override
  String profileVersionFooter(String version) {
    return 'Academic Life • Version $version';
  }

  @override
  String get profileEditTitle => 'Edit Profile Data';

  @override
  String get profileEditSubtitle =>
      'Update your personal and academic information';

  @override
  String get profilePhotoSectionTitle => 'Profile photo';

  @override
  String get profilePhotoHint => 'JPG or PNG up to 5 MB';

  @override
  String get profilePhotoChangeAction => 'Change';

  @override
  String get profilePhotoChangeFullAction => 'Change photo';

  @override
  String get profileFullNameLabel => 'Full name';

  @override
  String get profileInstitutionalEmailLabel => 'Institutional email';

  @override
  String get profileRaFieldLabel => 'Student ID';

  @override
  String get profileSaveAction => 'Save';

  @override
  String get profileSaveChangesAction => 'Save Changes';

  @override
  String get profileCloseAction => 'Close';

  @override
  String get profilePhotoSheetTitle => 'Update profile photo';

  @override
  String get profilePhotoSheetSubtitle =>
      'Choose where to select your new image from.';

  @override
  String get profilePhotoSourceCamera => 'Take photo with camera';

  @override
  String get profilePhotoSourceGallery => 'Choose from gallery';

  @override
  String get profilePhotoSourceStorage => 'Choose from device files';

  @override
  String get profilePhotoRemoveAction => 'Remove current photo';

  @override
  String get profilePermissionDialogTitle => 'Permission required';

  @override
  String get profilePermissionCameraMessage =>
      'Camera access is blocked. Enable the permission in device settings to take a photo.';

  @override
  String get profilePermissionGalleryMessage =>
      'Photo gallery access is blocked. Enable the permission in device settings to select an image.';

  @override
  String get profilePermissionStorageMessage =>
      'Device storage access is blocked. Enable the permission in settings to choose a photo.';

  @override
  String get profileOpenSettingsAction => 'Open settings';

  @override
  String get profileFeedbackUpdated => 'Profile updated successfully!';

  @override
  String get profileFeedbackPhotoUpdated =>
      'Profile photo updated successfully!';

  @override
  String get profileFeedbackPhotoRemoved => 'Profile photo removed.';

  @override
  String get profileErrorEmptyName => 'Enter your full name.';

  @override
  String get profileErrorUnauthenticated =>
      'Session expired. Please sign in again.';

  @override
  String get profileErrorLoadFailed => 'Could not load profile data.';

  @override
  String get profileErrorUpdateFailed => 'Could not save profile changes.';

  @override
  String get profileErrorPhotoUploadFailed =>
      'Could not update your profile photo.';

  @override
  String get profileErrorImageTooLarge =>
      'The selected image exceeds the 5 MB limit.';

  @override
  String get profileErrorPermissionDenied =>
      'Permission denied. Grant access to continue.';

  @override
  String get profileErrorPermissionPermanentlyDenied =>
      'Permission permanently blocked. Open device settings.';

  @override
  String get profileErrorSignOutFailed => 'Could not sign out.';

  @override
  String get profileErrorUnknown => 'An unexpected profile error occurred.';

  @override
  String get financeTitle => 'Finance';

  @override
  String get financeMobileSubtitle => 'Track your payments and bills';

  @override
  String get financeTabletSubtitle =>
      'Track payments, adjustments, and bill statuses.';

  @override
  String get financeImportAction => 'Import';

  @override
  String get financeNewAction => 'New';

  @override
  String get financeImportTooltip => 'Import payments';

  @override
  String get financeAddTooltip => 'Add payment';

  @override
  String get financeKpiTotalPaidTitle => 'Total Paid';

  @override
  String get financeKpiTotalOpenTitle => 'Open Balance';

  @override
  String get financeKpiNextDueTitle => 'Next Due Date';

  @override
  String get financeKpiBillsTitle => 'Bills';

  @override
  String get financeKpiEmptySubtitle => 'No records';

  @override
  String get financeKpiEmptyBillsSubtitle => 'No bills';

  @override
  String get financeKpiEmptyDueSubtitle => 'No due dates';

  @override
  String get financeSearchHint =>
      'Search by installment, type, plan, or date...';

  @override
  String get financeFilterAll => 'All';

  @override
  String get financeFilterPaid => 'Paid';

  @override
  String get financeFilterOpen => 'Open';

  @override
  String get financeFilterCd => 'CD';

  @override
  String get financeFilterTx => 'TX';

  @override
  String get financeListTitle => 'Payments List';

  @override
  String get financeHistoryTitle => 'Payment History';

  @override
  String financeRecordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count records',
      one: '1 record',
    );
    return '$_temp0';
  }

  @override
  String get financeNoFilterResults =>
      'No payments found for the selected filters.';

  @override
  String get financeColSeq => 'Seq';

  @override
  String get financeColInstallment => 'Inst';

  @override
  String get financeColType => 'Type';

  @override
  String get financeColPlan => 'Payment Plan';

  @override
  String get financeColDueDate => 'Due Date';

  @override
  String get financeColDocValue => 'Doc Value';

  @override
  String get financeColPaidDate => 'Paid Date';

  @override
  String get financeColPaidValue => 'Paid Value';

  @override
  String get financeColStatus => 'Status';

  @override
  String financeDuePrefix(String date) {
    return 'Due: $date';
  }

  @override
  String financeSeqPlanFormat(String seq, String plan) {
    return 'Seq $seq • Plan $plan';
  }

  @override
  String get financeDetailTitle => 'Payment Details';

  @override
  String get financeDetailDocValueLabel => 'Document Value';

  @override
  String financeDetailDueOn(String date) {
    return 'Due on $date';
  }

  @override
  String get financeDetailSectionTitle => 'Entry Details';

  @override
  String get financeDetailSectionSubtitle => 'Full installment record';

  @override
  String get financeDetailSeq => 'Sequence (SEQ)';

  @override
  String get financeDetailInstallment => 'Installment (PARC)';

  @override
  String get financeDetailType => 'Type';

  @override
  String get financeDetailPlan => 'Payment Plan';

  @override
  String get financeDetailDueDate => 'Due Date';

  @override
  String get financeDetailVariation => 'Change vs. previous';

  @override
  String get financeDetailPaidDate => 'Payment Date';

  @override
  String get financeDetailPaidValue => 'Paid Value';

  @override
  String get financeDetailRefund => 'Refund';

  @override
  String get financeDetailNotes => 'Notes (OBS)';

  @override
  String get financeDetailAdditionalFields => 'Additional Fields';

  @override
  String get financeEditAction => 'Edit';

  @override
  String get financeEmptyTitle => 'No payments registered';

  @override
  String get financeEmptyDescription =>
      'Add your bills and fees manually or import them automatically from your university portal to track due dates and financial status.';

  @override
  String get financeEmptyImportCta => 'Import from Portal';

  @override
  String get financeEmptyAddCta => 'Add Payment';

  @override
  String get financeNewPaymentTitle => 'New Payment';

  @override
  String get financeNewPaymentSubtitle => 'Register a bill, tuition, or fee';

  @override
  String get financeEditPaymentTitle => 'Edit Payment';

  @override
  String get financeEditPaymentSubtitle =>
      'Update details or delete this entry';

  @override
  String get financeFormMainDataSection => 'Main Details';

  @override
  String get financeFormTypeLabel => 'Type';

  @override
  String get financeFormTypeCd => 'CD — Tuition';

  @override
  String get financeFormTypeTx => 'TX — Fee';

  @override
  String get financeFormTypeOther => 'Other';

  @override
  String get financeFormStatusLabel => 'Status';

  @override
  String get financeFormStatusOpen => 'Open (*DEVE)';

  @override
  String get financeFormStatusPaid => 'Paid (OK)';

  @override
  String get financeFormDocValueLabel => 'Document value';

  @override
  String get financeFormDueDateLabel => 'Due date';

  @override
  String get financeFormPaidValueLabel => 'Paid value';

  @override
  String get financeFormPaidDateLabel => 'Payment date';

  @override
  String get financeFormOptionalTag => 'Optional';

  @override
  String get financeFormAdditionalSection => 'Additional Fields';

  @override
  String get financeFormAdditionalSubtitle =>
      'Add extra details such as installment or plan';

  @override
  String get financeFormFieldNameHint => 'Field name';

  @override
  String get financeFormFieldValueHint => 'Value';

  @override
  String get financeFormAddFieldAction => 'Add field';

  @override
  String get financeFormRemoveFieldTooltip => 'Remove field';

  @override
  String get financeFormCancelAction => 'Cancel';

  @override
  String get financeFormSaveAction => 'Save';

  @override
  String get financeFormUpdateAction => 'Update';

  @override
  String get financeFormDeleteAction => 'Delete';

  @override
  String get financeFormDeleteConfirmAction => 'Confirm delete?';

  @override
  String get financeFeedbackAdded => 'Payment registered successfully!';

  @override
  String get financeFeedbackUpdated => 'Payment updated successfully!';

  @override
  String get financeFeedbackDeleted => 'Payment deleted successfully!';

  @override
  String get financeErrorUnauthenticated =>
      'Session expired. Please sign in again.';

  @override
  String get financeErrorLoadFailed => 'Could not load financial data.';

  @override
  String get financeErrorSaveFailed => 'Could not save payment.';

  @override
  String get financeErrorUpdateFailed => 'Could not update payment.';

  @override
  String get financeErrorDeleteFailed => 'Could not delete payment.';

  @override
  String get financeErrorUnknown => 'An unexpected finance error occurred.';

  @override
  String get disciplinesRetryAction => 'Try again';

  @override
  String get disciplinesSearchHint => 'Search by discipline or professor...';

  @override
  String get disciplinesSearchEmptyTitle => 'No discipline found';

  @override
  String get disciplinesSearchEmptySubtitle =>
      'Try changing the filter or search term';

  @override
  String get disciplinesEmptyTitle => 'No disciplines registered';

  @override
  String get disciplinesEmptySubtitle =>
      'Add your courses manually or import automatically from your university portal to track grades, attendance, and exams.';

  @override
  String get disciplinesEmptyImportAction => 'Import from Portal';

  @override
  String get disciplinesEmptyAddAction => 'Register Discipline';

  @override
  String get disciplinesEmptySyncTitle => 'Active Academic Connection';

  @override
  String get disciplinesEmptySyncSubtitle =>
      'Sync with SIGAA, Moodle, or Blackboard';

  @override
  String get disciplinesFilterAll => 'All';

  @override
  String get disciplinesFilterAttention => 'Needs attention';

  @override
  String get disciplinesFilterApproved => 'Approved';

  @override
  String get disciplinesFilterInProgress => 'In progress';

  @override
  String get disciplinesPerformanceAverageTitle => 'SEMESTER WEIGHTED AVERAGE';

  @override
  String get disciplinesPerformanceNoRecords => 'No records';

  @override
  String get disciplinesPerformanceActiveTitle => 'ACTIVE DISCIPLINES';

  @override
  String get disciplinesPerformanceActiveEmpty => 'No active disciplines';

  @override
  String get disciplinesPerformanceApprovalsTitle => 'APPROVALS';

  @override
  String get disciplinesPerformanceApprovalsEmpty => 'No evaluations';

  @override
  String disciplinesAttendanceLabel(int percentage) {
    return 'Attendance: $percentage%';
  }

  @override
  String get disciplinesGradePending => 'Pending';

  @override
  String get disciplinesNoEvaluationsRegistered => 'No evaluations registered';

  @override
  String get disciplineGradeDefaultType => 'Evaluation';

  @override
  String disciplineGradeWeightLabel(String weight) {
    return 'Weight: $weight';
  }

  @override
  String get disciplineGradeUntitled => 'Untitled evaluation';

  @override
  String get disciplineNewGradeTitle => 'New Evaluation';

  @override
  String get disciplineEditGradeTitle => 'Edit Evaluation';

  @override
  String get disciplineNewGradeSubtitle =>
      'Enter the details of the exam, assignment, or activity';

  @override
  String get disciplineGradeTitleLabel => 'Evaluation Title';

  @override
  String get disciplineGradeTitleHint =>
      'e.g., Exam 1 (P1), Practical Assignment';

  @override
  String get disciplineGradeTypeLabel => 'Evaluation Type';

  @override
  String get disciplineGradeWeightFieldLabel => 'Weight / Percentage';

  @override
  String get disciplineGradeWeightHint => 'e.g., 30% or 3.0';

  @override
  String get disciplineGradeDateLabel => 'Evaluation Date';

  @override
  String get disciplineGradeDateHint => 'e.g., 10/28/2024';

  @override
  String get disciplineGradeObtainedLabel => 'Score Obtained (Optional)';

  @override
  String get disciplineGradeObtainedHint => 'Leave blank if pending';

  @override
  String get disciplineSaveGradeAction => 'Save Grade';

  @override
  String get disciplineEvaluationTypeExam => 'Exam';

  @override
  String get disciplineEvaluationTypeAssignment => 'Assignment';

  @override
  String get disciplineEvaluationTypeActivity => 'Activity';

  @override
  String get disciplineEvaluationTypeSeminar => 'Seminar';

  @override
  String get disciplineEvaluationTypeFinalExam => 'Final Exam';

  @override
  String get disciplineEditTitle => 'Edit Discipline';

  @override
  String get disciplineNewTitle => 'New Discipline';

  @override
  String get disciplineEditSubtitle => 'Update course information';

  @override
  String get disciplineNewSubtitle => 'Fill in course information';

  @override
  String get disciplineAddScheduleTitle => 'Add Schedule';

  @override
  String get disciplineAddScheduleHint => 'e.g., Tuesday: 14:00 - 16:30';

  @override
  String get disciplineCancelAction => 'Cancel';

  @override
  String get disciplineAddAction => 'Add';

  @override
  String get disciplineUpdatedDialogTitle => 'Discipline Updated';

  @override
  String get disciplineSavedDialogTitle => 'Discipline Saved';

  @override
  String get disciplineUpdatedDialogMessage =>
      'Discipline updated successfully!';

  @override
  String get disciplineSavedDialogMessage => 'Discipline saved successfully!';

  @override
  String get disciplineDeletedDialogTitle => 'Discipline Deleted';

  @override
  String get disciplineDeletedDialogMessage =>
      'Discipline deleted successfully!';

  @override
  String get disciplineSectionBasicInfo => 'Basic Identification';

  @override
  String get disciplineNameLabel => 'Discipline Name';

  @override
  String get disciplineNameHint => 'e.g., Differential and Integral Calculus I';

  @override
  String get disciplineCodeLabel => 'Code / Abbreviation';

  @override
  String get disciplineCodeHint => 'e.g., MAT011';

  @override
  String get disciplineSectionAcademicInfo => 'Academic Information';

  @override
  String get disciplineSemesterLabel => 'Term / Semester';

  @override
  String get disciplineSemesterHint => 'e.g., 2024.2 or 1st Semester';

  @override
  String get disciplineRoomLabel => 'Room / Block / Class';

  @override
  String get disciplineRoomHint => 'e.g., Room 304 - Block B';

  @override
  String get disciplineProfessorLabel => 'Professor / Instructor Name';

  @override
  String get disciplineProfessorHint => 'e.g., Prof. Roberto Guimarães';

  @override
  String get disciplineSectionWorkload => 'Workload & Attendance';

  @override
  String get disciplineWorkloadLabel => 'Total Workload';

  @override
  String get disciplineWorkloadHint => 'e.g., 60h';

  @override
  String get disciplineAbsenceLimitLabel => 'Absence Limit';

  @override
  String get disciplineAbsenceLimitHint => 'e.g., 15 absences or 25%';

  @override
  String get disciplineScheduleTimesLabel => 'Weekly Class Schedule';

  @override
  String get disciplineOptionalTag => 'Optional';

  @override
  String get disciplineScheduleTimesHint =>
      'Set meeting days to receive automatic reminders';

  @override
  String get disciplineAddScheduleChip => 'Add schedule';

  @override
  String get disciplineSectionApprovalRules => 'Evaluation Criteria';

  @override
  String get disciplineMinimumGradeLabel => 'Minimum Passing Grade';

  @override
  String get disciplineMinimumGradeHint => 'e.g., 7.0';

  @override
  String get disciplineGradingSystemLabel => 'Grading System';

  @override
  String get disciplineGradingSystemArithmeticTitle => 'Simple Average';

  @override
  String get disciplineGradingSystemArithmeticSubtitle =>
      'Sum divided by count';

  @override
  String get disciplineGradingSystemWeightedTitle => 'Weighted';

  @override
  String get disciplineGradingSystemWeightedSubtitle =>
      'Weights assigned per exam';

  @override
  String get disciplineGradingSystemPointsTitle => 'Cumulative';

  @override
  String get disciplineGradingSystemPointsSubtitle =>
      'Accumulated running points';

  @override
  String get disciplineSectionEvaluations => 'Evaluations & Grades';

  @override
  String get disciplineSectionEvaluationsSubtitle =>
      'Add exams, assignments, and grades for the term';

  @override
  String get disciplineEvaluationsEmptyTitle => 'No evaluations registered yet';

  @override
  String get disciplineEvaluationsEmptySubtitle =>
      'You can add midterms, assignments, seminars, and weights at any time during the term.';

  @override
  String get disciplineAddFirstEvaluationAction => 'Add First Evaluation';

  @override
  String get disciplineDeleteAction => 'Delete';

  @override
  String get disciplineDeleteTooltip => 'Delete discipline';

  @override
  String get disciplineSaveAction => 'Save';

  @override
  String get disciplineSaveTooltip => 'Save discipline';

  @override
  String get disciplineConfirmUpdateTitle => 'Update Discipline';

  @override
  String get disciplineConfirmSaveTitle => 'Save Discipline';

  @override
  String get disciplineConfirmUpdateMessage =>
      'Do you want to save changes to this discipline?';

  @override
  String get disciplineConfirmSaveMessage =>
      'Do you want to save this new discipline?';

  @override
  String get disciplineUpdateAction => 'Update';

  @override
  String get disciplineOkAction => 'OK';

  @override
  String get disciplineConfirmDeleteTitle => 'Delete Discipline';

  @override
  String get disciplineConfirmDeleteMessage =>
      'Are you sure you want to delete this discipline?';

  @override
  String get disciplinesErrorUnauthenticated =>
      'Session expired. Please sign in again.';

  @override
  String get disciplinesErrorLoadFailed => 'Could not load disciplines.';

  @override
  String get disciplinesErrorSaveFailed => 'Failed to save discipline.';

  @override
  String get disciplinesErrorUpdateFailed => 'Failed to update discipline.';

  @override
  String get disciplinesErrorDeleteFailed => 'Failed to delete discipline.';

  @override
  String get disciplinesErrorUnknown =>
      'An unexpected disciplines error occurred.';

  @override
  String get scheduleTitle => 'Schedule';

  @override
  String get scheduleSubtitle => 'Exams, deliverables, classes, and due dates';

  @override
  String get scheduleTabletSubtitle =>
      'Exams, deliverables, classes, and due dates in one place.';

  @override
  String get scheduleSemesterCaption => 'CURRENT TERM';

  @override
  String get scheduleImportAction => 'Import';

  @override
  String get scheduleNewEventAction => 'New Event';

  @override
  String get scheduleTodayAction => 'Today';

  @override
  String get scheduleRetryAction => 'Try again';

  @override
  String get scheduleViewMonth => 'Month';

  @override
  String get scheduleViewWeek => 'Week';

  @override
  String get scheduleViewDay => 'Day';

  @override
  String get scheduleMonthJanuary => 'January';

  @override
  String get scheduleMonthFebruary => 'February';

  @override
  String get scheduleMonthMarch => 'March';

  @override
  String get scheduleMonthApril => 'April';

  @override
  String get scheduleMonthMay => 'May';

  @override
  String get scheduleMonthJune => 'June';

  @override
  String get scheduleMonthJuly => 'July';

  @override
  String get scheduleMonthAugust => 'August';

  @override
  String get scheduleMonthSeptember => 'September';

  @override
  String get scheduleMonthOctober => 'October';

  @override
  String get scheduleMonthNovember => 'November';

  @override
  String get scheduleMonthDecember => 'December';

  @override
  String get scheduleMonthShortJan => 'Jan';

  @override
  String get scheduleMonthShortFeb => 'Feb';

  @override
  String get scheduleMonthShortMar => 'Mar';

  @override
  String get scheduleMonthShortApr => 'Apr';

  @override
  String get scheduleMonthShortMay => 'May';

  @override
  String get scheduleMonthShortJun => 'Jun';

  @override
  String get scheduleMonthShortJul => 'Jul';

  @override
  String get scheduleMonthShortAug => 'Aug';

  @override
  String get scheduleMonthShortSep => 'Sep';

  @override
  String get scheduleMonthShortOct => 'Oct';

  @override
  String get scheduleMonthShortNov => 'Nov';

  @override
  String get scheduleMonthShortDec => 'Dec';

  @override
  String get scheduleWeekdayShortSun => 'Sun';

  @override
  String get scheduleWeekdayShortMon => 'Mon';

  @override
  String get scheduleWeekdayShortTue => 'Tue';

  @override
  String get scheduleWeekdayShortWed => 'Wed';

  @override
  String get scheduleWeekdayShortThu => 'Thu';

  @override
  String get scheduleWeekdayShortFri => 'Fri';

  @override
  String get scheduleWeekdayShortSat => 'Sat';

  @override
  String get scheduleWeekdayFullSun => 'Sunday';

  @override
  String get scheduleWeekdayFullMon => 'Monday';

  @override
  String get scheduleWeekdayFullTue => 'Tuesday';

  @override
  String get scheduleWeekdayFullWed => 'Wednesday';

  @override
  String get scheduleWeekdayFullThu => 'Thursday';

  @override
  String get scheduleWeekdayFullFri => 'Friday';

  @override
  String get scheduleWeekdayFullSat => 'Saturday';

  @override
  String get scheduleDayDetailsTitle => 'Day Details';

  @override
  String scheduleEventsOfDay(String date) {
    return 'Events for $date';
  }

  @override
  String scheduleWeekHeading(String range) {
    return 'Week ($range)';
  }

  @override
  String scheduleDayScheduleHeading(String date) {
    return 'Timeline • $date';
  }

  @override
  String scheduleEventCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String scheduleEventsScheduledCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scheduled events',
      one: '1 scheduled event',
      zero: '0 scheduled events',
    );
    return '$_temp0';
  }

  @override
  String scheduleMoreEventsCount(int count) {
    return '+$count more';
  }

  @override
  String get scheduleEmptyTitle => 'No events registered';

  @override
  String get scheduleEmptySubtitle =>
      'Your schedule is empty. Add exams, deliverables, and classes or import your commitments.';

  @override
  String get scheduleEmptyNewEventAction => 'New event';

  @override
  String get scheduleEmptyImportAction => 'Import Schedule';

  @override
  String get scheduleDayEmptyTitle => 'No events on this day';

  @override
  String get scheduleDayEmptySubtitle =>
      'Add a new commitment or import your academic calendar.';

  @override
  String get scheduleFreeDayTitle => 'Free day';

  @override
  String get scheduleFreeDaySubtitle => 'No events registered for this date.';

  @override
  String get scheduleFormCreateTitle => 'New Event';

  @override
  String get scheduleFormCreateTabletTitle => 'Register New Event';

  @override
  String get scheduleFormEditTitle => 'Edit Event';

  @override
  String get scheduleFormCreateSubtitle =>
      'Add a commitment to your academic schedule';

  @override
  String get scheduleFormCreateTabletSubtitle =>
      'Fill in the commitment details and link it to a discipline or payment.';

  @override
  String get scheduleFormEditSubtitle =>
      'Update or remove this scheduled commitment';

  @override
  String get scheduleFormTitleLabel => 'Title';

  @override
  String get scheduleFormTitleHint =>
      'e.g., Final Exam P2 — Numerical Calculus';

  @override
  String get scheduleFormDescriptionLabel => 'Description';

  @override
  String get scheduleFormDescriptionHint =>
      'Location, notes, or required materials...';

  @override
  String get scheduleFormOptionalTag => 'Optional';

  @override
  String get scheduleFormStartLabel => 'Start date and time';

  @override
  String get scheduleFormStartHint => 'YYYY-MM-DDTHH:mm';

  @override
  String get scheduleFormEndLabel => 'End date and time';

  @override
  String get scheduleFormEndHint => 'YYYY-MM-DDTHH:mm';

  @override
  String get scheduleFormLinkSectionLabel => 'Link record';

  @override
  String get scheduleFormLinkSectionTabletLabel =>
      'Link with discipline or payment';

  @override
  String get scheduleFormLinkNone => 'None';

  @override
  String get scheduleFormLinkDiscipline => 'Discipline';

  @override
  String get scheduleFormLinkPayment => 'Payment';

  @override
  String get scheduleFormSelectDisciplineLabel => 'Select discipline';

  @override
  String get scheduleFormSelectDisciplineHint => 'Choose a discipline';

  @override
  String get scheduleFormSelectPaymentLabel => 'Select payment';

  @override
  String get scheduleFormSelectPaymentHint => 'Choose a payment';

  @override
  String get scheduleFormNoDisciplinesAvailable =>
      'No disciplines available to link.';

  @override
  String get scheduleFormNoPaymentsAvailable =>
      'No payments available to link.';

  @override
  String get scheduleFormCancelAction => 'Cancel';

  @override
  String get scheduleFormSaveAction => 'Save Event';

  @override
  String get scheduleFormUpdateAction => 'Update Event';

  @override
  String get scheduleFormDeleteAction => 'Delete';

  @override
  String get scheduleFormDeleteConfirmAction => 'Confirm delete?';

  @override
  String get scheduleFeedbackAdded => 'Event saved successfully!';

  @override
  String get scheduleFeedbackUpdated => 'Event updated successfully!';

  @override
  String get scheduleFeedbackDeleted => 'Event deleted successfully!';

  @override
  String get scheduleErrorUnauthenticated =>
      'Session expired. Please sign in again.';

  @override
  String get scheduleErrorLoadFailed => 'Could not load schedule.';

  @override
  String get scheduleErrorSaveFailed => 'Could not save event.';

  @override
  String get scheduleErrorUpdateFailed => 'Could not update event.';

  @override
  String get scheduleErrorDeleteFailed => 'Could not delete event.';

  @override
  String get scheduleErrorUnknown => 'An unexpected schedule error occurred.';

  @override
  String get dashboardTitle => 'Home';

  @override
  String dashboardGreetingNamed(String name) {
    return 'Hello, $name! 👋';
  }

  @override
  String get dashboardGreetingGeneric => 'Hello! 👋';

  @override
  String get dashboardGreetingEmptySubtitle =>
      'Welcome to Academic Life. Start by setting up your term.';

  @override
  String get dashboardSemesterCaption => 'Current Term';

  @override
  String get dashboardRetryAction => 'Try again';

  @override
  String get dashboardWeightedAverageTitle => 'Weighted Overall Average';

  @override
  String get dashboardWeightedAverageSubtitle =>
      'Cumulative Grade Point Average (GPA)';

  @override
  String get dashboardNoDataBadge => 'No data';

  @override
  String get dashboardNoConsolidatedData => 'No consolidated data';

  @override
  String get dashboardEmptyPerformanceSubtitle =>
      'No grades recorded yet. Register your courses to track your weighted average and approvals.';

  @override
  String get dashboardImportPortalAction => 'Import from Portal';

  @override
  String get dashboardAddDisciplineAction => 'Register Discipline';

  @override
  String get dashboardInsightPrefix => 'Smart Guidance';

  @override
  String get dashboardActiveDisciplinesTitle => 'Active Disciplines';

  @override
  String get dashboardActiveDisciplinesEmptyValue => '0 Enrollments';

  @override
  String get dashboardActiveDisciplinesEmptySubtitle => 'None registered';

  @override
  String get dashboardViewDisciplinesAction => 'View disciplines';

  @override
  String get dashboardApprovalRateTitle => 'Approval Rate';

  @override
  String get dashboardApprovalRateEmptySubtitle => 'Awaiting data';

  @override
  String get dashboardGradeEvolutionTitle => 'Grade Evolution';

  @override
  String get dashboardGradeEvolutionSubtitle => 'Term assessment trajectory';

  @override
  String get dashboardGradeEvolutionEmptyTitle => 'Blank history';

  @override
  String get dashboardGradeEvolutionEmptySubtitle =>
      'Your evolution chart will appear here after your first grades are recorded.';

  @override
  String get dashboardGradeEvolutionFullAnalysisAction => 'Full analysis';

  @override
  String get dashboardUpcomingEventsTitle => 'Upcoming Commitments';

  @override
  String get dashboardViewFullScheduleAction => 'View schedule';

  @override
  String dashboardViewFullScheduleWithCount(int count) {
    return 'View full schedule ($count)';
  }

  @override
  String get dashboardUpcomingEmptyTitle => 'No upcoming commitments';

  @override
  String get dashboardUpcomingEmptySubtitle =>
      'Keep track of exams, project submissions, and extra classes in a single timeline.';

  @override
  String get dashboardAddEventAction => 'Add event';

  @override
  String get dashboardNextPaymentTitle => 'Next Tuition';

  @override
  String get dashboardFinanceSummaryTitle => 'Financial Summary';

  @override
  String get dashboardFinanceRegularBadge => 'Regular';

  @override
  String get dashboardCopyPixBoletoAction => 'Copy Pix / Boleto Code';

  @override
  String get dashboardPixBoletoCopiedFeedback =>
      'Payment code copied to clipboard.';

  @override
  String get dashboardViewFinanceHistoryAction => 'Detailed financial history';

  @override
  String get dashboardFinanceEmptyTitle => 'No tuition registered';

  @override
  String get dashboardFinanceEmptySubtitle =>
      'Monitor bills, term installments, and payment receipts without surprises.';

  @override
  String get dashboardRegisterPaymentAction => 'Register payment';

  @override
  String get dashboardFirstUseTipTitle => 'First-use tip';

  @override
  String get dashboardFirstUseTipSubtitle =>
      'You can sync your academic portal automatically with your institutional credentials to import classes, schedules, and transcript.';

  @override
  String get dashboardErrorUnauthenticated =>
      'Session expired. Please sign in again.';

  @override
  String get dashboardErrorLoadFailed => 'Could not load dashboard.';

  @override
  String get dashboardErrorUnknown => 'An unexpected dashboard error occurred.';
}
