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

  @override
  String get subscriptionTitle => 'Escolha seu plano';

  @override
  String get subscriptionSubtitle =>
      'Tenha mais controle sobre sua vida acadêmica.';

  @override
  String get subscriptionBillingMonthly => 'Mensal';

  @override
  String get subscriptionBillingAnnual => 'Anual';

  @override
  String subscriptionAnnualDiscountBadge(int percent) {
    return '-$percent%';
  }

  @override
  String subscriptionAnnualSavingsBadge(int percent) {
    return 'Economize $percent%';
  }

  @override
  String subscriptionAnnualSavingsNote(int percent) {
    return 'Economize $percent% escolhendo o plano anual';
  }

  @override
  String get subscriptionFreeTitle => 'Free';

  @override
  String get subscriptionFreeBadge => 'Básico';

  @override
  String get subscriptionFreeSubtitle =>
      'O essencial para organizar sua vida acadêmica.';

  @override
  String get subscriptionFreePrice => 'Grátis';

  @override
  String get subscriptionFreePriceNote => 'Para sempre, sem cartão de crédito';

  @override
  String get subscriptionCurrentPlan => 'Plano atual';

  @override
  String get subscriptionBasicPlanLabel => 'Plano básico';

  @override
  String get subscriptionFreeFeatureManualDisciplines =>
      'Cadastro manual de disciplinas';

  @override
  String get subscriptionFreeFeatureGrades => 'Registro de notas e avaliações';

  @override
  String get subscriptionFreeFeatureCalculator => 'Calculadora básica de notas';

  @override
  String get subscriptionFreeFeatureCalendar => 'Calendário acadêmico';

  @override
  String get subscriptionFreeFeaturePayments => 'Controle básico de pagamentos';

  @override
  String get subscriptionFreeFeatureDashboard => 'Dashboard acadêmico básico';

  @override
  String get subscriptionPremiumTitle => 'Premium';

  @override
  String get subscriptionMostPopular => 'Mais popular';

  @override
  String get subscriptionPremiumSubtitle =>
      'Tenha uma visão completa da sua jornada acadêmica.';

  @override
  String get subscriptionPeriodYear => '/ano';

  @override
  String get subscriptionPeriodMonth => '/mês';

  @override
  String subscriptionAnnualSubnote(String monthlyPrice) {
    return 'ou $monthlyPrice/mês no plano mensal';
  }

  @override
  String subscriptionMonthlySubnote(String annualPrice, int percent) {
    return 'ou $annualPrice/ano no plano anual (economize $percent%)';
  }

  @override
  String get subscriptionSubscribeCta => 'Assinar Premium';

  @override
  String get subscriptionProcessingCta => 'Processando...';

  @override
  String get subscriptionPendingCta => 'Pagamento pendente';

  @override
  String get subscriptionPremiumFeatureAllFree => 'Tudo do plano Free';

  @override
  String get subscriptionPremiumFeatureAutoImport =>
      'Importação automática de dados do portal universitário';

  @override
  String get subscriptionPremiumFeatureSync =>
      'Sincronização de disciplinas e notas';

  @override
  String get subscriptionPremiumFeatureAdvancedCharts =>
      'Gráficos avançados de desempenho acadêmico';

  @override
  String get subscriptionPremiumFeatureCourseHistory =>
      'Histórico de evolução durante o curso';

  @override
  String get subscriptionPremiumFeatureFinancialReports =>
      'Análises e relatórios financeiros';

  @override
  String get subscriptionPremiumFeatureAdvancedIndicators =>
      'Indicadores avançados de desempenho';

  @override
  String get subscriptionPremiumFeatureAdFree => 'Experiência sem anúncios';

  @override
  String get subscriptionComparisonTitle => 'Comparação de funcionalidades';

  @override
  String get subscriptionComparisonSubtitle =>
      'Veja em detalhes o que cada plano oferece para sua rotina.';

  @override
  String get subscriptionComparisonFeatureColumn => 'Recurso';

  @override
  String get subscriptionComparisonAutoImport => 'Importação automática';

  @override
  String get subscriptionComparisonAdvancedAnalytics => 'Análises avançadas';

  @override
  String get subscriptionComparisonAcademicHistory => 'Histórico acadêmico';

  @override
  String get subscriptionComparisonFinancialReports => 'Relatórios financeiros';

  @override
  String get subscriptionComparisonAdFree => 'Experiência sem anúncios';

  @override
  String get subscriptionBenefitsTitle => 'Por que escolher o Premium?';

  @override
  String get subscriptionBenefitSmartImportTitle => 'Importação inteligente';

  @override
  String get subscriptionBenefitSmartImportDescription =>
      'Economize tempo trazendo seus dados acadêmicos automaticamente.';

  @override
  String get subscriptionBenefitPerformanceTitle => 'Desempenho acadêmico';

  @override
  String get subscriptionBenefitPerformanceDescription =>
      'Acompanhe sua evolução e identifique oportunidades de melhoria.';

  @override
  String get subscriptionBenefitFinanceTitle => 'Controle financeiro';

  @override
  String get subscriptionBenefitFinanceDescription =>
      'Tenha uma visão completa dos gastos relacionados à universidade.';

  @override
  String get subscriptionCancelAnytime => 'Cancele quando quiser.';

  @override
  String get subscriptionTermsOfUse => 'Termos de uso';

  @override
  String get subscriptionPrivacyPolicy => 'Política de privacidade';

  @override
  String get subscriptionRestorePurchases => 'Restaurar compras';

  @override
  String get subscriptionStoreProcessedNotice =>
      'As assinaturas são processadas pela loja de aplicativos.';

  @override
  String get subscriptionRetryAction => 'Tentar novamente';

  @override
  String get subscriptionStatusPendingBanner =>
      'Sua compra está pendente de confirmação pela loja. Assim que for aprovada, seu acesso Premium será liberado.';

  @override
  String get subscriptionStatusActiveBanner =>
      'Você já possui uma assinatura Premium ativa nesta conta.';

  @override
  String get subscriptionFeedbackPurchaseSuccess =>
      'Assinatura Premium ativada com sucesso!';

  @override
  String get subscriptionFeedbackPurchasePending =>
      'Compra registrada como pendente. Aguardando confirmação da loja.';

  @override
  String get subscriptionFeedbackPurchaseCanceled => 'Compra cancelada.';

  @override
  String get subscriptionFeedbackRestoreCompleted =>
      'Solicitação de restauração de compras concluída.';

  @override
  String get subscriptionErrorStoreUnavailable =>
      'A loja de aplicativos não está disponível neste dispositivo.';

  @override
  String get subscriptionErrorProductsNotFound =>
      'Nenhum plano de assinatura foi encontrado na loja.';

  @override
  String get subscriptionErrorPurchaseFailed =>
      'Não foi possível concluir a assinatura. Tente novamente.';

  @override
  String get subscriptionErrorRestoreFailed =>
      'Não foi possível restaurar suas compras.';

  @override
  String get subscriptionErrorUnauthenticated =>
      'Você precisa estar autenticado para realizar uma assinatura.';

  @override
  String get subscriptionErrorPersistenceFailed =>
      'Sua compra foi processada, mas falhou ao salvar no banco de dados.';

  @override
  String get subscriptionErrorUnknown =>
      'Ocorreu um erro inesperado na assinatura.';

  @override
  String get subscriptionViewPlansAction => 'Ver planos Premium';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileStudentTitle => 'Perfil do Estudante';

  @override
  String get profileStudentSubtitle =>
      'Gerencie seus dados pessoais, vínculo institucional e assinatura.';

  @override
  String get profileCurrentSemesterBadge => 'Semestre corrente';

  @override
  String get profileEditPersonalData => 'Editar dados pessoais';

  @override
  String get profileEditDataShort => 'Editar dados';

  @override
  String get profileChangePhotoTooltip => 'Alterar foto de perfil';

  @override
  String get profileActiveEnrollment => 'Matrícula Ativa';

  @override
  String profileRaBadge(String number) {
    return 'RA $number';
  }

  @override
  String get profileAcademicDataTitle => 'Dados Acadêmicos';

  @override
  String get profileAcademicDataSubtitle => 'Vínculo institucional vigente';

  @override
  String get profileAcademicDataTabletSubtitle =>
      'Informações da instituição de ensino e matrícula';

  @override
  String get profileInstitutionLabel => 'Instituição';

  @override
  String get profileInstitutionFullLabel => 'Instituição de Ensino';

  @override
  String get profileCampusLabel => 'Campus';

  @override
  String get profileCourseLabel => 'Curso';

  @override
  String get profileCurrentSemesterLabel => 'Semestre Atual';

  @override
  String get profileShiftModalityLabel => 'Turno / Modalidade';

  @override
  String get profileExpectedGraduationLabel => 'Previsão de Conclusão';

  @override
  String get profileNotInformed => 'Não informado';

  @override
  String get profileContractedPlanTitle => 'Plano Contratado';

  @override
  String get profileContractedPlanSubtitle => 'Detalhes da sua assinatura';

  @override
  String get profilePlanStatusActive => 'Ativo';

  @override
  String get profilePlanStatusPending => 'Pendente';

  @override
  String get profilePlanStatusFree => 'Free';

  @override
  String get profilePlanPremiumName => 'Academic Life Premium';

  @override
  String get profilePlanFreeName => 'Academic Life Free';

  @override
  String get profilePlanFreePrice => 'Grátis';

  @override
  String get profilePlanFreeHint =>
      'Faça upgrade para desbloquear importação automática e relatórios avançados.';

  @override
  String get profilePlanPendingHint =>
      'Pagamento aguardando confirmação da loja.';

  @override
  String get profilePlanActiveStoreHint =>
      'Assinatura ativa gerenciada pela loja de aplicativos.';

  @override
  String get profileManageSubscription => 'Gerenciar assinatura';

  @override
  String get profileLogoutAction => 'Sair da conta';

  @override
  String get profileLogoutShort => 'Sair';

  @override
  String get profileLogoutConfirmTitle => 'Deseja realmente sair da sua conta?';

  @override
  String get profileLogoutConfirmMessage =>
      'Seus dados acadêmicos permanecerão salvos na nuvem.';

  @override
  String get profileLogoutConfirmAction => 'Confirmar saída';

  @override
  String get profileCancelAction => 'Cancelar';

  @override
  String profileVersionFooter(String version) {
    return 'Academic Life • Versão $version';
  }

  @override
  String get profileEditTitle => 'Editar Dados do Perfil';

  @override
  String get profileEditSubtitle =>
      'Atualize suas informações pessoais e acadêmicas';

  @override
  String get profilePhotoSectionTitle => 'Foto de perfil';

  @override
  String get profilePhotoHint => 'JPG ou PNG até 5 MB';

  @override
  String get profilePhotoChangeAction => 'Alterar';

  @override
  String get profilePhotoChangeFullAction => 'Alterar foto';

  @override
  String get profileFullNameLabel => 'Nome completo';

  @override
  String get profileInstitutionalEmailLabel => 'E-mail institucional';

  @override
  String get profileRaFieldLabel => 'RA / Matrícula';

  @override
  String get profileSaveAction => 'Salvar';

  @override
  String get profileSaveChangesAction => 'Salvar Alterações';

  @override
  String get profileCloseAction => 'Fechar';

  @override
  String get profilePhotoSheetTitle => 'Atualizar foto de perfil';

  @override
  String get profilePhotoSheetSubtitle =>
      'Escolha de onde deseja selecionar sua nova imagem.';

  @override
  String get profilePhotoSourceCamera => 'Tirar foto com a câmera';

  @override
  String get profilePhotoSourceGallery => 'Escolher da galeria';

  @override
  String get profilePhotoSourceStorage =>
      'Escolher dos arquivos do dispositivo';

  @override
  String get profilePhotoRemoveAction => 'Remover foto atual';

  @override
  String get profilePermissionDialogTitle => 'Permissão necessária';

  @override
  String get profilePermissionCameraMessage =>
      'O acesso à câmera está bloqueado. Habilite a permissão nas configurações do dispositivo para tirar uma foto.';

  @override
  String get profilePermissionGalleryMessage =>
      'O acesso à galeria está bloqueado. Habilite a permissão nas configurações do dispositivo para selecionar uma imagem.';

  @override
  String get profilePermissionStorageMessage =>
      'O acesso ao armazenamento do dispositivo está bloqueado. Habilite a permissão nas configurações para escolher uma foto.';

  @override
  String get profileOpenSettingsAction => 'Abrir configurações';

  @override
  String get profileFeedbackUpdated => 'Perfil atualizado com sucesso!';

  @override
  String get profileFeedbackPhotoUpdated =>
      'Foto de perfil atualizada com sucesso!';

  @override
  String get profileFeedbackPhotoRemoved => 'Foto de perfil removida.';

  @override
  String get profileErrorEmptyName => 'Informe seu nome completo.';

  @override
  String get profileErrorUnauthenticated =>
      'Sessão expirada. Faça login novamente.';

  @override
  String get profileErrorLoadFailed =>
      'Não foi possível carregar os dados do perfil.';

  @override
  String get profileErrorUpdateFailed =>
      'Não foi possível salvar as alterações do perfil.';

  @override
  String get profileErrorPhotoUploadFailed =>
      'Não foi possível atualizar sua foto de perfil.';

  @override
  String get profileErrorImageTooLarge =>
      'A imagem selecionada excede o limite de 5 MB.';

  @override
  String get profileErrorPermissionDenied =>
      'Permissão negada. Autorize o acesso para continuar.';

  @override
  String get profileErrorPermissionPermanentlyDenied =>
      'Permissão bloqueada permanentemente. Abra as configurações do aparelho.';

  @override
  String get profileErrorSignOutFailed => 'Não foi possível sair da conta.';

  @override
  String get profileErrorUnknown => 'Ocorreu um erro inesperado no perfil.';

  @override
  String get financeTitle => 'Financeiro';

  @override
  String get financeMobileSubtitle => 'Acompanhe seus pagamentos e boletos';

  @override
  String get financeTabletSubtitle =>
      'Acompanhe pagamentos, reajustes e situação dos seus boletos.';

  @override
  String get financeImportAction => 'Importar';

  @override
  String get financeNewAction => 'Novo';

  @override
  String get financeImportTooltip => 'Importar pagamentos';

  @override
  String get financeAddTooltip => 'Adicionar pagamento';

  @override
  String get financeKpiTotalPaidTitle => 'Total Gasto';

  @override
  String get financeKpiTotalOpenTitle => 'Em Aberto';

  @override
  String get financeKpiNextDueTitle => 'Próx. Vencimento';

  @override
  String get financeKpiBillsTitle => 'Boletos';

  @override
  String get financeKpiEmptySubtitle => 'Sem registros';

  @override
  String get financeKpiEmptyBillsSubtitle => 'Nenhum boleto';

  @override
  String get financeKpiEmptyDueSubtitle => 'Nenhum vencimento';

  @override
  String get financeSearchHint => 'Buscar por parcela, tipo, plano ou data...';

  @override
  String get financeFilterAll => 'Todos';

  @override
  String get financeFilterPaid => 'Pagos';

  @override
  String get financeFilterOpen => 'Em aberto';

  @override
  String get financeFilterCd => 'CD';

  @override
  String get financeFilterTx => 'TX';

  @override
  String get financeListTitle => 'Lista de Pagamentos';

  @override
  String get financeHistoryTitle => 'Histórico de Pagamentos';

  @override
  String financeRecordsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '1 registro',
    );
    return '$_temp0';
  }

  @override
  String get financeNoFilterResults =>
      'Nenhum pagamento encontrado para os filtros selecionados.';

  @override
  String get financeColSeq => 'Seq';

  @override
  String get financeColInstallment => 'Parc';

  @override
  String get financeColType => 'Tipo';

  @override
  String get financeColPlan => 'Plano Pgto';

  @override
  String get financeColDueDate => 'Vencimento';

  @override
  String get financeColDocValue => 'Valor Doc';

  @override
  String get financeColPaidDate => 'Data Pgto';

  @override
  String get financeColPaidValue => 'Valor Pago';

  @override
  String get financeColStatus => 'Situação';

  @override
  String financeDuePrefix(String date) {
    return 'Venc: $date';
  }

  @override
  String financeSeqPlanFormat(String seq, String plan) {
    return 'Seq $seq • Plano $plan';
  }

  @override
  String get financeDetailTitle => 'Detalhe do Pagamento';

  @override
  String get financeDetailDocValueLabel => 'Valor do Documento';

  @override
  String financeDetailDueOn(String date) {
    return 'Vencimento em $date';
  }

  @override
  String get financeDetailSectionTitle => 'Dados do Lançamento';

  @override
  String get financeDetailSectionSubtitle => 'Registro completo da parcela';

  @override
  String get financeDetailSeq => 'Sequência (SEQ)';

  @override
  String get financeDetailInstallment => 'Parcela (PARC)';

  @override
  String get financeDetailType => 'Tipo';

  @override
  String get financeDetailPlan => 'Plano de Pagamento';

  @override
  String get financeDetailDueDate => 'Vencimento';

  @override
  String get financeDetailVariation => 'Variação vs. anterior';

  @override
  String get financeDetailPaidDate => 'Data de Pagamento';

  @override
  String get financeDetailPaidValue => 'Valor Pago';

  @override
  String get financeDetailRefund => 'Estorno';

  @override
  String get financeDetailNotes => 'Observação (OBS)';

  @override
  String get financeDetailAdditionalFields => 'Campos Adicionais';

  @override
  String get financeEditAction => 'Editar';

  @override
  String get financeEmptyTitle => 'Nenhum pagamento registrado';

  @override
  String get financeEmptyDescription =>
      'Adicione seus boletos e taxas manualmente ou importe automaticamente do portal da sua universidade para acompanhar vencimentos e situação financeira.';

  @override
  String get financeEmptyImportCta => 'Importar do Portal';

  @override
  String get financeEmptyAddCta => 'Adicionar Pagamento';

  @override
  String get financeNewPaymentTitle => 'Novo Pagamento';

  @override
  String get financeNewPaymentSubtitle =>
      'Registre um boleto, mensalidade ou taxa';

  @override
  String get financeEditPaymentTitle => 'Editar Pagamento';

  @override
  String get financeEditPaymentSubtitle =>
      'Atualize os dados ou exclua este lançamento';

  @override
  String get financeFormMainDataSection => 'Dados Principais';

  @override
  String get financeFormTypeLabel => 'Tipo';

  @override
  String get financeFormTypeCd => 'CD — Mensalidade';

  @override
  String get financeFormTypeTx => 'TX — Taxa';

  @override
  String get financeFormTypeOther => 'Outro';

  @override
  String get financeFormStatusLabel => 'Situação';

  @override
  String get financeFormStatusOpen => 'Em aberto (*DEVE)';

  @override
  String get financeFormStatusPaid => 'Pago (OK)';

  @override
  String get financeFormDocValueLabel => 'Valor do documento';

  @override
  String get financeFormDueDateLabel => 'Data de vencimento';

  @override
  String get financeFormPaidValueLabel => 'Valor pago';

  @override
  String get financeFormPaidDateLabel => 'Data de pagamento';

  @override
  String get financeFormOptionalTag => 'Opcional';

  @override
  String get financeFormAdditionalSection => 'Campos Adicionais';

  @override
  String get financeFormAdditionalSubtitle =>
      'Adicione informações extras como parcela ou plano';

  @override
  String get financeFormFieldNameHint => 'Nome do campo';

  @override
  String get financeFormFieldValueHint => 'Valor';

  @override
  String get financeFormAddFieldAction => 'Adicionar campo';

  @override
  String get financeFormRemoveFieldTooltip => 'Remover campo';

  @override
  String get financeFormCancelAction => 'Cancelar';

  @override
  String get financeFormSaveAction => 'Salvar';

  @override
  String get financeFormUpdateAction => 'Atualizar';

  @override
  String get financeFormDeleteAction => 'Excluir';

  @override
  String get financeFormDeleteConfirmAction => 'Confirmar exclusão?';

  @override
  String get financeFeedbackAdded => 'Pagamento registrado com sucesso!';

  @override
  String get financeFeedbackUpdated => 'Pagamento atualizado com sucesso!';

  @override
  String get financeFeedbackDeleted => 'Pagamento excluído com sucesso!';

  @override
  String get financeErrorUnauthenticated =>
      'Sessão expirada. Faça login novamente.';

  @override
  String get financeErrorLoadFailed =>
      'Não foi possível carregar os dados financeiros.';

  @override
  String get financeErrorSaveFailed => 'Não foi possível salvar o pagamento.';

  @override
  String get financeErrorUpdateFailed =>
      'Não foi possível atualizar o pagamento.';

  @override
  String get financeErrorDeleteFailed =>
      'Não foi possível excluir o pagamento.';

  @override
  String get financeErrorUnknown => 'Ocorreu um erro inesperado no financeiro.';
}
