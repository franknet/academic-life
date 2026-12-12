import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
  ];

  /// Título principal do aplicativo
  ///
  /// In pt, this message translates to:
  /// **'Vida Acadêmica'**
  String get appTitle;

  /// Título da página de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Disciplinas'**
  String get disciplinesTitle;

  /// Subtítulo da página de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe suas disciplinas e notas'**
  String get disciplinesSubtitle;

  /// Rótulo do semestre vigente
  ///
  /// In pt, this message translates to:
  /// **'2024.2 - Semestre Vigente'**
  String get disciplinesCurrentSemester;

  /// Ação para importar disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Importar'**
  String get importAction;

  /// Ação para adicionar uma nova disciplina
  ///
  /// In pt, this message translates to:
  /// **'Nova'**
  String get newAction;

  /// Item de navegação da aba Início
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get homeNavDashboard;

  /// Item de navegação da aba Disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Disciplinas'**
  String get homeNavDisciplines;

  /// Item de navegação da aba Agenda
  ///
  /// In pt, this message translates to:
  /// **'Agenda'**
  String get homeNavSchedule;

  /// Item de navegação da aba Financeiro
  ///
  /// In pt, this message translates to:
  /// **'Financeiro'**
  String get homeNavFinance;

  /// Item de navegação da aba Perfil
  ///
  /// In pt, this message translates to:
  /// **'Perfil'**
  String get homeNavProfile;

  /// Subtítulo da marca na barra lateral
  ///
  /// In pt, this message translates to:
  /// **'Portal Universitário'**
  String get homeBrandSubtitle;

  /// Mensagem de seção ainda não implementada
  ///
  /// In pt, this message translates to:
  /// **'Esta seção estará disponível em breve.'**
  String get homePlaceholderSubtitle;

  /// Título principal do cabeçalho de autenticação
  ///
  /// In pt, this message translates to:
  /// **'Organize seu semestre com precisão'**
  String get authHeroTitle;

  /// Subtítulo do cabeçalho de autenticação
  ///
  /// In pt, this message translates to:
  /// **'Sua rotina acadêmica, notas e disciplinas em um só lugar.'**
  String get authHeroSubtitle;

  /// Divisor antes dos botões de login social
  ///
  /// In pt, this message translates to:
  /// **'OU CONTINUE COM'**
  String get authOrContinueWith;

  /// Rótulo do botão de login com Google
  ///
  /// In pt, this message translates to:
  /// **'Google'**
  String get authProviderGoogle;

  /// Rótulo do botão de login com Apple
  ///
  /// In pt, this message translates to:
  /// **'Apple'**
  String get authProviderApple;

  /// Ação para trocar de conta salva
  ///
  /// In pt, this message translates to:
  /// **'Trocar'**
  String get authSwitchAccount;

  /// Rótulo de número de matrícula (RA)
  ///
  /// In pt, this message translates to:
  /// **'RA: {number}'**
  String authRegistrationPrefix(String number);

  /// Rótulo do campo de e-mail
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get authEmailLabel;

  /// Placeholder do campo de e-mail
  ///
  /// In pt, this message translates to:
  /// **'aluno@universidade.br'**
  String get authEmailHint;

  /// Rótulo do campo de senha
  ///
  /// In pt, this message translates to:
  /// **'Senha de Acesso'**
  String get authPasswordLabel;

  /// Checkbox para salvar credenciais
  ///
  /// In pt, this message translates to:
  /// **'Lembrar credenciais neste dispositivo'**
  String get authRememberCredentials;

  /// Link para recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Esqueceu sua senha?'**
  String get authForgotPassword;

  /// Botão de entrada rápida com credencial salva
  ///
  /// In pt, this message translates to:
  /// **'Entrar como {name}'**
  String authLoginAs(String name);

  /// Botão principal de login
  ///
  /// In pt, this message translates to:
  /// **'Entrar no Academic Life'**
  String get authLoginSubmit;

  /// Texto antes do link de cadastro
  ///
  /// In pt, this message translates to:
  /// **'Novo no Academic Life? '**
  String get authNewHere;

  /// Link para tela de cadastro
  ///
  /// In pt, this message translates to:
  /// **'Crie sua conta gratuitamente'**
  String get authCreateAccountLink;

  /// Mensagem de sucesso ao criar conta
  ///
  /// In pt, this message translates to:
  /// **'Conta Criada com Sucesso!'**
  String get authRegisterSuccess;

  /// Título do formulário de cadastro
  ///
  /// In pt, this message translates to:
  /// **'Criar sua conta'**
  String get authRegisterTitle;

  /// Rótulo do campo de nome completo
  ///
  /// In pt, this message translates to:
  /// **'Nome Completo'**
  String get authFullNameLabel;

  /// Placeholder do campo de nome completo
  ///
  /// In pt, this message translates to:
  /// **'Seu nome e sobrenome'**
  String get authFullNameHint;

  /// Rótulo do campo de confirmação de senha
  ///
  /// In pt, this message translates to:
  /// **'Confirmar Senha'**
  String get authConfirmPasswordLabel;

  /// Início do texto de aceite dos termos
  ///
  /// In pt, this message translates to:
  /// **'Concordo com os '**
  String get authTermsPrefix;

  /// Link para Termos de Uso
  ///
  /// In pt, this message translates to:
  /// **'Termos de Uso'**
  String get authTermsOfUse;

  /// Conector entre termos e política de privacidade
  ///
  /// In pt, this message translates to:
  /// **' e a '**
  String get authTermsAnd;

  /// Link para Política de Privacidade
  ///
  /// In pt, this message translates to:
  /// **'Política de Privacidade'**
  String get authPrivacyPolicy;

  /// Texto de carregamento durante cadastro
  ///
  /// In pt, this message translates to:
  /// **'Configurando seu semestre...'**
  String get authRegisterLoading;

  /// Botão principal de cadastro
  ///
  /// In pt, this message translates to:
  /// **'Criar Conta no Academic Life'**
  String get authRegisterSubmit;

  /// Texto antes do link de login no cadastro
  ///
  /// In pt, this message translates to:
  /// **'Já tem uma conta? '**
  String get authAlreadyHaveAccount;

  /// Link para voltar ao login
  ///
  /// In pt, this message translates to:
  /// **'Entrar agora'**
  String get authSignInNow;

  /// Rótulo do indicador de força da senha
  ///
  /// In pt, this message translates to:
  /// **'Força da Credencial'**
  String get authPasswordStrengthLabel;

  /// Estado vazio da força da senha
  ///
  /// In pt, this message translates to:
  /// **'Digite uma senha'**
  String get authPasswordStrengthEmpty;

  /// Força de senha fraca
  ///
  /// In pt, this message translates to:
  /// **'Fraca'**
  String get authPasswordStrengthWeak;

  /// Força de senha média
  ///
  /// In pt, this message translates to:
  /// **'Média'**
  String get authPasswordStrengthMedium;

  /// Força de senha recomendada
  ///
  /// In pt, this message translates to:
  /// **'Recomendada'**
  String get authPasswordStrengthStrong;

  /// Título da tela de recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Recuperar senha de acesso'**
  String get authRecoverTitle;

  /// Subtítulo da tela de recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Digite o e-mail institucional ou número de matrícula (RA) associado ao seu cadastro universitário.'**
  String get authRecoverSubtitle;

  /// Rótulo do campo de e-mail institucional
  ///
  /// In pt, this message translates to:
  /// **'E-mail Institucional'**
  String get authInstitutionalEmailLabel;

  /// Texto de carregamento ao enviar instruções
  ///
  /// In pt, this message translates to:
  /// **'Processando...'**
  String get authRecoverProcessing;

  /// Botão de envio de recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Enviar instruções de recuperação'**
  String get authRecoverSubmit;

  /// Início do aviso de suporte na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Precisa de suporte? Entre em contato com a '**
  String get authRecoverSupportPrefix;

  /// Destaque da Secretaria Acadêmica
  ///
  /// In pt, this message translates to:
  /// **'Secretaria Acadêmica'**
  String get authRecoverSupportOffice;

  /// Final do aviso de suporte
  ///
  /// In pt, this message translates to:
  /// **' da sua unidade.'**
  String get authRecoverSupportSuffix;

  /// Botão para retornar à tela de login
  ///
  /// In pt, this message translates to:
  /// **'Voltar para o login'**
  String get authBackToLogin;

  /// Título da confirmação de envio de recuperação
  ///
  /// In pt, this message translates to:
  /// **'Instruções Enviadas!'**
  String get authRecoverSuccessTitle;

  /// Início da mensagem de confirmação de recuperação
  ///
  /// In pt, this message translates to:
  /// **'Verifique a caixa de entrada do seu e-mail institucional associado a '**
  String get authRecoverSuccessBodyPrefix;

  /// Título do aviso de validade do link
  ///
  /// In pt, this message translates to:
  /// **'Link válido por 30 minutos'**
  String get authRecoverLinkValidityTitle;

  /// Descrição do aviso de spam na recuperação
  ///
  /// In pt, this message translates to:
  /// **'Não se esqueça de conferir sua pasta de spam ou promoções caso não receba em até 2 minutos.'**
  String get authRecoverLinkValidityDescription;

  /// Botão para reenviar instruções
  ///
  /// In pt, this message translates to:
  /// **'Enviar novamente ou corrigir RA'**
  String get authRecoverResend;

  /// Dica padrão do campo de identificação na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Ex: 2024.12345'**
  String get authRecoverHintDefault;

  /// Dica exibida quando um e-mail é digitado na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'E-mail detectado'**
  String get authRecoverHintEmail;

  /// Dica exibida quando um RA numérico é digitado na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'RA numérico detectado'**
  String get authRecoverHintRa;

  /// Erro quando e-mail ou senha estão vazios no login
  ///
  /// In pt, this message translates to:
  /// **'Preencha seu e-mail e senha de acesso.'**
  String get authErrorEmptyCredentials;

  /// Erro quando campos obrigatórios estão vazios no cadastro
  ///
  /// In pt, this message translates to:
  /// **'Preencha todos os campos obrigatórios.'**
  String get authErrorEmptyRequiredFields;

  /// Erro quando senha e confirmação não coincidem
  ///
  /// In pt, this message translates to:
  /// **'As senhas informadas não coincidem.'**
  String get authErrorPasswordsDoNotMatch;

  /// Erro quando os termos não foram aceitos no cadastro
  ///
  /// In pt, this message translates to:
  /// **'Você precisa concordar com os Termos de Uso e Política de Privacidade.'**
  String get authErrorTermsNotAccepted;

  /// Erro quando o identificador está vazio na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Digite seu e-mail institucional ou RA.'**
  String get authErrorEmptyIdentifier;

  /// Erro de e-mail inválido
  ///
  /// In pt, this message translates to:
  /// **'Informe um e-mail válido.'**
  String get authErrorInvalidEmail;

  /// Erro de e-mail inválido na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Informe um e-mail válido para receber as instruções.'**
  String get authErrorInvalidEmailForRecovery;

  /// Erro de credenciais inválidas
  ///
  /// In pt, this message translates to:
  /// **'E-mail ou senha incorretos.'**
  String get authErrorInvalidCredentials;

  /// Erro quando nenhum usuário foi encontrado
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma conta encontrada com este e-mail.'**
  String get authErrorUserNotFound;

  /// Erro quando a conta está desativada
  ///
  /// In pt, this message translates to:
  /// **'Esta conta foi desativada.'**
  String get authErrorUserDisabled;

  /// Erro de muitas tentativas de autenticação
  ///
  /// In pt, this message translates to:
  /// **'Muitas tentativas. Aguarde alguns minutos e tente novamente.'**
  String get authErrorTooManyRequests;

  /// Erro de falha de rede
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão. Verifique sua internet.'**
  String get authErrorNetwork;

  /// Erro quando a sessão salva expirou
  ///
  /// In pt, this message translates to:
  /// **'Sua sessão expirou. Entre novamente com e-mail e senha.'**
  String get authErrorSessionExpired;

  /// Erro quando o e-mail já está em uso no cadastro
  ///
  /// In pt, this message translates to:
  /// **'Já existe uma conta cadastrada com este e-mail.'**
  String get authErrorEmailAlreadyInUse;

  /// Erro de senha fraca no cadastro
  ///
  /// In pt, this message translates to:
  /// **'A senha é muito fraca. Escolha uma senha mais forte.'**
  String get authErrorWeakPassword;

  /// Erro quando já existe conta com outro provedor social
  ///
  /// In pt, this message translates to:
  /// **'Já existe uma conta cadastrada com este e-mail usando outro método de acesso.'**
  String get authErrorAccountExistsWithDifferentCredential;

  /// Erro quando o método de login não está habilitado
  ///
  /// In pt, this message translates to:
  /// **'Este método de login não está habilitado no momento.'**
  String get authErrorOperationNotAllowed;

  /// Erro quando o cadastro por e-mail não está habilitado
  ///
  /// In pt, this message translates to:
  /// **'Cadastro por e-mail não está habilitado no momento.'**
  String get authErrorRegisterNotAllowed;

  /// Erro genérico no login com credencial salva
  ///
  /// In pt, this message translates to:
  /// **'Falha na autenticação com credencial salva.'**
  String get authErrorSavedCredentialFailed;

  /// Erro genérico no login social
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível autenticar com a conta social.'**
  String get authErrorSocialLoginFailed;

  /// Erro genérico no login
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível entrar. Verifique suas credenciais.'**
  String get authErrorLoginFailed;

  /// Erro genérico no cadastro
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível criar sua conta. Tente novamente.'**
  String get authErrorRegisterFailed;

  /// Erro genérico na recuperação de senha
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível enviar as instruções.'**
  String get authErrorRecoverFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
