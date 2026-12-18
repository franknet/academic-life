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

  /// Título principal da tela de assinaturas
  ///
  /// In pt, this message translates to:
  /// **'Escolha seu plano'**
  String get subscriptionTitle;

  /// Subtítulo da tela de assinaturas
  ///
  /// In pt, this message translates to:
  /// **'Tenha mais controle sobre sua vida acadêmica.'**
  String get subscriptionSubtitle;

  /// Opção de cobrança mensal
  ///
  /// In pt, this message translates to:
  /// **'Mensal'**
  String get subscriptionBillingMonthly;

  /// Opção de cobrança anual
  ///
  /// In pt, this message translates to:
  /// **'Anual'**
  String get subscriptionBillingAnnual;

  /// Selo curto de desconto no plano anual
  ///
  /// In pt, this message translates to:
  /// **'-{percent}%'**
  String subscriptionAnnualDiscountBadge(int percent);

  /// Selo completo de economia no plano anual
  ///
  /// In pt, this message translates to:
  /// **'Economize {percent}%'**
  String subscriptionAnnualSavingsBadge(int percent);

  /// Nota de economia exibida abaixo do seletor de periodicidade
  ///
  /// In pt, this message translates to:
  /// **'Economize {percent}% escolhendo o plano anual'**
  String subscriptionAnnualSavingsNote(int percent);

  /// Título do plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'Free'**
  String get subscriptionFreeTitle;

  /// Selo do plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'Básico'**
  String get subscriptionFreeBadge;

  /// Subtítulo do plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'O essencial para organizar sua vida acadêmica.'**
  String get subscriptionFreeSubtitle;

  /// Preço exibido no plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'Grátis'**
  String get subscriptionFreePrice;

  /// Observação de gratuidade do plano Free
  ///
  /// In pt, this message translates to:
  /// **'Para sempre, sem cartão de crédito'**
  String get subscriptionFreePriceNote;

  /// Rótulo do plano ativo do usuário
  ///
  /// In pt, this message translates to:
  /// **'Plano atual'**
  String get subscriptionCurrentPlan;

  /// Rótulo do plano Free quando usuário já é Premium
  ///
  /// In pt, this message translates to:
  /// **'Plano básico'**
  String get subscriptionBasicPlanLabel;

  /// Recurso do plano Free: cadastro manual
  ///
  /// In pt, this message translates to:
  /// **'Cadastro manual de disciplinas'**
  String get subscriptionFreeFeatureManualDisciplines;

  /// Recurso do plano Free: notas e avaliações
  ///
  /// In pt, this message translates to:
  /// **'Registro de notas e avaliações'**
  String get subscriptionFreeFeatureGrades;

  /// Recurso do plano Free: calculadora básica
  ///
  /// In pt, this message translates to:
  /// **'Calculadora básica de notas'**
  String get subscriptionFreeFeatureCalculator;

  /// Recurso do plano Free: calendário acadêmico
  ///
  /// In pt, this message translates to:
  /// **'Calendário acadêmico'**
  String get subscriptionFreeFeatureCalendar;

  /// Recurso do plano Free: controle de pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Controle básico de pagamentos'**
  String get subscriptionFreeFeaturePayments;

  /// Recurso do plano Free: dashboard básico
  ///
  /// In pt, this message translates to:
  /// **'Dashboard acadêmico básico'**
  String get subscriptionFreeFeatureDashboard;

  /// Título do plano Premium
  ///
  /// In pt, this message translates to:
  /// **'Premium'**
  String get subscriptionPremiumTitle;

  /// Badge de destaque do plano Premium
  ///
  /// In pt, this message translates to:
  /// **'Mais popular'**
  String get subscriptionMostPopular;

  /// Subtítulo do plano Premium
  ///
  /// In pt, this message translates to:
  /// **'Tenha uma visão completa da sua jornada acadêmica.'**
  String get subscriptionPremiumSubtitle;

  /// Sufixo de cobrança anual
  ///
  /// In pt, this message translates to:
  /// **'/ano'**
  String get subscriptionPeriodYear;

  /// Sufixo de cobrança mensal
  ///
  /// In pt, this message translates to:
  /// **'/mês'**
  String get subscriptionPeriodMonth;

  /// Subnota de preço mensal exibida no plano anual
  ///
  /// In pt, this message translates to:
  /// **'ou {monthlyPrice}/mês no plano mensal'**
  String subscriptionAnnualSubnote(String monthlyPrice);

  /// Subnota de preço anual exibida no plano mensal
  ///
  /// In pt, this message translates to:
  /// **'ou {annualPrice}/ano no plano anual (economize {percent}%)'**
  String subscriptionMonthlySubnote(String annualPrice, int percent);

  /// Botão principal para assinar o plano Premium
  ///
  /// In pt, this message translates to:
  /// **'Assinar Premium'**
  String get subscriptionSubscribeCta;

  /// Texto exibido no botão durante o fluxo de compra
  ///
  /// In pt, this message translates to:
  /// **'Processando...'**
  String get subscriptionProcessingCta;

  /// Texto exibido no botão quando há compra pendente
  ///
  /// In pt, this message translates to:
  /// **'Pagamento pendente'**
  String get subscriptionPendingCta;

  /// Recurso do plano Premium: inclui tudo do Free
  ///
  /// In pt, this message translates to:
  /// **'Tudo do plano Free'**
  String get subscriptionPremiumFeatureAllFree;

  /// Recurso do plano Premium: importação automática
  ///
  /// In pt, this message translates to:
  /// **'Importação automática de dados do portal universitário'**
  String get subscriptionPremiumFeatureAutoImport;

  /// Recurso do plano Premium: sincronização
  ///
  /// In pt, this message translates to:
  /// **'Sincronização de disciplinas e notas'**
  String get subscriptionPremiumFeatureSync;

  /// Recurso do plano Premium: gráficos avançados
  ///
  /// In pt, this message translates to:
  /// **'Gráficos avançados de desempenho acadêmico'**
  String get subscriptionPremiumFeatureAdvancedCharts;

  /// Recurso do plano Premium: histórico de evolução
  ///
  /// In pt, this message translates to:
  /// **'Histórico de evolução durante o curso'**
  String get subscriptionPremiumFeatureCourseHistory;

  /// Recurso do plano Premium: relatórios financeiros
  ///
  /// In pt, this message translates to:
  /// **'Análises e relatórios financeiros'**
  String get subscriptionPremiumFeatureFinancialReports;

  /// Recurso do plano Premium: indicadores avançados
  ///
  /// In pt, this message translates to:
  /// **'Indicadores avançados de desempenho'**
  String get subscriptionPremiumFeatureAdvancedIndicators;

  /// Recurso do plano Premium: sem anúncios
  ///
  /// In pt, this message translates to:
  /// **'Experiência sem anúncios'**
  String get subscriptionPremiumFeatureAdFree;

  /// Título da tabela de comparação de funcionalidades
  ///
  /// In pt, this message translates to:
  /// **'Comparação de funcionalidades'**
  String get subscriptionComparisonTitle;

  /// Subtítulo da tabela de comparação
  ///
  /// In pt, this message translates to:
  /// **'Veja em detalhes o que cada plano oferece para sua rotina.'**
  String get subscriptionComparisonSubtitle;

  /// Cabeçalho da coluna de recursos na tabela de comparação
  ///
  /// In pt, this message translates to:
  /// **'Recurso'**
  String get subscriptionComparisonFeatureColumn;

  /// Linha de comparação: importação automática
  ///
  /// In pt, this message translates to:
  /// **'Importação automática'**
  String get subscriptionComparisonAutoImport;

  /// Linha de comparação: análises avançadas
  ///
  /// In pt, this message translates to:
  /// **'Análises avançadas'**
  String get subscriptionComparisonAdvancedAnalytics;

  /// Linha de comparação: histórico acadêmico
  ///
  /// In pt, this message translates to:
  /// **'Histórico acadêmico'**
  String get subscriptionComparisonAcademicHistory;

  /// Linha de comparação: relatórios financeiros
  ///
  /// In pt, this message translates to:
  /// **'Relatórios financeiros'**
  String get subscriptionComparisonFinancialReports;

  /// Linha de comparação: experiência sem anúncios
  ///
  /// In pt, this message translates to:
  /// **'Experiência sem anúncios'**
  String get subscriptionComparisonAdFree;

  /// Título da seção de benefícios Premium
  ///
  /// In pt, this message translates to:
  /// **'Por que escolher o Premium?'**
  String get subscriptionBenefitsTitle;

  /// Título do benefício de importação inteligente
  ///
  /// In pt, this message translates to:
  /// **'Importação inteligente'**
  String get subscriptionBenefitSmartImportTitle;

  /// Descrição do benefício de importação inteligente
  ///
  /// In pt, this message translates to:
  /// **'Economize tempo trazendo seus dados acadêmicos automaticamente.'**
  String get subscriptionBenefitSmartImportDescription;

  /// Título do benefício de desempenho acadêmico
  ///
  /// In pt, this message translates to:
  /// **'Desempenho acadêmico'**
  String get subscriptionBenefitPerformanceTitle;

  /// Descrição do benefício de desempenho acadêmico
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe sua evolução e identifique oportunidades de melhoria.'**
  String get subscriptionBenefitPerformanceDescription;

  /// Título do benefício de controle financeiro
  ///
  /// In pt, this message translates to:
  /// **'Controle financeiro'**
  String get subscriptionBenefitFinanceTitle;

  /// Descrição do benefício de controle financeiro
  ///
  /// In pt, this message translates to:
  /// **'Tenha uma visão completa dos gastos relacionados à universidade.'**
  String get subscriptionBenefitFinanceDescription;

  /// Aviso de cancelamento flexível no rodapé
  ///
  /// In pt, this message translates to:
  /// **'Cancele quando quiser.'**
  String get subscriptionCancelAnytime;

  /// Link de termos de uso no rodapé
  ///
  /// In pt, this message translates to:
  /// **'Termos de uso'**
  String get subscriptionTermsOfUse;

  /// Link de política de privacidade no rodapé
  ///
  /// In pt, this message translates to:
  /// **'Política de privacidade'**
  String get subscriptionPrivacyPolicy;

  /// Botão para restaurar compras anteriores
  ///
  /// In pt, this message translates to:
  /// **'Restaurar compras'**
  String get subscriptionRestorePurchases;

  /// Aviso sobre processamento pela loja de aplicativos
  ///
  /// In pt, this message translates to:
  /// **'As assinaturas são processadas pela loja de aplicativos.'**
  String get subscriptionStoreProcessedNotice;

  /// Botão para tentar carregar novamente os planos
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get subscriptionRetryAction;

  /// Banner exibido quando a compra está pendente
  ///
  /// In pt, this message translates to:
  /// **'Sua compra está pendente de confirmação pela loja. Assim que for aprovada, seu acesso Premium será liberado.'**
  String get subscriptionStatusPendingBanner;

  /// Banner exibido quando a assinatura está ativa
  ///
  /// In pt, this message translates to:
  /// **'Você já possui uma assinatura Premium ativa nesta conta.'**
  String get subscriptionStatusActiveBanner;

  /// Mensagem de sucesso ao concluir compra
  ///
  /// In pt, this message translates to:
  /// **'Assinatura Premium ativada com sucesso!'**
  String get subscriptionFeedbackPurchaseSuccess;

  /// Mensagem quando a compra entra em estado pendente
  ///
  /// In pt, this message translates to:
  /// **'Compra registrada como pendente. Aguardando confirmação da loja.'**
  String get subscriptionFeedbackPurchasePending;

  /// Mensagem quando o usuário cancela a compra
  ///
  /// In pt, this message translates to:
  /// **'Compra cancelada.'**
  String get subscriptionFeedbackPurchaseCanceled;

  /// Mensagem após restaurar compras
  ///
  /// In pt, this message translates to:
  /// **'Solicitação de restauração de compras concluída.'**
  String get subscriptionFeedbackRestoreCompleted;

  /// Erro quando a loja de compras no app está indisponível
  ///
  /// In pt, this message translates to:
  /// **'A loja de aplicativos não está disponível neste dispositivo.'**
  String get subscriptionErrorStoreUnavailable;

  /// Erro quando os produtos não são encontrados
  ///
  /// In pt, this message translates to:
  /// **'Nenhum plano de assinatura foi encontrado na loja.'**
  String get subscriptionErrorProductsNotFound;

  /// Erro genérico durante a compra
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível concluir a assinatura. Tente novamente.'**
  String get subscriptionErrorPurchaseFailed;

  /// Erro ao restaurar compras
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível restaurar suas compras.'**
  String get subscriptionErrorRestoreFailed;

  /// Erro quando o usuário não está autenticado
  ///
  /// In pt, this message translates to:
  /// **'Você precisa estar autenticado para realizar uma assinatura.'**
  String get subscriptionErrorUnauthenticated;

  /// Erro ao salvar compra no Firestore
  ///
  /// In pt, this message translates to:
  /// **'Sua compra foi processada, mas falhou ao salvar no banco de dados.'**
  String get subscriptionErrorPersistenceFailed;

  /// Erro desconhecido no fluxo de assinatura
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado na assinatura.'**
  String get subscriptionErrorUnknown;

  /// Botão na aba de perfil para abrir a tela de assinaturas
  ///
  /// In pt, this message translates to:
  /// **'Ver planos Premium'**
  String get subscriptionViewPlansAction;

  /// Título da aba de perfil no mobile
  ///
  /// In pt, this message translates to:
  /// **'Perfil'**
  String get profileTitle;

  /// Título principal da tela de perfil no tablet
  ///
  /// In pt, this message translates to:
  /// **'Perfil do Estudante'**
  String get profileStudentTitle;

  /// Subtítulo da tela de perfil no tablet
  ///
  /// In pt, this message translates to:
  /// **'Gerencie seus dados pessoais, vínculo institucional e assinatura.'**
  String get profileStudentSubtitle;

  /// Badge de semestre corrente no cabeçalho do tablet
  ///
  /// In pt, this message translates to:
  /// **'Semestre corrente'**
  String get profileCurrentSemesterBadge;

  /// Botão para editar dados pessoais no card de identidade mobile
  ///
  /// In pt, this message translates to:
  /// **'Editar dados pessoais'**
  String get profileEditPersonalData;

  /// Botão curto para editar dados no card de identidade tablet
  ///
  /// In pt, this message translates to:
  /// **'Editar dados'**
  String get profileEditDataShort;

  /// Tooltip do botão de câmera sobre a foto de perfil
  ///
  /// In pt, this message translates to:
  /// **'Alterar foto de perfil'**
  String get profileChangePhotoTooltip;

  /// Badge de matrícula ativa no card de identidade
  ///
  /// In pt, this message translates to:
  /// **'Matrícula Ativa'**
  String get profileActiveEnrollment;

  /// Badge de registro acadêmico no perfil
  ///
  /// In pt, this message translates to:
  /// **'RA {number}'**
  String profileRaBadge(String number);

  /// Título do card de dados acadêmicos
  ///
  /// In pt, this message translates to:
  /// **'Dados Acadêmicos'**
  String get profileAcademicDataTitle;

  /// Subtítulo do card de dados acadêmicos no mobile
  ///
  /// In pt, this message translates to:
  /// **'Vínculo institucional vigente'**
  String get profileAcademicDataSubtitle;

  /// Subtítulo do card de dados acadêmicos no tablet
  ///
  /// In pt, this message translates to:
  /// **'Informações da instituição de ensino e matrícula'**
  String get profileAcademicDataTabletSubtitle;

  /// Rótulo curto de instituição
  ///
  /// In pt, this message translates to:
  /// **'Instituição'**
  String get profileInstitutionLabel;

  /// Rótulo completo de instituição de ensino
  ///
  /// In pt, this message translates to:
  /// **'Instituição de Ensino'**
  String get profileInstitutionFullLabel;

  /// Rótulo do campus
  ///
  /// In pt, this message translates to:
  /// **'Campus'**
  String get profileCampusLabel;

  /// Rótulo do curso
  ///
  /// In pt, this message translates to:
  /// **'Curso'**
  String get profileCourseLabel;

  /// Rótulo do semestre atual
  ///
  /// In pt, this message translates to:
  /// **'Semestre Atual'**
  String get profileCurrentSemesterLabel;

  /// Rótulo do turno e modalidade
  ///
  /// In pt, this message translates to:
  /// **'Turno / Modalidade'**
  String get profileShiftModalityLabel;

  /// Rótulo da previsão de conclusão
  ///
  /// In pt, this message translates to:
  /// **'Previsão de Conclusão'**
  String get profileExpectedGraduationLabel;

  /// Fallback para campo acadêmico não preenchido
  ///
  /// In pt, this message translates to:
  /// **'Não informado'**
  String get profileNotInformed;

  /// Título do card de assinatura no perfil
  ///
  /// In pt, this message translates to:
  /// **'Plano Contratado'**
  String get profileContractedPlanTitle;

  /// Subtítulo do card de assinatura no perfil
  ///
  /// In pt, this message translates to:
  /// **'Detalhes da sua assinatura'**
  String get profileContractedPlanSubtitle;

  /// Status de assinatura ativa
  ///
  /// In pt, this message translates to:
  /// **'Ativo'**
  String get profilePlanStatusActive;

  /// Status de assinatura pendente
  ///
  /// In pt, this message translates to:
  /// **'Pendente'**
  String get profilePlanStatusPending;

  /// Status de plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'Free'**
  String get profilePlanStatusFree;

  /// Nome do plano Premium
  ///
  /// In pt, this message translates to:
  /// **'Academic Life Premium'**
  String get profilePlanPremiumName;

  /// Nome do plano Free
  ///
  /// In pt, this message translates to:
  /// **'Academic Life Free'**
  String get profilePlanFreeName;

  /// Preço exibido no plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'Grátis'**
  String get profilePlanFreePrice;

  /// Dica exibida quando o usuário está no plano gratuito
  ///
  /// In pt, this message translates to:
  /// **'Faça upgrade para desbloquear importação automática e relatórios avançados.'**
  String get profilePlanFreeHint;

  /// Dica exibida quando a assinatura está pendente
  ///
  /// In pt, this message translates to:
  /// **'Pagamento aguardando confirmação da loja.'**
  String get profilePlanPendingHint;

  /// Dica exibida quando a assinatura está ativa
  ///
  /// In pt, this message translates to:
  /// **'Assinatura ativa gerenciada pela loja de aplicativos.'**
  String get profilePlanActiveStoreHint;

  /// Botão para abrir a tela de assinaturas
  ///
  /// In pt, this message translates to:
  /// **'Gerenciar assinatura'**
  String get profileManageSubscription;

  /// Botão de logout no perfil mobile
  ///
  /// In pt, this message translates to:
  /// **'Sair da conta'**
  String get profileLogoutAction;

  /// Botão curto de logout no cabeçalho tablet
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get profileLogoutShort;

  /// Título de confirmação de logout
  ///
  /// In pt, this message translates to:
  /// **'Deseja realmente sair da sua conta?'**
  String get profileLogoutConfirmTitle;

  /// Mensagem explicativa na confirmação de logout
  ///
  /// In pt, this message translates to:
  /// **'Seus dados acadêmicos permanecerão salvos na nuvem.'**
  String get profileLogoutConfirmMessage;

  /// Botão que confirma a saída da conta
  ///
  /// In pt, this message translates to:
  /// **'Confirmar saída'**
  String get profileLogoutConfirmAction;

  /// Botão de cancelar
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get profileCancelAction;

  /// Rodapé com versão do aplicativo
  ///
  /// In pt, this message translates to:
  /// **'Academic Life • Versão {version}'**
  String profileVersionFooter(String version);

  /// Título da tela/modal de edição de perfil
  ///
  /// In pt, this message translates to:
  /// **'Editar Dados do Perfil'**
  String get profileEditTitle;

  /// Subtítulo da tela/modal de edição de perfil
  ///
  /// In pt, this message translates to:
  /// **'Atualize suas informações pessoais e acadêmicas'**
  String get profileEditSubtitle;

  /// Título da linha de foto na edição de perfil
  ///
  /// In pt, this message translates to:
  /// **'Foto de perfil'**
  String get profilePhotoSectionTitle;

  /// Dica de formato e tamanho de foto
  ///
  /// In pt, this message translates to:
  /// **'JPG ou PNG até 5 MB'**
  String get profilePhotoHint;

  /// Botão curto para alterar foto
  ///
  /// In pt, this message translates to:
  /// **'Alterar'**
  String get profilePhotoChangeAction;

  /// Botão para alterar foto no modal tablet
  ///
  /// In pt, this message translates to:
  /// **'Alterar foto'**
  String get profilePhotoChangeFullAction;

  /// Rótulo do campo de nome completo no perfil
  ///
  /// In pt, this message translates to:
  /// **'Nome completo'**
  String get profileFullNameLabel;

  /// Rótulo do campo de e-mail institucional
  ///
  /// In pt, this message translates to:
  /// **'E-mail institucional'**
  String get profileInstitutionalEmailLabel;

  /// Rótulo do campo de RA ou matrícula
  ///
  /// In pt, this message translates to:
  /// **'RA / Matrícula'**
  String get profileRaFieldLabel;

  /// Botão salvar no formulário mobile
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get profileSaveAction;

  /// Botão salvar alterações no modal tablet
  ///
  /// In pt, this message translates to:
  /// **'Salvar Alterações'**
  String get profileSaveChangesAction;

  /// Tooltip do botão fechar modal
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get profileCloseAction;

  /// Título do seletor de origem da foto
  ///
  /// In pt, this message translates to:
  /// **'Atualizar foto de perfil'**
  String get profilePhotoSheetTitle;

  /// Subtítulo do seletor de origem da foto
  ///
  /// In pt, this message translates to:
  /// **'Escolha de onde deseja selecionar sua nova imagem.'**
  String get profilePhotoSheetSubtitle;

  /// Opção de câmera no seletor de foto
  ///
  /// In pt, this message translates to:
  /// **'Tirar foto com a câmera'**
  String get profilePhotoSourceCamera;

  /// Opção de galeria no seletor de foto
  ///
  /// In pt, this message translates to:
  /// **'Escolher da galeria'**
  String get profilePhotoSourceGallery;

  /// Opção de disco/arquivos no seletor de foto
  ///
  /// In pt, this message translates to:
  /// **'Escolher dos arquivos do dispositivo'**
  String get profilePhotoSourceStorage;

  /// Opção para remover a foto de perfil
  ///
  /// In pt, this message translates to:
  /// **'Remover foto atual'**
  String get profilePhotoRemoveAction;

  /// Título do diálogo quando a permissão foi negada permanentemente
  ///
  /// In pt, this message translates to:
  /// **'Permissão necessária'**
  String get profilePermissionDialogTitle;

  /// Mensagem de permissão permanente negada para câmera
  ///
  /// In pt, this message translates to:
  /// **'O acesso à câmera está bloqueado. Habilite a permissão nas configurações do dispositivo para tirar uma foto.'**
  String get profilePermissionCameraMessage;

  /// Mensagem de permissão permanente negada para galeria
  ///
  /// In pt, this message translates to:
  /// **'O acesso à galeria está bloqueado. Habilite a permissão nas configurações do dispositivo para selecionar uma imagem.'**
  String get profilePermissionGalleryMessage;

  /// Mensagem de permissão permanente negada para disco/armazenamento
  ///
  /// In pt, this message translates to:
  /// **'O acesso ao armazenamento do dispositivo está bloqueado. Habilite a permissão nas configurações para escolher uma foto.'**
  String get profilePermissionStorageMessage;

  /// Ação para abrir as configurações do sistema
  ///
  /// In pt, this message translates to:
  /// **'Abrir configurações'**
  String get profileOpenSettingsAction;

  /// Mensagem de sucesso ao salvar alterações do perfil
  ///
  /// In pt, this message translates to:
  /// **'Perfil atualizado com sucesso!'**
  String get profileFeedbackUpdated;

  /// Mensagem de sucesso ao atualizar foto do perfil
  ///
  /// In pt, this message translates to:
  /// **'Foto de perfil atualizada com sucesso!'**
  String get profileFeedbackPhotoUpdated;

  /// Mensagem de sucesso ao remover foto do perfil
  ///
  /// In pt, this message translates to:
  /// **'Foto de perfil removida.'**
  String get profileFeedbackPhotoRemoved;

  /// Erro quando o nome está vazio ao salvar perfil
  ///
  /// In pt, this message translates to:
  /// **'Informe seu nome completo.'**
  String get profileErrorEmptyName;

  /// Erro quando não há usuário autenticado
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada. Faça login novamente.'**
  String get profileErrorUnauthenticated;

  /// Erro ao carregar perfil
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar os dados do perfil.'**
  String get profileErrorLoadFailed;

  /// Erro ao atualizar perfil
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível salvar as alterações do perfil.'**
  String get profileErrorUpdateFailed;

  /// Erro ao enviar foto de perfil
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar sua foto de perfil.'**
  String get profileErrorPhotoUploadFailed;

  /// Erro quando a foto selecionada passa de 5 MB
  ///
  /// In pt, this message translates to:
  /// **'A imagem selecionada excede o limite de 5 MB.'**
  String get profileErrorImageTooLarge;

  /// Erro quando a permissão foi negada
  ///
  /// In pt, this message translates to:
  /// **'Permissão negada. Autorize o acesso para continuar.'**
  String get profileErrorPermissionDenied;

  /// Erro quando a permissão está bloqueada permanentemente
  ///
  /// In pt, this message translates to:
  /// **'Permissão bloqueada permanentemente. Abra as configurações do aparelho.'**
  String get profileErrorPermissionPermanentlyDenied;

  /// Erro ao encerrar sessão
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível sair da conta.'**
  String get profileErrorSignOutFailed;

  /// Erro desconhecido no perfil
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado no perfil.'**
  String get profileErrorUnknown;

  /// Título principal da tela financeira
  ///
  /// In pt, this message translates to:
  /// **'Financeiro'**
  String get financeTitle;

  /// Subtítulo da tela financeira no mobile
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe seus pagamentos e boletos'**
  String get financeMobileSubtitle;

  /// Subtítulo da tela financeira no tablet
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe pagamentos, reajustes e situação dos seus boletos.'**
  String get financeTabletSubtitle;

  /// Botão de importar pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Importar'**
  String get financeImportAction;

  /// Botão de adicionar novo pagamento
  ///
  /// In pt, this message translates to:
  /// **'Novo'**
  String get financeNewAction;

  /// Tooltip do botão de importar pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Importar pagamentos'**
  String get financeImportTooltip;

  /// Tooltip do botão de adicionar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Adicionar pagamento'**
  String get financeAddTooltip;

  /// Título de fallback do KPI de total pago
  ///
  /// In pt, this message translates to:
  /// **'Total Gasto'**
  String get financeKpiTotalPaidTitle;

  /// Título de fallback do KPI de total em aberto
  ///
  /// In pt, this message translates to:
  /// **'Em Aberto'**
  String get financeKpiTotalOpenTitle;

  /// Título de fallback do KPI de próximo vencimento
  ///
  /// In pt, this message translates to:
  /// **'Próx. Vencimento'**
  String get financeKpiNextDueTitle;

  /// Título de fallback do KPI de boletos
  ///
  /// In pt, this message translates to:
  /// **'Boletos'**
  String get financeKpiBillsTitle;

  /// Subtítulo de fallback quando não há registros
  ///
  /// In pt, this message translates to:
  /// **'Sem registros'**
  String get financeKpiEmptySubtitle;

  /// Subtítulo de fallback quando não há boletos em aberto
  ///
  /// In pt, this message translates to:
  /// **'Nenhum boleto'**
  String get financeKpiEmptyBillsSubtitle;

  /// Subtítulo de fallback quando não há vencimentos
  ///
  /// In pt, this message translates to:
  /// **'Nenhum vencimento'**
  String get financeKpiEmptyDueSubtitle;

  /// Placeholder do campo de busca de pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Buscar por parcela, tipo, plano ou data...'**
  String get financeSearchHint;

  /// Filtro padrão de todos os pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Todos'**
  String get financeFilterAll;

  /// Filtro de pagamentos quitados
  ///
  /// In pt, this message translates to:
  /// **'Pagos'**
  String get financeFilterPaid;

  /// Filtro de pagamentos em aberto
  ///
  /// In pt, this message translates to:
  /// **'Em aberto'**
  String get financeFilterOpen;

  /// Filtro de mensalidades CD
  ///
  /// In pt, this message translates to:
  /// **'CD'**
  String get financeFilterCd;

  /// Filtro de taxas TX
  ///
  /// In pt, this message translates to:
  /// **'TX'**
  String get financeFilterTx;

  /// Título da lista de pagamentos no mobile
  ///
  /// In pt, this message translates to:
  /// **'Lista de Pagamentos'**
  String get financeListTitle;

  /// Título da tabela de pagamentos no tablet
  ///
  /// In pt, this message translates to:
  /// **'Histórico de Pagamentos'**
  String get financeHistoryTitle;

  /// Contagem de registros exibida na tela financeira
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 registro} other{{count} registros}}'**
  String financeRecordsCount(int count);

  /// Mensagem quando a busca ou filtro não retorna pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Nenhum pagamento encontrado para os filtros selecionados.'**
  String get financeNoFilterResults;

  /// Coluna Sequência na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Seq'**
  String get financeColSeq;

  /// Coluna Parcela na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Parc'**
  String get financeColInstallment;

  /// Coluna Tipo na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get financeColType;

  /// Coluna Plano de Pagamento na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Plano Pgto'**
  String get financeColPlan;

  /// Coluna Vencimento na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Vencimento'**
  String get financeColDueDate;

  /// Coluna Valor do Documento na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Valor Doc'**
  String get financeColDocValue;

  /// Coluna Data de Pagamento na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Data Pgto'**
  String get financeColPaidDate;

  /// Coluna Valor Pago na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Valor Pago'**
  String get financeColPaidValue;

  /// Coluna Situação na tabela financeira
  ///
  /// In pt, this message translates to:
  /// **'Situação'**
  String get financeColStatus;

  /// Prefixo de vencimento no card mobile
  ///
  /// In pt, this message translates to:
  /// **'Venc: {date}'**
  String financeDuePrefix(String date);

  /// Rodapé com sequência e plano no card mobile
  ///
  /// In pt, this message translates to:
  /// **'Seq {seq} • Plano {plan}'**
  String financeSeqPlanFormat(String seq, String plan);

  /// Título da tela de detalhes do pagamento
  ///
  /// In pt, this message translates to:
  /// **'Detalhe do Pagamento'**
  String get financeDetailTitle;

  /// Rótulo do valor do documento no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Valor do Documento'**
  String get financeDetailDocValueLabel;

  /// Texto de vencimento no detalhe do pagamento
  ///
  /// In pt, this message translates to:
  /// **'Vencimento em {date}'**
  String financeDetailDueOn(String date);

  /// Título da seção de detalhamento do pagamento
  ///
  /// In pt, this message translates to:
  /// **'Dados do Lançamento'**
  String get financeDetailSectionTitle;

  /// Subtítulo da seção de detalhamento do pagamento
  ///
  /// In pt, this message translates to:
  /// **'Registro completo da parcela'**
  String get financeDetailSectionSubtitle;

  /// Rótulo Sequência no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Sequência (SEQ)'**
  String get financeDetailSeq;

  /// Rótulo Parcela no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Parcela (PARC)'**
  String get financeDetailInstallment;

  /// Rótulo Tipo no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get financeDetailType;

  /// Rótulo Plano de Pagamento no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Plano de Pagamento'**
  String get financeDetailPlan;

  /// Rótulo Vencimento no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Vencimento'**
  String get financeDetailDueDate;

  /// Rótulo Variação vs anterior no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Variação vs. anterior'**
  String get financeDetailVariation;

  /// Rótulo Data de Pagamento no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Data de Pagamento'**
  String get financeDetailPaidDate;

  /// Rótulo Valor Pago no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Valor Pago'**
  String get financeDetailPaidValue;

  /// Rótulo Estorno no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Estorno'**
  String get financeDetailRefund;

  /// Rótulo Observação no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Observação (OBS)'**
  String get financeDetailNotes;

  /// Título de campos adicionais no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Campos Adicionais'**
  String get financeDetailAdditionalFields;

  /// Botão para abrir edição do pagamento
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get financeEditAction;

  /// Título do estado vazio do financeiro
  ///
  /// In pt, this message translates to:
  /// **'Nenhum pagamento registrado'**
  String get financeEmptyTitle;

  /// Descrição do estado vazio do financeiro
  ///
  /// In pt, this message translates to:
  /// **'Adicione seus boletos e taxas manualmente ou importe automaticamente do portal da sua universidade para acompanhar vencimentos e situação financeira.'**
  String get financeEmptyDescription;

  /// CTA para importar do portal no estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Importar do Portal'**
  String get financeEmptyImportCta;

  /// CTA para adicionar pagamento no estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Pagamento'**
  String get financeEmptyAddCta;

  /// Título do formulário de novo pagamento
  ///
  /// In pt, this message translates to:
  /// **'Novo Pagamento'**
  String get financeNewPaymentTitle;

  /// Subtítulo do formulário de novo pagamento
  ///
  /// In pt, this message translates to:
  /// **'Registre um boleto, mensalidade ou taxa'**
  String get financeNewPaymentSubtitle;

  /// Título do formulário de edição de pagamento
  ///
  /// In pt, this message translates to:
  /// **'Editar Pagamento'**
  String get financeEditPaymentTitle;

  /// Subtítulo do formulário de edição de pagamento
  ///
  /// In pt, this message translates to:
  /// **'Atualize os dados ou exclua este lançamento'**
  String get financeEditPaymentSubtitle;

  /// Cabeçalho da seção de dados principais do formulário
  ///
  /// In pt, this message translates to:
  /// **'Dados Principais'**
  String get financeFormMainDataSection;

  /// Rótulo do campo Tipo no formulário
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get financeFormTypeLabel;

  /// Opção CD no campo Tipo
  ///
  /// In pt, this message translates to:
  /// **'CD — Mensalidade'**
  String get financeFormTypeCd;

  /// Opção TX no campo Tipo
  ///
  /// In pt, this message translates to:
  /// **'TX — Taxa'**
  String get financeFormTypeTx;

  /// Opção Outro no campo Tipo
  ///
  /// In pt, this message translates to:
  /// **'Outro'**
  String get financeFormTypeOther;

  /// Rótulo do campo Situação no formulário
  ///
  /// In pt, this message translates to:
  /// **'Situação'**
  String get financeFormStatusLabel;

  /// Opção Em aberto no campo Situação
  ///
  /// In pt, this message translates to:
  /// **'Em aberto (*DEVE)'**
  String get financeFormStatusOpen;

  /// Opção Pago no campo Situação
  ///
  /// In pt, this message translates to:
  /// **'Pago (OK)'**
  String get financeFormStatusPaid;

  /// Rótulo do campo Valor do documento
  ///
  /// In pt, this message translates to:
  /// **'Valor do documento'**
  String get financeFormDocValueLabel;

  /// Rótulo do campo Data de vencimento
  ///
  /// In pt, this message translates to:
  /// **'Data de vencimento'**
  String get financeFormDueDateLabel;

  /// Rótulo do campo Valor pago
  ///
  /// In pt, this message translates to:
  /// **'Valor pago'**
  String get financeFormPaidValueLabel;

  /// Rótulo do campo Data de pagamento
  ///
  /// In pt, this message translates to:
  /// **'Data de pagamento'**
  String get financeFormPaidDateLabel;

  /// Etiqueta de campo opcional
  ///
  /// In pt, this message translates to:
  /// **'Opcional'**
  String get financeFormOptionalTag;

  /// Título da seção de campos adicionais
  ///
  /// In pt, this message translates to:
  /// **'Campos Adicionais'**
  String get financeFormAdditionalSection;

  /// Subtítulo da seção de campos adicionais
  ///
  /// In pt, this message translates to:
  /// **'Adicione informações extras como parcela ou plano'**
  String get financeFormAdditionalSubtitle;

  /// Placeholder do nome do campo adicional
  ///
  /// In pt, this message translates to:
  /// **'Nome do campo'**
  String get financeFormFieldNameHint;

  /// Placeholder do valor do campo adicional
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get financeFormFieldValueHint;

  /// Botão para adicionar novo campo adicional
  ///
  /// In pt, this message translates to:
  /// **'Adicionar campo'**
  String get financeFormAddFieldAction;

  /// Tooltip para remover campo adicional
  ///
  /// In pt, this message translates to:
  /// **'Remover campo'**
  String get financeFormRemoveFieldTooltip;

  /// Botão cancelar no formulário
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get financeFormCancelAction;

  /// Botão salvar no formulário
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get financeFormSaveAction;

  /// Botão atualizar na edição
  ///
  /// In pt, this message translates to:
  /// **'Atualizar'**
  String get financeFormUpdateAction;

  /// Botão excluir na edição
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get financeFormDeleteAction;

  /// Texto de confirmação antes de excluir o lançamento
  ///
  /// In pt, this message translates to:
  /// **'Confirmar exclusão?'**
  String get financeFormDeleteConfirmAction;

  /// Mensagem de sucesso ao criar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Pagamento registrado com sucesso!'**
  String get financeFeedbackAdded;

  /// Mensagem de sucesso ao atualizar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Pagamento atualizado com sucesso!'**
  String get financeFeedbackUpdated;

  /// Mensagem de sucesso ao excluir pagamento
  ///
  /// In pt, this message translates to:
  /// **'Pagamento excluído com sucesso!'**
  String get financeFeedbackDeleted;

  /// Erro quando não há usuário autenticado
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada. Faça login novamente.'**
  String get financeErrorUnauthenticated;

  /// Erro ao carregar pagamentos
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar os dados financeiros.'**
  String get financeErrorLoadFailed;

  /// Erro ao salvar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível salvar o pagamento.'**
  String get financeErrorSaveFailed;

  /// Erro ao atualizar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar o pagamento.'**
  String get financeErrorUpdateFailed;

  /// Erro ao excluir pagamento
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível excluir o pagamento.'**
  String get financeErrorDeleteFailed;

  /// Erro desconhecido no financeiro
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado no financeiro.'**
  String get financeErrorUnknown;

  /// Botão para tentar carregar novamente as disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get disciplinesRetryAction;

  /// Placeholder do campo de busca de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Buscar por disciplina ou professor...'**
  String get disciplinesSearchHint;

  /// Título quando a busca ou filtro não encontra disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma disciplina encontrada'**
  String get disciplinesSearchEmptyTitle;

  /// Subtítulo quando a busca ou filtro não encontra disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Tente mudar o filtro ou termo de busca'**
  String get disciplinesSearchEmptySubtitle;

  /// Título do estado vazio da lista de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma disciplina cadastrada'**
  String get disciplinesEmptyTitle;

  /// Subtítulo do estado vazio da lista de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Adicione suas matérias manualmente ou importe automaticamente do portal da sua universidade para acompanhar médias, faltas e provas.'**
  String get disciplinesEmptySubtitle;

  /// Botão para importar disciplinas do portal no estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Importar do Portal'**
  String get disciplinesEmptyImportAction;

  /// Botão para cadastrar disciplina manualmente no estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar Disciplina'**
  String get disciplinesEmptyAddAction;

  /// Título do card de sincronização acadêmica
  ///
  /// In pt, this message translates to:
  /// **'Conexão Acadêmica Ativa'**
  String get disciplinesEmptySyncTitle;

  /// Subtítulo do card de sincronização acadêmica
  ///
  /// In pt, this message translates to:
  /// **'Sincronize com SIGAA, Moodle ou Blackboard'**
  String get disciplinesEmptySyncSubtitle;

  /// Filtro padrão para exibir todas as disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Todas'**
  String get disciplinesFilterAll;

  /// Filtro padrão para disciplinas em atenção
  ///
  /// In pt, this message translates to:
  /// **'Em atenção'**
  String get disciplinesFilterAttention;

  /// Filtro padrão para disciplinas aprovadas
  ///
  /// In pt, this message translates to:
  /// **'Aprovadas'**
  String get disciplinesFilterApproved;

  /// Filtro padrão para disciplinas em andamento
  ///
  /// In pt, this message translates to:
  /// **'Em andamento'**
  String get disciplinesFilterInProgress;

  /// Título do indicador de média ponderada semestral
  ///
  /// In pt, this message translates to:
  /// **'MÉDIA PONDERADA SEMESTRAL'**
  String get disciplinesPerformanceAverageTitle;

  /// Texto exibido quando não há registros de desempenho
  ///
  /// In pt, this message translates to:
  /// **'Sem registros'**
  String get disciplinesPerformanceNoRecords;

  /// Título do card de disciplinas ativas
  ///
  /// In pt, this message translates to:
  /// **'DISCIPLINAS ATIVAS'**
  String get disciplinesPerformanceActiveTitle;

  /// Subtítulo quando não há disciplinas ativas
  ///
  /// In pt, this message translates to:
  /// **'Sem disciplinas ativas'**
  String get disciplinesPerformanceActiveEmpty;

  /// Título do card de aprovações
  ///
  /// In pt, this message translates to:
  /// **'APROVAÇÕES'**
  String get disciplinesPerformanceApprovalsTitle;

  /// Subtítulo quando não há avaliações ou aprovações
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma avaliação'**
  String get disciplinesPerformanceApprovalsEmpty;

  /// Rótulo de porcentagem de presença na disciplina
  ///
  /// In pt, this message translates to:
  /// **'Presença: {percentage}%'**
  String disciplinesAttendanceLabel(int percentage);

  /// Texto exibido quando a nota de uma avaliação ainda não foi lançada
  ///
  /// In pt, this message translates to:
  /// **'Pendente'**
  String get disciplinesGradePending;

  /// Texto quando a disciplina não possui avaliações cadastradas
  ///
  /// In pt, this message translates to:
  /// **'Sem avaliações registradas'**
  String get disciplinesNoEvaluationsRegistered;

  /// Tipo padrão de avaliação quando o servidor não informa um tipo
  ///
  /// In pt, this message translates to:
  /// **'Avaliação'**
  String get disciplineGradeDefaultType;

  /// Rótulo do peso de uma avaliação
  ///
  /// In pt, this message translates to:
  /// **'Peso: {weight}'**
  String disciplineGradeWeightLabel(String weight);

  /// Nome substituto quando uma avaliação não possui título
  ///
  /// In pt, this message translates to:
  /// **'Avaliação sem nome'**
  String get disciplineGradeUntitled;

  /// Título do formulário de criação de avaliação
  ///
  /// In pt, this message translates to:
  /// **'Nova Avaliação'**
  String get disciplineNewGradeTitle;

  /// Título do formulário de edição de avaliação
  ///
  /// In pt, this message translates to:
  /// **'Editar Avaliação'**
  String get disciplineEditGradeTitle;

  /// Subtítulo do formulário de avaliação
  ///
  /// In pt, this message translates to:
  /// **'Insira os detalhes da prova, trabalho ou atividade'**
  String get disciplineNewGradeSubtitle;

  /// Rótulo do campo de título da avaliação
  ///
  /// In pt, this message translates to:
  /// **'Título da Avaliação'**
  String get disciplineGradeTitleLabel;

  /// Placeholder do campo de título da avaliação
  ///
  /// In pt, this message translates to:
  /// **'Ex: Prova 1 (P1), Trabalho Prático'**
  String get disciplineGradeTitleHint;

  /// Rótulo da seleção de tipo de avaliação
  ///
  /// In pt, this message translates to:
  /// **'Tipo de Avaliação'**
  String get disciplineGradeTypeLabel;

  /// Rótulo do campo de peso da avaliação
  ///
  /// In pt, this message translates to:
  /// **'Peso / Porcentagem'**
  String get disciplineGradeWeightFieldLabel;

  /// Placeholder do campo de peso da avaliação
  ///
  /// In pt, this message translates to:
  /// **'Ex: 30% ou 3.0'**
  String get disciplineGradeWeightHint;

  /// Rótulo do campo de data da avaliação
  ///
  /// In pt, this message translates to:
  /// **'Data da Avaliação'**
  String get disciplineGradeDateLabel;

  /// Placeholder do campo de data da avaliação
  ///
  /// In pt, this message translates to:
  /// **'Ex: 28/10/2024'**
  String get disciplineGradeDateHint;

  /// Rótulo do campo de nota obtida
  ///
  /// In pt, this message translates to:
  /// **'Nota Obtida (Opcional)'**
  String get disciplineGradeObtainedLabel;

  /// Subtítulo explicando que o campo de nota é opcional
  ///
  /// In pt, this message translates to:
  /// **'Deixe em branco se pendente'**
  String get disciplineGradeObtainedHint;

  /// Botão para salvar uma avaliação
  ///
  /// In pt, this message translates to:
  /// **'Salvar Nota'**
  String get disciplineSaveGradeAction;

  /// Tipo de avaliação Prova
  ///
  /// In pt, this message translates to:
  /// **'Prova'**
  String get disciplineEvaluationTypeExam;

  /// Tipo de avaliação Trabalho
  ///
  /// In pt, this message translates to:
  /// **'Trabalho'**
  String get disciplineEvaluationTypeAssignment;

  /// Tipo de avaliação Atividade
  ///
  /// In pt, this message translates to:
  /// **'Atividade'**
  String get disciplineEvaluationTypeActivity;

  /// Tipo de avaliação Seminário
  ///
  /// In pt, this message translates to:
  /// **'Seminário'**
  String get disciplineEvaluationTypeSeminar;

  /// Tipo de avaliação Exame
  ///
  /// In pt, this message translates to:
  /// **'Exame'**
  String get disciplineEvaluationTypeFinalExam;

  /// Título da página ao editar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Editar Disciplina'**
  String get disciplineEditTitle;

  /// Título da página ao criar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Nova Disciplina'**
  String get disciplineNewTitle;

  /// Subtítulo da página ao editar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Atualize as informações da matéria'**
  String get disciplineEditSubtitle;

  /// Subtítulo da página ao criar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Preencha as informações da matéria'**
  String get disciplineNewSubtitle;

  /// Título do diálogo para adicionar horário semanal
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Horário'**
  String get disciplineAddScheduleTitle;

  /// Placeholder do campo de horário semanal
  ///
  /// In pt, this message translates to:
  /// **'Ex: Terça: 14:00 - 16:30'**
  String get disciplineAddScheduleHint;

  /// Ação cancelar em diálogos de disciplina
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get disciplineCancelAction;

  /// Ação adicionar em diálogos de disciplina
  ///
  /// In pt, this message translates to:
  /// **'Adicionar'**
  String get disciplineAddAction;

  /// Título do diálogo de sucesso ao atualizar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina Atualizada'**
  String get disciplineUpdatedDialogTitle;

  /// Título do diálogo de sucesso ao salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina Salva'**
  String get disciplineSavedDialogTitle;

  /// Mensagem de sucesso ao atualizar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina atualizada com sucesso!'**
  String get disciplineUpdatedDialogMessage;

  /// Mensagem de sucesso ao salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina salva com sucesso!'**
  String get disciplineSavedDialogMessage;

  /// Título do diálogo de sucesso ao excluir disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina Excluída'**
  String get disciplineDeletedDialogTitle;

  /// Mensagem de sucesso ao excluir disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina excluída com sucesso!'**
  String get disciplineDeletedDialogMessage;

  /// Título da seção de identificação básica da disciplina
  ///
  /// In pt, this message translates to:
  /// **'Identificação Básica'**
  String get disciplineSectionBasicInfo;

  /// Rótulo do campo nome da disciplina
  ///
  /// In pt, this message translates to:
  /// **'Nome da Disciplina'**
  String get disciplineNameLabel;

  /// Placeholder do campo nome da disciplina
  ///
  /// In pt, this message translates to:
  /// **'Ex: Cálculo Diferencial e Integral I'**
  String get disciplineNameHint;

  /// Rótulo do campo código ou sigla da disciplina
  ///
  /// In pt, this message translates to:
  /// **'Código / Sigla'**
  String get disciplineCodeLabel;

  /// Placeholder do campo código da disciplina
  ///
  /// In pt, this message translates to:
  /// **'Ex: MAT011'**
  String get disciplineCodeHint;

  /// Título da seção de informações acadêmicas
  ///
  /// In pt, this message translates to:
  /// **'Informações Acadêmicas'**
  String get disciplineSectionAcademicInfo;

  /// Rótulo do campo período ou semestre
  ///
  /// In pt, this message translates to:
  /// **'Período / Semestre'**
  String get disciplineSemesterLabel;

  /// Placeholder do campo período ou semestre
  ///
  /// In pt, this message translates to:
  /// **'Ex: 2024.2 ou 1º Semestre'**
  String get disciplineSemesterHint;

  /// Rótulo do campo sala/bloco/turma
  ///
  /// In pt, this message translates to:
  /// **'Sala / Bloco / Turma'**
  String get disciplineRoomLabel;

  /// Placeholder do campo sala/bloco/turma
  ///
  /// In pt, this message translates to:
  /// **'Ex: Sala 304 - Bloco B'**
  String get disciplineRoomHint;

  /// Rótulo do campo nome do docente
  ///
  /// In pt, this message translates to:
  /// **'Nome do Docente / Professor'**
  String get disciplineProfessorLabel;

  /// Placeholder do campo nome do docente
  ///
  /// In pt, this message translates to:
  /// **'Ex: Prof. Roberto Guimarães'**
  String get disciplineProfessorHint;

  /// Título da seção de carga horária e presença
  ///
  /// In pt, this message translates to:
  /// **'Carga Horária & Presença'**
  String get disciplineSectionWorkload;

  /// Rótulo do campo carga horária total
  ///
  /// In pt, this message translates to:
  /// **'Carga Total'**
  String get disciplineWorkloadLabel;

  /// Placeholder do campo carga horária total
  ///
  /// In pt, this message translates to:
  /// **'Ex: 60h'**
  String get disciplineWorkloadHint;

  /// Rótulo do campo limite de faltas
  ///
  /// In pt, this message translates to:
  /// **'Limite de Faltas'**
  String get disciplineAbsenceLimitLabel;

  /// Placeholder do campo limite de faltas
  ///
  /// In pt, this message translates to:
  /// **'Ex: 15 faltas ou 25%'**
  String get disciplineAbsenceLimitHint;

  /// Rótulo dos horários semanais das aulas
  ///
  /// In pt, this message translates to:
  /// **'Horários Semanais das Aulas'**
  String get disciplineScheduleTimesLabel;

  /// Indicação de campo opcional
  ///
  /// In pt, this message translates to:
  /// **'Opcional'**
  String get disciplineOptionalTag;

  /// Descrição dos horários semanais das aulas
  ///
  /// In pt, this message translates to:
  /// **'Configure os dias de encontro para receber lembretes automáticos'**
  String get disciplineScheduleTimesHint;

  /// Botão chip para adicionar horário semanal
  ///
  /// In pt, this message translates to:
  /// **'Adicionar horário'**
  String get disciplineAddScheduleChip;

  /// Título da seção de critérios de avaliação enviados ao servidor
  ///
  /// In pt, this message translates to:
  /// **'Critérios de Avaliação'**
  String get disciplineSectionApprovalRules;

  /// Rótulo do campo média mínima
  ///
  /// In pt, this message translates to:
  /// **'Média Mínima para Aprovação'**
  String get disciplineMinimumGradeLabel;

  /// Placeholder do campo média mínima
  ///
  /// In pt, this message translates to:
  /// **'Ex: 7.0'**
  String get disciplineMinimumGradeHint;

  /// Rótulo da seleção de sistema de avaliação
  ///
  /// In pt, this message translates to:
  /// **'Sistema de Avaliação'**
  String get disciplineGradingSystemLabel;

  /// Título da opção média simples
  ///
  /// In pt, this message translates to:
  /// **'Média Simples'**
  String get disciplineGradingSystemArithmeticTitle;

  /// Descrição da opção média simples
  ///
  /// In pt, this message translates to:
  /// **'Soma dividida pelo total'**
  String get disciplineGradingSystemArithmeticSubtitle;

  /// Título da opção média ponderada
  ///
  /// In pt, this message translates to:
  /// **'Ponderada'**
  String get disciplineGradingSystemWeightedTitle;

  /// Descrição da opção média ponderada
  ///
  /// In pt, this message translates to:
  /// **'Pesos atribuídos a cada prova'**
  String get disciplineGradingSystemWeightedSubtitle;

  /// Título da opção pontos cumulativos
  ///
  /// In pt, this message translates to:
  /// **'Cumulativa'**
  String get disciplineGradingSystemPointsTitle;

  /// Descrição da opção pontos cumulativos
  ///
  /// In pt, this message translates to:
  /// **'Acúmulo de pontos corridos'**
  String get disciplineGradingSystemPointsSubtitle;

  /// Título da seção de avaliações e notas
  ///
  /// In pt, this message translates to:
  /// **'Avaliações & Notas'**
  String get disciplineSectionEvaluations;

  /// Subtítulo da seção de avaliações e notas
  ///
  /// In pt, this message translates to:
  /// **'Adicione as provas, trabalhos e notas do semestre'**
  String get disciplineSectionEvaluationsSubtitle;

  /// Título quando não há avaliações na disciplina
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma avaliação cadastrada ainda'**
  String get disciplineEvaluationsEmptyTitle;

  /// Subtítulo quando não há avaliações na disciplina
  ///
  /// In pt, this message translates to:
  /// **'Você poderá adicionar provas parciais, trabalhos, seminários e pesos a qualquer momento do semestre.'**
  String get disciplineEvaluationsEmptySubtitle;

  /// Botão para adicionar a primeira avaliação
  ///
  /// In pt, this message translates to:
  /// **'Adicionar Primeira Avaliação'**
  String get disciplineAddFirstEvaluationAction;

  /// Texto do botão excluir disciplina
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get disciplineDeleteAction;

  /// Tooltip do botão excluir disciplina
  ///
  /// In pt, this message translates to:
  /// **'Excluir disciplina'**
  String get disciplineDeleteTooltip;

  /// Texto do botão salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get disciplineSaveAction;

  /// Tooltip do botão salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Salvar disciplina'**
  String get disciplineSaveTooltip;

  /// Título do diálogo de confirmação ao atualizar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Atualizar Disciplina'**
  String get disciplineConfirmUpdateTitle;

  /// Título do diálogo de confirmação ao salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Salvar Disciplina'**
  String get disciplineConfirmSaveTitle;

  /// Mensagem de confirmação ao atualizar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Deseja salvar as alterações desta disciplina?'**
  String get disciplineConfirmUpdateMessage;

  /// Mensagem de confirmação ao salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Deseja salvar esta nova disciplina?'**
  String get disciplineConfirmSaveMessage;

  /// Botão confirmar atualização de disciplina
  ///
  /// In pt, this message translates to:
  /// **'Atualizar'**
  String get disciplineUpdateAction;

  /// Botão OK em diálogos de disciplina
  ///
  /// In pt, this message translates to:
  /// **'OK'**
  String get disciplineOkAction;

  /// Título do diálogo de confirmação de exclusão
  ///
  /// In pt, this message translates to:
  /// **'Excluir Disciplina'**
  String get disciplineConfirmDeleteTitle;

  /// Mensagem do diálogo de confirmação de exclusão
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja excluir esta disciplina?'**
  String get disciplineConfirmDeleteMessage;

  /// Erro quando não há usuário autenticado em disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada. Faça login novamente.'**
  String get disciplinesErrorUnauthenticated;

  /// Erro ao carregar disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar as disciplinas.'**
  String get disciplinesErrorLoadFailed;

  /// Erro ao salvar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Erro ao salvar disciplina.'**
  String get disciplinesErrorSaveFailed;

  /// Erro ao atualizar disciplina
  ///
  /// In pt, this message translates to:
  /// **'Erro ao atualizar disciplina.'**
  String get disciplinesErrorUpdateFailed;

  /// Erro ao excluir disciplina
  ///
  /// In pt, this message translates to:
  /// **'Erro ao excluir disciplina.'**
  String get disciplinesErrorDeleteFailed;

  /// Erro desconhecido em disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado nas disciplinas.'**
  String get disciplinesErrorUnknown;

  /// Título principal da página de agenda
  ///
  /// In pt, this message translates to:
  /// **'Agenda'**
  String get scheduleTitle;

  /// Subtítulo da agenda no modo mobile
  ///
  /// In pt, this message translates to:
  /// **'Provas, entregas, aulas e vencimentos'**
  String get scheduleSubtitle;

  /// Subtítulo da agenda no modo tablet
  ///
  /// In pt, this message translates to:
  /// **'Provas, entregas, aulas e vencimentos em um só lugar.'**
  String get scheduleTabletSubtitle;

  /// Rótulo auxiliar acima do semestre atual na agenda
  ///
  /// In pt, this message translates to:
  /// **'SEMESTRE CORRENTE'**
  String get scheduleSemesterCaption;

  /// Botão para importar agenda
  ///
  /// In pt, this message translates to:
  /// **'Importar'**
  String get scheduleImportAction;

  /// Botão para criar um novo evento na agenda
  ///
  /// In pt, this message translates to:
  /// **'Novo Evento'**
  String get scheduleNewEventAction;

  /// Botão para voltar ao dia atual na agenda
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get scheduleTodayAction;

  /// Botão para tentar carregar a agenda novamente
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get scheduleRetryAction;

  /// Aba de visualização mensal
  ///
  /// In pt, this message translates to:
  /// **'Mês'**
  String get scheduleViewMonth;

  /// Aba de visualização semanal
  ///
  /// In pt, this message translates to:
  /// **'Semana'**
  String get scheduleViewWeek;

  /// Aba de visualização diária
  ///
  /// In pt, this message translates to:
  /// **'Dia'**
  String get scheduleViewDay;

  /// Nome do mês Janeiro
  ///
  /// In pt, this message translates to:
  /// **'Janeiro'**
  String get scheduleMonthJanuary;

  /// Nome do mês Fevereiro
  ///
  /// In pt, this message translates to:
  /// **'Fevereiro'**
  String get scheduleMonthFebruary;

  /// Nome do mês Março
  ///
  /// In pt, this message translates to:
  /// **'Março'**
  String get scheduleMonthMarch;

  /// Nome do mês Abril
  ///
  /// In pt, this message translates to:
  /// **'Abril'**
  String get scheduleMonthApril;

  /// Nome do mês Maio
  ///
  /// In pt, this message translates to:
  /// **'Maio'**
  String get scheduleMonthMay;

  /// Nome do mês Junho
  ///
  /// In pt, this message translates to:
  /// **'Junho'**
  String get scheduleMonthJune;

  /// Nome do mês Julho
  ///
  /// In pt, this message translates to:
  /// **'Julho'**
  String get scheduleMonthJuly;

  /// Nome do mês Agosto
  ///
  /// In pt, this message translates to:
  /// **'Agosto'**
  String get scheduleMonthAugust;

  /// Nome do mês Setembro
  ///
  /// In pt, this message translates to:
  /// **'Setembro'**
  String get scheduleMonthSeptember;

  /// Nome do mês Outubro
  ///
  /// In pt, this message translates to:
  /// **'Outubro'**
  String get scheduleMonthOctober;

  /// Nome do mês Novembro
  ///
  /// In pt, this message translates to:
  /// **'Novembro'**
  String get scheduleMonthNovember;

  /// Nome do mês Dezembro
  ///
  /// In pt, this message translates to:
  /// **'Dezembro'**
  String get scheduleMonthDecember;

  /// Abreviação de Janeiro
  ///
  /// In pt, this message translates to:
  /// **'Jan'**
  String get scheduleMonthShortJan;

  /// Abreviação de Fevereiro
  ///
  /// In pt, this message translates to:
  /// **'Fev'**
  String get scheduleMonthShortFeb;

  /// Abreviação de Março
  ///
  /// In pt, this message translates to:
  /// **'Mar'**
  String get scheduleMonthShortMar;

  /// Abreviação de Abril
  ///
  /// In pt, this message translates to:
  /// **'Abr'**
  String get scheduleMonthShortApr;

  /// Abreviação de Maio
  ///
  /// In pt, this message translates to:
  /// **'Mai'**
  String get scheduleMonthShortMay;

  /// Abreviação de Junho
  ///
  /// In pt, this message translates to:
  /// **'Jun'**
  String get scheduleMonthShortJun;

  /// Abreviação de Julho
  ///
  /// In pt, this message translates to:
  /// **'Jul'**
  String get scheduleMonthShortJul;

  /// Abreviação de Agosto
  ///
  /// In pt, this message translates to:
  /// **'Ago'**
  String get scheduleMonthShortAug;

  /// Abreviação de Setembro
  ///
  /// In pt, this message translates to:
  /// **'Set'**
  String get scheduleMonthShortSep;

  /// Abreviação de Outubro
  ///
  /// In pt, this message translates to:
  /// **'Out'**
  String get scheduleMonthShortOct;

  /// Abreviação de Novembro
  ///
  /// In pt, this message translates to:
  /// **'Nov'**
  String get scheduleMonthShortNov;

  /// Abreviação de Dezembro
  ///
  /// In pt, this message translates to:
  /// **'Dez'**
  String get scheduleMonthShortDec;

  /// Abreviação de Domingo
  ///
  /// In pt, this message translates to:
  /// **'Dom'**
  String get scheduleWeekdayShortSun;

  /// Abreviação de Segunda
  ///
  /// In pt, this message translates to:
  /// **'Seg'**
  String get scheduleWeekdayShortMon;

  /// Abreviação de Terça
  ///
  /// In pt, this message translates to:
  /// **'Ter'**
  String get scheduleWeekdayShortTue;

  /// Abreviação de Quarta
  ///
  /// In pt, this message translates to:
  /// **'Qua'**
  String get scheduleWeekdayShortWed;

  /// Abreviação de Quinta
  ///
  /// In pt, this message translates to:
  /// **'Qui'**
  String get scheduleWeekdayShortThu;

  /// Abreviação de Sexta
  ///
  /// In pt, this message translates to:
  /// **'Sex'**
  String get scheduleWeekdayShortFri;

  /// Abreviação de Sábado
  ///
  /// In pt, this message translates to:
  /// **'Sáb'**
  String get scheduleWeekdayShortSat;

  /// Nome completo Domingo
  ///
  /// In pt, this message translates to:
  /// **'Domingo'**
  String get scheduleWeekdayFullSun;

  /// Nome completo Segunda-feira
  ///
  /// In pt, this message translates to:
  /// **'Segunda-feira'**
  String get scheduleWeekdayFullMon;

  /// Nome completo Terça-feira
  ///
  /// In pt, this message translates to:
  /// **'Terça-feira'**
  String get scheduleWeekdayFullTue;

  /// Nome completo Quarta-feira
  ///
  /// In pt, this message translates to:
  /// **'Quarta-feira'**
  String get scheduleWeekdayFullWed;

  /// Nome completo Quinta-feira
  ///
  /// In pt, this message translates to:
  /// **'Quinta-feira'**
  String get scheduleWeekdayFullThu;

  /// Nome completo Sexta-feira
  ///
  /// In pt, this message translates to:
  /// **'Sexta-feira'**
  String get scheduleWeekdayFullFri;

  /// Nome completo Sábado
  ///
  /// In pt, this message translates to:
  /// **'Sábado'**
  String get scheduleWeekdayFullSat;

  /// Título do painel lateral de detalhes do dia no tablet
  ///
  /// In pt, this message translates to:
  /// **'Detalhes do Dia'**
  String get scheduleDayDetailsTitle;

  /// Título da lista de eventos de um dia específico
  ///
  /// In pt, this message translates to:
  /// **'Eventos de {date}'**
  String scheduleEventsOfDay(String date);

  /// Título da lista de eventos na visualização semanal
  ///
  /// In pt, this message translates to:
  /// **'Semana ({range})'**
  String scheduleWeekHeading(String range);

  /// Título da lista de eventos na visualização diária
  ///
  /// In pt, this message translates to:
  /// **'Cronograma • {date}'**
  String scheduleDayScheduleHeading(String date);

  /// Contador de eventos
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 evento} other{{count} eventos}}'**
  String scheduleEventCount(int count);

  /// Contador de eventos agendados no banner do dia
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{0 eventos agendados} =1{1 evento agendado} other{{count} eventos agendados}}'**
  String scheduleEventsScheduledCount(int count);

  /// Indicador de eventos extras na célula do calendário
  ///
  /// In pt, this message translates to:
  /// **'+{count} mais'**
  String scheduleMoreEventsCount(int count);

  /// Título quando a agenda está completamente vazia
  ///
  /// In pt, this message translates to:
  /// **'Nenhum evento cadastrado'**
  String get scheduleEmptyTitle;

  /// Subtítulo quando a agenda está completamente vazia
  ///
  /// In pt, this message translates to:
  /// **'Sua agenda está vazia. Adicione provas, entregas e aulas ou importe seus compromissos.'**
  String get scheduleEmptySubtitle;

  /// Botão para criar evento no estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Novo evento'**
  String get scheduleEmptyNewEventAction;

  /// Botão para importar agenda no estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Importar Agenda'**
  String get scheduleEmptyImportAction;

  /// Título quando não há eventos no dia selecionado
  ///
  /// In pt, this message translates to:
  /// **'Nenhum evento neste dia'**
  String get scheduleDayEmptyTitle;

  /// Subtítulo quando não há eventos no dia selecionado
  ///
  /// In pt, this message translates to:
  /// **'Adicione um novo compromisso ou importe seu calendário acadêmico.'**
  String get scheduleDayEmptySubtitle;

  /// Título do painel lateral quando o dia não possui eventos
  ///
  /// In pt, this message translates to:
  /// **'Dia livre'**
  String get scheduleFreeDayTitle;

  /// Subtítulo do painel lateral quando o dia não possui eventos
  ///
  /// In pt, this message translates to:
  /// **'Nenhum evento cadastrado para esta data.'**
  String get scheduleFreeDaySubtitle;

  /// Título do formulário ao criar evento no mobile
  ///
  /// In pt, this message translates to:
  /// **'Novo Evento'**
  String get scheduleFormCreateTitle;

  /// Título do modal ao criar evento no tablet
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar Novo Evento'**
  String get scheduleFormCreateTabletTitle;

  /// Título do formulário ao editar evento
  ///
  /// In pt, this message translates to:
  /// **'Editar Evento'**
  String get scheduleFormEditTitle;

  /// Subtítulo do formulário ao criar evento no mobile
  ///
  /// In pt, this message translates to:
  /// **'Adicione um compromisso na sua agenda acadêmica'**
  String get scheduleFormCreateSubtitle;

  /// Subtítulo do modal ao criar evento no tablet
  ///
  /// In pt, this message translates to:
  /// **'Preencha os detalhes do compromisso e vincule a uma disciplina ou pagamento.'**
  String get scheduleFormCreateTabletSubtitle;

  /// Subtítulo do formulário ao editar evento
  ///
  /// In pt, this message translates to:
  /// **'Atualize ou remova o compromisso cadastrado'**
  String get scheduleFormEditSubtitle;

  /// Rótulo do campo título do evento
  ///
  /// In pt, this message translates to:
  /// **'Título'**
  String get scheduleFormTitleLabel;

  /// Placeholder do campo título do evento
  ///
  /// In pt, this message translates to:
  /// **'Ex: Avaliação Final P2 — Cálculo Numérico'**
  String get scheduleFormTitleHint;

  /// Rótulo do campo descrição do evento
  ///
  /// In pt, this message translates to:
  /// **'Descrição'**
  String get scheduleFormDescriptionLabel;

  /// Placeholder do campo descrição do evento
  ///
  /// In pt, this message translates to:
  /// **'Local, observações ou materiais necessários...'**
  String get scheduleFormDescriptionHint;

  /// Indicação de campo opcional no formulário da agenda
  ///
  /// In pt, this message translates to:
  /// **'Opcional'**
  String get scheduleFormOptionalTag;

  /// Rótulo do campo de início do evento
  ///
  /// In pt, this message translates to:
  /// **'Data e hora de início'**
  String get scheduleFormStartLabel;

  /// Placeholder do campo data e hora de início
  ///
  /// In pt, this message translates to:
  /// **'YYYY-MM-DDTHH:mm'**
  String get scheduleFormStartHint;

  /// Rótulo do campo de término do evento
  ///
  /// In pt, this message translates to:
  /// **'Data e hora de fim'**
  String get scheduleFormEndLabel;

  /// Placeholder do campo data e hora de fim
  ///
  /// In pt, this message translates to:
  /// **'YYYY-MM-DDTHH:mm'**
  String get scheduleFormEndHint;

  /// Rótulo da seção de vínculo no mobile
  ///
  /// In pt, this message translates to:
  /// **'Vincular registro'**
  String get scheduleFormLinkSectionLabel;

  /// Rótulo da seção de vínculo no tablet
  ///
  /// In pt, this message translates to:
  /// **'Vincular com disciplina ou pagamento'**
  String get scheduleFormLinkSectionTabletLabel;

  /// Opção sem vínculo no formulário do evento
  ///
  /// In pt, this message translates to:
  /// **'Nenhum'**
  String get scheduleFormLinkNone;

  /// Opção para vincular o evento a uma disciplina
  ///
  /// In pt, this message translates to:
  /// **'Disciplina'**
  String get scheduleFormLinkDiscipline;

  /// Opção para vincular o evento a um pagamento
  ///
  /// In pt, this message translates to:
  /// **'Pagamento'**
  String get scheduleFormLinkPayment;

  /// Rótulo do seletor de disciplina vinculada
  ///
  /// In pt, this message translates to:
  /// **'Selecionar disciplina'**
  String get scheduleFormSelectDisciplineLabel;

  /// Placeholder do seletor de disciplina
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma disciplina'**
  String get scheduleFormSelectDisciplineHint;

  /// Rótulo do seletor de pagamento vinculado
  ///
  /// In pt, this message translates to:
  /// **'Selecionar pagamento'**
  String get scheduleFormSelectPaymentLabel;

  /// Placeholder do seletor de pagamento
  ///
  /// In pt, this message translates to:
  /// **'Escolha um pagamento'**
  String get scheduleFormSelectPaymentHint;

  /// Aviso quando não há disciplinas disponíveis para vínculo
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma disciplina cadastrada para vincular.'**
  String get scheduleFormNoDisciplinesAvailable;

  /// Aviso quando não há pagamentos disponíveis para vínculo
  ///
  /// In pt, this message translates to:
  /// **'Nenhum pagamento cadastrado para vincular.'**
  String get scheduleFormNoPaymentsAvailable;

  /// Botão cancelar no formulário do evento
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get scheduleFormCancelAction;

  /// Botão salvar evento
  ///
  /// In pt, this message translates to:
  /// **'Salvar Evento'**
  String get scheduleFormSaveAction;

  /// Botão atualizar evento
  ///
  /// In pt, this message translates to:
  /// **'Atualizar Evento'**
  String get scheduleFormUpdateAction;

  /// Botão excluir evento
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get scheduleFormDeleteAction;

  /// Texto de confirmação antes de excluir evento
  ///
  /// In pt, this message translates to:
  /// **'Confirmar exclusão?'**
  String get scheduleFormDeleteConfirmAction;

  /// Feedback ao salvar novo evento
  ///
  /// In pt, this message translates to:
  /// **'Evento salvo com sucesso!'**
  String get scheduleFeedbackAdded;

  /// Feedback ao atualizar evento
  ///
  /// In pt, this message translates to:
  /// **'Evento atualizado com sucesso!'**
  String get scheduleFeedbackUpdated;

  /// Feedback ao excluir evento
  ///
  /// In pt, this message translates to:
  /// **'Evento excluído com sucesso!'**
  String get scheduleFeedbackDeleted;

  /// Erro quando não há usuário autenticado na agenda
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada. Faça login novamente.'**
  String get scheduleErrorUnauthenticated;

  /// Erro ao carregar eventos da agenda
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar a agenda.'**
  String get scheduleErrorLoadFailed;

  /// Erro ao salvar evento
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível salvar o evento.'**
  String get scheduleErrorSaveFailed;

  /// Erro ao atualizar evento
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível atualizar o evento.'**
  String get scheduleErrorUpdateFailed;

  /// Erro ao excluir evento
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível excluir o evento.'**
  String get scheduleErrorDeleteFailed;

  /// Erro desconhecido na agenda
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado na agenda.'**
  String get scheduleErrorUnknown;

  /// Título principal da página inicial/dashboard
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get dashboardTitle;

  /// Saudação personalizada com o nome do estudante
  ///
  /// In pt, this message translates to:
  /// **'Olá, {name}! 👋'**
  String dashboardGreetingNamed(String name);

  /// Saudação padrão quando o nome do usuário não está disponível
  ///
  /// In pt, this message translates to:
  /// **'Olá! 👋'**
  String get dashboardGreetingGeneric;

  /// Subtítulo exibido no dashboard quando não há dados cadastrados
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo ao Academic Life. Comece configurando seu semestre letivo.'**
  String get dashboardGreetingEmptySubtitle;

  /// Legenda do seletor de semestre no cabeçalho do dashboard
  ///
  /// In pt, this message translates to:
  /// **'Semestre Corrente'**
  String get dashboardSemesterCaption;

  /// Botão para tentar carregar novamente o dashboard
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get dashboardRetryAction;

  /// Título do card principal de média geral ponderada
  ///
  /// In pt, this message translates to:
  /// **'Média Geral Ponderada'**
  String get dashboardWeightedAverageTitle;

  /// Subtítulo do card de média geral ponderada
  ///
  /// In pt, this message translates to:
  /// **'Coeficiente Acumulado (CR)'**
  String get dashboardWeightedAverageSubtitle;

  /// Badge exibido quando ainda não existem dados acadêmicos
  ///
  /// In pt, this message translates to:
  /// **'Sem dados'**
  String get dashboardNoDataBadge;

  /// Rótulo exibido abaixo do indicador quando não há notas consolidadas
  ///
  /// In pt, this message translates to:
  /// **'Sem dados consolidados'**
  String get dashboardNoConsolidatedData;

  /// Descrição exibida no card de desempenho quando não há disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma nota registrada ainda. Cadastre suas disciplinas para acompanhar sua média ponderada e aprovação.'**
  String get dashboardEmptyPerformanceSubtitle;

  /// Botão para importar dados do portal acadêmico
  ///
  /// In pt, this message translates to:
  /// **'Importar do Portal'**
  String get dashboardImportPortalAction;

  /// Botão para ir ao cadastro de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar Disciplina'**
  String get dashboardAddDisciplineAction;

  /// Prefixo do banner de orientação do servidor no card de desempenho
  ///
  /// In pt, this message translates to:
  /// **'Orientação Inteligente'**
  String get dashboardInsightPrefix;

  /// Título do card de disciplinas ativas
  ///
  /// In pt, this message translates to:
  /// **'Disciplinas Ativas'**
  String get dashboardActiveDisciplinesTitle;

  /// Valor exibido quando não há disciplinas ativas
  ///
  /// In pt, this message translates to:
  /// **'0 Matrículas'**
  String get dashboardActiveDisciplinesEmptyValue;

  /// Subtítulo quando não há disciplinas ativas
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma cadastrada'**
  String get dashboardActiveDisciplinesEmptySubtitle;

  /// Link para navegar à aba de disciplinas
  ///
  /// In pt, this message translates to:
  /// **'Ver disciplinas'**
  String get dashboardViewDisciplinesAction;

  /// Título do card de taxa de aprovação
  ///
  /// In pt, this message translates to:
  /// **'Taxa de Aprovação'**
  String get dashboardApprovalRateTitle;

  /// Subtítulo do card de aprovação quando ainda não há notas
  ///
  /// In pt, this message translates to:
  /// **'Aguardando dados'**
  String get dashboardApprovalRateEmptySubtitle;

  /// Título do card do gráfico de evolução de notas
  ///
  /// In pt, this message translates to:
  /// **'Evolução de Notas'**
  String get dashboardGradeEvolutionTitle;

  /// Subtítulo padrão do gráfico de evolução de notas
  ///
  /// In pt, this message translates to:
  /// **'Trajetória avaliativa do semestre'**
  String get dashboardGradeEvolutionSubtitle;

  /// Título do gráfico quando não há notas lançadas
  ///
  /// In pt, this message translates to:
  /// **'Histórico em branco'**
  String get dashboardGradeEvolutionEmptyTitle;

  /// Subtítulo explicativo quando o gráfico de notas está vazio
  ///
  /// In pt, this message translates to:
  /// **'Seu gráfico de evolução aparecerá aqui após o lançamento das primeiras notas.'**
  String get dashboardGradeEvolutionEmptySubtitle;

  /// Ação de rodapé do card de evolução de notas
  ///
  /// In pt, this message translates to:
  /// **'Análise completa'**
  String get dashboardGradeEvolutionFullAnalysisAction;

  /// Título da seção de próximos compromissos
  ///
  /// In pt, this message translates to:
  /// **'Próximos Compromissos'**
  String get dashboardUpcomingEventsTitle;

  /// Link para abrir a agenda quando não há contador
  ///
  /// In pt, this message translates to:
  /// **'Ver agenda'**
  String get dashboardViewFullScheduleAction;

  /// Link para abrir a agenda com total de compromissos
  ///
  /// In pt, this message translates to:
  /// **'Ver agenda completa ({count})'**
  String dashboardViewFullScheduleWithCount(int count);

  /// Título quando não há próximos compromissos
  ///
  /// In pt, this message translates to:
  /// **'Nenhum compromisso agendado'**
  String get dashboardUpcomingEmptyTitle;

  /// Subtítulo quando não há próximos compromissos
  ///
  /// In pt, this message translates to:
  /// **'Mantenha o controle de provas, entregas de trabalhos e aulas extras em uma única linha do tempo.'**
  String get dashboardUpcomingEmptySubtitle;

  /// Botão para abrir a agenda e adicionar evento
  ///
  /// In pt, this message translates to:
  /// **'Adicionar evento'**
  String get dashboardAddEventAction;

  /// Título do card de próxima mensalidade
  ///
  /// In pt, this message translates to:
  /// **'Próxima Mensalidade'**
  String get dashboardNextPaymentTitle;

  /// Título do card financeiro quando não há mensalidade
  ///
  /// In pt, this message translates to:
  /// **'Resumo Financeiro'**
  String get dashboardFinanceSummaryTitle;

  /// Badge padrão quando não há pendências financeiras
  ///
  /// In pt, this message translates to:
  /// **'Regular'**
  String get dashboardFinanceRegularBadge;

  /// Botão para copiar o código Pix ou linha digitável do boleto
  ///
  /// In pt, this message translates to:
  /// **'Copiar Código Pix / Boleto'**
  String get dashboardCopyPixBoletoAction;

  /// Confirmação após copiar código Pix/Boleto
  ///
  /// In pt, this message translates to:
  /// **'Código de pagamento copiado para a área de transferência.'**
  String get dashboardPixBoletoCopiedFeedback;

  /// Link para abrir a aba financeira
  ///
  /// In pt, this message translates to:
  /// **'Histórico financeiro detalhado'**
  String get dashboardViewFinanceHistoryAction;

  /// Título do card financeiro quando não há lançamentos
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma mensalidade cadastrada'**
  String get dashboardFinanceEmptyTitle;

  /// Subtítulo do card financeiro quando não há lançamentos
  ///
  /// In pt, this message translates to:
  /// **'Monitore boletos, parcelas semestrais e comprovantes de pagamento sem surpresas.'**
  String get dashboardFinanceEmptySubtitle;

  /// Botão para navegar ao financeiro e registrar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Registrar pagamento'**
  String get dashboardRegisterPaymentAction;

  /// Título da dica exibida quando o dashboard está sem dados
  ///
  /// In pt, this message translates to:
  /// **'Dica de primeiro uso'**
  String get dashboardFirstUseTipTitle;

  /// Conteúdo da dica de primeiro uso do dashboard
  ///
  /// In pt, this message translates to:
  /// **'Você pode sincronizar seu portal acadêmico automaticamente com suas credenciais institucionais para importar turmas, horários e histórico.'**
  String get dashboardFirstUseTipSubtitle;

  /// Erro quando não há usuário autenticado no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada. Faça login novamente.'**
  String get dashboardErrorUnauthenticated;

  /// Erro ao carregar dados do dashboard
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar o painel inicial.'**
  String get dashboardErrorLoadFailed;

  /// Erro desconhecido no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Ocorreu um erro inesperado no painel inicial.'**
  String get dashboardErrorUnknown;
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
