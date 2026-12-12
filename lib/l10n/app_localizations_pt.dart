// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Vida Acadêmica';

  @override
  String get disciplinesTitle => 'Disciplinas';

  @override
  String get disciplinesSubtitle => 'Acompanhe suas disciplinas e notas';

  @override
  String get disciplinesCurrentSemester => '2024.2 - Semestre Vigente';

  @override
  String get importAction => 'Importar';

  @override
  String get newAction => 'Nova';

  @override
  String get homeNavDashboard => 'Início';

  @override
  String get homeNavDisciplines => 'Disciplinas';

  @override
  String get homeNavSchedule => 'Agenda';

  @override
  String get homeNavFinance => 'Financeiro';

  @override
  String get homeNavProfile => 'Perfil';

  @override
  String get homeBrandSubtitle => 'Portal Universitário';

  @override
  String get homePlaceholderSubtitle =>
      'Esta seção estará disponível em breve.';
}
