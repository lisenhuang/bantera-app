// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Pratique idiomas, frase por frase.';

  @override
  String get authContinueWithApple => 'Continuar com a Apple';

  @override
  String get authContinueWithGoogle => 'Continuar com o Google';

  @override
  String get authAppleUnavailable =>
      'Iniciar sessão com a Apple não está disponível neste dispositivo.';

  @override
  String get authOrSignInEmail => 'ou entre com e-mail';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Senha';

  @override
  String get authSigningIn => 'Entrando...';

  @override
  String get authSignIn => 'Entrar';

  @override
  String get authSignInWithEmail => 'Entrar com e-mail';

  @override
  String get validationEnterEmail => 'Digite seu e-mail.';

  @override
  String get validationValidEmail => 'Digite um e-mail válido.';

  @override
  String get validationEnterPassword => 'Digite sua senha.';

  @override
  String get onboardingTitle => 'Configure seu perfil';

  @override
  String get onboardingSubtitle =>
      'Isso ajuda o Bantera a personalizar a prática e o chat.';

  @override
  String get onboardingNameTitle => 'Como você quer ser chamado?';

  @override
  String get onboardingNameSubtitle =>
      'Preenchemos com os dados da sua conta fornecidos pela Apple. Você pode alterar agora.';

  @override
  String get onboardingClearName => 'Limpar nome';

  @override
  String get onboardingNativeLanguageTitle => 'Qual é o seu idioma nativo?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'O Bantera usa isso para traduções e grupos de idioma.';

  @override
  String get onboardingLearningLanguageTitle =>
      'Qual idioma você está aprendendo?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Isso define o conteúdo de prática e os grupos de aprendizado.';

  @override
  String get onboardingAvatarTitle => 'Adicione uma foto de perfil';

  @override
  String get onboardingAvatarSubtitle =>
      'Escolha uma foto ou continue e o Bantera vai gerar uma para você.';

  @override
  String get onboardingAvatarGenderTitle => 'Gerar sua foto de perfil';

  @override
  String get onboardingAvatarGenderBody =>
      'Escolha como o Bantera deve gerar sua foto de perfil. Não armazenamos essa escolha; ela é usada apenas para esta imagem.';

  @override
  String get onboardingAvatarGenderMale => 'Masculino';

  @override
  String get onboardingAvatarGenderFemale => 'Feminino';

  @override
  String get onboardingChoosePhoto => 'Escolher Foto';

  @override
  String get onboardingChangePhoto => 'Alterar Foto';

  @override
  String get onboardingUseGeneratedAvatar => 'Usar avatar gerado';

  @override
  String get onboardingUseCurrentPhoto => 'Usar foto atual';

  @override
  String get onboardingChooseLanguage => 'Escolher idioma';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get onboardingFinish => 'Concluir';

  @override
  String get onboardingLoadingProfile => 'Carregando perfil...';

  @override
  String get onboardingSavingProfile => 'Salvando perfil...';

  @override
  String get onboardingLoadFailed => 'Algo deu errado. Tente novamente.';

  @override
  String get onboardingSearchHint => 'Buscar idiomas…';

  @override
  String get onboardingRetry => 'Tentar Novamente';

  @override
  String get onboardingNoMatching => 'Nenhum idioma encontrado.';

  @override
  String get onboardingFailedSave => 'Falha ao salvar.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get sectionAppearance => 'Aparência';

  @override
  String get sectionAccount => 'Conta';

  @override
  String get sectionRateAndShare => 'Avaliar e Compartilhar';

  @override
  String get sectionLanguage => 'Idioma do App';

  @override
  String get sectionPermissions => 'Permissões';

  @override
  String get sectionNotifications => 'Notificações';

  @override
  String get languageSectionSubtitle =>
      'Escolha o idioma do app. \"Sistema\" segue os ajustes do seu dispositivo.';

  @override
  String get themeLabel => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get languageEnglish => 'Inglês';

  @override
  String get languageChineseSimplified => 'Chinês (Simplificado)';

  @override
  String get languageKorean => 'Coreano';

  @override
  String get languageJapanese => 'Japonês';

  @override
  String get signedOutLabel => 'Sessão encerrada';

  @override
  String get noActiveSession => 'Nenhuma sessão ativa no Bantera';

  @override
  String signedInWith(String provider) {
    return 'Conectado com $provider';
  }

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get more => 'Mais';

  @override
  String get appPermissionsTitle => 'Permissões do App';

  @override
  String get appPermissionsSubtitle =>
      'Revise os acessos que o Bantera usa neste dispositivo.';

  @override
  String get permissionsIntro =>
      'O Bantera usa estes ajustes do dispositivo para gravação, comparação de fala e acesso à rede.';

  @override
  String get permissionsOpenSettings => 'Abrir Ajustes do iPhone';

  @override
  String get permissionsRefresh => 'Atualizar';

  @override
  String get permissionMicrophoneTitle => 'Microfone';

  @override
  String get permissionMicrophoneDescription =>
      'Gravar tentativas de prática e mensagens de voz.';

  @override
  String get permissionSpeechTitle => 'Reconhecimento de Fala';

  @override
  String get permissionSpeechDescription =>
      'Transcrever gravações de prática e mensagens de voz.';

  @override
  String get permissionMobileDataTitle => 'Dados Celulares';

  @override
  String get permissionMobileDataDescription =>
      'Usar o Bantera quando este iPhone não estiver conectado ao Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Permitido';

  @override
  String get permissionStatusLimited => 'Limitado';

  @override
  String get permissionStatusNotAllowed => 'Não Permitido';

  @override
  String get permissionStatusUnknown => 'Desconhecido';

  @override
  String get signOut => 'Sair';

  @override
  String get signOutDialogTitle => 'Sair?';

  @override
  String get signOutDialogBody =>
      'Você precisará entrar novamente para usar sua conta.';

  @override
  String get cancel => 'Cancelar';

  @override
  String get closeLabel => 'Fechar';

  @override
  String get longerDialogues => 'Diálogos longos';

  @override
  String get navDiscover => 'Diálogos';

  @override
  String get navCreate => 'Criar';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navGoal => 'Meta';

  @override
  String get chatsTitle => 'Conversas';

  @override
  String get chatNoChatsYet => 'Nenhuma conversa ainda.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Ocultar pessoas com a minha língua materna';

  @override
  String get chatOnlineSection => 'Online';

  @override
  String get chatDirectMessagesSection => 'DM';

  @override
  String chatAudioDuration(String duration) {
    return 'Áudio $duration';
  }

  @override
  String get chatEnableNotifications => 'Ativar notificações';

  @override
  String get chatMuteNotifications => 'Silenciar notificações';

  @override
  String get chatBlockUser => 'Bloquear usuário';

  @override
  String get chatDeleteDm => 'Apagar DM';

  @override
  String get chatCall => 'Ligar';

  @override
  String get chatStartAudioCall => 'Chamada de Áudio';

  @override
  String get chatStartVideoCall => 'Chamada de Vídeo';

  @override
  String get chatAudioCalling => 'Chamada de áudio...';

  @override
  String get chatVideoCalling => 'Chamada de vídeo...';

  @override
  String get chatAudioIncoming => 'Chamada de áudio recebida';

  @override
  String get chatVideoIncoming => 'Chamada de vídeo recebida';

  @override
  String get chatCallConnecting => 'Conectando...';

  @override
  String get chatCallAccept => 'Aceitar';

  @override
  String get chatCallDecline => 'Recusar';

  @override
  String get chatCallEnd => 'Encerrar';

  @override
  String get chatCallMute => 'Silenciar';

  @override
  String get chatCallUnmute => 'Ativar Som';

  @override
  String get chatCallSpeaker => 'Alto-falante';

  @override
  String get chatCallCamera => 'Câmera';

  @override
  String get chatCallSwitchCamera => 'Alternar';

  @override
  String get chatCallIssueTitle => 'Problema na chamada';

  @override
  String get chatCallMicrophoneDenied =>
      'O Bantera precisa de acesso ao microfone para iniciar uma chamada.';

  @override
  String get chatCallMicrophoneSettings =>
      'O acesso ao microfone está desativado para o Bantera. Abra os Ajustes e ative-o para fazer chamadas.';

  @override
  String get chatCallCameraDenied =>
      'O Bantera precisa de acesso à câmera para iniciar uma chamada de vídeo.';

  @override
  String get chatCallCameraSettings =>
      'O acesso à câmera está desativado para o Bantera. Abra os Ajustes e ative-o para chamadas de vídeo.';

  @override
  String get chatCallBusy => 'Este usuário já está em outra chamada.';

  @override
  String get chatCallUnavailable =>
      'Este usuário não está disponível para chamadas no momento.';

  @override
  String get chatCallNetworkRestricted =>
      'Esta rede não consegue conectar a chamada. Tente o Wi-Fi ou outra rede.';

  @override
  String get chatCallFailed =>
      'Não foi possível iniciar a chamada. Tente novamente.';

  @override
  String get chatGroupReady =>
      'Este grupo está pronto para mensagens de áudio.';

  @override
  String get chatHoldToStartDm =>
      'Mantenha pressionado para gravar e iniciar a DM.';

  @override
  String get chatNoGroupAudio => 'Nenhum áudio no grupo ainda.';

  @override
  String get chatNoDmAudio => 'Nenhum áudio nesta DM ainda.';

  @override
  String get chatSendingAudio => 'Enviando áudio...';

  @override
  String get chatRecordingReleaseToSend => 'Gravando... solte para enviar';

  @override
  String get chatHoldToRecordAudio => 'Mantenha pressionado para gravar';

  @override
  String get chatTapOrHoldToRecordAudio => 'Toque ou segure para gravar';

  @override
  String get chatTapToSendAudio => 'Toque para enviar';

  @override
  String get chatRecordingStatus => 'Gravando...';

  @override
  String get chatGroupLabel => 'Grupo';

  @override
  String get chatNotificationsEnabledForDm =>
      'Notificações ativadas para esta DM.';

  @override
  String get chatNotificationsMutedForDm =>
      'Notificações silenciadas para esta DM.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Bloquear $user?';
  }

  @override
  String get chatBlockUserBody =>
      'Vocês deixarão de ver um ao outro em DMs e mensagens de grupos em comum até que você desbloqueie.';

  @override
  String chatBlockUserSuccess(String user) {
    return '$user foi bloqueado.';
  }

  @override
  String get chatBlockUserFailed =>
      'Não foi possível bloquear este usuário. Tente novamente.';

  @override
  String get chatDeleteMessage => 'Apagar mensagem';

  @override
  String get chatDeleteMessageTitle => 'Apagar esta mensagem?';

  @override
  String get chatDeleteMessageBody =>
      'Esta mensagem será removida para todos na conversa. Essa ação não pode ser desfeita.';

  @override
  String get chatDeleteMessageSuccess => 'Mensagem apagada';

  @override
  String get chatDeleteMessageFailed =>
      'Não foi possível apagar a mensagem. Tente novamente.';

  @override
  String get chatDeleteDmTitle => 'Apagar esta DM?';

  @override
  String get chatDeleteDmBody =>
      'Isso apenas a remove da sua lista. Uma nova mensagem pode trazê-la de volta.';

  @override
  String get chatMicrophoneRequiredTitle => 'Microfone necessário';

  @override
  String get chatMicrophoneRequiredSettings =>
      'O Bantera precisa de acesso ao microfone para gravar áudios no chat. Ative-o nos Ajustes.';

  @override
  String get chatMicrophoneRequiredBody =>
      'O Bantera precisa de acesso ao microfone para gravar áudios no chat.';

  @override
  String get chatGroupNotReady => 'Este grupo ainda não está pronto.';

  @override
  String get chatMessageAction => 'Mensagem';

  @override
  String get chatRetranscribe => 'Transcrever de Novo';

  @override
  String get chatTranscribe => 'Transcrever';

  @override
  String get chatTranscribingOnDevice => 'Transcrevendo neste iPhone...';

  @override
  String get chatTranscriptionFailed =>
      'Falha na transcrição. Tente novamente.';

  @override
  String get chatTranslate => 'Traduzir';

  @override
  String get chatRetranslate => 'Traduzir de Novo';

  @override
  String get chatTranslating => 'Traduzindo neste iPhone...';

  @override
  String get chatTranslationFailed => 'Falha na tradução. Tente novamente.';

  @override
  String get chatGroupSettingsTitle => 'Ajustes do grupo';

  @override
  String get chatNotifications => 'Notificações';

  @override
  String get chatBlockedUsersMenu => 'Usuários Bloqueados';

  @override
  String get chatBlockedUsersTitle => 'Usuários Bloqueados';

  @override
  String get chatBlockedPeople => 'Pessoas bloqueadas';

  @override
  String get chatNoBlockedUsers => 'Nenhum usuário bloqueado.';

  @override
  String get chatNoBlockedPeople => 'Nenhuma pessoa bloqueada.';

  @override
  String get chatUnblock => 'Desbloquear';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Desbloquear $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'Vocês poderão ver um ao outro novamente em DMs e mensagens de grupos em comum.';

  @override
  String get chatUnblockFailed =>
      'Não foi possível desbloquear este usuário. Tente novamente.';

  @override
  String get chatNotificationsTitle => 'Notificações do chat';

  @override
  String get chatNotificationsSubtitle =>
      'Uma única opção para a conta em todos os seus dispositivos.';

  @override
  String get chatDisableAllNotificationsTitle =>
      'Silenciar as notificações do chat?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Isso desativa os alertas do chat, as chamadas recebidas e os lembretes de IA em todos os seus dispositivos. Você pode ativá-los novamente neste menu ou nas Definições.';

  @override
  String get chatNotificationsDisabledTitle => 'Notificações desativadas';

  @override
  String get chatNotificationsDisabledSettings =>
      'Ative as notificações nos Ajustes para receber alertas de chat do Bantera.';

  @override
  String get chatNotificationsDisabledBody =>
      'O Bantera precisa de permissão de notificações para ativar os alertas de chat.';

  @override
  String get chatNotificationUpdateFailed =>
      'Não foi possível atualizar as notificações do chat. Tente novamente.';

  @override
  String get savedTitle => 'Mídias Salvas';

  @override
  String get generateWithAiTitle => 'Gerar com IA';

  @override
  String get practiceWithVideo => 'Praticar com um vídeo';

  @override
  String get practiceLocalVideoTitle => 'Praticar Vídeo Local';

  @override
  String get uploadVideoTitle => 'Enviar Vídeo';

  @override
  String get lessonDetailsTitle => 'Detalhes da Lição';

  @override
  String get accountMoreTitle => 'Mais';

  @override
  String get deleteAccount => 'Apagar conta';

  @override
  String get deleteAccountSubtitle =>
      'Remover permanentemente sua conta e seus dados do servidor';

  @override
  String get confirmDeletionTitle => 'Confirmar exclusão';

  @override
  String get deleteAccountImmediateBody =>
      'Sua conta será apagada imediatamente. Você precisará criar uma nova conta para usar o Bantera de novo.';

  @override
  String get deleteAccountConfirm => 'Apagar conta';

  @override
  String get couldNotDeleteAccount =>
      'Não foi possível apagar a conta. Tente novamente.';

  @override
  String get deleteAccountQuestionTitle => 'Apagar conta?';

  @override
  String get deleteAccountQuestionBody =>
      'Todas as suas informações pessoais e dados serão removidos permanentemente dos nossos servidores e não poderão ser recuperados.';

  @override
  String get typeDeleteLabel => 'Digite \"DELETE\" para continuar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get confirmLabel => 'Confirmar';

  @override
  String get deleteLabel => 'Apagar';

  @override
  String get removeFromListLabel => 'Remover da lista';

  @override
  String get startLabel => 'Começar';

  @override
  String get doneLabel => 'OK';

  @override
  String get discoverSearchHint => 'Buscar título ou transcrição…';

  @override
  String get discoverNoMoreResults => 'Não há mais resultados';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Defina o idioma que você está aprendendo para ver conteúdo aqui';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Ainda não há conteúdo público em $language';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Ainda não há conteúdo público em $language para o nível $level';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Defina um idioma de aprendizado para descobrir conteúdo';

  @override
  String get mediaStartPractice => 'Começar a Praticar';

  @override
  String get mediaTranscript => 'Transcrição';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count linhas)';
  }

  @override
  String get mediaShow => 'Mostrar';

  @override
  String get mediaHide => 'Ocultar';

  @override
  String get mediaNoTranscriptAvailable => 'Nenhuma transcrição disponível.';

  @override
  String get lessonSaveTooltip => 'Salvar';

  @override
  String get lessonUnsaveTooltip => 'Remover dos salvos';

  @override
  String get mediaKindAudio => 'Áudio';

  @override
  String get mediaKindVideo => 'Vídeo';

  @override
  String get practiceNoCues => 'Nenhuma frase';

  @override
  String get practiceTranslating => 'Traduzindo…';

  @override
  String get practiceShowTranscript => 'Mostrar Transcrição';

  @override
  String get practiceTranslate => 'Traduzir';

  @override
  String get practiceHideText => 'Ocultar Texto';

  @override
  String get practiceTextLabel => 'Texto';

  @override
  String get practiceStop => 'Parar';

  @override
  String get practicePlayAll => 'Shadowing';

  @override
  String get practiceCompare => 'Comparar';

  @override
  String get practiceRecord => 'Gravar';

  @override
  String get practiceStopRecording => 'Parar';

  @override
  String get practiceRecords => 'Gravações';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'As tentativas ficam salvas apenas neste dispositivo e não são enviadas.';

  @override
  String get practiceRecordsEmpty =>
      'Nenhuma tentativa salva para esta frase ainda.';

  @override
  String get practiceRecordingProcessError =>
      'Algo deu errado ao processar sua gravação.';

  @override
  String get practiceStartOver => 'Recomeçar';

  @override
  String get practiceTranscriptHidden => 'Transcrição oculta';

  @override
  String get practiceListenCarefully => 'Ouça com atenção…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Tradução indisponível para esta frase no momento.';

  @override
  String get practiceChooseTranslationLanguageTitle =>
      'Escolher Idioma da Tradução';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'O Bantera vai traduzir a prática de escuta para este idioma e salvá-lo no seu perfil para as próximas sessões.';

  @override
  String get practiceChangeTranslationLanguageTitle =>
      'Alterar Idioma da Tradução';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Escolha o idioma para o qual o Bantera deve traduzir. A nova escolha será salva no seu perfil.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Confirmar Idioma da Tradução';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'O Bantera vai salvar este idioma no seu perfil e usá-lo como idioma de tradução padrão nas próximas práticas de escuta.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'O Bantera não conseguiu salvar seu idioma de tradução.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'O Bantera não encontrou idiomas de tradução para esta transcrição.';

  @override
  String get practicePlayAllTitle => 'Shadowing';

  @override
  String get practicePlayAllDescription => 'Pausa entre frases para shadowing:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 s';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 s';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 frase + 1 s';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 frase + 2 s';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Vezes por frase';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Buscar idiomas';

  @override
  String get practiceTranslationInstalled => 'Instalado';

  @override
  String get practiceTranslationDownload => 'Baixar';

  @override
  String get practiceStartOverTitle => 'Recomeçar?';

  @override
  String get practiceStartOverBody => 'Voltar para a primeira frase?';

  @override
  String get practiceNextFromLastTitle => 'Ir para a primeira frase?';

  @override
  String get practiceNextFromLastBody =>
      'Você está na última frase. Voltar para a primeira?';

  @override
  String get practiceGoToFirstCue => 'Ir para a primeira frase';

  @override
  String get practiceVideoOpenError =>
      'Não foi possível abrir o vídeo selecionado para prática.';

  @override
  String get practiceAudioLoading => 'Carregando áudio…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Carregando áudio $percent%';
  }

  @override
  String get practiceAudioError =>
      'Não foi possível carregar o áudio. Tente novamente.';

  @override
  String get compareRecordYourVersion => 'Grave a sua versão';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Idioma da transcrição: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Abrir Ajustes do iPhone';

  @override
  String get comparePauseAttempt => 'Pausar Tentativa';

  @override
  String get comparePlayAttempt => 'Reproduzir Tentativa';

  @override
  String get compareYourTranscribedAttempt => 'Sua tentativa transcrita';

  @override
  String get compareHighlightHint =>
      'As palavras que o Bantera reconheceu de forma diferente estão destacadas.';

  @override
  String get compareUncertainHint =>
      'As palavras pontilhadas foram reconhecidas, mas o Bantera não teve certeza — confira sua pronúncia.';

  @override
  String get compareTryAgain => 'Tentar de Novo';

  @override
  String get compareDone => 'OK';

  @override
  String get compareStatusTranscribing =>
      'Transcrevendo sua tentativa no iPhone…';

  @override
  String get compareStatusRecording => 'Gravando… Toque de novo para parar.';

  @override
  String get compareStatusSavedAttempt =>
      'Mostrando uma tentativa salva para esta frase. Você pode ouvi-la de novo ou tentar outra vez.';

  @override
  String get compareStatusReplayOrRetry =>
      'Você pode ouvir esta tentativa de novo ou repetir a frase.';

  @override
  String get compareStatusTapToRecord =>
      'Toque para começar a gravar sua versão desta frase.';

  @override
  String get compareCouldNotStartRecording =>
      'O Bantera não conseguiu iniciar a gravação agora.';

  @override
  String get compareCouldNotAccessRecording =>
      'O Bantera não conseguiu acessar o áudio gravado.';

  @override
  String get compareNoTranscriptGenerated =>
      'Não foi possível gerar uma transcrição para esta tentativa. Tente de novo mais perto do microfone.';

  @override
  String get compareRecentAttempts => 'Tentativas recentes';

  @override
  String get compareAttemptsFooterNote =>
      'O Bantera mantém suas tentativas neste iPhone para que você acompanhe seu progresso na mesma frase.';

  @override
  String compareMatchedCount(int count) {
    return '$count corretas';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count diferentes';
  }

  @override
  String compareMissingCount(int count) {
    return '$count faltando';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count incertas';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'O acesso ao microfone está desativado para o Bantera. Abra Ajustes do iPhone > Bantera > Microfone e ative-o para gravar sua versão.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'Este iPhone está restringindo o acesso ao microfone para o Bantera. Verifique o Tempo de Uso, o gerenciamento do dispositivo ou os ajustes do sistema para ativá-lo.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'É necessária a permissão do microfone para gravar sua versão. Se você recusou o pedido antes, abra Ajustes do iPhone > Bantera > Microfone e ative-o.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'O acesso ao Reconhecimento de Fala está desativado para o Bantera. Abra Ajustes do iPhone > Bantera > Reconhecimento de Fala e ative-o para comparar sua gravação.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'Este iPhone está restringindo o Reconhecimento de Fala para o Bantera. Verifique o Tempo de Uso, o gerenciamento do dispositivo ou os ajustes do sistema para ativá-lo.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'O Reconhecimento de Fala não está disponível neste iPhone no momento.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'O Reconhecimento de Fala não está disponível para este idioma de prática neste iPhone.';

  @override
  String get comparePlayAttemptTooltip => 'Reproduzir tentativa';

  @override
  String get comparePauseAttemptTooltip => 'Pausar tentativa';

  @override
  String get createWhatToday => 'O que você quer fazer hoje?';

  @override
  String get createPracticeVideo => 'Praticar Vídeo';

  @override
  String get createYourMedia => 'Suas Mídias';

  @override
  String get createTryAgain => 'Tentar de Novo';

  @override
  String get createUploadedVideosEmptyHint =>
      'Os vídeos que você enviar aparecerão aqui para você reabri-los e praticar frase por frase.';

  @override
  String get createUploadingTips => 'Dicas de Envio';

  @override
  String get createUploadingTipsBody =>
      'Mantenha seu áudio com menos de 3 minutos para melhores resultados. As legendas são geradas automaticamente!';

  @override
  String get createOnThisIphone => 'Neste iPhone';

  @override
  String get createLocalVideosEmptyHint =>
      'Os vídeos que você praticar localmente ficam salvos neste iPhone para você reabri-los depois sem precisar transcrever de novo.';

  @override
  String get createOnDeviceBadge => 'No Dispositivo';

  @override
  String get createSignInToLoadVideos =>
      'Entre novamente para carregar seus vídeos enviados.';

  @override
  String createVideoMetaCues(int count) {
    return '$count frases';
  }

  @override
  String get createPublicBadge => 'Público';

  @override
  String get createPrivateBadge => 'Privado';

  @override
  String get createAiBadge => 'IA';

  @override
  String get createDeleteSavedVideoTitle => 'Apagar Vídeo Salvo?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'O Bantera vai remover \"$title\" deste iPhone e apagar as frases da transcrição salva.';
  }

  @override
  String get createDeleteMediaTitle => 'Apagar mídia?';

  @override
  String createDeleteMediaBody(String title) {
    return 'Isso vai apagar permanentemente \"$title\" e sua transcrição. Essa ação não pode ser desfeita.';
  }

  @override
  String get removeFromListTitle => 'Remover da lista?';

  @override
  String get removeFromListBody =>
      'Este item será removido da lista. Essa ação não pode ser desfeita.';

  @override
  String get editProfileChangeImage => 'Alterar Foto de Perfil';

  @override
  String get editProfileUploading => 'Enviando…';

  @override
  String get editProfileNameLabel => 'Nome';

  @override
  String get editProfileNameHint => 'Como o Bantera deve mostrar seu nome?';

  @override
  String get editProfileSaveNameButton => 'Salvar Nome';

  @override
  String get editProfileSaving => 'Salvando…';

  @override
  String get editProfileLanguagesSection => 'Idiomas';

  @override
  String get editProfileMyNativeLanguage => 'Meu Idioma Nativo';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Seu idioma nativo ou primeiro idioma';

  @override
  String get editProfileLearningLanguage => 'Idioma de Aprendizado';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'O idioma que você quer praticar';

  @override
  String get editProfileImageUpdated => 'Foto de perfil atualizada.';

  @override
  String get editProfileNameUpdated => 'Nome atualizado.';

  @override
  String get editProfileEnterName => 'Digite um nome.';

  @override
  String get editProfileNameMaxLength => 'Use no máximo 80 caracteres.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Não foi possível carregar a lista de idiomas.';

  @override
  String get languagePickerNone => 'Nenhum';

  @override
  String get languagePickerClearSelection => 'Limpar seleção';

  @override
  String get languagePickerNoMatchingLanguages => 'Nenhum idioma encontrado.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages idiomas · $accents sotaques';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Idioma nativo removido.';

  @override
  String get editProfileLearningLanguageCleared =>
      'Idioma de aprendizado removido.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Idioma nativo definido como $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Idioma de aprendizado definido como $language.';
  }

  @override
  String get profileLanguageSettings => 'Ajustes de Idioma';

  @override
  String get profileLearningLabel => 'Aprendendo';

  @override
  String get profileNotSet => 'Não definido';

  @override
  String get uploadedDetailYourAudio => 'Seu Áudio';

  @override
  String get uploadedDetailYourVideo => 'Seu Vídeo';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Apagar áudio?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Isso vai apagar permanentemente o áudio e sua transcrição. Essa ação não pode ser desfeita.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Apagar vídeo?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Isso vai apagar permanentemente o vídeo e sua transcrição. Essa ação não pode ser desfeita.';

  @override
  String get uploadedDetailAiGenerated => 'Gerado por IA';

  @override
  String get uploadedDetailFileSize => 'Tamanho do arquivo';

  @override
  String get uploadedDetailResolution => 'Resolução';

  @override
  String get uploadedDetailResolutionUnknown => 'Desconhecida';

  @override
  String get uploadedDetailTranscribing => 'Transcrevendo…';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'Ainda não há frases de transcrição disponíveis.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Seu clipe de prática enviado com $count frases na transcrição.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Falha na transcrição. Usando frases estimadas.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'A transcrição não retornou nenhuma frase.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Seu Envio';

  @override
  String get aiGenLeaveTitle => 'Sair desta página?';

  @override
  String get aiGenLeaveBody =>
      'O áudio ainda está sendo gerado. Se você sair agora, o processo será cancelado.';

  @override
  String get aiGenStay => 'Ficar';

  @override
  String get aiGenLeave => 'Sair';

  @override
  String get aiGenLoadingTitle => 'Criando seu áudio…';

  @override
  String get aiGenLoadingSubtitle => 'Isso pode levar até um minuto.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Preparando o modelo de fala no dispositivo';

  @override
  String get aiGenStepWritingDialogue => 'Escrevendo o diálogo';

  @override
  String get aiGenStepGeneratingAudio => 'Gerando o áudio';

  @override
  String get aiGenStepAligningAudio => 'Sincronizando o áudio';

  @override
  String get aiGenStepTranscribing => 'Transcrevendo';

  @override
  String get aiGenStepCorrectingTranscript => 'Corrigindo a transcrição';

  @override
  String get aiGenLanguageSection => 'Idioma';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Defina o idioma que você está aprendendo para ativar a geração';

  @override
  String get aiGenLoadingLanguage => 'Carregando idioma…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'O idioma \"$language\" não é compatível com a geração.';
  }

  @override
  String get aiGenScenarioSection => 'Cenário';

  @override
  String get aiGenScenarioOptionalHint =>
      'Opcional — deixe sem seleção para um cenário aleatório.';

  @override
  String get aiGenCustomScenarioHint => 'Descreva seu cenário…';

  @override
  String get aiGenDurationSection => 'Duração';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get aiGenGenerateButton => 'Gerar';

  @override
  String get aiGenOwnershipNotice =>
      'O áudio que você gerar aqui se torna conteúdo da comunidade Bantera — compartilhado publicamente como material de prática para todos os estudantes.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Compartilhar este áudio como conteúdo da comunidade Bantera';

  @override
  String get aiGenOwnershipConfirmTitle =>
      'Compartilhar como conteúdo da comunidade?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Cancelar';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Gerar';

  @override
  String get aiGenFooterNotice =>
      'A IA vai escrever um diálogo entre duas pessoas e transformá-lo em áudio. O resultado será salvo como um áudio de prática público.';

  @override
  String get aiScenarioCoffeeShop => 'Cafeteria';

  @override
  String get aiScenarioLatestNews => 'Últimas Notícias';

  @override
  String get aiScenarioAirportReunion => 'Reencontro no aeroporto';

  @override
  String get aiScenarioGroceryStore => 'Supermercado';

  @override
  String get aiScenarioDoctorVisit => 'Consulta médica';

  @override
  String get aiScenarioJobInterview => 'Entrevista de emprego';

  @override
  String get aiScenarioNewNeighbour => 'Novo vizinho';

  @override
  String get aiScenarioTechSupport => 'Suporte técnico';

  @override
  String get aiScenarioBirthdaySurprise => 'Aniversário surpresa';

  @override
  String get aiScenarioGymTips => 'Dicas de academia';

  @override
  String get aiScenarioWeatherSmalltalk => 'Papo sobre o tempo';

  @override
  String get aiScenarioRestaurantOrder => 'Pedido no restaurante';

  @override
  String get aiScenarioBookRecommendation => 'Indicação de livro';

  @override
  String get aiScenarioBusDelay => 'Ônibus atrasado';

  @override
  String get aiScenarioMovieDebate => 'Debate sobre filmes';

  @override
  String get aiScenarioCustom => 'Personalizado…';

  @override
  String get errorNetworkUnreachable =>
      'Não foi possível conectar ao Bantera. Verifique sua conexão com a internet.';

  @override
  String get errorNetworkCellularBlocked =>
      'Os dados celulares estão desativados para o Bantera. Em Ajustes, abra Bantera e ative Dados Celulares, ou conecte-se a uma rede Wi-Fi.';

  @override
  String get errorTlsConnection =>
      'Não foi possível estabelecer uma conexão segura.';

  @override
  String get settingsRateAppPrompt =>
      'Está gostando do Bantera? Uma avaliação rápida na App Store significa muito para nós.';

  @override
  String get settingsRateAppButton => 'Avaliar na App Store';

  @override
  String get settingsSharePrompt =>
      'Conhece alguém aprendendo um idioma? Compartilhe o Bantera.';

  @override
  String get settingsShareButton => 'Compartilhar o Bantera';

  @override
  String get settingsContactButton => 'Fale conosco';

  @override
  String get localVideoDescription =>
      'Escolha um vídeo do app Fotos, selecione o idioma falado e deixe o iPhone transcrevê-lo em segundo plano antes da prática frase por frase.';

  @override
  String get localVideoStep1Title => '1. Escolha o vídeo';

  @override
  String get localVideoChooseFromPhotos => 'Escolher do Fotos';

  @override
  String get localVideoChooseDifferent => 'Escolher Outro Vídeo';

  @override
  String get localVideoSelectedFileLabel => 'Arquivo selecionado';

  @override
  String get localVideoSizeLabel => 'Tamanho';

  @override
  String get localVideoDurationLabel => 'Duração';

  @override
  String get localVideoLongVideoWarning =>
      'Este vídeo tem mais de 3 minutos, então o Bantera pode demorar mais para preparar a transcrição e a tradução.';

  @override
  String get localVideoStep2Title => '2. Idioma da transcrição';

  @override
  String get localVideoChooseLanguagePlaceholder => 'Escolha o idioma falado';

  @override
  String get localVideoLanguageHint =>
      'O Bantera lembra sua última escolha de idioma e mantém a transcrição oculta por padrão quando a prática começa.';

  @override
  String get localVideoStep3Title => '3. Prática';

  @override
  String get localVideoPreparing => 'Preparando...';

  @override
  String get localVideoPracticeHint =>
      'O Bantera transcreve primeiro no dispositivo e depois abre a página de escuta frase por frase, sem enviar nada.';

  @override
  String get localVideoStatusLongVideo =>
      'Este vídeo é mais longo, então o Bantera pode precisar de mais tempo para transcrevê-lo e prepará-lo.';

  @override
  String get localVideoStatusTranscribing =>
      'Transcrevendo no dispositivo e preparando as frases de prática...';

  @override
  String get localVideoStatusSaving =>
      'Salvando este vídeo na sua biblioteca de prática no dispositivo...';

  @override
  String get localVideoStatusTranslationLong =>
      'Transcrição concluída. O Bantera também está preparando a tradução para o seu idioma salvo, então este vídeo mais longo pode demorar um pouco mais.';

  @override
  String get localVideoStatusTranslation =>
      'Transcrição concluída. Preparando a tradução para o seu idioma salvo...';

  @override
  String get localVideoPickerTitle => 'Escolher Idioma do Áudio';

  @override
  String get savedCuesTitle => 'Frases Salvas';

  @override
  String get savedCuesEmpty =>
      'Nenhuma frase salva ainda. Toque no ícone de marcador durante a prática para salvar uma frase.';

  @override
  String get savedCuesDeleteTooltip => 'Remover frase salva';

  @override
  String get savedCuesDeleteConfirmTitle => 'Remover esta frase?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Esta frase será removida da sua lista de salvos.';

  @override
  String get savedCuesDeleteAllTooltip => 'Apagar todas as frases salvas';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'Apagar todas as frases salvas?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Todas as frases salvas serão removidas permanentemente.';

  @override
  String get updateAlertTitle => 'Atualização Disponível';

  @override
  String get updateAlertMessage =>
      'Uma nova versão do Bantera está disponível. Atualize agora para ter os recursos e melhorias mais recentes.';

  @override
  String get updateCurrentVersionLabel => 'Versão atual';

  @override
  String get updateAppStoreVersionLabel => 'Versão na App Store';

  @override
  String get updateAlertUpdate => 'Atualizar';

  @override
  String get updateAlertLater => 'Mais Tarde';

  @override
  String get checkForUpdateButton => 'Verificar Atualizações';

  @override
  String get upToDateAlertTitle => 'Tudo Atualizado';

  @override
  String upToDateAlertMessage(Object version) {
    return 'O Bantera $version é a versão mais recente.';
  }

  @override
  String get sectionSupport => 'Suporte';

  @override
  String get permissionActionAllow => 'Permitir';

  @override
  String get audioLevelBeginner => 'Iniciante';

  @override
  String get audioLevelIntermediate => 'Intermediário';

  @override
  String get audioLevelAdvanced => 'Avançado';

  @override
  String get audioLevelAll => 'Todos os níveis';

  @override
  String get audioLevelSelect => 'Selecionar nível';

  @override
  String get audioLevelSection => 'Nível';

  @override
  String get audioLevelRequired => 'Selecione um nível antes de gerar o áudio.';

  @override
  String get wordActivityTitle => 'Minhas conquistas';

  @override
  String get wordActivityToday => 'Hoje';

  @override
  String get wordActivityThisWeek => 'Esta semana';

  @override
  String get wordActivityTotal => 'Total';

  @override
  String get wordActivityListened => 'Palavras ouvidas';

  @override
  String get wordActivitySpoken => 'Palavras faladas';

  @override
  String get wordActivityHint =>
      'Estimativa baseada nas transcrições. As repetições contam novamente.';

  @override
  String get dailyGoalTitle => 'Meta diária';

  @override
  String get dailyGoalSet => 'Definir meta diária';

  @override
  String get dailyGoalEdit => 'Editar meta';

  @override
  String get dailyGoalChoose => 'Escolha sua meta diária';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes min por dia';
  }

  @override
  String get dailyGoalHourPreset => '1 h / dia';

  @override
  String get dailyGoalCustom => 'Personalizada';

  @override
  String get dailyGoalListeningTarget => 'Palavras ouvidas por dia';

  @override
  String get dailyGoalSpeakingTarget => 'Palavras faladas por dia';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Cerca de $minutes min';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Cerca de $minutes min no total';
  }

  @override
  String get dailyGoalTimeHint =>
      'Estimativa: 120 palavras ouvidas e 60 faladas por minuto. Pausas e seu ritmo podem exigir mais tempo. As metas são salvas neste dispositivo para sua conta.';

  @override
  String get dailyGoalValidation =>
      'Digite um inteiro de 0 a 100.000. Use 0 para não exigir uma meta.';

  @override
  String get dailyGoalRemove => 'Remover meta';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Remover sua meta diária e os lembretes? Suas contagens de palavras continuarão salvas.';

  @override
  String get dailyGoalReached => 'Metas de hoje atingidas';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target palavras';
  }

  @override
  String get dailyGoalSaveFailed =>
      'Não foi possível salvar a meta. Tente novamente.';

  @override
  String get wordActivityShare => 'Compartilhar';

  @override
  String get wordActivityPreview => 'Prévia';

  @override
  String wordActivityShareHeading(String language) {
    return 'Fale.\nEm voz alta.';
  }

  @override
  String get wordActivitySavePhotos => 'Salvar em Fotos';

  @override
  String get wordActivitySaved => 'Salvo em Fotos';

  @override
  String get wordActivitySaveFailed =>
      'Não foi possível salvar a imagem. Tente novamente.';

  @override
  String get wordActivityShareFailed =>
      'Não foi possível compartilhar a imagem. Tente novamente.';

  @override
  String get wordActivityPhotoPermission =>
      'Permita que o Bantera adicione fotos nos Ajustes e tente novamente.';

  @override
  String get wordActivityScanToJoin => 'Escaneie e pratique';

  @override
  String get dailyGoalNoRequirement => 'Sem meta obrigatória';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Aprendendo $language';
  }

  @override
  String get wordActivityLegacyLabel =>
      'Atividade anterior (idioma desconhecido)';

  @override
  String get saveLabel => 'Salvar';

  @override
  String get wordActivityShareToNativeGroup => 'Compartilhar no grupo nativo';

  @override
  String get wordActivitySentToGroup => 'Compartilhado no grupo';

  @override
  String get dailyGoalNotificationLabel => 'Lembrete da meta diária';

  @override
  String get dailyGoalNotificationHint =>
      'Lembrar se minhas metas diárias não estiverem concluídas. Usa meu fuso horário.';

  @override
  String get dailyGoalReminderTitle => 'Pratique mais um pouco hoje';

  @override
  String get dailyGoalReminderBody =>
      'Você ainda não concluiu suas metas diárias. Continue ouvindo e falando.';

  @override
  String get dailyGoalNotificationTime => 'Horário do lembrete';

  @override
  String get dailyGoalRepeatLabel => 'Repetir';

  @override
  String get dailyGoalRepeatNever => 'Nunca';

  @override
  String get dailyGoalRepeatEveryDay => 'Todos os dias';

  @override
  String get dailyGoalRepeatWeekdays => 'Dias úteis';

  @override
  String get dailyGoalRepeatWeekends => 'Fins de semana';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Um lembrete no próximo horário escolhido, sem repetição.';

  @override
  String get discoverAllAccents => 'Todos os sotaques';

  @override
  String get wordActivityShareToday => 'Prática de hoje';

  @override
  String get wordActivityShareSpokenToday => 'Hoje falei';

  @override
  String wordActivityShareWordUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'palavras',
      one: 'palavra',
    );
    return '$_temp0';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Também ouvi $countString palavras',
      one: 'Também ouvi $countString palavra',
    );
    return '$_temp0';
  }

  @override
  String get wordActivityShareEncouragement =>
      'Cada palavra que você fala conta.';

  @override
  String get wordActivityShareInvitation => 'Vamos praticar e soltar a voz.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoje ouvi $progress palavras',
      one: 'Hoje ouvi $progress palavra',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esta semana ouvi $progress palavras',
      one: 'Esta semana ouvi $progress palavra',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No total ouvi $progress palavras',
      one: 'No total ouvi $progress palavra',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String wordActivitySpeakingSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoje falei $progress palavras',
      one: 'Hoje falei $progress palavra',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Esta semana falei $progress palavras',
      one: 'Esta semana falei $progress palavra',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No total falei $progress palavras',
      one: 'No total falei $progress palavra',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String get wordActivityListening => 'Escuta';

  @override
  String get wordActivitySpeaking => 'Fala';

  @override
  String get wordActivityTrend => 'Evolução da prática';

  @override
  String get wordActivitySevenDays => '7 dias';

  @override
  String get wordActivityThirtyDays => '30 dias';

  @override
  String get wordActivityWords => 'Palavras';

  @override
  String get wordActivityTrendEmpty =>
      'Nenhuma prática registrada neste período ainda.';

  @override
  String get wordActivityAllTime => 'Tudo';

  @override
  String get profileLibraryTitle => 'Sua biblioteca de prática';

  @override
  String get practiceHistoryTitle => 'Histórico de prática';

  @override
  String get practiceHistorySubtitle =>
      'Veja seu progresso e continue a praticar';

  @override
  String get profileSavedMediaSubtitle => 'Seus áudios e vídeos salvos';

  @override
  String get profileSavedCuesSubtitle => 'Revise as frases que quer praticar';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$completed/$total trechos ouvidos';
  }

  @override
  String get practiceHistoryEmpty => 'Sua próxima prática começa aqui';

  @override
  String get practiceHistoryDeviceNote =>
      'Pratique uma lição para ver seu progresso aqui. O histórico é salvo neste dispositivo.';

  @override
  String get practiceHistoryRemoveBody =>
      'Remover esta lição do histórico e redefinir o progresso e o ponto de retomada? Suas mídias, frases salvas e totais de palavras serão mantidos.';

  @override
  String get practiceHistoryUnavailable =>
      'Esta mídia não está mais neste dispositivo. Você pode removê-la do histórico.';

  @override
  String get aiSavedDialogues => 'Diálogos guardados';

  @override
  String get aiSaveDialogue => 'Guardar diálogo';

  @override
  String get aiSaveDialogueConfirmTitle => 'Guardar este diálogo?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Você pode voltar a esta mensagem em Diálogos guardados.';

  @override
  String get aiUnsaveDialogue => 'Remover dos diálogos guardados';

  @override
  String get aiSavedDialoguesEmpty => 'Ainda não há diálogos guardados';

  @override
  String get aiDialogueYou => 'Você';

  @override
  String get aiClearHistory => 'Limpar conversa';

  @override
  String get aiClearHistoryBody =>
      'Eliminar mensagens, áudios e memórias da conversa com IA neste dispositivo? A chamada terminará. A biblioteca, o perfil e as chamadas agendadas serão mantidos.';

  @override
  String get aiLocalHistory =>
      'O histórico de IA recebido fica neste dispositivo. O contexto relevante é enviado à IA. Horários e notas de lembretes ficam no servidor. O áudio é guardado até ser recebido ou cancelado, no máximo sete dias.';

  @override
  String get aiSayingGoodbye => 'A despedir-se';

  @override
  String get aiSend => 'Enviar';

  @override
  String get aiPlayAudio => 'Reproduzir áudio';

  @override
  String get aiWelcome =>
      'O seu parceiro para praticar idiomas. Envie uma mensagem de voz ou inicie uma chamada de áudio de nove minutos.';

  @override
  String get aiChatSubtitle => 'Mensagens de voz e chamadas de áudio';

  @override
  String get aiRecordVoiceMessage => 'Gravar uma mensagem de voz';

  @override
  String get aiPrivacyNotice => 'Aviso de privacidade';

  @override
  String get aiUsageTitle => 'Como usar';

  @override
  String get aiUsageBody =>
      'Mantenha o botão de voz premido e solte para enviar, ou toque no microfone para gravar. O envio é automático após 3 minutos. Pratique conversação e compreensão oral com Bantera AI no idioma e sotaque que está a aprender.\n\nToque no telefone para uma chamada de 9 minutos. A IA cumprimenta primeiro. Toque em Traduzir numa mensagem quando precisar.\n\nDiga «Liga-me daqui a 10 minutos para me lembrar de praticar inglês», ou indique uma hora. Inclua o assunto do lembrete. Caso indique apenas a hora, a IA perguntará o assunto antes de agendar.\n\nAtive as notificações de chamadas no iPhone e mantenha a ligação à Internet. Atenda para ouvir o lembrete. A chamada pode atrasar-se.\n\nPeça um lembrete daqui a dez minutos para receber uma mensagem de voz. Diga “Liga-me” apenas se quiser uma chamada. Os horários usam o seu fuso atual. Os lembretes ficam visíveis por sete dias.\n\nO histórico de IA recebido fica neste dispositivo. O contexto relevante é enviado à IA. Horários e notas de lembretes ficam no servidor. O áudio é guardado até ser recebido ou cancelado, no máximo sete dias.';

  @override
  String get aiCallConfirmTitle => 'Iniciar uma chamada de áudio?';

  @override
  String get aiCallConfirmBody =>
      'Converse com Bantera AI durante até 9 minutos. A IA cumprimenta primeiro.';

  @override
  String get aiCallConfirmStart => 'Iniciar chamada';

  @override
  String get aiReplying => 'Bantera AI está a responder…';

  @override
  String get aiRemindersTitle => 'Lembretes';

  @override
  String get aiReminderMessage => 'Mensagem de voz';

  @override
  String get aiReminderCall => 'Chamada de áudio';

  @override
  String get aiReminderEmpty => 'Ainda não há lembretes';

  @override
  String get aiReminderCancelTitle => 'Cancelar este lembrete?';

  @override
  String get aiReminderPending => 'Agendado';

  @override
  String get aiReminderPreparing => 'Em curso';

  @override
  String get aiReminderReady => 'Pronto';

  @override
  String get aiReminderDelivered => 'Entregue';

  @override
  String get aiReminderCancelled => 'Cancelado';

  @override
  String get aiReminderMissedCall => 'Chamada perdida';

  @override
  String get aiReminderNoAnswerRecorded => 'Sem registo de resposta';

  @override
  String get aiReminderFailed => 'Não entregue';

  @override
  String get aiReminderScheduleHelp =>
      'Peça um lembrete daqui a dez minutos para receber uma mensagem de voz. Diga “Liga-me” apenas se quiser uma chamada. Os horários usam o seu fuso atual. Os lembretes ficam visíveis por sete dias.';

  @override
  String get aiReplyInterrupted => 'Resposta interrompida.';

  @override
  String get aiWebSearching => 'Pesquisando na web…';

  @override
  String get aiWebUnavailable => 'Pesquisa indisponível';

  @override
  String get aiWebSources => 'Fontes';

  @override
  String get aiWebSearchHelp =>
      'Peça ao Bantera AI para pesquisar na web. Este dispositivo envia a consulta ao DuckDuckGo e os trechos à IA. Toque numa fonte para abrir. A pesquisa pode estar indisponível.';

  @override
  String get aiImages => 'Imagens';

  @override
  String get aiImagesSearching => 'Buscando imagens…';

  @override
  String get aiImagesUnavailable =>
      'Imagens indisponíveis. Tente novamente mais tarde.';

  @override
  String get aiImageShare => 'Salvar ou compartilhar imagem';

  @override
  String get aiImagesHelp =>
      'As pesquisas de imagens são feitas neste dispositivo. Pode anexar até 4 imagens da Câmara, Fotos ou Ficheiros a uma mensagem de voz. As imagens e a voz são enviadas através do Bantera para a IA processar; o Bantera não guarda estas imagens nos seus servidores. As cópias ficam no histórico deste dispositivo. Toque numa imagem para ampliar. As imagens da web incluem ligações às fontes para consultar os direitos de utilização.';

  @override
  String get aiImagesRights => 'Consulte os direitos de utilização na fonte';

  @override
  String get vocabTitle => 'Vocabulário';

  @override
  String get vocabAdd => 'Adicionar palavra';

  @override
  String get vocabEdit => 'Editar palavra';

  @override
  String get vocabRemove => 'Remover esta palavra?';

  @override
  String get vocabWord => 'Palavra ou expressão';

  @override
  String get vocabMeaning => 'Significado breve';

  @override
  String get vocabExample => 'Exemplo (opcional)';

  @override
  String get vocabRequired => 'Preencha este campo.';

  @override
  String get vocabSaved => 'palavras salvas';

  @override
  String get vocabDue => 'Para revisar';

  @override
  String get vocabAll => 'Todas as palavras';

  @override
  String get vocabNewest => 'Mais recentes';

  @override
  String get vocabOldest => 'Mais antigas';

  @override
  String get vocabLearned => 'Adicionada';

  @override
  String get vocabReviewed => 'Revisada';

  @override
  String get vocabMarkReviewed => 'Marcar como revisada';

  @override
  String get vocabSearch => 'Buscar palavras ou significados';

  @override
  String get vocabEmpty => 'Sua próxima palavra começa aqui';

  @override
  String get vocabNoMatches => 'Nenhuma palavra encontrada';

  @override
  String get vocabDuplicate => 'Esta palavra já está salva.';

  @override
  String get vocabHelp =>
      'Peça ao Bantera AI para salvar uma palavra, explicar a mais recente ou revisar seu vocabulário. Você também pode adicionar e editar palavras aqui.';

  @override
  String get vocabPrivacy =>
      'Salvo apenas neste dispositivo. O vocabulário solicitado é compartilhado com a IA para responder. Limpar o chat mantém seu vocabulário.';

  @override
  String get aiKeysTitle => 'Preferência de chave de IA';

  @override
  String get aiKeysDescription =>
      'Aplica-se a aulas e conversas por voz Google. As alterações valem para novos pedidos. O administrador gere o acesso e a chave.';

  @override
  String get aiKeysRegular => 'Apenas chaves normais';

  @override
  String get aiKeysFallback => 'Chave paga como alternativa';

  @override
  String get aiKeysPaidOnly => 'Apenas chave paga';

  @override
  String get aiAttachImages => 'Anexar imagens';

  @override
  String get aiAttachmentHint =>
      'Adicione até 4 imagens e grave uma mensagem de voz.';

  @override
  String get aiAttachmentLocked =>
      'As imagens ficam bloqueadas durante a gravação. Cancele para alterá-las.';

  @override
  String get aiAttachmentError =>
      'Não foi possível adicionar esta imagem. Tente uma foto menor ou outra imagem.';

  @override
  String get aiCamera => 'Câmara';

  @override
  String get aiPhotos => 'Fotos';

  @override
  String get aiFiles => 'Ficheiros';

  @override
  String get aiRemoveImage => 'Remover imagem';

  @override
  String get aiConsentTitle => 'Permitir partilha de dados com IA?';

  @override
  String get aiConsentIntro =>
      'Com a sua autorização, a Bantera envia os seguintes dados pelos seus servidores aos fornecedores de IA para as funções utilizadas.';

  @override
  String get aiConsentGoogle =>
      'Conversas, lições e lembretes: voz, transcrições, imagens anexadas, instruções, histórico e resumos relevantes, nome, idiomas e nível, atividade de prática, lições e frases guardadas, vocabulário solicitado, fuso horário e detalhes dos lembretes. A Google usa estes dados para compreender os pedidos e gerar respostas personalizadas, textos de lições e voz. A Google também pode usar dados de processamento gratuito para melhorar produtos e para revisão humana. Não partilhe informações sensíveis ou confidenciais.';

  @override
  String get aiConsentCloudflare =>
      'Avatares: nome, género escolhido e idiomas. Capas das lições: título e idioma. A Cloudflare usa estes dados para gerar imagens.';

  @override
  String get aiConsentChoice =>
      'Só são enviados os dados necessários. “Agora não” permite continuar a usar funções sem IA. Desative futuras partilhas neste dispositivo em Definições > Partilha de dados com IA.';

  @override
  String get aiConsentPolicy => 'Política de privacidade';

  @override
  String get aiConsentDecline => 'Agora não';

  @override
  String get aiConsentAgree => 'Aceitar e continuar';

  @override
  String get aiConsentSettings => 'Partilha de dados com IA';

  @override
  String get aiConsentEnabled =>
      'A partilha com IA está autorizada neste dispositivo.';

  @override
  String get aiConsentDisabled =>
      'A partilha com IA está desativada neste dispositivo.';

  @override
  String get aiConsentRevoke => 'Desativar partilha com IA';

  @override
  String get aiConsentExistingRequests =>
      'Os pedidos já enviados podem ser concluídos. Os lembretes agendados podem continuar; gira-os e cancele-os abaixo. Desativar não elimina dados já enviados.';

  @override
  String get aiConsentSaveFailed =>
      'Não foi possível guardar a sua escolha. Tente novamente.';

  @override
  String get aiConsentSearch =>
      'Na pesquisa web ou de imagens com IA, as consultas também são enviadas para Microsoft Bing, DuckDuckGo ou Wikimedia Commons e os resultados podem ser partilhados com a Google.';

  @override
  String get navPractice => 'Prática';

  @override
  String get quickInstruction => 'Ouça e diga a sua resposta.';

  @override
  String get quickPreparing => 'A preparar a prática…';

  @override
  String get quickPreparingHint =>
      'Uma conversa curta está a chegar. Preparamos as próximas enquanto pratica.';

  @override
  String get quickCue1 => 'Fala 1 · Ouvir';

  @override
  String get quickCue2 => 'Fala 2 · A sua resposta';

  @override
  String get quickSpeakHint =>
      'Toque para começar e novamente para verificar, ou segure enquanto fala e solte para verificar.';

  @override
  String get quickSpeak => 'Toque ou mantenha pressionado para responder';

  @override
  String get quickChecking => 'A verificar a resposta…';

  @override
  String get quickCorrect => 'Essa resposta faz sentido. Muito bem.';

  @override
  String get quickIncorrect => 'Experimente a outra resposta.';

  @override
  String get quickUnclear => 'Não consegui ouvir bem. Tente novamente.';

  @override
  String get quickNext => 'Próxima prática';

  @override
  String get quickAgain => 'Dizer novamente';

  @override
  String get quickUnavailable =>
      'A preparação está a demorar um pouco mais. Tente novamente.';

  @override
  String get quickStart => 'Começar';

  @override
  String get quickChooseLanguage =>
      'Escolha um idioma para aprender em Editar perfil.';

  @override
  String get quickCallActive => 'Termine a chamada antes de praticar.';

  @override
  String get goalCelebrationMessage =>
      'Hoje dedicou tempo ao seu idioma. Cada palavra conta.';

  @override
  String get goalCelebrationContinue => 'Continuar a praticar';

  @override
  String get quickHeard => 'O que ouvimos';

  @override
  String get quickCompareReply => 'Compare com esta resposta';

  @override
  String get quickDifferenceHint =>
      'Os destaques indicam diferenças ou palavras reconhecidas com incerteza, não erros de pronúncia confirmados.';

  @override
  String get quickRecognitionNote => 'O reconhecimento de voz pode errar.';

  @override
  String get quickLevelsLink => 'Como funcionam os níveis?';

  @override
  String get quickLevelsIntro =>
      'Cada idioma começa no A0. O seu nível ajusta-se automaticamente à medida que pratica.';

  @override
  String get quickLevelsWindow =>
      'Após 12 exercícios avaliados no nível atual, analisamos os seus últimos 12 resultados.';

  @override
  String get quickLevelsUp => '10–12 corretas: nível concluído.';

  @override
  String get quickLevelsStay => '5–9 corretos: mantém este nível.';

  @override
  String get quickLevelsDown => '0–4 corretos: desce um nível.';

  @override
  String get quickLevelsScoring =>
      'Só conta a primeira resposta reconhecida claramente em cada exercício. Gravações pouco claras e exercícios ignorados não contam.\n\nA1–C2: Exercícios com tradução não contam para mudanças de nível. Resultados sem tradução contam ao passar para o próximo exercício.';

  @override
  String get quickLevelsReset =>
      'Após uma mudança de nível, começa uma nova série de 12 exercícios. A0 é o nível mais baixo e C2 o mais alto.';

  @override
  String get quickSkipTitle => 'Pular este exercício?';

  @override
  String get quickSkipMessage =>
      'Você ainda não concluiu este exercício corretamente. Ir para o próximo?';

  @override
  String get quickSkipAction => 'Pular exercício';

  @override
  String get quickSetGoal => 'Definir meta';

  @override
  String get quickShowTranslation => 'Mostrar tradução';

  @override
  String get quickTranslationHint =>
      'Ao ver a tradução, este exercício não contará para mudanças de nível.';

  @override
  String get quickTranslationExcluded =>
      'Tradução usada · Este exercício não mudará seu nível.';

  @override
  String get quickCompletedToday => 'Concluídos hoje';

  @override
  String get quickChooseLevel => 'Escolher nível de prática';

  @override
  String quickCurrentLevel(String level) {
    return 'Nível atual: $level';
  }

  @override
  String get quickLevelLocked => 'Nível ainda não alcançado';

  @override
  String quickSwitchLevel(String level) {
    return 'Praticar em $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Alcance $level praticando para desbloqueá-lo. Seu nível atual é $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Seu nível $current e seu progresso ficam salvos. A prática mais fácil não afeta as mudanças de nível. Você pode voltar a $current quando quiser.';
  }

  @override
  String get quickReturnLevelBody =>
      'Continue no seu nível atual. As respostas sem tradução voltarão a contar para as mudanças de nível.';

  @override
  String quickReviewMode(String level) {
    return 'Revisão · Nível atual: $level';
  }

  @override
  String get quickA0Label => 'Começar do zero';

  @override
  String get quickA0Description =>
      'A0 é a etapa inicial do Bantera antes de A1, inspirada no Pré-A1. Não é um nível oficial do QECR. Comece com palavras e expressões curtas do dia a dia.';

  @override
  String get quickA0Hint =>
      'Ouça os exemplos e confira o significado antes de responder. A0 inclui apoio à aprendizagem; sua primeira resposta reconhecida com clareza conta.';

  @override
  String get quickSave => 'Guardar exercício';

  @override
  String get quickUnsave => 'Remover dos guardados';

  @override
  String get quickSaved => 'Exercícios guardados';

  @override
  String get quickSavedEmpty =>
      'Ainda não há exercícios guardados. Escolhe “Guardar exercício” no menu … enquanto praticas.';

  @override
  String get quickSavedDeviceNote =>
      'Guardados neste dispositivo para a tua conta. Ouve novamente a pergunta e as respostas. O áudio requer uma ligação à Internet.';

  @override
  String get quickSavedError =>
      'Não foi possível atualizar os exercícios guardados. Tenta novamente.';

  @override
  String get leaderboardTitle => 'Classificação de conversação';

  @override
  String get leaderboardScope => 'Últimos 30 dias';

  @override
  String get leaderboardYourPosition => 'A tua posição';

  @override
  String get leaderboardSpokenWords => 'palavras faladas';

  @override
  String get leaderboardOpen => 'Ver classificação';

  @override
  String get leaderboardError => 'Não foi possível atualizar. Tenta novamente.';

  @override
  String get leaderboardLearner => 'Estudante';

  @override
  String get leaderboardYou => 'Tu';

  @override
  String get leaderboardRefresh => 'Atualizar';

  @override
  String get leaderboardLoading => 'A carregar classificação';

  @override
  String get leaderboardEncouragement =>
      'Cada conversa conta. Aprende ao teu ritmo.';

  @override
  String get leaderboardUpdate =>
      'Há uma classificação atualizada. Atualiza quando quiseres.';

  @override
  String get leaderboardEmpty =>
      'Ainda não há atividade oral. Começa com uma conversa.';

  @override
  String get leaderboardNoActivity =>
      'Fala na Prática ou nas Conversas para obter uma posição.';

  @override
  String get leaderboardFootnote =>
      'Totais iguais partilham a posição. Hoje e os 29 dias anteriores em UTC. Palavras offline aparecem após sincronizar.';

  @override
  String get leaderboardLegacy =>
      'A atividade anterior mantém a data original. A nova usa UTC.';

  @override
  String get leaderboardLoadMore => 'Carregar mais';

  @override
  String quickLevelUpTitle(String level) {
    return 'Você alcançou o nível $level';
  }

  @override
  String get quickLevelUpBody =>
      'Sua prática de escuta e fala está dando resultados. Continue ganhando confiança, uma conversa de cada vez.';

  @override
  String get quickTranslationLanguageLabel => 'Idioma da tradução';

  @override
  String get quickTranslationLanguageBody =>
      'Escolha o idioma da tradução para este idioma de estudo. Lembraremos sua escolha neste dispositivo.';

  @override
  String get quickTranslationFallbackBody =>
      'A tradução deste idioma de estudo para seu idioma nativo não está disponível. Escolha outro idioma. Lembraremos sua escolha para este idioma de estudo neste dispositivo.';

  @override
  String get quickTranslationDownloadTitle => 'Baixar idiomas de tradução?';

  @override
  String get quickTranslationDownloadBody =>
      'Seu celular precisa dos arquivos de idiomas para traduzir. É necessária uma conexão com a internet para baixá-los.';

  @override
  String get quickTranslationPreparing => 'Preparando idiomas de tradução…';

  @override
  String get quickTranslationChoosePrompt =>
      'Escolha um idioma de tradução para continuar.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Baixe os idiomas de tradução para continuar.';

  @override
  String practiceExplainTitle(String word) {
    return 'Pedir à Bantera AI para explicar “$word”?';
  }

  @override
  String get practiceExplainAction => 'Perguntar à IA';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Explica “$word” nesta frase: $sentence';
  }

  @override
  String get aiVideosSearching => 'A procurar vídeos…';

  @override
  String get aiVideosUnavailable =>
      'Nenhum vídeo encontrado. Tenta novamente mais tarde.';

  @override
  String get aiPlayVideo => 'Reproduzir vídeo';

  @override
  String get aiVideoEmbedUnavailable =>
      'Este vídeo não pode ser reproduzido aqui. Abre-o no navegador.';

  @override
  String get aiOpenVideoBrowser => 'Abrir no navegador';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Velocidade: $speed×. Toque para alterar.';
  }

  @override
  String get quickPauseAudio => 'Pausar áudio';

  @override
  String get quickResumeAudio => 'Retomar áudio';

  @override
  String get quickClearSavedTitle => 'Remover todos os exercícios salvos?';

  @override
  String get quickClearSavedBody =>
      'Remover deste dispositivo todos os exercícios salvos desta conta?';

  @override
  String get practicePronunciation => 'Pronúncia';

  @override
  String get practicePronunciationPreparing => 'Preparando a pronúncia…';

  @override
  String get practicePronunciationUnavailable =>
      'A pronúncia não está disponível no momento.';

  @override
  String get practicePronunciationSaveFailed =>
      'Não foi possível salvar a configuração de pronúncia.';

  @override
  String get practiceReleaseToCheck => 'Solte para verificar';

  @override
  String get practiceTapToCheck => 'Toque para verificar';

  @override
  String get practiceMicStarting => 'Iniciando o microfone…';

  @override
  String get quickLevelStateLocked => 'Bloqueado';

  @override
  String get quickLevelPracticing => 'Em prática';

  @override
  String get quickLevelPassed => 'Concluído';

  @override
  String get quickLevelStatesExplanation =>
      'Comece no A0. Acerte pelo menos 10 dos últimos 12 exercícios avaliados para concluir o nível e desbloquear o próximo. Chegar ao C2 apenas o desbloqueia; também é preciso acertar 10 de 12 para concluí-lo. Os níveis concluídos permanecem assim, mesmo quando um nível mais fácil é recomendado para revisão.';

  @override
  String get storageTitle => 'Armazenamento e cache';

  @override
  String get storageMeasured => 'Guardado neste dispositivo';

  @override
  String get storageClearable => 'Pode ser limpo com segurança';

  @override
  String get storageClear => 'Limpar cache';

  @override
  String get storageKeep => 'Mantido no dispositivo';

  @override
  String get storageImages => 'Fotos e imagens';

  @override
  String get storageSnapshots => 'Classificação e última prática';

  @override
  String get storageTemporaryAudio => 'Áudio temporário de prática';

  @override
  String get storageAiChats => 'Conversas com IA e gravações';

  @override
  String get storageDm => 'Mensagens diretas e gravações';

  @override
  String get storagePractice => 'Práticas guardadas e transferências';

  @override
  String get storageOther => 'Definições e outros ficheiros locais';

  @override
  String get storageScope =>
      'Apenas os ficheiros acessíveis da app. Não inclui a instalação nem os modelos de idiomas do sistema. Os ficheiros em uso podem permanecer em cache.';

  @override
  String get storageClearExplanation =>
      'Remover ficheiros de cache recuperáveis? As imagens e práticas podem ser transferidas novamente. As gravações, conversas, práticas guardadas, transferências e definições serão mantidas.';

  @override
  String get storagePrivacy =>
      'Guardamos os dados no dispositivo sempre que possível. Os pedidos de IA, mensagens, carregamentos e sincronização do progresso continuam a enviar os dados necessários para essas funções. Limpar a cache não elimina a conta nem os dados do servidor.';

  @override
  String get storageError =>
      'Não foi possível ler ou limpar alguns dados. Tente novamente.';

  @override
  String storageManageAi(String action) {
    return 'Para os limpar, abra o menu da conversa com IA e escolha «$action».';
  }

  @override
  String storageManageDm(String action) {
    return 'Para os remover, abra o menu da conversa e escolha «$action».';
  }

  @override
  String get storageManagePractice =>
      'Para remover práticas guardadas ou transferências, elimine os itens guardados correspondentes.';

  @override
  String get aiClearAudioTitle => 'Só áudio';

  @override
  String get aiClearAudioBody =>
      'Remova as suas gravações e o áudio da IA. Mantenha mensagens, transcrições e imagens.';

  @override
  String get aiClearAllTitle => 'Todas as mensagens e áudios';

  @override
  String get aiClearAllBody =>
      'Remova mensagens, transcrições, gravações e anexos desta conversa.';

  @override
  String get aiKeepSummary => 'Manter o último resumo';

  @override
  String get aiKeepSummaryBody =>
      'Mantenha o último resumo guardado como memória da IA. Pode não incluir mensagens recentes.';

  @override
  String get aiNoSummary => 'Ainda não há um resumo guardado.';

  @override
  String aiClearFreed(String size) {
    return 'Espaço libertado estimado: $size';
  }

  @override
  String get aiClearNotice =>
      'Qualquer chamada de IA em curso termina. O vocabulário e os lembretes agendados não mudam.';

  @override
  String get clearAllLabel => 'Limpar tudo';

  @override
  String get aiRemindersClearBody =>
      'Remover todos os lembretes, incluindo os agendados? Os pendentes serão cancelados no servidor.';

  @override
  String get aiRemindersRetained =>
      'Alguns lembretes não puderam ser removidos e continuam aqui. Chamadas que já estão a tocar não podem ser canceladas aqui.';

  @override
  String get vocabClearBody =>
      'Apagar todo o vocabulário guardado e o seu progresso, incluindo palavras ocultadas pelo filtro? Não é possível desfazer.';

  @override
  String get vocabReviewHelpTitle => 'Por que revisar as palavras?';

  @override
  String get vocabReviewHelpBody =>
      'As memórias enfraquecem com o tempo. Rever palavras em intervalos pode ajudar você a lembrá-las por mais tempo. Isso se chama repetição espaçada.';

  @override
  String get leaderboardRollingFootnote =>
      'Os períodos terminam na última atualização. Os horários são locais. As palavras offline aparecem após a sincronização. Versões anteriores podem omitir atividades no início e no fim do período porque não registravam horários exatos.';

  @override
  String get leaderboardPeriodFootnote =>
      'Totais iguais partilham a mesma posição. As datas estão em UTC. As palavras offline aparecem após a sincronização.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Abrir uma conversa direta com $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Esta mensagem será removida apenas deste dispositivo. A cópia da outra pessoa será mantida.';

  @override
  String get adminDeletePractice => 'Eliminar exercício';

  @override
  String get adminDeleteDialogue => 'Eliminar diálogo';

  @override
  String get adminDeleteContentBody =>
      'Eliminar este conteúdo do servidor para todos? Não é possível anular. As cópias já descarregadas podem permanecer nos dispositivos.';

  @override
  String get widgetAdd => 'Adicionar um widget';

  @override
  String get widgetSuggestionTitle => 'Tenha o seu progresso à vista';

  @override
  String get widgetSuggestionBody =>
      'Veja a sua meta diária e posição na classificação no ecrã principal.';

  @override
  String get widgetHowTo => 'Como adicionar um widget';

  @override
  String get widgetNotNow => 'Agora não';

  @override
  String get widgetHideTitle => 'Ocultar a sugestão de widget?';

  @override
  String get widgetHideBody =>
      'As instruções continuam disponíveis nas Definições.';

  @override
  String get widgetDontShowAgain => 'Não voltar a mostrar';

  @override
  String get widgetSaveFailed =>
      'Não foi possível guardar a escolha. Tente novamente.';

  @override
  String get widgetSmall => 'Pequeno';

  @override
  String get widgetMedium => 'Médio';

  @override
  String get widgetLarge => 'Grande';

  @override
  String get widgetExtraLarge => 'Muito grande';

  @override
  String get widgetStepHold =>
      'No ecrã principal, toque sem soltar numa área vazia até as apps começarem a tremer.';

  @override
  String get widgetStepEdit =>
      'Escolha Editar → Adicionar widget. Em versões anteriores do iOS ou iPadOS, toque no botão +.';

  @override
  String get widgetStepSearch =>
      'Procure Bantera e escolha o widget de prática diária.';

  @override
  String get widgetStepAdd =>
      'Passe o dedo para escolher um tamanho, toque em Adicionar widget e depois em OK.';

  @override
  String get widgetPreviewDescription =>
      'Pré-visualização do widget real com progresso de exemplo.';

  @override
  String get widgetPreviewRetry => 'Recarregar pré-visualização';

  @override
  String get widgetLocalNote =>
      'Adicione o widget a partir do ecrã principal. A Bantera verifica a configuração quando regressa, mas não regista a frequência de visualização.';

  @override
  String leaderboardPeriodScope(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Últimos $days dias',
      one: 'Último $days dia',
    );
    return '$_temp0';
  }

  @override
  String get leaderboardNativeLanguage => 'Língua materna';

  @override
  String get leaderboardLearningLanguage => 'Idioma de aprendizagem';

  @override
  String get leaderboardIpCountry => 'País do IP';

  @override
  String get practiceSpeakCorrectReply => 'Parte 2 · Diga a resposta correta';

  @override
  String get practiceFirstAnswerHint => 'Diga a resposta correta em voz alta.';

  @override
  String get aiClearSavedDialoguesTitle => 'Remover todos os diálogos salvos?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Remover todos os favoritos? As mensagens e os áudios originais permanecerão na conversa.';

  @override
  String get aiUnsaveDialogueBody =>
      'Remover este favorito? A mensagem e o áudio originais permanecerão na conversa.';

  @override
  String get vocabReviewScheduleTitle => 'Seu calendário de revisão';

  @override
  String get vocabReviewScheduleBody =>
      'Primeira revisão: 1 dia após salvar.\nDepois, espere 3 → 7 → 14 → 30 dias entre revisões. A partir daí, revise a cada 30 dias.';

  @override
  String get vocabReviewDueNote =>
      '«Pendente» significa que chegou a data da revisão, não que você esqueceu a palavra.';

  @override
  String get vocabReviewIllustration =>
      'Ilustração, não uma medida da sua memória.';

  @override
  String get vocabReviewMemory => 'Memória';

  @override
  String get vocabReviewTime => 'Tempo';

  @override
  String get vocabReviewWith => 'Com revisões';

  @override
  String get vocabReviewWithout => 'Sem revisão';

  @override
  String get vocabReviewGotIt => 'Entendi';

  @override
  String get aiClearConfirmKeepSummary =>
      'Excluir permanentemente todas as mensagens, transcrições, gravações e anexos desta conversa? O último resumo será mantido. Esta ação não pode ser desfeita.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Excluir permanentemente todas as mensagens, transcrições, gravações, anexos e o último resumo desta conversa? Esta ação não pode ser desfeita.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Excluir todas as suas gravações e os áudios da IA desta conversa? As mensagens, transcrições, imagens e o resumo serão mantidos. Os áudios excluídos não podem ser recuperados.';

  @override
  String get aiWaitingForReply => 'Aguardando a IA…';

  @override
  String get aiCheckingVocabulary => 'Consultando seu vocabulário…';

  @override
  String get rolePlayPause => 'Pausar';

  @override
  String get rolePlayAdjust => 'Ajustar turnos de fala';

  @override
  String get rolePlayAdjustHint =>
      'Marque cada linha em que muda a pessoa que fala.';

  @override
  String get rolePlayTitle => 'Interpretação de papéis';

  @override
  String get rolePlayChooseRole => 'Escolha seu papel';

  @override
  String get rolePlayChooseRoleDescription =>
      'Revezem-se na leitura das falas longas. O Bantera reproduz as outras falas do diálogo.';

  @override
  String get rolePlayFirstRole => 'Falar primeiro';

  @override
  String get rolePlaySecondRole => 'Falar em segundo';

  @override
  String get rolePlaySave => 'Salvar esta gravação neste dispositivo';

  @override
  String get rolePlayHistory => 'Histórico de diálogos';

  @override
  String get rolePlayEmptyHistory =>
      'Ainda não há gravações salvas para esta aula.';

  @override
  String get rolePlaySaving => 'Salvando gravação…';

  @override
  String get rolePlaySaveError => 'Não foi possível salvar a gravação.';

  @override
  String get rolePlayReview => 'Ouvir gravação';

  @override
  String get rolePlayDeleteRecording => 'Excluir esta gravação?';

  @override
  String get rolePlayStart => 'Começar a interpretação';

  @override
  String get rolePlayYourTurn => 'Sua vez';

  @override
  String get rolePlayPartnerTurn => 'Vez do Bantera';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Fala $cue de $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent% de correspondência';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Leia a fala inteira com pelo menos $percent% de correspondência.';
  }

  @override
  String get rolePlaySkip => 'Pular';

  @override
  String get rolePlaySkipped => 'Pulado';

  @override
  String get rolePlayListening => 'Microfone ligado · Fale agora';

  @override
  String get rolePlayGettingReady => 'Preparando…';

  @override
  String get rolePlayTryAgain => 'Tentar novamente';

  @override
  String get rolePlayRetryLine => 'Repita a fala.';

  @override
  String get rolePlayCongratulations => 'Parabéns!';

  @override
  String get rolePlayComplete => 'Diálogo concluído';

  @override
  String get rolePlayPlaybackError => 'Não foi possível reproduzir esta fala.';

  @override
  String get rolePlayRecognitionError =>
      'Não foi possível reconhecer sua voz. Verifique o acesso ao microfone e tente novamente.';

  @override
  String get rolePlayReplay => 'Praticar novamente';

  @override
  String get rolePlayFinish => 'Concluído';

  @override
  String get rolePlayHeard => 'Texto reconhecido';
}
