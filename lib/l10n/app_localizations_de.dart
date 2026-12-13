// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Sprachtraining, Satz für Satz.';

  @override
  String get authContinueWithApple => 'Weiter mit Apple';

  @override
  String get authContinueWithGoogle => 'Weiter mit Google';

  @override
  String get authAppleUnavailable =>
      '„Mit Apple anmelden“ ist auf diesem Gerät nicht verfügbar.';

  @override
  String get authOrSignInEmail => 'oder mit E-Mail anmelden';

  @override
  String get authEmail => 'E-Mail';

  @override
  String get authPassword => 'Passwort';

  @override
  String get authSigningIn => 'Anmelden …';

  @override
  String get authSignIn => 'Anmelden';

  @override
  String get authSignInWithEmail => 'Mit E-Mail anmelden';

  @override
  String get validationEnterEmail => 'Gib deine E-Mail-Adresse ein.';

  @override
  String get validationValidEmail => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get validationEnterPassword => 'Gib dein Passwort ein.';

  @override
  String get onboardingTitle => 'Profil einrichten';

  @override
  String get onboardingSubtitle =>
      'So kann Bantera Training und Chat an dich anpassen.';

  @override
  String get onboardingNameTitle => 'Wie sollen andere dich nennen?';

  @override
  String get onboardingNameSubtitle =>
      'Wir haben den Namen aus deinem Apple-Account übernommen. Du kannst ihn jetzt ändern.';

  @override
  String get onboardingClearName => 'Name löschen';

  @override
  String get onboardingNativeLanguageTitle => 'Was ist deine Muttersprache?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera nutzt sie für Übersetzungen und Sprachgruppen.';

  @override
  String get onboardingLearningLanguageTitle => 'Welche Sprache lernst du?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Davon hängen deine Übungsinhalte und Lerngruppen ab.';

  @override
  String get onboardingAvatarTitle => 'Profilbild hinzufügen';

  @override
  String get onboardingAvatarSubtitle =>
      'Wähle ein Foto oder fahre fort – dann erstellt Bantera eins für dich.';

  @override
  String get onboardingAvatarGenderTitle => 'Profilbild erstellen';

  @override
  String get onboardingAvatarGenderBody =>
      'Wähle, wie Bantera dein Profilbild erstellen soll. Wir speichern diese Auswahl nicht; sie wird nur für dieses Bild verwendet.';

  @override
  String get onboardingAvatarGenderMale => 'Männlich';

  @override
  String get onboardingAvatarGenderFemale => 'Weiblich';

  @override
  String get onboardingChoosePhoto => 'Foto wählen';

  @override
  String get onboardingChangePhoto => 'Foto ändern';

  @override
  String get onboardingUseGeneratedAvatar => 'Stattdessen Avatar erstellen';

  @override
  String get onboardingUseCurrentPhoto => 'Aktuelles Foto verwenden';

  @override
  String get onboardingChooseLanguage => 'Sprache wählen';

  @override
  String get onboardingBack => 'Zurück';

  @override
  String get onboardingFinish => 'Fertig';

  @override
  String get onboardingLoadingProfile => 'Profil wird geladen …';

  @override
  String get onboardingSavingProfile => 'Profil wird gesichert …';

  @override
  String get onboardingLoadFailed =>
      'Etwas ist schiefgelaufen. Bitte versuch es noch einmal.';

  @override
  String get onboardingSearchHint => 'Sprachen suchen …';

  @override
  String get onboardingRetry => 'Erneut versuchen';

  @override
  String get onboardingNoMatching => 'Keine passenden Sprachen.';

  @override
  String get onboardingFailedSave => 'Sichern fehlgeschlagen.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get sectionAppearance => 'Darstellung';

  @override
  String get sectionAccount => 'Account';

  @override
  String get sectionRateAndShare => 'Bewerten & teilen';

  @override
  String get sectionLanguage => 'App-Sprache';

  @override
  String get sectionPermissions => 'Berechtigungen';

  @override
  String get sectionNotifications => 'Mitteilungen';

  @override
  String get languageSectionSubtitle =>
      'Wähle die Sprache der App. „System“ folgt den Einstellungen deines Geräts.';

  @override
  String get themeLabel => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get languageEnglish => 'Englisch';

  @override
  String get languageChineseSimplified => 'Chinesisch (vereinfacht)';

  @override
  String get languageKorean => 'Koreanisch';

  @override
  String get languageJapanese => 'Japanisch';

  @override
  String get signedOutLabel => 'Abgemeldet';

  @override
  String get noActiveSession => 'Keine aktive Bantera-Sitzung';

  @override
  String signedInWith(String provider) {
    return 'Angemeldet mit $provider';
  }

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get more => 'Mehr';

  @override
  String get appPermissionsTitle => 'App-Berechtigungen';

  @override
  String get appPermissionsSubtitle =>
      'Sieh dir an, worauf Bantera auf diesem Gerät zugreift.';

  @override
  String get permissionsIntro =>
      'Bantera nutzt diese Geräteeinstellungen für Aufnahmen, Sprachvergleich und Netzwerkzugriff.';

  @override
  String get permissionsOpenSettings => 'iPhone-Einstellungen öffnen';

  @override
  String get permissionsRefresh => 'Aktualisieren';

  @override
  String get permissionMicrophoneTitle => 'Mikrofon';

  @override
  String get permissionMicrophoneDescription =>
      'Übungsversuche und Sprachnachrichten aufnehmen.';

  @override
  String get permissionSpeechTitle => 'Spracherkennung';

  @override
  String get permissionSpeechDescription =>
      'Übungsaufnahmen und Sprachnachrichten transkribieren.';

  @override
  String get permissionMobileDataTitle => 'Mobile Daten';

  @override
  String get permissionMobileDataDescription =>
      'Bantera nutzen, wenn dieses iPhone nicht mit WLAN verbunden ist.';

  @override
  String get permissionStatusAllowed => 'Erlaubt';

  @override
  String get permissionStatusLimited => 'Eingeschränkt';

  @override
  String get permissionStatusNotAllowed => 'Nicht erlaubt';

  @override
  String get permissionStatusUnknown => 'Unbekannt';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutDialogTitle => 'Abmelden?';

  @override
  String get signOutDialogBody =>
      'Du musst dich erneut anmelden, um deinen Account zu nutzen.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get closeLabel => 'Schließen';

  @override
  String get longerDialogues => 'Lange Dialoge';

  @override
  String get navDiscover => 'Dialoge';

  @override
  String get navCreate => 'Erstellen';

  @override
  String get navProfile => 'Profil';

  @override
  String get navGoal => 'Ziel';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get chatNoChatsYet => 'Noch keine Chats.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Personen mit meiner Muttersprache ausblenden';

  @override
  String get chatOnlineSection => 'Online';

  @override
  String get chatDirectMessagesSection => 'DMs';

  @override
  String chatAudioDuration(String duration) {
    return 'Audio $duration';
  }

  @override
  String get chatEnableNotifications => 'Mitteilungen aktivieren';

  @override
  String get chatMuteNotifications => 'Stummschalten';

  @override
  String get chatBlockUser => 'Nutzer blockieren';

  @override
  String get chatDeleteDm => 'DM löschen';

  @override
  String get chatCall => 'Anrufen';

  @override
  String get chatStartAudioCall => 'Audioanruf';

  @override
  String get chatStartVideoCall => 'Videoanruf';

  @override
  String get chatAudioCalling => 'Audioanruf …';

  @override
  String get chatVideoCalling => 'Videoanruf …';

  @override
  String get chatAudioIncoming => 'Eingehender Audioanruf';

  @override
  String get chatVideoIncoming => 'Eingehender Videoanruf';

  @override
  String get chatCallConnecting => 'Verbinden …';

  @override
  String get chatCallAccept => 'Annehmen';

  @override
  String get chatCallDecline => 'Ablehnen';

  @override
  String get chatCallEnd => 'Beenden';

  @override
  String get chatCallMute => 'Stumm';

  @override
  String get chatCallUnmute => 'Ton an';

  @override
  String get chatCallSpeaker => 'Lautsprecher';

  @override
  String get chatCallCamera => 'Kamera';

  @override
  String get chatCallSwitchCamera => 'Wechseln';

  @override
  String get chatCallIssueTitle => 'Problem beim Anruf';

  @override
  String get chatCallMicrophoneDenied =>
      'Bantera braucht Zugriff auf dein Mikrofon, bevor du einen Anruf starten kannst.';

  @override
  String get chatCallMicrophoneSettings =>
      'Der Mikrofonzugriff ist für Bantera deaktiviert. Öffne die Einstellungen und aktiviere ihn für Anrufe.';

  @override
  String get chatCallCameraDenied =>
      'Bantera braucht Zugriff auf deine Kamera, bevor du einen Videoanruf starten kannst.';

  @override
  String get chatCallCameraSettings =>
      'Der Kamerazugriff ist für Bantera deaktiviert. Öffne die Einstellungen und aktiviere ihn für Videoanrufe.';

  @override
  String get chatCallBusy => 'Diese Person ist gerade in einem anderen Anruf.';

  @override
  String get chatCallUnavailable =>
      'Diese Person ist gerade nicht für einen Anruf erreichbar.';

  @override
  String get chatCallNetworkRestricted =>
      'Über dieses Netzwerk kann der Anruf nicht verbunden werden. Versuch es über WLAN oder ein anderes Netzwerk.';

  @override
  String get chatCallFailed =>
      'Der Anruf konnte nicht gestartet werden. Bitte versuch es noch einmal.';

  @override
  String get chatGroupReady => 'Diese Gruppe ist bereit für Sprachnachrichten.';

  @override
  String get chatHoldToStartDm =>
      'Halten, um aufzunehmen und die DM zu starten.';

  @override
  String get chatNoGroupAudio => 'Noch keine Sprachnachrichten in der Gruppe.';

  @override
  String get chatNoDmAudio => 'Noch keine Sprachnachrichten in dieser DM.';

  @override
  String get chatSendingAudio => 'Audio wird gesendet …';

  @override
  String get chatRecordingReleaseToSend => 'Aufnahme … zum Senden loslassen';

  @override
  String get chatHoldToRecordAudio => 'Zum Aufnehmen halten';

  @override
  String get chatTapOrHoldToRecordAudio => 'Zum Aufnehmen tippen oder halten';

  @override
  String get chatTapToSendAudio => 'Zum Senden tippen';

  @override
  String get chatRecordingStatus => 'Aufnahme …';

  @override
  String get chatGroupLabel => 'Gruppe';

  @override
  String get chatNotificationsEnabledForDm =>
      'Mitteilungen für diese DM aktiviert.';

  @override
  String get chatNotificationsMutedForDm =>
      'Mitteilungen für diese DM stummgeschaltet.';

  @override
  String chatBlockUserTitle(String user) {
    return '$user blockieren?';
  }

  @override
  String get chatBlockUserBody =>
      'Ihr seht euch dann weder in DMs noch in gemeinsamen Gruppennachrichten, bis du die Blockierung aufhebst.';

  @override
  String chatBlockUserSuccess(String user) {
    return '$user wurde blockiert.';
  }

  @override
  String get chatBlockUserFailed =>
      'Nutzer konnte nicht blockiert werden. Bitte versuch es noch einmal.';

  @override
  String get chatDeleteMessage => 'Nachricht löschen';

  @override
  String get chatDeleteMessageTitle => 'Diese Nachricht löschen?';

  @override
  String get chatDeleteMessageBody =>
      'Die Nachricht wird für alle in dieser Unterhaltung entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get chatDeleteMessageSuccess => 'Nachricht gelöscht';

  @override
  String get chatDeleteMessageFailed =>
      'Nachricht konnte nicht gelöscht werden. Bitte versuch es noch einmal.';

  @override
  String get chatDeleteDmTitle => 'Diese DM löschen?';

  @override
  String get chatDeleteDmBody =>
      'Sie wird nur aus deiner Liste entfernt. Eine neue Nachricht kann sie später zurückbringen.';

  @override
  String get chatMicrophoneRequiredTitle => 'Mikrofon erforderlich';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera braucht Zugriff auf dein Mikrofon, um Sprachnachrichten aufzunehmen. Aktiviere ihn in den Einstellungen.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Bantera braucht Zugriff auf dein Mikrofon, um Sprachnachrichten aufzunehmen.';

  @override
  String get chatGroupNotReady => 'Diese Gruppe ist noch nicht bereit.';

  @override
  String get chatMessageAction => 'Nachricht';

  @override
  String get chatRetranscribe => 'Neu transkribieren';

  @override
  String get chatTranscribe => 'Transkribieren';

  @override
  String get chatTranscribingOnDevice =>
      'Wird auf diesem iPhone transkribiert …';

  @override
  String get chatTranscriptionFailed =>
      'Transkription fehlgeschlagen. Versuch es noch einmal.';

  @override
  String get chatTranslate => 'Übersetzen';

  @override
  String get chatRetranslate => 'Neu übersetzen';

  @override
  String get chatTranslating => 'Wird auf diesem iPhone übersetzt …';

  @override
  String get chatTranslationFailed =>
      'Übersetzung fehlgeschlagen. Bitte versuch es noch einmal.';

  @override
  String get chatGroupSettingsTitle => 'Gruppeneinstellungen';

  @override
  String get chatNotifications => 'Mitteilungen';

  @override
  String get chatBlockedUsersMenu => 'Blockierte Nutzer';

  @override
  String get chatBlockedUsersTitle => 'Blockierte Nutzer';

  @override
  String get chatBlockedPeople => 'Blockierte Personen';

  @override
  String get chatNoBlockedUsers => 'Noch keine blockierten Nutzer.';

  @override
  String get chatNoBlockedPeople => 'Noch keine blockierten Personen.';

  @override
  String get chatUnblock => 'Freigeben';

  @override
  String chatUnblockUserTitle(String user) {
    return '$user freigeben?';
  }

  @override
  String get chatUnblockUserBody =>
      'Ihr könnt euch dann wieder in DMs und gemeinsamen Gruppennachrichten sehen.';

  @override
  String get chatUnblockFailed =>
      'Blockierung konnte nicht aufgehoben werden. Bitte versuch es noch einmal.';

  @override
  String get chatNotificationsTitle => 'Chat-Mitteilungen';

  @override
  String get chatNotificationsSubtitle =>
      'Ein Schalter für deinen Account – auf all deinen Geräten.';

  @override
  String get chatDisableAllNotificationsTitle =>
      'Chat-Benachrichtigungen stummschalten?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Dadurch werden Chat-Benachrichtigungen, eingehende Anrufe und KI-Erinnerungen auf allen deinen Geräten deaktiviert. Du kannst sie über dieses Menü oder die Einstellungen wieder aktivieren.';

  @override
  String get chatNotificationsDisabledTitle => 'Mitteilungen deaktiviert';

  @override
  String get chatNotificationsDisabledSettings =>
      'Aktiviere Mitteilungen in den Einstellungen, um Chat-Benachrichtigungen von Bantera zu erhalten.';

  @override
  String get chatNotificationsDisabledBody =>
      'Bantera braucht die Berechtigung für Mitteilungen, bevor Chat-Benachrichtigungen aktiviert werden können.';

  @override
  String get chatNotificationUpdateFailed =>
      'Chat-Mitteilungen konnten nicht aktualisiert werden. Bitte versuch es noch einmal.';

  @override
  String get savedTitle => 'Gemerkte Medien';

  @override
  String get generateWithAiTitle => 'Mit KI erstellen';

  @override
  String get practiceWithVideo => 'Mit einem Video üben';

  @override
  String get practiceLocalVideoTitle => 'Lokales Video üben';

  @override
  String get uploadVideoTitle => 'Video hochladen';

  @override
  String get lessonDetailsTitle => 'Lektionsdetails';

  @override
  String get accountMoreTitle => 'Mehr';

  @override
  String get deleteAccount => 'Account löschen';

  @override
  String get deleteAccountSubtitle =>
      'Account und Serverdaten endgültig entfernen';

  @override
  String get confirmDeletionTitle => 'Löschen bestätigen';

  @override
  String get deleteAccountImmediateBody =>
      'Dein Account wird sofort gelöscht. Um Bantera wieder zu nutzen, musst du einen neuen Account erstellen.';

  @override
  String get deleteAccountConfirm => 'Account löschen';

  @override
  String get couldNotDeleteAccount =>
      'Account konnte nicht gelöscht werden. Bitte versuch es noch einmal.';

  @override
  String get deleteAccountQuestionTitle => 'Account löschen?';

  @override
  String get deleteAccountQuestionBody =>
      'Alle deine persönlichen Informationen und Daten werden endgültig von unseren Servern entfernt und können nicht wiederhergestellt werden.';

  @override
  String get typeDeleteLabel => 'Gib „DELETE“ ein, um fortzufahren';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get confirmLabel => 'Bestätigen';

  @override
  String get deleteLabel => 'Löschen';

  @override
  String get removeFromListLabel => 'Aus Liste entfernen';

  @override
  String get startLabel => 'Starten';

  @override
  String get doneLabel => 'Fertig';

  @override
  String get discoverSearchHint => 'Titel oder Transkript suchen …';

  @override
  String get discoverNoMoreResults => 'Keine weiteren Ergebnisse';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Lege deine Lernsprache fest, um hier Inhalte zu sehen';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Noch keine öffentlichen Inhalte auf $language';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Noch keine öffentlichen Inhalte auf $language für die Stufe $level';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Lege eine Lernsprache fest, um Inhalte zu entdecken';

  @override
  String get mediaStartPractice => 'Üben';

  @override
  String get mediaTranscript => 'Transkript';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count Zeilen)';
  }

  @override
  String get mediaShow => 'Einblenden';

  @override
  String get mediaHide => 'Ausblenden';

  @override
  String get mediaNoTranscriptAvailable => 'Kein Transkript verfügbar.';

  @override
  String get lessonSaveTooltip => 'Merken';

  @override
  String get lessonUnsaveTooltip => 'Nicht mehr merken';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get practiceNoCues => 'Keine Sätze';

  @override
  String get practiceTranslating => 'Übersetzen …';

  @override
  String get practiceShowTranscript => 'Transkript zeigen';

  @override
  String get practiceTranslate => 'Übersetzen';

  @override
  String get practiceHideText => 'Text ausblenden';

  @override
  String get practiceTextLabel => 'Text';

  @override
  String get practiceStop => 'Stopp';

  @override
  String get practicePlayAll => 'Shadowing';

  @override
  String get practiceCompare => 'Vergleichen';

  @override
  String get practiceRecord => 'Aufnehmen';

  @override
  String get practiceStopRecording => 'Stopp';

  @override
  String get practiceRecords => 'Aufnahmen';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Versuche werden nur auf diesem Gerät gespeichert und nicht hochgeladen.';

  @override
  String get practiceRecordsEmpty =>
      'Noch keine gespeicherten Versuche für diesen Satz.';

  @override
  String get practiceRecordingProcessError =>
      'Beim Verarbeiten deiner Aufnahme ist etwas schiefgelaufen.';

  @override
  String get practiceStartOver => 'Neu starten';

  @override
  String get practiceTranscriptHidden => 'Transkript ausgeblendet';

  @override
  String get practiceListenCarefully => 'Hör genau hin …';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Für diesen Satz ist gerade keine Übersetzung verfügbar.';

  @override
  String get practiceChooseTranslationLanguageTitle =>
      'Übersetzungssprache wählen';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera übersetzt deine Hörübungen in diese Sprache und speichert sie in deinem Profil für künftige Sitzungen.';

  @override
  String get practiceChangeTranslationLanguageTitle =>
      'Übersetzungssprache ändern';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Wähle die Sprache, in die Bantera übersetzen soll. Deine Auswahl wird in deinem Profil gespeichert.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Übersetzungssprache bestätigen';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera speichert diese Sprache in deinem Profil und nutzt sie künftig als Standard-Übersetzungssprache für Hörübungen.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera konnte deine Übersetzungssprache nicht speichern.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera konnte keine Übersetzungssprachen für dieses Transkript finden.';

  @override
  String get practicePlayAllTitle => 'Shadowing';

  @override
  String get practicePlayAllDescription =>
      'Pause zwischen den Sätzen fürs Shadowing:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 s';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 s';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 Satz + 1 s';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 Satz + 2 s';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Wiederholungen pro Satz';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Sprachen suchen';

  @override
  String get practiceTranslationInstalled => 'Installiert';

  @override
  String get practiceTranslationDownload => 'Laden';

  @override
  String get practiceStartOverTitle => 'Neu starten?';

  @override
  String get practiceStartOverBody => 'Zurück zum ersten Satz?';

  @override
  String get practiceNextFromLastTitle => 'Zum ersten Satz?';

  @override
  String get practiceNextFromLastBody =>
      'Du bist beim letzten Satz. Zurück zum ersten?';

  @override
  String get practiceGoToFirstCue => 'Zum ersten Satz';

  @override
  String get practiceVideoOpenError =>
      'Das ausgewählte Video konnte nicht zum Üben geöffnet werden.';

  @override
  String get practiceAudioLoading => 'Audio wird geladen …';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Audio wird geladen … $percent %';
  }

  @override
  String get practiceAudioError =>
      'Audio konnte nicht geladen werden. Bitte versuch es noch einmal.';

  @override
  String get compareRecordYourVersion => 'Nimm deine Version auf';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Transkriptionssprache: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'iPhone-Einstellungen öffnen';

  @override
  String get comparePauseAttempt => 'Versuch pausieren';

  @override
  String get comparePlayAttempt => 'Versuch abspielen';

  @override
  String get compareYourTranscribedAttempt => 'Dein transkribierter Versuch';

  @override
  String get compareHighlightHint =>
      'Wörter, die Bantera anders erkannt hat, sind markiert.';

  @override
  String get compareUncertainHint =>
      'Gepunktete Wörter wurden erkannt, aber Bantera war unsicher – prüf deine Aussprache.';

  @override
  String get compareTryAgain => 'Nochmal';

  @override
  String get compareDone => 'Fertig';

  @override
  String get compareStatusTranscribing =>
      'Dein Versuch wird auf dem iPhone transkribiert …';

  @override
  String get compareStatusRecording => 'Aufnahme … Tippe erneut zum Stoppen.';

  @override
  String get compareStatusSavedAttempt =>
      'Ein gespeicherter Versuch für diesen Satz wird angezeigt. Du kannst ihn abspielen oder es erneut versuchen.';

  @override
  String get compareStatusReplayOrRetry =>
      'Du kannst diesen Versuch abspielen oder den Satz erneut üben.';

  @override
  String get compareStatusTapToRecord =>
      'Tippe, um deine Version dieses Satzes aufzunehmen.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera konnte die Aufnahme gerade nicht starten.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera konnte nicht auf die Aufnahme zugreifen.';

  @override
  String get compareNoTranscriptGenerated =>
      'Für diesen Versuch konnte kein Transkript erstellt werden. Versuch es noch einmal näher am Mikrofon.';

  @override
  String get compareRecentAttempts => 'Letzte Versuche';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera speichert deine Versuche auf diesem iPhone, damit du deinen Fortschritt beim selben Satz verfolgen kannst.';

  @override
  String compareMatchedCount(int count) {
    return '$count richtig';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count abweichend';
  }

  @override
  String compareMissingCount(int count) {
    return '$count fehlend';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count unklar';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Der Mikrofonzugriff ist für Bantera deaktiviert. Öffne „iPhone-Einstellungen“ > „Bantera“ > „Mikrofon“ und aktiviere ihn, um deine eigene Version aufzunehmen.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'Dieses iPhone schränkt den Mikrofonzugriff für Bantera derzeit ein. Prüfe Bildschirmzeit, Geräteverwaltung oder Systemeinstellungen, um ihn zu aktivieren.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Um deine eigene Version aufzunehmen, braucht Bantera Zugriff auf das Mikrofon. Falls du die Anfrage abgelehnt hast, öffne „iPhone-Einstellungen“ > „Bantera“ > „Mikrofon“ und aktiviere ihn.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Die Spracherkennung ist für Bantera deaktiviert. Öffne „iPhone-Einstellungen“ > „Bantera“ > „Spracherkennung“ und aktiviere sie, um deine Aufnahme zu vergleichen.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'Dieses iPhone schränkt die Spracherkennung für Bantera derzeit ein. Prüfe Bildschirmzeit, Geräteverwaltung oder Systemeinstellungen, um sie zu aktivieren.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Die Spracherkennung ist auf diesem iPhone gerade nicht verfügbar.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Die Spracherkennung ist für diese Übungssprache auf diesem iPhone nicht verfügbar.';

  @override
  String get comparePlayAttemptTooltip => 'Versuch abspielen';

  @override
  String get comparePauseAttemptTooltip => 'Versuch pausieren';

  @override
  String get createWhatToday => 'Was möchtest du heute machen?';

  @override
  String get createPracticeVideo => 'Video üben';

  @override
  String get createYourMedia => 'Deine Medien';

  @override
  String get createTryAgain => 'Erneut versuchen';

  @override
  String get createUploadedVideosEmptyHint =>
      'Deine hochgeladenen Videos erscheinen hier – so kannst du sie wieder öffnen und Satz für Satz üben.';

  @override
  String get createUploadingTips => 'Tipps zum Hochladen';

  @override
  String get createUploadingTipsBody =>
      'Halte dein Audio unter 3 Minuten, dann bleibst du am besten dran. Klare Untertitel werden automatisch erstellt!';

  @override
  String get createOnThisIphone => 'Auf diesem iPhone';

  @override
  String get createLocalVideosEmptyHint =>
      'Videos, die du lokal übst, werden auf diesem iPhone gespeichert, damit du sie später ohne erneute Transkription öffnen kannst.';

  @override
  String get createOnDeviceBadge => 'Auf dem Gerät';

  @override
  String get createSignInToLoadVideos =>
      'Melde dich erneut an, um deine hochgeladenen Videos zu laden.';

  @override
  String createVideoMetaCues(int count) {
    return '$count Sätze';
  }

  @override
  String get createPublicBadge => 'Öffentlich';

  @override
  String get createPrivateBadge => 'Privat';

  @override
  String get createAiBadge => 'KI';

  @override
  String get createDeleteSavedVideoTitle => 'Gespeichertes Video löschen?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera entfernt „$title“ von diesem iPhone und löscht die gespeicherten Transkript-Sätze.';
  }

  @override
  String get createDeleteMediaTitle => 'Medium löschen?';

  @override
  String createDeleteMediaBody(String title) {
    return '„$title“ und das zugehörige Transkript werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get removeFromListTitle => 'Aus Liste entfernen?';

  @override
  String get removeFromListBody =>
      'Der Eintrag wird aus der Liste entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get editProfileChangeImage => 'Profilbild ändern';

  @override
  String get editProfileUploading => 'Wird hochgeladen …';

  @override
  String get editProfileNameLabel => 'Name';

  @override
  String get editProfileNameHint => 'Wie soll Bantera deinen Namen anzeigen?';

  @override
  String get editProfileSaveNameButton => 'Name sichern';

  @override
  String get editProfileSaving => 'Wird gesichert …';

  @override
  String get editProfileLanguagesSection => 'Sprachen';

  @override
  String get editProfileMyNativeLanguage => 'Meine Muttersprache';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Deine Mutter- oder Erstsprache';

  @override
  String get editProfileLearningLanguage => 'Lernsprache';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'Die Sprache, die du üben möchtest';

  @override
  String get editProfileImageUpdated => 'Profilbild aktualisiert.';

  @override
  String get editProfileNameUpdated => 'Name aktualisiert.';

  @override
  String get editProfileEnterName => 'Gib einen Namen ein.';

  @override
  String get editProfileNameMaxLength => 'Verwende höchstens 80 Zeichen.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Sprachliste konnte nicht geladen werden.';

  @override
  String get languagePickerNone => 'Keine';

  @override
  String get languagePickerClearSelection => 'Auswahl löschen';

  @override
  String get languagePickerNoMatchingLanguages => 'Keine Sprachen gefunden.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages Sprachen · $accents Akzente';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Muttersprache entfernt.';

  @override
  String get editProfileLearningLanguageCleared => 'Lernsprache entfernt.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Muttersprache auf $language gesetzt.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Lernsprache auf $language gesetzt.';
  }

  @override
  String get profileLanguageSettings => 'Spracheinstellungen';

  @override
  String get profileLearningLabel => 'Lernt';

  @override
  String get profileNotSet => 'Nicht festgelegt';

  @override
  String get uploadedDetailYourAudio => 'Dein Audio';

  @override
  String get uploadedDetailYourVideo => 'Dein Video';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Audio löschen?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Das Audio und das zugehörige Transkript werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Video löschen?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Das Video und das zugehörige Transkript werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get uploadedDetailAiGenerated => 'KI-generiert';

  @override
  String get uploadedDetailFileSize => 'Dateigröße';

  @override
  String get uploadedDetailResolution => 'Auflösung';

  @override
  String get uploadedDetailResolutionUnknown => 'Unbekannt';

  @override
  String get uploadedDetailTranscribing => 'Wird transkribiert …';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'Noch keine Transkript-Sätze verfügbar.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Dein hochgeladener Übungsclip mit $count Transkript-Sätzen.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Transkription fehlgeschlagen. Geschätzte Sätze werden verwendet.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'Die Transkription hat keine Sätze ergeben.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Dein Upload';

  @override
  String get aiGenLeaveTitle => 'Seite verlassen?';

  @override
  String get aiGenLeaveBody =>
      'Das Audio wird noch erstellt. Wenn du die Seite jetzt verlässt, wird der Vorgang abgebrochen.';

  @override
  String get aiGenStay => 'Bleiben';

  @override
  String get aiGenLeave => 'Verlassen';

  @override
  String get aiGenLoadingTitle => 'Dein Audio wird erstellt …';

  @override
  String get aiGenLoadingSubtitle => 'Das kann bis zu einer Minute dauern.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Sprachmodell auf dem Gerät vorbereiten';

  @override
  String get aiGenStepWritingDialogue => 'Dialog schreiben';

  @override
  String get aiGenStepGeneratingAudio => 'Audio erstellen';

  @override
  String get aiGenStepAligningAudio => 'Audio abgleichen';

  @override
  String get aiGenStepTranscribing => 'Transkribieren';

  @override
  String get aiGenStepCorrectingTranscript => 'Transkript korrigieren';

  @override
  String get aiGenLanguageSection => 'Sprache';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Lege deine Lernsprache fest, um Audio zu erstellen';

  @override
  String get aiGenLoadingLanguage => 'Sprache wird geladen …';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'Die Sprache „$language“ wird für die Erstellung nicht unterstützt.';
  }

  @override
  String get aiGenScenarioSection => 'Szenario';

  @override
  String get aiGenScenarioOptionalHint =>
      'Optional – ohne Auswahl gibt es ein zufälliges Szenario.';

  @override
  String get aiGenCustomScenarioHint => 'Beschreib dein Szenario …';

  @override
  String get aiGenDurationSection => 'Dauer';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get aiGenGenerateButton => 'Erstellen';

  @override
  String get aiGenOwnershipNotice =>
      'Audio, das du hier erstellst, wird zu Bantera-Community-Inhalten – öffentlich geteilt als Übungsmaterial für alle Lernenden.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Dieses Audio als Bantera-Community-Inhalt teilen';

  @override
  String get aiGenOwnershipConfirmTitle => 'Als Community-Inhalt teilen?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Abbrechen';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Erstellen';

  @override
  String get aiGenFooterNotice =>
      'Die KI schreibt einen Dialog für zwei Sprecher und vertont ihn. Das Ergebnis wird als öffentliches Übungsaudio gespeichert.';

  @override
  String get aiScenarioCoffeeShop => 'Im Café';

  @override
  String get aiScenarioLatestNews => 'Aktuelle Nachrichten';

  @override
  String get aiScenarioAirportReunion => 'Wiedersehen am Flughafen';

  @override
  String get aiScenarioGroceryStore => 'Im Supermarkt';

  @override
  String get aiScenarioDoctorVisit => 'Beim Arzt';

  @override
  String get aiScenarioJobInterview => 'Vorstellungsgespräch';

  @override
  String get aiScenarioNewNeighbour => 'Neue Nachbarn';

  @override
  String get aiScenarioTechSupport => 'Technischer Support';

  @override
  String get aiScenarioBirthdaySurprise => 'Geburtstagsüberraschung';

  @override
  String get aiScenarioGymTips => 'Tipps im Fitnessstudio';

  @override
  String get aiScenarioWeatherSmalltalk => 'Smalltalk übers Wetter';

  @override
  String get aiScenarioRestaurantOrder => 'Im Restaurant bestellen';

  @override
  String get aiScenarioBookRecommendation => 'Buchempfehlung';

  @override
  String get aiScenarioBusDelay => 'Bus hat Verspätung';

  @override
  String get aiScenarioMovieDebate => 'Filmdiskussion';

  @override
  String get aiScenarioCustom => 'Eigenes …';

  @override
  String get errorNetworkUnreachable =>
      'Keine Verbindung zu Bantera. Prüfe deine Internetverbindung.';

  @override
  String get errorNetworkCellularBlocked =>
      'Mobile Daten sind für Bantera deaktiviert. Öffne in den Einstellungen „Bantera“ und aktiviere „Mobile Daten“ oder verbinde dich mit einem WLAN.';

  @override
  String get errorTlsConnection =>
      'Es konnte keine sichere Verbindung hergestellt werden.';

  @override
  String get settingsRateAppPrompt =>
      'Gefällt dir Bantera? Eine kurze Bewertung im App Store bedeutet uns viel.';

  @override
  String get settingsRateAppButton => 'Im App Store bewerten';

  @override
  String get settingsSharePrompt =>
      'Kennst du jemanden, der eine Sprache lernt? Teile Bantera mit ihm oder ihr.';

  @override
  String get settingsShareButton => 'Bantera teilen';

  @override
  String get settingsContactButton => 'Kontakt';

  @override
  String get localVideoDescription =>
      'Wähle ein Video aus „Fotos“ und die gesprochene Sprache. Das iPhone transkribiert es dann im Hintergrund, bevor du Satz für Satz übst.';

  @override
  String get localVideoStep1Title => '1. Video wählen';

  @override
  String get localVideoChooseFromPhotos => 'Aus „Fotos“ wählen';

  @override
  String get localVideoChooseDifferent => 'Anderes Video wählen';

  @override
  String get localVideoSelectedFileLabel => 'Ausgewählte Datei';

  @override
  String get localVideoSizeLabel => 'Größe';

  @override
  String get localVideoDurationLabel => 'Dauer';

  @override
  String get localVideoLongVideoWarning =>
      'Dieses Video ist länger als 3 Minuten. Bantera braucht daher eventuell länger, um Transkript und Übersetzung vorzubereiten.';

  @override
  String get localVideoStep2Title => '2. Transkriptionssprache';

  @override
  String get localVideoChooseLanguagePlaceholder =>
      'Gesprochene Sprache wählen';

  @override
  String get localVideoLanguageHint =>
      'Bantera merkt sich deine letzte Sprachauswahl und blendet das Transkript beim Üben standardmäßig aus.';

  @override
  String get localVideoStep3Title => '3. Üben';

  @override
  String get localVideoPreparing => 'Wird vorbereitet …';

  @override
  String get localVideoPracticeHint =>
      'Bantera transkribiert zuerst auf dem Gerät und öffnet dann die Hörübung Satz für Satz – ohne etwas hochzuladen.';

  @override
  String get localVideoStatusLongVideo =>
      'Das ist ein längeres Video. Bantera braucht eventuell etwas mehr Zeit, um es zu transkribieren und vorzubereiten.';

  @override
  String get localVideoStatusTranscribing =>
      'Wird auf dem Gerät transkribiert und Übungssätze werden vorbereitet …';

  @override
  String get localVideoStatusSaving =>
      'Video wird in deiner Übungsbibliothek auf dem Gerät gespeichert …';

  @override
  String get localVideoStatusTranslationLong =>
      'Transkription abgeschlossen. Bantera bereitet auch die Übersetzung in deine gespeicherte Sprache vor – bei diesem längeren Video kann das etwas dauern.';

  @override
  String get localVideoStatusTranslation =>
      'Transkription abgeschlossen. Übersetzung in deine gespeicherte Sprache wird vorbereitet …';

  @override
  String get localVideoPickerTitle => 'Audiosprache wählen';

  @override
  String get savedCuesTitle => 'Gemerkte Sätze';

  @override
  String get savedCuesEmpty =>
      'Noch keine gemerkten Sätze. Tippe beim Üben auf das Lesezeichen, um dir einen Satz zu merken.';

  @override
  String get savedCuesDeleteTooltip => 'Gemerkten Satz entfernen';

  @override
  String get savedCuesDeleteConfirmTitle => 'Diesen Satz entfernen?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Dieser Satz wird aus deiner Merkliste entfernt.';

  @override
  String get savedCuesDeleteAllTooltip => 'Alle gemerkten Sätze löschen';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'Alle gemerkten Sätze löschen?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Alle gemerkten Sätze werden endgültig entfernt.';

  @override
  String get updateAlertTitle => 'Update verfügbar';

  @override
  String get updateAlertMessage =>
      'Eine neue Version von Bantera ist verfügbar. Aktualisiere jetzt, um die neuesten Funktionen und Verbesserungen zu erhalten.';

  @override
  String get updateCurrentVersionLabel => 'Aktuelle Version';

  @override
  String get updateAppStoreVersionLabel => 'Version im App Store';

  @override
  String get updateAlertUpdate => 'Aktualisieren';

  @override
  String get updateAlertLater => 'Später';

  @override
  String get checkForUpdateButton => 'Nach Updates suchen';

  @override
  String get upToDateAlertTitle => 'Auf dem neuesten Stand';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version ist die neueste Version.';
  }

  @override
  String get sectionSupport => 'Support';

  @override
  String get permissionActionAllow => 'Erlauben';

  @override
  String get audioLevelBeginner => 'Anfänger';

  @override
  String get audioLevelIntermediate => 'Mittelstufe';

  @override
  String get audioLevelAdvanced => 'Fortgeschritten';

  @override
  String get audioLevelAll => 'Alle Niveaus';

  @override
  String get audioLevelSelect => 'Niveau auswählen';

  @override
  String get audioLevelSection => 'Niveau';

  @override
  String get audioLevelRequired =>
      'Wähle ein Niveau aus, bevor du Audio generierst.';

  @override
  String get wordActivityTitle => 'Meine Erfolge';

  @override
  String get wordActivityToday => 'Heute';

  @override
  String get wordActivityThisWeek => 'Diese Woche';

  @override
  String get wordActivityTotal => 'Gesamt';

  @override
  String get wordActivityListened => 'Gehörte Wörter';

  @override
  String get wordActivitySpoken => 'Gesprochene Wörter';

  @override
  String get wordActivityHint =>
      'Aus Transkripten geschätzt. Wiederholungen werden erneut gezählt.';

  @override
  String get dailyGoalTitle => 'Tagesziel';

  @override
  String get dailyGoalSet => 'Tagesziel festlegen';

  @override
  String get dailyGoalEdit => 'Ziel bearbeiten';

  @override
  String get dailyGoalChoose => 'Wähle dein Tagesziel';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes Min. pro Tag';
  }

  @override
  String get dailyGoalHourPreset => '1 Std. / Tag';

  @override
  String get dailyGoalCustom => 'Individuell';

  @override
  String get dailyGoalListeningTarget => 'Gehörte Wörter pro Tag';

  @override
  String get dailyGoalSpeakingTarget => 'Gesprochene Wörter pro Tag';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Etwa $minutes Min.';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Insgesamt etwa $minutes Min.';
  }

  @override
  String get dailyGoalTimeHint =>
      'Geschätzt mit 120 gehörten und 60 gesprochenen Wörtern pro Minute. Pausen und dein Tempo können mehr Zeit erfordern. Ziele werden für dein Konto auf diesem Gerät gespeichert.';

  @override
  String get dailyGoalValidation =>
      'Gib eine ganze Zahl von 0 bis 100.000 ein. 0 bedeutet kein Ziel.';

  @override
  String get dailyGoalRemove => 'Ziel entfernen';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Tagesziel und Erinnerungen entfernen? Deine Wortzahlen bleiben gespeichert.';

  @override
  String get dailyGoalReached => 'Heutige Ziele erreicht';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target Wörter';
  }

  @override
  String get dailyGoalSaveFailed =>
      'Ziel konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get wordActivityShare => 'Teilen';

  @override
  String get wordActivityPreview => 'Vorschau';

  @override
  String wordActivityShareHeading(String language) {
    return 'Sprich los.\nLaut und frei.';
  }

  @override
  String get wordActivitySavePhotos => 'In Fotos speichern';

  @override
  String get wordActivitySaved => 'In Fotos gespeichert';

  @override
  String get wordActivitySaveFailed =>
      'Bild konnte nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get wordActivityShareFailed =>
      'Bild konnte nicht geteilt werden. Bitte erneut versuchen.';

  @override
  String get wordActivityPhotoPermission =>
      'Erlaube Bantera in den Einstellungen, Fotos hinzuzufügen, und versuche es erneut.';

  @override
  String get wordActivityScanToJoin => 'Scannen und mitüben';

  @override
  String get dailyGoalNoRequirement => 'Kein Ziel erforderlich';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Ich lerne $language';
  }

  @override
  String get wordActivityLegacyLabel => 'Frühere Aktivität (Sprache unbekannt)';

  @override
  String get saveLabel => 'Speichern';

  @override
  String get wordActivityShareToNativeGroup => 'In Muttersprachengruppe teilen';

  @override
  String get wordActivitySentToGroup => 'In der Gruppe geteilt';

  @override
  String get dailyGoalNotificationLabel => 'Erinnerung an das Tagesziel';

  @override
  String get dailyGoalNotificationHint =>
      'Erinnern, wenn meine Tagesziele noch offen sind. Verwendet meine Zeitzone.';

  @override
  String get dailyGoalReminderTitle => 'Heute noch etwas üben';

  @override
  String get dailyGoalReminderBody =>
      'Deine Tagesziele sind noch offen. Übe weiter Hören und Sprechen.';

  @override
  String get dailyGoalNotificationTime => 'Erinnerungszeit';

  @override
  String get dailyGoalRepeatLabel => 'Wiederholen';

  @override
  String get dailyGoalRepeatNever => 'Nie';

  @override
  String get dailyGoalRepeatEveryDay => 'Täglich';

  @override
  String get dailyGoalRepeatWeekdays => 'Werktags';

  @override
  String get dailyGoalRepeatWeekends => 'Wochenende';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Eine Erinnerung zur nächsten gewählten Uhrzeit, ohne Wiederholung.';

  @override
  String get discoverAllAccents => 'Alle Akzente';

  @override
  String get wordActivityShareToday => 'Heute geübt';

  @override
  String get wordActivityShareSpokenToday => 'Heute gesprochen';

  @override
  String wordActivityShareWordUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wörter',
      one: 'Wort',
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
      other: 'Auch $countString Wörter gehört',
      one: 'Auch $countString Wort gehört',
    );
    return '$_temp0';
  }

  @override
  String get wordActivityShareEncouragement => 'Jedes gesprochene Wort zählt.';

  @override
  String get wordActivityShareInvitation => 'Zusammen üben. Frei sprechen.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute $progress Wörter gehört',
      one: 'Heute $progress Wort gehört',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diese Woche $progress Wörter gehört',
      one: 'Diese Woche $progress Wort gehört',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Insgesamt $progress Wörter gehört',
      one: 'Insgesamt $progress Wort gehört',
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
      other: 'Heute $progress Wörter gesprochen',
      one: 'Heute $progress Wort gesprochen',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diese Woche $progress Wörter gesprochen',
      one: 'Diese Woche $progress Wort gesprochen',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Insgesamt $progress Wörter gesprochen',
      one: 'Insgesamt $progress Wort gesprochen',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String get wordActivityListening => 'Hören';

  @override
  String get wordActivitySpeaking => 'Sprechen';

  @override
  String get wordActivityTrend => 'Übungsverlauf';

  @override
  String get wordActivitySevenDays => '7 Tage';

  @override
  String get wordActivityThirtyDays => '30 Tage';

  @override
  String get wordActivityWords => 'Wörter';

  @override
  String get wordActivityTrendEmpty =>
      'Für diesen Zeitraum gibt es noch keine Übungen.';

  @override
  String get wordActivityAllTime => 'Gesamt';

  @override
  String get profileLibraryTitle => 'Deine Übungsbibliothek';

  @override
  String get practiceHistoryTitle => 'Übungsverlauf';

  @override
  String get practiceHistorySubtitle => 'Fortschritt ansehen und weiterüben';

  @override
  String get profileSavedMediaSubtitle =>
      'Deine gespeicherten Audios und Videos';

  @override
  String get profileSavedCuesSubtitle => 'Gespeicherte Sätze wiederholen';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$completed/$total Abschnitte gehört';
  }

  @override
  String get practiceHistoryEmpty => 'Deine nächste Übung beginnt hier';

  @override
  String get practiceHistoryDeviceNote =>
      'Übe eine Lektion, um hier deinen Fortschritt zu sehen. Der Verlauf wird auf diesem Gerät gespeichert.';

  @override
  String get practiceHistoryRemoveBody =>
      'Diese Lektion aus dem Verlauf entfernen und Fortschritt sowie Wiedergabeposition zurücksetzen? Gespeicherte Medien, Sätze und Wortzahlen bleiben erhalten.';

  @override
  String get practiceHistoryUnavailable =>
      'Dieses Medium ist nicht mehr auf diesem Gerät. Du kannst es aus dem Verlauf entfernen.';

  @override
  String get aiSavedDialogues => 'Gespeicherte Dialoge';

  @override
  String get aiSaveDialogue => 'Dialog speichern';

  @override
  String get aiSaveDialogueConfirmTitle => 'Diesen Dialog speichern?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Du kannst über „Gespeicherte Dialoge“ zu dieser Nachricht zurückkehren.';

  @override
  String get aiUnsaveDialogue => 'Dialog nicht mehr speichern';

  @override
  String get aiSavedDialoguesEmpty => 'Noch keine gespeicherten Dialoge';

  @override
  String get aiDialogueYou => 'Du';

  @override
  String get aiClearHistory => 'Chat löschen';

  @override
  String get aiClearHistoryBody =>
      'KI-Nachrichten, Audio und Gesprächserinnerungen auf diesem Gerät löschen? Das Gespräch wird beendet. Lernmaterial, Profil und Rückruftermine bleiben erhalten.';

  @override
  String get aiLocalHistory =>
      'Empfangene KI-Chats bleiben auf diesem Gerät. Relevanter Kontext wird für Antworten an die KI gesendet. Erinnerungszeiten und Notizen liegen auf dem Server. Erinnerungs-Audio wird bis zum Empfang oder Abbruch, höchstens sieben Tage, zwischengespeichert.';

  @override
  String get aiSayingGoodbye => 'Verabschiedung';

  @override
  String get aiSend => 'Senden';

  @override
  String get aiPlayAudio => 'Audio abspielen';

  @override
  String get aiWelcome =>
      'Dein Sprachlernpartner. Sende eine Sprachnachricht oder starte ein neunminütiges Audiogespräch.';

  @override
  String get aiChatSubtitle => 'Sprachnachrichten und Audioanrufe';

  @override
  String get aiRecordVoiceMessage => 'Sprachnachricht aufnehmen';

  @override
  String get aiPrivacyNotice => 'Datenschutzhinweis';

  @override
  String get aiUsageTitle => 'So funktioniert’s';

  @override
  String get aiUsageBody =>
      'Halte die Sprachtaste gedrückt und lasse sie zum Senden los, oder tippe zum Aufnehmen auf das Mikrofon. Nach 3 Minuten wird automatisch gesendet. Übe mit Bantera AI Sprechen und Hörverstehen in deiner Lernsprache und deinem gewählten Akzent.\n\nTippe auf das Telefon für ein 9-minütiges Audiogespräch. Die KI begrüßt dich zuerst. Tippe bei Bedarf bei einer Nachricht auf Übersetzen.\n\nSage „Ruf mich in 10 Minuten an und erinnere mich daran, Englisch zu üben“, oder nenne eine Uhrzeit. Gib auch den Anlass an. Ohne Anlass fragt die KI vor der Planung nach.\n\nAktiviere Anrufmitteilungen auf deinem iPhone und bleibe mit dem Internet verbunden. Nimm den Anruf an, um die Erinnerung zu hören. Der Anruf kann sich verzögern.\n\nBitte um eine Erinnerung in zehn Minuten, um eine Sprachnachricht zu erhalten. Sage ausdrücklich „Ruf mich an“, wenn du einen Anruf möchtest. Zeiten gelten für deine aktuelle Zeitzone. Erinnerungen bleiben sieben Tage sichtbar.\n\nEmpfangene KI-Chats bleiben auf diesem Gerät. Relevanter Kontext wird für Antworten an die KI gesendet. Erinnerungszeiten und Notizen liegen auf dem Server. Erinnerungs-Audio wird bis zum Empfang oder Abbruch, höchstens sieben Tage, zwischengespeichert.';

  @override
  String get aiCallConfirmTitle => 'Audiogespräch starten?';

  @override
  String get aiCallConfirmBody =>
      'Sprich bis zu 9 Minuten mit Bantera AI. Die KI begrüßt dich zuerst.';

  @override
  String get aiCallConfirmStart => 'Anruf starten';

  @override
  String get aiReplying => 'Bantera AI antwortet…';

  @override
  String get aiRemindersTitle => 'Erinnerungen';

  @override
  String get aiReminderMessage => 'Sprachnachricht';

  @override
  String get aiReminderCall => 'Audioanruf';

  @override
  String get aiReminderEmpty => 'Noch keine Erinnerungen';

  @override
  String get aiReminderCancelTitle => 'Diese Erinnerung abbrechen?';

  @override
  String get aiReminderPending => 'Geplant';

  @override
  String get aiReminderPreparing => 'In Bearbeitung';

  @override
  String get aiReminderReady => 'Bereit';

  @override
  String get aiReminderDelivered => 'Zugestellt';

  @override
  String get aiReminderCancelled => 'Abgebrochen';

  @override
  String get aiReminderMissedCall => 'Verpasster Anruf';

  @override
  String get aiReminderNoAnswerRecorded => 'Keine Annahme verzeichnet';

  @override
  String get aiReminderFailed => 'Nicht zugestellt';

  @override
  String get aiReminderScheduleHelp =>
      'Bitte um eine Erinnerung in zehn Minuten, um eine Sprachnachricht zu erhalten. Sage ausdrücklich „Ruf mich an“, wenn du einen Anruf möchtest. Zeiten gelten für deine aktuelle Zeitzone. Erinnerungen bleiben sieben Tage sichtbar.';

  @override
  String get aiReplyInterrupted => 'Antwort unterbrochen.';

  @override
  String get aiWebSearching => 'Websuche läuft…';

  @override
  String get aiWebUnavailable => 'Suche nicht verfügbar';

  @override
  String get aiWebSources => 'Quellen';

  @override
  String get aiWebSearchHelp =>
      'Bitte Bantera AI um eine Websuche. Dieses Gerät sendet die Suchanfrage an DuckDuckGo und Auszüge der Ergebnisse an die KI. Tippe auf eine Quelle, um sie zu öffnen. Die Suche kann zeitweise nicht verfügbar sein.';

  @override
  String get aiImages => 'Bilder';

  @override
  String get aiImagesSearching => 'Bilder werden gesucht…';

  @override
  String get aiImagesUnavailable =>
      'Bilder nicht verfügbar. Versuche es später erneut.';

  @override
  String get aiImageShare => 'Bild speichern oder teilen';

  @override
  String get aiImagesHelp =>
      'Die Bildsuche läuft auf diesem Gerät. Du kannst auch bis zu 4 Bilder aus Kamera, Fotos oder Dateien an eine Sprachnachricht anhängen. Anhänge und Sprache werden über Bantera zur Verarbeitung an die KI gesendet; Bantera speichert diese Bilder nicht auf seinen Servern. Kopien bleiben im Chatverlauf auf diesem Gerät. Tippe auf ein Bild zum Vergrößern. Webbilder enthalten Quellenlinks für Nutzungsrechte.';

  @override
  String get aiImagesRights => 'Nutzungsrechte bei der Quelle prüfen';

  @override
  String get vocabTitle => 'Wortschatz';

  @override
  String get vocabAdd => 'Wort hinzufügen';

  @override
  String get vocabEdit => 'Wort bearbeiten';

  @override
  String get vocabRemove => 'Dieses Wort entfernen?';

  @override
  String get vocabWord => 'Wort oder Ausdruck';

  @override
  String get vocabMeaning => 'Kurze Bedeutung';

  @override
  String get vocabExample => 'Beispiel (optional)';

  @override
  String get vocabRequired => 'Bitte dieses Feld ausfüllen.';

  @override
  String get vocabSaved => 'gespeicherte Wörter';

  @override
  String get vocabDue => 'Zum Wiederholen';

  @override
  String get vocabAll => 'Alle Wörter';

  @override
  String get vocabNewest => 'Neueste zuerst';

  @override
  String get vocabOldest => 'Älteste zuerst';

  @override
  String get vocabLearned => 'Hinzugefügt';

  @override
  String get vocabReviewed => 'Wiederholt';

  @override
  String get vocabMarkReviewed => 'Als wiederholt markieren';

  @override
  String get vocabSearch => 'Wörter oder Bedeutungen suchen';

  @override
  String get vocabEmpty => 'Hier beginnt dein nächstes Wort';

  @override
  String get vocabNoMatches => 'Keine passenden Wörter';

  @override
  String get vocabDuplicate => 'Dieses Wort ist bereits gespeichert.';

  @override
  String get vocabHelp =>
      'Bitte Bantera AI, ein Wort zu speichern, dein neuestes Wort zu erklären oder mit dir zu wiederholen. Hier kannst du Wörter auch hinzufügen und bearbeiten.';

  @override
  String get vocabPrivacy =>
      'Nur auf diesem Gerät gespeichert. Angefragte Wörter werden für Antworten mit der KI geteilt. Beim Löschen des Chats bleibt dein Wortschatz erhalten.';

  @override
  String get aiKeysTitle => 'KI-Schlüsseleinstellung';

  @override
  String get aiKeysDescription =>
      'Gilt für Google-Lektionen und Sprachchats. Änderungen gelten für neue Anfragen. Der Administrator verwaltet Zugriff und Schlüssel.';

  @override
  String get aiKeysRegular => 'Nur reguläre Schlüssel';

  @override
  String get aiKeysFallback => 'Bezahlten Schlüssel als Ersatz nutzen';

  @override
  String get aiKeysPaidOnly => 'Nur bezahlter Schlüssel';

  @override
  String get aiAttachImages => 'Bilder anhängen';

  @override
  String get aiAttachmentHint =>
      'Füge bis zu 4 Bilder hinzu und nimm dann eine Sprachnachricht auf.';

  @override
  String get aiAttachmentLocked =>
      'Bilder sind während der Aufnahme gesperrt. Zum Ändern abbrechen.';

  @override
  String get aiAttachmentError =>
      'Dieses Bild konnte nicht hinzugefügt werden. Versuche ein kleineres Foto oder ein anderes Bild.';

  @override
  String get aiCamera => 'Kamera';

  @override
  String get aiPhotos => 'Fotos';

  @override
  String get aiFiles => 'Dateien';

  @override
  String get aiRemoveImage => 'Bild entfernen';

  @override
  String get aiConsentTitle => 'Datenfreigabe für KI erlauben?';

  @override
  String get aiConsentIntro =>
      'Mit deiner Zustimmung sendet Bantera die folgenden Daten über seine Server an diese KI-Anbieter für die genutzten Funktionen.';

  @override
  String get aiConsentGoogle =>
      'Gespräche, Lektionen und Erinnerungen: Sprachaufnahmen, Transkripte, angehängte Bilder, Eingaben, relevanter Chatverlauf und Zusammenfassungen, Name, Sprachen und Lernniveau, Lernaktivität, gespeicherte Lektionen und Sätze, angefragte Vokabeln, Zeitzone und Erinnerungsdetails. Google nutzt dies, um deine Eingaben zu verstehen und persönliche Antworten, Lektionstexte und Sprache zu erzeugen. Google kann Daten aus kostenloser Verarbeitung auch zur Produktverbesserung und menschlichen Prüfung nutzen. Teile keine sensiblen oder vertraulichen Informationen.';

  @override
  String get aiConsentCloudflare =>
      'Avatare: Name, gewähltes Geschlecht und Sprachen. Lektionscover: Titel und Sprache. Cloudflare nutzt diese Daten zur Bilderzeugung.';

  @override
  String get aiConsentChoice =>
      'Nur benötigte Daten werden gesendet. Mit „Jetzt nicht“ kannst du Funktionen ohne KI weiter nutzen. Künftige Freigaben auf diesem Gerät kannst du unter Einstellungen > KI-Datenfreigabe ausschalten.';

  @override
  String get aiConsentPolicy => 'Datenschutzerklärung';

  @override
  String get aiConsentDecline => 'Jetzt nicht';

  @override
  String get aiConsentAgree => 'Zustimmen und fortfahren';

  @override
  String get aiConsentSettings => 'KI-Datenfreigabe';

  @override
  String get aiConsentEnabled =>
      'KI-Datenfreigabe ist auf diesem Gerät erlaubt.';

  @override
  String get aiConsentDisabled => 'KI-Datenfreigabe ist auf diesem Gerät aus.';

  @override
  String get aiConsentRevoke => 'KI-Datenfreigabe ausschalten';

  @override
  String get aiConsentExistingRequests =>
      'Bereits gesendete Anfragen können abgeschlossen werden. Geplante Erinnerungen können weiterlaufen; verwalte und storniere sie unten. Ausschalten löscht keine bereits gesendeten Daten.';

  @override
  String get aiConsentSaveFailed =>
      'Deine Auswahl konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get aiConsentSearch =>
      'Bei KI-Web- oder Bildsuche werden Suchanfragen auch an Microsoft Bing, DuckDuckGo oder Wikimedia Commons gesendet; Ergebnisse können mit Google geteilt werden.';

  @override
  String get navPractice => 'Üben';

  @override
  String get quickInstruction => 'Hör zu und sprich deine Antwort.';

  @override
  String get quickPreparing => 'Deine Übung wird vorbereitet…';

  @override
  String get quickPreparingHint =>
      'Ein kurzes Gespräch ist gleich bereit. Während du übst, bereiten wir die nächsten vor.';

  @override
  String get quickCue1 => 'Äußerung 1 · Zuhören';

  @override
  String get quickCue2 => 'Äußerung 2 · Deine Antwort';

  @override
  String get quickSpeakHint =>
      'Zum Starten tippen und zum Prüfen erneut tippen. Oder beim Sprechen halten und zum Prüfen loslassen.';

  @override
  String get quickSpeak => 'Tippen oder halten zum Antworten';

  @override
  String get quickChecking => 'Deine Antwort wird geprüft…';

  @override
  String get quickCorrect => 'Die Antwort passt. Gut gemacht.';

  @override
  String get quickIncorrect => 'Versuche die andere Antwort.';

  @override
  String get quickUnclear =>
      'Das war nicht deutlich. Bitte versuche es erneut.';

  @override
  String get quickNext => 'Nächste Übung';

  @override
  String get quickAgain => 'Noch einmal sagen';

  @override
  String get quickUnavailable =>
      'Die Vorbereitung dauert etwas länger. Bitte versuche es erneut.';

  @override
  String get quickStart => 'Übung starten';

  @override
  String get quickChooseLanguage =>
      'Wähle unter „Profil bearbeiten“ eine Lernsprache.';

  @override
  String get quickCallActive => 'Beende deinen Anruf, bevor du übst.';

  @override
  String get goalCelebrationMessage =>
      'Heute hast du dir Zeit für deine Sprache genommen. Jedes Wort zählt.';

  @override
  String get goalCelebrationContinue => 'Weiter üben';

  @override
  String get quickHeard => 'Das haben wir verstanden';

  @override
  String get quickCompareReply => 'Mit dieser Antwort vergleichen';

  @override
  String get quickDifferenceHint =>
      'Markierungen zeigen Unterschiede oder unsicher erkannte Wörter, keine nachgewiesenen Aussprachefehler.';

  @override
  String get quickRecognitionNote =>
      'Auch die Spracherkennung kann Fehler machen.';

  @override
  String get quickLevelsLink => 'So funktionieren die Stufen?';

  @override
  String get quickLevelsIntro =>
      'Jede Sprache beginnt bei A0. Deine Stufe passt sich beim Üben automatisch an.';

  @override
  String get quickLevelsWindow =>
      'Nach 12 gewerteten Übungen auf deiner aktuellen Stufe prüfen wir deine letzten 12 Ergebnisse.';

  @override
  String get quickLevelsUp => '10–12 richtig: Diese Stufe bestehen.';

  @override
  String get quickLevelsStay => '5–9 richtig: auf dieser Stufe bleiben.';

  @override
  String get quickLevelsDown => '0–4 richtig: eine Stufe niedriger.';

  @override
  String get quickLevelsScoring =>
      'Pro Übung zählt nur deine erste klar erkannte Antwort. Unklare Aufnahmen und übersprungene Übungen zählen nicht.\n\nA1–C2: Übungen mit Übersetzung zählen nicht für Stufenänderungen. Ergebnisse ohne Übersetzung zählen, wenn du zur nächsten Übung gehst.';

  @override
  String get quickLevelsReset =>
      'Nach einem Stufenwechsel beginnt eine neue Reihe von 12 Übungen. A0 ist die niedrigste Stufe, C2 die höchste.';

  @override
  String get quickSkipTitle => 'Diese Übung überspringen?';

  @override
  String get quickSkipMessage =>
      'Du hast diese Übung noch nicht richtig gelöst. Zur nächsten wechseln?';

  @override
  String get quickSkipAction => 'Übung überspringen';

  @override
  String get quickSetGoal => 'Ziel setzen';

  @override
  String get quickShowTranslation => 'Übersetzung anzeigen';

  @override
  String get quickTranslationHint =>
      'Mit Übersetzung zählt diese Übung nicht für deine Stufeneinstufung.';

  @override
  String get quickTranslationExcluded =>
      'Übersetzung verwendet · Diese Übung ändert deine Stufe nicht.';

  @override
  String get quickCompletedToday => 'Heute abgeschlossen';

  @override
  String get quickChooseLevel => 'Übungsniveau wählen';

  @override
  String quickCurrentLevel(String level) {
    return 'Aktuelles Niveau: $level';
  }

  @override
  String get quickLevelLocked => 'Niveau noch nicht erreicht';

  @override
  String quickSwitchLevel(String level) {
    return 'Auf $level üben?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Erreiche $level durch Üben, um es freizuschalten. Dein aktuelles Niveau ist $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Dein Niveau $current und dein Fortschritt bleiben gespeichert. Leichtere Übungen ändern dein Niveau nicht. Du kannst jederzeit zu $current zurückkehren.';
  }

  @override
  String get quickReturnLevelBody =>
      'Übe auf deinem aktuellen Niveau weiter. Antworten ohne Übersetzung zählen wieder für Niveauänderungen.';

  @override
  String quickReviewMode(String level) {
    return 'Wiederholung · Aktuelles Niveau: $level';
  }

  @override
  String get quickA0Label => 'Ganz von vorn';

  @override
  String get quickA0Description =>
      'A0 ist Banteras Einstiegsstufe vor A1, angelehnt an Pre-A1. Sie ist keine offizielle GER-Stufe. Beginne mit einzelnen Wörtern und kurzen Alltagsausdrücken.';

  @override
  String get quickA0Hint =>
      'Höre die Beispiele an, prüfe ihre Bedeutung und antworte dann. A0 bietet Lernhilfen; deine erste klar erkannte Antwort zählt.';

  @override
  String get quickSave => 'Übung speichern';

  @override
  String get quickUnsave => 'Aus Gespeicherten entfernen';

  @override
  String get quickSaved => 'Gespeicherte Übungen';

  @override
  String get quickSavedEmpty =>
      'Noch keine gespeicherten Übungen. Wähle beim Üben „Übung speichern“ im …-Menü.';

  @override
  String get quickSavedDeviceNote =>
      'Für dein Konto auf diesem Gerät gespeichert. Höre dir die Frage und Antworten erneut an. Für Audio ist eine Internetverbindung erforderlich.';

  @override
  String get quickSavedError =>
      'Gespeicherte Übungen konnten nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get leaderboardTitle => 'Sprech-Rangliste';

  @override
  String get leaderboardScope => 'Letzte 30 Tage';

  @override
  String get leaderboardYourPosition => 'Dein Platz';

  @override
  String get leaderboardSpokenWords => 'gesprochene Wörter';

  @override
  String get leaderboardOpen => 'Rangliste ansehen';

  @override
  String get leaderboardError =>
      'Rangliste konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get leaderboardLearner => 'Lernende Person';

  @override
  String get leaderboardYou => 'Du';

  @override
  String get leaderboardRefresh => 'Aktualisieren';

  @override
  String get leaderboardLoading => 'Rangliste wird geladen';

  @override
  String get leaderboardEncouragement =>
      'Jedes Gespräch zählt. Wachse in deinem Tempo.';

  @override
  String get leaderboardUpdate =>
      'Neue Rangliste verfügbar. Aktualisiere, wenn du bereit bist.';

  @override
  String get leaderboardEmpty =>
      'Noch keine Sprechaktivität. Beginne mit einem Gespräch.';

  @override
  String get leaderboardNoActivity =>
      'Sprich in Übungen oder Chats, um einen Platz zu erhalten.';

  @override
  String get leaderboardFootnote =>
      'Gleiche Zahlen teilen einen Rang. Heute und die vorherigen 29 Tage in UTC. Offline-Wörter zählen nach der Synchronisierung.';

  @override
  String get leaderboardLegacy =>
      'Ältere Aktivitäten behalten ihr ursprüngliches Datum. Neue Aktivitäten verwenden UTC.';

  @override
  String get leaderboardLoadMore => 'Mehr laden';

  @override
  String quickLevelUpTitle(String level) {
    return 'Du hast $level erreicht';
  }

  @override
  String get quickLevelUpBody =>
      'Dein Hör- und Sprechtraining zahlt sich aus. Gewinne mit jedem Gespräch mehr Selbstvertrauen.';

  @override
  String get quickTranslationLanguageLabel => 'Übersetzungssprache';

  @override
  String get quickTranslationLanguageBody =>
      'Wähle die Übersetzungssprache für diese Lernsprache. Deine Auswahl wird auf diesem Gerät gespeichert.';

  @override
  String get quickTranslationFallbackBody =>
      'Für diese Lernsprache ist keine Übersetzung in deine Muttersprache verfügbar. Wähle eine andere Sprache. Wir speichern die Auswahl für diese Lernsprache auf diesem Gerät.';

  @override
  String get quickTranslationDownloadTitle =>
      'Übersetzungssprachen herunterladen?';

  @override
  String get quickTranslationDownloadBody =>
      'Dein Handy benötigt Sprachdateien zum Übersetzen. Für den Download ist eine Internetverbindung erforderlich.';

  @override
  String get quickTranslationPreparing =>
      'Übersetzungssprachen werden vorbereitet…';

  @override
  String get quickTranslationChoosePrompt =>
      'Wähle eine Übersetzungssprache, um fortzufahren.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Lade die Übersetzungssprachen herunter, um fortzufahren.';

  @override
  String practiceExplainTitle(String word) {
    return '„$word“ mit Bantera AI erklären?';
  }

  @override
  String get practiceExplainAction => 'KI fragen';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Erkläre „$word“ in diesem Satz: $sentence';
  }

  @override
  String get aiVideosSearching => 'Videos werden gesucht…';

  @override
  String get aiVideosUnavailable =>
      'Keine Videos gefunden. Versuche es später erneut.';

  @override
  String get aiPlayVideo => 'Video abspielen';

  @override
  String get aiVideoEmbedUnavailable =>
      'Dieses Video kann hier nicht abgespielt werden. Öffne es im Browser.';

  @override
  String get aiOpenVideoBrowser => 'Im Browser öffnen';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Wiedergabegeschwindigkeit: $speed×. Zum Ändern tippen.';
  }

  @override
  String get quickPauseAudio => 'Audio pausieren';

  @override
  String get quickResumeAudio => 'Audio fortsetzen';

  @override
  String get quickClearSavedTitle => 'Alle gespeicherten Übungen entfernen?';

  @override
  String get quickClearSavedBody =>
      'Alle gespeicherten Übungen dieses Kontos von diesem Gerät entfernen?';

  @override
  String get practicePronunciation => 'Aussprache';

  @override
  String get practicePronunciationPreparing => 'Aussprache wird vorbereitet…';

  @override
  String get practicePronunciationUnavailable =>
      'Die Aussprache ist derzeit nicht verfügbar.';

  @override
  String get practicePronunciationSaveFailed =>
      'Die Ausspracheeinstellung konnte nicht gespeichert werden.';

  @override
  String get practiceReleaseToCheck => 'Loslassen zum Prüfen';

  @override
  String get practiceTapToCheck => 'Tippen zum Prüfen';

  @override
  String get practiceMicStarting => 'Mikrofon wird gestartet…';

  @override
  String get quickLevelStateLocked => 'Gesperrt';

  @override
  String get quickLevelPracticing => 'In Übung';

  @override
  String get quickLevelPassed => 'Bestanden';

  @override
  String get quickLevelStatesExplanation =>
      'Beginne bei A0. Mindestens 10 richtige Antworten in den letzten 12 gewerteten Übungen schalten die nächste Stufe frei. C2 zu erreichen schaltet die Stufe nur frei; auch hier sind 10 von 12 richtigen Antworten zum Bestehen nötig. Bestandene Stufen bleiben bestanden, auch wenn eine leichtere Stufe zur Wiederholung empfohlen wird.';

  @override
  String get storageTitle => 'Speicher & Cache';

  @override
  String get storageMeasured => 'Auf diesem Gerät gespeichert';

  @override
  String get storageClearable => 'Sicher löschbar';

  @override
  String get storageClear => 'Cache leeren';

  @override
  String get storageKeep => 'Bleibt auf dem Gerät';

  @override
  String get storageImages => 'Fotos & Bilder';

  @override
  String get storageSnapshots => 'Rangliste & letzte Übung';

  @override
  String get storageTemporaryAudio => 'Temporäre Übungsaudios';

  @override
  String get storageAiChats => 'KI-Chats & Aufnahmen';

  @override
  String get storageDm => 'Direktnachrichten & Aufnahmen';

  @override
  String get storagePractice => 'Gespeicherte Übungen & Downloads';

  @override
  String get storageOther => 'Einstellungen & weitere lokale Dateien';

  @override
  String get storageScope =>
      'Nur zugängliche App-Dateien. App-Installation und vom System verwaltete Sprachmodelle sind nicht enthalten. Verwendete Dateien können im Cache bleiben.';

  @override
  String get storageClearExplanation =>
      'Ersetzbare Cache-Dateien entfernen? Bilder und Übungen können erneut geladen werden. Aufnahmen, Gespräche, gespeicherte Übungen, Downloads und Einstellungen bleiben erhalten.';

  @override
  String get storagePrivacy =>
      'Wir speichern Daten nach Möglichkeit auf deinem Gerät. KI-Anfragen, Nachrichten, Uploads und Fortschrittssynchronisierung senden weiterhin die dafür nötigen Daten. Das Leeren des Cache löscht weder dein Konto noch Serverdaten.';

  @override
  String get storageError =>
      'Einige Daten konnten nicht gelesen oder gelöscht werden. Bitte versuche es erneut.';

  @override
  String storageManageAi(String action) {
    return 'Öffne zum Löschen das Menü im KI-Chat und wähle „$action“.';
  }

  @override
  String storageManageDm(String action) {
    return 'Öffne zum Entfernen das Menü der Unterhaltung und wähle „$action“.';
  }

  @override
  String get storageManagePractice =>
      'Um gespeicherte Übungen oder Downloads zu entfernen, lösche die entsprechenden gespeicherten Elemente.';

  @override
  String get aiClearAudioTitle => 'Nur Audio';

  @override
  String get aiClearAudioBody =>
      'Eigene Aufnahmen und KI-Audio entfernen. Nachrichten, Transkripte und Bilder bleiben erhalten.';

  @override
  String get aiClearAllTitle => 'Alle Nachrichten und Audios';

  @override
  String get aiClearAllBody =>
      'Nachrichten, Transkripte, Aufnahmen und Anhänge dieses Chats entfernen.';

  @override
  String get aiKeepSummary => 'Letzte Zusammenfassung behalten';

  @override
  String get aiKeepSummaryBody =>
      'Die zuletzt gespeicherte Zusammenfassung bleibt als KI-Erinnerung. Neueste Nachrichten fehlen möglicherweise.';

  @override
  String get aiNoSummary => 'Noch keine Zusammenfassung gespeichert.';

  @override
  String aiClearFreed(String size) {
    return 'Geschätzter freier Speicher: $size';
  }

  @override
  String get aiClearNotice =>
      'Ein laufendes KI-Gespräch wird beendet. Vokabeln und geplante Erinnerungen bleiben unverändert.';

  @override
  String get clearAllLabel => 'Alles löschen';

  @override
  String get aiRemindersClearBody =>
      'Alle Erinnerungen einschließlich geplanter entfernen? Ausstehende Erinnerungen werden auf dem Server abgesagt.';

  @override
  String get aiRemindersRetained =>
      'Einige Erinnerungen konnten nicht entfernt werden. Bereits klingelnde Anrufe lassen sich hier nicht absagen.';

  @override
  String get vocabClearBody =>
      'Alle gespeicherten Vokabeln und ihren Lernfortschritt löschen, auch die vom Filter ausgeblendeten? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get vocabReviewHelpTitle => 'Warum Wörter wiederholen?';

  @override
  String get vocabReviewHelpBody =>
      'Erinnerungen verblassen mit der Zeit. Wörter in zeitlichen Abständen zu wiederholen kann helfen, sie länger zu behalten. Das nennt man verteiltes Wiederholen.';

  @override
  String get leaderboardRollingFootnote =>
      'Die Zeiträume enden bei der letzten Aktualisierung. Zeiten sind lokal. Offline-Wörter erscheinen nach der Synchronisierung. Bei älteren App-Versionen können Aktivitäten am Anfang und Ende des Zeitraums fehlen, da keine genauen Zeiten erfasst wurden.';

  @override
  String get leaderboardPeriodFootnote =>
      'Gleiche Summen teilen sich einen Rang. Datumsangaben sind in UTC. Offline gezählte Wörter erscheinen nach der Synchronisierung.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Einen privaten Chat mit $name öffnen?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Diese Nachricht wird nur von diesem Gerät entfernt. Die Kopie der anderen Person bleibt erhalten.';

  @override
  String get adminDeletePractice => 'Übung löschen';

  @override
  String get adminDeleteDialogue => 'Dialog löschen';

  @override
  String get adminDeleteContentBody =>
      'Diesen Inhalt für alle vom Server löschen? Dies kann nicht rückgängig gemacht werden. Bereits heruntergeladene Kopien können auf Geräten verbleiben.';

  @override
  String get widgetAdd => 'Widget hinzufügen';

  @override
  String get widgetSuggestionTitle => 'Deinen Fortschritt im Blick';

  @override
  String get widgetSuggestionBody =>
      'Sieh dein Tagesziel und deinen Rang auf dem Home-Bildschirm.';

  @override
  String get widgetHowTo => 'So fügst du ein Widget hinzu';

  @override
  String get widgetNotNow => 'Nicht jetzt';

  @override
  String get widgetHideTitle => 'Widget-Vorschlag ausblenden?';

  @override
  String get widgetHideBody =>
      'Die Anleitung findest du weiterhin in den Einstellungen.';

  @override
  String get widgetDontShowAgain => 'Nicht mehr anzeigen';

  @override
  String get widgetSaveFailed =>
      'Deine Auswahl konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get widgetSmall => 'Klein';

  @override
  String get widgetMedium => 'Mittel';

  @override
  String get widgetLarge => 'Groß';

  @override
  String get widgetExtraLarge => 'Extra groß';

  @override
  String get widgetStepHold =>
      'Halte einen leeren Bereich auf dem Home-Bildschirm gedrückt, bis die Apps wackeln.';

  @override
  String get widgetStepEdit =>
      'Wähle Bearbeiten → Widget hinzufügen. Tippe bei älteren iOS- oder iPadOS-Versionen stattdessen auf +.';

  @override
  String get widgetStepSearch =>
      'Suche nach Bantera und wähle das Widget für tägliches Üben.';

  @override
  String get widgetStepAdd =>
      'Wische, um eine Größe auszuwählen, tippe auf Widget hinzufügen und dann auf Fertig.';

  @override
  String get widgetPreviewDescription =>
      'Vorschau des echten Widgets mit Beispielfortschritt.';

  @override
  String get widgetPreviewRetry => 'Vorschau neu laden';

  @override
  String get widgetLocalNote =>
      'Du fügst das Widget auf deinem Home-Bildschirm hinzu. Bantera prüft die Konfiguration bei deiner Rückkehr, erfasst aber nicht, wie oft du es ansiehst.';

  @override
  String leaderboardPeriodScope(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Letzte $days Tage',
      one: 'Letzter $days Tag',
    );
    return '$_temp0';
  }

  @override
  String get leaderboardNativeLanguage => 'Muttersprache';

  @override
  String get leaderboardLearningLanguage => 'Lernsprache';

  @override
  String get leaderboardIpCountry => 'IP-Land';

  @override
  String get practiceSpeakCorrectReply =>
      'Teil 2 · Sprich die richtige Antwort';

  @override
  String get practiceFirstAnswerHint => 'Sprich die richtige Antwort laut aus.';

  @override
  String get aiClearSavedDialoguesTitle =>
      'Alle gespeicherten Dialoge entfernen?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Alle Lesezeichen entfernen? Die ursprünglichen Chatnachrichten und Audiodateien bleiben im Gespräch.';

  @override
  String get aiUnsaveDialogueBody =>
      'Dieses Lesezeichen entfernen? Die ursprüngliche Nachricht und die Audiodatei bleiben im Gespräch.';

  @override
  String get vocabReviewScheduleTitle => 'Dein Wiederholungsplan';

  @override
  String get vocabReviewScheduleBody =>
      'Erste Wiederholung: 1 Tag nach dem Speichern.\nDanach liegen 3 → 7 → 14 → 30 Tage zwischen den Wiederholungen. Anschließend alle 30 Tage.';

  @override
  String get vocabReviewDueNote =>
      '„Fällig“ bedeutet, dass eine Wiederholung geplant ist, nicht dass du das Wort vergessen hast.';

  @override
  String get vocabReviewIllustration =>
      'Veranschaulichung, keine Messung deines Gedächtnisses.';

  @override
  String get vocabReviewMemory => 'Erinnerung';

  @override
  String get vocabReviewTime => 'Zeit';

  @override
  String get vocabReviewWith => 'Mit Wiederholungen';

  @override
  String get vocabReviewWithout => 'Ohne Wiederholung';

  @override
  String get vocabReviewGotIt => 'Verstanden';

  @override
  String get aiClearConfirmKeepSummary =>
      'Alle Nachrichten, Transkripte, Aufnahmen und Anhänge dieses Chats dauerhaft löschen? Die letzte Zusammenfassung bleibt erhalten. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Alle Nachrichten, Transkripte, Aufnahmen, Anhänge und die letzte Zusammenfassung dieses Chats dauerhaft löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Alle eigenen Aufnahmen und KI-Audiodateien dieses Chats löschen? Nachrichten, Transkripte, Bilder und die Zusammenfassung bleiben erhalten. Gelöschte Audiodateien können nicht wiederhergestellt werden.';

  @override
  String get aiWaitingForReply => 'Warten auf die KI…';

  @override
  String get aiCheckingVocabulary => 'Dein Wortschatz wird geprüft…';

  @override
  String get rolePlayPause => 'Pause';

  @override
  String get rolePlayAdjust => 'Sprecherwechsel anpassen';

  @override
  String get rolePlayAdjustHint =>
      'Markiere jede Zeile, in der die Person wechselt.';

  @override
  String get rolePlayTitle => 'Rollenspiel';

  @override
  String get rolePlayChooseRole => 'Wähle deine Rolle';

  @override
  String get rolePlayChooseRoleDescription =>
      'Lies die langen Dialogzeilen abwechselnd mit Bantera. Bantera spielt die Zeilen der anderen Rolle ab.';

  @override
  String get rolePlayFirstRole => 'Zuerst sprechen';

  @override
  String get rolePlaySecondRole => 'Als Zweites sprechen';

  @override
  String get rolePlaySave => 'Diese Aufnahme auf diesem Gerät speichern';

  @override
  String get rolePlayHistory => 'Rollenspielverlauf';

  @override
  String get rolePlayEmptyHistory =>
      'Für diese Lektion sind noch keine Aufnahmen gespeichert.';

  @override
  String get rolePlaySaving => 'Aufnahme wird gespeichert…';

  @override
  String get rolePlaySaveError => 'Aufnahme konnte nicht gespeichert werden.';

  @override
  String get rolePlayReview => 'Aufnahme anhören';

  @override
  String get rolePlayDeleteRecording => 'Diese Aufnahme löschen?';

  @override
  String get rolePlayStart => 'Rollenspiel starten';

  @override
  String get rolePlayYourTurn => 'Du bist dran';

  @override
  String get rolePlayPartnerTurn => 'Bantera ist dran';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Zeile $cue von $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent % Übereinstimmung';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Lies die ganze Zeile mit mindestens $percent % Übereinstimmung.';
  }

  @override
  String get rolePlaySkip => 'Überspringen';

  @override
  String get rolePlaySkipped => 'Übersprungen';

  @override
  String get rolePlayListening => 'Mikrofon an · Jetzt sprechen';

  @override
  String get rolePlayGettingReady => 'Wird vorbereitet…';

  @override
  String get rolePlayTryAgain => 'Erneut versuchen';

  @override
  String get rolePlayRetryLine => 'Sprich die Zeile noch einmal.';

  @override
  String get rolePlayCongratulations => 'Glückwunsch!';

  @override
  String get rolePlayComplete => 'Dialog abgeschlossen';

  @override
  String get rolePlayPlaybackError =>
      'Diese Zeile konnte nicht abgespielt werden.';

  @override
  String get rolePlayRecognitionError =>
      'Deine Stimme wurde nicht erkannt. Prüfe den Mikrofonzugriff und versuche es erneut.';

  @override
  String get rolePlayReplay => 'Noch einmal spielen';

  @override
  String get rolePlayFinish => 'Fertig';

  @override
  String get rolePlayHeard => 'Erkannte Sprache';
}
