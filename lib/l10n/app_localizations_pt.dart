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

  @override
  String get authHeroTitle => 'Organize seu semestre com precisão';

  @override
  String get authHeroSubtitle =>
      'Sua rotina acadêmica, notas e disciplinas em um só lugar.';

  @override
  String get authOrContinueWith => 'OU CONTINUE COM';

  @override
  String get authProviderGoogle => 'Google';

  @override
  String get authProviderApple => 'Apple';

  @override
  String get authSwitchAccount => 'Trocar';

  @override
  String authRegistrationPrefix(String number) {
    return 'RA: $number';
  }

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get authEmailHint => 'aluno@universidade.br';

  @override
  String get authPasswordLabel => 'Senha de Acesso';

  @override
  String get authRememberCredentials => 'Lembrar credenciais neste dispositivo';

  @override
  String get authForgotPassword => 'Esqueceu sua senha?';

  @override
  String authLoginAs(String name) {
    return 'Entrar como $name';
  }

  @override
  String get authLoginSubmit => 'Entrar no Academic Life';

  @override
  String get authNewHere => 'Novo no Academic Life? ';

  @override
  String get authCreateAccountLink => 'Crie sua conta gratuitamente';

  @override
  String get authRegisterSuccess => 'Conta Criada com Sucesso!';

  @override
  String get authRegisterTitle => 'Criar sua conta';

  @override
  String get authFullNameLabel => 'Nome Completo';

  @override
  String get authFullNameHint => 'Seu nome e sobrenome';

  @override
  String get authConfirmPasswordLabel => 'Confirmar Senha';

  @override
  String get authTermsPrefix => 'Concordo com os ';

  @override
  String get authTermsOfUse => 'Termos de Uso';

  @override
  String get authTermsAnd => ' e a ';

  @override
  String get authPrivacyPolicy => 'Política de Privacidade';

  @override
  String get authRegisterLoading => 'Configurando seu semestre...';

  @override
  String get authRegisterSubmit => 'Criar Conta no Academic Life';

  @override
  String get authAlreadyHaveAccount => 'Já tem uma conta? ';

  @override
  String get authSignInNow => 'Entrar agora';

  @override
  String get authPasswordStrengthLabel => 'Força da Credencial';

  @override
  String get authPasswordStrengthEmpty => 'Digite uma senha';

  @override
  String get authPasswordStrengthWeak => 'Fraca';

  @override
  String get authPasswordStrengthMedium => 'Média';

  @override
  String get authPasswordStrengthStrong => 'Recomendada';

  @override
  String get authRecoverTitle => 'Recuperar senha de acesso';

  @override
  String get authRecoverSubtitle =>
      'Digite o e-mail institucional ou número de matrícula (RA) associado ao seu cadastro universitário.';

  @override
  String get authInstitutionalEmailLabel => 'E-mail Institucional';

  @override
  String get authRecoverProcessing => 'Processando...';

  @override
  String get authRecoverSubmit => 'Enviar instruções de recuperação';

  @override
  String get authRecoverSupportPrefix =>
      'Precisa de suporte? Entre em contato com a ';

  @override
  String get authRecoverSupportOffice => 'Secretaria Acadêmica';

  @override
  String get authRecoverSupportSuffix => ' da sua unidade.';

  @override
  String get authBackToLogin => 'Voltar para o login';

  @override
  String get authRecoverSuccessTitle => 'Instruções Enviadas!';

  @override
  String get authRecoverSuccessBodyPrefix =>
      'Verifique a caixa de entrada do seu e-mail institucional associado a ';

  @override
  String get authRecoverLinkValidityTitle => 'Link válido por 30 minutos';

  @override
  String get authRecoverLinkValidityDescription =>
      'Não se esqueça de conferir sua pasta de spam ou promoções caso não receba em até 2 minutos.';

  @override
  String get authRecoverResend => 'Enviar novamente ou corrigir RA';

  @override
  String get authRecoverHintDefault => 'Ex: 2024.12345';

  @override
  String get authRecoverHintEmail => 'E-mail detectado';

  @override
  String get authRecoverHintRa => 'RA numérico detectado';

  @override
  String get authErrorEmptyCredentials =>
      'Preencha seu e-mail e senha de acesso.';

  @override
  String get authErrorEmptyRequiredFields =>
      'Preencha todos os campos obrigatórios.';

  @override
  String get authErrorPasswordsDoNotMatch =>
      'As senhas informadas não coincidem.';

  @override
  String get authErrorTermsNotAccepted =>
      'Você precisa concordar com os Termos de Uso e Política de Privacidade.';

  @override
  String get authErrorEmptyIdentifier =>
      'Digite seu e-mail institucional ou RA.';

  @override
  String get authErrorInvalidEmail => 'Informe um e-mail válido.';

  @override
  String get authErrorInvalidEmailForRecovery =>
      'Informe um e-mail válido para receber as instruções.';

  @override
  String get authErrorInvalidCredentials => 'E-mail ou senha incorretos.';

  @override
  String get authErrorUserNotFound =>
      'Nenhuma conta encontrada com este e-mail.';

  @override
  String get authErrorUserDisabled => 'Esta conta foi desativada.';

  @override
  String get authErrorTooManyRequests =>
      'Muitas tentativas. Aguarde alguns minutos e tente novamente.';

  @override
  String get authErrorNetwork => 'Sem conexão. Verifique sua internet.';

  @override
  String get authErrorSessionExpired =>
      'Sua sessão expirou. Entre novamente com e-mail e senha.';

  @override
  String get authErrorEmailAlreadyInUse =>
      'Já existe uma conta cadastrada com este e-mail.';

  @override
  String get authErrorWeakPassword =>
      'A senha é muito fraca. Escolha uma senha mais forte.';

  @override
  String get authErrorAccountExistsWithDifferentCredential =>
      'Já existe uma conta cadastrada com este e-mail usando outro método de acesso.';

  @override
  String get authErrorOperationNotAllowed =>
      'Este método de login não está habilitado no momento.';

  @override
  String get authErrorRegisterNotAllowed =>
      'Cadastro por e-mail não está habilitado no momento.';

  @override
  String get authErrorSavedCredentialFailed =>
      'Falha na autenticação com credencial salva.';

  @override
  String get authErrorSocialLoginFailed =>
      'Não foi possível autenticar com a conta social.';

  @override
  String get authErrorLoginFailed =>
      'Não foi possível entrar. Verifique suas credenciais.';

  @override
  String get authErrorRegisterFailed =>
      'Não foi possível criar sua conta. Tente novamente.';

  @override
  String get authErrorRecoverFailed => 'Não foi possível enviar as instruções.';
}
