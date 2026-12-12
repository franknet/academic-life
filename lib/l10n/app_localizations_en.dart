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
}
