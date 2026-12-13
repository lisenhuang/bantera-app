// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Практика языка — фраза за фразой.';

  @override
  String get authContinueWithApple => 'Продолжить с Apple';

  @override
  String get authContinueWithGoogle => 'Продолжить с Google';

  @override
  String get authAppleUnavailable =>
      'Вход с Apple недоступен на этом устройстве.';

  @override
  String get authOrSignInEmail => 'или войди по email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authSigningIn => 'Вход...';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authSignInWithEmail => 'Войти по email';

  @override
  String get validationEnterEmail => 'Введи email.';

  @override
  String get validationValidEmail => 'Введи корректный email.';

  @override
  String get validationEnterPassword => 'Введи пароль.';

  @override
  String get onboardingTitle => 'Настрой профиль';

  @override
  String get onboardingSubtitle =>
      'Так Bantera сможет подстроить практику и чаты под тебя.';

  @override
  String get onboardingNameTitle => 'Как тебя называть?';

  @override
  String get onboardingNameSubtitle =>
      'Мы взяли имя из твоего аккаунта Apple. Можешь изменить его прямо сейчас.';

  @override
  String get onboardingClearName => 'Очистить имя';

  @override
  String get onboardingNativeLanguageTitle => 'Какой у тебя родной язык?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera использует его для перевода и языковых групп.';

  @override
  String get onboardingLearningLanguageTitle => 'Какой язык ты изучаешь?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'От него зависят материалы для практики и учебные группы.';

  @override
  String get onboardingAvatarTitle => 'Добавь фото профиля';

  @override
  String get onboardingAvatarSubtitle =>
      'Выбери фото или продолжи — Bantera создаст аватар за тебя.';

  @override
  String get onboardingAvatarGenderTitle => 'Создание фото профиля';

  @override
  String get onboardingAvatarGenderBody =>
      'Выбери, каким Bantera создаст твой аватар. Мы не сохраняем этот выбор — он нужен только для этого изображения.';

  @override
  String get onboardingAvatarGenderMale => 'Мужской';

  @override
  String get onboardingAvatarGenderFemale => 'Женский';

  @override
  String get onboardingChoosePhoto => 'Выбрать фото';

  @override
  String get onboardingChangePhoto => 'Сменить фото';

  @override
  String get onboardingUseGeneratedAvatar => 'Использовать созданный аватар';

  @override
  String get onboardingUseCurrentPhoto => 'Оставить текущее фото';

  @override
  String get onboardingChooseLanguage => 'Выбери язык';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingFinish => 'Готово';

  @override
  String get onboardingLoadingProfile => 'Загрузка профиля...';

  @override
  String get onboardingSavingProfile => 'Сохранение профиля...';

  @override
  String get onboardingLoadFailed => 'Что-то пошло не так. Попробуй ещё раз.';

  @override
  String get onboardingSearchHint => 'Поиск языков…';

  @override
  String get onboardingRetry => 'Повторить';

  @override
  String get onboardingNoMatching => 'Языки не найдены.';

  @override
  String get onboardingFailedSave => 'Не удалось сохранить.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get sectionAppearance => 'Оформление';

  @override
  String get sectionAccount => 'Аккаунт';

  @override
  String get sectionRateAndShare => 'Оценить и поделиться';

  @override
  String get sectionLanguage => 'Язык интерфейса';

  @override
  String get sectionPermissions => 'Разрешения';

  @override
  String get sectionNotifications => 'Уведомления';

  @override
  String get languageSectionSubtitle =>
      'Выбери язык приложения. «Системный» — как в настройках устройства.';

  @override
  String get themeLabel => 'Тема';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeSystem => 'Системная';

  @override
  String get languageEnglish => 'Английский';

  @override
  String get languageChineseSimplified => 'Китайский (упрощённый)';

  @override
  String get languageKorean => 'Корейский';

  @override
  String get languageJapanese => 'Японский';

  @override
  String get signedOutLabel => 'Вход не выполнен';

  @override
  String get noActiveSession => 'Нет активного сеанса Bantera';

  @override
  String signedInWith(String provider) {
    return 'Вход через $provider';
  }

  @override
  String get editProfile => 'Редактировать профиль';

  @override
  String get more => 'Ещё';

  @override
  String get appPermissionsTitle => 'Разрешения приложения';

  @override
  String get appPermissionsSubtitle =>
      'Проверь, к чему Bantera имеет доступ на этом устройстве.';

  @override
  String get permissionsIntro =>
      'Bantera использует эти настройки устройства для записи, сравнения речи и доступа к сети.';

  @override
  String get permissionsOpenSettings => 'Открыть настройки iPhone';

  @override
  String get permissionsRefresh => 'Обновить';

  @override
  String get permissionMicrophoneTitle => 'Микрофон';

  @override
  String get permissionMicrophoneDescription =>
      'Запись попыток и голосовых сообщений.';

  @override
  String get permissionSpeechTitle => 'Распознавание речи';

  @override
  String get permissionSpeechDescription =>
      'Расшифровка записей и голосовых сообщений.';

  @override
  String get permissionMobileDataTitle => 'Сотовые данные';

  @override
  String get permissionMobileDataDescription =>
      'Использовать Bantera, когда iPhone не подключён к Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Разрешено';

  @override
  String get permissionStatusLimited => 'Ограничено';

  @override
  String get permissionStatusNotAllowed => 'Не разрешено';

  @override
  String get permissionStatusUnknown => 'Неизвестно';

  @override
  String get signOut => 'Выйти';

  @override
  String get signOutDialogTitle => 'Выйти?';

  @override
  String get signOutDialogBody =>
      'Чтобы пользоваться аккаунтом, нужно будет войти снова.';

  @override
  String get cancel => 'Отмена';

  @override
  String get closeLabel => 'Закрыть';

  @override
  String get longerDialogues => 'Длинные диалоги';

  @override
  String get navDiscover => 'Диалоги';

  @override
  String get navCreate => 'Создать';

  @override
  String get navProfile => 'Профиль';

  @override
  String get navGoal => 'Цель';

  @override
  String get chatsTitle => 'Чаты';

  @override
  String get chatNoChatsYet => 'Чатов пока нет.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Скрыть людей с таким же родным языком';

  @override
  String get chatOnlineSection => 'В сети';

  @override
  String get chatDirectMessagesSection => 'Личные';

  @override
  String chatAudioDuration(String duration) {
    return 'Аудио $duration';
  }

  @override
  String get chatEnableNotifications => 'Включить уведомления';

  @override
  String get chatMuteNotifications => 'Выключить уведомления';

  @override
  String get chatBlockUser => 'Заблокировать';

  @override
  String get chatDeleteDm => 'Удалить чат';

  @override
  String get chatCall => 'Звонок';

  @override
  String get chatStartAudioCall => 'Аудиозвонок';

  @override
  String get chatStartVideoCall => 'Видеозвонок';

  @override
  String get chatAudioCalling => 'Аудиовызов...';

  @override
  String get chatVideoCalling => 'Видеовызов...';

  @override
  String get chatAudioIncoming => 'Входящий аудиозвонок';

  @override
  String get chatVideoIncoming => 'Входящий видеозвонок';

  @override
  String get chatCallConnecting => 'Соединение...';

  @override
  String get chatCallAccept => 'Принять';

  @override
  String get chatCallDecline => 'Отклонить';

  @override
  String get chatCallEnd => 'Завершить';

  @override
  String get chatCallMute => 'Выкл. звук';

  @override
  String get chatCallUnmute => 'Вкл. звук';

  @override
  String get chatCallSpeaker => 'Динамик';

  @override
  String get chatCallCamera => 'Камера';

  @override
  String get chatCallSwitchCamera => 'Сменить';

  @override
  String get chatCallIssueTitle => 'Проблема со звонком';

  @override
  String get chatCallMicrophoneDenied =>
      'Чтобы позвонить, Bantera нужен доступ к микрофону.';

  @override
  String get chatCallMicrophoneSettings =>
      'Доступ к микрофону для Bantera выключен. Открой Настройки и включи его для звонков.';

  @override
  String get chatCallCameraDenied =>
      'Для видеозвонка Bantera нужен доступ к камере.';

  @override
  String get chatCallCameraSettings =>
      'Доступ к камере для Bantera выключен. Открой Настройки и включи его для видеозвонков.';

  @override
  String get chatCallBusy => 'Этот пользователь уже разговаривает.';

  @override
  String get chatCallUnavailable =>
      'Этот пользователь сейчас не может ответить.';

  @override
  String get chatCallNetworkRestricted =>
      'В этой сети звонок не соединяется. Попробуй Wi-Fi или другую сеть.';

  @override
  String get chatCallFailed => 'Не удалось начать звонок. Попробуй ещё раз.';

  @override
  String get chatGroupReady => 'Группа готова к голосовым сообщениям.';

  @override
  String get chatHoldToStartDm => 'Удерживай, чтобы записать и начать чат.';

  @override
  String get chatNoGroupAudio => 'В группе пока нет аудио.';

  @override
  String get chatNoDmAudio => 'В этом чате пока нет аудио.';

  @override
  String get chatSendingAudio => 'Отправка аудио...';

  @override
  String get chatRecordingReleaseToSend => 'Запись... отпусти, чтобы отправить';

  @override
  String get chatHoldToRecordAudio => 'Удерживай для записи';

  @override
  String get chatTapOrHoldToRecordAudio => 'Нажмите или удерживайте для записи';

  @override
  String get chatTapToSendAudio => 'Нажмите для отправки';

  @override
  String get chatRecordingStatus => 'Запись...';

  @override
  String get chatGroupLabel => 'Группа';

  @override
  String get chatNotificationsEnabledForDm =>
      'Уведомления для этого чата включены.';

  @override
  String get chatNotificationsMutedForDm =>
      'Уведомления для этого чата выключены.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Заблокировать $user?';
  }

  @override
  String get chatBlockUserBody =>
      'Вы перестанете видеть друг друга в личных и общих групповых сообщениях, пока ты не разблокируешь пользователя.';

  @override
  String chatBlockUserSuccess(String user) {
    return 'Пользователь $user заблокирован.';
  }

  @override
  String get chatBlockUserFailed =>
      'Не удалось заблокировать пользователя. Попробуй ещё раз.';

  @override
  String get chatDeleteMessage => 'Удалить сообщение';

  @override
  String get chatDeleteMessageTitle => 'Удалить сообщение?';

  @override
  String get chatDeleteMessageBody =>
      'Сообщение будет удалено у всех участников чата. Это действие нельзя отменить.';

  @override
  String get chatDeleteMessageSuccess => 'Сообщение удалено';

  @override
  String get chatDeleteMessageFailed =>
      'Не удалось удалить сообщение. Попробуй ещё раз.';

  @override
  String get chatDeleteDmTitle => 'Удалить этот чат?';

  @override
  String get chatDeleteDmBody =>
      'Чат исчезнет только из твоего списка. Новое сообщение может вернуть его.';

  @override
  String get chatMicrophoneRequiredTitle => 'Нужен микрофон';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Для записи аудио в чате Bantera нужен доступ к микрофону. Включи его в Настройках.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Для записи аудио в чате Bantera нужен доступ к микрофону.';

  @override
  String get chatGroupNotReady => 'Группа ещё не готова.';

  @override
  String get chatMessageAction => 'Написать';

  @override
  String get chatRetranscribe => 'Расшифровать заново';

  @override
  String get chatTranscribe => 'Расшифровать';

  @override
  String get chatTranscribingOnDevice => 'Расшифровка на iPhone...';

  @override
  String get chatTranscriptionFailed =>
      'Не удалось расшифровать. Попробуй ещё раз.';

  @override
  String get chatTranslate => 'Перевести';

  @override
  String get chatRetranslate => 'Перевести заново';

  @override
  String get chatTranslating => 'Перевод на iPhone...';

  @override
  String get chatTranslationFailed => 'Не удалось перевести. Попробуй ещё раз.';

  @override
  String get chatGroupSettingsTitle => 'Настройки группы';

  @override
  String get chatNotifications => 'Уведомления';

  @override
  String get chatBlockedUsersMenu => 'Заблокированные';

  @override
  String get chatBlockedUsersTitle => 'Заблокированные';

  @override
  String get chatBlockedPeople => 'Заблокированные пользователи';

  @override
  String get chatNoBlockedUsers => 'Заблокированных пользователей нет.';

  @override
  String get chatNoBlockedPeople => 'Заблокированных пользователей нет.';

  @override
  String get chatUnblock => 'Разблокировать';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Разблокировать $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'Вы снова сможете видеть друг друга в личных и общих групповых сообщениях.';

  @override
  String get chatUnblockFailed =>
      'Не удалось разблокировать пользователя. Попробуй ещё раз.';

  @override
  String get chatNotificationsTitle => 'Уведомления чатов';

  @override
  String get chatNotificationsSubtitle =>
      'Один переключатель для всего аккаунта на всех устройствах.';

  @override
  String get chatDisableAllNotificationsTitle => 'Отключить уведомления чата?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Это отключит уведомления чата, входящие звонки и напоминания ИИ на всех ваших устройствах. Их можно снова включить в этом меню или в Настройках.';

  @override
  String get chatNotificationsDisabledTitle => 'Уведомления выключены';

  @override
  String get chatNotificationsDisabledSettings =>
      'Включи уведомления в Настройках, чтобы получать оповещения чатов Bantera.';

  @override
  String get chatNotificationsDisabledBody =>
      'Чтобы включить оповещения чатов, Bantera нужно разрешение на уведомления.';

  @override
  String get chatNotificationUpdateFailed =>
      'Не удалось изменить уведомления чатов. Попробуй ещё раз.';

  @override
  String get savedTitle => 'Сохранённое';

  @override
  String get generateWithAiTitle => 'Создать с ИИ';

  @override
  String get practiceWithVideo => 'Практика с видео';

  @override
  String get practiceLocalVideoTitle => 'Практика с видео на iPhone';

  @override
  String get uploadVideoTitle => 'Загрузить видео';

  @override
  String get lessonDetailsTitle => 'Об уроке';

  @override
  String get accountMoreTitle => 'Ещё';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountSubtitle =>
      'Навсегда удалить аккаунт и данные на сервере';

  @override
  String get confirmDeletionTitle => 'Подтверди удаление';

  @override
  String get deleteAccountImmediateBody =>
      'Аккаунт будет удалён сразу. Чтобы снова пользоваться Bantera, придётся создать новый.';

  @override
  String get deleteAccountConfirm => 'Удалить аккаунт';

  @override
  String get couldNotDeleteAccount =>
      'Не удалось удалить аккаунт. Попробуй ещё раз.';

  @override
  String get deleteAccountQuestionTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountQuestionBody =>
      'Вся твоя личная информация и данные будут навсегда удалены с наших серверов без возможности восстановления.';

  @override
  String get typeDeleteLabel => 'Введи «DELETE», чтобы продолжить';

  @override
  String get continueLabel => 'Продолжить';

  @override
  String get confirmLabel => 'Подтвердить';

  @override
  String get deleteLabel => 'Удалить';

  @override
  String get removeFromListLabel => 'Убрать из списка';

  @override
  String get startLabel => 'Начать';

  @override
  String get doneLabel => 'Готово';

  @override
  String get discoverSearchHint => 'Поиск по названию или тексту…';

  @override
  String get discoverNoMoreResults => 'Больше ничего нет';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Выбери изучаемый язык, чтобы видеть материалы';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Общедоступных материалов на языке «$language» пока нет';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Общедоступных материалов на языке «$language» для уровня «$level» пока нет';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Выбери изучаемый язык, чтобы находить материалы';

  @override
  String get mediaStartPractice => 'Начать практику';

  @override
  String get mediaTranscript => 'Текст';

  @override
  String mediaTranscriptLineCount(int count) {
    return '(строк: $count)';
  }

  @override
  String get mediaShow => 'Показать';

  @override
  String get mediaHide => 'Скрыть';

  @override
  String get mediaNoTranscriptAvailable => 'Текст недоступен.';

  @override
  String get lessonSaveTooltip => 'Сохранить';

  @override
  String get lessonUnsaveTooltip => 'Убрать из сохранённого';

  @override
  String get mediaKindAudio => 'Аудио';

  @override
  String get mediaKindVideo => 'Видео';

  @override
  String get practiceNoCues => 'Нет фраз';

  @override
  String get practiceTranslating => 'Перевод…';

  @override
  String get practiceShowTranscript => 'Показать текст';

  @override
  String get practiceTranslate => 'Перевести';

  @override
  String get practiceHideText => 'Скрыть текст';

  @override
  String get practiceTextLabel => 'Текст';

  @override
  String get practiceStop => 'Стоп';

  @override
  String get practicePlayAll => 'Шэдоуинг';

  @override
  String get practiceCompare => 'Сравнить';

  @override
  String get practiceRecord => 'Запись';

  @override
  String get practiceStopRecording => 'Стоп';

  @override
  String get practiceRecords => 'Записи';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Попытки хранятся только на этом устройстве и никуда не загружаются.';

  @override
  String get practiceRecordsEmpty =>
      'Для этой фразы пока нет сохранённых попыток.';

  @override
  String get practiceRecordingProcessError =>
      'При обработке записи что-то пошло не так.';

  @override
  String get practiceStartOver => 'Сначала';

  @override
  String get practiceTranscriptHidden => 'Текст скрыт';

  @override
  String get practiceListenCarefully => 'Слушай внимательно…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Перевод этой фразы сейчас недоступен.';

  @override
  String get practiceChooseTranslationLanguageTitle => 'Язык перевода';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera будет переводить аудирование на этот язык и сохранит его в твоём профиле для следующих занятий.';

  @override
  String get practiceChangeTranslationLanguageTitle => 'Сменить язык перевода';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Выбери язык, на который Bantera будет переводить. Новый выбор сохранится в профиле.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Подтверди язык перевода';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera сохранит этот язык в профиле и будет использовать его для перевода по умолчанию в следующих занятиях по аудированию.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera не удалось сохранить язык перевода.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera не нашла доступных языков перевода для этого текста.';

  @override
  String get practicePlayAllTitle => 'Шэдоуинг';

  @override
  String get practicePlayAllDescription =>
      'Пауза между фразами для повторения:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 с';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 с';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 фраза + 1 с';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 фраза + 2 с';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Повторов на фразу';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Поиск языков';

  @override
  String get practiceTranslationInstalled => 'Установлен';

  @override
  String get practiceTranslationDownload => 'Загрузить';

  @override
  String get practiceStartOverTitle => 'Начать сначала?';

  @override
  String get practiceStartOverBody => 'Вернуться к первой фразе?';

  @override
  String get practiceNextFromLastTitle => 'К первой фразе?';

  @override
  String get practiceNextFromLastBody =>
      'Это последняя фраза. Вернуться к первой?';

  @override
  String get practiceGoToFirstCue => 'К первой фразе';

  @override
  String get practiceVideoOpenError =>
      'Не удалось открыть выбранное видео для практики.';

  @override
  String get practiceAudioLoading => 'Загрузка аудио…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Загрузка аудио: $percent%';
  }

  @override
  String get practiceAudioError =>
      'Не удалось загрузить аудио. Попробуй ещё раз.';

  @override
  String get compareRecordYourVersion => 'Запиши свою версию';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Язык расшифровки: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Открыть настройки iPhone';

  @override
  String get comparePauseAttempt => 'Пауза';

  @override
  String get comparePlayAttempt => 'Прослушать попытку';

  @override
  String get compareYourTranscribedAttempt => 'Расшифровка твоей попытки';

  @override
  String get compareHighlightHint =>
      'Слова, которые Bantera распознала иначе, выделены.';

  @override
  String get compareUncertainHint =>
      'Слова с пунктиром распознаны неуверенно — проверь произношение.';

  @override
  String get compareTryAgain => 'Ещё раз';

  @override
  String get compareDone => 'Готово';

  @override
  String get compareStatusTranscribing => 'Расшифровка попытки на iPhone…';

  @override
  String get compareStatusRecording =>
      'Запись… Нажми ещё раз, чтобы остановить.';

  @override
  String get compareStatusSavedAttempt =>
      'Это сохранённая попытка для этой фразы. Можно прослушать её или попробовать снова.';

  @override
  String get compareStatusReplayOrRetry =>
      'Прослушай эту попытку или попробуй фразу ещё раз.';

  @override
  String get compareStatusTapToRecord =>
      'Нажми, чтобы записать свою версию этой фразы.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera не удалось начать запись.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera не удалось получить доступ к записи.';

  @override
  String get compareNoTranscriptGenerated =>
      'Не удалось расшифровать эту попытку. Попробуй ещё раз, поближе к микрофону.';

  @override
  String get compareRecentAttempts => 'Недавние попытки';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera хранит твои попытки на этом iPhone — так удобно следить за прогрессом по каждой фразе.';

  @override
  String compareMatchedCount(int count) {
    return 'Совпало: $count';
  }

  @override
  String compareDifferentCount(int count) {
    return 'Отличается: $count';
  }

  @override
  String compareMissingCount(int count) {
    return 'Пропущено: $count';
  }

  @override
  String compareUncertainCount(int count) {
    return 'Неясно: $count';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Доступ к микрофону для Bantera выключен. Открой Настройки iPhone > Bantera > Микрофон и включи его, чтобы записать свою версию.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'На этом iPhone доступ к микрофону для Bantera сейчас ограничен. Проверь Экранное время, управление устройством или системные настройки.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Чтобы записать свою версию, нужен доступ к микрофону. Если запрос был отклонён, открой Настройки iPhone > Bantera > Микрофон и включи его.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Распознавание речи для Bantera выключено. Открой Настройки iPhone > Bantera > Распознавание речи и включи его, чтобы сравнить запись.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'На этом iPhone распознавание речи для Bantera сейчас ограничено. Проверь Экранное время, управление устройством или системные настройки.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Распознавание речи на этом iPhone сейчас недоступно.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'На этом iPhone распознавание речи недоступно для этого языка.';

  @override
  String get comparePlayAttemptTooltip => 'Прослушать попытку';

  @override
  String get comparePauseAttemptTooltip => 'Приостановить попытку';

  @override
  String get createWhatToday => 'Чем займёмся сегодня?';

  @override
  String get createPracticeVideo => 'Практика по видео';

  @override
  String get createYourMedia => 'Твои материалы';

  @override
  String get createTryAgain => 'Повторить';

  @override
  String get createUploadedVideosEmptyHint =>
      'Здесь появятся загруженные видео — открывай их снова и тренируйся фраза за фразой.';

  @override
  String get createUploadingTips => 'Советы по загрузке';

  @override
  String get createUploadingTipsBody =>
      'Лучше всего работает аудио короче 3 минут. Чёткие субтитры создаются автоматически!';

  @override
  String get createOnThisIphone => 'На этом iPhone';

  @override
  String get createLocalVideosEmptyHint =>
      'Видео для локальной практики сохраняются на этом iPhone — открывай их позже без повторной расшифровки.';

  @override
  String get createOnDeviceBadge => 'На устройстве';

  @override
  String get createSignInToLoadVideos =>
      'Войди снова, чтобы загрузить свои видео.';

  @override
  String createVideoMetaCues(int count) {
    return 'Фраз: $count';
  }

  @override
  String get createPublicBadge => 'Общедоступно';

  @override
  String get createPrivateBadge => 'Приватно';

  @override
  String get createAiBadge => 'ИИ';

  @override
  String get createDeleteSavedVideoTitle => 'Удалить сохранённое видео?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera удалит «$title» с этого iPhone вместе с сохранёнными фразами текста.';
  }

  @override
  String get createDeleteMediaTitle => 'Удалить материал?';

  @override
  String createDeleteMediaBody(String title) {
    return '«$title» и его текст будут удалены навсегда. Это действие нельзя отменить.';
  }

  @override
  String get removeFromListTitle => 'Убрать из списка?';

  @override
  String get removeFromListBody =>
      'Элемент будет убран из списка. Это действие нельзя отменить.';

  @override
  String get editProfileChangeImage => 'Сменить фото профиля';

  @override
  String get editProfileUploading => 'Загрузка…';

  @override
  String get editProfileNameLabel => 'Имя';

  @override
  String get editProfileNameHint => 'Как Bantera показывать твоё имя?';

  @override
  String get editProfileSaveNameButton => 'Сохранить имя';

  @override
  String get editProfileSaving => 'Сохранение…';

  @override
  String get editProfileLanguagesSection => 'Языки';

  @override
  String get editProfileMyNativeLanguage => 'Мой родной язык';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Твой родной или первый язык';

  @override
  String get editProfileLearningLanguage => 'Изучаемый язык';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'Язык, который ты хочешь практиковать';

  @override
  String get editProfileImageUpdated => 'Фото профиля обновлено.';

  @override
  String get editProfileNameUpdated => 'Имя обновлено.';

  @override
  String get editProfileEnterName => 'Введи имя.';

  @override
  String get editProfileNameMaxLength => 'Не больше 80 символов.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Не удалось загрузить список языков.';

  @override
  String get languagePickerNone => 'Не выбран';

  @override
  String get languagePickerClearSelection => 'Сбросить выбор';

  @override
  String get languagePickerNoMatchingLanguages => 'Языки не найдены.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return 'Языков: $languages · Акцентов: $accents';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Родной язык сброшен.';

  @override
  String get editProfileLearningLanguageCleared => 'Изучаемый язык сброшен.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Родной язык: $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Изучаемый язык: $language.';
  }

  @override
  String get profileLanguageSettings => 'Настройки языка';

  @override
  String get profileLearningLabel => 'Изучаю';

  @override
  String get profileNotSet => 'Не задан';

  @override
  String get uploadedDetailYourAudio => 'Твоё аудио';

  @override
  String get uploadedDetailYourVideo => 'Твоё видео';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Удалить аудио?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Аудио и его текст будут удалены навсегда. Это действие нельзя отменить.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Удалить видео?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Видео и его текст будут удалены навсегда. Это действие нельзя отменить.';

  @override
  String get uploadedDetailAiGenerated => 'Создано ИИ';

  @override
  String get uploadedDetailFileSize => 'Размер файла';

  @override
  String get uploadedDetailResolution => 'Разрешение';

  @override
  String get uploadedDetailResolutionUnknown => 'Неизвестно';

  @override
  String get uploadedDetailTranscribing => 'Расшифровка…';

  @override
  String get uploadedDetailNoTranscriptCuesYet => 'Фраз текста пока нет.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Твой загруженный клип для практики. Фраз в тексте: $count.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Не удалось расшифровать. Используются примерные фразы.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'Расшифровка не вернула ни одной фразы.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Твоя загрузка';

  @override
  String get aiGenLeaveTitle => 'Уйти со страницы?';

  @override
  String get aiGenLeaveBody =>
      'Аудио ещё создаётся. Если уйти сейчас, процесс будет отменён.';

  @override
  String get aiGenStay => 'Остаться';

  @override
  String get aiGenLeave => 'Уйти';

  @override
  String get aiGenLoadingTitle => 'Создаём аудио…';

  @override
  String get aiGenLoadingSubtitle => 'Это может занять до минуты.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Подготовка речевой модели на устройстве';

  @override
  String get aiGenStepWritingDialogue => 'Пишем диалог';

  @override
  String get aiGenStepGeneratingAudio => 'Создаём аудио';

  @override
  String get aiGenStepAligningAudio => 'Синхронизируем аудио';

  @override
  String get aiGenStepTranscribing => 'Расшифровываем';

  @override
  String get aiGenStepCorrectingTranscript => 'Исправляем текст';

  @override
  String get aiGenLanguageSection => 'Язык';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Выбери изучаемый язык, чтобы создавать аудио';

  @override
  String get aiGenLoadingLanguage => 'Загрузка языка…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'Язык «$language» пока не поддерживается для создания аудио.';
  }

  @override
  String get aiGenScenarioSection => 'Сценарий';

  @override
  String get aiGenScenarioOptionalHint =>
      'Необязательно — без выбора сценарий будет случайным.';

  @override
  String get aiGenCustomScenarioHint => 'Опиши свой сценарий…';

  @override
  String get aiGenDurationSection => 'Длительность';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get aiGenGenerateButton => 'Создать';

  @override
  String get aiGenOwnershipNotice =>
      'Созданное здесь аудио становится материалом сообщества Bantera и публикуется для практики всех учащихся.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Поделиться аудио как материалом сообщества Bantera';

  @override
  String get aiGenOwnershipConfirmTitle => 'Поделиться с сообществом?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Отмена';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Создать';

  @override
  String get aiGenFooterNotice =>
      'ИИ напишет диалог для двух собеседников и озвучит его. Результат сохранится как общедоступное аудио для практики.';

  @override
  String get aiScenarioCoffeeShop => 'Кофейня';

  @override
  String get aiScenarioLatestNews => 'Последние новости';

  @override
  String get aiScenarioAirportReunion => 'Встреча в аэропорту';

  @override
  String get aiScenarioGroceryStore => 'Продуктовый магазин';

  @override
  String get aiScenarioDoctorVisit => 'У врача';

  @override
  String get aiScenarioJobInterview => 'Собеседование';

  @override
  String get aiScenarioNewNeighbour => 'Новый сосед';

  @override
  String get aiScenarioTechSupport => 'Техподдержка';

  @override
  String get aiScenarioBirthdaySurprise => 'Сюрприз на день рождения';

  @override
  String get aiScenarioGymTips => 'Советы в спортзале';

  @override
  String get aiScenarioWeatherSmalltalk => 'Разговор о погоде';

  @override
  String get aiScenarioRestaurantOrder => 'Заказ в ресторане';

  @override
  String get aiScenarioBookRecommendation => 'Совет по книге';

  @override
  String get aiScenarioBusDelay => 'Автобус задерживается';

  @override
  String get aiScenarioMovieDebate => 'Спор о фильме';

  @override
  String get aiScenarioCustom => 'Свой…';

  @override
  String get errorNetworkUnreachable =>
      'Не удалось подключиться к Bantera. Проверь подключение к интернету.';

  @override
  String get errorNetworkCellularBlocked =>
      'Сотовые данные для Bantera выключены. Открой Настройки > Bantera и включи «Сотовые данные» или подключись к Wi-Fi.';

  @override
  String get errorTlsConnection =>
      'Не удалось установить защищённое соединение.';

  @override
  String get settingsRateAppPrompt =>
      'Нравится Bantera? Быстрая оценка в App Store очень нам поможет.';

  @override
  String get settingsRateAppButton => 'Оценить в App Store';

  @override
  String get settingsSharePrompt =>
      'Знаешь кого-то, кто учит язык? Расскажи им о Bantera.';

  @override
  String get settingsShareButton => 'Поделиться Bantera';

  @override
  String get settingsContactButton => 'Связаться с нами';

  @override
  String get localVideoDescription =>
      'Выбери видео в Фото, укажи язык речи — iPhone расшифрует его в фоне, и можно тренироваться фраза за фразой.';

  @override
  String get localVideoStep1Title => '1. Выбери видео';

  @override
  String get localVideoChooseFromPhotos => 'Выбрать в Фото';

  @override
  String get localVideoChooseDifferent => 'Выбрать другое видео';

  @override
  String get localVideoSelectedFileLabel => 'Выбранный файл';

  @override
  String get localVideoSizeLabel => 'Размер';

  @override
  String get localVideoDurationLabel => 'Длительность';

  @override
  String get localVideoLongVideoWarning =>
      'Видео длиннее 3 минут, поэтому Bantera может понадобиться больше времени на подготовку текста и перевода.';

  @override
  String get localVideoStep2Title => '2. Язык расшифровки';

  @override
  String get localVideoChooseLanguagePlaceholder => 'Выбери язык речи';

  @override
  String get localVideoLanguageHint =>
      'Bantera запоминает последний выбранный язык и по умолчанию скрывает текст во время практики.';

  @override
  String get localVideoStep3Title => '3. Практика';

  @override
  String get localVideoPreparing => 'Подготовка...';

  @override
  String get localVideoPracticeHint =>
      'Bantera сначала расшифровывает видео на устройстве, а затем открывает практику по фразам — ничего не загружая.';

  @override
  String get localVideoStatusLongVideo =>
      'Видео довольно длинное, поэтому на расшифровку и подготовку может понадобиться больше времени.';

  @override
  String get localVideoStatusTranscribing =>
      'Расшифровка на устройстве и подготовка фраз...';

  @override
  String get localVideoStatusSaving =>
      'Сохраняем видео в библиотеку практики на устройстве...';

  @override
  String get localVideoStatusTranslationLong =>
      'Расшифровка готова. Bantera также готовит перевод на твой язык, поэтому для длинного видео может понадобиться чуть больше времени.';

  @override
  String get localVideoStatusTranslation =>
      'Расшифровка готова. Готовим перевод на твой язык...';

  @override
  String get localVideoPickerTitle => 'Язык аудио';

  @override
  String get savedCuesTitle => 'Сохранённые фразы';

  @override
  String get savedCuesEmpty =>
      'Сохранённых фраз пока нет. Во время практики нажми на значок закладки, чтобы сохранить фразу.';

  @override
  String get savedCuesDeleteTooltip => 'Удалить из сохранённых';

  @override
  String get savedCuesDeleteConfirmTitle => 'Удалить эту фразу?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Фраза будет удалена из списка сохранённых.';

  @override
  String get savedCuesDeleteAllTooltip => 'Удалить все сохранённые фразы';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'Удалить все сохранённые фразы?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Все сохранённые фразы будут удалены навсегда.';

  @override
  String get updateAlertTitle => 'Доступно обновление';

  @override
  String get updateAlertMessage =>
      'Вышла новая версия Bantera. Обнови приложение, чтобы получить новые функции и улучшения.';

  @override
  String get updateCurrentVersionLabel => 'Текущая версия';

  @override
  String get updateAppStoreVersionLabel => 'Версия в App Store';

  @override
  String get updateAlertUpdate => 'Обновить';

  @override
  String get updateAlertLater => 'Позже';

  @override
  String get checkForUpdateButton => 'Проверить обновления';

  @override
  String get upToDateAlertTitle => 'Обновлений нет';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version — последняя версия.';
  }

  @override
  String get sectionSupport => 'Поддержка';

  @override
  String get permissionActionAllow => 'Разрешить';

  @override
  String get audioLevelBeginner => 'Начальный';

  @override
  String get audioLevelIntermediate => 'Средний';

  @override
  String get audioLevelAdvanced => 'Продвинутый';

  @override
  String get audioLevelAll => 'Все уровни';

  @override
  String get audioLevelSelect => 'Выбрать уровень';

  @override
  String get audioLevelSection => 'Уровень';

  @override
  String get audioLevelRequired => 'Выберите уровень перед созданием аудио.';

  @override
  String get wordActivityTitle => 'Мои достижения';

  @override
  String get wordActivityToday => 'Сегодня';

  @override
  String get wordActivityThisWeek => 'На этой неделе';

  @override
  String get wordActivityTotal => 'Всего';

  @override
  String get wordActivityListened => 'Прослушано слов';

  @override
  String get wordActivitySpoken => 'Произнесено слов';

  @override
  String get wordActivityHint =>
      'Оценка по расшифровкам. Повторное прослушивание учитывается снова.';

  @override
  String get dailyGoalTitle => 'Ежедневная цель';

  @override
  String get dailyGoalSet => 'Задать ежедневную цель';

  @override
  String get dailyGoalEdit => 'Изменить цель';

  @override
  String get dailyGoalChoose => 'Выберите ежедневную цель';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes мин в день';
  }

  @override
  String get dailyGoalHourPreset => '1 ч / день';

  @override
  String get dailyGoalCustom => 'Своя цель';

  @override
  String get dailyGoalListeningTarget => 'Слова для прослушивания в день';

  @override
  String get dailyGoalSpeakingTarget => 'Слова для произнесения в день';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Около $minutes мин';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Всего около $minutes мин';
  }

  @override
  String get dailyGoalTimeHint =>
      'Оценка: 120 прослушанных и 60 произнесённых слов в минуту. Паузы и ваш темп могут увеличить время. Цели сохраняются на этом устройстве для вашего аккаунта.';

  @override
  String get dailyGoalValidation =>
      'Введите целое число от 0 до 100 000. 0 означает отсутствие цели.';

  @override
  String get dailyGoalRemove => 'Удалить цель';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Удалить ежедневную цель и напоминания? Количество слов останется сохранённым.';

  @override
  String get dailyGoalReached => 'Сегодняшние цели достигнуты';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target слов';
  }

  @override
  String get dailyGoalSaveFailed =>
      'Не удалось сохранить цель. Попробуйте снова.';

  @override
  String get wordActivityShare => 'Поделиться';

  @override
  String get wordActivityPreview => 'Предпросмотр';

  @override
  String wordActivityShareHeading(String language) {
    return 'Скажи это.\nВслух.';
  }

  @override
  String get wordActivitySavePhotos => 'Сохранить в Фото';

  @override
  String get wordActivitySaved => 'Сохранено в Фото';

  @override
  String get wordActivitySaveFailed =>
      'Не удалось сохранить изображение. Попробуйте снова.';

  @override
  String get wordActivityShareFailed =>
      'Не удалось поделиться изображением. Попробуйте снова.';

  @override
  String get wordActivityPhotoPermission =>
      'Разрешите Bantera добавлять фото в настройках и попробуйте снова.';

  @override
  String get wordActivityScanToJoin => 'Сканируй и практикуйся';

  @override
  String get dailyGoalNoRequirement => 'Цель не требуется';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Изучаю $language';
  }

  @override
  String get wordActivityLegacyLabel => 'Прошлая активность (язык неизвестен)';

  @override
  String get saveLabel => 'Сохранить';

  @override
  String get wordActivityShareToNativeGroup => 'В группу родного языка';

  @override
  String get wordActivitySentToGroup => 'Опубликовано в группе';

  @override
  String get dailyGoalNotificationLabel => 'Напоминание о дневной цели';

  @override
  String get dailyGoalNotificationHint =>
      'Напомнить, если дневные цели ещё не достигнуты. Используется мой часовой пояс.';

  @override
  String get dailyGoalReminderTitle => 'Ещё немного практики сегодня';

  @override
  String get dailyGoalReminderBody =>
      'Ваши дневные цели ещё не достигнуты. Продолжайте слушать и говорить.';

  @override
  String get dailyGoalNotificationTime => 'Время напоминания';

  @override
  String get dailyGoalRepeatLabel => 'Повтор';

  @override
  String get dailyGoalRepeatNever => 'Никогда';

  @override
  String get dailyGoalRepeatEveryDay => 'Каждый день';

  @override
  String get dailyGoalRepeatWeekdays => 'По будням';

  @override
  String get dailyGoalRepeatWeekends => 'По выходным';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Одно напоминание в ближайшее выбранное время, без повтора.';

  @override
  String get discoverAllAccents => 'Все акценты';

  @override
  String get wordActivityShareToday => 'Практика за сегодня';

  @override
  String get wordActivityShareSpokenToday => 'Сегодня произнесено';

  @override
  String wordActivityShareWordUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'слова',
      many: 'слов',
      few: 'слова',
      one: 'слово',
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
      other: 'Также прослушано $countString слова',
      many: 'Также прослушано $countString слов',
      few: 'Также прослушано $countString слова',
      one: 'Также прослушано $countString слово',
    );
    return '$_temp0';
  }

  @override
  String get wordActivityShareEncouragement => 'Каждое сказанное слово важно.';

  @override
  String get wordActivityShareInvitation =>
      'Практикуемся вместе. Говорим смелее.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сегодня прослушано $progress слова',
      many: 'Сегодня прослушано $progress слов',
      few: 'Сегодня прослушано $progress слова',
      one: 'Сегодня прослушано $progress слово',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'За эту неделю прослушано $progress слова',
      many: 'За эту неделю прослушано $progress слов',
      few: 'За эту неделю прослушано $progress слова',
      one: 'За эту неделю прослушано $progress слово',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всего прослушано $progress слова',
      many: 'Всего прослушано $progress слов',
      few: 'Всего прослушано $progress слова',
      one: 'Всего прослушано $progress слово',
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
      other: 'Сегодня произнесено $progress слова',
      many: 'Сегодня произнесено $progress слов',
      few: 'Сегодня произнесено $progress слова',
      one: 'Сегодня произнесено $progress слово',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'За эту неделю произнесено $progress слова',
      many: 'За эту неделю произнесено $progress слов',
      few: 'За эту неделю произнесено $progress слова',
      one: 'За эту неделю произнесено $progress слово',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всего произнесено $progress слова',
      many: 'Всего произнесено $progress слов',
      few: 'Всего произнесено $progress слова',
      one: 'Всего произнесено $progress слово',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String get wordActivityListening => 'Аудирование';

  @override
  String get wordActivitySpeaking => 'Говорение';

  @override
  String get wordActivityTrend => 'Динамика практики';

  @override
  String get wordActivitySevenDays => '7 дней';

  @override
  String get wordActivityThirtyDays => '30 дней';

  @override
  String get wordActivityWords => 'Слова';

  @override
  String get wordActivityTrendEmpty =>
      'За этот период пока нет записей о практике.';

  @override
  String get wordActivityAllTime => 'Всё время';

  @override
  String get profileLibraryTitle => 'Ваша библиотека практики';

  @override
  String get practiceHistoryTitle => 'История практики';

  @override
  String get practiceHistorySubtitle =>
      'Следите за прогрессом и продолжайте занятия';

  @override
  String get profileSavedMediaSubtitle => 'Сохранённые аудио и видео';

  @override
  String get profileSavedCuesSubtitle => 'Повторяйте нужные фразы';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return 'Прослушано $completed/$total фрагментов';
  }

  @override
  String get practiceHistoryEmpty => 'Начните следующую тренировку';

  @override
  String get practiceHistoryDeviceNote =>
      'Позанимайтесь с уроком, чтобы увидеть прогресс. История хранится на этом устройстве.';

  @override
  String get practiceHistoryRemoveBody =>
      'Удалить урок из истории и сбросить его прогресс и позицию продолжения? Сохранённые материалы, фразы и общее число слов останутся.';

  @override
  String get practiceHistoryUnavailable =>
      'Этого материала больше нет на устройстве. Его можно удалить из истории.';

  @override
  String get aiSavedDialogues => 'Сохранённые диалоги';

  @override
  String get aiSaveDialogue => 'Сохранить диалог';

  @override
  String get aiSaveDialogueConfirmTitle => 'Сохранить этот диалог?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Вы сможете вернуться к этому сообщению из раздела «Сохранённые диалоги».';

  @override
  String get aiUnsaveDialogue => 'Убрать из сохранённых';

  @override
  String get aiSavedDialoguesEmpty => 'Пока нет сохранённых диалогов';

  @override
  String get aiDialogueYou => 'Вы';

  @override
  String get aiClearHistory => 'Очистить чат';

  @override
  String get aiClearHistoryBody =>
      'Удалить сообщения ИИ, аудио и память беседы на этом устройстве? Звонок завершится. Учебные материалы, профиль и запланированные звонки сохранятся.';

  @override
  String get aiLocalHistory =>
      'Полученная история ИИ остаётся на устройстве. Контекст передаётся ИИ для ответа. Расписание и заметки напоминаний хранятся на сервере. Аудио хранится до получения или отмены, не более семи дней.';

  @override
  String get aiSayingGoodbye => 'Прощается';

  @override
  String get aiSend => 'Отправить';

  @override
  String get aiPlayAudio => 'Воспроизвести аудио';

  @override
  String get aiWelcome =>
      'Ваш партнёр для языковой практики. Отправьте голосовое сообщение или начните девятиминутный аудиозвонок.';

  @override
  String get aiChatSubtitle => 'Голосовые сообщения и аудиозвонки';

  @override
  String get aiRecordVoiceMessage => 'Записать голосовое сообщение';

  @override
  String get aiPrivacyNotice => 'Уведомление о конфиденциальности';

  @override
  String get aiUsageTitle => 'Как пользоваться';

  @override
  String get aiUsageBody =>
      'Удерживайте голосовую кнопку и отпустите для отправки или нажмите микрофон для записи. Через 3 минуты запись отправится автоматически. Практикуйте речь и восприятие на слух с Bantera AI на изучаемом языке и с выбранным акцентом.\n\nНажмите телефон для 9-минутного аудиозвонка. ИИ поздоровается первым. При необходимости нажмите «Перевести» в сообщении.\n\nСкажите «Позвони через 10 минут и напомни позаниматься английским» или укажите точное время. Назовите тему напоминания. Если указано только время, ИИ уточнит тему перед планированием звонка.\n\nВключите уведомления о звонках на iPhone и сохраняйте подключение к Интернету. Ответьте на звонок, чтобы услышать напоминание. Звонок может задержаться.\n\nПопросите напомнить о практике через десять минут, чтобы получить голосовое сообщение. Скажите «Позвони мне», только если хотите звонок. Время указано в текущем часовом поясе. Напоминания хранятся семь дней.\n\nПолученная история ИИ остаётся на устройстве. Контекст передаётся ИИ для ответа. Расписание и заметки напоминаний хранятся на сервере. Аудио хранится до получения или отмены, не более семи дней.';

  @override
  String get aiCallConfirmTitle => 'Начать аудиозвонок?';

  @override
  String get aiCallConfirmBody =>
      'Поговорите с Bantera AI до 9 минут. ИИ поздоровается первым.';

  @override
  String get aiCallConfirmStart => 'Начать звонок';

  @override
  String get aiReplying => 'Bantera AI отвечает…';

  @override
  String get aiRemindersTitle => 'Напоминания';

  @override
  String get aiReminderMessage => 'Голосовое сообщение';

  @override
  String get aiReminderCall => 'Аудиозвонок';

  @override
  String get aiReminderEmpty => 'Напоминаний пока нет';

  @override
  String get aiReminderCancelTitle => 'Отменить напоминание?';

  @override
  String get aiReminderPending => 'Запланировано';

  @override
  String get aiReminderPreparing => 'В процессе';

  @override
  String get aiReminderReady => 'Готово';

  @override
  String get aiReminderDelivered => 'Доставлено';

  @override
  String get aiReminderCancelled => 'Отменено';

  @override
  String get aiReminderMissedCall => 'Пропущенный звонок';

  @override
  String get aiReminderNoAnswerRecorded => 'Нет записи об ответе';

  @override
  String get aiReminderFailed => 'Не доставлено';

  @override
  String get aiReminderScheduleHelp =>
      'Попросите напомнить о практике через десять минут, чтобы получить голосовое сообщение. Скажите «Позвони мне», только если хотите звонок. Время указано в текущем часовом поясе. Напоминания хранятся семь дней.';

  @override
  String get aiReplyInterrupted => 'Ответ прерван.';

  @override
  String get aiWebSearching => 'Поиск в интернете…';

  @override
  String get aiWebUnavailable => 'Поиск недоступен';

  @override
  String get aiWebSources => 'Источники';

  @override
  String get aiWebSearchHelp =>
      'Попросите Bantera AI найти информацию в интернете. Устройство отправляет запрос в DuckDuckGo, а выдержки из результатов — ИИ. Нажмите на источник, чтобы открыть его. Иногда поиск недоступен.';

  @override
  String get aiImages => 'Изображения';

  @override
  String get aiImagesSearching => 'Поиск изображений…';

  @override
  String get aiImagesUnavailable => 'Изображения недоступны. Попробуйте позже.';

  @override
  String get aiImageShare => 'Сохранить или поделиться';

  @override
  String get aiImagesHelp =>
      'Поиск изображений выполняется на этом устройстве. К голосовому сообщению можно прикрепить до 4 изображений из Камеры, Фото или Файлов. Изображения и голос передаются через Bantera в AI для обработки; Bantera не хранит эти изображения на своих серверах. Копии остаются в истории чата на устройстве. Нажмите на изображение для увеличения. Для изображений из интернета указаны ссылки на источники с правами использования.';

  @override
  String get aiImagesRights => 'Права использования смотрите в источнике';

  @override
  String get vocabTitle => 'Словарь';

  @override
  String get vocabAdd => 'Добавить слово';

  @override
  String get vocabEdit => 'Изменить слово';

  @override
  String get vocabRemove => 'Удалить это слово?';

  @override
  String get vocabWord => 'Слово или фраза';

  @override
  String get vocabMeaning => 'Краткое значение';

  @override
  String get vocabExample => 'Пример (необязательно)';

  @override
  String get vocabRequired => 'Заполните это поле.';

  @override
  String get vocabSaved => 'сохранённых слов';

  @override
  String get vocabDue => 'Пора повторить';

  @override
  String get vocabAll => 'Все слова';

  @override
  String get vocabNewest => 'Сначала новые';

  @override
  String get vocabOldest => 'Сначала старые';

  @override
  String get vocabLearned => 'Добавлено';

  @override
  String get vocabReviewed => 'Повторено';

  @override
  String get vocabMarkReviewed => 'Отметить как повторённое';

  @override
  String get vocabSearch => 'Поиск слов или значений';

  @override
  String get vocabEmpty => 'Начните собирать новые слова';

  @override
  String get vocabNoMatches => 'Подходящих слов нет';

  @override
  String get vocabDuplicate => 'Это слово уже сохранено.';

  @override
  String get vocabHelp =>
      'Попросите Bantera AI сохранить слово, объяснить последнее или повторить словарь. Здесь также можно добавлять и изменять слова.';

  @override
  String get vocabPrivacy =>
      'Хранится только на этом устройстве. Запрошенные слова передаются ИИ для ответа. Очистка чата не удаляет словарь.';

  @override
  String get aiKeysTitle => 'Настройка ключа ИИ';

  @override
  String get aiKeysDescription =>
      'Для уроков и голосовых чатов Google. Изменения применяются к новым запросам. Доступом и ключом управляет администратор.';

  @override
  String get aiKeysRegular => 'Только обычные ключи';

  @override
  String get aiKeysFallback => 'Платный ключ как резервный';

  @override
  String get aiKeysPaidOnly => 'Только платный ключ';

  @override
  String get aiAttachImages => 'Прикрепить изображения';

  @override
  String get aiAttachmentHint =>
      'Добавьте до 4 изображений, затем запишите голосовое сообщение.';

  @override
  String get aiAttachmentLocked =>
      'Во время записи изображения заблокированы. Отмените запись, чтобы изменить их.';

  @override
  String get aiAttachmentError =>
      'Не удалось добавить изображение. Попробуйте фото поменьше или другое изображение.';

  @override
  String get aiCamera => 'Камера';

  @override
  String get aiPhotos => 'Фото';

  @override
  String get aiFiles => 'Файлы';

  @override
  String get aiRemoveImage => 'Удалить изображение';

  @override
  String get aiConsentTitle => 'Разрешить передачу данных ИИ?';

  @override
  String get aiConsentIntro =>
      'С вашего согласия Bantera передаёт следующие данные через свои серверы поставщикам ИИ для используемых функций.';

  @override
  String get aiConsentGoogle =>
      'Беседы, уроки и напоминания: голос, расшифровки, прикреплённые изображения, запросы, нужная история чата и её сводки, имя, языки и уровень, учебная активность, сохранённые уроки и фразы, запрошенные слова, часовой пояс и сведения о напоминаниях. Google использует их для понимания запросов и создания персональных ответов, текстов уроков и речи. Google также может использовать данные бесплатной обработки для улучшения продуктов и проверки людьми. Не передавайте конфиденциальные или чувствительные сведения.';

  @override
  String get aiConsentCloudflare =>
      'Аватары: имя, выбранный пол и языки. Обложки уроков: название и язык. Cloudflare использует эти данные для создания изображений.';

  @override
  String get aiConsentChoice =>
      'Отправляются только нужные данные. «Не сейчас» оставляет доступ к функциям без ИИ. Будущую передачу на этом устройстве можно отключить в Настройки > Передача данных ИИ.';

  @override
  String get aiConsentPolicy => 'Политика конфиденциальности';

  @override
  String get aiConsentDecline => 'Не сейчас';

  @override
  String get aiConsentAgree => 'Согласиться и продолжить';

  @override
  String get aiConsentSettings => 'Передача данных ИИ';

  @override
  String get aiConsentEnabled =>
      'Передача данных ИИ разрешена на этом устройстве.';

  @override
  String get aiConsentDisabled =>
      'Передача данных ИИ отключена на этом устройстве.';

  @override
  String get aiConsentRevoke => 'Отключить передачу ИИ';

  @override
  String get aiConsentExistingRequests =>
      'Отправленные запросы могут завершиться. Запланированные напоминания могут продолжить работу; управляйте ими и отменяйте ниже. Отключение не удаляет уже отправленные данные.';

  @override
  String get aiConsentSaveFailed =>
      'Не удалось сохранить выбор. Повторите попытку.';

  @override
  String get aiConsentSearch =>
      'При веб-поиске или поиске изображений с ИИ запросы также передаются Microsoft Bing, DuckDuckGo или Wikimedia Commons, а результаты могут передаваться Google.';

  @override
  String get navPractice => 'Практика';

  @override
  String get quickInstruction => 'Послушайте и произнесите ответ.';

  @override
  String get quickPreparing => 'Готовим упражнение…';

  @override
  String get quickPreparingHint =>
      'Скоро появится короткий диалог. Следующие подготовим, пока вы практикуетесь.';

  @override
  String get quickCue1 => 'Реплика 1 · Слушайте';

  @override
  String get quickCue2 => 'Реплика 2 · Ваш ответ';

  @override
  String get quickSpeakHint =>
      'Нажмите, чтобы начать, и ещё раз, чтобы проверить. Или удерживайте во время речи и отпустите для проверки.';

  @override
  String get quickSpeak => 'Нажмите или удерживайте, чтобы ответить';

  @override
  String get quickChecking => 'Проверяем ваш ответ…';

  @override
  String get quickCorrect => 'Ответ подходит. Хорошая работа.';

  @override
  String get quickIncorrect => 'Попробуйте другой ответ.';

  @override
  String get quickUnclear => 'Не удалось расслышать. Попробуйте ещё раз.';

  @override
  String get quickNext => 'Следующее упражнение';

  @override
  String get quickAgain => 'Повторить';

  @override
  String get quickUnavailable =>
      'Подготовка занимает чуть больше времени. Попробуйте ещё раз.';

  @override
  String get quickStart => 'Начать';

  @override
  String get quickChooseLanguage =>
      'Выберите изучаемый язык в разделе «Редактировать профиль».';

  @override
  String get quickCallActive => 'Завершите звонок перед практикой.';

  @override
  String get goalCelebrationMessage =>
      'Сегодня вы нашли время для языка. Каждое слово важно.';

  @override
  String get goalCelebrationContinue => 'Продолжить практику';

  @override
  String get quickHeard => 'Что мы услышали';

  @override
  String get quickCompareReply => 'Сравните с этим ответом';

  @override
  String get quickDifferenceHint =>
      'Выделены отличия или неуверенно распознанные слова, а не подтверждённые ошибки произношения.';

  @override
  String get quickRecognitionNote => 'Распознавание речи тоже может ошибаться.';

  @override
  String get quickLevelsLink => 'Как меняются уровни?';

  @override
  String get quickLevelsIntro =>
      'Каждый язык начинается с A0. Уровень автоматически меняется по мере практики.';

  @override
  String get quickLevelsWindow =>
      'После 12 оценённых упражнений на текущем уровне мы проверяем последние 12 результатов.';

  @override
  String get quickLevelsUp => '10–12 правильных: уровень пройден.';

  @override
  String get quickLevelsStay => '5–9 верных: уровень не меняется.';

  @override
  String get quickLevelsDown => '0–4 верных: на один уровень ниже.';

  @override
  String get quickLevelsScoring =>
      'В каждом упражнении учитывается только первый чётко распознанный ответ. Неразборчивые записи и пропущенные упражнения не учитываются.\n\nA1–C2: Упражнения с переводом не учитываются при изменении уровня. Результаты без перевода учитываются при переходе к следующему упражнению.';

  @override
  String get quickLevelsReset =>
      'После смены уровня отсчёт 12 упражнений начинается заново. A0 — самый низкий уровень, C2 — самый высокий.';

  @override
  String get quickSkipTitle => 'Пропустить это упражнение?';

  @override
  String get quickSkipMessage =>
      'Вы ещё не выполнили это упражнение правильно. Перейти к следующему?';

  @override
  String get quickSkipAction => 'Пропустить упражнение';

  @override
  String get quickSetGoal => 'Задать цель';

  @override
  String get quickShowTranslation => 'Показать перевод';

  @override
  String get quickTranslationHint =>
      'Если открыть перевод, это упражнение не повлияет на уровень.';

  @override
  String get quickTranslationExcluded =>
      'Перевод использован · Это упражнение не изменит ваш уровень.';

  @override
  String get quickCompletedToday => 'Выполнено сегодня';

  @override
  String get quickChooseLevel => 'Выбрать уровень практики';

  @override
  String quickCurrentLevel(String level) {
    return 'Текущий уровень: $level';
  }

  @override
  String get quickLevelLocked => 'Уровень ещё не достигнут';

  @override
  String quickSwitchLevel(String level) {
    return 'Практиковаться на $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Достигните $level с помощью практики, чтобы открыть его. Ваш текущий уровень — $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Ваш уровень $current и прогресс сохранятся. Более лёгкие упражнения не влияют на изменение уровня. Вы можете вернуться к $current в любой момент.';
  }

  @override
  String get quickReturnLevelBody =>
      'Продолжайте на текущем уровне. Ответы без перевода снова будут учитываться при изменении уровня.';

  @override
  String quickReviewMode(String level) {
    return 'Повторение · Текущий уровень: $level';
  }

  @override
  String get quickA0Label => 'С нуля';

  @override
  String get quickA0Description =>
      'A0 — начальный этап Bantera перед A1, основанный на Pre-A1. Это не официальный уровень CEFR. Начните с отдельных слов и коротких бытовых выражений.';

  @override
  String get quickA0Hint =>
      'Послушайте примеры и узнайте их значение, затем ответьте. На A0 доступны подсказки; учитывается первый чётко распознанный ответ.';

  @override
  String get quickSave => 'Сохранить упражнение';

  @override
  String get quickUnsave => 'Удалить из сохранённых';

  @override
  String get quickSaved => 'Сохранённые упражнения';

  @override
  String get quickSavedEmpty =>
      'Сохранённых упражнений пока нет. Во время практики выберите «Сохранить упражнение» в меню ….';

  @override
  String get quickSavedDeviceNote =>
      'Сохранено на этом устройстве для вашего аккаунта. Послушайте вопрос и ответы ещё раз. Для аудио требуется подключение к интернету.';

  @override
  String get quickSavedError =>
      'Не удалось обновить сохранённые упражнения. Попробуйте ещё раз.';

  @override
  String get leaderboardTitle => 'Рейтинг разговорной практики';

  @override
  String get leaderboardScope => 'Последние 30 дней';

  @override
  String get leaderboardYourPosition => 'Ваша позиция';

  @override
  String get leaderboardSpokenWords => 'произнесённых слов';

  @override
  String get leaderboardOpen => 'Открыть рейтинг';

  @override
  String get leaderboardError => 'Не удалось обновить. Попробуйте ещё раз.';

  @override
  String get leaderboardLearner => 'Ученик';

  @override
  String get leaderboardYou => 'Вы';

  @override
  String get leaderboardRefresh => 'Обновить';

  @override
  String get leaderboardLoading => 'Загрузка рейтинга';

  @override
  String get leaderboardEncouragement =>
      'Каждый разговор важен. Развивайтесь в своём темпе.';

  @override
  String get leaderboardUpdate =>
      'Доступен новый рейтинг. Обновите, когда будете готовы.';

  @override
  String get leaderboardEmpty =>
      'Пока нет разговорной активности. Начните с беседы.';

  @override
  String get leaderboardNoActivity =>
      'Говорите в Практике или Чатах, чтобы получить позицию.';

  @override
  String get leaderboardFootnote =>
      'Равные результаты делят место. Сегодня и 29 предыдущих дней по UTC. Офлайн-слова появятся после синхронизации.';

  @override
  String get leaderboardLegacy =>
      'Старая активность сохраняет исходную дату. Новая использует UTC.';

  @override
  String get leaderboardLoadMore => 'Загрузить ещё';

  @override
  String quickLevelUpTitle(String level) {
    return 'Вы достигли уровня $level';
  }

  @override
  String get quickLevelUpBody =>
      'Практика аудирования и речи приносит плоды. Продолжайте обретать уверенность с каждым разговором.';

  @override
  String get quickTranslationLanguageLabel => 'Язык перевода';

  @override
  String get quickTranslationLanguageBody =>
      'Выберите язык перевода для этого изучаемого языка. Мы сохраним ваш выбор на этом устройстве.';

  @override
  String get quickTranslationFallbackBody =>
      'Перевод с этого изучаемого языка на ваш родной язык недоступен. Выберите другой язык. Мы запомним выбор для этого изучаемого языка на этом устройстве.';

  @override
  String get quickTranslationDownloadTitle => 'Скачать языки для перевода?';

  @override
  String get quickTranslationDownloadBody =>
      'Телефону нужны языковые файлы для перевода. Для их скачивания требуется интернет.';

  @override
  String get quickTranslationPreparing => 'Подготовка языков для перевода…';

  @override
  String get quickTranslationChoosePrompt =>
      'Выберите язык перевода, чтобы продолжить.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Скачайте языки для перевода, чтобы продолжить.';

  @override
  String practiceExplainTitle(String word) {
    return 'Попросить Bantera AI объяснить «$word»?';
  }

  @override
  String get practiceExplainAction => 'Спросить ИИ';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Объясни «$word» в этом предложении: $sentence';
  }

  @override
  String get aiVideosSearching => 'Поиск видео…';

  @override
  String get aiVideosUnavailable => 'Видео не найдены. Попробуйте позже.';

  @override
  String get aiPlayVideo => 'Смотреть видео';

  @override
  String get aiVideoEmbedUnavailable =>
      'Это видео нельзя воспроизвести здесь. Откройте его в браузере.';

  @override
  String get aiOpenVideoBrowser => 'Открыть в браузере';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Скорость воспроизведения: $speed×. Нажмите, чтобы изменить.';
  }

  @override
  String get quickPauseAudio => 'Приостановить аудио';

  @override
  String get quickResumeAudio => 'Продолжить аудио';

  @override
  String get quickClearSavedTitle => 'Удалить все сохранённые упражнения?';

  @override
  String get quickClearSavedBody =>
      'Удалить с этого устройства все упражнения, сохранённые для этой учётной записи?';

  @override
  String get practicePronunciation => 'Произношение';

  @override
  String get practicePronunciationPreparing => 'Подготовка произношения…';

  @override
  String get practicePronunciationUnavailable =>
      'Произношение сейчас недоступно.';

  @override
  String get practicePronunciationSaveFailed =>
      'Не удалось сохранить настройку произношения.';

  @override
  String get practiceReleaseToCheck => 'Отпустите для проверки';

  @override
  String get practiceTapToCheck => 'Нажмите для проверки';

  @override
  String get practiceMicStarting => 'Включение микрофона…';

  @override
  String get quickLevelStateLocked => 'Заблокирован';

  @override
  String get quickLevelPracticing => 'В процессе';

  @override
  String get quickLevelPassed => 'Пройден';

  @override
  String get quickLevelStatesExplanation =>
      'Начните с A0. Ответьте правильно минимум на 10 из последних 12 оцениваемых упражнений, чтобы пройти уровень и открыть следующий. Достижение C2 лишь открывает его: для завершения также нужны 10 правильных ответов из 12. Пройденные уровни сохраняются, даже если для повторения рекомендован более простой уровень.';

  @override
  String get storageTitle => 'Хранилище и кэш';

  @override
  String get storageMeasured => 'На этом устройстве';

  @override
  String get storageClearable => 'Можно безопасно удалить';

  @override
  String get storageClear => 'Очистить кэш';

  @override
  String get storageKeep => 'Останется на устройстве';

  @override
  String get storageImages => 'Фото и изображения';

  @override
  String get storageSnapshots => 'Рейтинг и последнее упражнение';

  @override
  String get storageTemporaryAudio => 'Временное аудио упражнений';

  @override
  String get storageAiChats => 'Чаты с ИИ и записи';

  @override
  String get storageDm => 'Личные сообщения и записи';

  @override
  String get storagePractice => 'Сохранённые упражнения и загрузки';

  @override
  String get storageOther => 'Настройки и другие локальные файлы';

  @override
  String get storageScope =>
      'Учитываются только доступные файлы приложения. Установка приложения и системные языковые модели не включены. Используемые файлы могут остаться в кэше.';

  @override
  String get storageClearExplanation =>
      'Удалить восстанавливаемые файлы кэша? Изображения и упражнения можно загрузить снова. Записи, разговоры, сохранённые упражнения, загрузки и настройки останутся.';

  @override
  String get storagePrivacy =>
      'Мы по возможности храним данные на вашем устройстве. Запросы к ИИ, сообщения, загрузки и синхронизация прогресса передают данные, необходимые для этих функций. Очистка кэша не удаляет аккаунт или данные на сервере.';

  @override
  String get storageError =>
      'Не удалось прочитать или удалить часть данных. Попробуйте ещё раз.';

  @override
  String storageManageAi(String action) {
    return 'Чтобы очистить их, откройте меню чата с ИИ и выберите «$action».';
  }

  @override
  String storageManageDm(String action) {
    return 'Чтобы удалить их, откройте меню беседы и выберите «$action».';
  }

  @override
  String get storageManagePractice =>
      'Чтобы удалить сохранённые упражнения или загрузки, удалите соответствующие сохранённые элементы.';

  @override
  String get aiClearAudioTitle => 'Только аудио';

  @override
  String get aiClearAudioBody =>
      'Удалить ваши записи и аудио ИИ. Сообщения, расшифровки и изображения останутся.';

  @override
  String get aiClearAllTitle => 'Все сообщения и аудио';

  @override
  String get aiClearAllBody =>
      'Удалить сообщения, расшифровки, записи и вложения этого чата.';

  @override
  String get aiKeepSummary => 'Сохранить последнее резюме';

  @override
  String get aiKeepSummaryBody =>
      'Сохранить последнее резюме как память ИИ. Последние сообщения могут в него не входить.';

  @override
  String get aiNoSummary => 'Сохранённого резюме пока нет.';

  @override
  String aiClearFreed(String size) {
    return 'Освободится примерно: $size';
  }

  @override
  String get aiClearNotice =>
      'Текущий звонок ИИ завершится. Словарь и запланированные напоминания не изменятся.';

  @override
  String get clearAllLabel => 'Удалить всё';

  @override
  String get aiRemindersClearBody =>
      'Удалить все напоминания, включая запланированные? Ожидающие напоминания будут отменены на сервере.';

  @override
  String get aiRemindersRetained =>
      'Некоторые напоминания не удалось удалить. Уже поступающий звонок нельзя отменить здесь.';

  @override
  String get vocabClearBody =>
      'Удалить все сохранённые слова и прогресс повторения, включая скрытые фильтром? Это нельзя отменить.';

  @override
  String get vocabReviewHelpTitle => 'Зачем повторять слова?';

  @override
  String get vocabReviewHelpBody =>
      'Со временем воспоминания ослабевают. Повторение слов с перерывами помогает помнить их дольше. Этот метод называется интервальным повторением.';

  @override
  String get leaderboardRollingFootnote =>
      'Периоды заканчиваются в момент последнего обновления. Время местное. Слова офлайн появятся после синхронизации. В старых версиях активность в начале и конце периода может отсутствовать, поскольку точное время не записывалось.';

  @override
  String get leaderboardPeriodFootnote =>
      'Одинаковые результаты занимают одно место. Даты указаны в UTC. Слова офлайн появятся после синхронизации.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Открыть личный чат с $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Сообщение будет удалено только с этого устройства. Копия у собеседника останется.';

  @override
  String get adminDeletePractice => 'Удалить упражнение';

  @override
  String get adminDeleteDialogue => 'Удалить диалог';

  @override
  String get adminDeleteContentBody =>
      'Удалить этот материал с сервера для всех? Отменить действие нельзя. Скачанные копии могут остаться на устройствах.';

  @override
  String get widgetAdd => 'Добавить виджет';

  @override
  String get widgetSuggestionTitle => 'Ваш прогресс всегда на виду';

  @override
  String get widgetSuggestionBody =>
      'Следите за дневной целью и местом в рейтинге на экране «Домой».';

  @override
  String get widgetHowTo => 'Как добавить виджет';

  @override
  String get widgetNotNow => 'Не сейчас';

  @override
  String get widgetHideTitle => 'Скрыть предложение виджета?';

  @override
  String get widgetHideBody => 'Инструкции останутся доступны в настройках.';

  @override
  String get widgetDontShowAgain => 'Больше не показывать';

  @override
  String get widgetSaveFailed =>
      'Не удалось сохранить выбор. Попробуйте ещё раз.';

  @override
  String get widgetSmall => 'Маленький';

  @override
  String get widgetMedium => 'Средний';

  @override
  String get widgetLarge => 'Большой';

  @override
  String get widgetExtraLarge => 'Очень большой';

  @override
  String get widgetStepHold =>
      'На экране «Домой» нажмите и удерживайте пустую область, пока приложения не начнут покачиваться.';

  @override
  String get widgetStepEdit =>
      'Выберите «Изменить» → «Добавить виджет». В более ранних версиях iOS или iPadOS нажмите кнопку +.';

  @override
  String get widgetStepSearch =>
      'Найдите Bantera и выберите виджет ежедневной практики.';

  @override
  String get widgetStepAdd =>
      'Смахните, чтобы выбрать размер, нажмите «Добавить виджет», затем «Готово».';

  @override
  String get widgetPreviewDescription =>
      'Предпросмотр настоящего виджета с примером прогресса.';

  @override
  String get widgetPreviewRetry => 'Обновить предпросмотр';

  @override
  String get widgetLocalNote =>
      'Добавьте виджет с экрана «Домой». Bantera проверяет его настройку, когда вы возвращаетесь, но не отслеживает частоту просмотров.';

  @override
  String leaderboardPeriodScope(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Последние $days дня',
      many: 'Последние $days дней',
      few: 'Последние $days дня',
      one: 'Последний $days день',
    );
    return '$_temp0';
  }

  @override
  String get leaderboardNativeLanguage => 'Родной язык';

  @override
  String get leaderboardLearningLanguage => 'Изучаемый язык';

  @override
  String get leaderboardIpCountry => 'Страна IP';

  @override
  String get practiceSpeakCorrectReply => 'Часть 2 · Произнесите верный ответ';

  @override
  String get practiceFirstAnswerHint => 'Произнесите правильный ответ вслух.';

  @override
  String get aiClearSavedDialoguesTitle => 'Убрать все сохранённые диалоги?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Удалить все закладки? Исходные сообщения и аудио останутся в переписке.';

  @override
  String get aiUnsaveDialogueBody =>
      'Удалить эту закладку? Исходное сообщение и аудио останутся в переписке.';

  @override
  String get vocabReviewScheduleTitle => 'Ваш график повторений';

  @override
  String get vocabReviewScheduleBody =>
      'Первое повторение: через 1 день после сохранения.\nЗатем делайте перерывы в 3 → 7 → 14 → 30 дней между повторениями. Далее повторяйте каждые 30 дней.';

  @override
  String get vocabReviewDueNote =>
      '«Пора повторить» означает, что наступила запланированная дата, а не что вы забыли слово.';

  @override
  String get vocabReviewIllustration =>
      'Иллюстрация, а не измерение вашей памяти.';

  @override
  String get vocabReviewMemory => 'Память';

  @override
  String get vocabReviewTime => 'Время';

  @override
  String get vocabReviewWith => 'С повторением';

  @override
  String get vocabReviewWithout => 'Без повторения';

  @override
  String get vocabReviewGotIt => 'Понятно';

  @override
  String get aiClearConfirmKeepSummary =>
      'Навсегда удалить все сообщения, расшифровки, записи и вложения этого чата? Последняя сводка будет сохранена. Это действие нельзя отменить.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Навсегда удалить все сообщения, расшифровки, записи, вложения и последнюю сводку этого чата? Это действие нельзя отменить.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Удалить все ваши записи и аудио ИИ из этого чата? Сообщения, расшифровки, изображения и сводка останутся. Удалённое аудио нельзя восстановить.';

  @override
  String get aiWaitingForReply => 'Ожидание ответа ИИ…';

  @override
  String get aiCheckingVocabulary => 'Проверяем ваш словарь…';

  @override
  String get rolePlayPause => 'Пауза';

  @override
  String get rolePlayAdjust => 'Настроить реплики';

  @override
  String get rolePlayAdjustHint => 'Отметьте строки, где меняется говорящий.';

  @override
  String get rolePlayTitle => 'Ролевая игра';

  @override
  String get rolePlayChooseRole => 'Выберите роль';

  @override
  String get rolePlayChooseRoleDescription =>
      'Читайте длинные реплики по очереди. Bantera воспроизводит остальные реплики диалога.';

  @override
  String get rolePlayFirstRole => 'Говорить первым';

  @override
  String get rolePlaySecondRole => 'Говорить вторым';

  @override
  String get rolePlaySave => 'Сохранить эту запись на устройстве';

  @override
  String get rolePlayHistory => 'История ролевых диалогов';

  @override
  String get rolePlayEmptyHistory =>
      'Для этого урока ещё нет сохранённых записей.';

  @override
  String get rolePlaySaving => 'Сохранение записи…';

  @override
  String get rolePlaySaveError => 'Не удалось сохранить запись.';

  @override
  String get rolePlayReview => 'Прослушать запись';

  @override
  String get rolePlayDeleteRecording => 'Удалить эту запись?';

  @override
  String get rolePlayStart => 'Начать ролевую игру';

  @override
  String get rolePlayYourTurn => 'Ваша очередь';

  @override
  String get rolePlayPartnerTurn => 'Очередь Bantera';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Реплика $cue из $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return 'Совпадение: $percent%';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Прочитайте всю реплику с совпадением не менее $percent%.';
  }

  @override
  String get rolePlaySkip => 'Пропустить';

  @override
  String get rolePlaySkipped => 'Пропущено';

  @override
  String get rolePlayListening => 'Микрофон включён · Говорите';

  @override
  String get rolePlayGettingReady => 'Подготовка…';

  @override
  String get rolePlayTryAgain => 'Попробовать снова';

  @override
  String get rolePlayRetryLine => 'Произнесите реплику ещё раз.';

  @override
  String get rolePlayCongratulations => 'Поздравляем!';

  @override
  String get rolePlayComplete => 'Диалог завершён';

  @override
  String get rolePlayPlaybackError => 'Не удалось воспроизвести эту реплику.';

  @override
  String get rolePlayRecognitionError =>
      'Не удалось распознать речь. Проверьте доступ к микрофону и попробуйте снова.';

  @override
  String get rolePlayReplay => 'Сыграть ещё раз';

  @override
  String get rolePlayFinish => 'Готово';

  @override
  String get rolePlayHeard => 'Распознанная речь';
}
