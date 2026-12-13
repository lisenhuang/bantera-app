// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => '언어 연습, 큐마다.';

  @override
  String get authContinueWithApple => 'Apple로 계속';

  @override
  String get authContinueWithGoogle => 'Google로 계속';

  @override
  String get authAppleUnavailable => '이 기기에서는 Apple로 로그인을 사용할 수 없습니다.';

  @override
  String get authOrSignInEmail => '또는 이메일로 로그인';

  @override
  String get authEmail => '이메일';

  @override
  String get authPassword => '비밀번호';

  @override
  String get authSigningIn => '로그인 중…';

  @override
  String get authSignIn => '로그인';

  @override
  String get authSignInWithEmail => '이메일로 로그인';

  @override
  String get validationEnterEmail => '이메일을 입력하세요.';

  @override
  String get validationValidEmail => '올바른 이메일을 입력하세요.';

  @override
  String get validationEnterPassword => '비밀번호를 입력하세요.';

  @override
  String get onboardingTitle => '프로필 설정';

  @override
  String get onboardingSubtitle => 'Bantera가 연습과 채팅을 맞춤 설정하는 데 사용합니다.';

  @override
  String get onboardingNameTitle => '어떤 이름으로 표시할까요?';

  @override
  String get onboardingNameSubtitle =>
      'Apple에서 이름을 제공한 경우 미리 입력했습니다. 지금 변경할 수 있습니다.';

  @override
  String get onboardingClearName => '이름 지우기';

  @override
  String get onboardingNativeLanguageTitle => '모국어는 무엇인가요?';

  @override
  String get onboardingNativeLanguageSubtitle => '번역과 언어 그룹에 사용합니다.';

  @override
  String get onboardingLearningLanguageTitle => '어떤 언어를 배우고 있나요?';

  @override
  String get onboardingLearningLanguageSubtitle => '연습 콘텐츠와 학습 그룹에 사용합니다.';

  @override
  String get onboardingAvatarTitle => '프로필 이미지 추가';

  @override
  String get onboardingAvatarSubtitle => '사진을 선택하거나 계속 진행하면 Bantera가 생성합니다.';

  @override
  String get onboardingAvatarGenderTitle => '프로필 이미지 생성';

  @override
  String get onboardingAvatarGenderBody =>
      'Bantera가 프로필 이미지를 생성할 방식을 선택하세요. 이 선택은 저장되지 않으며 이 이미지 생성에만 사용됩니다.';

  @override
  String get onboardingAvatarGenderMale => '남성';

  @override
  String get onboardingAvatarGenderFemale => '여성';

  @override
  String get onboardingChoosePhoto => '사진 선택';

  @override
  String get onboardingChangePhoto => '사진 변경';

  @override
  String get onboardingUseGeneratedAvatar => '생성된 아바타 사용';

  @override
  String get onboardingUseCurrentPhoto => '현재 사진 사용';

  @override
  String get onboardingChooseLanguage => '언어 선택';

  @override
  String get onboardingBack => '뒤로';

  @override
  String get onboardingFinish => '완료';

  @override
  String get onboardingLoadingProfile => '프로필 불러오는 중...';

  @override
  String get onboardingSavingProfile => '프로필 저장 중...';

  @override
  String get onboardingLoadFailed => '문제가 발생했습니다. 다시 시도하세요.';

  @override
  String get onboardingSearchHint => '언어 검색…';

  @override
  String get onboardingRetry => '다시 시도';

  @override
  String get onboardingNoMatching => '일치하는 언어가 없습니다.';

  @override
  String get onboardingFailedSave => '저장하지 못했습니다.';

  @override
  String get settingsTitle => '설정';

  @override
  String get sectionAppearance => '모양';

  @override
  String get sectionAccount => '계정';

  @override
  String get sectionRateAndShare => '평가 및 공유';

  @override
  String get sectionLanguage => '표시 언어';

  @override
  String get sectionPermissions => '권한';

  @override
  String get sectionNotifications => '알림';

  @override
  String get languageSectionSubtitle => '앱 표시 언어를 선택하세요. 시스템은 기기 설정을 따릅니다.';

  @override
  String get themeLabel => '테마';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get themeSystem => '시스템';

  @override
  String get languageEnglish => '영어';

  @override
  String get languageChineseSimplified => '중국어(간체)';

  @override
  String get languageKorean => '한국어';

  @override
  String get languageJapanese => '일본어';

  @override
  String get signedOutLabel => '로그아웃됨';

  @override
  String get noActiveSession => '활성 Bantera 세션이 없습니다';

  @override
  String signedInWith(String provider) {
    return '$provider(으)로 로그인함';
  }

  @override
  String get editProfile => '프로필 편집';

  @override
  String get more => '더보기';

  @override
  String get appPermissionsTitle => '앱 권한';

  @override
  String get appPermissionsSubtitle => '이 기기에서 Bantera가 사용하는 접근을 확인합니다.';

  @override
  String get permissionsIntro =>
      'Bantera는 녹음, 음성 비교, 네트워크 접근을 위해 이 기기 설정을 사용합니다.';

  @override
  String get permissionsOpenSettings => 'iPhone 설정 열기';

  @override
  String get permissionsRefresh => '새로고침';

  @override
  String get permissionMicrophoneTitle => '마이크';

  @override
  String get permissionMicrophoneDescription => '연습 시도와 음성 메시지를 녹음합니다.';

  @override
  String get permissionSpeechTitle => '음성 인식';

  @override
  String get permissionSpeechDescription => '연습 녹음과 음성 메시지를 전사합니다.';

  @override
  String get permissionMobileDataTitle => '모바일 데이터';

  @override
  String get permissionMobileDataDescription =>
      '이 iPhone이 Wi-Fi에 연결되어 있지 않을 때 Bantera를 사용합니다.';

  @override
  String get permissionStatusAllowed => '허용됨';

  @override
  String get permissionStatusLimited => '제한됨';

  @override
  String get permissionStatusNotAllowed => '허용 안 됨';

  @override
  String get permissionStatusUnknown => '알 수 없음';

  @override
  String get signOut => '로그아웃';

  @override
  String get signOutDialogTitle => '로그아웃할까요?';

  @override
  String get signOutDialogBody => '다시 사용하려면 로그인해야 합니다.';

  @override
  String get cancel => '취소';

  @override
  String get closeLabel => '닫기';

  @override
  String get longerDialogues => '긴 대화';

  @override
  String get navDiscover => '대화';

  @override
  String get navCreate => '만들기';

  @override
  String get navProfile => '프로필';

  @override
  String get navGoal => '목표';

  @override
  String get chatsTitle => '채팅';

  @override
  String get chatNoChatsYet => '아직 채팅이 없습니다.';

  @override
  String get chatHideSameNativeSpeakers => '모국어가 같은 사람 숨기기';

  @override
  String get chatOnlineSection => '온라인';

  @override
  String get chatDirectMessagesSection => 'DM';

  @override
  String chatAudioDuration(String duration) {
    return '오디오 $duration';
  }

  @override
  String get chatEnableNotifications => '알림 켜기';

  @override
  String get chatMuteNotifications => '알림 음소거';

  @override
  String get chatBlockUser => '사용자 차단';

  @override
  String get chatDeleteDm => 'DM 삭제';

  @override
  String get chatCall => '통화';

  @override
  String get chatStartAudioCall => '음성 통화';

  @override
  String get chatStartVideoCall => '영상 통화';

  @override
  String get chatAudioCalling => '음성 통화 거는 중...';

  @override
  String get chatVideoCalling => '영상 통화 거는 중...';

  @override
  String get chatAudioIncoming => '음성 전화 수신';

  @override
  String get chatVideoIncoming => '영상 전화 수신';

  @override
  String get chatCallConnecting => '연결 중...';

  @override
  String get chatCallAccept => '받기';

  @override
  String get chatCallDecline => '거절';

  @override
  String get chatCallEnd => '종료';

  @override
  String get chatCallMute => '음소거';

  @override
  String get chatCallUnmute => '음소거 해제';

  @override
  String get chatCallSpeaker => '스피커';

  @override
  String get chatCallCamera => '카메라';

  @override
  String get chatCallSwitchCamera => '전환';

  @override
  String get chatCallIssueTitle => '통화 문제';

  @override
  String get chatCallMicrophoneDenied => '통화를 시작하려면 Bantera에 마이크 권한이 필요합니다.';

  @override
  String get chatCallMicrophoneSettings =>
      'Bantera의 마이크 접근이 꺼져 있습니다. 설정에서 통화용으로 켜 주세요.';

  @override
  String get chatCallCameraDenied => '영상 통화를 시작하려면 Bantera에 카메라 권한이 필요합니다.';

  @override
  String get chatCallCameraSettings =>
      'Bantera의 카메라 접근이 꺼져 있습니다. 설정에서 영상 통화용으로 켜 주세요.';

  @override
  String get chatCallBusy => '이 사용자는 다른 통화 중입니다.';

  @override
  String get chatCallUnavailable => '이 사용자는 지금 통화를 받을 수 없습니다.';

  @override
  String get chatCallNetworkRestricted =>
      '현재 네트워크에서는 통화를 연결할 수 없습니다. Wi-Fi 또는 다른 네트워크를 사용해 보세요.';

  @override
  String get chatCallFailed => '통화를 시작할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get chatGroupReady => '이 그룹에서 음성 메시지를 보낼 수 있습니다.';

  @override
  String get chatHoldToStartDm => '길게 눌러 녹음하고 DM을 시작하세요.';

  @override
  String get chatNoGroupAudio => '아직 그룹 오디오가 없습니다.';

  @override
  String get chatNoDmAudio => '이 DM에는 아직 오디오가 없습니다.';

  @override
  String get chatSendingAudio => '오디오 보내는 중...';

  @override
  String get chatRecordingReleaseToSend => '녹음 중...손을 떼면 전송';

  @override
  String get chatHoldToRecordAudio => '길게 눌러 오디오 녹음';

  @override
  String get chatTapOrHoldToRecordAudio => '탭하거나 길게 눌러 녹음';

  @override
  String get chatTapToSendAudio => '탭하여 보내기';

  @override
  String get chatRecordingStatus => '녹음 중...';

  @override
  String get chatGroupLabel => '그룹';

  @override
  String get chatNotificationsEnabledForDm => '이 DM의 알림을 켰습니다.';

  @override
  String get chatNotificationsMutedForDm => '이 DM의 알림을 음소거했습니다.';

  @override
  String chatBlockUserTitle(String user) {
    return '$user님을 차단할까요?';
  }

  @override
  String get chatBlockUserBody =>
      '차단을 해제할 때까지 DM 보내기와 공유 그룹 메시지에서 서로 보이지 않습니다.';

  @override
  String chatBlockUserSuccess(String user) {
    return '$user님을 차단했습니다.';
  }

  @override
  String get chatBlockUserFailed => '이 사용자를 차단하지 못했습니다. 다시 시도하세요.';

  @override
  String get chatDeleteMessage => '메시지 삭제';

  @override
  String get chatDeleteMessageTitle => '이 메시지를 삭제할까요?';

  @override
  String get chatDeleteMessageBody => '이 메시지는 대화의 모든 사람에게서 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get chatDeleteMessageSuccess => '메시지가 삭제되었습니다';

  @override
  String get chatDeleteMessageFailed => '메시지를 삭제하지 못했습니다. 다시 시도하세요.';

  @override
  String get chatDeleteDmTitle => '이 DM을 삭제할까요?';

  @override
  String get chatDeleteDmBody => '목록에서만 제거됩니다. 나중에 새 메시지가 오면 다시 나타날 수 있습니다.';

  @override
  String get chatMicrophoneRequiredTitle => '마이크가 필요합니다';

  @override
  String get chatMicrophoneRequiredSettings =>
      '채팅 오디오를 녹음하려면 Bantera에 마이크 접근 권한이 필요합니다. 설정에서 켜 주세요.';

  @override
  String get chatMicrophoneRequiredBody =>
      '채팅 오디오를 녹음하려면 Bantera에 마이크 접근 권한이 필요합니다.';

  @override
  String get chatGroupNotReady => '이 그룹은 아직 준비되지 않았습니다.';

  @override
  String get chatMessageAction => '메시지';

  @override
  String get chatRetranscribe => '다시 전사';

  @override
  String get chatTranscribe => '전사';

  @override
  String get chatTranscribingOnDevice => '이 iPhone에서 전사 중...';

  @override
  String get chatTranscriptionFailed => '전사하지 못했습니다. 다시 시도하세요.';

  @override
  String get chatTranslate => '번역';

  @override
  String get chatRetranslate => '다시 번역';

  @override
  String get chatTranslating => '이 iPhone에서 번역 중...';

  @override
  String get chatTranslationFailed => '번역하지 못했습니다. 다시 시도하세요.';

  @override
  String get chatGroupSettingsTitle => '그룹 설정';

  @override
  String get chatNotifications => '알림';

  @override
  String get chatBlockedUsersMenu => '차단한 사용자';

  @override
  String get chatBlockedUsersTitle => '차단한 사용자';

  @override
  String get chatBlockedPeople => '차단한 사람';

  @override
  String get chatNoBlockedUsers => '차단한 사용자가 없습니다.';

  @override
  String get chatNoBlockedPeople => '아직 차단한 사람이 없습니다.';

  @override
  String get chatUnblock => '차단 해제';

  @override
  String chatUnblockUserTitle(String user) {
    return '$user님을 차단 해제할까요?';
  }

  @override
  String get chatUnblockUserBody => 'DM과 공유 그룹 메시지에서 서로 다시 보일 수 있습니다.';

  @override
  String get chatUnblockFailed => '이 사용자를 차단 해제하지 못했습니다. 다시 시도하세요.';

  @override
  String get chatNotificationsTitle => '채팅 알림';

  @override
  String get chatNotificationsSubtitle => '모든 기기에서 하나의 계정 전체 스위치를 사용합니다.';

  @override
  String get chatDisableAllNotificationsTitle => '채팅 알림을 끌까요?';

  @override
  String get chatDisableAllNotificationsBody =>
      '모든 기기에서 채팅 알림, 수신 전화 및 AI 알림이 꺼집니다. 이 메뉴나 설정에서 다시 켤 수 있습니다.';

  @override
  String get chatNotificationsDisabledTitle => '알림이 꺼져 있습니다';

  @override
  String get chatNotificationsDisabledSettings =>
      'Bantera 채팅 알림을 받으려면 설정에서 알림을 켜세요.';

  @override
  String get chatNotificationsDisabledBody => '채팅 알림을 켜려면 알림 권한이 필요합니다.';

  @override
  String get chatNotificationUpdateFailed => '채팅 알림을 업데이트하지 못했습니다. 다시 시도하세요.';

  @override
  String get savedTitle => '저장된 미디어';

  @override
  String get generateWithAiTitle => 'AI로 생성';

  @override
  String get practiceWithVideo => '동영상으로 연습';

  @override
  String get practiceLocalVideoTitle => '로컬 동영상 연습';

  @override
  String get uploadVideoTitle => '동영상 업로드';

  @override
  String get lessonDetailsTitle => '레슨 상세';

  @override
  String get accountMoreTitle => '더보기';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get deleteAccountSubtitle => '계정과 서버 데이터를 영구적으로 삭제';

  @override
  String get confirmDeletionTitle => '삭제 확인';

  @override
  String get deleteAccountImmediateBody =>
      '계정이 즉시 삭제됩니다. Bantera를 다시 쓰려면 새 계정을 만들어야 합니다.';

  @override
  String get deleteAccountConfirm => '계정 삭제';

  @override
  String get couldNotDeleteAccount => '계정을 삭제할 수 없습니다. 다시 시도하세요.';

  @override
  String get deleteAccountQuestionTitle => '계정을 삭제할까요?';

  @override
  String get deleteAccountQuestionBody =>
      '모든 개인 정보와 데이터가 서버에서 영구적으로 삭제되며 복구할 수 없습니다.';

  @override
  String get typeDeleteLabel => '계속하려면 \"DELETE\"를 입력하세요';

  @override
  String get continueLabel => '계속';

  @override
  String get confirmLabel => '확인';

  @override
  String get deleteLabel => '삭제';

  @override
  String get removeFromListLabel => '목록에서 제거';

  @override
  String get startLabel => '시작';

  @override
  String get doneLabel => '완료';

  @override
  String get discoverSearchHint => '제목이나 자막 검색…';

  @override
  String get discoverNoMoreResults => '더 이상 결과 없음';

  @override
  String get discoverSetLearningLanguagePrompt => '학습 언어를 설정하면 여기에 콘텐츠가 표시됩니다';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return '$language 공개 콘텐츠가 아직 없습니다';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return '$language의 $level 수준 공개 콘텐츠가 아직 없습니다';
  }

  @override
  String get discoverSetLanguageToDiscover => '학습 언어를 설정해 콘텐츠를 찾아보세요';

  @override
  String get mediaStartPractice => '연습 시작';

  @override
  String get mediaTranscript => '대본';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count줄)';
  }

  @override
  String get mediaShow => '펼치기';

  @override
  String get mediaHide => '접기';

  @override
  String get mediaNoTranscriptAvailable => '대본이 없습니다.';

  @override
  String get lessonSaveTooltip => '저장';

  @override
  String get lessonUnsaveTooltip => '저장 취소';

  @override
  String get mediaKindAudio => '오디오';

  @override
  String get mediaKindVideo => '동영상';

  @override
  String get practiceNoCues => '큐가 없습니다';

  @override
  String get practiceTranslating => '번역 중…';

  @override
  String get practiceShowTranscript => '대본 보기';

  @override
  String get practiceTranslate => '번역';

  @override
  String get practiceHideText => '글 숨기기';

  @override
  String get practiceTextLabel => '텍스트';

  @override
  String get practiceStop => '정지';

  @override
  String get practicePlayAll => '전체 재생';

  @override
  String get practiceCompare => '비교';

  @override
  String get practiceRecord => '녹음';

  @override
  String get practiceStopRecording => '중지';

  @override
  String get practiceRecords => '기록';

  @override
  String get practiceRecordsLocalOnlyFooter => '시도는 이 기기에만 저장되며 업로드되지 않습니다.';

  @override
  String get practiceRecordsEmpty => '이 문장에 저장된 시도가 없습니다.';

  @override
  String get practiceRecordingProcessError => '녹음을 처리하는 중 문제가 발생했습니다.';

  @override
  String get practiceStartOver => '처음부터';

  @override
  String get practiceTranscriptHidden => '대본 숨김';

  @override
  String get practiceListenCarefully => '잘 들어보세요…';

  @override
  String get practiceTranslationUnavailableForCue => '이 큐는 지금 번역할 수 없습니다.';

  @override
  String get practiceChooseTranslationLanguageTitle => '번역 언어 선택';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera가 듣기 연습을 이 언어로 번역하고 프로필에 저장해 다음에도 사용합니다.';

  @override
  String get practiceChangeTranslationLanguageTitle => '번역 언어 변경';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Bantera가 번역할 언어를 선택하세요. 새 선택이 프로필에 저장됩니다.';

  @override
  String get practiceConfirmTranslationLanguageTitle => '번역 언어 확인';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      '이 언어가 프로필에 저장되어 앞으로 듣기 연습의 기본 번역 언어로 사용됩니다.';

  @override
  String get practiceCouldNotSaveTranslationLanguage => '번역 언어를 저장할 수 없습니다.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      '이 대본에 사용할 수 있는 번역 언어를 찾을 수 없습니다.';

  @override
  String get practicePlayAllTitle => '섀도잉';

  @override
  String get practicePlayAllDescription => '큐 사이에 멈춤(따라 말하기):';

  @override
  String get practicePlayAllPauseZeroSeconds => '0초';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1초';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 큐 + 1초';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 큐 + 2초';

  @override
  String get practicePlayAllTimesPerCueTitle => '큐당 재생 횟수';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => '언어 검색';

  @override
  String get practiceTranslationInstalled => '설치됨';

  @override
  String get practiceTranslationDownload => '다운로드';

  @override
  String get practiceStartOverTitle => '처음부터?';

  @override
  String get practiceStartOverBody => '첫 번째 큐로 돌아갈까요?';

  @override
  String get practiceNextFromLastTitle => '첫 큐로 이동할까요?';

  @override
  String get practiceNextFromLastBody => '마지막 큐입니다. 첫 큐로 돌아갈까요?';

  @override
  String get practiceGoToFirstCue => '첫 큐로 이동';

  @override
  String get practiceVideoOpenError => '선택한 동영상을 열 수 없습니다.';

  @override
  String get practiceAudioLoading => '오디오 불러오는 중…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return '오디오 불러오는 중 $percent%';
  }

  @override
  String get practiceAudioError => '오디오를 불러올 수 없습니다. 다시 시도해 주세요.';

  @override
  String get compareRecordYourVersion => '내 버전 녹음';

  @override
  String compareTranscriptionLanguage(String locale) {
    return '전사 언어: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'iPhone 설정 열기';

  @override
  String get comparePauseAttempt => '시도 일시정지';

  @override
  String get comparePlayAttempt => '시도 재생';

  @override
  String get compareYourTranscribedAttempt => '전사된 시도';

  @override
  String get compareHighlightHint => 'Bantera가 다르게 인식한 단어는 강조됩니다.';

  @override
  String get compareUncertainHint => '점선 단어는 인식되었지만 확신이 낮습니다 — 발음을 확인하세요.';

  @override
  String get compareTryAgain => '다시 시도';

  @override
  String get compareDone => '완료';

  @override
  String get compareStatusTranscribing => 'iPhone에서 시도 전사 중…';

  @override
  String get compareStatusRecording => '녹음 중… 다시 탭하면 중지합니다.';

  @override
  String get compareStatusSavedAttempt =>
      '이 큐에 저장된 시도를 표시 중입니다. 다시 재생하거나 다시 시도하세요.';

  @override
  String get compareStatusReplayOrRetry => '이 시도를 다시 재생하거나 큐를 다시 연습할 수 있습니다.';

  @override
  String get compareStatusTapToRecord => '탭하여 이 큐의 버전을 녹음하세요.';

  @override
  String get compareCouldNotStartRecording => '지금은 녹음을 시작할 수 없습니다.';

  @override
  String get compareCouldNotAccessRecording => '녹음된 오디오에 접근할 수 없습니다.';

  @override
  String get compareNoTranscriptGenerated =>
      '이 시도에 대한 전사를 만들 수 없습니다. 마이크에 더 가까이서 다시 시도하세요.';

  @override
  String get compareRecentAttempts => '최근 시도';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera는 같은 큐에서 진행 상황을 볼 수 있도록 이 iPhone에 시도를 저장합니다.';

  @override
  String compareMatchedCount(int count) {
    return '일치 $count개';
  }

  @override
  String compareDifferentCount(int count) {
    return '다름 $count개';
  }

  @override
  String compareMissingCount(int count) {
    return '누락 $count개';
  }

  @override
  String compareUncertainCount(int count) {
    return '불명확 $count개';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Bantera의 마이크 접근이 꺼져 있습니다. iPhone 설정 > Bantera > 마이크에서 켜 주세요.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      '이 iPhone이 Bantera의 마이크 사용을 제한하고 있습니다. 스크린 타임·기기 관리·시스템 설정을 확인하세요.';

  @override
  String get compareMicrophoneDeniedDefault =>
      '내 버전을 녹음하려면 마이크 권한이 필요합니다. 이전에 요청을 닫았다면 iPhone 설정 > Bantera > 마이크에서 켜 주세요.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Bantera의 음성 인식 접근이 꺼져 있습니다. iPhone 설정 > Bantera > 음성 인식에서 켜 주세요.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      '이 iPhone이 Bantera의 음성 인식 사용을 제한하고 있습니다. 스크린 타임·기기 관리·시스템 설정을 확인하세요.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      '현재 이 iPhone에서 음성 인식을 사용할 수 없습니다.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      '현재 이 iPhone에서 이 연습 언어의 음성 인식을 사용할 수 없습니다.';

  @override
  String get comparePlayAttemptTooltip => '시도 재생';

  @override
  String get comparePauseAttemptTooltip => '시도 일시정지';

  @override
  String get createWhatToday => '오늘 무엇을 하시겠어요?';

  @override
  String get createPracticeVideo => '동영상 연습';

  @override
  String get createYourMedia => '내 미디어';

  @override
  String get createTryAgain => '다시 시도';

  @override
  String get createUploadedVideosEmptyHint =>
      '업로드한 동영상이 여기에 표시되며, 언제든 열어 큐별로 연습할 수 있습니다.';

  @override
  String get createUploadingTips => '업로드 팁';

  @override
  String get createUploadingTipsBody =>
      '참여도를 위해 오디오는 3분 이내로 유지하세요. 자막은 자동으로 생성됩니다!';

  @override
  String get createOnThisIphone => '이 iPhone에 있는 동영상';

  @override
  String get createLocalVideosEmptyHint =>
      '로컬로 연습한 동영상은 이 iPhone에 저장되어 나중에 다시 열 수 있으며 다시 전사할 필요가 없습니다.';

  @override
  String get createOnDeviceBadge => '기기 내';

  @override
  String get createSignInToLoadVideos => '업로드한 동영상을 불러오려면 다시 로그인하세요.';

  @override
  String createVideoMetaCues(int count) {
    return '큐 $count개';
  }

  @override
  String get createPublicBadge => '공개';

  @override
  String get createPrivateBadge => '비공개';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => '저장한 동영상을 삭제할까요?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera가 이 iPhone에서 \"$title\"을(를) 제거하고 저장된 대본 큐를 삭제합니다.';
  }

  @override
  String get createDeleteMediaTitle => '미디어를 삭제할까요?';

  @override
  String createDeleteMediaBody(String title) {
    return '\"$title\"과(와) 대본이 영구 삭제됩니다. 되돌릴 수 없습니다.';
  }

  @override
  String get removeFromListTitle => '목록에서 제거할까요?';

  @override
  String get removeFromListBody => '이 항목은 목록에서 제거되며 되돌릴 수 없습니다.';

  @override
  String get editProfileChangeImage => '프로필 사진 변경';

  @override
  String get editProfileUploading => '업로드 중…';

  @override
  String get editProfileNameLabel => '이름';

  @override
  String get editProfileNameHint => 'Bantera에 어떻게 표시할까요?';

  @override
  String get editProfileSaveNameButton => '이름 저장';

  @override
  String get editProfileSaving => '저장 중…';

  @override
  String get editProfileLanguagesSection => '언어';

  @override
  String get editProfileMyNativeLanguage => '모국어';

  @override
  String get editProfileMyNativeLanguageSubtitle => '모국어 또는 첫 언어';

  @override
  String get editProfileLearningLanguage => '학습 언어';

  @override
  String get editProfileLearningLanguageSubtitle => '연습하고 싶은 언어';

  @override
  String get editProfileImageUpdated => '프로필 사진이 업데이트되었습니다.';

  @override
  String get editProfileNameUpdated => '이름이 업데이트되었습니다.';

  @override
  String get editProfileEnterName => '이름을 입력하세요.';

  @override
  String get editProfileNameMaxLength => '80자 이하여야 합니다.';

  @override
  String get editProfileCouldNotLoadLanguages => '언어 목록을 불러올 수 없습니다.';

  @override
  String get languagePickerNone => '없음';

  @override
  String get languagePickerClearSelection => '선택 해제';

  @override
  String get languagePickerNoMatchingLanguages => '언어를 찾을 수 없습니다.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages개 언어 · $accents개 억양';
  }

  @override
  String get editProfileNativeLanguageCleared => '모국어가 지워졌습니다.';

  @override
  String get editProfileLearningLanguageCleared => '학습 언어가 지워졌습니다.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return '모국어가 $language(으)로 설정되었습니다.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return '학습 언어가 $language(으)로 설정되었습니다.';
  }

  @override
  String get profileLanguageSettings => '언어 설정';

  @override
  String get profileLearningLabel => '학습';

  @override
  String get profileNotSet => '미설정';

  @override
  String get uploadedDetailYourAudio => '내 오디오';

  @override
  String get uploadedDetailYourVideo => '내 동영상';

  @override
  String get uploadedDetailDeleteAudioTitle => '오디오를 삭제할까요?';

  @override
  String get uploadedDetailDeleteAudioBody => '오디오와 대본이 영구 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get uploadedDetailDeleteVideoTitle => '동영상을 삭제할까요?';

  @override
  String get uploadedDetailDeleteVideoBody => '동영상과 대본이 영구 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get uploadedDetailAiGenerated => 'AI 생성';

  @override
  String get uploadedDetailFileSize => '파일 크기';

  @override
  String get uploadedDetailResolution => '해상도';

  @override
  String get uploadedDetailResolutionUnknown => '알 수 없음';

  @override
  String get uploadedDetailTranscribing => '전사 중…';

  @override
  String get uploadedDetailNoTranscriptCuesYet => '아직 전사 큐가 없습니다.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return '업로드한 연습 클립, 전사 큐 $count개.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      '전사에 실패했습니다. 추정 큐를 사용합니다.';

  @override
  String get uploadedDetailTranscriptionNoCues => '전사 결과에 큐가 없습니다.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => '내 업로드';

  @override
  String get aiGenLeaveTitle => '이 페이지에서 나갈까요?';

  @override
  String get aiGenLeaveBody => '오디오를 생성 중입니다. 지금 나가면 작업이 취소됩니다.';

  @override
  String get aiGenStay => '머무르기';

  @override
  String get aiGenLeave => '나가기';

  @override
  String get aiGenLoadingTitle => '오디오를 만드는 중…';

  @override
  String get aiGenLoadingSubtitle => '최대 1분 정도 걸릴 수 있습니다.';

  @override
  String get aiGenStepPreparingSpeechModel => '온디바이스 음성 모델 준비 중';

  @override
  String get aiGenStepWritingDialogue => '대화 작성 중';

  @override
  String get aiGenStepGeneratingAudio => '오디오 생성 중';

  @override
  String get aiGenStepAligningAudio => '오디오 정렬 중';

  @override
  String get aiGenStepTranscribing => '전사 중';

  @override
  String get aiGenStepCorrectingTranscript => '대본 교정 중';

  @override
  String get aiGenLanguageSection => '언어';

  @override
  String get aiGenSetLearningLanguagePrompt => '생성을 켜려면 학습 언어를 설정하세요';

  @override
  String get aiGenLoadingLanguage => '언어 불러오는 중…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return '\"$language\" 언어는 생성을 지원하지 않습니다.';
  }

  @override
  String get aiGenScenarioSection => '시나리오';

  @override
  String get aiGenScenarioOptionalHint => '선택 사항 — 비워 두면 무작위 시나리오가 사용됩니다.';

  @override
  String get aiGenCustomScenarioHint => '시나리오를 설명하세요…';

  @override
  String get aiGenDurationSection => '길이';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get aiGenGenerateButton => '생성';

  @override
  String get aiGenOwnershipNotice =>
      '여기서 생성하는 오디오는 Bantera 커뮤니티 콘텐츠가 되어 모든 학습자를 위한 연습 자료로 공개 공유됩니다.';

  @override
  String get aiGenOwnershipCheckbox => '이 오디오를 Bantera 커뮤니티 콘텐츠로 공유합니다';

  @override
  String get aiGenOwnershipConfirmTitle => '커뮤니티 콘텐츠로 공유하시겠습니까?';

  @override
  String get aiGenOwnershipConfirmCancel => '취소';

  @override
  String get aiGenOwnershipConfirmGenerate => '생성';

  @override
  String get aiGenFooterNotice =>
      'AI가 두 명의 대화를 쓰고 오디오로 합성합니다. 결과는 공개 연습 오디오로 저장됩니다.';

  @override
  String get aiScenarioCoffeeShop => '카페';

  @override
  String get aiScenarioLatestNews => '최신 뉴스';

  @override
  String get aiScenarioAirportReunion => '공항에서 재회';

  @override
  String get aiScenarioGroceryStore => '마트';

  @override
  String get aiScenarioDoctorVisit => '병원 진료';

  @override
  String get aiScenarioJobInterview => '취업 면접';

  @override
  String get aiScenarioNewNeighbour => '새 이웃';

  @override
  String get aiScenarioTechSupport => '기술 지원';

  @override
  String get aiScenarioBirthdaySurprise => '깜짝 생일 파티';

  @override
  String get aiScenarioGymTips => '헬스 팁';

  @override
  String get aiScenarioWeatherSmalltalk => '날씨 잡담';

  @override
  String get aiScenarioRestaurantOrder => '레스토랑 주문';

  @override
  String get aiScenarioBookRecommendation => '책 추천';

  @override
  String get aiScenarioBusDelay => '버스 지연';

  @override
  String get aiScenarioMovieDebate => '영화 토론';

  @override
  String get aiScenarioCustom => '사용자 지정…';

  @override
  String get errorNetworkUnreachable => 'Bantera에 연결할 수 없습니다. 인터넷 연결을 확인하세요.';

  @override
  String get errorNetworkCellularBlocked =>
      'Bantera의 모바일 데이터가 꺼져 있습니다. 설정에서 Bantera를 열고 모바일 데이터를 켜거나 Wi-Fi에 연결하세요.';

  @override
  String get errorTlsConnection => '보안 연결을 만들 수 없습니다.';

  @override
  String get settingsRateAppPrompt =>
      'Bantera가 마음에 드시나요? App Store에서 평점을 남겨 주시면 저희에게 큰 힘이 됩니다.';

  @override
  String get settingsRateAppButton => 'App Store에서 평가하기';

  @override
  String get settingsSharePrompt => '언어를 배우는 친구가 있나요? Bantera를 공유해 보세요.';

  @override
  String get settingsShareButton => 'Bantera 공유하기';

  @override
  String get settingsContactButton => '문의하기';

  @override
  String get localVideoDescription =>
      '사진 보관함에서 동영상을 선택하고 언어를 고른 다음, iPhone이 백그라운드에서 전사하면 단서별 연습을 시작하세요.';

  @override
  String get localVideoStep1Title => '1. 동영상 선택';

  @override
  String get localVideoChooseFromPhotos => '사진 보관함에서 선택';

  @override
  String get localVideoChooseDifferent => '다른 동영상 선택';

  @override
  String get localVideoSelectedFileLabel => '선택한 파일';

  @override
  String get localVideoSizeLabel => '크기';

  @override
  String get localVideoDurationLabel => '길이';

  @override
  String get localVideoLongVideoWarning =>
      '이 동영상은 3분 이상이므로 Bantera가 자막과 번역을 준비하는 데 더 많은 시간이 필요할 수 있습니다.';

  @override
  String get localVideoStep2Title => '2. 전사 언어';

  @override
  String get localVideoChooseLanguagePlaceholder => '음성 언어 선택';

  @override
  String get localVideoLanguageHint =>
      'Bantera는 마지막으로 선택한 언어를 기억하며, 연습 시작 시 기본적으로 전사 내용을 숨깁니다.';

  @override
  String get localVideoStep3Title => '3. 연습';

  @override
  String get localVideoPreparing => '준비 중...';

  @override
  String get localVideoPracticeHint =>
      'Bantera는 먼저 기기에서 전사한 후 업로드 없이 단서별 듣기 페이지를 엽니다.';

  @override
  String get localVideoStatusLongVideo =>
      '동영상이 길어 Bantera가 전사하고 준비하는 데 더 많은 시간이 필요할 수 있습니다.';

  @override
  String get localVideoStatusTranscribing => '기기에서 전사하고 연습 단서를 준비하는 중...';

  @override
  String get localVideoStatusSaving => '기기 연습 라이브러리에 동영상을 저장하는 중...';

  @override
  String get localVideoStatusTranslationLong =>
      '전사가 완료되었습니다. 저장된 언어로 번역도 준비 중이므로 긴 동영상은 시간이 더 걸릴 수 있습니다.';

  @override
  String get localVideoStatusTranslation =>
      '전사가 완료되었습니다. 저장된 언어로 번역을 준비하는 중...';

  @override
  String get localVideoPickerTitle => '음성 언어 선택';

  @override
  String get savedCuesTitle => '저장된 구간';

  @override
  String get savedCuesEmpty => '아직 저장된 구간이 없습니다. 연습 중 북마크 아이콘을 탭하여 구간을 저장하세요.';

  @override
  String get savedCuesDeleteTooltip => '저장된 구간 삭제';

  @override
  String get savedCuesDeleteConfirmTitle => '이 구간을 삭제할까요?';

  @override
  String get savedCuesDeleteConfirmBody => '이 구간이 저장 목록에서 삭제됩니다.';

  @override
  String get savedCuesDeleteAllTooltip => '저장된 구간 모두 삭제';

  @override
  String get savedCuesDeleteAllConfirmTitle => '모든 저장된 구간을 삭제할까요?';

  @override
  String get savedCuesDeleteAllConfirmBody => '저장된 구간이 모두 영구적으로 삭제됩니다.';

  @override
  String get updateAlertTitle => '업데이트 가능';

  @override
  String get updateAlertMessage =>
      '새로운 버전의 Bantera가 출시되었습니다. 지금 업데이트하여 최신 기능과 개선 사항을 누려보세요.';

  @override
  String get updateCurrentVersionLabel => '현재 버전';

  @override
  String get updateAppStoreVersionLabel => 'App Store 버전';

  @override
  String get updateAlertUpdate => '업데이트';

  @override
  String get updateAlertLater => '나중에';

  @override
  String get checkForUpdateButton => '업데이트 확인';

  @override
  String get upToDateAlertTitle => '최신 버전입니다';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version이(가) 최신 버전입니다.';
  }

  @override
  String get sectionSupport => '지원';

  @override
  String get permissionActionAllow => '허용';

  @override
  String get audioLevelBeginner => '초급';

  @override
  String get audioLevelIntermediate => '중급';

  @override
  String get audioLevelAdvanced => '고급';

  @override
  String get audioLevelAll => '모든 수준';

  @override
  String get audioLevelSelect => '수준 선택';

  @override
  String get audioLevelSection => '수준';

  @override
  String get audioLevelRequired => '오디오를 생성하기 전에 수준을 선택하세요.';

  @override
  String get wordActivityTitle => '나의 성과';

  @override
  String get wordActivityToday => '오늘';

  @override
  String get wordActivityThisWeek => '이번 주';

  @override
  String get wordActivityTotal => '전체';

  @override
  String get wordActivityListened => '들은 단어';

  @override
  String get wordActivitySpoken => '말한 단어';

  @override
  String get wordActivityHint => '전사 내용을 기준으로 추정합니다. 반복 재생도 다시 집계됩니다.';

  @override
  String get dailyGoalTitle => '일일 목표';

  @override
  String get dailyGoalSet => '일일 목표 설정';

  @override
  String get dailyGoalEdit => '목표 수정';

  @override
  String get dailyGoalChoose => '일일 목표 선택';

  @override
  String dailyGoalPreset(String minutes) {
    return '하루 $minutes분';
  }

  @override
  String get dailyGoalHourPreset => '하루 1시간';

  @override
  String get dailyGoalCustom => '직접 설정';

  @override
  String get dailyGoalListeningTarget => '하루 듣기 단어 수';

  @override
  String get dailyGoalSpeakingTarget => '하루 말하기 단어 수';

  @override
  String dailyGoalEstimate(String minutes) {
    return '약 $minutes분';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return '총 약 $minutes분';
  }

  @override
  String get dailyGoalTimeHint =>
      '분당 듣기 120단어, 말하기 60단어로 계산합니다. 쉬는 시간과 속도에 따라 더 걸릴 수 있습니다. 목표는 계정별로 이 기기에 저장됩니다.';

  @override
  String get dailyGoalValidation => '0부터 100,000까지 정수를 입력하세요. 0은 목표 없음입니다.';

  @override
  String get dailyGoalRemove => '목표 삭제';

  @override
  String get dailyGoalRemoveConfirmation => '일일 목표와 알림을 삭제할까요? 단어 수 기록은 유지됩니다.';

  @override
  String get dailyGoalReached => '오늘의 목표 달성';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target단어';
  }

  @override
  String get dailyGoalSaveFailed => '목표를 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get wordActivityShare => '공유';

  @override
  String get wordActivityPreview => '미리보기';

  @override
  String wordActivityShareHeading(String language) {
    return '하고 싶은 말,\n소리 내어 봐요.';
  }

  @override
  String get wordActivitySavePhotos => '사진에 저장';

  @override
  String get wordActivitySaved => '사진에 저장됨';

  @override
  String get wordActivitySaveFailed => '이미지를 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get wordActivityShareFailed => '이미지를 공유하지 못했습니다. 다시 시도하세요.';

  @override
  String get wordActivityPhotoPermission =>
      '설정에서 Bantera의 사진 추가를 허용한 후 다시 시도하세요.';

  @override
  String get wordActivityScanToJoin => '스캔하고 함께 연습해요';

  @override
  String get dailyGoalNoRequirement => '목표 없음';

  @override
  String wordActivityLearningLanguage(String language) {
    return '학습 중: $language';
  }

  @override
  String get wordActivityLegacyLabel => '이전 활동 (언어 알 수 없음)';

  @override
  String get saveLabel => '저장';

  @override
  String get wordActivityShareToNativeGroup => '모국어 그룹에 공유';

  @override
  String get wordActivitySentToGroup => '그룹에 공유했어요';

  @override
  String get dailyGoalNotificationLabel => '일일 목표 알림';

  @override
  String get dailyGoalNotificationHint =>
      '일일 목표를 완료하지 못하면 알려 주세요. 내 시간대를 사용합니다.';

  @override
  String get dailyGoalReminderTitle => '오늘 조금 더 연습해 보세요';

  @override
  String get dailyGoalReminderBody =>
      '아직 일일 목표를 완료하지 못했어요. 듣기와 말하기 연습을 계속해 보세요.';

  @override
  String get dailyGoalNotificationTime => '알림 시간';

  @override
  String get dailyGoalRepeatLabel => '반복';

  @override
  String get dailyGoalRepeatNever => '없음';

  @override
  String get dailyGoalRepeatEveryDay => '매일';

  @override
  String get dailyGoalRepeatWeekdays => '평일';

  @override
  String get dailyGoalRepeatWeekends => '주말';

  @override
  String get dailyGoalRepeatOnceHint => '다음 설정 시간에 한 번만 알림을 보내며 반복하지 않습니다.';

  @override
  String get discoverAllAccents => '모든 억양';

  @override
  String get wordActivityShareToday => '오늘의 연습';

  @override
  String get wordActivityShareSpokenToday => '오늘 말한 단어';

  @override
  String wordActivityShareWordUnit(int count) {
    return '개';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '들은 단어도 $countString개';
  }

  @override
  String get wordActivityShareEncouragement => '말 한마디도 소중한 연습.';

  @override
  String get wordActivityShareInvitation => '함께 연습하고, 자신 있게 말해요.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': '오늘 $progress단어를 들었어요',
      'week': '이번 주 $progress단어를 들었어요',
      'other': '지금까지 $progress단어를 들었어요',
    });
    return '$_temp0';
  }

  @override
  String wordActivitySpeakingSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': '오늘 $progress단어를 말했어요',
      'week': '이번 주 $progress단어를 말했어요',
      'other': '지금까지 $progress단어를 말했어요',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => '듣기';

  @override
  String get wordActivitySpeaking => '말하기';

  @override
  String get wordActivityTrend => '연습 추이';

  @override
  String get wordActivitySevenDays => '7일';

  @override
  String get wordActivityThirtyDays => '30일';

  @override
  String get wordActivityWords => '단어 수';

  @override
  String get wordActivityTrendEmpty => '이 기간에는 아직 연습 기록이 없어요.';

  @override
  String get wordActivityAllTime => '전체';

  @override
  String get profileLibraryTitle => '내 연습 보관함';

  @override
  String get practiceHistoryTitle => '연습 기록';

  @override
  String get practiceHistorySubtitle => '진행 상황을 확인하고 이어서 연습하세요';

  @override
  String get profileSavedMediaSubtitle => '저장한 오디오와 동영상';

  @override
  String get profileSavedCuesSubtitle => '연습하고 싶은 문장 복습';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '자막 $completed/$total개 청취 완료';
  }

  @override
  String get practiceHistoryEmpty => '다음 연습부터 기록해 보세요';

  @override
  String get practiceHistoryDeviceNote =>
      '레슨을 연습하면 진행 상황이 표시됩니다. 기록은 이 기기에 저장됩니다.';

  @override
  String get practiceHistoryRemoveBody =>
      '이 레슨을 기록에서 삭제하고 진행 상황과 재개 위치를 초기화할까요? 저장한 미디어, 자막과 단어 수 합계는 유지됩니다.';

  @override
  String get practiceHistoryUnavailable => '이 미디어가 기기에 없습니다. 기록에서 삭제할 수 있습니다.';

  @override
  String get aiSavedDialogues => '저장한 대화';

  @override
  String get aiSaveDialogue => '대화 저장';

  @override
  String get aiSaveDialogueConfirmTitle => '이 대화를 저장할까요?';

  @override
  String get aiSaveDialogueConfirmBody => '저장한 대화에서 이 메시지로 돌아올 수 있습니다.';

  @override
  String get aiUnsaveDialogue => '대화 저장 취소';

  @override
  String get aiSavedDialoguesEmpty => '아직 저장한 대화가 없습니다';

  @override
  String get aiDialogueYou => '나';

  @override
  String get aiClearHistory => '채팅 삭제';

  @override
  String get aiClearHistoryBody =>
      '이 기기의 AI 메시지, 오디오 및 대화 기억을 삭제할까요? 현재 통화도 종료됩니다. 학습 자료, 프로필 및 예약 통화는 유지됩니다.';

  @override
  String get aiLocalHistory =>
      '받은 AI 대화 기록은 이 기기에 저장돼요. 답변에 필요한 맥락은 AI로 전송돼요. 알림 일정과 메모는 서버에 저장되며, 알림 음성은 수신하거나 취소할 때까지 최대 7일간 임시 보관돼요.';

  @override
  String get aiSayingGoodbye => '작별 인사 중';

  @override
  String get aiSend => '보내기';

  @override
  String get aiPlayAudio => '오디오 재생';

  @override
  String get aiWelcome => '언어 연습 파트너입니다. 음성 메시지를 보내거나 9분 음성 통화를 시작하세요.';

  @override
  String get aiChatSubtitle => '음성 메시지 및 음성 통화';

  @override
  String get aiRecordVoiceMessage => '음성 메시지 녹음';

  @override
  String get aiPrivacyNotice => '개인정보 안내';

  @override
  String get aiUsageTitle => '사용 방법';

  @override
  String get aiUsageBody =>
      '음성 버튼을 길게 누른 뒤 놓으면 전송됩니다. 마이크를 눌러 녹음할 수도 있습니다. 3분이 되면 자동 전송됩니다. Bantera AI와 학습 중인 언어와 억양으로 말하기와 듣기를 연습하세요.\n\n전화 아이콘을 누르면 9분 음성 통화가 시작되고 AI가 먼저 인사합니다. 필요할 때 메시지의 번역 버튼을 누르세요.\n\n“10분 후에 전화해서 영어 연습하라고 알려 줘”처럼 시간과 알림 내용을 말하세요. 시간만 말하면 AI가 예약 전에 무엇을 알려 줄지 물어봅니다.\n\niPhone에서 통화 알림을 켜고 인터넷 연결을 유지하세요. 전화를 받으면 알림을 들을 수 있습니다. 전화가 늦게 올 수도 있습니다.\n\n“10분 후에 연습하라고 알려 줘”라고 하면 음성 메시지가 와요. 통화를 원할 때만 “전화해 줘”라고 하세요. 현재 시간대로 표시되며 최근 알림은 7일간 보관돼요.\n\n받은 AI 대화 기록은 이 기기에 저장돼요. 답변에 필요한 맥락은 AI로 전송돼요. 알림 일정과 메모는 서버에 저장되며, 알림 음성은 수신하거나 취소할 때까지 최대 7일간 임시 보관돼요.';

  @override
  String get aiCallConfirmTitle => '음성 통화를 시작할까요?';

  @override
  String get aiCallConfirmBody =>
      'Bantera AI와 최대 9분 동안 대화할 수 있어요. AI가 먼저 인사합니다.';

  @override
  String get aiCallConfirmStart => '통화 시작';

  @override
  String get aiReplying => 'Bantera AI가 답변 중…';

  @override
  String get aiRemindersTitle => '알림';

  @override
  String get aiReminderMessage => '음성 메시지';

  @override
  String get aiReminderCall => '음성 통화';

  @override
  String get aiReminderEmpty => '예약된 알림이 없어요';

  @override
  String get aiReminderCancelTitle => '이 알림을 취소할까요?';

  @override
  String get aiReminderPending => '예약됨';

  @override
  String get aiReminderPreparing => '진행 중';

  @override
  String get aiReminderReady => '준비됨';

  @override
  String get aiReminderDelivered => '전달됨';

  @override
  String get aiReminderCancelled => '취소됨';

  @override
  String get aiReminderMissedCall => '부재중 전화';

  @override
  String get aiReminderNoAnswerRecorded => '응답 기록 없음';

  @override
  String get aiReminderFailed => '전달되지 않음';

  @override
  String get aiReminderScheduleHelp =>
      '“10분 후에 연습하라고 알려 줘”라고 하면 음성 메시지가 와요. 통화를 원할 때만 “전화해 줘”라고 하세요. 현재 시간대로 표시되며 최근 알림은 7일간 보관돼요.';

  @override
  String get aiReplyInterrupted => '응답이 중단되었습니다.';

  @override
  String get aiWebSearching => '웹 검색 중…';

  @override
  String get aiWebUnavailable => '검색할 수 없습니다';

  @override
  String get aiWebSources => '출처';

  @override
  String get aiWebSearchHelp =>
      'Bantera AI에게 웹 검색을 요청할 수 있습니다. 기기에서 검색어를 DuckDuckGo로 보내고 결과 요약을 AI에 전달합니다. 출처를 누르면 열립니다. 검색이 불가능할 때도 있습니다.';

  @override
  String get aiImages => '이미지';

  @override
  String get aiImagesSearching => '이미지 검색 중…';

  @override
  String get aiImagesUnavailable => '이미지를 불러올 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get aiImageShare => '이미지 저장 또는 공유';

  @override
  String get aiImagesHelp =>
      '이미지 검색은 이 기기에서 실행됩니다. 카메라, 사진 또는 파일에서 최대 4장의 이미지를 음성 메시지에 첨부할 수 있습니다. 첨부 이미지와 음성은 Bantera를 통해 AI로 전송되어 처리되며, Bantera 서버에는 이 이미지가 저장되지 않습니다. 사본은 이 기기의 채팅 기록에 남습니다. 이미지를 탭하면 확대됩니다. 웹 이미지에는 이용 권한을 확인할 수 있는 출처 링크가 포함됩니다.';

  @override
  String get aiImagesRights => '이용 권한은 출처에서 확인하세요';

  @override
  String get vocabTitle => '단어장';

  @override
  String get vocabAdd => '단어 추가';

  @override
  String get vocabEdit => '단어 수정';

  @override
  String get vocabRemove => '이 단어를 삭제할까요?';

  @override
  String get vocabWord => '단어 또는 구문';

  @override
  String get vocabMeaning => '간단한 뜻';

  @override
  String get vocabExample => '예문 (선택)';

  @override
  String get vocabRequired => '이 항목을 입력해 주세요.';

  @override
  String get vocabSaved => '개의 저장된 단어';

  @override
  String get vocabDue => '복습할 단어';

  @override
  String get vocabAll => '모든 단어';

  @override
  String get vocabNewest => '최신순';

  @override
  String get vocabOldest => '오래된순';

  @override
  String get vocabLearned => '추가일';

  @override
  String get vocabReviewed => '복습 완료';

  @override
  String get vocabMarkReviewed => '복습 완료로 표시';

  @override
  String get vocabSearch => '단어 또는 뜻 검색';

  @override
  String get vocabEmpty => '여기서 새 단어를 모아 보세요';

  @override
  String get vocabNoMatches => '일치하는 단어가 없어요';

  @override
  String get vocabDuplicate => '이미 저장된 단어예요.';

  @override
  String get vocabHelp =>
      'Bantera AI에게 단어 저장, 최근 단어 설명, 복습을 요청하세요. 여기서도 단어를 추가하고 수정할 수 있어요.';

  @override
  String get vocabPrivacy =>
      '이 기기에만 저장돼요. 요청한 단어는 답변을 위해 AI와 공유돼요. 채팅 기록을 지워도 단어장은 유지돼요.';

  @override
  String get aiKeysTitle => 'AI 키 설정';

  @override
  String get aiKeysDescription =>
      'Google 수업과 음성 채팅에 적용됩니다. 변경 사항은 새 요청부터 적용됩니다. 권한과 키는 관리자가 관리합니다.';

  @override
  String get aiKeysRegular => '일반 키만 사용';

  @override
  String get aiKeysFallback => '유료 키를 예비로 사용';

  @override
  String get aiKeysPaidOnly => '유료 키만 사용';

  @override
  String get aiAttachImages => '이미지 첨부';

  @override
  String get aiAttachmentHint => '이미지를 최대 4장 추가한 후 음성 메시지를 녹음하세요.';

  @override
  String get aiAttachmentLocked => '녹음 중에는 이미지를 변경할 수 없습니다. 변경하려면 녹음을 취소하세요.';

  @override
  String get aiAttachmentError => '이미지를 추가하지 못했습니다. 더 작은 사진이나 다른 이미지를 사용해 보세요.';

  @override
  String get aiCamera => '카메라';

  @override
  String get aiPhotos => '사진';

  @override
  String get aiFiles => '파일';

  @override
  String get aiRemoveImage => '이미지 삭제';

  @override
  String get aiConsentTitle => 'AI 데이터 공유를 허용할까요?';

  @override
  String get aiConsentIntro =>
      '동의하면 Bantera가 사용하는 기능에 필요한 다음 데이터를 서버를 통해 각 AI 제공업체에 전송합니다.';

  @override
  String get aiConsentGoogle =>
      '대화, 수업 및 알림: 음성, 전사문, 첨부 이미지, 프롬프트, 관련 채팅 기록과 요약, 이름, 언어 및 수준 설정, 연습 활동, 저장한 수업과 문구, 조회한 단어, 시간대 및 알림 내용. Google은 입력을 이해하고 맞춤 답변, 수업 텍스트와 음성을 생성하는 데 사용합니다. Google은 무료 서비스에서 처리한 데이터를 제품 개선 및 사람의 검토에도 사용할 수 있습니다. 민감하거나 기밀인 정보는 공유하지 마세요.';

  @override
  String get aiConsentCloudflare =>
      '아바타: 이름, 선택한 성별 및 언어 설정. 수업 표지: 수업 제목과 언어. Cloudflare는 이 데이터로 이미지를 생성합니다.';

  @override
  String get aiConsentChoice =>
      '기능에 필요한 데이터만 전송합니다. “나중에”를 선택해도 AI가 필요 없는 기능은 사용할 수 있습니다. 설정 > AI 데이터 공유에서 이 기기의 향후 공유를 끌 수 있습니다.';

  @override
  String get aiConsentPolicy => '개인정보 처리방침';

  @override
  String get aiConsentDecline => '나중에';

  @override
  String get aiConsentAgree => '동의하고 계속';

  @override
  String get aiConsentSettings => 'AI 데이터 공유';

  @override
  String get aiConsentEnabled => '이 기기에서 AI 데이터 공유가 허용됩니다.';

  @override
  String get aiConsentDisabled => '이 기기의 AI 데이터 공유가 꺼져 있습니다.';

  @override
  String get aiConsentRevoke => 'AI 공유 끄기';

  @override
  String get aiConsentExistingRequests =>
      '이미 전송된 요청은 완료될 수 있습니다. 예약된 알림은 계속 실행될 수 있으므로 아래에서 관리하고 취소하세요. 공유를 꺼도 이미 전송된 데이터는 삭제되지 않습니다.';

  @override
  String get aiConsentSaveFailed => '선택을 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get aiConsentSearch =>
      'AI 웹 또는 이미지 검색을 사용하면 검색어가 Microsoft Bing, DuckDuckGo 또는 Wikimedia Commons에도 전송되고 결과가 Google과 공유될 수 있습니다.';

  @override
  String get navPractice => '연습';

  @override
  String get quickInstruction => '듣고 나서 답을 말해 보세요.';

  @override
  String get quickPreparing => '연습 준비 중…';

  @override
  String get quickPreparingHint => '짧은 대화를 준비하고 있어요. 연습하는 동안 다음 문제도 준비할게요.';

  @override
  String get quickCue1 => '대사 1 · 듣기';

  @override
  String get quickCue2 => '대사 2 · 나의 답';

  @override
  String get quickSpeakHint =>
      '탭하여 시작하고 다시 탭하여 확인하세요. 길게 누른 채 말하고 손을 떼어 확인할 수도 있어요.';

  @override
  String get quickSpeak => '탭하거나 길게 눌러 답하기';

  @override
  String get quickChecking => '답을 확인하고 있어요…';

  @override
  String get quickCorrect => '대화에 맞는 답이에요. 잘했어요.';

  @override
  String get quickIncorrect => '다른 답을 시도해 보세요.';

  @override
  String get quickUnclear => '잘 듣지 못했어요. 다시 말해 주세요.';

  @override
  String get quickNext => '다음 연습';

  @override
  String get quickAgain => '다시 말하기';

  @override
  String get quickUnavailable => '준비에 시간이 조금 더 걸려요. 다시 시도해 주세요.';

  @override
  String get quickStart => '연습 시작';

  @override
  String get quickChooseLanguage => '프로필 편집에서 학습 언어를 선택하세요.';

  @override
  String get quickCallActive => '통화를 마친 후 연습해 주세요.';

  @override
  String get goalCelebrationMessage =>
      '오늘도 언어 학습에 시간을 썼어요. 한 단어 한 단어가 쌓이고 있어요.';

  @override
  String get goalCelebrationContinue => '계속 연습하기';

  @override
  String get quickHeard => '인식된 내용';

  @override
  String get quickCompareReply => '이 답변과 비교';

  @override
  String get quickDifferenceHint =>
      '강조된 부분은 차이가 있거나 인식이 불확실한 단어이며, 반드시 발음 오류를 뜻하지는 않습니다.';

  @override
  String get quickRecognitionNote => '음성 인식도 틀릴 수 있어요.';

  @override
  String get quickLevelsLink => '레벨 안내?';

  @override
  String get quickLevelsIntro => '각 언어는 A0에서 시작하며, 연습에 따라 레벨이 자동으로 조정됩니다.';

  @override
  String get quickLevelsWindow =>
      '현재 레벨에서 채점되는 연습 12개를 완료하면 최근 12개의 결과를 확인합니다.';

  @override
  String get quickLevelsUp => '10~12개 정답: 이 레벨 통과.';

  @override
  String get quickLevelsStay => '5~9개 정답: 현재 레벨을 유지합니다.';

  @override
  String get quickLevelsDown => '0~4개 정답: 한 레벨 내려갑니다.';

  @override
  String get quickLevelsScoring =>
      '각 연습에서 처음 명확하게 인식된 답변만 반영됩니다. 불명확한 녹음과 건너뛴 연습은 반영되지 않습니다.\n\nA1–C2: 번역을 사용한 연습은 레벨 조정에 반영되지 않아요. 번역 없이 답한 결과는 다음 연습으로 넘어갈 때 반영돼요.';

  @override
  String get quickLevelsReset =>
      '레벨이 바뀌면 12개 연습을 새로 집계합니다. 가장 낮은 레벨은 A0, 가장 높은 레벨은 C2입니다.';

  @override
  String get quickSkipTitle => '이 연습을 건너뛸까요?';

  @override
  String get quickSkipMessage => '아직 이 문제를 맞히지 못했어요. 다음 문제로 넘어갈까요?';

  @override
  String get quickSkipAction => '연습 건너뛰기';

  @override
  String get quickSetGoal => '목표 설정';

  @override
  String get quickShowTranslation => '번역 보기';

  @override
  String get quickTranslationHint => '번역을 보면 이 연습은 레벨 조정에 반영되지 않아요.';

  @override
  String get quickTranslationExcluded => '번역 사용 · 이 연습은 레벨에 영향을 주지 않아요.';

  @override
  String get quickCompletedToday => '오늘 완료';

  @override
  String get quickChooseLevel => '연습 레벨 선택';

  @override
  String quickCurrentLevel(String level) {
    return '현재 레벨: $level';
  }

  @override
  String get quickLevelLocked => '아직 도달하지 않은 레벨';

  @override
  String quickSwitchLevel(String level) {
    return '$level에서 연습할까요?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return '연습으로 $level에 도달하면 이용할 수 있어요. 현재 레벨은 $current입니다.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return '$current 레벨과 진행 상황은 저장됩니다. 낮은 레벨 연습은 레벨 변화에 영향을 주지 않으며 언제든 $current로 돌아갈 수 있어요.';
  }

  @override
  String get quickReturnLevelBody =>
      '현재 레벨에서 계속 연습합니다. 번역 없이 답한 결과가 다시 레벨 변화에 반영됩니다.';

  @override
  String quickReviewMode(String level) {
    return '복습 · 현재 레벨: $level';
  }

  @override
  String get quickA0Label => '처음부터 시작';

  @override
  String get quickA0Description =>
      'A0는 Pre-A1을 참고한 Bantera의 A1 이전 입문 단계이며, 공식 CEFR 등급은 아닙니다. 단어와 짧은 일상 표현부터 시작합니다.';

  @override
  String get quickA0Hint =>
      '예시를 듣고 뜻을 확인한 뒤 답해 보세요. A0에서는 학습 도움을 받을 수 있으며, 처음 명확하게 인식된 답변이 평가에 반영됩니다.';

  @override
  String get quickSave => '연습 저장';

  @override
  String get quickUnsave => '저장 목록에서 삭제';

  @override
  String get quickSaved => '저장한 연습';

  @override
  String get quickSavedEmpty => '저장한 연습이 없습니다. 연습 중 … 메뉴에서 “연습 저장”을 선택하세요.';

  @override
  String get quickSavedDeviceNote =>
      '이 기기에 계정별로 저장됩니다. 질문과 답변을 다시 들어 보세요. 오디오를 재생하려면 인터넷 연결이 필요합니다.';

  @override
  String get quickSavedError => '저장한 연습을 업데이트하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get leaderboardTitle => '말하기 순위';

  @override
  String get leaderboardScope => '최근 30일';

  @override
  String get leaderboardYourPosition => '내 순위';

  @override
  String get leaderboardSpokenWords => '말한 단어';

  @override
  String get leaderboardOpen => '순위 보기';

  @override
  String get leaderboardError => '순위를 새로고침할 수 없습니다. 다시 시도하세요.';

  @override
  String get leaderboardLearner => '학습자';

  @override
  String get leaderboardYou => '나';

  @override
  String get leaderboardRefresh => '새로고침';

  @override
  String get leaderboardLoading => '순위 불러오는 중';

  @override
  String get leaderboardEncouragement => '모든 대화가 쌓입니다. 자신의 속도로 성장하세요.';

  @override
  String get leaderboardUpdate => '새 순위가 준비되었습니다. 원할 때 새로고침하세요.';

  @override
  String get leaderboardEmpty => '아직 말하기 기록이 없습니다. 대화로 시작해 보세요.';

  @override
  String get leaderboardNoActivity => '연습이나 채팅에서 말하면 순위에 참여합니다.';

  @override
  String get leaderboardFootnote =>
      '같은 수는 공동 순위. UTC 기준 오늘과 이전 29일. 오프라인 기록은 동기화 후 반영됩니다.';

  @override
  String get leaderboardLegacy => '이전 활동은 원래 날짜를 유지하며 새 활동은 UTC를 사용합니다.';

  @override
  String get leaderboardLoadMore => '더 불러오기';

  @override
  String quickLevelUpTitle(String level) {
    return '$level에 도달했어요';
  }

  @override
  String get quickLevelUpBody =>
      '듣기와 말하기 연습의 성과가 나타나고 있어요. 대화를 하나씩 이어 가며 자신감을 키워 보세요.';

  @override
  String get quickTranslationLanguageLabel => '번역 언어';

  @override
  String get quickTranslationLanguageBody =>
      '이 학습 언어의 번역 언어를 선택하세요. 이 기기에 선택한 언어를 저장합니다.';

  @override
  String get quickTranslationFallbackBody =>
      '이 학습 언어에서 모국어로 번역할 수 없습니다. 다른 언어를 선택하세요. 이 기기에서 학습 언어별로 선택을 기억합니다.';

  @override
  String get quickTranslationDownloadTitle => '번역 언어를 다운로드할까요?';

  @override
  String get quickTranslationDownloadBody =>
      '휴대폰에 번역 언어 파일이 필요합니다. 다운로드하려면 인터넷에 연결해야 합니다.';

  @override
  String get quickTranslationPreparing => '번역 언어 준비 중…';

  @override
  String get quickTranslationChoosePrompt => '계속하려면 번역 언어를 선택하세요.';

  @override
  String get quickTranslationDownloadNeeded => '계속하려면 번역 언어를 다운로드하세요.';

  @override
  String practiceExplainTitle(String word) {
    return 'Bantera AI에게 “$word”의 설명을 요청할까요?';
  }

  @override
  String get practiceExplainAction => 'AI에게 묻기';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return '이 문장의 “$word”를 설명해 주세요: $sentence';
  }

  @override
  String get aiVideosSearching => '동영상 검색 중…';

  @override
  String get aiVideosUnavailable => '동영상을 찾지 못했어요. 나중에 다시 시도해 주세요.';

  @override
  String get aiPlayVideo => '동영상 재생';

  @override
  String get aiVideoEmbedUnavailable => '여기에서는 재생할 수 없어요. 브라우저에서 열어 주세요.';

  @override
  String get aiOpenVideoBrowser => '브라우저에서 열기';

  @override
  String quickPlaybackSpeed(String speed) {
    return '재생 속도: $speed배. 탭하여 변경하세요.';
  }

  @override
  String get quickPauseAudio => '오디오 일시 정지';

  @override
  String get quickResumeAudio => '오디오 다시 재생';

  @override
  String get quickClearSavedTitle => '저장한 연습을 모두 삭제할까요?';

  @override
  String get quickClearSavedBody => '이 계정에 저장된 모든 연습을 이 기기에서 삭제할까요?';

  @override
  String get practicePronunciation => '발음';

  @override
  String get practicePronunciationPreparing => '발음 준비 중…';

  @override
  String get practicePronunciationUnavailable => '지금은 발음을 표시할 수 없습니다.';

  @override
  String get practicePronunciationSaveFailed => '발음 설정을 저장하지 못했습니다.';

  @override
  String get practiceReleaseToCheck => '손을 떼어 확인';

  @override
  String get practiceTapToCheck => '탭하여 확인';

  @override
  String get practiceMicStarting => '마이크 시작 중…';

  @override
  String get quickLevelStateLocked => '잠김';

  @override
  String get quickLevelPracticing => '연습 중';

  @override
  String get quickLevelPassed => '통과';

  @override
  String get quickLevelStatesExplanation =>
      'A0부터 시작합니다. 최근 채점 대상 연습 12개 중 10개 이상을 맞히면 해당 레벨을 통과하고 다음 레벨이 열립니다. C2에 도달해도 완료한 것은 아니며, 동일하게 12개 중 10개 이상을 맞혀야 합니다. 낮은 레벨의 복습을 추천받아도 통과 기록은 유지됩니다.';

  @override
  String get storageTitle => '저장 공간 및 캐시';

  @override
  String get storageMeasured => '이 기기의 데이터';

  @override
  String get storageClearable => '안전하게 삭제 가능';

  @override
  String get storageClear => '캐시 삭제';

  @override
  String get storageKeep => '기기에 보관';

  @override
  String get storageImages => '사진 및 이미지';

  @override
  String get storageSnapshots => '순위표 및 마지막 연습';

  @override
  String get storageTemporaryAudio => '임시 연습 오디오';

  @override
  String get storageAiChats => 'AI 채팅 및 녹음';

  @override
  String get storageDm => '다이렉트 메시지 및 녹음';

  @override
  String get storagePractice => '저장한 연습 및 다운로드';

  @override
  String get storageOther => '설정 및 기타 로컬 파일';

  @override
  String get storageScope =>
      '앱이 접근할 수 있는 파일만 집계합니다. 앱 설치 파일과 시스템이 관리하는 언어 모델은 포함하지 않습니다. 사용 중인 캐시는 남을 수 있습니다.';

  @override
  String get storageClearExplanation =>
      '다시 받을 수 있는 캐시를 삭제할까요? 이미지와 연습 내용은 다시 다운로드할 수 있습니다. 녹음, 대화, 저장한 연습, 다운로드 및 설정은 유지됩니다.';

  @override
  String get storagePrivacy =>
      '가능한 한 기기에 데이터를 저장합니다. AI 요청, 메시지, 업로드 및 진행 상황 동기화에는 필요한 데이터를 전송합니다. 캐시를 삭제해도 계정이나 서버 데이터는 삭제되지 않습니다.';

  @override
  String get storageError => '일부 데이터를 읽거나 삭제할 수 없습니다. 다시 시도해 주세요.';

  @override
  String storageManageAi(String action) {
    return '삭제하려면 AI 채팅 메뉴에서 “$action”을 선택하세요.';
  }

  @override
  String storageManageDm(String action) {
    return '삭제하려면 해당 대화 메뉴에서 “$action”을 선택하세요.';
  }

  @override
  String get storageManagePractice => '저장한 연습이나 다운로드를 삭제하려면 해당 저장 항목을 삭제하세요.';

  @override
  String get aiClearAudioTitle => '음성만 삭제';

  @override
  String get aiClearAudioBody => '내 녹음과 AI 음성을 삭제합니다. 메시지, 받아쓰기와 이미지는 유지됩니다.';

  @override
  String get aiClearAllTitle => '모든 메시지와 음성';

  @override
  String get aiClearAllBody => '이 채팅의 메시지, 받아쓰기, 녹음과 첨부 파일을 삭제합니다.';

  @override
  String get aiKeepSummary => '마지막 요약 유지';

  @override
  String get aiKeepSummaryBody =>
      '최근 저장된 요약을 AI 기억으로 유지합니다. 최신 메시지는 포함되지 않을 수 있습니다.';

  @override
  String get aiNoSummary => '저장된 요약이 없습니다.';

  @override
  String aiClearFreed(String size) {
    return '예상 확보 공간: $size';
  }

  @override
  String get aiClearNotice => '진행 중인 AI 통화가 종료됩니다. 단어장과 예약된 알림은 그대로 유지됩니다.';

  @override
  String get clearAllLabel => '모두 삭제';

  @override
  String get aiRemindersClearBody =>
      '예약된 알림을 포함한 모든 알림을 삭제할까요? 대기 중인 알림은 서버에서 취소됩니다.';

  @override
  String get aiRemindersRetained =>
      '삭제하지 못한 알림은 그대로 남습니다. 이미 울리는 전화는 여기서 취소할 수 없습니다.';

  @override
  String get vocabClearBody =>
      '현재 필터로 숨겨진 단어를 포함한 모든 저장 단어와 복습 기록을 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String get vocabReviewHelpTitle => '왜 단어를 복습하나요?';

  @override
  String get vocabReviewHelpBody =>
      '기억은 시간이 지나면 흐려집니다. 간격을 두고 단어를 복습하면 더 오래 기억하는 데 도움이 됩니다. 이를 간격 반복이라고 합니다.';

  @override
  String get leaderboardRollingFootnote =>
      '기간은 마지막 새로고침 시점까지입니다. 시간은 현지 시간입니다. 오프라인 단어 수는 동기화 후 표시됩니다. 이전 앱 버전은 정확한 시간을 기록하지 않아 기간 시작과 끝 부근의 활동이 누락될 수 있습니다.';

  @override
  String get leaderboardPeriodFootnote =>
      '합계가 같으면 같은 순위입니다. 날짜는 UTC 기준입니다. 오프라인 단어 수는 동기화 후 표시됩니다.';

  @override
  String leaderboardOpenChat(String name) {
    return '$name님과의 개인 채팅을 여시겠어요?';
  }

  @override
  String get chatDeleteReceivedBody => '이 메시지는 이 기기에서만 삭제됩니다. 상대방의 사본은 유지됩니다.';

  @override
  String get adminDeletePractice => '연습 삭제';

  @override
  String get adminDeleteDialogue => '대화 삭제';

  @override
  String get adminDeleteContentBody =>
      '서버에서 이 콘텐츠를 모두에게 삭제할까요? 되돌릴 수 없습니다. 이미 다운로드한 사본은 기기에 남아 있을 수 있습니다.';

  @override
  String get widgetAdd => '위젯 추가';

  @override
  String get widgetSuggestionTitle => '진행 상황을 한눈에';

  @override
  String get widgetSuggestionBody => '홈 화면에서 일일 목표와 순위를 확인하세요.';

  @override
  String get widgetHowTo => '위젯 추가 방법';

  @override
  String get widgetNotNow => '나중에';

  @override
  String get widgetHideTitle => '위젯 제안을 숨길까요?';

  @override
  String get widgetHideBody => '설정에서 위젯 추가 방법을 계속 확인할 수 있어요.';

  @override
  String get widgetDontShowAgain => '다시 표시하지 않기';

  @override
  String get widgetSaveFailed => '선택을 저장하지 못했어요. 다시 시도해 주세요.';

  @override
  String get widgetSmall => '작게';

  @override
  String get widgetMedium => '중간';

  @override
  String get widgetLarge => '크게';

  @override
  String get widgetExtraLarge => '아주 크게';

  @override
  String get widgetStepHold => '홈 화면의 빈 공간을 앱이 흔들릴 때까지 길게 누르세요.';

  @override
  String get widgetStepEdit =>
      '편집 → 위젯 추가를 선택하세요. 이전 iOS 또는 iPadOS 버전에서는 + 버튼을 누르세요.';

  @override
  String get widgetStepSearch => 'Bantera를 검색하고 일일 연습 위젯을 선택하세요.';

  @override
  String get widgetStepAdd => '쓸어넘겨 크기를 고른 후 위젯 추가, 완료를 누르세요.';

  @override
  String get widgetPreviewDescription => '예시 진행 상황이 표시된 실제 위젯 미리보기.';

  @override
  String get widgetPreviewRetry => '미리보기 새로고침';

  @override
  String get widgetLocalNote =>
      '홈 화면에서 직접 위젯을 추가하세요. Bantera는 돌아오면 위젯 설정 여부를 확인하며, 조회 빈도는 추적하지 않아요.';

  @override
  String leaderboardPeriodScope(int days) {
    return '최근 $days일';
  }

  @override
  String get leaderboardNativeLanguage => '모국어';

  @override
  String get leaderboardLearningLanguage => '학습 언어';

  @override
  String get leaderboardIpCountry => 'IP 국가';

  @override
  String get practiceSpeakCorrectReply => '2단계 · 올바른 답을 말하세요';

  @override
  String get practiceFirstAnswerHint => '올바른 답을 소리 내어 말해 보세요.';

  @override
  String get aiClearSavedDialoguesTitle => '저장한 대화를 모두 해제할까요?';

  @override
  String get aiClearSavedDialoguesBody =>
      '모든 북마크를 삭제할까요? 원본 메시지와 오디오는 대화에 남아 있습니다.';

  @override
  String get aiUnsaveDialogueBody => '이 북마크를 삭제할까요? 원본 메시지와 오디오는 대화에 남아 있습니다.';

  @override
  String get vocabReviewScheduleTitle => '복습 일정';

  @override
  String get vocabReviewScheduleBody =>
      '첫 복습: 저장한 지 1일 후.\n이후 복습 간격은 3 → 7 → 14 → 30일입니다. 그다음부터는 30일마다 복습합니다.';

  @override
  String get vocabReviewDueNote =>
      '복습 시기가 되었다는 것은 예정된 날짜가 왔다는 뜻이지, 단어를 잊었다는 뜻이 아닙니다.';

  @override
  String get vocabReviewIllustration => '이해를 돕는 그림이며, 기억력을 측정한 결과가 아닙니다.';

  @override
  String get vocabReviewMemory => '기억';

  @override
  String get vocabReviewTime => '시간';

  @override
  String get vocabReviewWith => '복습 있음';

  @override
  String get vocabReviewWithout => '복습 없음';

  @override
  String get vocabReviewGotIt => '알겠어요';

  @override
  String get aiClearConfirmKeepSummary =>
      '이 채팅의 모든 메시지, 받아쓰기, 녹음 및 첨부 파일을 영구 삭제할까요? 마지막 요약은 유지됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get aiClearConfirmRemoveSummary =>
      '이 채팅의 모든 메시지, 받아쓰기, 녹음, 첨부 파일 및 마지막 요약을 영구 삭제할까요? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get aiClearConfirmAudioOnly =>
      '이 채팅의 내 녹음과 AI 오디오를 모두 삭제할까요? 메시지, 받아쓰기, 이미지 및 요약은 유지됩니다. 삭제한 오디오는 복원할 수 없습니다.';

  @override
  String get aiWaitingForReply => 'AI 응답을 기다리는 중…';

  @override
  String get aiCheckingVocabulary => '단어장을 확인하는 중…';

  @override
  String get rolePlayPause => '일시 정지';

  @override
  String get rolePlayAdjust => '말하는 순서 조정';

  @override
  String get rolePlayAdjustHint => '화자가 바뀌는 줄에 체크하세요.';

  @override
  String get rolePlayTitle => '역할극';

  @override
  String get rolePlayChooseRole => '역할 선택';

  @override
  String get rolePlayChooseRoleDescription =>
      '긴 대사를 번갈아 읽어 보세요. Bantera가 상대 역할의 대사를 재생합니다.';

  @override
  String get rolePlayFirstRole => '먼저 말하기';

  @override
  String get rolePlaySecondRole => '두 번째로 말하기';

  @override
  String get rolePlaySave => '이 기기에 녹음 저장';

  @override
  String get rolePlayHistory => '역할극 기록';

  @override
  String get rolePlayEmptyHistory => '이 수업에 저장된 녹음이 아직 없습니다.';

  @override
  String get rolePlaySaving => '녹음 저장 중…';

  @override
  String get rolePlaySaveError => '녹음을 저장할 수 없습니다.';

  @override
  String get rolePlayReview => '녹음 다시 듣기';

  @override
  String get rolePlayDeleteRecording => '이 녹음을 삭제할까요?';

  @override
  String get rolePlayStart => '역할극 시작';

  @override
  String get rolePlayYourTurn => '내 차례';

  @override
  String get rolePlayPartnerTurn => 'Bantera 차례';

  @override
  String rolePlayProgress(int cue, int total) {
    return '대사 $cue/$total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent% 일치';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return '대사를 끝까지 읽고 $percent% 이상 일치시켜 주세요.';
  }

  @override
  String get rolePlaySkip => '건너뛰기';

  @override
  String get rolePlaySkipped => '건너뜀';

  @override
  String get rolePlayListening => '마이크 켜짐 · 지금 말하세요';

  @override
  String get rolePlayGettingReady => '준비 중…';

  @override
  String get rolePlayTryAgain => '다시 시도';

  @override
  String get rolePlayRetryLine => '이 대사를 다시 말해 보세요.';

  @override
  String get rolePlayCongratulations => '축하합니다!';

  @override
  String get rolePlayComplete => '대화 완료';

  @override
  String get rolePlayPlaybackError => '이 대사를 재생할 수 없습니다.';

  @override
  String get rolePlayRecognitionError =>
      '음성을 인식할 수 없습니다. 마이크 접근 권한을 확인하고 다시 시도하세요.';

  @override
  String get rolePlayReplay => '다시 연습하기';

  @override
  String get rolePlayFinish => '완료';

  @override
  String get rolePlayHeard => '인식된 내용';
}
