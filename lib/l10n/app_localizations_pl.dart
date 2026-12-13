// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Nauka języka fraza po frazie.';

  @override
  String get authContinueWithApple => 'Kontynuuj z Apple';

  @override
  String get authContinueWithGoogle => 'Kontynuuj z Google';

  @override
  String get authAppleUnavailable =>
      'Logowanie przez Apple jest niedostępne na tym urządzeniu.';

  @override
  String get authOrSignInEmail => 'lub zaloguj się e-mailem';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Hasło';

  @override
  String get authSigningIn => 'Logowanie...';

  @override
  String get authSignIn => 'Zaloguj się';

  @override
  String get authSignInWithEmail => 'Zaloguj się e-mailem';

  @override
  String get validationEnterEmail => 'Podaj adres e-mail.';

  @override
  String get validationValidEmail => 'Podaj prawidłowy adres e-mail.';

  @override
  String get validationEnterPassword => 'Podaj hasło.';

  @override
  String get onboardingTitle => 'Skonfiguruj profil';

  @override
  String get onboardingSubtitle =>
      'Dzięki temu Bantera dopasuje ćwiczenia i czat do Ciebie.';

  @override
  String get onboardingNameTitle => 'Jak mamy się do Ciebie zwracać?';

  @override
  String get onboardingNameSubtitle =>
      'Uzupełniliśmy to danymi z Twojego konta Apple. Możesz to teraz zmienić.';

  @override
  String get onboardingClearName => 'Wyczyść imię';

  @override
  String get onboardingNativeLanguageTitle => 'Jaki jest Twój język ojczysty?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera używa go do tłumaczeń i grup językowych.';

  @override
  String get onboardingLearningLanguageTitle => 'Jakiego języka się uczysz?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Od tego zależą materiały do ćwiczeń i grupy nauki.';

  @override
  String get onboardingAvatarTitle => 'Dodaj zdjęcie profilowe';

  @override
  String get onboardingAvatarSubtitle =>
      'Wybierz zdjęcie lub przejdź dalej, a Bantera wygeneruje je dla Ciebie.';

  @override
  String get onboardingAvatarGenderTitle => 'Wygeneruj zdjęcie profilowe';

  @override
  String get onboardingAvatarGenderBody =>
      'Wybierz, jak Bantera ma wygenerować Twoje zdjęcie profilowe. Nie zapisujemy tego wyboru – służy tylko do utworzenia tego obrazu.';

  @override
  String get onboardingAvatarGenderMale => 'Mężczyzna';

  @override
  String get onboardingAvatarGenderFemale => 'Kobieta';

  @override
  String get onboardingChoosePhoto => 'Wybierz zdjęcie';

  @override
  String get onboardingChangePhoto => 'Zmień zdjęcie';

  @override
  String get onboardingUseGeneratedAvatar => 'Użyj wygenerowanego awatara';

  @override
  String get onboardingUseCurrentPhoto => 'Użyj obecnego zdjęcia';

  @override
  String get onboardingChooseLanguage => 'Wybierz język';

  @override
  String get onboardingBack => 'Wstecz';

  @override
  String get onboardingFinish => 'Zakończ';

  @override
  String get onboardingLoadingProfile => 'Wczytywanie profilu...';

  @override
  String get onboardingSavingProfile => 'Zapisywanie profilu...';

  @override
  String get onboardingLoadFailed => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get onboardingSearchHint => 'Szukaj języków…';

  @override
  String get onboardingRetry => 'Ponów';

  @override
  String get onboardingNoMatching => 'Brak pasujących języków.';

  @override
  String get onboardingFailedSave => 'Nie udało się zapisać.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get sectionAppearance => 'Wygląd';

  @override
  String get sectionAccount => 'Konto';

  @override
  String get sectionRateAndShare => 'Oceń i poleć';

  @override
  String get sectionLanguage => 'Język aplikacji';

  @override
  String get sectionPermissions => 'Uprawnienia';

  @override
  String get sectionNotifications => 'Powiadomienia';

  @override
  String get languageSectionSubtitle =>
      'Wybierz język aplikacji. Opcja „Systemowy” korzysta z ustawień urządzenia.';

  @override
  String get themeLabel => 'Motyw';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get languageEnglish => 'Angielski';

  @override
  String get languageChineseSimplified => 'Chiński (uproszczony)';

  @override
  String get languageKorean => 'Koreański';

  @override
  String get languageJapanese => 'Japoński';

  @override
  String get signedOutLabel => 'Wylogowano';

  @override
  String get noActiveSession => 'Brak aktywnej sesji Bantera';

  @override
  String signedInWith(String provider) {
    return 'Zalogowano przez $provider';
  }

  @override
  String get editProfile => 'Edytuj profil';

  @override
  String get more => 'Więcej';

  @override
  String get appPermissionsTitle => 'Uprawnienia aplikacji';

  @override
  String get appPermissionsSubtitle =>
      'Sprawdź, z czego Bantera korzysta na tym urządzeniu.';

  @override
  String get permissionsIntro =>
      'Bantera korzysta z tych ustawień urządzenia do nagrywania, porównywania wymowy i dostępu do sieci.';

  @override
  String get permissionsOpenSettings => 'Otwórz Ustawienia iPhone’a';

  @override
  String get permissionsRefresh => 'Odśwież';

  @override
  String get permissionMicrophoneTitle => 'Mikrofon';

  @override
  String get permissionMicrophoneDescription =>
      'Nagrywaj próby wymowy i wiadomości głosowe.';

  @override
  String get permissionSpeechTitle => 'Rozpoznawanie mowy';

  @override
  String get permissionSpeechDescription =>
      'Transkrybuj nagrania z ćwiczeń i wiadomości głosowe.';

  @override
  String get permissionMobileDataTitle => 'Dane komórkowe';

  @override
  String get permissionMobileDataDescription =>
      'Korzystaj z aplikacji Bantera, gdy iPhone nie jest połączony z Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Dozwolony';

  @override
  String get permissionStatusLimited => 'Ograniczony';

  @override
  String get permissionStatusNotAllowed => 'Niedozwolony';

  @override
  String get permissionStatusUnknown => 'Nieznany';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get signOutDialogTitle => 'Wylogować się?';

  @override
  String get signOutDialogBody =>
      'Aby korzystać z konta, musisz zalogować się ponownie.';

  @override
  String get cancel => 'Anuluj';

  @override
  String get closeLabel => 'Zamknij';

  @override
  String get longerDialogues => 'Długie dialogi';

  @override
  String get navDiscover => 'Dialogi';

  @override
  String get navCreate => 'Twórz';

  @override
  String get navProfile => 'Profil';

  @override
  String get navGoal => 'Cel';

  @override
  String get chatsTitle => 'Czaty';

  @override
  String get chatNoChatsYet => 'Nie masz jeszcze czatów.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Ukryj osoby z moim językiem ojczystym';

  @override
  String get chatOnlineSection => 'Online';

  @override
  String get chatDirectMessagesSection => 'Prywatne';

  @override
  String chatAudioDuration(String duration) {
    return 'Nagranie $duration';
  }

  @override
  String get chatEnableNotifications => 'Włącz powiadomienia';

  @override
  String get chatMuteNotifications => 'Wycisz powiadomienia';

  @override
  String get chatBlockUser => 'Zablokuj użytkownika';

  @override
  String get chatDeleteDm => 'Usuń rozmowę';

  @override
  String get chatCall => 'Zadzwoń';

  @override
  String get chatStartAudioCall => 'Połączenie głosowe';

  @override
  String get chatStartVideoCall => 'Połączenie wideo';

  @override
  String get chatAudioCalling => 'Połączenie głosowe...';

  @override
  String get chatVideoCalling => 'Połączenie wideo...';

  @override
  String get chatAudioIncoming => 'Przychodzące połączenie głosowe';

  @override
  String get chatVideoIncoming => 'Przychodzące połączenie wideo';

  @override
  String get chatCallConnecting => 'Łączenie...';

  @override
  String get chatCallAccept => 'Odbierz';

  @override
  String get chatCallDecline => 'Odrzuć';

  @override
  String get chatCallEnd => 'Zakończ';

  @override
  String get chatCallMute => 'Wycisz';

  @override
  String get chatCallUnmute => 'Wyłącz wyciszenie';

  @override
  String get chatCallSpeaker => 'Głośnik';

  @override
  String get chatCallCamera => 'Kamera';

  @override
  String get chatCallSwitchCamera => 'Przełącz';

  @override
  String get chatCallIssueTitle => 'Problem z połączeniem';

  @override
  String get chatCallMicrophoneDenied =>
      'Bantera potrzebuje dostępu do mikrofonu, aby rozpocząć połączenie.';

  @override
  String get chatCallMicrophoneSettings =>
      'Dostęp aplikacji Bantera do mikrofonu jest wyłączony. Otwórz Ustawienia i włącz go, aby dzwonić.';

  @override
  String get chatCallCameraDenied =>
      'Bantera potrzebuje dostępu do kamery, aby rozpocząć połączenie wideo.';

  @override
  String get chatCallCameraSettings =>
      'Dostęp aplikacji Bantera do kamery jest wyłączony. Otwórz Ustawienia i włącz go, aby prowadzić połączenia wideo.';

  @override
  String get chatCallBusy => 'Ten użytkownik prowadzi już inną rozmowę.';

  @override
  String get chatCallUnavailable => 'Ten użytkownik jest teraz niedostępny.';

  @override
  String get chatCallNetworkRestricted =>
      'W tej sieci nie można nawiązać połączenia. Spróbuj przez Wi-Fi lub inną sieć.';

  @override
  String get chatCallFailed =>
      'Nie udało się rozpocząć połączenia. Spróbuj ponownie.';

  @override
  String get chatGroupReady => 'Ta grupa jest gotowa na wiadomości głosowe.';

  @override
  String get chatHoldToStartDm =>
      'Przytrzymaj, aby nagrać wiadomość i rozpocząć rozmowę.';

  @override
  String get chatNoGroupAudio => 'W grupie nie ma jeszcze nagrań.';

  @override
  String get chatNoDmAudio => 'W tej rozmowie nie ma jeszcze nagrań.';

  @override
  String get chatSendingAudio => 'Wysyłanie nagrania...';

  @override
  String get chatRecordingReleaseToSend => 'Nagrywanie... puść, aby wysłać';

  @override
  String get chatHoldToRecordAudio => 'Przytrzymaj, aby nagrać';

  @override
  String get chatTapOrHoldToRecordAudio =>
      'Dotknij lub przytrzymaj, aby nagrać';

  @override
  String get chatTapToSendAudio => 'Dotknij, aby wysłać';

  @override
  String get chatRecordingStatus => 'Nagrywanie...';

  @override
  String get chatGroupLabel => 'Grupa';

  @override
  String get chatNotificationsEnabledForDm =>
      'Powiadomienia dla tej rozmowy są włączone.';

  @override
  String get chatNotificationsMutedForDm =>
      'Powiadomienia dla tej rozmowy są wyciszone.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Zablokować użytkownika $user?';
  }

  @override
  String get chatBlockUserBody =>
      'Do czasu odblokowania nie będziecie widzieć swoich wiadomości prywatnych ani wiadomości we wspólnych grupach.';

  @override
  String chatBlockUserSuccess(String user) {
    return 'Zablokowano użytkownika $user.';
  }

  @override
  String get chatBlockUserFailed =>
      'Nie udało się zablokować użytkownika. Spróbuj ponownie.';

  @override
  String get chatDeleteMessage => 'Usuń wiadomość';

  @override
  String get chatDeleteMessageTitle => 'Usunąć tę wiadomość?';

  @override
  String get chatDeleteMessageBody =>
      'Wiadomość zostanie usunięta dla wszystkich uczestników rozmowy. Tej operacji nie można cofnąć.';

  @override
  String get chatDeleteMessageSuccess => 'Wiadomość usunięta';

  @override
  String get chatDeleteMessageFailed =>
      'Nie udało się usunąć wiadomości. Spróbuj ponownie.';

  @override
  String get chatDeleteDmTitle => 'Usunąć tę rozmowę?';

  @override
  String get chatDeleteDmBody =>
      'Rozmowa zniknie tylko z Twojej listy. Nowa wiadomość może ją później przywrócić.';

  @override
  String get chatMicrophoneRequiredTitle => 'Wymagany mikrofon';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera potrzebuje dostępu do mikrofonu, aby nagrywać wiadomości głosowe. Włącz go w Ustawieniach.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Bantera potrzebuje dostępu do mikrofonu, aby nagrywać wiadomości głosowe.';

  @override
  String get chatGroupNotReady => 'Ta grupa nie jest jeszcze gotowa.';

  @override
  String get chatMessageAction => 'Napisz';

  @override
  String get chatRetranscribe => 'Transkrybuj ponownie';

  @override
  String get chatTranscribe => 'Transkrybuj';

  @override
  String get chatTranscribingOnDevice => 'Transkrypcja na tym iPhonie...';

  @override
  String get chatTranscriptionFailed =>
      'Transkrypcja nie powiodła się. Spróbuj ponownie.';

  @override
  String get chatTranslate => 'Przetłumacz';

  @override
  String get chatRetranslate => 'Przetłumacz ponownie';

  @override
  String get chatTranslating => 'Tłumaczenie na tym iPhonie...';

  @override
  String get chatTranslationFailed =>
      'Tłumaczenie nie powiodło się. Spróbuj ponownie.';

  @override
  String get chatGroupSettingsTitle => 'Ustawienia grupy';

  @override
  String get chatNotifications => 'Powiadomienia';

  @override
  String get chatBlockedUsersMenu => 'Zablokowani użytkownicy';

  @override
  String get chatBlockedUsersTitle => 'Zablokowani użytkownicy';

  @override
  String get chatBlockedPeople => 'Zablokowane osoby';

  @override
  String get chatNoBlockedUsers => 'Brak zablokowanych użytkowników.';

  @override
  String get chatNoBlockedPeople => 'Brak zablokowanych osób.';

  @override
  String get chatUnblock => 'Odblokuj';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Odblokować użytkownika $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'Znów możecie widzieć swoje wiadomości prywatne i wiadomości we wspólnych grupach.';

  @override
  String get chatUnblockFailed =>
      'Nie udało się odblokować użytkownika. Spróbuj ponownie.';

  @override
  String get chatNotificationsTitle => 'Powiadomienia czatu';

  @override
  String get chatNotificationsSubtitle =>
      'Jeden przełącznik dla całego konta na wszystkich Twoich urządzeniach.';

  @override
  String get chatDisableAllNotificationsTitle =>
      'Wyciszyć powiadomienia czatu?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Spowoduje to wyłączenie alertów czatu, połączeń przychodzących i przypomnień AI na wszystkich Twoich urządzeniach. Możesz je ponownie włączyć w tym menu lub w Ustawieniach.';

  @override
  String get chatNotificationsDisabledTitle => 'Powiadomienia wyłączone';

  @override
  String get chatNotificationsDisabledSettings =>
      'Włącz powiadomienia w Ustawieniach, aby otrzymywać alerty czatu Bantera.';

  @override
  String get chatNotificationsDisabledBody =>
      'Aby włączyć alerty czatu, Bantera potrzebuje zgody na powiadomienia.';

  @override
  String get chatNotificationUpdateFailed =>
      'Nie udało się zmienić powiadomień czatu. Spróbuj ponownie.';

  @override
  String get savedTitle => 'Zapisane materiały';

  @override
  String get generateWithAiTitle => 'Generuj z AI';

  @override
  String get practiceWithVideo => 'Ćwicz z filmem';

  @override
  String get practiceLocalVideoTitle => 'Ćwicz z lokalnym wideo';

  @override
  String get uploadVideoTitle => 'Prześlij wideo';

  @override
  String get lessonDetailsTitle => 'Szczegóły lekcji';

  @override
  String get accountMoreTitle => 'Więcej';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountSubtitle => 'Trwale usuń konto i dane z serwera';

  @override
  String get confirmDeletionTitle => 'Potwierdź usunięcie';

  @override
  String get deleteAccountImmediateBody =>
      'Twoje konto zostanie natychmiast usunięte. Aby znów korzystać z aplikacji Bantera, musisz założyć nowe konto.';

  @override
  String get deleteAccountConfirm => 'Usuń konto';

  @override
  String get couldNotDeleteAccount =>
      'Nie udało się usunąć konta. Spróbuj ponownie.';

  @override
  String get deleteAccountQuestionTitle => 'Usunąć konto?';

  @override
  String get deleteAccountQuestionBody =>
      'Wszystkie Twoje dane osobowe i pozostałe dane zostaną trwale usunięte z naszych serwerów i nie będzie można ich odzyskać.';

  @override
  String get typeDeleteLabel => 'Wpisz „DELETE”, aby kontynuować';

  @override
  String get continueLabel => 'Dalej';

  @override
  String get confirmLabel => 'Potwierdź';

  @override
  String get deleteLabel => 'Usuń';

  @override
  String get removeFromListLabel => 'Usuń z listy';

  @override
  String get startLabel => 'Rozpocznij';

  @override
  String get doneLabel => 'Gotowe';

  @override
  String get discoverSearchHint => 'Szukaj w tytułach i transkrypcjach…';

  @override
  String get discoverNoMoreResults => 'Brak kolejnych wyników';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Ustaw język nauki, aby zobaczyć tu materiały';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Brak jeszcze publicznych materiałów w języku: $language';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Brak jeszcze publicznych materiałów w języku $language na poziomie $level';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Ustaw język nauki, aby odkrywać materiały';

  @override
  String get mediaStartPractice => 'Zacznij ćwiczyć';

  @override
  String get mediaTranscript => 'Transkrypcja';

  @override
  String mediaTranscriptLineCount(int count) {
    return '(wiersze: $count)';
  }

  @override
  String get mediaShow => 'Pokaż';

  @override
  String get mediaHide => 'Ukryj';

  @override
  String get mediaNoTranscriptAvailable => 'Brak transkrypcji.';

  @override
  String get lessonSaveTooltip => 'Zapisz';

  @override
  String get lessonUnsaveTooltip => 'Usuń z zapisanych';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindVideo => 'Wideo';

  @override
  String get practiceNoCues => 'Brak fraz';

  @override
  String get practiceTranslating => 'Tłumaczenie…';

  @override
  String get practiceShowTranscript => 'Pokaż transkrypcję';

  @override
  String get practiceTranslate => 'Przetłumacz';

  @override
  String get practiceHideText => 'Ukryj tekst';

  @override
  String get practiceTextLabel => 'Tekst';

  @override
  String get practiceStop => 'Zatrzymaj';

  @override
  String get practicePlayAll => 'Shadowing';

  @override
  String get practiceCompare => 'Porównaj';

  @override
  String get practiceRecord => 'Nagraj';

  @override
  String get practiceStopRecording => 'Zatrzymaj';

  @override
  String get practiceRecords => 'Nagrania';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Próby są przechowywane tylko na tym urządzeniu i nie są przesyłane.';

  @override
  String get practiceRecordsEmpty => 'Brak zapisanych prób dla tej frazy.';

  @override
  String get practiceRecordingProcessError =>
      'Podczas przetwarzania nagrania coś poszło nie tak.';

  @override
  String get practiceStartOver => 'Od początku';

  @override
  String get practiceTranscriptHidden => 'Transkrypcja ukryta';

  @override
  String get practiceListenCarefully => 'Słuchaj uważnie…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Tłumaczenie tej frazy jest teraz niedostępne.';

  @override
  String get practiceChooseTranslationLanguageTitle =>
      'Wybierz język tłumaczenia';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera przetłumaczy ćwiczenia ze słuchania na ten język i zapisze go w Twoim profilu na kolejne sesje.';

  @override
  String get practiceChangeTranslationLanguageTitle =>
      'Zmień język tłumaczenia';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Wybierz język, na który Bantera ma tłumaczyć. Nowy wybór zostanie zapisany w Twoim profilu.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Potwierdź język tłumaczenia';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera zapisze ten język w Twoim profilu i będzie go domyślnie używać do tłumaczeń w kolejnych ćwiczeniach ze słuchania.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Nie udało się zapisać języka tłumaczenia.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Nie znaleziono języków tłumaczenia dla tej transkrypcji.';

  @override
  String get practicePlayAllTitle => 'Shadowing';

  @override
  String get practicePlayAllDescription =>
      'Przerwa między frazami podczas shadowingu:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 s';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 s';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 fraza + 1 s';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 fraza + 2 s';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Powtórzenia każdej frazy';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Szukaj języków';

  @override
  String get practiceTranslationInstalled => 'Zainstalowany';

  @override
  String get practiceTranslationDownload => 'Pobierz';

  @override
  String get practiceStartOverTitle => 'Zacząć od początku?';

  @override
  String get practiceStartOverBody => 'Wrócić do pierwszej frazy?';

  @override
  String get practiceNextFromLastTitle => 'Przejść do pierwszej frazy?';

  @override
  String get practiceNextFromLastBody =>
      'To ostatnia fraza. Wrócić do pierwszej?';

  @override
  String get practiceGoToFirstCue => 'Przejdź do pierwszej frazy';

  @override
  String get practiceVideoOpenError =>
      'Nie udało się otworzyć wybranego wideo do ćwiczeń.';

  @override
  String get practiceAudioLoading => 'Wczytywanie audio…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Wczytywanie audio $percent%';
  }

  @override
  String get practiceAudioError =>
      'Nie udało się wczytać audio. Spróbuj ponownie.';

  @override
  String get compareRecordYourVersion => 'Nagraj swoją wersję';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Język transkrypcji: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Otwórz Ustawienia iPhone’a';

  @override
  String get comparePauseAttempt => 'Wstrzymaj próbę';

  @override
  String get comparePlayAttempt => 'Odtwórz próbę';

  @override
  String get compareYourTranscribedAttempt => 'Transkrypcja Twojej próby';

  @override
  String get compareHighlightHint =>
      'Wyróżnione są słowa, które Bantera rozpoznała inaczej.';

  @override
  String get compareUncertainHint =>
      'Słowa podkreślone kropkami zostały rozpoznane, ale Bantera nie miała pewności — sprawdź swoją wymowę.';

  @override
  String get compareTryAgain => 'Spróbuj ponownie';

  @override
  String get compareDone => 'Gotowe';

  @override
  String get compareStatusTranscribing =>
      'Transkrypcja Twojej próby na iPhonie…';

  @override
  String get compareStatusRecording =>
      'Nagrywanie… Stuknij ponownie, aby zatrzymać.';

  @override
  String get compareStatusSavedAttempt =>
      'Wyświetlana jest zapisana próba tej frazy. Możesz ją odtworzyć lub spróbować ponownie.';

  @override
  String get compareStatusReplayOrRetry =>
      'Możesz odtworzyć tę próbę lub powtórzyć frazę.';

  @override
  String get compareStatusTapToRecord =>
      'Stuknij, aby nagrać swoją wersję tej frazy.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera nie może teraz rozpocząć nagrywania.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera nie ma dostępu do nagrania.';

  @override
  String get compareNoTranscriptGenerated =>
      'Nie udało się utworzyć transkrypcji tej próby. Spróbuj ponownie bliżej mikrofonu.';

  @override
  String get compareRecentAttempts => 'Ostatnie próby';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera przechowuje Twoje próby na tym iPhonie, dzięki czemu możesz śledzić postępy w tej samej frazie.';

  @override
  String compareMatchedCount(int count) {
    return 'Zgodne: $count';
  }

  @override
  String compareDifferentCount(int count) {
    return 'Inne: $count';
  }

  @override
  String compareMissingCount(int count) {
    return 'Brakujące: $count';
  }

  @override
  String compareUncertainCount(int count) {
    return 'Niepewne: $count';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Dostęp aplikacji Bantera do mikrofonu jest wyłączony. Otwórz Ustawienia iPhone’a > Bantera > Mikrofon i włącz go, aby nagrać swoją wersję.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'Ten iPhone ogranicza obecnie dostęp aplikacji Bantera do mikrofonu. Aby go włączyć, sprawdź Czas przed ekranem, zarządzanie urządzeniem lub ustawienia systemowe.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Aby nagrać swoją wersję, potrzebny jest dostęp do mikrofonu. Jeśli prośba została wcześniej odrzucona, otwórz Ustawienia iPhone’a > Bantera > Mikrofon i włącz dostęp.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Dostęp aplikacji Bantera do rozpoznawania mowy jest wyłączony. Otwórz Ustawienia iPhone’a > Bantera > Rozpoznawanie mowy i włącz go, aby porównać nagranie.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'Ten iPhone ogranicza obecnie rozpoznawanie mowy w aplikacji Bantera. Aby je włączyć, sprawdź Czas przed ekranem, zarządzanie urządzeniem lub ustawienia systemowe.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Rozpoznawanie mowy jest teraz niedostępne na tym iPhonie.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Rozpoznawanie mowy nie jest dostępne na tym iPhonie dla tego języka ćwiczeń.';

  @override
  String get comparePlayAttemptTooltip => 'Odtwórz próbę';

  @override
  String get comparePauseAttemptTooltip => 'Wstrzymaj próbę';

  @override
  String get createWhatToday => 'Co chcesz dziś robić?';

  @override
  String get createPracticeVideo => 'Ćwicz z wideo';

  @override
  String get createYourMedia => 'Twoje materiały';

  @override
  String get createTryAgain => 'Spróbuj ponownie';

  @override
  String get createUploadedVideosEmptyHint =>
      'Tu pojawią się Twoje przesłane filmy — otwieraj je ponownie i ćwicz fraza po frazie.';

  @override
  String get createUploadingTips => 'Wskazówki dotyczące przesyłania';

  @override
  String get createUploadingTipsBody =>
      'Najlepiej sprawdza się audio krótsze niż 3 minuty. Czytelne napisy tworzą się automatycznie!';

  @override
  String get createOnThisIphone => 'Na tym iPhonie';

  @override
  String get createLocalVideosEmptyHint =>
      'Filmy, z którymi ćwiczysz lokalnie, zostaną zapisane na tym iPhonie, więc możesz je później otworzyć bez ponownej transkrypcji.';

  @override
  String get createOnDeviceBadge => 'Na urządzeniu';

  @override
  String get createSignInToLoadVideos =>
      'Zaloguj się ponownie, aby wczytać przesłane filmy.';

  @override
  String createVideoMetaCues(int count) {
    return 'Frazy: $count';
  }

  @override
  String get createPublicBadge => 'Publiczne';

  @override
  String get createPrivateBadge => 'Prywatne';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => 'Usunąć zapisane wideo?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera usunie „$title” z tego iPhone’a wraz z zapisanymi frazami transkrypcji.';
  }

  @override
  String get createDeleteMediaTitle => 'Usunąć materiał?';

  @override
  String createDeleteMediaBody(String title) {
    return 'Materiał „$title” zostanie trwale usunięty wraz z transkrypcją. Tej operacji nie można cofnąć.';
  }

  @override
  String get removeFromListTitle => 'Usunąć z listy?';

  @override
  String get removeFromListBody =>
      'Ten element zostanie usunięty z listy. Tej operacji nie można cofnąć.';

  @override
  String get editProfileChangeImage => 'Zmień zdjęcie profilowe';

  @override
  String get editProfileUploading => 'Przesyłanie…';

  @override
  String get editProfileNameLabel => 'Imię';

  @override
  String get editProfileNameHint => 'Jak Bantera ma wyświetlać Twoje imię?';

  @override
  String get editProfileSaveNameButton => 'Zapisz imię';

  @override
  String get editProfileSaving => 'Zapisywanie…';

  @override
  String get editProfileLanguagesSection => 'Języki';

  @override
  String get editProfileMyNativeLanguage => 'Mój język ojczysty';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Twój język ojczysty lub pierwszy';

  @override
  String get editProfileLearningLanguage => 'Język nauki';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'Język, który chcesz ćwiczyć';

  @override
  String get editProfileImageUpdated => 'Zaktualizowano zdjęcie profilowe.';

  @override
  String get editProfileNameUpdated => 'Zaktualizowano imię.';

  @override
  String get editProfileEnterName => 'Wpisz imię.';

  @override
  String get editProfileNameMaxLength => 'Użyj maksymalnie 80 znaków.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Nie udało się wczytać listy języków.';

  @override
  String get languagePickerNone => 'Brak';

  @override
  String get languagePickerClearSelection => 'Wyczyść wybór';

  @override
  String get languagePickerNoMatchingLanguages => 'Nie znaleziono języków.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return 'Liczba języków: $languages · Liczba akcentów: $accents';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Usunięto język ojczysty.';

  @override
  String get editProfileLearningLanguageCleared => 'Usunięto język nauki.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Ustawiono język ojczysty: $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Ustawiono język nauki: $language.';
  }

  @override
  String get profileLanguageSettings => 'Ustawienia języka';

  @override
  String get profileLearningLabel => 'Uczę się';

  @override
  String get profileNotSet => 'Nie ustawiono';

  @override
  String get uploadedDetailYourAudio => 'Twoje audio';

  @override
  String get uploadedDetailYourVideo => 'Twoje wideo';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Usunąć audio?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Audio i jego transkrypcja zostaną trwale usunięte. Tej operacji nie można cofnąć.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Usunąć wideo?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Wideo i jego transkrypcja zostaną trwale usunięte. Tej operacji nie można cofnąć.';

  @override
  String get uploadedDetailAiGenerated => 'Wygenerowane przez AI';

  @override
  String get uploadedDetailFileSize => 'Rozmiar pliku';

  @override
  String get uploadedDetailResolution => 'Rozdzielczość';

  @override
  String get uploadedDetailResolutionUnknown => 'Nieznana';

  @override
  String get uploadedDetailTranscribing => 'Transkrypcja…';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'Brak jeszcze fraz transkrypcji.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Twój przesłany klip do ćwiczeń. Liczba fraz w transkrypcji: $count.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Transkrypcja nie powiodła się. Używane są szacunkowe frazy.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'Transkrypcja nie zwróciła żadnych fraz.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Twój plik';

  @override
  String get aiGenLeaveTitle => 'Opuścić tę stronę?';

  @override
  String get aiGenLeaveBody =>
      'Audio wciąż się generuje. Jeśli teraz wyjdziesz, proces zostanie anulowany.';

  @override
  String get aiGenStay => 'Zostań';

  @override
  String get aiGenLeave => 'Wyjdź';

  @override
  String get aiGenLoadingTitle => 'Tworzymy Twoje audio…';

  @override
  String get aiGenLoadingSubtitle => 'Może to potrwać do minuty.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Przygotowywanie modelu mowy na urządzeniu';

  @override
  String get aiGenStepWritingDialogue => 'Pisanie dialogu';

  @override
  String get aiGenStepGeneratingAudio => 'Generowanie audio';

  @override
  String get aiGenStepAligningAudio => 'Synchronizowanie audio';

  @override
  String get aiGenStepTranscribing => 'Transkrypcja';

  @override
  String get aiGenStepCorrectingTranscript => 'Poprawianie transkrypcji';

  @override
  String get aiGenLanguageSection => 'Język';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Ustaw język nauki, aby włączyć generowanie';

  @override
  String get aiGenLoadingLanguage => 'Wczytywanie języka…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'Język „$language” nie jest obsługiwany przy generowaniu.';
  }

  @override
  String get aiGenScenarioSection => 'Scenariusz';

  @override
  String get aiGenScenarioOptionalHint =>
      'Opcjonalnie — nic nie zaznaczaj, aby wylosować scenariusz.';

  @override
  String get aiGenCustomScenarioHint => 'Opisz swój scenariusz…';

  @override
  String get aiGenDurationSection => 'Długość';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get aiGenGenerateButton => 'Generuj';

  @override
  String get aiGenOwnershipNotice =>
      'Wygenerowane tu audio staje się treścią społeczności Bantera — jest publicznie udostępniane jako materiał do ćwiczeń dla wszystkich uczących się.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Udostępnij to audio jako treść społeczności Bantera';

  @override
  String get aiGenOwnershipConfirmTitle =>
      'Udostępnić jako treść społeczności?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Anuluj';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Generuj';

  @override
  String get aiGenFooterNotice =>
      'AI napisze dialog dla dwóch osób i zamieni go w audio. Wynik zostanie zapisany jako publiczne audio do ćwiczeń.';

  @override
  String get aiScenarioCoffeeShop => 'Kawiarnia';

  @override
  String get aiScenarioLatestNews => 'Najnowsze wiadomości';

  @override
  String get aiScenarioAirportReunion => 'Spotkanie na lotnisku';

  @override
  String get aiScenarioGroceryStore => 'Sklep spożywczy';

  @override
  String get aiScenarioDoctorVisit => 'Wizyta u lekarza';

  @override
  String get aiScenarioJobInterview => 'Rozmowa o pracę';

  @override
  String get aiScenarioNewNeighbour => 'Nowy sąsiad';

  @override
  String get aiScenarioTechSupport => 'Pomoc techniczna';

  @override
  String get aiScenarioBirthdaySurprise => 'Urodzinowa niespodzianka';

  @override
  String get aiScenarioGymTips => 'Porady na siłowni';

  @override
  String get aiScenarioWeatherSmalltalk => 'Rozmowa o pogodzie';

  @override
  String get aiScenarioRestaurantOrder => 'Zamówienie w restauracji';

  @override
  String get aiScenarioBookRecommendation => 'Polecenie książki';

  @override
  String get aiScenarioBusDelay => 'Opóźniony autobus';

  @override
  String get aiScenarioMovieDebate => 'Dyskusja o filmie';

  @override
  String get aiScenarioCustom => 'Własny…';

  @override
  String get errorNetworkUnreachable =>
      'Nie można połączyć się z Bantera. Sprawdź połączenie z internetem.';

  @override
  String get errorNetworkCellularBlocked =>
      'Dane komórkowe są wyłączone dla aplikacji Bantera. W Ustawieniach otwórz Bantera i włącz Dane komórkowe albo połącz się z Wi-Fi.';

  @override
  String get errorTlsConnection =>
      'Nie udało się nawiązać bezpiecznego połączenia.';

  @override
  String get settingsRateAppPrompt =>
      'Podoba Ci się Bantera? Szybka ocena w App Store wiele dla nas znaczy.';

  @override
  String get settingsRateAppButton => 'Oceń w App Store';

  @override
  String get settingsSharePrompt =>
      'Znasz kogoś, kto uczy się języka? Poleć mu aplikację Bantera.';

  @override
  String get settingsShareButton => 'Poleć Bantera';

  @override
  String get settingsContactButton => 'Kontakt';

  @override
  String get localVideoDescription =>
      'Wybierz wideo ze Zdjęć i język, w którym mówią nagrane osoby, a iPhone przetranskrybuje je w tle, zanim zaczniesz ćwiczyć fraza po frazie.';

  @override
  String get localVideoStep1Title => '1. Wybierz wideo';

  @override
  String get localVideoChooseFromPhotos => 'Wybierz ze Zdjęć';

  @override
  String get localVideoChooseDifferent => 'Wybierz inne wideo';

  @override
  String get localVideoSelectedFileLabel => 'Wybrany plik';

  @override
  String get localVideoSizeLabel => 'Rozmiar';

  @override
  String get localVideoDurationLabel => 'Czas trwania';

  @override
  String get localVideoLongVideoWarning =>
      'To wideo trwa ponad 3 minuty, więc przygotowanie transkrypcji i tłumaczenia może potrwać dłużej.';

  @override
  String get localVideoStep2Title => '2. Język transkrypcji';

  @override
  String get localVideoChooseLanguagePlaceholder => 'Wybierz język nagrania';

  @override
  String get localVideoLanguageHint =>
      'Bantera zapamiętuje ostatnio wybrany język, a po rozpoczęciu ćwiczeń domyślnie ukrywa transkrypcję.';

  @override
  String get localVideoStep3Title => '3. Ćwicz';

  @override
  String get localVideoPreparing => 'Przygotowywanie...';

  @override
  String get localVideoPracticeHint =>
      'Bantera najpierw transkrybuje wideo na urządzeniu, a potem otwiera ćwiczenie ze słuchania fraza po frazie — bez przesyłania czegokolwiek.';

  @override
  String get localVideoStatusLongVideo =>
      'To dłuższe wideo, więc transkrypcja i przygotowanie mogą potrwać dłużej.';

  @override
  String get localVideoStatusTranscribing =>
      'Transkrypcja na urządzeniu i przygotowywanie fraz do ćwiczeń...';

  @override
  String get localVideoStatusSaving =>
      'Zapisywanie wideo w bibliotece ćwiczeń na urządzeniu...';

  @override
  String get localVideoStatusTranslationLong =>
      'Transkrypcja zakończona. Bantera przygotowuje też tłumaczenie na zapisany język, więc przy dłuższym wideo może to chwilę potrwać.';

  @override
  String get localVideoStatusTranslation =>
      'Transkrypcja zakończona. Przygotowywanie tłumaczenia na zapisany język...';

  @override
  String get localVideoPickerTitle => 'Wybierz język audio';

  @override
  String get savedCuesTitle => 'Zapisane frazy';

  @override
  String get savedCuesEmpty =>
      'Nie masz jeszcze zapisanych fraz. Podczas ćwiczeń stuknij ikonę zakładki, aby zapisać frazę.';

  @override
  String get savedCuesDeleteTooltip => 'Usuń zapisaną frazę';

  @override
  String get savedCuesDeleteConfirmTitle => 'Usunąć tę frazę?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Ta fraza zostanie usunięta z listy zapisanych.';

  @override
  String get savedCuesDeleteAllTooltip => 'Usuń wszystkie zapisane frazy';

  @override
  String get savedCuesDeleteAllConfirmTitle =>
      'Usunąć wszystkie zapisane frazy?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Wszystkie zapisane frazy zostaną trwale usunięte.';

  @override
  String get updateAlertTitle => 'Dostępna aktualizacja';

  @override
  String get updateAlertMessage =>
      'Dostępna jest nowa wersja aplikacji Bantera. Zaktualizuj ją teraz, aby korzystać z najnowszych funkcji i ulepszeń.';

  @override
  String get updateCurrentVersionLabel => 'Obecna wersja';

  @override
  String get updateAppStoreVersionLabel => 'Wersja w App Store';

  @override
  String get updateAlertUpdate => 'Aktualizuj';

  @override
  String get updateAlertLater => 'Później';

  @override
  String get checkForUpdateButton => 'Sprawdź aktualizacje';

  @override
  String get upToDateAlertTitle => 'Wszystko aktualne';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version to najnowsza wersja.';
  }

  @override
  String get sectionSupport => 'Pomoc';

  @override
  String get permissionActionAllow => 'Zezwól';

  @override
  String get audioLevelBeginner => 'Początkujący';

  @override
  String get audioLevelIntermediate => 'Średnio zaawansowany';

  @override
  String get audioLevelAdvanced => 'Zaawansowany';

  @override
  String get audioLevelAll => 'Wszystkie poziomy';

  @override
  String get audioLevelSelect => 'Wybierz poziom';

  @override
  String get audioLevelSection => 'Poziom';

  @override
  String get audioLevelRequired =>
      'Wybierz poziom przed wygenerowaniem nagrania.';

  @override
  String get wordActivityTitle => 'Moje osiągnięcia';

  @override
  String get wordActivityToday => 'Dzisiaj';

  @override
  String get wordActivityThisWeek => 'W tym tygodniu';

  @override
  String get wordActivityTotal => 'Łącznie';

  @override
  String get wordActivityListened => 'Odsłuchane słowa';

  @override
  String get wordActivitySpoken => 'Wypowiedziane słowa';

  @override
  String get wordActivityHint =>
      'Szacunek na podstawie transkrypcji. Powtórki są liczone ponownie.';

  @override
  String get dailyGoalTitle => 'Cel dzienny';

  @override
  String get dailyGoalSet => 'Ustaw cel dzienny';

  @override
  String get dailyGoalEdit => 'Edytuj cel';

  @override
  String get dailyGoalChoose => 'Wybierz cel dzienny';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes min dziennie';
  }

  @override
  String get dailyGoalHourPreset => '1 godz. / dzień';

  @override
  String get dailyGoalCustom => 'Własny';

  @override
  String get dailyGoalListeningTarget => 'Słowa słuchane dziennie';

  @override
  String get dailyGoalSpeakingTarget => 'Słowa wypowiadane dziennie';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Około $minutes min';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Łącznie około $minutes min';
  }

  @override
  String get dailyGoalTimeHint =>
      'Szacunek: 120 słuchanych i 60 wypowiadanych słów na minutę. Przerwy i tempo mogą wydłużyć czas. Cele są zapisane na tym urządzeniu dla Twojego konta.';

  @override
  String get dailyGoalValidation =>
      'Wpisz liczbę całkowitą od 0 do 100 000. Ustaw 0, aby nie wymagać celu.';

  @override
  String get dailyGoalRemove => 'Usuń cel';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Usunąć cel dzienny i jego przypomnienia? Liczniki słów pozostaną zapisane.';

  @override
  String get dailyGoalReached => 'Dzisiejsze cele osiągnięte';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target słów';
  }

  @override
  String get dailyGoalSaveFailed =>
      'Nie udało się zapisać celu. Spróbuj ponownie.';

  @override
  String get wordActivityShare => 'Udostępnij';

  @override
  String get wordActivityPreview => 'Podgląd';

  @override
  String wordActivityShareHeading(String language) {
    return 'Powiedz to.\nNa głos.';
  }

  @override
  String get wordActivitySavePhotos => 'Zapisz w Zdjęciach';

  @override
  String get wordActivitySaved => 'Zapisano w Zdjęciach';

  @override
  String get wordActivitySaveFailed =>
      'Nie udało się zapisać obrazu. Spróbuj ponownie.';

  @override
  String get wordActivityShareFailed =>
      'Nie udało się udostępnić obrazu. Spróbuj ponownie.';

  @override
  String get wordActivityPhotoPermission =>
      'Zezwól Banterze na dodawanie zdjęć w Ustawieniach i spróbuj ponownie.';

  @override
  String get wordActivityScanToJoin => 'Zeskanuj i ćwicz';

  @override
  String get dailyGoalNoRequirement => 'Brak wymaganego celu';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Uczę się: $language';
  }

  @override
  String get wordActivityLegacyLabel =>
      'Wcześniejsza aktywność (nieznany język)';

  @override
  String get saveLabel => 'Zapisz';

  @override
  String get wordActivityShareToNativeGroup =>
      'Udostępnij grupie języka ojczystego';

  @override
  String get wordActivitySentToGroup => 'Udostępniono w grupie';

  @override
  String get dailyGoalNotificationLabel => 'Przypomnienie o dziennym celu';

  @override
  String get dailyGoalNotificationHint =>
      'Przypomnij, jeśli dzienne cele nie zostały osiągnięte. Używa mojej strefy czasowej.';

  @override
  String get dailyGoalReminderTitle => 'Poćwicz dziś jeszcze trochę';

  @override
  String get dailyGoalReminderBody =>
      'Twoje dzienne cele nie zostały jeszcze osiągnięte. Ćwicz dalej słuchanie i mówienie.';

  @override
  String get dailyGoalNotificationTime => 'Godzina przypomnienia';

  @override
  String get dailyGoalRepeatLabel => 'Powtarzaj';

  @override
  String get dailyGoalRepeatNever => 'Nigdy';

  @override
  String get dailyGoalRepeatEveryDay => 'Codziennie';

  @override
  String get dailyGoalRepeatWeekdays => 'Dni robocze';

  @override
  String get dailyGoalRepeatWeekends => 'Weekendy';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Jedno przypomnienie o najbliższej wybranej godzinie, bez powtarzania.';

  @override
  String get discoverAllAccents => 'Wszystkie akcenty';

  @override
  String get wordActivityShareToday => 'Dzisiejsza praktyka';

  @override
  String get wordActivityShareSpokenToday => 'Dziś na głos';

  @override
  String wordActivityShareWordUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'słowa',
      many: 'słów',
      few: 'słowa',
      one: 'słowo',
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
      other: 'Także $countString usłyszanego słowa',
      many: 'Także $countString usłyszanych słów',
      few: 'Także $countString usłyszane słowa',
      one: 'Także $countString usłyszane słowo',
    );
    return '$_temp0';
  }

  @override
  String get wordActivityShareEncouragement =>
      'Każde wypowiedziane słowo się liczy.';

  @override
  String get wordActivityShareInvitation => 'Ćwiczmy razem. Mówmy śmiało.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dzisiaj odsłuchano $progress słowa',
      many: 'Dzisiaj odsłuchano $progress słów',
      few: 'Dzisiaj odsłuchano $progress słowa',
      one: 'Dzisiaj odsłuchano $progress słowo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'W tym tygodniu odsłuchano $progress słowa',
      many: 'W tym tygodniu odsłuchano $progress słów',
      few: 'W tym tygodniu odsłuchano $progress słowa',
      one: 'W tym tygodniu odsłuchano $progress słowo',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Łącznie odsłuchano $progress słowa',
      many: 'Łącznie odsłuchano $progress słów',
      few: 'Łącznie odsłuchano $progress słowa',
      one: 'Łącznie odsłuchano $progress słowo',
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
      other: 'Dzisiaj wypowiedziano $progress słowa',
      many: 'Dzisiaj wypowiedziano $progress słów',
      few: 'Dzisiaj wypowiedziano $progress słowa',
      one: 'Dzisiaj wypowiedziano $progress słowo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'W tym tygodniu wypowiedziano $progress słowa',
      many: 'W tym tygodniu wypowiedziano $progress słów',
      few: 'W tym tygodniu wypowiedziano $progress słowa',
      one: 'W tym tygodniu wypowiedziano $progress słowo',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Łącznie wypowiedziano $progress słowa',
      many: 'Łącznie wypowiedziano $progress słów',
      few: 'Łącznie wypowiedziano $progress słowa',
      one: 'Łącznie wypowiedziano $progress słowo',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String get wordActivityListening => 'Słuchanie';

  @override
  String get wordActivitySpeaking => 'Mówienie';

  @override
  String get wordActivityTrend => 'Przebieg ćwiczeń';

  @override
  String get wordActivitySevenDays => '7 dni';

  @override
  String get wordActivityThirtyDays => '30 dni';

  @override
  String get wordActivityWords => 'Słowa';

  @override
  String get wordActivityTrendEmpty => 'Brak zapisanych ćwiczeń w tym okresie.';

  @override
  String get wordActivityAllTime => 'Cały okres';

  @override
  String get profileLibraryTitle => 'Twoja biblioteka ćwiczeń';

  @override
  String get practiceHistoryTitle => 'Historia ćwiczeń';

  @override
  String get practiceHistorySubtitle => 'Sprawdź postępy i kontynuuj naukę';

  @override
  String get profileSavedMediaSubtitle => 'Zapisane nagrania audio i wideo';

  @override
  String get profileSavedCuesSubtitle => 'Powtórz zdania, które chcesz ćwiczyć';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return 'Odsłuchano $completed/$total fragmentów';
  }

  @override
  String get practiceHistoryEmpty => 'Tutaj zaczyna się kolejne ćwiczenie';

  @override
  String get practiceHistoryDeviceNote =>
      'Przećwicz lekcję, aby zobaczyć postępy. Historia jest zapisywana na tym urządzeniu.';

  @override
  String get practiceHistoryRemoveBody =>
      'Usunąć lekcję z historii i zresetować jej postępy oraz punkt wznowienia? Zapisane multimedia, zdania i sumy słów pozostaną.';

  @override
  String get practiceHistoryUnavailable =>
      'Tego materiału nie ma już na urządzeniu. Możesz usunąć go z historii.';

  @override
  String get aiSavedDialogues => 'Zapisane dialogi';

  @override
  String get aiSaveDialogue => 'Zapisz dialog';

  @override
  String get aiSaveDialogueConfirmTitle => 'Zapisać ten dialog?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Możesz wrócić do tej wiadomości z sekcji Zapisane dialogi.';

  @override
  String get aiUnsaveDialogue => 'Usuń z zapisanych dialogów';

  @override
  String get aiSavedDialoguesEmpty => 'Nie masz jeszcze zapisanych dialogów';

  @override
  String get aiDialogueYou => 'Ty';

  @override
  String get aiClearHistory => 'Wyczyść czat';

  @override
  String get aiClearHistoryBody =>
      'Usunąć wiadomości AI, dźwięk i pamięć rozmowy z tego urządzenia? Połączenie zostanie zakończone. Materiały, profil i zaplanowane połączenia pozostaną.';

  @override
  String get aiLocalHistory =>
      'Odebrana historia AI pozostaje na urządzeniu. Kontekst jest wysyłany do AI w celu odpowiedzi. Terminy i notatki przypomnień są na serwerze. Dźwięk jest przechowywany do odbioru lub anulowania, maksymalnie siedem dni.';

  @override
  String get aiSayingGoodbye => 'Pożegnanie';

  @override
  String get aiSend => 'Wyślij';

  @override
  String get aiPlayAudio => 'Odtwórz dźwięk';

  @override
  String get aiWelcome =>
      'Twój partner do nauki języka. Wyślij wiadomość głosową lub rozpocznij dziewięciominutową rozmowę głosową.';

  @override
  String get aiChatSubtitle => 'Wiadomości głosowe i rozmowy audio';

  @override
  String get aiRecordVoiceMessage => 'Nagraj wiadomość głosową';

  @override
  String get aiPrivacyNotice => 'Informacja o prywatności';

  @override
  String get aiUsageTitle => 'Jak korzystać';

  @override
  String get aiUsageBody =>
      'Przytrzymaj przycisk głosowy i puść, aby wysłać, albo dotknij mikrofonu, aby nagrać. Nagranie wysyła się automatycznie po 3 minutach. Ćwicz mówienie i słuchanie z Bantera AI w wybranym języku i akcencie.\n\nDotknij telefonu, aby rozpocząć 9-minutową rozmowę. AI przywita Cię jako pierwsza. W razie potrzeby dotknij Tłumacz przy wiadomości.\n\nPowiedz „Zadzwoń za 10 minut i przypomnij mi o ćwiczeniu angielskiego” lub podaj konkretną godzinę. Dodaj temat przypomnienia. Jeśli podasz tylko czas, AI zapyta o temat przed zaplanowaniem połączenia.\n\nWłącz powiadomienia o połączeniach na iPhonie i utrzymuj połączenie z Internetem. Odbierz telefon, aby usłyszeć przypomnienie. Połączenie może się opóźnić.\n\nPoproś o przypomnienie za dziesięć minut, aby otrzymać wiadomość głosową. Powiedz „Zadzwoń do mnie” tylko, jeśli chcesz połączenia. Godziny są w bieżącej strefie czasowej. Przypomnienia pozostają przez siedem dni.\n\nOdebrana historia AI pozostaje na urządzeniu. Kontekst jest wysyłany do AI w celu odpowiedzi. Terminy i notatki przypomnień są na serwerze. Dźwięk jest przechowywany do odbioru lub anulowania, maksymalnie siedem dni.';

  @override
  String get aiCallConfirmTitle => 'Rozpocząć rozmowę głosową?';

  @override
  String get aiCallConfirmBody =>
      'Rozmawiaj z Bantera AI przez maksymalnie 9 minut. AI przywita Cię jako pierwsza.';

  @override
  String get aiCallConfirmStart => 'Rozpocznij rozmowę';

  @override
  String get aiReplying => 'Bantera AI odpowiada…';

  @override
  String get aiRemindersTitle => 'Przypomnienia';

  @override
  String get aiReminderMessage => 'Wiadomość głosowa';

  @override
  String get aiReminderCall => 'Połączenie audio';

  @override
  String get aiReminderEmpty => 'Brak przypomnień';

  @override
  String get aiReminderCancelTitle => 'Anulować to przypomnienie?';

  @override
  String get aiReminderPending => 'Zaplanowane';

  @override
  String get aiReminderPreparing => 'W toku';

  @override
  String get aiReminderReady => 'Gotowe';

  @override
  String get aiReminderDelivered => 'Dostarczone';

  @override
  String get aiReminderCancelled => 'Anulowane';

  @override
  String get aiReminderMissedCall => 'Nieodebrane połączenie';

  @override
  String get aiReminderNoAnswerRecorded => 'Brak potwierdzenia odbioru';

  @override
  String get aiReminderFailed => 'Niedostarczone';

  @override
  String get aiReminderScheduleHelp =>
      'Poproś o przypomnienie za dziesięć minut, aby otrzymać wiadomość głosową. Powiedz „Zadzwoń do mnie” tylko, jeśli chcesz połączenia. Godziny są w bieżącej strefie czasowej. Przypomnienia pozostają przez siedem dni.';

  @override
  String get aiReplyInterrupted => 'Odpowiedź została przerwana.';

  @override
  String get aiWebSearching => 'Wyszukiwanie w sieci…';

  @override
  String get aiWebUnavailable => 'Wyszukiwanie niedostępne';

  @override
  String get aiWebSources => 'Źródła';

  @override
  String get aiWebSearchHelp =>
      'Poproś Bantera AI o wyszukanie informacji w sieci. Urządzenie wysyła zapytanie do DuckDuckGo, a fragmenty wyników do AI. Dotknij źródła, aby je otworzyć. Wyszukiwanie może być czasowo niedostępne.';

  @override
  String get aiImages => 'Obrazy';

  @override
  String get aiImagesSearching => 'Wyszukiwanie obrazów…';

  @override
  String get aiImagesUnavailable => 'Obrazy niedostępne. Spróbuj później.';

  @override
  String get aiImageShare => 'Zapisz lub udostępnij obraz';

  @override
  String get aiImagesHelp =>
      'Wyszukiwanie obrazów odbywa się na tym urządzeniu. Do wiadomości głosowej możesz dołączyć do 4 obrazów z Aparatu, Zdjęć lub Plików. Obrazy i głos są przesyłane przez Bantera do AI w celu przetworzenia; Bantera nie przechowuje tych obrazów na swoich serwerach. Kopie pozostają w historii czatu na tym urządzeniu. Dotknij obrazu, aby go powiększyć. Obrazy z internetu zawierają linki do źródeł i praw użytkowania.';

  @override
  String get aiImagesRights => 'Sprawdź prawa do wykorzystania u źródła';

  @override
  String get vocabTitle => 'Słownictwo';

  @override
  String get vocabAdd => 'Dodaj słowo';

  @override
  String get vocabEdit => 'Edytuj słowo';

  @override
  String get vocabRemove => 'Usunąć to słowo?';

  @override
  String get vocabWord => 'Słowo lub wyrażenie';

  @override
  String get vocabMeaning => 'Krótkie znaczenie';

  @override
  String get vocabExample => 'Przykład (opcjonalnie)';

  @override
  String get vocabRequired => 'Wypełnij to pole.';

  @override
  String get vocabSaved => 'zapisanych słów';

  @override
  String get vocabDue => 'Do powtórki';

  @override
  String get vocabAll => 'Wszystkie słowa';

  @override
  String get vocabNewest => 'Najnowsze';

  @override
  String get vocabOldest => 'Najstarsze';

  @override
  String get vocabLearned => 'Dodano';

  @override
  String get vocabReviewed => 'Powtórzono';

  @override
  String get vocabMarkReviewed => 'Oznacz jako powtórzone';

  @override
  String get vocabSearch => 'Szukaj słów lub znaczeń';

  @override
  String get vocabEmpty => 'Tutaj zaczyna się Twoje kolejne słowo';

  @override
  String get vocabNoMatches => 'Brak pasujących słów';

  @override
  String get vocabDuplicate => 'To słowo jest już zapisane.';

  @override
  String get vocabHelp =>
      'Poproś Bantera AI o zapisanie słowa, wyjaśnienie ostatniego lub powtórkę słownictwa. Tutaj też możesz dodawać i edytować słowa.';

  @override
  String get vocabPrivacy =>
      'Zapis tylko na tym urządzeniu. Wskazane słowa są udostępniane AI w celu odpowiedzi. Usunięcie historii czatu zachowuje słownictwo.';

  @override
  String get aiKeysTitle => 'Ustawienia klucza AI';

  @override
  String get aiKeysDescription =>
      'Dotyczy lekcji i rozmów głosowych Google. Zmiany dotyczą nowych żądań. Administrator zarządza dostępem i kluczem.';

  @override
  String get aiKeysRegular => 'Tylko zwykłe klucze';

  @override
  String get aiKeysFallback => 'Płatny klucz jako zapasowy';

  @override
  String get aiKeysPaidOnly => 'Tylko płatny klucz';

  @override
  String get aiAttachImages => 'Dołącz obrazy';

  @override
  String get aiAttachmentHint =>
      'Dodaj maksymalnie 4 obrazy, a następnie nagraj wiadomość głosową.';

  @override
  String get aiAttachmentLocked =>
      'Obrazy są zablokowane podczas nagrywania. Anuluj, aby je zmienić.';

  @override
  String get aiAttachmentError =>
      'Nie udało się dodać obrazu. Spróbuj mniejszego zdjęcia lub innego obrazu.';

  @override
  String get aiCamera => 'Aparat';

  @override
  String get aiPhotos => 'Zdjęcia';

  @override
  String get aiFiles => 'Pliki';

  @override
  String get aiRemoveImage => 'Usuń obraz';

  @override
  String get aiConsentTitle => 'Zezwolić na udostępnianie danych AI?';

  @override
  String get aiConsentIntro =>
      'Za Twoją zgodą Bantera przesyła poniższe dane przez swoje serwery dostawcom AI dla używanych funkcji.';

  @override
  String get aiConsentGoogle =>
      'Rozmowy, lekcje i przypomnienia: głos, transkrypcje, załączone obrazy, polecenia, odpowiednia historia czatu i podsumowania, imię, języki i poziom, aktywność nauki, zapisane lekcje i zwroty, wybrane słownictwo, strefa czasowa i szczegóły przypomnień. Google używa ich do rozumienia próśb i generowania osobistych odpowiedzi, tekstów lekcji i mowy. Google może też używać danych z bezpłatnego przetwarzania do ulepszania produktów i przeglądu przez ludzi. Nie udostępniaj informacji wrażliwych ani poufnych.';

  @override
  String get aiConsentCloudflare =>
      'Awatary: imię, wybrana płeć i języki. Okładki lekcji: tytuł i język. Cloudflare używa tych danych do generowania obrazów.';

  @override
  String get aiConsentChoice =>
      'Wysyłane są tylko potrzebne dane. „Nie teraz” pozwala korzystać z funkcji bez AI. Przyszłe udostępnianie na tym urządzeniu wyłączysz w Ustawienia > Udostępnianie danych AI.';

  @override
  String get aiConsentPolicy => 'Polityka prywatności';

  @override
  String get aiConsentDecline => 'Nie teraz';

  @override
  String get aiConsentAgree => 'Zgadzam się, kontynuuj';

  @override
  String get aiConsentSettings => 'Udostępnianie danych AI';

  @override
  String get aiConsentEnabled =>
      'Udostępnianie danych AI jest dozwolone na tym urządzeniu.';

  @override
  String get aiConsentDisabled =>
      'Udostępnianie danych AI jest wyłączone na tym urządzeniu.';

  @override
  String get aiConsentRevoke => 'Wyłącz udostępnianie AI';

  @override
  String get aiConsentExistingRequests =>
      'Wysłane prośby mogą zostać ukończone. Zaplanowane przypomnienia mogą działać dalej; zarządzaj nimi i anuluj je poniżej. Wyłączenie nie usuwa już wysłanych danych.';

  @override
  String get aiConsentSaveFailed =>
      'Nie udało się zapisać wyboru. Spróbuj ponownie.';

  @override
  String get aiConsentSearch =>
      'Wyszukiwanie stron lub obrazów z AI wysyła zapytania także do Microsoft Bing, DuckDuckGo lub Wikimedia Commons, a wyniki mogą być udostępniane Google.';

  @override
  String get navPractice => 'Ćwiczenia';

  @override
  String get quickInstruction => 'Posłuchaj, a potem odpowiedz na głos.';

  @override
  String get quickPreparing => 'Przygotowujemy ćwiczenie…';

  @override
  String get quickPreparingHint =>
      'Krótka rozmowa będzie za chwilę gotowa. Kolejne przygotujemy podczas ćwiczeń.';

  @override
  String get quickCue1 => 'Kwestia 1 · Posłuchaj';

  @override
  String get quickCue2 => 'Kwestia 2 · Twoja odpowiedź';

  @override
  String get quickSpeakHint =>
      'Dotknij, aby rozpocząć, i ponownie, aby sprawdzić. Możesz też przytrzymać podczas mówienia i puścić, aby sprawdzić.';

  @override
  String get quickSpeak => 'Dotknij lub przytrzymaj, aby odpowiedzieć';

  @override
  String get quickChecking => 'Sprawdzamy odpowiedź…';

  @override
  String get quickCorrect => 'Ta odpowiedź pasuje. Dobra robota.';

  @override
  String get quickIncorrect => 'Spróbuj drugiej odpowiedzi.';

  @override
  String get quickUnclear =>
      'Nie udało się usłyszeć wyraźnie. Spróbuj ponownie.';

  @override
  String get quickNext => 'Następne ćwiczenie';

  @override
  String get quickAgain => 'Powiedz ponownie';

  @override
  String get quickUnavailable =>
      'Przygotowanie trwa trochę dłużej. Spróbuj ponownie.';

  @override
  String get quickStart => 'Zacznij ćwiczyć';

  @override
  String get quickChooseLanguage =>
      'Wybierz język do nauki w sekcji Edytuj profil.';

  @override
  String get quickCallActive => 'Zakończ rozmowę przed ćwiczeniem.';

  @override
  String get goalCelebrationMessage =>
      'Dziś znalazł się czas na naukę języka. Każde słowo się liczy.';

  @override
  String get goalCelebrationContinue => 'Ćwicz dalej';

  @override
  String get quickHeard => 'To usłyszeliśmy';

  @override
  String get quickCompareReply => 'Porównaj z tą odpowiedzią';

  @override
  String get quickDifferenceHint =>
      'Wyróżnienia oznaczają różnice lub niepewnie rozpoznane słowa, a nie potwierdzone błędy wymowy.';

  @override
  String get quickRecognitionNote => 'Rozpoznawanie mowy może się mylić.';

  @override
  String get quickLevelsLink => 'Jak działają poziomy?';

  @override
  String get quickLevelsIntro =>
      'Każdy język zaczyna się od A0. Poziom dostosowuje się automatycznie w miarę ćwiczeń.';

  @override
  String get quickLevelsWindow =>
      'Po 12 ocenionych ćwiczeniach na obecnym poziomie sprawdzamy Twoje ostatnie 12 wyników.';

  @override
  String get quickLevelsUp => '10–12 poprawnych: poziom zaliczony.';

  @override
  String get quickLevelsStay => '5–9 poprawnych: poziom bez zmian.';

  @override
  String get quickLevelsDown => '0–4 poprawne: poziom niżej.';

  @override
  String get quickLevelsScoring =>
      'Liczy się tylko pierwsza wyraźnie rozpoznana odpowiedź w każdym ćwiczeniu. Niewyraźne nagrania i pominięte ćwiczenia nie są liczone.\n\nA1–C2: Ćwiczenia z tłumaczeniem nie liczą się do zmian poziomu. Wyniki bez tłumaczenia liczą się po przejściu do następnego ćwiczenia.';

  @override
  String get quickLevelsReset =>
      'Po zmianie poziomu zaczyna się nowa seria 12 ćwiczeń. A0 to najniższy poziom, a C2 najwyższy.';

  @override
  String get quickSkipTitle => 'Pominąć to ćwiczenie?';

  @override
  String get quickSkipMessage =>
      'To ćwiczenie nie zostało jeszcze poprawnie ukończone. Przejść do następnego?';

  @override
  String get quickSkipAction => 'Pomiń ćwiczenie';

  @override
  String get quickSetGoal => 'Ustaw cel';

  @override
  String get quickShowTranslation => 'Pokaż tłumaczenie';

  @override
  String get quickTranslationHint =>
      'Wyświetlenie tłumaczenia wyklucza to ćwiczenie ze zmian poziomu.';

  @override
  String get quickTranslationExcluded =>
      'Użyto tłumaczenia · To ćwiczenie nie zmieni twojego poziomu.';

  @override
  String get quickCompletedToday => 'Ukończone dzisiaj';

  @override
  String get quickChooseLevel => 'Wybierz poziom ćwiczeń';

  @override
  String quickCurrentLevel(String level) {
    return 'Obecny poziom: $level';
  }

  @override
  String get quickLevelLocked => 'Poziom jeszcze nieosiągnięty';

  @override
  String quickSwitchLevel(String level) {
    return 'Ćwiczyć na poziomie $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Osiągnij $level przez ćwiczenia, aby go odblokować. Twój obecny poziom to $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Twój poziom $current i postępy zostaną zachowane. Łatwiejsze ćwiczenia nie wpływają na zmiany poziomu. Możesz wrócić do $current w dowolnej chwili.';
  }

  @override
  String get quickReturnLevelBody =>
      'Kontynuuj na obecnym poziomie. Odpowiedzi bez tłumaczenia znów będą liczyć się do zmian poziomu.';

  @override
  String quickReviewMode(String level) {
    return 'Powtórka · Obecny poziom: $level';
  }

  @override
  String get quickA0Label => 'Od zera';

  @override
  String get quickA0Description =>
      'A0 to etap początkowy Bantera przed A1, inspirowany Pre-A1. Nie jest oficjalnym poziomem CEFR. Zacznij od pojedynczych słów i krótkich codziennych zwrotów.';

  @override
  String get quickA0Hint =>
      'Posłuchaj przykładów i sprawdź ich znaczenie, a potem odpowiedz. A0 zapewnia pomoc w nauce; liczy się pierwsza wyraźnie rozpoznana odpowiedź.';

  @override
  String get quickSave => 'Zapisz ćwiczenie';

  @override
  String get quickUnsave => 'Usuń z zapisanych';

  @override
  String get quickSaved => 'Zapisane ćwiczenia';

  @override
  String get quickSavedEmpty =>
      'Nie masz jeszcze zapisanych ćwiczeń. Podczas ćwiczenia wybierz „Zapisz ćwiczenie” z menu ….';

  @override
  String get quickSavedDeviceNote =>
      'Zapisane na tym urządzeniu dla Twojego konta. Posłuchaj ponownie pytania i odpowiedzi. Dźwięk wymaga połączenia z internetem.';

  @override
  String get quickSavedError =>
      'Nie udało się zaktualizować zapisanych ćwiczeń. Spróbuj ponownie.';

  @override
  String get leaderboardTitle => 'Ranking mówienia';

  @override
  String get leaderboardScope => 'Ostatnie 30 dni';

  @override
  String get leaderboardYourPosition => 'Twoja pozycja';

  @override
  String get leaderboardSpokenWords => 'wypowiedziane słowa';

  @override
  String get leaderboardOpen => 'Zobacz ranking';

  @override
  String get leaderboardError => 'Nie udało się odświeżyć. Spróbuj ponownie.';

  @override
  String get leaderboardLearner => 'Uczeń';

  @override
  String get leaderboardYou => 'Ty';

  @override
  String get leaderboardRefresh => 'Odśwież';

  @override
  String get leaderboardLoading => 'Ładowanie rankingu';

  @override
  String get leaderboardEncouragement =>
      'Każda rozmowa się liczy. Rozwijaj się we własnym tempie.';

  @override
  String get leaderboardUpdate =>
      'Nowy ranking jest gotowy. Odśwież, gdy zechcesz.';

  @override
  String get leaderboardEmpty =>
      'Brak aktywności w mówieniu. Zacznij od rozmowy.';

  @override
  String get leaderboardNoActivity =>
      'Mów w Ćwiczeniach lub Czatach, aby zdobyć pozycję.';

  @override
  String get leaderboardFootnote =>
      'Równe wyniki mają tę samą pozycję. Dziś i 29 poprzednich dni w UTC. Słowa offline pojawią się po synchronizacji.';

  @override
  String get leaderboardLegacy =>
      'Starsza aktywność zachowuje pierwotną datę. Nowa używa UTC.';

  @override
  String get leaderboardLoadMore => 'Wczytaj więcej';

  @override
  String quickLevelUpTitle(String level) {
    return 'Osiągasz poziom $level';
  }

  @override
  String get quickLevelUpBody =>
      'Ćwiczenia słuchania i mówienia przynoszą efekty. Z każdą rozmową zyskujesz więcej pewności siebie.';

  @override
  String get quickTranslationLanguageLabel => 'Język tłumaczenia';

  @override
  String get quickTranslationLanguageBody =>
      'Wybierz język tłumaczenia dla tego języka nauki. Zapamiętamy Twój wybór na tym urządzeniu.';

  @override
  String get quickTranslationFallbackBody =>
      'Tłumaczenie tego języka nauki na Twój język ojczysty jest niedostępne. Wybierz inny język. Zapamiętamy wybór dla tego języka nauki na tym urządzeniu.';

  @override
  String get quickTranslationDownloadTitle => 'Pobrać języki tłumaczenia?';

  @override
  String get quickTranslationDownloadBody =>
      'Telefon potrzebuje plików językowych do tłumaczenia. Ich pobranie wymaga połączenia z internetem.';

  @override
  String get quickTranslationPreparing =>
      'Przygotowywanie języków tłumaczenia…';

  @override
  String get quickTranslationChoosePrompt =>
      'Wybierz język tłumaczenia, aby kontynuować.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Pobierz języki tłumaczenia, aby kontynuować.';

  @override
  String practiceExplainTitle(String word) {
    return 'Wyjaśnić „$word” z Bantera AI?';
  }

  @override
  String get practiceExplainAction => 'Zapytaj AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Wyjaśnij „$word” w tym zdaniu: $sentence';
  }

  @override
  String get aiVideosSearching => 'Szukanie filmów…';

  @override
  String get aiVideosUnavailable =>
      'Nie znaleziono filmów. Spróbuj ponownie później.';

  @override
  String get aiPlayVideo => 'Odtwórz film';

  @override
  String get aiVideoEmbedUnavailable =>
      'Nie można odtworzyć tego filmu tutaj. Otwórz go w przeglądarce.';

  @override
  String get aiOpenVideoBrowser => 'Otwórz w przeglądarce';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Prędkość odtwarzania: $speed×. Dotknij, aby zmienić.';
  }

  @override
  String get quickPauseAudio => 'Wstrzymaj dźwięk';

  @override
  String get quickResumeAudio => 'Wznów dźwięk';

  @override
  String get quickClearSavedTitle => 'Usunąć wszystkie zapisane ćwiczenia?';

  @override
  String get quickClearSavedBody =>
      'Usunąć z tego urządzenia wszystkie ćwiczenia zapisane dla tego konta?';

  @override
  String get practicePronunciation => 'Wymowa';

  @override
  String get practicePronunciationPreparing => 'Przygotowywanie wymowy…';

  @override
  String get practicePronunciationUnavailable =>
      'Wymowa jest teraz niedostępna.';

  @override
  String get practicePronunciationSaveFailed =>
      'Nie udało się zapisać ustawienia wymowy.';

  @override
  String get practiceReleaseToCheck => 'Puść, aby sprawdzić';

  @override
  String get practiceTapToCheck => 'Dotknij, aby sprawdzić';

  @override
  String get practiceMicStarting => 'Uruchamianie mikrofonu…';

  @override
  String get quickLevelStateLocked => 'Zablokowany';

  @override
  String get quickLevelPracticing => 'W trakcie nauki';

  @override
  String get quickLevelPassed => 'Zaliczony';

  @override
  String get quickLevelStatesExplanation =>
      'Zaczynasz od A0. Co najmniej 10 poprawnych odpowiedzi w ostatnich 12 ocenianych ćwiczeniach zalicza poziom i odblokowuje następny. Dotarcie do C2 tylko go odblokowuje; do ukończenia nadal potrzeba 10 poprawnych odpowiedzi na 12. Zaliczone poziomy pozostają zaliczone, nawet gdy zalecana jest powtórka łatwiejszego poziomu.';

  @override
  String get storageTitle => 'Pamięć i pamięć podręczna';

  @override
  String get storageMeasured => 'Zapisane na tym urządzeniu';

  @override
  String get storageClearable => 'Można bezpiecznie usunąć';

  @override
  String get storageClear => 'Wyczyść pamięć podręczną';

  @override
  String get storageKeep => 'Pozostaje na urządzeniu';

  @override
  String get storageImages => 'Zdjęcia i obrazy';

  @override
  String get storageSnapshots => 'Ranking i ostatnie ćwiczenie';

  @override
  String get storageTemporaryAudio => 'Tymczasowe nagrania ćwiczeń';

  @override
  String get storageAiChats => 'Czaty AI i nagrania';

  @override
  String get storageDm => 'Wiadomości prywatne i nagrania';

  @override
  String get storagePractice => 'Zapisane ćwiczenia i pobrane pliki';

  @override
  String get storageOther => 'Ustawienia i inne pliki lokalne';

  @override
  String get storageScope =>
      'Liczone są tylko dostępne pliki aplikacji. Instalacja aplikacji i modele językowe systemu nie są uwzględnione. Używane pliki mogą pozostać w pamięci podręcznej.';

  @override
  String get storageClearExplanation =>
      'Usunąć pliki pamięci podręcznej, które można odzyskać? Obrazy i ćwiczenia można pobrać ponownie. Nagrania, rozmowy, zapisane ćwiczenia, pobrane pliki i ustawienia pozostaną.';

  @override
  String get storagePrivacy =>
      'W miarę możliwości zapisujemy dane na urządzeniu. Żądania AI, wiadomości, przesyłanie i synchronizacja postępów nadal wysyłają dane niezbędne dla tych funkcji. Czyszczenie pamięci podręcznej nie usuwa konta ani danych z serwera.';

  @override
  String get storageError =>
      'Nie można odczytać lub usunąć części danych. Spróbuj ponownie.';

  @override
  String storageManageAi(String action) {
    return 'Aby je wyczyścić, otwórz menu czatu AI i wybierz „$action”.';
  }

  @override
  String storageManageDm(String action) {
    return 'Aby je usunąć, otwórz menu rozmowy i wybierz „$action”.';
  }

  @override
  String get storageManagePractice =>
      'Aby usunąć zapisane ćwiczenia lub pobrane pliki, usuń odpowiednie zapisane elementy.';

  @override
  String get aiClearAudioTitle => 'Tylko audio';

  @override
  String get aiClearAudioBody =>
      'Usuń swoje nagrania i dźwięk AI. Zachowaj wiadomości, transkrypcje i obrazy.';

  @override
  String get aiClearAllTitle => 'Wszystkie wiadomości i audio';

  @override
  String get aiClearAllBody =>
      'Usuń wiadomości, transkrypcje, nagrania i załączniki tego czatu.';

  @override
  String get aiKeepSummary => 'Zachowaj ostatnie podsumowanie';

  @override
  String get aiKeepSummaryBody =>
      'Zachowaj ostatnie podsumowanie jako pamięć AI. Może nie obejmować najnowszych wiadomości.';

  @override
  String get aiNoSummary => 'Brak zapisanego podsumowania.';

  @override
  String aiClearFreed(String size) {
    return 'Szacowane zwolnione miejsce: $size';
  }

  @override
  String get aiClearNotice =>
      'Trwająca rozmowa z AI zostanie zakończona. Słownictwo i zaplanowane przypomnienia pozostaną bez zmian.';

  @override
  String get clearAllLabel => 'Usuń wszystko';

  @override
  String get aiRemindersClearBody =>
      'Usunąć wszystkie przypomnienia, także zaplanowane? Oczekujące przypomnienia zostaną anulowane na serwerze.';

  @override
  String get aiRemindersRetained =>
      'Niektórych przypomnień nie usunięto. Nie można tu anulować połączenia, które już dzwoni.';

  @override
  String get vocabClearBody =>
      'Usunąć wszystkie zapisane słowa i postępy powtórek, również słowa ukryte filtrem? Tej czynności nie można cofnąć.';

  @override
  String get vocabReviewHelpTitle => 'Dlaczego powtarzać słowa?';

  @override
  String get vocabReviewHelpBody =>
      'Wspomnienia z czasem słabną. Powtarzanie słów w odstępach może pomóc zapamiętać je na dłużej. To metoda powtórek rozłożonych w czasie.';

  @override
  String get leaderboardRollingFootnote =>
      'Okresy kończą się w chwili ostatniego odświeżenia. Godziny są lokalne. Słowa offline pojawią się po synchronizacji. Starsze wersje aplikacji mogą pomijać aktywność na początku i końcu okresu, ponieważ nie zapisywały dokładnego czasu.';

  @override
  String get leaderboardPeriodFootnote =>
      'Równe wyniki zajmują to samo miejsce. Daty są w UTC. Słowa offline pojawiają się po synchronizacji.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Otworzyć prywatny czat z $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Ta wiadomość zostanie usunięta tylko z tego urządzenia. Kopia drugiej osoby pozostanie.';

  @override
  String get adminDeletePractice => 'Usuń ćwiczenie';

  @override
  String get adminDeleteDialogue => 'Usuń dialog';

  @override
  String get adminDeleteContentBody =>
      'Usunąć tę treść z serwera dla wszystkich? Nie można tego cofnąć. Pobrane kopie mogą pozostać na urządzeniach.';

  @override
  String get widgetAdd => 'Dodaj widżet';

  @override
  String get widgetSuggestionTitle => 'Miej postępy na oku';

  @override
  String get widgetSuggestionBody =>
      'Zobacz swój cel dzienny i pozycję w rankingu na ekranie początkowym.';

  @override
  String get widgetHowTo => 'Jak dodać widżet';

  @override
  String get widgetNotNow => 'Nie teraz';

  @override
  String get widgetHideTitle => 'Ukryć sugestię widżetu?';

  @override
  String get widgetHideBody => 'Instrukcje nadal będą dostępne w Ustawieniach.';

  @override
  String get widgetDontShowAgain => 'Nie pokazuj ponownie';

  @override
  String get widgetSaveFailed =>
      'Nie udało się zapisać wyboru. Spróbuj ponownie.';

  @override
  String get widgetSmall => 'Mały';

  @override
  String get widgetMedium => 'Średni';

  @override
  String get widgetLarge => 'Duży';

  @override
  String get widgetExtraLarge => 'Bardzo duży';

  @override
  String get widgetStepHold =>
      'Na ekranie początkowym dotknij pustego miejsca i przytrzymaj, aż aplikacje zaczną drżeć.';

  @override
  String get widgetStepEdit =>
      'Wybierz Edytuj → Dodaj widżet. W starszych wersjach iOS lub iPadOS stuknij przycisk +.';

  @override
  String get widgetStepSearch =>
      'Wyszukaj Bantera i wybierz widżet codziennych ćwiczeń.';

  @override
  String get widgetStepAdd =>
      'Przesuń, aby wybrać rozmiar, stuknij Dodaj widżet, a następnie Gotowe.';

  @override
  String get widgetPreviewDescription =>
      'Podgląd rzeczywistego widżetu z przykładowymi postępami.';

  @override
  String get widgetPreviewRetry => 'Odśwież podgląd';

  @override
  String get widgetLocalNote =>
      'Dodaj widżet z ekranu początkowego. Bantera sprawdza jego konfigurację po powrocie, ale nie śledzi, jak często go oglądasz.';

  @override
  String leaderboardPeriodScope(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ostatnie $days dni',
      many: 'Ostatnie $days dni',
      few: 'Ostatnie $days dni',
      one: 'Ostatni $days dzień',
    );
    return '$_temp0';
  }

  @override
  String get leaderboardNativeLanguage => 'Język ojczysty';

  @override
  String get leaderboardLearningLanguage => 'Uczony język';

  @override
  String get leaderboardIpCountry => 'Kraj adresu IP';

  @override
  String get practiceSpeakCorrectReply =>
      'Część 2 · Powiedz poprawną odpowiedź';

  @override
  String get practiceFirstAnswerHint => 'Powiedz poprawną odpowiedź na głos.';

  @override
  String get aiClearSavedDialoguesTitle => 'Usunąć wszystkie zapisane dialogi?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Usunąć wszystkie zakładki? Oryginalne wiadomości i nagrania pozostaną w rozmowie.';

  @override
  String get aiUnsaveDialogueBody =>
      'Usunąć tę zakładkę? Oryginalna wiadomość i nagranie pozostaną w rozmowie.';

  @override
  String get vocabReviewScheduleTitle => 'Twój plan powtórek';

  @override
  String get vocabReviewScheduleBody =>
      'Pierwsza powtórka: 1 dzień po zapisaniu.\nPotem odczekaj 3 → 7 → 14 → 30 dni między powtórkami. Następnie powtarzaj co 30 dni.';

  @override
  String get vocabReviewDueNote =>
      'Termin powtórki oznacza, że nadszedł zaplanowany dzień, a nie że słowo zostało zapomniane.';

  @override
  String get vocabReviewIllustration =>
      'Ilustracja, a nie pomiar Twojej pamięci.';

  @override
  String get vocabReviewMemory => 'Pamięć';

  @override
  String get vocabReviewTime => 'Czas';

  @override
  String get vocabReviewWith => 'Z powtórkami';

  @override
  String get vocabReviewWithout => 'Bez powtórek';

  @override
  String get vocabReviewGotIt => 'Rozumiem';

  @override
  String get aiClearConfirmKeepSummary =>
      'Trwale usunąć wszystkie wiadomości, transkrypcje, nagrania i załączniki z tego czatu? Ostatnie podsumowanie zostanie zachowane. Tej operacji nie można cofnąć.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Trwale usunąć wszystkie wiadomości, transkrypcje, nagrania, załączniki i ostatnie podsumowanie z tego czatu? Tej operacji nie można cofnąć.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Usunąć wszystkie Twoje nagrania i nagrania AI z tego czatu? Wiadomości, transkrypcje, obrazy i podsumowanie pozostaną. Usuniętych nagrań nie można przywrócić.';

  @override
  String get aiWaitingForReply => 'Oczekiwanie na AI…';

  @override
  String get aiCheckingVocabulary => 'Sprawdzanie Twojego słownictwa…';

  @override
  String get rolePlayPause => 'Pauza';

  @override
  String get rolePlayAdjust => 'Dostosuj kolejność wypowiedzi';

  @override
  String get rolePlayAdjustHint =>
      'Zaznacz każdy wiersz, w którym zmienia się rozmówca.';

  @override
  String get rolePlayTitle => 'Odgrywanie ról';

  @override
  String get rolePlayChooseRole => 'Wybierz swoją rolę';

  @override
  String get rolePlayChooseRoleDescription =>
      'Czytajcie na zmianę długie kwestie. Bantera odtwarza pozostałe kwestie dialogu.';

  @override
  String get rolePlayFirstRole => 'Mów jako pierwszy';

  @override
  String get rolePlaySecondRole => 'Mów jako drugi';

  @override
  String get rolePlaySave => 'Zapisz to nagranie na tym urządzeniu';

  @override
  String get rolePlayHistory => 'Historia odgrywania ról';

  @override
  String get rolePlayEmptyHistory => 'Brak zapisanych nagrań dla tej lekcji.';

  @override
  String get rolePlaySaving => 'Zapisywanie nagrania…';

  @override
  String get rolePlaySaveError => 'Nie udało się zapisać nagrania.';

  @override
  String get rolePlayReview => 'Odsłuchaj nagranie';

  @override
  String get rolePlayDeleteRecording => 'Usunąć to nagranie?';

  @override
  String get rolePlayStart => 'Zacznij odgrywanie ról';

  @override
  String get rolePlayYourTurn => 'Twoja kolej';

  @override
  String get rolePlayPartnerTurn => 'Kolej Bantery';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Kwestia $cue z $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent% zgodności';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Przeczytaj całą kwestię z dopasowaniem co najmniej $percent%.';
  }

  @override
  String get rolePlaySkip => 'Pomiń';

  @override
  String get rolePlaySkipped => 'Pominięto';

  @override
  String get rolePlayListening => 'Mikrofon włączony · Mów teraz';

  @override
  String get rolePlayGettingReady => 'Przygotowywanie…';

  @override
  String get rolePlayTryAgain => 'Spróbuj ponownie';

  @override
  String get rolePlayRetryLine => 'Powiedz tę kwestię jeszcze raz.';

  @override
  String get rolePlayCongratulations => 'Gratulacje!';

  @override
  String get rolePlayComplete => 'Dialog zakończony';

  @override
  String get rolePlayPlaybackError => 'Nie udało się odtworzyć tej kwestii.';

  @override
  String get rolePlayRecognitionError =>
      'Nie udało się rozpoznać mowy. Sprawdź dostęp do mikrofonu i spróbuj ponownie.';

  @override
  String get rolePlayReplay => 'Zagraj ponownie';

  @override
  String get rolePlayFinish => 'Gotowe';

  @override
  String get rolePlayHeard => 'Rozpoznana wypowiedź';
}
