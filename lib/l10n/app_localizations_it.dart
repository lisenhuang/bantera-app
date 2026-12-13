// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Pratica le lingue, frase per frase.';

  @override
  String get authContinueWithApple => 'Continua con Apple';

  @override
  String get authContinueWithGoogle => 'Continua con Google';

  @override
  String get authAppleUnavailable =>
      'Accedi con Apple non è disponibile su questo dispositivo.';

  @override
  String get authOrSignInEmail => 'oppure accedi con l\'email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authSigningIn => 'Accesso in corso...';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authSignInWithEmail => 'Accedi con l\'email';

  @override
  String get validationEnterEmail => 'Inserisci la tua email.';

  @override
  String get validationValidEmail => 'Inserisci un\'email valida.';

  @override
  String get validationEnterPassword => 'Inserisci la tua password.';

  @override
  String get onboardingTitle => 'Configura il tuo profilo';

  @override
  String get onboardingSubtitle =>
      'Così Bantera può personalizzare pratica e chat.';

  @override
  String get onboardingNameTitle => 'Come vuoi che ti chiamino?';

  @override
  String get onboardingNameSubtitle =>
      'L\'abbiamo preso dal tuo account, se fornito da Apple. Puoi modificarlo ora.';

  @override
  String get onboardingClearName => 'Cancella nome';

  @override
  String get onboardingNativeLanguageTitle => 'Qual è la tua lingua madre?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera la usa per le traduzioni e i gruppi linguistici.';

  @override
  String get onboardingLearningLanguageTitle => 'Quale lingua stai imparando?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Determina i contenuti di pratica e i gruppi di apprendimento.';

  @override
  String get onboardingAvatarTitle => 'Aggiungi un\'immagine del profilo';

  @override
  String get onboardingAvatarSubtitle =>
      'Scegli una foto, oppure continua e Bantera ne genererà una per te.';

  @override
  String get onboardingAvatarGenderTitle =>
      'Genera la tua immagine del profilo';

  @override
  String get onboardingAvatarGenderBody =>
      'Scegli come Bantera deve generare la tua immagine del profilo. Non salviamo questa scelta: serve solo per questa immagine.';

  @override
  String get onboardingAvatarGenderMale => 'Uomo';

  @override
  String get onboardingAvatarGenderFemale => 'Donna';

  @override
  String get onboardingChoosePhoto => 'Scegli foto';

  @override
  String get onboardingChangePhoto => 'Cambia foto';

  @override
  String get onboardingUseGeneratedAvatar => 'Usa invece un avatar generato';

  @override
  String get onboardingUseCurrentPhoto => 'Usa la foto attuale';

  @override
  String get onboardingChooseLanguage => 'Scegli la lingua';

  @override
  String get onboardingBack => 'Indietro';

  @override
  String get onboardingFinish => 'Fine';

  @override
  String get onboardingLoadingProfile => 'Caricamento profilo...';

  @override
  String get onboardingSavingProfile => 'Salvataggio profilo...';

  @override
  String get onboardingLoadFailed => 'Si è verificato un errore. Riprova.';

  @override
  String get onboardingSearchHint => 'Cerca lingue…';

  @override
  String get onboardingRetry => 'Riprova';

  @override
  String get onboardingNoMatching => 'Nessuna lingua trovata.';

  @override
  String get onboardingFailedSave => 'Salvataggio non riuscito.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionAppearance => 'Aspetto';

  @override
  String get sectionAccount => 'Account';

  @override
  String get sectionRateAndShare => 'Valuta e condividi';

  @override
  String get sectionLanguage => 'Lingua dell\'app';

  @override
  String get sectionPermissions => 'Autorizzazioni';

  @override
  String get sectionNotifications => 'Notifiche';

  @override
  String get languageSectionSubtitle =>
      'Scegli la lingua dell\'app. \"Sistema\" segue le impostazioni del dispositivo.';

  @override
  String get themeLabel => 'Tema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get languageEnglish => 'Inglese';

  @override
  String get languageChineseSimplified => 'Cinese (semplificato)';

  @override
  String get languageKorean => 'Coreano';

  @override
  String get languageJapanese => 'Giapponese';

  @override
  String get signedOutLabel => 'Disconnesso';

  @override
  String get noActiveSession => 'Nessuna sessione Bantera attiva';

  @override
  String signedInWith(String provider) {
    return 'Accesso effettuato con $provider';
  }

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get more => 'Altro';

  @override
  String get appPermissionsTitle => 'Autorizzazioni app';

  @override
  String get appPermissionsSubtitle =>
      'Controlla gli accessi che Bantera usa su questo dispositivo.';

  @override
  String get permissionsIntro =>
      'Bantera usa queste impostazioni del dispositivo per la registrazione, il confronto vocale e l\'accesso alla rete.';

  @override
  String get permissionsOpenSettings => 'Apri Impostazioni di iPhone';

  @override
  String get permissionsRefresh => 'Aggiorna';

  @override
  String get permissionMicrophoneTitle => 'Microfono';

  @override
  String get permissionMicrophoneDescription =>
      'Registra i tuoi tentativi di pratica e i messaggi vocali.';

  @override
  String get permissionSpeechTitle => 'Riconoscimento vocale';

  @override
  String get permissionSpeechDescription =>
      'Trascrivi le registrazioni di pratica e i messaggi vocali.';

  @override
  String get permissionMobileDataTitle => 'Dati cellulare';

  @override
  String get permissionMobileDataDescription =>
      'Usa Bantera quando iPhone non è connesso al Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Consentito';

  @override
  String get permissionStatusLimited => 'Limitato';

  @override
  String get permissionStatusNotAllowed => 'Non consentito';

  @override
  String get permissionStatusUnknown => 'Sconosciuto';

  @override
  String get signOut => 'Esci';

  @override
  String get signOutDialogTitle => 'Vuoi uscire?';

  @override
  String get signOutDialogBody =>
      'Dovrai accedere di nuovo per usare il tuo account.';

  @override
  String get cancel => 'Annulla';

  @override
  String get closeLabel => 'Chiudi';

  @override
  String get longerDialogues => 'Dialoghi lunghi';

  @override
  String get navDiscover => 'Dialoghi';

  @override
  String get navCreate => 'Crea';

  @override
  String get navProfile => 'Profilo';

  @override
  String get navGoal => 'Obiettivo';

  @override
  String get chatsTitle => 'Chat';

  @override
  String get chatNoChatsYet => 'Ancora nessuna chat.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Nascondi persone con la mia lingua madre';

  @override
  String get chatOnlineSection => 'Online';

  @override
  String get chatDirectMessagesSection => 'Messaggi';

  @override
  String chatAudioDuration(String duration) {
    return 'Audio $duration';
  }

  @override
  String get chatEnableNotifications => 'Attiva notifiche';

  @override
  String get chatMuteNotifications => 'Silenzia notifiche';

  @override
  String get chatBlockUser => 'Blocca utente';

  @override
  String get chatDeleteDm => 'Elimina chat';

  @override
  String get chatCall => 'Chiama';

  @override
  String get chatStartAudioCall => 'Chiamata vocale';

  @override
  String get chatStartVideoCall => 'Videochiamata';

  @override
  String get chatAudioCalling => 'Chiamata vocale in corso...';

  @override
  String get chatVideoCalling => 'Videochiamata in corso...';

  @override
  String get chatAudioIncoming => 'Chiamata vocale in arrivo';

  @override
  String get chatVideoIncoming => 'Videochiamata in arrivo';

  @override
  String get chatCallConnecting => 'Connessione...';

  @override
  String get chatCallAccept => 'Accetta';

  @override
  String get chatCallDecline => 'Rifiuta';

  @override
  String get chatCallEnd => 'Termina';

  @override
  String get chatCallMute => 'Silenzia';

  @override
  String get chatCallUnmute => 'Riattiva audio';

  @override
  String get chatCallSpeaker => 'Altoparlante';

  @override
  String get chatCallCamera => 'Fotocamera';

  @override
  String get chatCallSwitchCamera => 'Cambia';

  @override
  String get chatCallIssueTitle => 'Problema con la chiamata';

  @override
  String get chatCallMicrophoneDenied =>
      'Bantera ha bisogno dell\'accesso al microfono per avviare una chiamata.';

  @override
  String get chatCallMicrophoneSettings =>
      'L\'accesso al microfono è disattivato per Bantera. Apri Impostazioni e attivalo per le chiamate.';

  @override
  String get chatCallCameraDenied =>
      'Bantera ha bisogno dell\'accesso alla fotocamera per avviare una videochiamata.';

  @override
  String get chatCallCameraSettings =>
      'L\'accesso alla fotocamera è disattivato per Bantera. Apri Impostazioni e attivalo per le videochiamate.';

  @override
  String get chatCallBusy =>
      'Questo utente è già impegnato in un\'altra chiamata.';

  @override
  String get chatCallUnavailable =>
      'Questo utente non è disponibile per una chiamata in questo momento.';

  @override
  String get chatCallNetworkRestricted =>
      'Questa rete non riesce a connettere la chiamata. Prova con il Wi-Fi o un\'altra rete.';

  @override
  String get chatCallFailed => 'Impossibile avviare la chiamata. Riprova.';

  @override
  String get chatGroupReady => 'Questo gruppo è pronto per i messaggi vocali.';

  @override
  String get chatHoldToStartDm =>
      'Tieni premuto per registrare e iniziare la chat.';

  @override
  String get chatNoGroupAudio => 'Ancora nessun audio nel gruppo.';

  @override
  String get chatNoDmAudio => 'Ancora nessun audio in questa chat.';

  @override
  String get chatSendingAudio => 'Invio audio...';

  @override
  String get chatRecordingReleaseToSend =>
      'Registrazione... rilascia per inviare';

  @override
  String get chatHoldToRecordAudio => 'Tieni premuto per registrare';

  @override
  String get chatTapOrHoldToRecordAudio =>
      'Tocca o tieni premuto per registrare';

  @override
  String get chatTapToSendAudio => 'Tocca per inviare';

  @override
  String get chatRecordingStatus => 'Registrazione...';

  @override
  String get chatGroupLabel => 'Gruppo';

  @override
  String get chatNotificationsEnabledForDm =>
      'Notifiche attivate per questa chat.';

  @override
  String get chatNotificationsMutedForDm =>
      'Notifiche silenziate per questa chat.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Vuoi bloccare $user?';
  }

  @override
  String get chatBlockUserBody =>
      'Non vi vedrete più nei messaggi diretti e nei messaggi dei gruppi in comune finché non sblocchi questo utente.';

  @override
  String chatBlockUserSuccess(String user) {
    return 'Hai bloccato $user.';
  }

  @override
  String get chatBlockUserFailed =>
      'Impossibile bloccare questo utente. Riprova.';

  @override
  String get chatDeleteMessage => 'Elimina messaggio';

  @override
  String get chatDeleteMessageTitle => 'Vuoi eliminare questo messaggio?';

  @override
  String get chatDeleteMessageBody =>
      'Il messaggio verrà rimosso per tutti i partecipanti alla conversazione. L\'azione non può essere annullata.';

  @override
  String get chatDeleteMessageSuccess => 'Messaggio eliminato';

  @override
  String get chatDeleteMessageFailed =>
      'Impossibile eliminare il messaggio. Riprova.';

  @override
  String get chatDeleteDmTitle => 'Vuoi eliminare questa chat?';

  @override
  String get chatDeleteDmBody =>
      'Verrà rimossa solo dal tuo elenco. Un nuovo messaggio potrà riportarla indietro.';

  @override
  String get chatMicrophoneRequiredTitle => 'Microfono necessario';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera ha bisogno dell\'accesso al microfono per registrare audio in chat. Attivalo in Impostazioni.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Bantera ha bisogno dell\'accesso al microfono per registrare audio in chat.';

  @override
  String get chatGroupNotReady => 'Questo gruppo non è ancora pronto.';

  @override
  String get chatMessageAction => 'Messaggio';

  @override
  String get chatRetranscribe => 'Trascrivi di nuovo';

  @override
  String get chatTranscribe => 'Trascrivi';

  @override
  String get chatTranscribingOnDevice => 'Trascrizione su iPhone...';

  @override
  String get chatTranscriptionFailed => 'Trascrizione non riuscita. Riprova.';

  @override
  String get chatTranslate => 'Traduci';

  @override
  String get chatRetranslate => 'Traduci di nuovo';

  @override
  String get chatTranslating => 'Traduzione su iPhone...';

  @override
  String get chatTranslationFailed => 'Traduzione non riuscita. Riprova.';

  @override
  String get chatGroupSettingsTitle => 'Impostazioni gruppo';

  @override
  String get chatNotifications => 'Notifiche';

  @override
  String get chatBlockedUsersMenu => 'Utenti bloccati';

  @override
  String get chatBlockedUsersTitle => 'Utenti bloccati';

  @override
  String get chatBlockedPeople => 'Persone bloccate';

  @override
  String get chatNoBlockedUsers => 'Nessun utente bloccato.';

  @override
  String get chatNoBlockedPeople => 'Nessuna persona bloccata.';

  @override
  String get chatUnblock => 'Sblocca';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Vuoi sbloccare $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'Potreste vedervi di nuovo nei messaggi diretti e nei messaggi dei gruppi in comune.';

  @override
  String get chatUnblockFailed =>
      'Impossibile sbloccare questo utente. Riprova.';

  @override
  String get chatNotificationsTitle => 'Notifiche chat';

  @override
  String get chatNotificationsSubtitle =>
      'Un unico interruttore per l\'account, valido su tutti i tuoi dispositivi.';

  @override
  String get chatDisableAllNotificationsTitle =>
      'Disattivare le notifiche della chat?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Verranno disattivati gli avvisi della chat, le chiamate in arrivo e i promemoria AI su tutti i tuoi dispositivi. Puoi riattivarli da questo menu o dalle Impostazioni.';

  @override
  String get chatNotificationsDisabledTitle => 'Notifiche disattivate';

  @override
  String get chatNotificationsDisabledSettings =>
      'Attiva le notifiche in Impostazioni per ricevere gli avvisi delle chat di Bantera.';

  @override
  String get chatNotificationsDisabledBody =>
      'Bantera ha bisogno dell\'autorizzazione alle notifiche per attivare gli avvisi delle chat.';

  @override
  String get chatNotificationUpdateFailed =>
      'Impossibile aggiornare le notifiche delle chat. Riprova.';

  @override
  String get savedTitle => 'Contenuti salvati';

  @override
  String get generateWithAiTitle => 'Genera con l\'IA';

  @override
  String get practiceWithVideo => 'Esercitati con un video';

  @override
  String get practiceLocalVideoTitle => 'Pratica con un video locale';

  @override
  String get uploadVideoTitle => 'Carica video';

  @override
  String get lessonDetailsTitle => 'Dettagli lezione';

  @override
  String get accountMoreTitle => 'Altro';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountSubtitle =>
      'Rimuovi definitivamente il tuo account e i dati sul server';

  @override
  String get confirmDeletionTitle => 'Conferma eliminazione';

  @override
  String get deleteAccountImmediateBody =>
      'Il tuo account verrà eliminato subito. Per usare di nuovo Bantera dovrai creare un nuovo account.';

  @override
  String get deleteAccountConfirm => 'Elimina account';

  @override
  String get couldNotDeleteAccount =>
      'Impossibile eliminare l\'account. Riprova.';

  @override
  String get deleteAccountQuestionTitle => 'Vuoi eliminare l\'account?';

  @override
  String get deleteAccountQuestionBody =>
      'Tutte le tue informazioni personali e i tuoi dati verranno rimossi definitivamente dai nostri server e non potranno essere recuperati.';

  @override
  String get typeDeleteLabel => 'Scrivi \"DELETE\" per continuare';

  @override
  String get continueLabel => 'Continua';

  @override
  String get confirmLabel => 'Conferma';

  @override
  String get deleteLabel => 'Elimina';

  @override
  String get removeFromListLabel => 'Rimuovi dall\'elenco';

  @override
  String get startLabel => 'Inizia';

  @override
  String get doneLabel => 'Fine';

  @override
  String get discoverSearchHint => 'Cerca titolo o trascrizione…';

  @override
  String get discoverNoMoreResults => 'Nessun altro risultato';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Imposta la lingua che stai imparando per vedere i contenuti';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Ancora nessun contenuto pubblico in $language';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Ancora nessun contenuto pubblico in $language per il livello $level';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Imposta una lingua da imparare per scoprire i contenuti';

  @override
  String get mediaStartPractice => 'Inizia a esercitarti';

  @override
  String get mediaTranscript => 'Trascrizione';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count righe)';
  }

  @override
  String get mediaShow => 'Mostra';

  @override
  String get mediaHide => 'Nascondi';

  @override
  String get mediaNoTranscriptAvailable => 'Nessuna trascrizione disponibile.';

  @override
  String get lessonSaveTooltip => 'Salva';

  @override
  String get lessonUnsaveTooltip => 'Rimuovi dai salvati';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get practiceNoCues => 'Nessuna frase';

  @override
  String get practiceTranslating => 'Traduzione…';

  @override
  String get practiceShowTranscript => 'Mostra trascrizione';

  @override
  String get practiceTranslate => 'Traduci';

  @override
  String get practiceHideText => 'Nascondi testo';

  @override
  String get practiceTextLabel => 'Testo';

  @override
  String get practiceStop => 'Stop';

  @override
  String get practicePlayAll => 'Shadowing';

  @override
  String get practiceCompare => 'Confronta';

  @override
  String get practiceRecord => 'Registra';

  @override
  String get practiceStopRecording => 'Stop';

  @override
  String get practiceRecords => 'Registrazioni';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'I tentativi vengono salvati solo su questo dispositivo e non vengono caricati.';

  @override
  String get practiceRecordsEmpty =>
      'Ancora nessun tentativo salvato per questa frase.';

  @override
  String get practiceRecordingProcessError =>
      'Si è verificato un errore durante l\'elaborazione della registrazione.';

  @override
  String get practiceStartOver => 'Ricomincia';

  @override
  String get practiceTranscriptHidden => 'Trascrizione nascosta';

  @override
  String get practiceListenCarefully => 'Ascolta con attenzione…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Traduzione non disponibile per questa frase al momento.';

  @override
  String get practiceChooseTranslationLanguageTitle =>
      'Scegli la lingua di traduzione';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera tradurrà gli esercizi di ascolto in questa lingua e la salverà nel tuo profilo per le prossime sessioni.';

  @override
  String get practiceChangeTranslationLanguageTitle =>
      'Cambia lingua di traduzione';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Scegli la lingua in cui Bantera deve tradurre. La nuova scelta verrà salvata nel tuo profilo.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Conferma lingua di traduzione';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera salverà questa lingua nel tuo profilo e la userà come lingua di traduzione predefinita nei prossimi esercizi di ascolto.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera non è riuscita a salvare la lingua di traduzione.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera non ha trovato lingue di traduzione per questa trascrizione.';

  @override
  String get practicePlayAllTitle => 'Shadowing';

  @override
  String get practicePlayAllDescription =>
      'Pausa tra le frasi per lo shadowing:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 s';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 s';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 frase + 1 s';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 frase + 2 s';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Ripetizioni per frase';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Cerca lingue';

  @override
  String get practiceTranslationInstalled => 'Installata';

  @override
  String get practiceTranslationDownload => 'Scarica';

  @override
  String get practiceStartOverTitle => 'Vuoi ricominciare?';

  @override
  String get practiceStartOverBody => 'Tornare alla prima frase?';

  @override
  String get practiceNextFromLastTitle => 'Andare alla prima frase?';

  @override
  String get practiceNextFromLastBody =>
      'Sei all\'ultima frase. Vuoi tornare alla prima?';

  @override
  String get practiceGoToFirstCue => 'Vai alla prima frase';

  @override
  String get practiceVideoOpenError =>
      'Impossibile aprire il video selezionato per la pratica.';

  @override
  String get practiceAudioLoading => 'Caricamento audio…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Caricamento audio $percent%';
  }

  @override
  String get practiceAudioError => 'Impossibile caricare l\'audio. Riprova.';

  @override
  String get compareRecordYourVersion => 'Registra la tua versione';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Lingua di trascrizione: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Apri Impostazioni di iPhone';

  @override
  String get comparePauseAttempt => 'Metti in pausa';

  @override
  String get comparePlayAttempt => 'Riproduci tentativo';

  @override
  String get compareYourTranscribedAttempt => 'Il tuo tentativo trascritto';

  @override
  String get compareHighlightHint =>
      'Le parole che Bantera ha riconosciuto in modo diverso sono evidenziate.';

  @override
  String get compareUncertainHint =>
      'Le parole sottolineate a puntini sono state riconosciute, ma Bantera non ne è sicura: controlla la pronuncia.';

  @override
  String get compareTryAgain => 'Riprova';

  @override
  String get compareDone => 'Fine';

  @override
  String get compareStatusTranscribing =>
      'Trascrizione del tentativo su iPhone…';

  @override
  String get compareStatusRecording =>
      'Registrazione… Tocca di nuovo per fermare.';

  @override
  String get compareStatusSavedAttempt =>
      'Stai vedendo un tentativo salvato per questa frase. Puoi riascoltarlo o riprovare.';

  @override
  String get compareStatusReplayOrRetry =>
      'Puoi riascoltare questo tentativo o riprovare la frase.';

  @override
  String get compareStatusTapToRecord =>
      'Tocca per registrare la tua versione di questa frase.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera non riesce ad avviare la registrazione in questo momento.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera non riesce ad accedere all\'audio registrato.';

  @override
  String get compareNoTranscriptGenerated =>
      'Impossibile generare una trascrizione per questo tentativo. Riprova più vicino al microfono.';

  @override
  String get compareRecentAttempts => 'Tentativi recenti';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera conserva i tuoi tentativi su questo iPhone, così puoi vedere i progressi sulla stessa frase.';

  @override
  String compareMatchedCount(int count) {
    return '$count corrette';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count diverse';
  }

  @override
  String compareMissingCount(int count) {
    return '$count mancanti';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count incerte';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'L\'accesso al microfono è disattivato per Bantera. Apri Impostazioni > Bantera > Microfono su iPhone e attivalo per registrare la tua versione.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'Questo iPhone sta limitando l\'accesso al microfono per Bantera. Controlla Tempo di utilizzo, la gestione del dispositivo o le impostazioni di sistema per attivarlo.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Serve l\'autorizzazione al microfono per registrare la tua versione. Se in precedenza hai ignorato la richiesta, apri Impostazioni > Bantera > Microfono su iPhone e attivalo.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'L\'accesso al riconoscimento vocale è disattivato per Bantera. Apri Impostazioni > Bantera > Riconoscimento vocale su iPhone e attivalo per confrontare la tua registrazione.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'Questo iPhone sta limitando il riconoscimento vocale per Bantera. Controlla Tempo di utilizzo, la gestione del dispositivo o le impostazioni di sistema per attivarlo.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Il riconoscimento vocale non è disponibile su questo iPhone al momento.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Il riconoscimento vocale non è disponibile per questa lingua su questo iPhone.';

  @override
  String get comparePlayAttemptTooltip => 'Riproduci tentativo';

  @override
  String get comparePauseAttemptTooltip => 'Metti in pausa il tentativo';

  @override
  String get createWhatToday => 'Cosa vuoi fare oggi?';

  @override
  String get createPracticeVideo => 'Pratica con un video';

  @override
  String get createYourMedia => 'I tuoi contenuti';

  @override
  String get createTryAgain => 'Riprova';

  @override
  String get createUploadedVideosEmptyHint =>
      'I video che carichi appariranno qui, così potrai riaprirli ed esercitarti frase per frase.';

  @override
  String get createUploadingTips => 'Consigli per il caricamento';

  @override
  String get createUploadingTipsBody =>
      'Mantieni l\'audio sotto i 3 minuti per un risultato migliore. I sottotitoli vengono generati automaticamente!';

  @override
  String get createOnThisIphone => 'Su questo iPhone';

  @override
  String get createLocalVideosEmptyHint =>
      'I video con cui ti eserciti in locale verranno salvati su questo iPhone, così potrai riaprirli senza trascriverli di nuovo.';

  @override
  String get createOnDeviceBadge => 'Sul dispositivo';

  @override
  String get createSignInToLoadVideos =>
      'Accedi di nuovo per caricare i tuoi video.';

  @override
  String createVideoMetaCues(int count) {
    return '$count frasi';
  }

  @override
  String get createPublicBadge => 'Pubblico';

  @override
  String get createPrivateBadge => 'Privato';

  @override
  String get createAiBadge => 'IA';

  @override
  String get createDeleteSavedVideoTitle => 'Vuoi eliminare il video salvato?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera rimuoverà \"$title\" da questo iPhone ed eliminerà le frasi della trascrizione salvata.';
  }

  @override
  String get createDeleteMediaTitle => 'Vuoi eliminare il contenuto?';

  @override
  String createDeleteMediaBody(String title) {
    return '\"$title\" e la sua trascrizione verranno eliminati definitivamente. L\'azione non può essere annullata.';
  }

  @override
  String get removeFromListTitle => 'Vuoi rimuoverlo dall\'elenco?';

  @override
  String get removeFromListBody =>
      'Verrà rimosso dall\'elenco. L\'azione non può essere annullata.';

  @override
  String get editProfileChangeImage => 'Cambia immagine del profilo';

  @override
  String get editProfileUploading => 'Caricamento…';

  @override
  String get editProfileNameLabel => 'Nome';

  @override
  String get editProfileNameHint => 'Come vuoi che Bantera mostri il tuo nome?';

  @override
  String get editProfileSaveNameButton => 'Salva nome';

  @override
  String get editProfileSaving => 'Salvataggio…';

  @override
  String get editProfileLanguagesSection => 'Lingue';

  @override
  String get editProfileMyNativeLanguage => 'La mia lingua madre';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'La tua lingua madre o prima lingua';

  @override
  String get editProfileLearningLanguage => 'Lingua che stai imparando';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'La lingua con cui vuoi esercitarti';

  @override
  String get editProfileImageUpdated => 'Immagine del profilo aggiornata.';

  @override
  String get editProfileNameUpdated => 'Nome aggiornato.';

  @override
  String get editProfileEnterName => 'Inserisci un nome.';

  @override
  String get editProfileNameMaxLength => 'Usa al massimo 80 caratteri.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Impossibile caricare l\'elenco delle lingue.';

  @override
  String get languagePickerNone => 'Nessuna';

  @override
  String get languagePickerClearSelection => 'Cancella selezione';

  @override
  String get languagePickerNoMatchingLanguages => 'Nessuna lingua trovata.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages lingue · $accents accenti';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Lingua madre rimossa.';

  @override
  String get editProfileLearningLanguageCleared =>
      'Lingua da imparare rimossa.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Lingua madre impostata su $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Lingua da imparare impostata su $language.';
  }

  @override
  String get profileLanguageSettings => 'Impostazioni lingua';

  @override
  String get profileLearningLabel => 'Sto imparando';

  @override
  String get profileNotSet => 'Non impostata';

  @override
  String get uploadedDetailYourAudio => 'Il tuo audio';

  @override
  String get uploadedDetailYourVideo => 'Il tuo video';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Vuoi eliminare l\'audio?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'L\'audio e la sua trascrizione verranno eliminati definitivamente. L\'azione non può essere annullata.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Vuoi eliminare il video?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Il video e la sua trascrizione verranno eliminati definitivamente. L\'azione non può essere annullata.';

  @override
  String get uploadedDetailAiGenerated => 'Generato con IA';

  @override
  String get uploadedDetailFileSize => 'Dimensioni file';

  @override
  String get uploadedDetailResolution => 'Risoluzione';

  @override
  String get uploadedDetailResolutionUnknown => 'Sconosciuta';

  @override
  String get uploadedDetailTranscribing => 'Trascrizione…';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'Nessuna frase della trascrizione ancora disponibile.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'La tua clip di pratica caricata, con $count frasi trascritte.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Trascrizione non riuscita. Verranno usate frasi stimate.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'La trascrizione non ha restituito alcuna frase.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload =>
      'Il tuo caricamento';

  @override
  String get aiGenLeaveTitle => 'Vuoi uscire da questa pagina?';

  @override
  String get aiGenLeaveBody =>
      'L\'audio è ancora in fase di generazione. Se esci ora, il processo verrà annullato.';

  @override
  String get aiGenStay => 'Resta';

  @override
  String get aiGenLeave => 'Esci';

  @override
  String get aiGenLoadingTitle => 'Creazione del tuo audio…';

  @override
  String get aiGenLoadingSubtitle => 'Potrebbe volerci fino a un minuto.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Preparazione del modello vocale sul dispositivo';

  @override
  String get aiGenStepWritingDialogue => 'Scrittura del dialogo';

  @override
  String get aiGenStepGeneratingAudio => 'Generazione dell\'audio';

  @override
  String get aiGenStepAligningAudio => 'Allineamento dell\'audio';

  @override
  String get aiGenStepTranscribing => 'Trascrizione';

  @override
  String get aiGenStepCorrectingTranscript => 'Correzione della trascrizione';

  @override
  String get aiGenLanguageSection => 'Lingua';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Imposta la lingua che stai imparando per attivare la generazione';

  @override
  String get aiGenLoadingLanguage => 'Caricamento lingua…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'La lingua \"$language\" non è supportata per la generazione.';
  }

  @override
  String get aiGenScenarioSection => 'Scenario';

  @override
  String get aiGenScenarioOptionalHint =>
      'Facoltativo: se non scegli nulla, lo scenario sarà casuale.';

  @override
  String get aiGenCustomScenarioHint => 'Descrivi il tuo scenario…';

  @override
  String get aiGenDurationSection => 'Durata';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get aiGenGenerateButton => 'Genera';

  @override
  String get aiGenOwnershipNotice =>
      'L\'audio che generi qui diventa contenuto della community di Bantera, condiviso pubblicamente come materiale di pratica per tutti gli studenti.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Condividi questo audio come contenuto della community di Bantera';

  @override
  String get aiGenOwnershipConfirmTitle =>
      'Condividere come contenuto della community?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Annulla';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Genera';

  @override
  String get aiGenFooterNotice =>
      'L\'IA scriverà un dialogo a due voci e lo trasformerà in audio. Il risultato verrà salvato come audio di pratica pubblico.';

  @override
  String get aiScenarioCoffeeShop => 'Al bar';

  @override
  String get aiScenarioLatestNews => 'Ultime notizie';

  @override
  String get aiScenarioAirportReunion => 'Incontro in aeroporto';

  @override
  String get aiScenarioGroceryStore => 'Al supermercato';

  @override
  String get aiScenarioDoctorVisit => 'Visita dal medico';

  @override
  String get aiScenarioJobInterview => 'Colloquio di lavoro';

  @override
  String get aiScenarioNewNeighbour => 'Nuovo vicino';

  @override
  String get aiScenarioTechSupport => 'Assistenza tecnica';

  @override
  String get aiScenarioBirthdaySurprise => 'Sorpresa di compleanno';

  @override
  String get aiScenarioGymTips => 'Consigli in palestra';

  @override
  String get aiScenarioWeatherSmalltalk => 'Due chiacchiere sul tempo';

  @override
  String get aiScenarioRestaurantOrder => 'Ordinare al ristorante';

  @override
  String get aiScenarioBookRecommendation => 'Consiglio di lettura';

  @override
  String get aiScenarioBusDelay => 'Autobus in ritardo';

  @override
  String get aiScenarioMovieDebate => 'Discussione su un film';

  @override
  String get aiScenarioCustom => 'Personalizzato…';

  @override
  String get errorNetworkUnreachable =>
      'Impossibile connettersi a Bantera. Controlla la connessione a Internet.';

  @override
  String get errorNetworkCellularBlocked =>
      'I dati cellulare sono disattivati per Bantera. In Impostazioni, apri Bantera e attiva Dati cellulare, oppure connettiti a una rete Wi-Fi.';

  @override
  String get errorTlsConnection =>
      'Impossibile stabilire una connessione sicura.';

  @override
  String get settingsRateAppPrompt =>
      'Ti piace Bantera? Una valutazione veloce sull\'App Store per noi conta molto.';

  @override
  String get settingsRateAppButton => 'Valuta sull\'App Store';

  @override
  String get settingsSharePrompt =>
      'Conosci qualcuno che sta imparando una lingua? Condividi Bantera.';

  @override
  String get settingsShareButton => 'Condividi Bantera';

  @override
  String get settingsContactButton => 'Contattaci';

  @override
  String get localVideoDescription =>
      'Scegli un video da Foto, seleziona la lingua parlata e lascia che iPhone lo trascriva in background prima di esercitarti frase per frase.';

  @override
  String get localVideoStep1Title => '1. Scegli il video';

  @override
  String get localVideoChooseFromPhotos => 'Scegli da Foto';

  @override
  String get localVideoChooseDifferent => 'Scegli un altro video';

  @override
  String get localVideoSelectedFileLabel => 'File selezionato';

  @override
  String get localVideoSizeLabel => 'Dimensioni';

  @override
  String get localVideoDurationLabel => 'Durata';

  @override
  String get localVideoLongVideoWarning =>
      'Questo video dura più di 3 minuti, quindi Bantera potrebbe impiegare più tempo a preparare trascrizione e traduzione.';

  @override
  String get localVideoStep2Title => '2. Lingua di trascrizione';

  @override
  String get localVideoChooseLanguagePlaceholder => 'Scegli la lingua parlata';

  @override
  String get localVideoLanguageHint =>
      'Bantera ricorda la tua ultima scelta di lingua e, una volta iniziata la pratica, nasconde la trascrizione per impostazione predefinita.';

  @override
  String get localVideoStep3Title => '3. Esercitati';

  @override
  String get localVideoPreparing => 'Preparazione...';

  @override
  String get localVideoPracticeHint =>
      'Bantera trascrive prima sul dispositivo, poi apre la pagina di ascolto frase per frase senza caricare nulla.';

  @override
  String get localVideoStatusLongVideo =>
      'Questo video è piuttosto lungo, quindi Bantera potrebbe impiegare più tempo per trascriverlo e prepararlo.';

  @override
  String get localVideoStatusTranscribing =>
      'Trascrizione sul dispositivo e preparazione delle frasi...';

  @override
  String get localVideoStatusSaving =>
      'Salvataggio del video nella tua libreria di pratica sul dispositivo...';

  @override
  String get localVideoStatusTranslationLong =>
      'Trascrizione completata. Bantera sta preparando anche la traduzione nella lingua salvata, quindi per questo video più lungo potrebbe volerci un po\' di più.';

  @override
  String get localVideoStatusTranslation =>
      'Trascrizione completata. Preparazione della traduzione nella lingua salvata...';

  @override
  String get localVideoPickerTitle => 'Scegli la lingua dell\'audio';

  @override
  String get savedCuesTitle => 'Frasi salvate';

  @override
  String get savedCuesEmpty =>
      'Ancora nessuna frase salvata. Tocca l\'icona del segnalibro mentre ti eserciti per salvare una frase.';

  @override
  String get savedCuesDeleteTooltip => 'Rimuovi frase salvata';

  @override
  String get savedCuesDeleteConfirmTitle => 'Vuoi rimuovere questa frase?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Questa frase verrà rimossa dall\'elenco dei salvati.';

  @override
  String get savedCuesDeleteAllTooltip => 'Elimina tutte le frasi salvate';

  @override
  String get savedCuesDeleteAllConfirmTitle =>
      'Vuoi eliminare tutte le frasi salvate?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Tutte le frasi salvate verranno rimosse definitivamente.';

  @override
  String get updateAlertTitle => 'Aggiornamento disponibile';

  @override
  String get updateAlertMessage =>
      'È disponibile una nuova versione di Bantera. Aggiorna ora per avere le ultime funzioni e miglioramenti.';

  @override
  String get updateCurrentVersionLabel => 'Versione attuale';

  @override
  String get updateAppStoreVersionLabel => 'Versione su App Store';

  @override
  String get updateAlertUpdate => 'Aggiorna';

  @override
  String get updateAlertLater => 'Più tardi';

  @override
  String get checkForUpdateButton => 'Verifica aggiornamenti';

  @override
  String get upToDateAlertTitle => 'App aggiornata';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version è la versione più recente.';
  }

  @override
  String get sectionSupport => 'Supporto';

  @override
  String get permissionActionAllow => 'Consenti';

  @override
  String get audioLevelBeginner => 'Principiante';

  @override
  String get audioLevelIntermediate => 'Intermedio';

  @override
  String get audioLevelAdvanced => 'Avanzato';

  @override
  String get audioLevelAll => 'Tutti i livelli';

  @override
  String get audioLevelSelect => 'Seleziona livello';

  @override
  String get audioLevelSection => 'Livello';

  @override
  String get audioLevelRequired =>
      'Seleziona un livello prima di generare l’audio.';

  @override
  String get wordActivityTitle => 'I miei traguardi';

  @override
  String get wordActivityToday => 'Oggi';

  @override
  String get wordActivityThisWeek => 'Questa settimana';

  @override
  String get wordActivityTotal => 'Totale';

  @override
  String get wordActivityListened => 'Parole ascoltate';

  @override
  String get wordActivitySpoken => 'Parole pronunciate';

  @override
  String get wordActivityHint =>
      'Stima basata sulle trascrizioni. Le ripetizioni vengono contate di nuovo.';

  @override
  String get dailyGoalTitle => 'Obiettivo giornaliero';

  @override
  String get dailyGoalSet => 'Imposta obiettivo';

  @override
  String get dailyGoalEdit => 'Modifica obiettivo';

  @override
  String get dailyGoalChoose => 'Scegli il tuo obiettivo giornaliero';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes min al giorno';
  }

  @override
  String get dailyGoalHourPreset => '1 ora / giorno';

  @override
  String get dailyGoalCustom => 'Personalizzato';

  @override
  String get dailyGoalListeningTarget => 'Parole ascoltate al giorno';

  @override
  String get dailyGoalSpeakingTarget => 'Parole pronunciate al giorno';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Circa $minutes min';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Circa $minutes min in totale';
  }

  @override
  String get dailyGoalTimeHint =>
      'Stima: 120 parole ascoltate e 60 pronunciate al minuto. Pause e ritmo personale possono richiedere più tempo. Gli obiettivi sono salvati su questo dispositivo per il tuo account.';

  @override
  String get dailyGoalValidation =>
      'Inserisci un intero da 0 a 100.000. Imposta 0 per nessun obiettivo.';

  @override
  String get dailyGoalRemove => 'Rimuovi obiettivo';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Rimuovere il tuo obiettivo giornaliero e i relativi promemoria? I conteggi delle parole resteranno salvati.';

  @override
  String get dailyGoalReached => 'Obiettivi di oggi raggiunti';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target parole';
  }

  @override
  String get dailyGoalSaveFailed => 'Impossibile salvare l’obiettivo. Riprova.';

  @override
  String get wordActivityShare => 'Condividi';

  @override
  String get wordActivityPreview => 'Anteprima';

  @override
  String wordActivityShareHeading(String language) {
    return 'Dillo.\nAd alta voce.';
  }

  @override
  String get wordActivitySavePhotos => 'Salva in Foto';

  @override
  String get wordActivitySaved => 'Salvato in Foto';

  @override
  String get wordActivitySaveFailed =>
      'Impossibile salvare l’immagine. Riprova.';

  @override
  String get wordActivityShareFailed =>
      'Impossibile condividere l’immagine. Riprova.';

  @override
  String get wordActivityPhotoPermission =>
      'Consenti a Bantera di aggiungere foto nelle impostazioni e riprova.';

  @override
  String get wordActivityScanToJoin => 'Scansiona e pratica';

  @override
  String get dailyGoalNoRequirement => 'Nessun obiettivo richiesto';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Sto imparando $language';
  }

  @override
  String get wordActivityLegacyLabel =>
      'Attività precedente (lingua sconosciuta)';

  @override
  String get saveLabel => 'Salva';

  @override
  String get wordActivityShareToNativeGroup =>
      'Condividi nel gruppo madrelingua';

  @override
  String get wordActivitySentToGroup => 'Condiviso nel gruppo';

  @override
  String get dailyGoalNotificationLabel =>
      'Promemoria dell’obiettivo giornaliero';

  @override
  String get dailyGoalNotificationHint =>
      'Ricordami se gli obiettivi giornalieri non sono completati. Usa il mio fuso orario.';

  @override
  String get dailyGoalReminderTitle => 'Ancora un po’ di pratica oggi';

  @override
  String get dailyGoalReminderBody =>
      'Non hai ancora completato gli obiettivi giornalieri. Continua ad ascoltare e parlare.';

  @override
  String get dailyGoalNotificationTime => 'Orario del promemoria';

  @override
  String get dailyGoalRepeatLabel => 'Ripeti';

  @override
  String get dailyGoalRepeatNever => 'Mai';

  @override
  String get dailyGoalRepeatEveryDay => 'Ogni giorno';

  @override
  String get dailyGoalRepeatWeekdays => 'Giorni feriali';

  @override
  String get dailyGoalRepeatWeekends => 'Fine settimana';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Un promemoria al prossimo orario scelto, senza ripetizione.';

  @override
  String get discoverAllAccents => 'Tutti gli accenti';

  @override
  String get wordActivityShareToday => 'La pratica di oggi';

  @override
  String get wordActivityShareSpokenToday => 'Oggi ho detto';

  @override
  String wordActivityShareWordUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'parole',
      one: 'parola',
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
      other: 'Ho anche ascoltato $countString parole',
      one: 'Ho anche ascoltato $countString parola',
    );
    return '$_temp0';
  }

  @override
  String get wordActivityShareEncouragement => 'Ogni parola che dici conta.';

  @override
  String get wordActivityShareInvitation =>
      'Pratichiamo insieme. Osiamo parlare.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oggi ho ascoltato $progress parole',
      one: 'Oggi ho ascoltato $progress parola',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Questa settimana ho ascoltato $progress parole',
      one: 'Questa settimana ho ascoltato $progress parola',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In totale ho ascoltato $progress parole',
      one: 'In totale ho ascoltato $progress parola',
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
      other: 'Oggi ho pronunciato $progress parole',
      one: 'Oggi ho pronunciato $progress parola',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Questa settimana ho pronunciato $progress parole',
      one: 'Questa settimana ho pronunciato $progress parola',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In totale ho pronunciato $progress parole',
      one: 'In totale ho pronunciato $progress parola',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String get wordActivityListening => 'Ascolto';

  @override
  String get wordActivitySpeaking => 'Parlato';

  @override
  String get wordActivityTrend => 'Andamento della pratica';

  @override
  String get wordActivitySevenDays => '7 giorni';

  @override
  String get wordActivityThirtyDays => '30 giorni';

  @override
  String get wordActivityWords => 'Parole';

  @override
  String get wordActivityTrendEmpty =>
      'Nessuna pratica registrata in questo periodo.';

  @override
  String get wordActivityAllTime => 'Tutto';

  @override
  String get profileLibraryTitle => 'La tua raccolta di pratica';

  @override
  String get practiceHistoryTitle => 'Cronologia della pratica';

  @override
  String get practiceHistorySubtitle =>
      'Controlla i progressi e riprendi la pratica';

  @override
  String get profileSavedMediaSubtitle => 'I tuoi audio e video salvati';

  @override
  String get profileSavedCuesSubtitle => 'Ripassa le frasi che vuoi praticare';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$completed/$total segmenti ascoltati';
  }

  @override
  String get practiceHistoryEmpty => 'La tua prossima pratica inizia qui';

  @override
  String get practiceHistoryDeviceNote =>
      'Esercitati con una lezione per vedere i progressi qui. La cronologia è salvata su questo dispositivo.';

  @override
  String get practiceHistoryRemoveBody =>
      'Rimuovere questa lezione dalla cronologia e azzerare i progressi e il punto di ripresa? I contenuti, le frasi salvate e i totali delle parole resteranno.';

  @override
  String get practiceHistoryUnavailable =>
      'Questo contenuto non è più sul dispositivo. Puoi rimuoverlo dalla cronologia.';

  @override
  String get aiSavedDialogues => 'Dialoghi salvati';

  @override
  String get aiSaveDialogue => 'Salva dialogo';

  @override
  String get aiSaveDialogueConfirmTitle => 'Salvare questo dialogo?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Puoi tornare a questo messaggio da Dialoghi salvati.';

  @override
  String get aiUnsaveDialogue => 'Rimuovi dai dialoghi salvati';

  @override
  String get aiSavedDialoguesEmpty => 'Nessun dialogo salvato';

  @override
  String get aiDialogueYou => 'Tu';

  @override
  String get aiClearHistory => 'Cancella chat';

  @override
  String get aiClearHistoryBody =>
      'Eliminare messaggi, audio e ricordi della conversazione AI da questo dispositivo? La chiamata terminerà. Materiali, profilo e richiamate programmate resteranno invariati.';

  @override
  String get aiLocalHistory =>
      'La cronologia IA ricevuta resta su questo dispositivo. Il contesto utile viene inviato all’IA. Orari e note dei promemoria sono sul server. L’audio resta temporaneamente fino alla ricezione o all’annullamento, al massimo sette giorni.';

  @override
  String get aiSayingGoodbye => 'Saluto finale';

  @override
  String get aiSend => 'Invia';

  @override
  String get aiPlayAudio => 'Riproduci audio';

  @override
  String get aiWelcome =>
      'Il tuo partner per praticare le lingue. Invia un messaggio vocale o avvia una chiamata audio di nove minuti.';

  @override
  String get aiChatSubtitle => 'Messaggi vocali e chiamate audio';

  @override
  String get aiRecordVoiceMessage => 'Registra un messaggio vocale';

  @override
  String get aiPrivacyNotice => 'Informativa sulla privacy';

  @override
  String get aiUsageTitle => 'Come si usa';

  @override
  String get aiUsageBody =>
      'Tieni premuto il pulsante vocale e rilascialo per inviare, oppure tocca il microfono per registrare. L’invio è automatico dopo 3 minuti. Esercita conversazione e ascolto con Bantera AI nella lingua e nell’accento che studi.\n\nTocca il telefono per una chiamata audio di 9 minuti. L’IA ti saluta per prima. Tocca Traduci su un messaggio quando serve.\n\nDi’ «Chiamami tra 10 minuti per ricordarmi di esercitare l’inglese», oppure indica un orario. Specifica anche cosa ricordarti. Altrimenti l’IA te lo chiederà prima di programmare la chiamata.\n\nAttiva le notifiche delle chiamate sul tuo iPhone e mantieni la connessione Internet. Rispondi per ascoltare il promemoria. La chiamata potrebbe arrivare in ritardo.\n\nChiedi un promemoria tra dieci minuti per ricevere un messaggio vocale. Di’ “Chiamami” solo se vuoi una chiamata. Gli orari usano il tuo fuso attuale. I promemoria restano visibili sette giorni.\n\nLa cronologia IA ricevuta resta su questo dispositivo. Il contesto utile viene inviato all’IA. Orari e note dei promemoria sono sul server. L’audio resta temporaneamente fino alla ricezione o all’annullamento, al massimo sette giorni.';

  @override
  String get aiCallConfirmTitle => 'Avviare una chiamata audio?';

  @override
  String get aiCallConfirmBody =>
      'Parla con Bantera AI per un massimo di 9 minuti. L’IA ti saluta per prima.';

  @override
  String get aiCallConfirmStart => 'Avvia chiamata';

  @override
  String get aiReplying => 'Bantera AI sta rispondendo…';

  @override
  String get aiRemindersTitle => 'Promemoria';

  @override
  String get aiReminderMessage => 'Messaggio vocale';

  @override
  String get aiReminderCall => 'Chiamata audio';

  @override
  String get aiReminderEmpty => 'Nessun promemoria';

  @override
  String get aiReminderCancelTitle => 'Annullare questo promemoria?';

  @override
  String get aiReminderPending => 'Programmato';

  @override
  String get aiReminderPreparing => 'In corso';

  @override
  String get aiReminderReady => 'Pronto';

  @override
  String get aiReminderDelivered => 'Consegnato';

  @override
  String get aiReminderCancelled => 'Annullato';

  @override
  String get aiReminderMissedCall => 'Chiamata persa';

  @override
  String get aiReminderNoAnswerRecorded => 'Nessuna risposta registrata';

  @override
  String get aiReminderFailed => 'Non consegnato';

  @override
  String get aiReminderScheduleHelp =>
      'Chiedi un promemoria tra dieci minuti per ricevere un messaggio vocale. Di’ “Chiamami” solo se vuoi una chiamata. Gli orari usano il tuo fuso attuale. I promemoria restano visibili sette giorni.';

  @override
  String get aiReplyInterrupted => 'Risposta interrotta.';

  @override
  String get aiWebSearching => 'Ricerca sul web…';

  @override
  String get aiWebUnavailable => 'Ricerca non disponibile';

  @override
  String get aiWebSources => 'Fonti';

  @override
  String get aiWebSearchHelp =>
      'Puoi chiedere a Bantera AI di cercare sul web. Questo dispositivo invia la ricerca a DuckDuckGo e gli estratti all’IA. Tocca una fonte per aprirla. La ricerca potrebbe non essere disponibile.';

  @override
  String get aiImages => 'Immagini';

  @override
  String get aiImagesSearching => 'Ricerca di immagini…';

  @override
  String get aiImagesUnavailable =>
      'Immagini non disponibili. Riprova più tardi.';

  @override
  String get aiImageShare => 'Salva o condividi immagine';

  @override
  String get aiImagesHelp =>
      'Le ricerche di immagini avvengono su questo dispositivo. Puoi allegare fino a 4 immagini da Fotocamera, Foto o File a un messaggio vocale. Immagini e voce vengono inviate all’IA tramite Bantera per l’elaborazione; Bantera non salva queste immagini sui propri server. Le copie restano nella cronologia di questo dispositivo. Tocca un’immagine per ingrandirla. Le immagini web includono link alle fonti per i diritti d’uso.';

  @override
  String get aiImagesRights => 'Verifica i diritti d’uso alla fonte';

  @override
  String get vocabTitle => 'Vocabolario';

  @override
  String get vocabAdd => 'Aggiungi parola';

  @override
  String get vocabEdit => 'Modifica parola';

  @override
  String get vocabRemove => 'Rimuovere questa parola?';

  @override
  String get vocabWord => 'Parola o frase';

  @override
  String get vocabMeaning => 'Significato breve';

  @override
  String get vocabExample => 'Esempio (facoltativo)';

  @override
  String get vocabRequired => 'Compila questo campo.';

  @override
  String get vocabSaved => 'parole salvate';

  @override
  String get vocabDue => 'Da ripassare';

  @override
  String get vocabAll => 'Tutte le parole';

  @override
  String get vocabNewest => 'Più recenti';

  @override
  String get vocabOldest => 'Meno recenti';

  @override
  String get vocabLearned => 'Aggiunta';

  @override
  String get vocabReviewed => 'Ripassata';

  @override
  String get vocabMarkReviewed => 'Segna come ripassata';

  @override
  String get vocabSearch => 'Cerca parole o significati';

  @override
  String get vocabEmpty => 'La tua prossima parola inizia qui';

  @override
  String get vocabNoMatches => 'Nessuna parola corrispondente';

  @override
  String get vocabDuplicate => 'Questa parola è già salvata.';

  @override
  String get vocabHelp =>
      'Chiedi a Bantera AI di salvare una parola, spiegare l’ultima o ripassare il vocabolario. Puoi anche aggiungere e modificare parole qui.';

  @override
  String get vocabPrivacy =>
      'Salvato solo su questo dispositivo. Le parole richieste vengono condivise con l’AI per rispondere. Cancellare la chat conserva il vocabolario.';

  @override
  String get aiKeysTitle => 'Preferenza chiave IA';

  @override
  String get aiKeysDescription =>
      'Per lezioni e chat vocali Google. Le modifiche si applicano alle nuove richieste. L’amministratore gestisce accesso e chiave.';

  @override
  String get aiKeysRegular => 'Solo chiavi normali';

  @override
  String get aiKeysFallback => 'Chiave a pagamento come riserva';

  @override
  String get aiKeysPaidOnly => 'Solo chiave a pagamento';

  @override
  String get aiAttachImages => 'Allega immagini';

  @override
  String get aiAttachmentHint =>
      'Aggiungi fino a 4 immagini, poi registra un messaggio vocale.';

  @override
  String get aiAttachmentLocked =>
      'Le immagini sono bloccate durante la registrazione. Annulla per modificarle.';

  @override
  String get aiAttachmentError =>
      'Impossibile aggiungere questa immagine. Prova una foto più piccola o un’altra immagine.';

  @override
  String get aiCamera => 'Fotocamera';

  @override
  String get aiPhotos => 'Foto';

  @override
  String get aiFiles => 'File';

  @override
  String get aiRemoveImage => 'Rimuovi immagine';

  @override
  String get aiConsentTitle => 'Consentire la condivisione con l’AI?';

  @override
  String get aiConsentIntro =>
      'Con il tuo consenso, Bantera invia i seguenti dati tramite i propri server ai fornitori di AI per le funzioni che usi.';

  @override
  String get aiConsentGoogle =>
      'Conversazioni, lezioni e promemoria: voce, trascrizioni, immagini allegate, istruzioni, cronologia e riepiloghi pertinenti, nome, lingue e livello, attività di pratica, lezioni e frasi salvate, vocaboli richiesti, fuso orario e dettagli dei promemoria. Google li usa per comprendere le richieste e generare risposte personalizzate, testi delle lezioni e voce. Google può usare i dati elaborati gratuitamente anche per migliorare i prodotti e per la revisione umana. Non condividere informazioni sensibili o riservate.';

  @override
  String get aiConsentCloudflare =>
      'Avatar: nome, genere scelto e lingue. Copertine delle lezioni: titolo e lingua. Cloudflare usa questi dati per generare immagini.';

  @override
  String get aiConsentChoice =>
      'Invieremo solo i dati necessari. Con “Non ora” puoi continuare a usare le funzioni senza AI. Disattiva le condivisioni future su questo dispositivo in Impostazioni > Condivisione dati AI.';

  @override
  String get aiConsentPolicy => 'Informativa sulla privacy';

  @override
  String get aiConsentDecline => 'Non ora';

  @override
  String get aiConsentAgree => 'Accetta e continua';

  @override
  String get aiConsentSettings => 'Condivisione dati AI';

  @override
  String get aiConsentEnabled =>
      'La condivisione dati AI è consentita su questo dispositivo.';

  @override
  String get aiConsentDisabled =>
      'La condivisione dati AI è disattivata su questo dispositivo.';

  @override
  String get aiConsentRevoke => 'Disattiva condivisione AI';

  @override
  String get aiConsentExistingRequests =>
      'Le richieste già inviate potrebbero completarsi. I promemoria programmati potrebbero proseguire: gestiscili e annullali sotto. La disattivazione non elimina i dati già inviati.';

  @override
  String get aiConsentSaveFailed => 'Impossibile salvare la scelta. Riprova.';

  @override
  String get aiConsentSearch =>
      'Con la ricerca web o di immagini AI, le ricerche vengono inviate anche a Microsoft Bing, DuckDuckGo o Wikimedia Commons e i risultati possono essere condivisi con Google.';

  @override
  String get navPractice => 'Pratica';

  @override
  String get quickInstruction => 'Ascolta, poi di’ la tua risposta.';

  @override
  String get quickPreparing => 'Preparazione dell’esercizio…';

  @override
  String get quickPreparingHint =>
      'Una breve conversazione sta arrivando. Prepariamo le prossime mentre ti eserciti.';

  @override
  String get quickCue1 => 'Battuta 1 · Ascolta';

  @override
  String get quickCue2 => 'Battuta 2 · La tua risposta';

  @override
  String get quickSpeakHint =>
      'Tocca per iniziare e di nuovo per verificare, oppure tieni premuto mentre parli e rilascia per verificare.';

  @override
  String get quickSpeak => 'Tocca o tieni premuto per rispondere';

  @override
  String get quickChecking => 'Verifica della risposta…';

  @override
  String get quickCorrect => 'La risposta è adatta. Ben fatto.';

  @override
  String get quickIncorrect => 'Prova l’altra risposta.';

  @override
  String get quickUnclear => 'Non ho sentito bene. Riprova.';

  @override
  String get quickNext => 'Prossimo esercizio';

  @override
  String get quickAgain => 'Ripeti';

  @override
  String get quickUnavailable =>
      'La preparazione richiede un po’ più di tempo. Riprova.';

  @override
  String get quickStart => 'Inizia';

  @override
  String get quickChooseLanguage =>
      'Scegli una lingua da imparare in Modifica profilo.';

  @override
  String get quickCallActive => 'Termina la chiamata prima di esercitarti.';

  @override
  String get goalCelebrationMessage =>
      'Oggi hai dedicato tempo alla tua lingua. Ogni parola conta.';

  @override
  String get goalCelebrationContinue => 'Continua a esercitarti';

  @override
  String get quickHeard => 'Quello che abbiamo sentito';

  @override
  String get quickCompareReply => 'Confronta con questa risposta';

  @override
  String get quickDifferenceHint =>
      'Le parti evidenziate indicano differenze o parole riconosciute con incertezza, non errori di pronuncia accertati.';

  @override
  String get quickRecognitionNote => 'Il riconoscimento vocale può sbagliare.';

  @override
  String get quickLevelsLink => 'Come funzionano i livelli?';

  @override
  String get quickLevelsIntro =>
      'Ogni lingua parte da A0. Il tuo livello si adatta automaticamente mentre ti eserciti.';

  @override
  String get quickLevelsWindow =>
      'Dopo 12 esercizi valutati al livello attuale, esaminiamo i tuoi ultimi 12 risultati.';

  @override
  String get quickLevelsUp => '10–12 corrette: livello superato.';

  @override
  String get quickLevelsStay => '5–9 corretti: resti a questo livello.';

  @override
  String get quickLevelsDown => '0–4 corretti: scendi di un livello.';

  @override
  String get quickLevelsScoring =>
      'Conta solo la prima risposta riconosciuta chiaramente per ogni esercizio. Le registrazioni poco chiare e gli esercizi saltati non contano.\n\nA1–C2: Gli esercizi con traduzione non contano per i cambi di livello. I risultati senza traduzione contano quando passi all’esercizio successivo.';

  @override
  String get quickLevelsReset =>
      'Dopo un cambio di livello, inizia una nuova serie di 12 esercizi. A0 è il livello più basso e C2 il più alto.';

  @override
  String get quickSkipTitle => 'Saltare questo esercizio?';

  @override
  String get quickSkipMessage =>
      'Non hai ancora completato correttamente questo esercizio. Passare al prossimo?';

  @override
  String get quickSkipAction => 'Salta esercizio';

  @override
  String get quickSetGoal => 'Imposta obiettivo';

  @override
  String get quickShowTranslation => 'Mostra traduzione';

  @override
  String get quickTranslationHint =>
      'Se mostri la traduzione, questo esercizio non conterà per i cambi di livello.';

  @override
  String get quickTranslationExcluded =>
      'Traduzione usata · Questo esercizio non cambierà il tuo livello.';

  @override
  String get quickCompletedToday => 'Completati oggi';

  @override
  String get quickChooseLevel => 'Scegli il livello di pratica';

  @override
  String quickCurrentLevel(String level) {
    return 'Livello attuale: $level';
  }

  @override
  String get quickLevelLocked => 'Livello non ancora raggiunto';

  @override
  String quickSwitchLevel(String level) {
    return 'Vuoi esercitarti a $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Raggiungi $level facendo pratica per sbloccarlo. Il tuo livello attuale è $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Il livello $current e i tuoi progressi restano salvati. Gli esercizi più facili non cambiano il livello. Puoi tornare a $current quando vuoi.';
  }

  @override
  String get quickReturnLevelBody =>
      'Continua al tuo livello attuale. Le risposte senza traduzione torneranno a contare per i cambi di livello.';

  @override
  String quickReviewMode(String level) {
    return 'Ripasso · Livello attuale: $level';
  }

  @override
  String get quickA0Label => 'Da zero';

  @override
  String get quickA0Description =>
      'A0 è la fase iniziale di Bantera prima di A1, ispirata al Pre-A1. Non è un livello ufficiale del QCER. Inizia con singole parole e brevi espressioni quotidiane.';

  @override
  String get quickA0Hint =>
      'Ascolta gli esempi e controlla il significato, poi rispondi. A0 include un aiuto per imparare; conta la prima risposta riconosciuta chiaramente.';

  @override
  String get quickSave => 'Salva esercizio';

  @override
  String get quickUnsave => 'Rimuovi dai salvati';

  @override
  String get quickSaved => 'Esercizi salvati';

  @override
  String get quickSavedEmpty =>
      'Nessun esercizio salvato. Scegli “Salva esercizio” dal menu … durante la pratica.';

  @override
  String get quickSavedDeviceNote =>
      'Salvati su questo dispositivo per il tuo account. Riascolta la domanda e le risposte. L’audio richiede una connessione a Internet.';

  @override
  String get quickSavedError =>
      'Impossibile aggiornare gli esercizi salvati. Riprova.';

  @override
  String get leaderboardTitle => 'Classifica di conversazione';

  @override
  String get leaderboardScope => 'Ultimi 30 giorni';

  @override
  String get leaderboardYourPosition => 'La tua posizione';

  @override
  String get leaderboardSpokenWords => 'parole pronunciate';

  @override
  String get leaderboardOpen => 'Vedi classifica';

  @override
  String get leaderboardError => 'Impossibile aggiornare. Riprova.';

  @override
  String get leaderboardLearner => 'Studente';

  @override
  String get leaderboardYou => 'Tu';

  @override
  String get leaderboardRefresh => 'Aggiorna';

  @override
  String get leaderboardLoading => 'Caricamento classifica';

  @override
  String get leaderboardEncouragement =>
      'Ogni conversazione conta. Cresci al tuo ritmo.';

  @override
  String get leaderboardUpdate =>
      'La classifica è aggiornata. Aggiorna quando vuoi.';

  @override
  String get leaderboardEmpty =>
      'Ancora nessuna attività orale. Inizia con una conversazione.';

  @override
  String get leaderboardNoActivity =>
      'Parla in Pratica o Chat per ottenere una posizione.';

  @override
  String get leaderboardFootnote =>
      'Totali uguali condividono la posizione. Oggi e i 29 giorni precedenti in UTC. Le parole offline appaiono dopo la sincronizzazione.';

  @override
  String get leaderboardLegacy =>
      'Le attività precedenti mantengono la data originale. Le nuove usano UTC.';

  @override
  String get leaderboardLoadMore => 'Carica altro';

  @override
  String quickLevelUpTitle(String level) {
    return 'Hai raggiunto il livello $level';
  }

  @override
  String get quickLevelUpBody =>
      'La pratica di ascolto e conversazione sta dando risultati. Continua ad acquisire sicurezza, una conversazione alla volta.';

  @override
  String get quickTranslationLanguageLabel => 'Lingua di traduzione';

  @override
  String get quickTranslationLanguageBody =>
      'Scegli la lingua di traduzione per questa lingua di studio. Ricorderemo la scelta su questo dispositivo.';

  @override
  String get quickTranslationFallbackBody =>
      'La traduzione da questa lingua di studio alla tua lingua madre non è disponibile. Scegli un’altra lingua. Ricorderemo la scelta per questa lingua di studio su questo dispositivo.';

  @override
  String get quickTranslationDownloadTitle =>
      'Scaricare le lingue di traduzione?';

  @override
  String get quickTranslationDownloadBody =>
      'Il telefono richiede i file delle lingue per tradurre. Per scaricarli è necessaria una connessione Internet.';

  @override
  String get quickTranslationPreparing =>
      'Preparazione delle lingue di traduzione…';

  @override
  String get quickTranslationChoosePrompt =>
      'Scegli una lingua di traduzione per continuare.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Scarica le lingue di traduzione per continuare.';

  @override
  String practiceExplainTitle(String word) {
    return 'Far spiegare “$word” a Bantera AI?';
  }

  @override
  String get practiceExplainAction => 'Chiedi all’AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Spiega “$word” in questa frase: $sentence';
  }

  @override
  String get aiVideosSearching => 'Ricerca di video…';

  @override
  String get aiVideosUnavailable => 'Nessun video trovato. Riprova più tardi.';

  @override
  String get aiPlayVideo => 'Riproduci video';

  @override
  String get aiVideoEmbedUnavailable =>
      'Questo video non può essere riprodotto qui. Aprilo nel browser.';

  @override
  String get aiOpenVideoBrowser => 'Apri nel browser';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Velocità: $speed×. Tocca per cambiare.';
  }

  @override
  String get quickPauseAudio => 'Metti in pausa';

  @override
  String get quickResumeAudio => 'Riprendi audio';

  @override
  String get quickClearSavedTitle => 'Rimuovere tutti gli esercizi salvati?';

  @override
  String get quickClearSavedBody =>
      'Rimuovere da questo dispositivo tutti gli esercizi salvati per questo account?';

  @override
  String get practicePronunciation => 'Pronuncia';

  @override
  String get practicePronunciationPreparing => 'Preparazione della pronuncia…';

  @override
  String get practicePronunciationUnavailable =>
      'La pronuncia non è disponibile al momento.';

  @override
  String get practicePronunciationSaveFailed =>
      'Impossibile salvare l’impostazione della pronuncia.';

  @override
  String get practiceReleaseToCheck => 'Rilascia per verificare';

  @override
  String get practiceTapToCheck => 'Tocca per verificare';

  @override
  String get practiceMicStarting => 'Avvio del microfono…';

  @override
  String get quickLevelStateLocked => 'Bloccato';

  @override
  String get quickLevelPracticing => 'In pratica';

  @override
  String get quickLevelPassed => 'Superato';

  @override
  String get quickLevelStatesExplanation =>
      'Inizia da A0. Almeno 10 risposte corrette negli ultimi 12 esercizi valutati permettono di superare il livello e sbloccare il successivo. Raggiungere C2 lo sblocca soltanto: servono ancora 10 risposte corrette su 12 per completarlo. I livelli superati restano tali anche quando viene consigliato un livello più facile per ripassare.';

  @override
  String get storageTitle => 'Spazio e cache';

  @override
  String get storageMeasured => 'Salvato su questo dispositivo';

  @override
  String get storageClearable => 'Eliminabile in sicurezza';

  @override
  String get storageClear => 'Svuota cache';

  @override
  String get storageKeep => 'Conservato sul dispositivo';

  @override
  String get storageImages => 'Foto e immagini';

  @override
  String get storageSnapshots => 'Classifica e ultima pratica';

  @override
  String get storageTemporaryAudio => 'Audio temporaneo di pratica';

  @override
  String get storageAiChats => 'Chat IA e registrazioni';

  @override
  String get storageDm => 'Messaggi diretti e registrazioni';

  @override
  String get storagePractice => 'Pratiche salvate e download';

  @override
  String get storageOther => 'Impostazioni e altri file locali';

  @override
  String get storageScope =>
      'Solo i file accessibili dell’app. Non include l’installazione e i modelli linguistici gestiti dal sistema. I file in uso possono rimanere nella cache.';

  @override
  String get storageClearExplanation =>
      'Eliminare i file di cache recuperabili? Immagini e pratiche possono essere scaricate di nuovo. Registrazioni, conversazioni, pratiche salvate, download e impostazioni verranno conservati.';

  @override
  String get storagePrivacy =>
      'Conserviamo i dati sul dispositivo quando possibile. Richieste IA, messaggi, caricamenti e sincronizzazione dei progressi inviano i dati necessari per tali funzioni. Svuotare la cache non elimina l’account o i dati sul server.';

  @override
  String get storageError =>
      'Alcuni dati non possono essere letti o eliminati. Riprova.';

  @override
  String storageManageAi(String action) {
    return 'Per eliminarli, apri il menu della chat IA e scegli “$action”.';
  }

  @override
  String storageManageDm(String action) {
    return 'Per rimuoverli, apri il menu della conversazione e scegli “$action”.';
  }

  @override
  String get storageManagePractice =>
      'Per rimuovere pratiche salvate o download, elimina gli elementi salvati corrispondenti.';

  @override
  String get aiClearAudioTitle => 'Solo audio';

  @override
  String get aiClearAudioBody =>
      'Elimina le tue registrazioni e l’audio IA. Conserva messaggi, trascrizioni e immagini.';

  @override
  String get aiClearAllTitle => 'Tutti i messaggi e gli audio';

  @override
  String get aiClearAllBody =>
      'Elimina messaggi, trascrizioni, registrazioni e allegati di questa chat.';

  @override
  String get aiKeepSummary => 'Conserva l’ultimo riepilogo';

  @override
  String get aiKeepSummaryBody =>
      'Conserva l’ultimo riepilogo salvato come memoria IA. Potrebbe non includere i messaggi recenti.';

  @override
  String get aiNoSummary => 'Nessun riepilogo salvato.';

  @override
  String aiClearFreed(String size) {
    return 'Spazio liberato stimato: $size';
  }

  @override
  String get aiClearNotice =>
      'La chiamata IA in corso terminerà. Vocabolario e promemoria programmati restano invariati.';

  @override
  String get clearAllLabel => 'Elimina tutto';

  @override
  String get aiRemindersClearBody =>
      'Eliminare tutti i promemoria, anche quelli programmati? Quelli in attesa saranno annullati sul server.';

  @override
  String get aiRemindersRetained =>
      'Alcuni promemoria non sono stati rimossi. Le chiamate che stanno già squillando non si possono annullare qui.';

  @override
  String get vocabClearBody =>
      'Eliminare tutte le parole salvate e i progressi, anche quelle nascoste dal filtro? Non si può annullare.';

  @override
  String get vocabReviewHelpTitle => 'Perché ripassare le parole?';

  @override
  String get vocabReviewHelpBody =>
      'I ricordi svaniscono con il tempo. Ripassare le parole a intervalli può aiutarti a ricordarle più a lungo. Si chiama ripetizione dilazionata.';

  @override
  String get leaderboardRollingFootnote =>
      'I periodi terminano all’ultimo aggiornamento. Gli orari sono locali. Le parole offline appaiono dopo la sincronizzazione. Le versioni precedenti possono omettere attività all’inizio e alla fine del periodo perché non registravano orari precisi.';

  @override
  String get leaderboardPeriodFootnote =>
      'I totali uguali condividono la posizione. Le date sono in UTC. Le parole offline appaiono dopo la sincronizzazione.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Aprire una chat diretta con $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Questo messaggio verrà rimosso solo da questo dispositivo. La copia dell’altra persona rimarrà.';

  @override
  String get adminDeletePractice => 'Elimina esercizio';

  @override
  String get adminDeleteDialogue => 'Elimina dialogo';

  @override
  String get adminDeleteContentBody =>
      'Eliminare questo contenuto dal server per tutti? Non è possibile annullare. Le copie già scaricate possono rimanere sui dispositivi.';

  @override
  String get widgetAdd => 'Aggiungi un widget';

  @override
  String get widgetSuggestionTitle => 'Tieni d’occhio i tuoi progressi';

  @override
  String get widgetSuggestionBody =>
      'Vedi il tuo obiettivo giornaliero e la posizione in classifica sulla schermata Home.';

  @override
  String get widgetHowTo => 'Come aggiungere un widget';

  @override
  String get widgetNotNow => 'Non ora';

  @override
  String get widgetHideTitle => 'Nascondere il suggerimento del widget?';

  @override
  String get widgetHideBody =>
      'Troverai ancora le istruzioni nelle Impostazioni.';

  @override
  String get widgetDontShowAgain => 'Non mostrare più';

  @override
  String get widgetSaveFailed => 'Impossibile salvare la scelta. Riprova.';

  @override
  String get widgetSmall => 'Piccolo';

  @override
  String get widgetMedium => 'Medio';

  @override
  String get widgetLarge => 'Grande';

  @override
  String get widgetExtraLarge => 'Molto grande';

  @override
  String get widgetStepHold =>
      'Nella schermata Home, tieni premuta un’area vuota finché le app non iniziano a muoversi.';

  @override
  String get widgetStepEdit =>
      'Scegli Modifica → Aggiungi widget. Nelle versioni precedenti di iOS o iPadOS, tocca il pulsante +.';

  @override
  String get widgetStepSearch =>
      'Cerca Bantera e scegli il widget di pratica quotidiana.';

  @override
  String get widgetStepAdd =>
      'Scorri per scegliere una dimensione, tocca Aggiungi widget e poi Fine.';

  @override
  String get widgetPreviewDescription =>
      'Anteprima del widget reale con progressi di esempio.';

  @override
  String get widgetPreviewRetry => 'Ricarica anteprima';

  @override
  String get widgetLocalNote =>
      'Aggiungi il widget dalla schermata Home. Bantera ne verifica la configurazione al tuo ritorno, senza monitorare quante volte lo guardi.';

  @override
  String leaderboardPeriodScope(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ultimi $days giorni',
      one: 'Ultimo $days giorno',
    );
    return '$_temp0';
  }

  @override
  String get leaderboardNativeLanguage => 'Lingua madre';

  @override
  String get leaderboardLearningLanguage => 'Lingua studiata';

  @override
  String get leaderboardIpCountry => 'Paese IP';

  @override
  String get practiceSpeakCorrectReply => 'Parte 2 · Di’ la risposta corretta';

  @override
  String get practiceFirstAnswerHint =>
      'Di’ la risposta corretta ad alta voce.';

  @override
  String get aiClearSavedDialoguesTitle =>
      'Rimuovere tutti i dialoghi salvati?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Rimuovere tutti i segnalibri? I messaggi e gli audio originali rimarranno nella conversazione.';

  @override
  String get aiUnsaveDialogueBody =>
      'Rimuovere questo segnalibro? Il messaggio e l’audio originali rimarranno nella conversazione.';

  @override
  String get vocabReviewScheduleTitle => 'Il tuo programma di ripasso';

  @override
  String get vocabReviewScheduleBody =>
      'Primo ripasso: 1 giorno dopo il salvataggio.\nPoi attendi 3 → 7 → 14 → 30 giorni tra i ripassi. In seguito, ripassa ogni 30 giorni.';

  @override
  String get vocabReviewDueNote =>
      '«Da ripassare» significa che è arrivata la data prevista, non che hai dimenticato la parola.';

  @override
  String get vocabReviewIllustration =>
      'Illustrazione, non una misura della tua memoria.';

  @override
  String get vocabReviewMemory => 'Memoria';

  @override
  String get vocabReviewTime => 'Tempo';

  @override
  String get vocabReviewWith => 'Con ripassi';

  @override
  String get vocabReviewWithout => 'Senza ripasso';

  @override
  String get vocabReviewGotIt => 'Ho capito';

  @override
  String get aiClearConfirmKeepSummary =>
      'Eliminare definitivamente tutti i messaggi, le trascrizioni, le registrazioni e gli allegati di questa chat? L’ultimo riepilogo verrà conservato. L’operazione non può essere annullata.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Eliminare definitivamente tutti i messaggi, le trascrizioni, le registrazioni, gli allegati e l’ultimo riepilogo di questa chat? L’operazione non può essere annullata.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Eliminare tutte le tue registrazioni e gli audio dell’IA in questa chat? Messaggi, trascrizioni, immagini e riepilogo rimarranno. Gli audio eliminati non possono essere recuperati.';

  @override
  String get aiWaitingForReply => 'In attesa dell’IA…';

  @override
  String get aiCheckingVocabulary => 'Consultazione del tuo vocabolario…';

  @override
  String get rolePlayPause => 'Pausa';

  @override
  String get rolePlayAdjust => 'Modifica i turni';

  @override
  String get rolePlayAdjustHint =>
      'Seleziona ogni riga in cui cambia chi parla.';

  @override
  String get rolePlayTitle => 'Gioco di ruolo';

  @override
  String get rolePlayChooseRole => 'Scegli il tuo ruolo';

  @override
  String get rolePlayChooseRoleDescription =>
      'Leggi le battute lunghe a turno con Bantera, che riproduce le altre battute del dialogo.';

  @override
  String get rolePlayFirstRole => 'Parla per primo';

  @override
  String get rolePlaySecondRole => 'Parla per secondo';

  @override
  String get rolePlaySave => 'Salva questa registrazione sul dispositivo';

  @override
  String get rolePlayHistory => 'Cronologia dei giochi di ruolo';

  @override
  String get rolePlayEmptyHistory =>
      'Non ci sono ancora registrazioni salvate per questa lezione.';

  @override
  String get rolePlaySaving => 'Salvataggio della registrazione…';

  @override
  String get rolePlaySaveError => 'Impossibile salvare la registrazione.';

  @override
  String get rolePlayReview => 'Riascolta la registrazione';

  @override
  String get rolePlayDeleteRecording => 'Eliminare questa registrazione?';

  @override
  String get rolePlayStart => 'Inizia il gioco di ruolo';

  @override
  String get rolePlayYourTurn => 'Tocca a te';

  @override
  String get rolePlayPartnerTurn => 'Tocca a Bantera';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Battuta $cue di $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent% di corrispondenza';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Leggi l’intera battuta con almeno il $percent% di corrispondenza.';
  }

  @override
  String get rolePlaySkip => 'Salta';

  @override
  String get rolePlaySkipped => 'Saltata';

  @override
  String get rolePlayListening => 'Microfono attivo · Parla ora';

  @override
  String get rolePlayGettingReady => 'Preparazione…';

  @override
  String get rolePlayTryAgain => 'Riprova';

  @override
  String get rolePlayRetryLine => 'Ripeti la battuta.';

  @override
  String get rolePlayCongratulations => 'Complimenti!';

  @override
  String get rolePlayComplete => 'Dialogo completato';

  @override
  String get rolePlayPlaybackError => 'Impossibile riprodurre questa battuta.';

  @override
  String get rolePlayRecognitionError =>
      'Impossibile riconoscere la tua voce. Controlla l’accesso al microfono e riprova.';

  @override
  String get rolePlayReplay => 'Gioca di nuovo';

  @override
  String get rolePlayFinish => 'Fine';

  @override
  String get rolePlayHeard => 'Testo riconosciuto';
}
