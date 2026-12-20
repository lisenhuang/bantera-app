// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => '语言练习，逐句进行。';

  @override
  String get authContinueWithApple => '通过 Apple 继续';

  @override
  String get authContinueWithGoogle => '通过 Google 继续';

  @override
  String get authAppleUnavailable => '此设备无法使用“通过 Apple 登录”。';

  @override
  String get authOrSignInEmail => '或使用邮箱登录';

  @override
  String get authEmail => '邮箱';

  @override
  String get authPassword => '密码';

  @override
  String get authSigningIn => '正在登录…';

  @override
  String get authSignIn => '登录';

  @override
  String get authSignInWithEmail => '使用邮箱登录';

  @override
  String get validationEnterEmail => '请输入邮箱。';

  @override
  String get validationValidEmail => '请输入有效的邮箱地址。';

  @override
  String get validationEnterPassword => '请输入密码。';

  @override
  String get onboardingTitle => '设置你的资料';

  @override
  String get onboardingSubtitle => '这会帮助 Bantera 个性化练习和聊天体验。';

  @override
  String get onboardingNameTitle => '别人应该怎么称呼你？';

  @override
  String get onboardingNameSubtitle => '如果 Apple 提供了姓名，我们已经为你填好。你现在可以修改。';

  @override
  String get onboardingClearName => '清空姓名';

  @override
  String get onboardingNativeLanguageTitle => '你的母语是什么？';

  @override
  String get onboardingNativeLanguageSubtitle => 'Bantera 会用它来处理翻译和语言群组。';

  @override
  String get onboardingLearningLanguageTitle => '你正在学习哪种语言？';

  @override
  String get onboardingLearningLanguageSubtitle => '这会决定练习内容和学习群组。';

  @override
  String get onboardingAvatarTitle => '添加头像';

  @override
  String get onboardingAvatarSubtitle => '你可以选择照片，也可以继续，让 Bantera 为你生成一个头像。';

  @override
  String get onboardingAvatarGenderTitle => '生成你的头像';

  @override
  String get onboardingAvatarGenderBody =>
      '请选择 Bantera 生成头像的方式。我们不会保存这个选择，它只用于生成这张头像。';

  @override
  String get onboardingAvatarGenderMale => '男';

  @override
  String get onboardingAvatarGenderFemale => '女';

  @override
  String get onboardingChoosePhoto => '选择照片';

  @override
  String get onboardingChangePhoto => '更换照片';

  @override
  String get onboardingUseGeneratedAvatar => '改用生成头像';

  @override
  String get onboardingUseCurrentPhoto => '使用当前照片';

  @override
  String get onboardingChooseLanguage => '选择语言';

  @override
  String get onboardingBack => '返回';

  @override
  String get onboardingFinish => '完成';

  @override
  String get onboardingLoadingProfile => '正在加载资料...';

  @override
  String get onboardingSavingProfile => '正在保存资料...';

  @override
  String get onboardingLoadFailed => '出了点问题，请重试。';

  @override
  String get onboardingSearchHint => '搜索语言…';

  @override
  String get onboardingRetry => '重试';

  @override
  String get onboardingNoMatching => '没有匹配的语言。';

  @override
  String get onboardingFailedSave => '保存失败。';

  @override
  String get settingsTitle => '设置';

  @override
  String get sectionAppearance => '外观';

  @override
  String get sectionAccount => '账户';

  @override
  String get sectionRateAndShare => '评分与分享';

  @override
  String get sectionLanguage => '显示语言';

  @override
  String get sectionPermissions => '权限';

  @override
  String get sectionNotifications => '通知';

  @override
  String get languageSectionSubtitle => '选择应用显示语言。“跟随系统”将使用设备的语言设置。';

  @override
  String get themeLabel => '主题';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get languageEnglish => '英语';

  @override
  String get languageChineseSimplified => '中文（简体）';

  @override
  String get languageKorean => '韩语';

  @override
  String get languageJapanese => '日语';

  @override
  String get signedOutLabel => '未登录';

  @override
  String get noActiveSession => '没有有效的 Bantera 会话';

  @override
  String signedInWith(String provider) {
    return '已通过 $provider 登录';
  }

  @override
  String get editProfile => '编辑资料';

  @override
  String get more => '更多';

  @override
  String get appPermissionsTitle => '应用权限';

  @override
  String get appPermissionsSubtitle => '查看 Bantera 在此设备上使用的访问权限。';

  @override
  String get permissionsIntro => 'Bantera 会使用这些设备设置来录音、比较语音并访问网络。';

  @override
  String get permissionsOpenSettings => '打开 iPhone 设置';

  @override
  String get permissionsRefresh => '刷新';

  @override
  String get permissionMicrophoneTitle => '麦克风';

  @override
  String get permissionMicrophoneDescription => '用于录制练习尝试和语音消息。';

  @override
  String get permissionSpeechTitle => '语音识别';

  @override
  String get permissionSpeechDescription => '用于转写练习录音和上传的音频。';

  @override
  String get permissionMobileDataTitle => '移动数据';

  @override
  String get permissionMobileDataDescription =>
      '用于在此 iPhone 未连接 Wi‑Fi 时使用 Bantera。';

  @override
  String get permissionStatusAllowed => '已允许';

  @override
  String get permissionStatusLimited => '受限';

  @override
  String get permissionStatusNotAllowed => '未允许';

  @override
  String get permissionStatusUnknown => '未知';

  @override
  String get signOut => '退出登录';

  @override
  String get signOutDialogTitle => '退出登录？';

  @override
  String get signOutDialogBody => '你需要重新登录才能使用账户。';

  @override
  String get cancel => '取消';

  @override
  String get closeLabel => '关闭';

  @override
  String get longerDialogues => '长对话';

  @override
  String get navDiscover => '对话';

  @override
  String get navCreate => '创作';

  @override
  String get navProfile => '我的';

  @override
  String get navGoal => '目标';

  @override
  String get chatsTitle => '聊天';

  @override
  String get chatNoChatsYet => '还没有聊天。';

  @override
  String get chatHideSameNativeSpeakers => '隐藏与我母语相同的人';

  @override
  String get chatOnlineSection => '在线';

  @override
  String get chatDirectMessagesSection => '私信';

  @override
  String chatAudioDuration(String duration) {
    return '音频 $duration';
  }

  @override
  String get chatEnableNotifications => '开启通知';

  @override
  String get chatMuteNotifications => '静音通知';

  @override
  String get chatBlockUser => '屏蔽用户';

  @override
  String get chatDeleteDm => '删除私信';

  @override
  String get chatCall => '通话';

  @override
  String get chatStartAudioCall => '语音通话';

  @override
  String get chatStartVideoCall => '视频通话';

  @override
  String get chatAudioCalling => '正在语音呼叫...';

  @override
  String get chatVideoCalling => '正在视频呼叫...';

  @override
  String get chatAudioIncoming => '语音来电';

  @override
  String get chatVideoIncoming => '视频来电';

  @override
  String get chatCallConnecting => '连接中...';

  @override
  String get chatCallAccept => '接听';

  @override
  String get chatCallDecline => '拒绝';

  @override
  String get chatCallEnd => '结束';

  @override
  String get chatCallMute => '静音';

  @override
  String get chatCallUnmute => '取消静音';

  @override
  String get chatCallSpeaker => '扬声器';

  @override
  String get chatCallCamera => '摄像头';

  @override
  String get chatCallSwitchCamera => '切换';

  @override
  String get chatCallIssueTitle => '通话问题';

  @override
  String get chatCallMicrophoneDenied => '开始通话前，Bantera 需要麦克风权限。';

  @override
  String get chatCallMicrophoneSettings => 'Bantera 的麦克风权限已关闭。请打开设置并允许通话使用。';

  @override
  String get chatCallCameraDenied => '开始视频通话前，Bantera 需要摄像头权限。';

  @override
  String get chatCallCameraSettings => 'Bantera 的摄像头权限已关闭。请打开设置并允许视频通话使用。';

  @override
  String get chatCallBusy => '对方正在进行其他通话。';

  @override
  String get chatCallUnavailable => '对方当前无法接听通话。';

  @override
  String get chatCallNetworkRestricted => '当前网络无法建立通话，请尝试 Wi-Fi 或其他网络。';

  @override
  String get chatCallFailed => '无法开始通话，请重试。';

  @override
  String get chatGroupReady => '这个群组可以发送语音消息。';

  @override
  String get chatHoldToStartDm => '长按录音并开始私信。';

  @override
  String get chatNoGroupAudio => '还没有群组语音。';

  @override
  String get chatNoDmAudio => '这条私信里还没有语音。';

  @override
  String get chatSendingAudio => '正在发送音频...';

  @override
  String get chatRecordingReleaseToSend => '正在录音...松开发送';

  @override
  String get chatHoldToRecordAudio => '长按录制音频';

  @override
  String get chatTapOrHoldToRecordAudio => '点击或长按录音';

  @override
  String get chatTapToSendAudio => '点击发送';

  @override
  String get chatRecordingStatus => '正在录音...';

  @override
  String get chatGroupLabel => '群组';

  @override
  String get chatNotificationsEnabledForDm => '已开启这条私信的通知。';

  @override
  String get chatNotificationsMutedForDm => '已静音这条私信的通知。';

  @override
  String chatBlockUserTitle(String user) {
    return '屏蔽 $user？';
  }

  @override
  String get chatBlockUserBody => '在解除屏蔽前，你们不会在私信发送和共享群组消息中看到彼此。';

  @override
  String chatBlockUserSuccess(String user) {
    return '已屏蔽 $user。';
  }

  @override
  String get chatBlockUserFailed => '无法屏蔽此用户，请重试。';

  @override
  String get chatDeleteMessage => '删除消息';

  @override
  String get chatDeleteMessageTitle => '删除这条消息？';

  @override
  String get chatDeleteMessageBody => '此消息将对所有人删除，且无法撤销。';

  @override
  String get chatDeleteMessageSuccess => '消息已删除';

  @override
  String get chatDeleteMessageFailed => '消息删除失败，请重试。';

  @override
  String get chatDeleteDmTitle => '删除这条私信？';

  @override
  String get chatDeleteDmBody => '这只会把它从列表中移除。之后有新消息时可能会重新出现。';

  @override
  String get chatMicrophoneRequiredTitle => '需要麦克风';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera 需要麦克风权限来录制聊天音频。请在设置中开启。';

  @override
  String get chatMicrophoneRequiredBody => 'Bantera 需要麦克风权限来录制聊天音频。';

  @override
  String get chatGroupNotReady => '这个群组还没准备好。';

  @override
  String get chatMessageAction => '发消息';

  @override
  String get chatRetranscribe => '重新转写';

  @override
  String get chatTranscribe => '转写';

  @override
  String get chatTranscribingOnDevice => '正在此 iPhone 上转写...';

  @override
  String get chatTranscriptionFailed => '转写失败，请重试。';

  @override
  String get chatTranslate => '翻译';

  @override
  String get chatRetranslate => '重新翻译';

  @override
  String get chatTranslating => '正在此 iPhone 上翻译...';

  @override
  String get chatTranslationFailed => '翻译失败，请重试。';

  @override
  String get chatGroupSettingsTitle => '群组设置';

  @override
  String get chatNotifications => '通知';

  @override
  String get chatBlockedUsersMenu => '已屏蔽用户';

  @override
  String get chatBlockedUsersTitle => '已屏蔽用户';

  @override
  String get chatBlockedPeople => '已屏蔽的人';

  @override
  String get chatNoBlockedUsers => '还没有屏蔽任何用户。';

  @override
  String get chatNoBlockedPeople => '还没有屏蔽任何人。';

  @override
  String get chatUnblock => '解除屏蔽';

  @override
  String chatUnblockUserTitle(String user) {
    return '解除屏蔽 $user？';
  }

  @override
  String get chatUnblockUserBody => '你们可能会再次在私信和共享群组消息中看到彼此。';

  @override
  String get chatUnblockFailed => '无法解除屏蔽此用户，请重试。';

  @override
  String get chatNotificationsTitle => '聊天通知';

  @override
  String get chatNotificationsSubtitle => '在所有设备上使用同一个账户级开关。';

  @override
  String get chatDisableAllNotificationsTitle => '关闭聊天通知？';

  @override
  String get chatDisableAllNotificationsBody =>
      '这会在你的所有设备上关闭聊天提醒、来电和 AI 提醒。你可以从此菜单或设置中重新开启。';

  @override
  String get chatNotificationsDisabledTitle => '通知已关闭';

  @override
  String get chatNotificationsDisabledSettings => '请在设置中开启通知，以接收 Bantera 聊天提醒。';

  @override
  String get chatNotificationsDisabledBody => '开启聊天提醒前，Bantera 需要通知权限。';

  @override
  String get chatNotificationUpdateFailed => '无法更新聊天通知，请重试。';

  @override
  String get savedTitle => '已保存媒体';

  @override
  String get generateWithAiTitle => 'AI 生成';

  @override
  String get practiceWithVideo => '用视频练习';

  @override
  String get practiceLocalVideoTitle => '本地视频练习';

  @override
  String get uploadVideoTitle => '上传视频';

  @override
  String get lessonDetailsTitle => '课程详情';

  @override
  String get accountMoreTitle => '更多';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountSubtitle => '永久删除你的账户与服务器数据';

  @override
  String get confirmDeletionTitle => '确认删除';

  @override
  String get deleteAccountImmediateBody => '你的账户将立即被删除。若要再次使用 Bantera，需要重新注册。';

  @override
  String get deleteAccountConfirm => '删除账户';

  @override
  String get couldNotDeleteAccount => '无法删除账户，请稍后重试。';

  @override
  String get deleteAccountQuestionTitle => '删除账户？';

  @override
  String get deleteAccountQuestionBody => '您的所有个人信息和数据将从我们的服务器永久删除且无法恢复。';

  @override
  String get typeDeleteLabel => '输入「DELETE」以继续';

  @override
  String get continueLabel => '继续';

  @override
  String get confirmLabel => '确认';

  @override
  String get deleteLabel => '删除';

  @override
  String get removeFromListLabel => '从列表中移除';

  @override
  String get startLabel => '开始';

  @override
  String get doneLabel => '完成';

  @override
  String get discoverSearchHint => '搜索标题或字幕…';

  @override
  String get discoverNoMoreResults => '没有更多了';

  @override
  String get discoverSetLearningLanguagePrompt => '设置学习语言以在此查看内容';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return '暂无 $language 的公开内容';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return '暂无 $language 的$level级别公开内容';
  }

  @override
  String get discoverSetLanguageToDiscover => '设置学习语言以发现内容';

  @override
  String get mediaStartPractice => '开始练习';

  @override
  String get mediaTranscript => '字幕稿';

  @override
  String mediaTranscriptLineCount(int count) {
    return '（$count 行）';
  }

  @override
  String get mediaShow => '显示';

  @override
  String get mediaHide => '隐藏';

  @override
  String get mediaNoTranscriptAvailable => '暂无字幕稿。';

  @override
  String get lessonSaveTooltip => '保存';

  @override
  String get lessonUnsaveTooltip => '取消保存';

  @override
  String get mediaKindAudio => '音频';

  @override
  String get mediaKindVideo => '视频';

  @override
  String get practiceNoCues => '没有分句';

  @override
  String get practiceTranslating => '翻译中…';

  @override
  String get practiceShowTranscript => '显示字幕稿';

  @override
  String get practiceShowBoth => '同时显示';

  @override
  String get practiceShowTranslationWithTranscript => '同时显示字幕稿和译文';

  @override
  String get practiceSeparateTranslationHint => '关闭后，再点一次即可查看译文。';

  @override
  String get practiceTranslate => '翻译';

  @override
  String get practiceHideText => '隐藏文字';

  @override
  String get practiceTextLabel => '文字';

  @override
  String get practiceStop => '停止';

  @override
  String get practicePlayAll => '影子跟读';

  @override
  String get practiceCompare => '对比';

  @override
  String get practiceRecord => '录音';

  @override
  String get practiceStopRecording => '停止';

  @override
  String get practiceRecords => '记录';

  @override
  String get practiceRecordsLocalOnlyFooter => '练习尝试仅保存在本设备，不会上传。';

  @override
  String get practiceRecordsEmpty => '此句暂无保存的尝试。';

  @override
  String get practiceRecordingProcessError => '处理录音时出错，请重试。';

  @override
  String get practiceStartOver => '重新开始';

  @override
  String get practiceTranscriptHidden => '字幕稿已隐藏';

  @override
  String get practiceListenCarefully => '请仔细听…';

  @override
  String get practiceTranslationUnavailableForCue => '暂时无法翻译此句。';

  @override
  String get practiceChooseTranslationLanguageTitle => '选择翻译语言';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera 会将听力练习翻译为所选语言，并保存到你的资料以便下次使用。';

  @override
  String get practiceChangeTranslationLanguageTitle => '更改翻译语言';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      '选择 Bantera 应翻译成的语言。新选择将保存到你的资料。';

  @override
  String get practiceConfirmTranslationLanguageTitle => '确认翻译语言';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera 会将此语言保存到你的资料，并作为今后听力练习的默认翻译语言。';

  @override
  String get practiceCouldNotSaveTranslationLanguage => '无法保存翻译语言。';

  @override
  String get practiceNoTranslationLanguagesFound => '找不到可用于此字幕稿的翻译语言。';

  @override
  String get practicePlayAllTitle => '影子跟读';

  @override
  String get practicePlayAllDescription => '分句之间暂停，便于跟读：';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 秒';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 秒';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 句 + 1 秒';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 句 + 2 秒';

  @override
  String get practicePlayAllTimesPerCueTitle => '每条播放次数';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => '搜索语言';

  @override
  String get practiceTranslationInstalled => '已安装';

  @override
  String get practiceTranslationDownload => '下载';

  @override
  String get practiceStartOverTitle => '重新开始？';

  @override
  String get practiceStartOverBody => '返回第一句？';

  @override
  String get practiceNextFromLastTitle => '前往第一句？';

  @override
  String get practiceNextFromLastBody => '当前为最后一句，是否返回第一句？';

  @override
  String get practiceGoToFirstCue => '前往第一句';

  @override
  String get practiceVideoOpenError => '无法打开所选视频进行练习。';

  @override
  String get practiceAudioLoading => '正在加载音频…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return '正在加载音频 $percent%';
  }

  @override
  String get practiceAudioError => '无法加载音频，请重试。';

  @override
  String get compareRecordYourVersion => '录制你的版本';

  @override
  String compareTranscriptionLanguage(String locale) {
    return '转写语言：$locale';
  }

  @override
  String get compareOpenIphoneSettings => '打开 iPhone 设置';

  @override
  String get comparePauseAttempt => '暂停录音';

  @override
  String get comparePlayAttempt => '播放录音';

  @override
  String get compareYourTranscribedAttempt => '你的转写结果';

  @override
  String get compareHighlightHint => 'Bantera 识别不同的词会高亮显示。';

  @override
  String get compareUncertainHint => '虚线词已识别但不太确定 — 请检查你的发音。';

  @override
  String get compareTryAgain => '重试';

  @override
  String get compareDone => '完成';

  @override
  String get compareStatusTranscribing => '正在本机转写你的录音…';

  @override
  String get compareStatusRecording => '录音中…再次点击停止。';

  @override
  String get compareStatusSavedAttempt => '正在显示本句已保存的尝试。可重播或再试一次。';

  @override
  String get compareStatusReplayOrRetry => '可重播此次录音或再练本句。';

  @override
  String get compareStatusTapToRecord => '点击开始录制本句。';

  @override
  String get compareCouldNotStartRecording => '暂时无法开始录音。';

  @override
  String get compareCouldNotAccessRecording => '无法访问已录制的音频。';

  @override
  String get compareNoTranscriptGenerated => '无法为此尝试生成转写。请靠近麦克风再试。';

  @override
  String get compareRecentAttempts => '最近尝试';

  @override
  String get compareAttemptsFooterNote => 'Bantera 在本机保存你的尝试，便于在同一分句上查看进步。';

  @override
  String compareMatchedCount(int count) {
    return '$count 处匹配';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count 处不同';
  }

  @override
  String compareMissingCount(int count) {
    return '$count 处缺失';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count 处不确定';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      '已关闭 Bantera 的麦克风权限。请打开 iPhone 设置 > Bantera > 麦克风并开启，以录制你的版本。';

  @override
  String get compareMicrophoneDeniedRestricted =>
      '本机正在限制 Bantera 使用麦克风。请检查屏幕使用时间、设备管理或系统设置。';

  @override
  String get compareMicrophoneDeniedDefault =>
      '需要麦克风权限才能录制你的版本。若之前关闭了提示，请打开 iPhone 设置 > Bantera > 麦克风并开启。';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      '已关闭 Bantera 的语音识别权限。请打开 iPhone 设置 > Bantera > 语音识别并开启，以比较你的录音。';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      '本机正在限制 Bantera 使用语音识别。请检查屏幕使用时间、设备管理或系统设置。';

  @override
  String get compareSpeechRecognitionUnavailable => '此 iPhone 暂时无法使用语音识别。';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      '此 iPhone 暂不支持当前练习语言的语音识别。';

  @override
  String get comparePlayAttemptTooltip => '播放录音';

  @override
  String get comparePauseAttemptTooltip => '暂停录音';

  @override
  String get createWhatToday => '今天想做些什么？';

  @override
  String get createPracticeVideo => '练习视频';

  @override
  String get createYourMedia => '我的媒体';

  @override
  String get createTryAgain => '重试';

  @override
  String get createUploadedVideosEmptyHint => '你上传的视频会显示在这里，可随时打开并逐句练习。';

  @override
  String get createUploadingTips => '上传提示';

  @override
  String get createUploadingTipsBody => '为获得更好效果，请将音频控制在 3 分钟以内。系统会自动生成清晰字幕！';

  @override
  String get createOnThisIphone => '本机上的视频';

  @override
  String get createLocalVideosEmptyHint =>
      '在本机练习的视频会保存在此 iPhone，之后可再次打开而无需重新转写。';

  @override
  String get createOnDeviceBadge => '本机';

  @override
  String get createSignInToLoadVideos => '请重新登录以加载已上传的视频。';

  @override
  String createVideoMetaCues(int count) {
    return '$count 句';
  }

  @override
  String get createPublicBadge => '公开';

  @override
  String get createPrivateBadge => '非公开';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => '删除已保存的视频？';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera 将从本机移除「$title」并删除已保存的字幕分句。';
  }

  @override
  String get createDeleteMediaTitle => '删除媒体？';

  @override
  String createDeleteMediaBody(String title) {
    return '将永久删除「$title」及其字幕稿，此操作无法撤销。';
  }

  @override
  String get removeFromListTitle => '从列表中移除？';

  @override
  String get removeFromListBody => '此项目将从列表中移除，且无法撤销。';

  @override
  String get editProfileChangeImage => '更换头像';

  @override
  String get editProfileUploading => '上传中…';

  @override
  String get editProfileNameLabel => '姓名';

  @override
  String get editProfileNameHint => 'Bantera 应如何显示你的姓名？';

  @override
  String get editProfileSaveNameButton => '保存姓名';

  @override
  String get editProfileSaving => '保存中…';

  @override
  String get editProfileLanguagesSection => '语言';

  @override
  String get editProfileMyNativeLanguage => '我的母语';

  @override
  String get editProfileMyNativeLanguageSubtitle => '你的母语或第一语言';

  @override
  String get editProfileLearningLanguage => '学习语言';

  @override
  String get editProfileLearningLanguageSubtitle => '你想练习的语言';

  @override
  String get editProfileImageUpdated => '头像已更新。';

  @override
  String get editProfileNameUpdated => '姓名已更新。';

  @override
  String get editProfileEnterName => '请输入姓名。';

  @override
  String get editProfileNameMaxLength => '请使用不超过 80 个字符。';

  @override
  String get editProfileCouldNotLoadLanguages => '无法加载语言列表。';

  @override
  String get languagePickerNone => '无';

  @override
  String get languagePickerClearSelection => '清除选择';

  @override
  String get languagePickerNoMatchingLanguages => '未找到语言。';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '共 $languages 种语言 · $accents 种口音';
  }

  @override
  String get editProfileNativeLanguageCleared => '已清除母语。';

  @override
  String get editProfileLearningLanguageCleared => '已清除学习语言。';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return '母语已设为 $language。';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return '学习语言已设为 $language。';
  }

  @override
  String get profileLanguageSettings => '语言设置';

  @override
  String get profileLearningLabel => '学习';

  @override
  String get profileNotSet => '未设置';

  @override
  String get uploadedDetailYourAudio => '你的音频';

  @override
  String get uploadedDetailYourVideo => '你的视频';

  @override
  String get uploadedDetailDeleteAudioTitle => '删除音频？';

  @override
  String get uploadedDetailDeleteAudioBody => '将永久删除此音频及其字幕稿，无法撤销。';

  @override
  String get uploadedDetailDeleteVideoTitle => '删除视频？';

  @override
  String get uploadedDetailDeleteVideoBody => '将永久删除此视频及其字幕稿，无法撤销。';

  @override
  String get uploadedDetailAiGenerated => 'AI 生成';

  @override
  String get uploadedDetailFileSize => '文件大小';

  @override
  String get uploadedDetailResolution => '分辨率';

  @override
  String get uploadedDetailResolutionUnknown => '未知';

  @override
  String get uploadedDetailTranscribing => '转写中…';

  @override
  String get uploadedDetailNoTranscriptCuesYet => '暂无字幕分句。';

  @override
  String uploadedDetailMediaDescription(int count) {
    return '你上传的练习片段，包含 $count 条字幕分句。';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback => '转写失败，正使用估算分句。';

  @override
  String get uploadedDetailTranscriptionNoCues => '转写未返回任何分句。';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => '你的上传';

  @override
  String get aiGenLeaveTitle => '离开此页面？';

  @override
  String get aiGenLeaveBody => '音频正在生成中。现在离开将取消该过程。';

  @override
  String get aiGenStay => '留在本页';

  @override
  String get aiGenLeave => '离开';

  @override
  String get aiGenLoadingTitle => '正在创建你的音频…';

  @override
  String get aiGenLoadingSubtitle => '这可能需要约一分钟。';

  @override
  String get aiGenStepPreparingSpeechModel => '正在准备设备端语音模型';

  @override
  String get aiGenStepWritingDialogue => '撰写对白';

  @override
  String get aiGenStepGeneratingAudio => '生成音频';

  @override
  String get aiGenStepAligningAudio => '对齐音频';

  @override
  String get aiGenStepTranscribing => '转写';

  @override
  String get aiGenStepCorrectingTranscript => '校正字幕';

  @override
  String get aiGenLanguageSection => '语言';

  @override
  String get aiGenSetLearningLanguagePrompt => '请设置学习语言以启用生成';

  @override
  String get aiGenLoadingLanguage => '正在加载语言…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return '语言「$language」暂不支持生成。';
  }

  @override
  String get aiGenScenarioSection => '场景';

  @override
  String get aiGenScenarioOptionalHint => '可选 — 不选则随机场景。';

  @override
  String get aiGenCustomScenarioHint => '描述你的场景…';

  @override
  String get aiGenDurationSection => '时长';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get aiGenGenerateButton => '生成';

  @override
  String get aiGenOwnershipNotice =>
      '您在此生成的音频将成为 Bantera 社区内容——作为练习素材公开共享，供所有学习者使用。';

  @override
  String get aiGenOwnershipCheckbox => '将此音频作为 Bantera 社区内容分享';

  @override
  String get aiGenOwnershipConfirmTitle => '作为社区内容分享？';

  @override
  String get aiGenOwnershipConfirmCancel => '取消';

  @override
  String get aiGenOwnershipConfirmGenerate => '生成';

  @override
  String get aiGenFooterNotice => 'AI 将创作双人对话并合成为音频。结果将保存为公开的练习音频。';

  @override
  String get aiScenarioCoffeeShop => '咖啡店';

  @override
  String get aiScenarioLatestNews => '最新新闻';

  @override
  String get aiScenarioAirportReunion => '机场重逢';

  @override
  String get aiScenarioGroceryStore => '超市';

  @override
  String get aiScenarioDoctorVisit => '看医生';

  @override
  String get aiScenarioJobInterview => '面试';

  @override
  String get aiScenarioNewNeighbour => '新邻居';

  @override
  String get aiScenarioTechSupport => '技术支持';

  @override
  String get aiScenarioBirthdaySurprise => '生日惊喜';

  @override
  String get aiScenarioGymTips => '健身建议';

  @override
  String get aiScenarioWeatherSmalltalk => '闲聊天气';

  @override
  String get aiScenarioRestaurantOrder => '餐厅点餐';

  @override
  String get aiScenarioBookRecommendation => '图书推荐';

  @override
  String get aiScenarioBusDelay => '公交延误';

  @override
  String get aiScenarioMovieDebate => '电影争论';

  @override
  String get aiScenarioCustom => '自定义…';

  @override
  String get errorNetworkUnreachable => '无法连接到 Bantera。请检查网络连接。';

  @override
  String get errorNetworkCellularBlocked =>
      '已为 Bantera 关闭蜂窝数据。请在「设置」中打开 Bantera 并开启「蜂窝数据」，或连接 Wi-Fi。';

  @override
  String get errorTlsConnection => '无法建立安全连接。';

  @override
  String get settingsRateAppPrompt =>
      '喜欢 Bantera 吗？在 App Store 给我们评个分吧，对我们意义重大。';

  @override
  String get settingsRateAppButton => '去 App Store 评分';

  @override
  String get settingsSharePrompt => '有朋友在学语言？把 Bantera 分享给他们吧。';

  @override
  String get settingsShareButton => '分享 Bantera';

  @override
  String get settingsContactButton => '联系我们';

  @override
  String get localVideoDescription => '从照片库选择视频，选择语言，让 iPhone 在后台转录后即可逐句练习。';

  @override
  String get localVideoStep1Title => '1. 选择视频';

  @override
  String get localVideoChooseFromPhotos => '从照片库选择';

  @override
  String get localVideoChooseDifferent => '选择其他视频';

  @override
  String get localVideoSelectedFileLabel => '已选文件';

  @override
  String get localVideoSizeLabel => '大小';

  @override
  String get localVideoDurationLabel => '时长';

  @override
  String get localVideoStep2Title => '2. 转录语言';

  @override
  String get localVideoChooseLanguagePlaceholder => '选择音频语言';

  @override
  String get localVideoLanguageHint => 'Bantera 会记住你上次的语言选择，练习开始后默认隐藏转录文字。';

  @override
  String get localVideoStep3Title => '3. 练习';

  @override
  String get localVideoPreparing => '准备中…';

  @override
  String get localVideoPracticeHint => 'Bantera 先在设备上转录，无需上传，然后打开逐句听力练习页。';

  @override
  String get localVideoStatusLongVideo => '视频较长，Bantera 可能需要更多时间进行转录和准备。';

  @override
  String get localVideoStatusTranscribing => '正在设备上转录并准备练习提示…';

  @override
  String get localVideoStatusSaving => '正在将视频保存到设备练习库…';

  @override
  String get localVideoStatusExtracting => '正在提取音频';

  @override
  String localVideoStepRemaining(String time) {
    return '此步骤约剩 $time';
  }

  @override
  String get localVideoPickerTitle => '选择音频语言';

  @override
  String get savedCuesTitle => '已保存的片段';

  @override
  String get savedCuesEmpty => '还没有保存的片段。在练习时点击书签图标即可保存。';

  @override
  String get savedCuesDeleteTooltip => '移除已保存片段';

  @override
  String get savedCuesDeleteConfirmTitle => '移除此片段？';

  @override
  String get savedCuesDeleteConfirmBody => '此片段将从你的保存列表中移除。';

  @override
  String get savedCuesDeleteAllTooltip => '删除所有已保存片段';

  @override
  String get savedCuesDeleteAllConfirmTitle => '删除所有已保存片段？';

  @override
  String get savedCuesDeleteAllConfirmBody => '所有已保存的片段将被永久删除。';

  @override
  String get updateAlertTitle => '有新版本可用';

  @override
  String get updateAlertMessage => 'Bantera 有新版本可用。立即更新以获取最新功能和改进。';

  @override
  String get updateCurrentVersionLabel => '当前版本';

  @override
  String get updateAppStoreVersionLabel => 'App Store 版本';

  @override
  String get updateAlertUpdate => '更新';

  @override
  String get updateAlertLater => '稍后';

  @override
  String get checkForUpdateButton => '检查更新';

  @override
  String get upToDateAlertTitle => '已是最新版本';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version 已是最新版本。';
  }

  @override
  String get sectionSupport => '支持';

  @override
  String get permissionActionAllow => '允许';

  @override
  String get audioLevelBeginner => '初级';

  @override
  String get audioLevelIntermediate => '中级';

  @override
  String get audioLevelAdvanced => '高级';

  @override
  String get audioLevelAll => '所有级别';

  @override
  String get audioLevelSelect => '选择级别';

  @override
  String get audioLevelSection => '级别';

  @override
  String get audioLevelRequired => '请先选择级别，再生成音频。';

  @override
  String get wordActivityTitle => '我的成就';

  @override
  String get wordActivityToday => '今天';

  @override
  String get wordActivityThisWeek => '本周';

  @override
  String get wordActivityTotal => '累计';

  @override
  String get wordActivityListened => '听过的词语';

  @override
  String get wordActivitySpoken => '说过的词语';

  @override
  String get wordActivityHint => '根据转写文本估算，重复播放会再次计数。';

  @override
  String get dailyGoalTitle => '每日目标';

  @override
  String get dailyGoalSet => '设置每日目标';

  @override
  String get dailyGoalEdit => '编辑目标';

  @override
  String get dailyGoalChoose => '选择每日目标';

  @override
  String dailyGoalPreset(String minutes) {
    return '每天 $minutes 分钟';
  }

  @override
  String get dailyGoalHourPreset => '每天 1 小时';

  @override
  String get dailyGoalCustom => '自定义';

  @override
  String get dailyGoalListeningTarget => '每天听多少词';

  @override
  String get dailyGoalSpeakingTarget => '每天说多少词';

  @override
  String dailyGoalEstimate(String minutes) {
    return '约 $minutes 分钟';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return '总共约 $minutes 分钟';
  }

  @override
  String get dailyGoalTimeHint =>
      '按每分钟听 120 词、说 60 词估算。停顿和个人语速可能需要更多时间。目标按账户保存在本设备上。';

  @override
  String get dailyGoalValidation => '请输入 0 到 100,000 的整数。设为 0 表示不设目标。';

  @override
  String get dailyGoalRemove => '移除目标';

  @override
  String get dailyGoalRemoveConfirmation => '要移除每日目标及其提醒吗？你的词语统计会保留。';

  @override
  String get dailyGoalReached => '已达成今天的目标';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target 个词';
  }

  @override
  String get dailyGoalSaveFailed => '无法保存目标，请重试。';

  @override
  String get wordActivityShare => '分享';

  @override
  String get wordActivityPreview => '预览';

  @override
  String wordActivityShareHeading(String language) {
    String _temp0 = intl.Intl.selectLogic(language, {
      'English': '把英语\n说出口。',
      'Mandarin': '把普通话\n说出口。',
      'Cantonese': '把粤语\n说出口。',
      'Japanese': '把日语\n说出口。',
      'Korean': '把韩语\n说出口。',
      'French': '把法语\n说出口。',
      'German': '把德语\n说出口。',
      'Spanish': '把西班牙语\n说出口。',
      'Portuguese': '把葡萄牙语\n说出口。',
      'Italian': '把意大利语\n说出口。',
      'Arabic': '把阿拉伯语\n说出口。',
      'Danish': '把丹麦语\n说出口。',
      'Dutch': '把荷兰语\n说出口。',
      'Hindi': '把印地语\n说出口。',
      'Indonesian': '把印尼语\n说出口。',
      'Norwegian_Bokmal': '把挪威语\n说出口。',
      'Polish': '把波兰语\n说出口。',
      'Russian': '把俄语\n说出口。',
      'Swedish': '把瑞典语\n说出口。',
      'Thai': '把泰语\n说出口。',
      'Turkish': '把土耳其语\n说出口。',
      'Ukrainian': '把乌克兰语\n说出口。',
      'Vietnamese': '把越南语\n说出口。',
      'other': '开口练习\n每一天。',
    });
    return '$_temp0';
  }

  @override
  String get wordActivitySavePhotos => '保存到相册';

  @override
  String get wordActivitySaved => '已保存到相册';

  @override
  String get wordActivitySaveFailed => '无法保存图片，请重试。';

  @override
  String get wordActivityShareFailed => '无法分享图片，请重试。';

  @override
  String get wordActivityPhotoPermission => '请在设置中允许 Bantera 添加照片，然后重试。';

  @override
  String get wordActivityScanToJoin => '扫码一起练';

  @override
  String get dailyGoalNoRequirement => '不设目标要求';

  @override
  String wordActivityLearningLanguage(String language) {
    return '正在学习 $language';
  }

  @override
  String get wordActivityLegacyLabel => '之前的活动（语言未知）';

  @override
  String get saveLabel => '保存';

  @override
  String get wordActivityShareToNativeGroup => '分享到母语群聊';

  @override
  String get wordActivitySentToGroup => '已分享到群聊';

  @override
  String get dailyGoalNotificationLabel => '每日目标提醒';

  @override
  String get dailyGoalNotificationHint => '每日目标尚未完成时提醒我，使用我所在的时区。';

  @override
  String get dailyGoalReminderTitle => '今天再练习一会儿';

  @override
  String get dailyGoalReminderBody => '你的每日目标尚未完成，继续练习听力和口语吧。';

  @override
  String get dailyGoalNotificationTime => '提醒时间';

  @override
  String get dailyGoalRepeatLabel => '重复';

  @override
  String get dailyGoalRepeatNever => '永不';

  @override
  String get dailyGoalRepeatEveryDay => '每天';

  @override
  String get dailyGoalRepeatWeekdays => '工作日';

  @override
  String get dailyGoalRepeatWeekends => '周末';

  @override
  String get dailyGoalRepeatOnceHint => '在下一个设定时间提醒一次，不重复。';

  @override
  String get discoverAllAccents => '所有口音';

  @override
  String get wordActivityShareToday => '今日练习';

  @override
  String get wordActivityShareSpokenToday => '今天说了';

  @override
  String wordActivityShareWordUnit(int count) {
    return '个词';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '也听了 $countString 个词';
  }

  @override
  String get wordActivityShareEncouragement => '每一次开口，都算数。';

  @override
  String get wordActivityShareInvitation => '一起练，敢开口。';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': '今天听了 $progress 个词',
      'week': '本周听了 $progress 个词',
      'other': '累计听了 $progress 个词',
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
      'today': '今天说了 $progress 个词',
      'week': '本周说了 $progress 个词',
      'other': '累计说了 $progress 个词',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => '听力';

  @override
  String get wordActivitySpeaking => '口语';

  @override
  String get wordActivityTrend => '练习趋势';

  @override
  String get wordActivitySevenDays => '近7天';

  @override
  String get wordActivityThirtyDays => '近30天';

  @override
  String get wordActivityWords => '词数';

  @override
  String get wordActivityTrendEmpty => '这个时段还没有练习记录。';

  @override
  String get wordActivityAllTime => '全部';

  @override
  String get profileLibraryTitle => '我的练习库';

  @override
  String get practiceHistoryTitle => '练习历史';

  @override
  String get practiceHistorySubtitle => '查看进度，接着上次继续练习';

  @override
  String get profileSavedMediaSubtitle => '收藏的音频和视频';

  @override
  String get profileSavedCuesSubtitle => '重温想要练习的句子';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '已听完 $completed/$total 条字幕';
  }

  @override
  String get practiceHistoryEmpty => '从下一次练习开始记录';

  @override
  String get practiceHistoryDeviceNote => '练习课程后，即可在此查看进度。历史记录保存在本设备上。';

  @override
  String get practiceHistoryRemoveBody =>
      '要移除此课程的历史记录并重置进度和继续位置吗？收藏的媒体、字幕和词数统计会保留。';

  @override
  String get practiceHistoryUnavailable => '此媒体已不在本设备上，你可以将其从历史记录中移除。';

  @override
  String get aiSavedDialogues => '已收藏的对话';

  @override
  String get aiSaveDialogue => '收藏对话';

  @override
  String get aiSaveDialogueConfirmTitle => '收藏这段对话？';

  @override
  String get aiSaveDialogueConfirmBody => '你可以从“已收藏的对话”返回这条消息。';

  @override
  String get aiUnsaveDialogue => '取消收藏对话';

  @override
  String get aiSavedDialoguesEmpty => '还没有收藏的对话';

  @override
  String get aiDialogueYou => '你';

  @override
  String get aiClearHistory => '清除聊天';

  @override
  String get aiClearHistoryBody =>
      '删除此设备上的 AI 消息、音频和对话记忆？当前通话也会结束。学习资料、个人资料和预约回拨不会改变。';

  @override
  String get aiLocalHistory =>
      '已接收的AI聊天记录保存在本机。相关上下文会发送给AI生成回复。提醒时间和备注保存在服务器上；语音提醒音频仅临时保存至接收或取消，最长7天。';

  @override
  String get aiSayingGoodbye => '正在道别';

  @override
  String get aiSend => '发送';

  @override
  String get aiPlayAudio => '播放音频';

  @override
  String get aiWelcome => '你的语言练习伙伴。发送语音消息，或开始九分钟语音通话。';

  @override
  String get aiChatSubtitle => '语音消息和语音通话';

  @override
  String get aiRecordVoiceMessage => '录制语音消息';

  @override
  String get aiPrivacyNotice => '隐私说明';

  @override
  String get aiUsageTitle => '使用方法';

  @override
  String get aiUsageBody =>
      '长按语音按钮，松开发送；也可以点击麦克风录音。录音满 3 分钟后会自动发送。Bantera AI 会使用你正在学习的语言和口音，帮助你练习口语和听力。\n\n点击电话图标，开始 9 分钟语音通话。AI 会先向你问好。需要时，点击消息上的翻译按钮。\n\n你可以说：“10 分钟后打电话提醒我练习英语”，也可以指定具体时间。请说明要提醒的事情。如果只说了时间，AI 会先询问提醒内容，再安排回拨。\n\n使用回拨功能时，请在 iPhone 上开启来电通知并保持网络连接。接听来电后即可听到提醒；来电可能会有延迟。\n\n说“10分钟后提醒我练习”即可收到语音消息。只有明确说“打电话给我”才会来电。以下时间按你当前时区显示，近期提醒保留7天。\n\n已接收的AI聊天记录保存在本机。相关上下文会发送给AI生成回复。提醒时间和备注保存在服务器上；语音提醒音频仅临时保存至接收或取消，最长7天。';

  @override
  String get aiCallConfirmTitle => '开始语音通话？';

  @override
  String get aiCallConfirmBody => '与 Bantera AI 进行最多 9 分钟的语音通话。AI 会先向你问好。';

  @override
  String get aiCallConfirmStart => '开始通话';

  @override
  String get aiReplying => 'Bantera AI 正在回复…';

  @override
  String get aiRemindersTitle => '提醒';

  @override
  String get aiReminderMessage => '语音消息';

  @override
  String get aiReminderCall => '语音通话';

  @override
  String get aiReminderEmpty => '暂无提醒';

  @override
  String get aiReminderCancelTitle => '取消这条提醒？';

  @override
  String get aiReminderPending => '已安排';

  @override
  String get aiReminderPreparing => '进行中';

  @override
  String get aiReminderReady => '已就绪';

  @override
  String get aiReminderDelivered => '已送达';

  @override
  String get aiReminderCancelled => '已取消';

  @override
  String get aiReminderMissedCall => '未接来电';

  @override
  String get aiReminderNoAnswerRecorded => '无接听记录';

  @override
  String get aiReminderFailed => '未送达';

  @override
  String get aiReminderScheduleHelp =>
      '说“10分钟后提醒我练习”即可收到语音消息。只有明确说“打电话给我”才会来电。以下时间按你当前时区显示，近期提醒保留7天。';

  @override
  String get aiReplyInterrupted => '回复中断。';

  @override
  String get aiWebSearching => '正在搜索网页…';

  @override
  String get aiWebUnavailable => '暂时无法搜索';

  @override
  String get aiWebSources => '来源';

  @override
  String get aiWebSearchHelp =>
      '你可以让 Bantera AI 搜索网页。搜索在本设备发起：查询发送给 DuckDuckGo，结果摘要发送给 AI。点按来源即可打开。搜索有时可能不可用。';

  @override
  String get aiImages => '图片';

  @override
  String get aiImagesSearching => '正在查找图片…';

  @override
  String get aiImagesUnavailable => '暂时无法获取图片，请稍后重试。';

  @override
  String get aiImageShare => '保存或分享图片';

  @override
  String get aiImagesHelp =>
      '图片搜索在本机进行。你也可以从相机、照片或文件为语音消息添加最多4张图片。附件图片和语音会经由Bantera发送给AI处理；Bantera不会在服务器上存储这些图片。副本保留在本机聊天记录中。点击图片可放大。网络图片附有来源链接，供查看使用权限。';

  @override
  String get aiImagesRights => '使用权限请查看来源';

  @override
  String get vocabTitle => '词汇本';

  @override
  String get vocabAdd => '添加词汇';

  @override
  String get vocabEdit => '编辑词汇';

  @override
  String get vocabRemove => '移除此词汇？';

  @override
  String get vocabWord => '单词或短语';

  @override
  String get vocabMeaning => '简短释义';

  @override
  String get vocabExample => '例句（选填）';

  @override
  String get vocabRequired => '请填写此项。';

  @override
  String get vocabSaved => '个已保存词汇';

  @override
  String get vocabDue => '待复习';

  @override
  String get vocabAll => '全部词汇';

  @override
  String get vocabNewest => '最新优先';

  @override
  String get vocabOldest => '最早优先';

  @override
  String get vocabLearned => '添加于';

  @override
  String get vocabReviewed => '已复习';

  @override
  String get vocabMarkReviewed => '标记为已复习';

  @override
  String get vocabSearch => '搜索词汇或释义';

  @override
  String get vocabEmpty => '从这里积累新词汇';

  @override
  String get vocabNoMatches => '没有匹配的词汇';

  @override
  String get vocabDuplicate => '此词汇已保存。';

  @override
  String get vocabHelp => '请 Bantera AI 保存词汇、解释最近学到的词，或帮你复习。你也可以在这里添加和编辑词汇。';

  @override
  String get vocabPrivacy => '仅保存在此设备上。按请求查询的词汇会发送给 AI 以帮助回复。清除聊天记录不会删除词汇。';

  @override
  String get aiKeysTitle => 'AI 密钥偏好';

  @override
  String get aiKeysDescription => '适用于 Google 课程和语音聊天。更改对新请求生效。管理员管理权限和密钥。';

  @override
  String get aiKeysRegular => '仅使用常规密钥';

  @override
  String get aiKeysFallback => '使用付费密钥作为备用';

  @override
  String get aiKeysPaidOnly => '仅使用付费密钥';

  @override
  String get aiAttachImages => '添加图片';

  @override
  String get aiAttachmentHint => '最多添加4张图片，然后录制语音消息。';

  @override
  String get aiAttachmentLocked => '录音时图片已锁定。取消录音后可修改。';

  @override
  String get aiAttachmentError => '无法添加此图片。请尝试较小的照片或其他图片。';

  @override
  String get aiCamera => '相机';

  @override
  String get aiPhotos => '照片';

  @override
  String get aiFiles => '文件';

  @override
  String get aiRemoveImage => '移除图片';

  @override
  String get aiConsentTitle => '允许分享 AI 数据？';

  @override
  String get aiConsentIntro => '经你同意，Bantera 会通过服务器向以下 AI 服务商发送你使用相关功能所需的数据。';

  @override
  String get aiConsentGoogle =>
      '对话、课程和提醒：语音、转录文字、附加图片、提示词、相关聊天记录及摘要、姓名、语言和水平偏好、练习活动、收藏的课程和句子、查询的词汇、时区及提醒详情。Google 使用这些数据理解你的输入，并生成个性化回复、课程文本和语音。 Google 也可能将免费服务处理的数据用于产品改进和人工审核。请勿分享敏感或机密信息。';

  @override
  String get aiConsentCloudflare =>
      '头像：姓名、所选性别及语言偏好。课程封面：课程标题及语言。Cloudflare 使用这些数据生成图片。';

  @override
  String get aiConsentChoice =>
      '仅发送该功能所需的数据。选择“暂不”仍可使用无需 AI 的功能。你可以在“设置 > AI 数据分享”中关闭此设备后续的数据分享。';

  @override
  String get aiConsentPolicy => '隐私政策';

  @override
  String get aiConsentDecline => '暂不';

  @override
  String get aiConsentAgree => '同意并继续';

  @override
  String get aiConsentSettings => 'AI 数据分享';

  @override
  String get aiConsentEnabled => '此设备已允许 AI 数据分享。';

  @override
  String get aiConsentDisabled => '此设备已关闭 AI 数据分享。';

  @override
  String get aiConsentRevoke => '关闭 AI 数据分享';

  @override
  String get aiConsentExistingRequests =>
      '已发送的请求可能仍会完成。已安排的提醒可能继续执行，请在下方管理和取消。关闭分享不会删除已发送的数据。';

  @override
  String get aiConsentSaveFailed => '无法保存你的选择，请重试。';

  @override
  String get aiConsentSearch =>
      '使用 AI 网页或图片搜索时，查询也会发送至 Microsoft Bing、DuckDuckGo 或 Wikimedia Commons，搜索结果可能分享给 Google。';

  @override
  String get navPractice => '练习';

  @override
  String get quickInstruction => '先听，再说出你的回答。';

  @override
  String get quickPreparing => '正在准备练习…';

  @override
  String get quickPreparingHint => '一段简短对话即将准备好。练习时，我们会继续准备下一题。';

  @override
  String get quickCue1 => '对话 1 · 听一听';

  @override
  String get quickCue2 => '对话 2 · 你的回答';

  @override
  String get quickSpeakHint => '轻点开始，再次轻点检查；或按住说话，松开检查。';

  @override
  String get quickSpeak => '轻点或长按作答';

  @override
  String get quickChecking => '正在听你的回答…';

  @override
  String get quickCorrect => '回答合适，做得不错。';

  @override
  String get quickIncorrect => '试试另一个回答。';

  @override
  String get quickUnclear => '没听清楚，请再试一次。';

  @override
  String get quickNext => '下一个练习';

  @override
  String get quickAgain => '再说一次';

  @override
  String get quickUnavailable => '准备练习需要多一点时间，请重试。';

  @override
  String get quickStart => '开始练习';

  @override
  String get quickChooseLanguage => '请在“编辑个人资料”中选择学习语言。';

  @override
  String get quickCallActive => '请先结束通话，再开始练习。';

  @override
  String get goalCelebrationMessage => '今天，你为语言学习留出了时间。每个词都算数。';

  @override
  String get goalCelebrationContinue => '继续练习';

  @override
  String get quickHeard => '识别到的内容';

  @override
  String get quickCompareReply => '与这句回复比较';

  @override
  String get quickDifferenceHint => '高亮表示不同或识别不确定的字词，并不代表一定存在发音错误。';

  @override
  String get quickRecognitionNote => '语音识别也可能出错。';

  @override
  String get quickLevelsLink => '等级如何调整？';

  @override
  String get quickLevelsIntro => '每种语言都从 A0 开始。练习等级会根据你的表现自动调整。';

  @override
  String get quickLevelsWindow => '在当前等级完成 12 次计分练习后，我们会评估最近 12 次的结果。';

  @override
  String get quickLevelsUp => '答对 10–12 道：通过此级别。';

  @override
  String get quickLevelsStay => '答对 5–9 次：保持当前等级。';

  @override
  String get quickLevelsDown => '答对 0–4 次：下降一级。';

  @override
  String get quickLevelsScoring =>
      '每道练习只计算第一次清晰识别的回答。识别不清的录音和跳过的练习不计入。\n\nA1–C2: 查看过翻译的练习不计入等级调整。未使用翻译的答题结果会在进入下一题时计入。';

  @override
  String get quickLevelsReset => '等级变化后，重新累计 12 次练习。最低为 A0，最高为 C2。';

  @override
  String get quickSkipTitle => '跳过这次练习？';

  @override
  String get quickSkipMessage => '你还没有正确完成这次练习。要进入下一题吗？';

  @override
  String get quickSkipAction => '跳过练习';

  @override
  String get quickSetGoal => '设置目标';

  @override
  String get quickShowTranslation => '显示翻译';

  @override
  String get quickTranslationHint => '查看翻译后，本题将不计入等级调整。';

  @override
  String get quickTranslationExcluded => '已查看翻译 · 本题不会影响你的等级。';

  @override
  String get quickCompletedToday => '今日完成';

  @override
  String get quickChooseLevel => '选择练习等级';

  @override
  String quickCurrentLevel(String level) {
    return '当前等级：$level';
  }

  @override
  String get quickLevelLocked => '尚未达到此等级';

  @override
  String quickSwitchLevel(String level) {
    return '练习 $level 等级？';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return '通过练习达到 $level 后即可解锁。你当前的等级是 $current。';
  }

  @override
  String quickReviewLevelBody(String current) {
    return '你的 $current 等级和进度会保留。较低等级的练习不会影响等级变化，你可以随时返回 $current。';
  }

  @override
  String get quickReturnLevelBody => '回到当前等级继续练习。不使用翻译的回答将再次计入等级变化。';

  @override
  String quickReviewMode(String level) {
    return '复习 · 当前等级：$level';
  }

  @override
  String get quickA0Label => '从零开始';

  @override
  String get quickA0Description =>
      'A0 是 Bantera 在 A1 之前的入门阶段，参考 Pre-A1，并非 CEFR 官方等级。从单词和简短日常用语开始。';

  @override
  String get quickA0Hint => '先听示范、理解意思，再尝试回答。A0 提供学习辅助，第一次清晰的回答计入等级评估。';

  @override
  String get quickSave => '保存练习';

  @override
  String get quickUnsave => '取消保存';

  @override
  String get quickSaved => '已保存的练习';

  @override
  String get quickSavedEmpty => '还没有保存的练习。练习时，从 … 菜单中选择“保存练习”。';

  @override
  String get quickSavedDeviceNote => '按账号保存在此设备上，可再次聆听问题和回复。播放音频需要连接互联网。';

  @override
  String get quickSavedError => '无法更新已保存的练习，请重试。';

  @override
  String get leaderboardTitle => '口语排行榜';

  @override
  String get leaderboardScope => '最近30天';

  @override
  String get leaderboardYourPosition => '你的位置';

  @override
  String get leaderboardSpokenWords => '口语单词';

  @override
  String get leaderboardOpen => '查看排行榜';

  @override
  String get leaderboardError => '无法刷新排行榜，请重试。';

  @override
  String get leaderboardLearner => '学习者';

  @override
  String get leaderboardYou => '你';

  @override
  String get leaderboardRefresh => '刷新';

  @override
  String get leaderboardLoading => '正在加载排行榜';

  @override
  String get leaderboardEncouragement => '每次对话都算数，按自己的节奏进步。';

  @override
  String get leaderboardUpdate => '新排名已准备好，方便时点击刷新。';

  @override
  String get leaderboardEmpty => '还没有口语活动，从一次对话开始吧。';

  @override
  String get leaderboardNoActivity => '在练习或聊天中开口说话，即可获得排名。';

  @override
  String get leaderboardFootnote => '总数相同则并列。按UTC计算今天及之前29天。离线数据同步后计入。';

  @override
  String get leaderboardLegacy => '较早的活动保留原始记录日期，新活动使用UTC。';

  @override
  String get leaderboardLoadMore => '加载更多';

  @override
  String quickLevelUpTitle(String level) {
    return '你已达到 $level';
  }

  @override
  String get quickLevelUpBody => '你的听力和口语练习正在带来进步。继续通过每一次对话积累信心。';

  @override
  String get quickTranslationLanguageLabel => '翻译语言';

  @override
  String get quickTranslationLanguageBody => '选择此学习语言的翻译语言。我们会在此设备上记住你的选择。';

  @override
  String get quickTranslationFallbackBody =>
      '此学习语言暂不支持翻译成你的母语。请选择其他语言。我们会在此设备上为该学习语言记住你的选择。';

  @override
  String get quickTranslationDownloadTitle => '下载翻译语言？';

  @override
  String get quickTranslationDownloadBody => '手机需要翻译语言文件，下载时需要连接互联网。';

  @override
  String get quickTranslationPreparing => '正在准备翻译语言…';

  @override
  String get quickTranslationChoosePrompt => '请选择翻译语言以继续。';

  @override
  String get quickTranslationDownloadNeeded => '请下载翻译语言以继续。';

  @override
  String practiceExplainTitle(String word) {
    return '让 Bantera AI 解释“$word”？';
  }

  @override
  String get practiceExplainAction => '询问 AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return '请解释这句话中的“$word”：$sentence';
  }

  @override
  String get aiVideosSearching => '正在查找视频…';

  @override
  String get aiVideosUnavailable => '未找到视频，请稍后重试。';

  @override
  String get aiPlayVideo => '播放视频';

  @override
  String get aiVideoEmbedUnavailable => '此视频无法在此播放，请在浏览器中打开。';

  @override
  String get aiOpenVideoBrowser => '在浏览器中打开';

  @override
  String quickPlaybackSpeed(String speed) {
    return '播放速度：$speed倍。点按切换。';
  }

  @override
  String get quickPauseAudio => '暂停音频';

  @override
  String get quickResumeAudio => '继续播放';

  @override
  String get quickClearSavedTitle => '清空所有已保存的练习？';

  @override
  String get quickClearSavedBody => '要从此设备中移除此账号保存的所有练习吗？';

  @override
  String get practicePronunciation => '发音';

  @override
  String get practicePronunciationPreparing => '正在准备发音…';

  @override
  String get practicePronunciationUnavailable => '暂时无法显示发音。';

  @override
  String get practicePronunciationSaveFailed => '无法保存发音设置。';

  @override
  String get practiceReleaseToCheck => '松开以检查';

  @override
  String get practiceTapToCheck => '轻点以检查';

  @override
  String get practiceMicStarting => '正在启动麦克风…';

  @override
  String get quickLevelStateLocked => '未解锁';

  @override
  String get quickLevelPracticing => '练习中';

  @override
  String get quickLevelPassed => '已通过';

  @override
  String get quickLevelStatesExplanation =>
      '从 A0 开始。最近 12 道计分练习中至少答对 10 道，即可通过当前级别并解锁下一级。达到 C2 只是解锁，还需同样答对至少 10 道才能完成 C2。即使系统建议复习较低级别，已通过的级别仍保留。';

  @override
  String get storageTitle => '存储与缓存';

  @override
  String get storageMeasured => '此设备上的数据';

  @override
  String get storageClearable => '可安全清理';

  @override
  String get storageClear => '清理缓存';

  @override
  String get storageKeep => '保留在设备上';

  @override
  String get storageImages => '照片与图片';

  @override
  String get storageSnapshots => '排行榜与最近一次练习';

  @override
  String get storageTemporaryAudio => '临时练习音频';

  @override
  String get storageAiChats => 'AI 聊天与录音';

  @override
  String get storageDm => '私信与录音';

  @override
  String get storagePracticeVideos => '练习视频';

  @override
  String get storagePractice => '已保存的练习与下载';

  @override
  String get storageOther => '设置与其他本地文件';

  @override
  String get storageScope => '仅统计应用可访问的文件，不包括应用安装文件和系统管理的语言模型。使用中的文件可能继续保留缓存。';

  @override
  String get storageClearExplanation =>
      '清理可重新获取的缓存文件？图片和练习内容可再次下载。你的录音、聊天、已保存的练习、下载和设置将被保留。';

  @override
  String get storagePrivacy =>
      '我们尽可能将数据存储在你的设备上。AI 请求、消息、上传和进度同步仍需发送相应的数据。清理缓存不会删除你的账号或服务器上的数据。';

  @override
  String get storageError => '部分存储无法读取或清理，请重试。';

  @override
  String storageManageAi(String action) {
    return '如需清理，请打开 AI 聊天菜单，选择“$action”。';
  }

  @override
  String storageManageDm(String action) {
    return '如需移除，请打开对应聊天的菜单，选择“$action”。';
  }

  @override
  String get storageManagePractice => '如需移除已保存的练习或下载内容，请删除对应的已保存项目。';

  @override
  String get aiClearAudioTitle => '仅清除音频';

  @override
  String get aiClearAudioBody => '删除你的录音和 AI 音频，保留消息、转写和图片。';

  @override
  String get aiClearAllTitle => '清除全部消息和音频';

  @override
  String get aiClearAllBody => '删除此聊天的消息、转写、录音和附件。';

  @override
  String get aiKeepSummary => '保留最近一次摘要';

  @override
  String get aiKeepSummaryBody => '保留最近保存的摘要作为 AI 记忆，可能不包含最新消息。';

  @override
  String get aiNoSummary => '尚无已保存的摘要。';

  @override
  String aiClearFreed(String size) {
    return '预计释放空间：$size';
  }

  @override
  String get aiClearNotice => '这会结束当前 AI 通话。词汇和已安排的提醒不会改变。';

  @override
  String get clearAllLabel => '清除全部';

  @override
  String get aiRemindersClearBody => '清除全部提醒，包括已安排的提醒？待执行的提醒将从服务器取消。';

  @override
  String get aiRemindersRetained => '部分提醒未能移除，仍保留在此。已响铃的通话无法在此取消。';

  @override
  String get vocabClearBody => '删除所有已保存词汇及其复习进度，包括当前筛选隐藏的词汇？此操作无法撤销。';

  @override
  String get vocabReviewHelpTitle => '为什么要复习单词？';

  @override
  String get vocabReviewHelpBody => '记忆会随时间淡化。隔一段时间复习单词，可以帮助你记得更久。这叫作间隔重复。';

  @override
  String get leaderboardRollingFootnote =>
      '统计截至最近一次刷新，显示本地时间。离线词数会在同步后显示。旧版应用未记录准确时间，因此可能不包含统计时段开始和结束附近的活动。';

  @override
  String get leaderboardPeriodFootnote =>
      '总数相同则排名相同。日期按 UTC 计算。离线练习的单词数将在同步后显示。';

  @override
  String leaderboardOpenChat(String name) {
    return '要打开与$name的私聊吗？';
  }

  @override
  String get chatDeleteReceivedBody => '此消息只会从这台设备删除。对方的副本将保留。';

  @override
  String get adminDeletePractice => '删除练习';

  @override
  String get adminDeleteDialogue => '删除长对话';

  @override
  String get adminDeleteContentBody =>
      '要从服务器为所有人删除此内容吗？此操作无法撤销。已下载的副本可能仍保留在设备上。';

  @override
  String get widgetAdd => '添加小组件';

  @override
  String get widgetSuggestionTitle => '随时查看学习进度';

  @override
  String get widgetSuggestionBody => '在主屏幕上查看每日目标和排行榜名次。';

  @override
  String get widgetHowTo => '如何添加小组件';

  @override
  String get widgetNotNow => '暂不添加';

  @override
  String get widgetHideTitle => '隐藏小组件建议？';

  @override
  String get widgetHideBody => '你仍可在设置中查看小组件添加说明。';

  @override
  String get widgetDontShowAgain => '不再显示';

  @override
  String get widgetSaveFailed => '无法保存选择，请重试。';

  @override
  String get widgetSmall => '小号';

  @override
  String get widgetMedium => '中号';

  @override
  String get widgetLarge => '大号';

  @override
  String get widgetExtraLarge => '特大号';

  @override
  String get widgetStepHold => '在主屏幕上长按空白处，直到 App 开始晃动。';

  @override
  String get widgetStepEdit => '选择“编辑”→“添加小组件”。在较早版本的 iOS 或 iPadOS 上，请点按“+”按钮。';

  @override
  String get widgetStepSearch => '搜索 Bantera，选择每日练习小组件。';

  @override
  String get widgetStepAdd => '左右轻扫选择尺寸，点按“添加小组件”，然后点按“完成”。';

  @override
  String get widgetPreviewDescription => '使用示例进度展示的真实小组件预览。';

  @override
  String get widgetPreviewRetry => '重新加载预览';

  @override
  String get widgetLocalNote =>
      '请从主屏幕添加小组件。返回 Bantera 时，App 会检查小组件是否已配置，但不会跟踪你的查看频率。';

  @override
  String leaderboardPeriodScope(int days) {
    return '最近$days天';
  }

  @override
  String get leaderboardNativeLanguage => '母语';

  @override
  String get leaderboardLearningLanguage => '学习语言';

  @override
  String get leaderboardIpCountry => 'IP 国家';

  @override
  String get practiceSpeakCorrectReply => '第 2 部分 · 说出正确回答';

  @override
  String get practiceFirstAnswerHint => '请大声说出正确的回答。';

  @override
  String get aiClearSavedDialoguesTitle => '清空已保存的对话？';

  @override
  String get aiClearSavedDialoguesBody => '移除所有书签？原始消息和音频将保留在聊天中。';

  @override
  String get aiUnsaveDialogueBody => '移除此书签？原始消息和音频将保留在聊天中。';

  @override
  String get vocabReviewScheduleTitle => '你的复习安排';

  @override
  String get vocabReviewScheduleBody =>
      '首次复习：保存后1天。\n之后每次复习的间隔依次为3 → 7 → 14 → 30天，再往后每30天复习一次。';

  @override
  String get vocabReviewDueNote => '“待复习”表示已到安排好的复习时间，并不代表你忘记了这个单词。';

  @override
  String get vocabReviewIllustration => '此图仅作说明，并非对你记忆的测量。';

  @override
  String get vocabReviewMemory => '记忆';

  @override
  String get vocabReviewTime => '时间';

  @override
  String get vocabReviewWith => '定期复习';

  @override
  String get vocabReviewWithout => '不复习';

  @override
  String get vocabReviewGotIt => '明白了';

  @override
  String get aiClearConfirmKeepSummary =>
      '永久删除此聊天中的所有消息、转写文本、录音和附件？最后的摘要将被保留。此操作无法撤销。';

  @override
  String get aiClearConfirmRemoveSummary =>
      '永久删除此聊天中的所有消息、转写文本、录音、附件以及最后的摘要？此操作无法撤销。';

  @override
  String get aiClearConfirmAudioOnly =>
      '删除此聊天中你的所有录音和 AI 音频？消息、转写文本、图片和摘要将保留。已删除的音频无法恢复。';

  @override
  String get aiWaitingForReply => '等待 AI 回复…';

  @override
  String get aiCheckingVocabulary => '正在查看你的词汇…';

  @override
  String get rolePlayPause => '暂停';

  @override
  String get rolePlayTitle => '角色扮演';

  @override
  String get rolePlayChooseRole => '选择你的角色';

  @override
  String get rolePlayChooseRoleDescription => '轮流朗读长台词。Bantera 会播放对话中另一方的台词。';

  @override
  String get rolePlayFirstRole => '我先说';

  @override
  String get rolePlaySecondRole => '我后说';

  @override
  String get rolePlaySave => '在此设备上保存本次录音';

  @override
  String get rolePlayHistory => '角色扮演历史';

  @override
  String get rolePlayEmptyHistory => '这节课还没有保存的录音。';

  @override
  String get rolePlaySaving => '正在保存录音…';

  @override
  String get rolePlaySaveError => '录音保存失败。';

  @override
  String get rolePlayReview => '回听录音';

  @override
  String get rolePlayDeleteRecording => '删除这条录音？';

  @override
  String get rolePlayStart => '开始角色扮演';

  @override
  String get rolePlayYourTurn => '轮到你了';

  @override
  String get rolePlayPartnerTurn => '轮到 Bantera 了';

  @override
  String rolePlayProgress(int cue, int total) {
    return '第 $cue 句，共 $total 句';
  }

  @override
  String rolePlayMatch(int percent) {
    return '匹配度 $percent%';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return '匹配度达到 $percent% 后，将自动进入下一句。';
  }

  @override
  String get rolePlaySkip => '跳过';

  @override
  String get rolePlaySkipped => '已跳过';

  @override
  String get rolePlayListening => '麦克风已开启，请开始说话';

  @override
  String get rolePlayGettingReady => '正在准备…';

  @override
  String get rolePlayTryAgain => '重试';

  @override
  String get rolePlayRetryLine => '请再说一遍这句台词。';

  @override
  String get rolePlayCongratulations => '恭喜你！';

  @override
  String get rolePlayComplete => '对话完成';

  @override
  String get rolePlayPlaybackError => '无法播放这句台词。';

  @override
  String get rolePlayRecognitionError => '无法识别语音。请检查麦克风权限后重试。';

  @override
  String get rolePlayReplay => '再练一次';

  @override
  String get rolePlayFinish => '完成';

  @override
  String get rolePlayHeard => '识别结果';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => '語言練習，逐句進行。';

  @override
  String get authContinueWithApple => '透過 Apple 繼續';

  @override
  String get authContinueWithGoogle => '透過 Google 繼續';

  @override
  String get authAppleUnavailable => '此裝置無法使用「透過 Apple 登入」。';

  @override
  String get authOrSignInEmail => '或使用電郵登入';

  @override
  String get authEmail => '電郵';

  @override
  String get authPassword => '密碼';

  @override
  String get authSigningIn => '正在登入…';

  @override
  String get authSignIn => '登入';

  @override
  String get authSignInWithEmail => '使用電郵登入';

  @override
  String get validationEnterEmail => '請輸入電郵。';

  @override
  String get validationValidEmail => '請輸入有效的電郵地址。';

  @override
  String get validationEnterPassword => '請輸入密碼。';

  @override
  String get onboardingTitle => '設定你的個人資料';

  @override
  String get onboardingSubtitle => '這有助 Bantera 為你提供個人化的練習和聊天體驗。';

  @override
  String get onboardingNameTitle => '別人應該怎樣稱呼你？';

  @override
  String get onboardingNameSubtitle => '如果 Apple 提供了姓名，我們已為你填好。你現在可以修改。';

  @override
  String get onboardingClearName => '清除姓名';

  @override
  String get onboardingNativeLanguageTitle => '你的母語是甚麼？';

  @override
  String get onboardingNativeLanguageSubtitle => 'Bantera 會用它來處理翻譯和語言群組。';

  @override
  String get onboardingLearningLanguageTitle => '你正在學習哪種語言？';

  @override
  String get onboardingLearningLanguageSubtitle => '這會決定練習內容和學習群組。';

  @override
  String get onboardingAvatarTitle => '加入頭像';

  @override
  String get onboardingAvatarSubtitle => '你可以選擇相片，或直接繼續，讓 Bantera 為你生成頭像。';

  @override
  String get onboardingAvatarGenderTitle => '生成你的頭像';

  @override
  String get onboardingAvatarGenderBody =>
      '請選擇 Bantera 生成頭像的方式。我們不會儲存這個選擇，它只會用於生成這張頭像。';

  @override
  String get onboardingAvatarGenderMale => '男';

  @override
  String get onboardingAvatarGenderFemale => '女';

  @override
  String get onboardingChoosePhoto => '選擇相片';

  @override
  String get onboardingChangePhoto => '更換相片';

  @override
  String get onboardingUseGeneratedAvatar => '改用生成的頭像';

  @override
  String get onboardingUseCurrentPhoto => '使用目前的相片';

  @override
  String get onboardingChooseLanguage => '選擇語言';

  @override
  String get onboardingBack => '返回';

  @override
  String get onboardingFinish => '完成';

  @override
  String get onboardingLoadingProfile => '正在載入個人資料…';

  @override
  String get onboardingSavingProfile => '正在儲存個人資料…';

  @override
  String get onboardingLoadFailed => '發生錯誤，請重試。';

  @override
  String get onboardingSearchHint => '搜尋語言…';

  @override
  String get onboardingRetry => '重試';

  @override
  String get onboardingNoMatching => '沒有相符的語言。';

  @override
  String get onboardingFailedSave => '儲存失敗。';

  @override
  String get settingsTitle => '設定';

  @override
  String get sectionAppearance => '外觀';

  @override
  String get sectionAccount => '帳戶';

  @override
  String get sectionRateAndShare => '評分與分享';

  @override
  String get sectionLanguage => '顯示語言';

  @override
  String get sectionPermissions => '權限';

  @override
  String get sectionNotifications => '通知';

  @override
  String get languageSectionSubtitle => '選擇 App 的顯示語言。「跟隨系統」會使用裝置的語言設定。';

  @override
  String get themeLabel => '主題';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟隨系統';

  @override
  String get languageEnglish => '英文';

  @override
  String get languageChineseSimplified => '中文（簡體）';

  @override
  String get languageKorean => '韓文';

  @override
  String get languageJapanese => '日文';

  @override
  String get signedOutLabel => '已登出';

  @override
  String get noActiveSession => '沒有有效的 Bantera 登入狀態';

  @override
  String signedInWith(String provider) {
    return '已透過 $provider 登入';
  }

  @override
  String get editProfile => '編輯個人資料';

  @override
  String get more => '更多';

  @override
  String get appPermissionsTitle => 'App 權限';

  @override
  String get appPermissionsSubtitle => '查看 Bantera 在此裝置上使用的存取權限。';

  @override
  String get permissionsIntro => 'Bantera 會使用這些裝置設定來錄音、比較語音及連接網絡。';

  @override
  String get permissionsOpenSettings => '打開 iPhone 設定';

  @override
  String get permissionsRefresh => '重新整理';

  @override
  String get permissionMicrophoneTitle => '麥克風';

  @override
  String get permissionMicrophoneDescription => '用於錄製練習和語音訊息。';

  @override
  String get permissionSpeechTitle => '語音辨識';

  @override
  String get permissionSpeechDescription => '用於轉錄練習錄音和語音訊息。';

  @override
  String get permissionMobileDataTitle => '流動數據';

  @override
  String get permissionMobileDataDescription =>
      '在此 iPhone 未連接 Wi-Fi 時使用 Bantera。';

  @override
  String get permissionStatusAllowed => '已允許';

  @override
  String get permissionStatusLimited => '受限';

  @override
  String get permissionStatusNotAllowed => '未允許';

  @override
  String get permissionStatusUnknown => '不明';

  @override
  String get signOut => '登出';

  @override
  String get signOutDialogTitle => '要登出嗎？';

  @override
  String get signOutDialogBody => '你需要重新登入才能使用帳戶。';

  @override
  String get cancel => '取消';

  @override
  String get closeLabel => '關閉';

  @override
  String get longerDialogues => '長對話';

  @override
  String get navDiscover => '對話';

  @override
  String get navCreate => '創作';

  @override
  String get navProfile => '我的';

  @override
  String get navGoal => '目標';

  @override
  String get chatsTitle => '聊天';

  @override
  String get chatNoChatsYet => '暫時沒有聊天。';

  @override
  String get chatHideSameNativeSpeakers => '隱藏與我母語相同的人';

  @override
  String get chatOnlineSection => '在線';

  @override
  String get chatDirectMessagesSection => '私訊';

  @override
  String chatAudioDuration(String duration) {
    return '音訊 $duration';
  }

  @override
  String get chatEnableNotifications => '開啟通知';

  @override
  String get chatMuteNotifications => '將通知靜音';

  @override
  String get chatBlockUser => '封鎖用戶';

  @override
  String get chatDeleteDm => '刪除私訊';

  @override
  String get chatCall => '通話';

  @override
  String get chatStartAudioCall => '語音通話';

  @override
  String get chatStartVideoCall => '視像通話';

  @override
  String get chatAudioCalling => '正在語音通話…';

  @override
  String get chatVideoCalling => '正在視像通話…';

  @override
  String get chatAudioIncoming => '語音來電';

  @override
  String get chatVideoIncoming => '視像來電';

  @override
  String get chatCallConnecting => '正在連接…';

  @override
  String get chatCallAccept => '接聽';

  @override
  String get chatCallDecline => '拒絕';

  @override
  String get chatCallEnd => '結束';

  @override
  String get chatCallMute => '靜音';

  @override
  String get chatCallUnmute => '取消靜音';

  @override
  String get chatCallSpeaker => '揚聲器';

  @override
  String get chatCallCamera => '相機';

  @override
  String get chatCallSwitchCamera => '切換';

  @override
  String get chatCallIssueTitle => '通話問題';

  @override
  String get chatCallMicrophoneDenied => '開始通話前，Bantera 需要麥克風權限。';

  @override
  String get chatCallMicrophoneSettings => 'Bantera 的麥克風權限已關閉。請打開「設定」並允許用於通話。';

  @override
  String get chatCallCameraDenied => '開始視像通話前，Bantera 需要相機權限。';

  @override
  String get chatCallCameraSettings => 'Bantera 的相機權限已關閉。請打開「設定」並允許用於視像通話。';

  @override
  String get chatCallBusy => '對方正在進行另一個通話。';

  @override
  String get chatCallUnavailable => '對方目前無法接聽通話。';

  @override
  String get chatCallNetworkRestricted => '此網絡無法接通通話，請嘗試 Wi-Fi 或其他網絡。';

  @override
  String get chatCallFailed => '無法開始通話，請重試。';

  @override
  String get chatGroupReady => '此群組已可傳送語音訊息。';

  @override
  String get chatHoldToStartDm => '按住錄音以開始私訊。';

  @override
  String get chatNoGroupAudio => '群組暫時沒有語音。';

  @override
  String get chatNoDmAudio => '此私訊暫時沒有語音。';

  @override
  String get chatSendingAudio => '正在傳送音訊…';

  @override
  String get chatRecordingReleaseToSend => '正在錄音…放開即可傳送';

  @override
  String get chatHoldToRecordAudio => '按住錄音';

  @override
  String get chatTapOrHoldToRecordAudio => '點一下或按住錄音';

  @override
  String get chatTapToSendAudio => '點一下傳送';

  @override
  String get chatRecordingStatus => '正在錄音…';

  @override
  String get chatGroupLabel => '群組';

  @override
  String get chatNotificationsEnabledForDm => '已開啟此私訊的通知。';

  @override
  String get chatNotificationsMutedForDm => '已將此私訊的通知靜音。';

  @override
  String chatBlockUserTitle(String user) {
    return '要封鎖 $user 嗎？';
  }

  @override
  String get chatBlockUserBody => '解除封鎖前，你們在私訊及共同群組的訊息中將不會再看到對方。';

  @override
  String chatBlockUserSuccess(String user) {
    return '已封鎖 $user。';
  }

  @override
  String get chatBlockUserFailed => '無法封鎖此用戶，請重試。';

  @override
  String get chatDeleteMessage => '刪除訊息';

  @override
  String get chatDeleteMessageTitle => '要刪除此訊息嗎？';

  @override
  String get chatDeleteMessageBody => '此訊息將從對話中為所有人刪除，且無法復原。';

  @override
  String get chatDeleteMessageSuccess => '已刪除訊息';

  @override
  String get chatDeleteMessageFailed => '無法刪除訊息，請重試。';

  @override
  String get chatDeleteDmTitle => '要刪除此私訊嗎？';

  @override
  String get chatDeleteDmBody => '這只會將它從你的列表中移除。日後有新訊息時可能會再次出現。';

  @override
  String get chatMicrophoneRequiredTitle => '需要麥克風';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera 需要麥克風權限來錄製聊天音訊。請在「設定」中開啟。';

  @override
  String get chatMicrophoneRequiredBody => 'Bantera 需要麥克風權限來錄製聊天音訊。';

  @override
  String get chatGroupNotReady => '此群組尚未準備好。';

  @override
  String get chatMessageAction => '傳送訊息';

  @override
  String get chatRetranscribe => '重新轉錄';

  @override
  String get chatTranscribe => '轉錄';

  @override
  String get chatTranscribingOnDevice => '正在此 iPhone 上轉錄…';

  @override
  String get chatTranscriptionFailed => '轉錄失敗，請重試。';

  @override
  String get chatTranslate => '翻譯';

  @override
  String get chatRetranslate => '重新翻譯';

  @override
  String get chatTranslating => '正在此 iPhone 上翻譯…';

  @override
  String get chatTranslationFailed => '翻譯失敗，請重試。';

  @override
  String get chatGroupSettingsTitle => '群組設定';

  @override
  String get chatNotifications => '通知';

  @override
  String get chatBlockedUsersMenu => '已封鎖的用戶';

  @override
  String get chatBlockedUsersTitle => '已封鎖的用戶';

  @override
  String get chatBlockedPeople => '已封鎖的人';

  @override
  String get chatNoBlockedUsers => '尚未封鎖任何用戶。';

  @override
  String get chatNoBlockedPeople => '尚未封鎖任何人。';

  @override
  String get chatUnblock => '解除封鎖';

  @override
  String chatUnblockUserTitle(String user) {
    return '要解除封鎖 $user 嗎？';
  }

  @override
  String get chatUnblockUserBody => '你們可能會再次在私訊及共同群組的訊息中看到對方。';

  @override
  String get chatUnblockFailed => '無法解除封鎖此用戶，請重試。';

  @override
  String get chatNotificationsTitle => '聊天通知';

  @override
  String get chatNotificationsSubtitle => '所有裝置共用同一個帳戶層級的開關。';

  @override
  String get chatDisableAllNotificationsTitle => '關閉聊天通知？';

  @override
  String get chatDisableAllNotificationsBody =>
      '這會在你的所有裝置上關閉聊天通知、來電和 AI 提醒。你可以從此選單或設定中重新開啟。';

  @override
  String get chatNotificationsDisabledTitle => '通知已關閉';

  @override
  String get chatNotificationsDisabledSettings =>
      '請在「設定」中開啟通知，以接收 Bantera 的聊天提示。';

  @override
  String get chatNotificationsDisabledBody => '開啟聊天提示前，Bantera 需要通知權限。';

  @override
  String get chatNotificationUpdateFailed => '無法更新聊天通知，請重試。';

  @override
  String get savedTitle => '已儲存的媒體';

  @override
  String get generateWithAiTitle => '以 AI 生成';

  @override
  String get practiceWithVideo => '用影片練習';

  @override
  String get practiceLocalVideoTitle => '練習本機影片';

  @override
  String get uploadVideoTitle => '上載影片';

  @override
  String get lessonDetailsTitle => '課堂詳情';

  @override
  String get accountMoreTitle => '更多';

  @override
  String get deleteAccount => '刪除帳戶';

  @override
  String get deleteAccountSubtitle => '永久刪除你的帳戶及伺服器上的資料';

  @override
  String get confirmDeletionTitle => '確認刪除';

  @override
  String get deleteAccountImmediateBody =>
      '你的帳戶將會立即刪除。如要再次使用 Bantera，需要重新建立帳戶。';

  @override
  String get deleteAccountConfirm => '刪除帳戶';

  @override
  String get couldNotDeleteAccount => '無法刪除帳戶，請重試。';

  @override
  String get deleteAccountQuestionTitle => '要刪除帳戶嗎？';

  @override
  String get deleteAccountQuestionBody => '你所有的個人資料和數據將從我們的伺服器永久刪除，且無法復原。';

  @override
  String get typeDeleteLabel => '輸入「DELETE」以繼續';

  @override
  String get continueLabel => '繼續';

  @override
  String get confirmLabel => '確認';

  @override
  String get deleteLabel => '刪除';

  @override
  String get removeFromListLabel => '從列表中移除';

  @override
  String get startLabel => '開始';

  @override
  String get doneLabel => '完成';

  @override
  String get discoverSearchHint => '搜尋標題或文字稿…';

  @override
  String get discoverNoMoreResults => '沒有更多結果';

  @override
  String get discoverSetLearningLanguagePrompt => '設定學習語言後即可在此查看內容';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return '暫時沒有$language的公開內容';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return '暫時沒有 $language 的$level級別公開內容';
  }

  @override
  String get discoverSetLanguageToDiscover => '設定學習語言以探索內容';

  @override
  String get mediaStartPractice => '開始練習';

  @override
  String get mediaTranscript => '文字稿';

  @override
  String mediaTranscriptLineCount(int count) {
    return '（$count 行）';
  }

  @override
  String get mediaShow => '顯示';

  @override
  String get mediaHide => '隱藏';

  @override
  String get mediaNoTranscriptAvailable => '暫時沒有文字稿。';

  @override
  String get lessonSaveTooltip => '儲存';

  @override
  String get lessonUnsaveTooltip => '取消儲存';

  @override
  String get mediaKindAudio => '音訊';

  @override
  String get mediaKindVideo => '影片';

  @override
  String get practiceNoCues => '沒有句子';

  @override
  String get practiceTranslating => '正在翻譯…';

  @override
  String get practiceShowTranscript => '顯示文字稿';

  @override
  String get practiceShowBoth => '同時顯示';

  @override
  String get practiceShowTranslationWithTranscript => '同時顯示文字稿和譯文';

  @override
  String get practiceSeparateTranslationHint => '關閉後，再點一下即可查看譯文。';

  @override
  String get practiceTranslate => '翻譯';

  @override
  String get practiceHideText => '隱藏文字';

  @override
  String get practiceTextLabel => '文字';

  @override
  String get practiceStop => '停止';

  @override
  String get practicePlayAll => '影子跟讀';

  @override
  String get practiceCompare => '比較';

  @override
  String get practiceRecord => '錄音';

  @override
  String get practiceStopRecording => '停止';

  @override
  String get practiceRecords => '記錄';

  @override
  String get practiceRecordsLocalOnlyFooter => '練習錄音只會儲存在此裝置，不會上載。';

  @override
  String get practiceRecordsEmpty => '此句暫時沒有已儲存的練習。';

  @override
  String get practiceRecordingProcessError => '處理錄音時發生錯誤。';

  @override
  String get practiceStartOver => '重新開始';

  @override
  String get practiceTranscriptHidden => '已隱藏文字稿';

  @override
  String get practiceListenCarefully => '請留心聆聽…';

  @override
  String get practiceTranslationUnavailableForCue => '目前無法翻譯此句。';

  @override
  String get practiceChooseTranslationLanguageTitle => '選擇翻譯語言';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera 會將聆聽練習翻譯成此語言，並儲存到你的個人資料，供日後使用。';

  @override
  String get practiceChangeTranslationLanguageTitle => '更改翻譯語言';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      '選擇 Bantera 要翻譯成的語言。新選擇將儲存到你的個人資料。';

  @override
  String get practiceConfirmTranslationLanguageTitle => '確認翻譯語言';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera 會將此語言儲存到你的個人資料，並在日後的聆聽練習中作為預設翻譯語言。';

  @override
  String get practiceCouldNotSaveTranslationLanguage => 'Bantera 無法儲存你的翻譯語言。';

  @override
  String get practiceNoTranslationLanguagesFound => 'Bantera 找不到適用於此文字稿的翻譯語言。';

  @override
  String get practicePlayAllTitle => '影子跟讀';

  @override
  String get practicePlayAllDescription => '句子之間的停頓，方便跟讀：';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 秒';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 秒';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 句 + 1 秒';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 句 + 2 秒';

  @override
  String get practicePlayAllTimesPerCueTitle => '每句播放次數';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => '搜尋語言';

  @override
  String get practiceTranslationInstalled => '已安裝';

  @override
  String get practiceTranslationDownload => '下載';

  @override
  String get practiceStartOverTitle => '要重新開始嗎？';

  @override
  String get practiceStartOverBody => '返回第一句？';

  @override
  String get practiceNextFromLastTitle => '前往第一句？';

  @override
  String get practiceNextFromLastBody => '這已是最後一句，要返回第一句嗎？';

  @override
  String get practiceGoToFirstCue => '前往第一句';

  @override
  String get practiceVideoOpenError => '無法打開所選影片進行練習。';

  @override
  String get practiceAudioLoading => '正在載入音訊…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return '正在載入音訊 $percent%';
  }

  @override
  String get practiceAudioError => '無法載入音訊，請重試。';

  @override
  String get compareRecordYourVersion => '錄製你的版本';

  @override
  String compareTranscriptionLanguage(String locale) {
    return '轉錄語言：$locale';
  }

  @override
  String get compareOpenIphoneSettings => '打開 iPhone 設定';

  @override
  String get comparePauseAttempt => '暫停錄音';

  @override
  String get comparePlayAttempt => '播放錄音';

  @override
  String get compareYourTranscribedAttempt => '你的轉錄結果';

  @override
  String get compareHighlightHint => 'Bantera 辨識出不同的字詞會以醒目標示顯示。';

  @override
  String get compareUncertainHint => '虛線字詞已辨識，但 Bantera 不太確定 — 請檢查你的發音。';

  @override
  String get compareTryAgain => '再試一次';

  @override
  String get compareDone => '完成';

  @override
  String get compareStatusTranscribing => '正在 iPhone 上轉錄你的錄音…';

  @override
  String get compareStatusRecording => '正在錄音…再點按一次即可停止。';

  @override
  String get compareStatusSavedAttempt => '正在顯示此句已儲存的錄音。你可以重播或再試一次。';

  @override
  String get compareStatusReplayOrRetry => '你可以重播此錄音或再練習此句。';

  @override
  String get compareStatusTapToRecord => '點按以開始錄製此句。';

  @override
  String get compareCouldNotStartRecording => 'Bantera 目前無法開始錄音。';

  @override
  String get compareCouldNotAccessRecording => 'Bantera 無法存取已錄製的音訊。';

  @override
  String get compareNoTranscriptGenerated => '無法為此錄音生成文字稿。請靠近麥克風再試一次。';

  @override
  String get compareRecentAttempts => '最近的錄音';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera 會將你的錄音保留在此 iPhone，方便你查看同一句的進步。';

  @override
  String compareMatchedCount(int count) {
    return '$count 處相符';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count 處不同';
  }

  @override
  String compareMissingCount(int count) {
    return '$count 處遺漏';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count 處不清楚';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Bantera 的麥克風權限已關閉。請前往 iPhone「設定」> Bantera >「麥克風」並開啟，以錄製你的版本。';

  @override
  String get compareMicrophoneDeniedRestricted =>
      '此 iPhone 目前限制 Bantera 使用麥克風。請檢查「螢幕使用時間」、裝置管理或系統設定。';

  @override
  String get compareMicrophoneDeniedDefault =>
      '需要麥克風權限才能錄製你的版本。如之前已關閉提示，請前往 iPhone「設定」> Bantera >「麥克風」並開啟。';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Bantera 的語音辨識權限已關閉。請前往 iPhone「設定」> Bantera >「語音辨識」並開啟，以比較你的錄音。';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      '此 iPhone 目前限制 Bantera 使用語音辨識。請檢查「螢幕使用時間」、裝置管理或系統設定。';

  @override
  String get compareSpeechRecognitionUnavailable => '此 iPhone 目前無法使用語音辨識。';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      '此 iPhone 不支援以目前的練習語言進行語音辨識。';

  @override
  String get comparePlayAttemptTooltip => '播放錄音';

  @override
  String get comparePauseAttemptTooltip => '暫停錄音';

  @override
  String get createWhatToday => '今天想做甚麼？';

  @override
  String get createPracticeVideo => '練習影片';

  @override
  String get createYourMedia => '我的媒體';

  @override
  String get createTryAgain => '再試一次';

  @override
  String get createUploadedVideosEmptyHint => '你上載的影片會顯示在這裏，方便你隨時打開並逐句練習。';

  @override
  String get createUploadingTips => '上載貼士';

  @override
  String get createUploadingTipsBody => '音訊保持在 3 分鐘以內效果最好。系統會自動生成清晰字幕！';

  @override
  String get createOnThisIphone => '此 iPhone 上的影片';

  @override
  String get createLocalVideosEmptyHint =>
      '在本機練習的影片會儲存在此 iPhone，日後可直接打開，無需重新轉錄。';

  @override
  String get createOnDeviceBadge => '本機';

  @override
  String get createSignInToLoadVideos => '請重新登入以載入已上載的影片。';

  @override
  String createVideoMetaCues(int count) {
    return '$count 句';
  }

  @override
  String get createPublicBadge => '公開';

  @override
  String get createPrivateBadge => '私人';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => '要刪除已儲存的影片嗎？';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera 將從此 iPhone 移除「$title」，並刪除已儲存的文字稿句子。';
  }

  @override
  String get createDeleteMediaTitle => '要刪除媒體嗎？';

  @override
  String createDeleteMediaBody(String title) {
    return '這將永久刪除「$title」及其文字稿，且無法復原。';
  }

  @override
  String get removeFromListTitle => '要從列表中移除嗎？';

  @override
  String get removeFromListBody => '此項目將從列表中移除，且無法復原。';

  @override
  String get editProfileChangeImage => '更換頭像';

  @override
  String get editProfileUploading => '正在上載…';

  @override
  String get editProfileNameLabel => '姓名';

  @override
  String get editProfileNameHint => 'Bantera 應如何顯示你的姓名？';

  @override
  String get editProfileSaveNameButton => '儲存姓名';

  @override
  String get editProfileSaving => '正在儲存…';

  @override
  String get editProfileLanguagesSection => '語言';

  @override
  String get editProfileMyNativeLanguage => '我的母語';

  @override
  String get editProfileMyNativeLanguageSubtitle => '你的母語或第一語言';

  @override
  String get editProfileLearningLanguage => '學習語言';

  @override
  String get editProfileLearningLanguageSubtitle => '你想練習的語言';

  @override
  String get editProfileImageUpdated => '已更新頭像。';

  @override
  String get editProfileNameUpdated => '已更新姓名。';

  @override
  String get editProfileEnterName => '請輸入姓名。';

  @override
  String get editProfileNameMaxLength => '請使用不超過 80 個字元。';

  @override
  String get editProfileCouldNotLoadLanguages => '無法載入語言列表。';

  @override
  String get languagePickerNone => '無';

  @override
  String get languagePickerClearSelection => '清除選擇';

  @override
  String get languagePickerNoMatchingLanguages => '找不到語言。';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '共 $languages 種語言 · $accents 種口音';
  }

  @override
  String get editProfileNativeLanguageCleared => '已清除母語。';

  @override
  String get editProfileLearningLanguageCleared => '已清除學習語言。';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return '母語已設定為$language。';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return '學習語言已設定為$language。';
  }

  @override
  String get profileLanguageSettings => '語言設定';

  @override
  String get profileLearningLabel => '學習中';

  @override
  String get profileNotSet => '未設定';

  @override
  String get uploadedDetailYourAudio => '你的音訊';

  @override
  String get uploadedDetailYourVideo => '你的影片';

  @override
  String get uploadedDetailDeleteAudioTitle => '要刪除音訊嗎？';

  @override
  String get uploadedDetailDeleteAudioBody => '這將永久刪除此音訊及其文字稿，且無法復原。';

  @override
  String get uploadedDetailDeleteVideoTitle => '要刪除影片嗎？';

  @override
  String get uploadedDetailDeleteVideoBody => '這將永久刪除此影片及其文字稿，且無法復原。';

  @override
  String get uploadedDetailAiGenerated => 'AI 生成';

  @override
  String get uploadedDetailFileSize => '檔案大小';

  @override
  String get uploadedDetailResolution => '解像度';

  @override
  String get uploadedDetailResolutionUnknown => '不明';

  @override
  String get uploadedDetailTranscribing => '正在轉錄…';

  @override
  String get uploadedDetailNoTranscriptCuesYet => '暫時沒有文字稿句子。';

  @override
  String uploadedDetailMediaDescription(int count) {
    return '你上載的練習片段，共有 $count 句文字稿。';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback => '轉錄失敗，正使用估算的分句。';

  @override
  String get uploadedDetailTranscriptionNoCues => '轉錄沒有傳回任何句子。';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => '你的上載';

  @override
  String get aiGenLeaveTitle => '要離開此頁面嗎？';

  @override
  String get aiGenLeaveBody => '音訊仍在生成中。現在離開將會取消生成。';

  @override
  String get aiGenStay => '留在此頁';

  @override
  String get aiGenLeave => '離開';

  @override
  String get aiGenLoadingTitle => '正在建立你的音訊…';

  @override
  String get aiGenLoadingSubtitle => '這可能需時約一分鐘。';

  @override
  String get aiGenStepPreparingSpeechModel => '正在準備裝置上的語音模型';

  @override
  String get aiGenStepWritingDialogue => '撰寫對話';

  @override
  String get aiGenStepGeneratingAudio => '生成音訊';

  @override
  String get aiGenStepAligningAudio => '對齊音訊';

  @override
  String get aiGenStepTranscribing => '轉錄';

  @override
  String get aiGenStepCorrectingTranscript => '校正文字稿';

  @override
  String get aiGenLanguageSection => '語言';

  @override
  String get aiGenSetLearningLanguagePrompt => '請設定學習語言以啟用生成功能';

  @override
  String get aiGenLoadingLanguage => '正在載入語言…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return '暫不支援以「$language」生成。';
  }

  @override
  String get aiGenScenarioSection => '場景';

  @override
  String get aiGenScenarioOptionalHint => '可選 — 不選擇則隨機產生場景。';

  @override
  String get aiGenCustomScenarioHint => '描述你的場景…';

  @override
  String get aiGenDurationSection => '長度';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String get aiGenGenerateButton => '生成';

  @override
  String get aiGenOwnershipNotice =>
      '你在此生成的音訊將成為 Bantera 社群內容，作為練習素材公開分享給所有學習者。';

  @override
  String get aiGenOwnershipCheckbox => '將此音訊作為 Bantera 社群內容分享';

  @override
  String get aiGenOwnershipConfirmTitle => '要作為社群內容分享嗎？';

  @override
  String get aiGenOwnershipConfirmCancel => '取消';

  @override
  String get aiGenOwnershipConfirmGenerate => '生成';

  @override
  String get aiGenFooterNotice => 'AI 會撰寫一段雙人對話並合成為音訊。結果將儲存為公開的練習音訊。';

  @override
  String get aiScenarioCoffeeShop => '咖啡店';

  @override
  String get aiScenarioLatestNews => '最新新聞';

  @override
  String get aiScenarioAirportReunion => '機場重聚';

  @override
  String get aiScenarioGroceryStore => '超級市場';

  @override
  String get aiScenarioDoctorVisit => '看醫生';

  @override
  String get aiScenarioJobInterview => '求職面試';

  @override
  String get aiScenarioNewNeighbour => '新鄰居';

  @override
  String get aiScenarioTechSupport => '技術支援';

  @override
  String get aiScenarioBirthdaySurprise => '生日驚喜';

  @override
  String get aiScenarioGymTips => '健身貼士';

  @override
  String get aiScenarioWeatherSmalltalk => '閒聊天氣';

  @override
  String get aiScenarioRestaurantOrder => '餐廳點菜';

  @override
  String get aiScenarioBookRecommendation => '好書推介';

  @override
  String get aiScenarioBusDelay => '巴士延誤';

  @override
  String get aiScenarioMovieDebate => '電影辯論';

  @override
  String get aiScenarioCustom => '自訂…';

  @override
  String get errorNetworkUnreachable => '無法連接 Bantera。請檢查你的網絡連線。';

  @override
  String get errorNetworkCellularBlocked =>
      'Bantera 的流動數據已關閉。請在「設定」中打開 Bantera 並開啟「流動數據」，或連接 Wi-Fi。';

  @override
  String get errorTlsConnection => '無法建立安全連線。';

  @override
  String get settingsRateAppPrompt => '喜歡 Bantera 嗎？在 App Store 為我們評分，對我們意義重大。';

  @override
  String get settingsRateAppButton => '在 App Store 評分';

  @override
  String get settingsSharePrompt => '有朋友在學語言嗎？將 Bantera 分享給他們吧。';

  @override
  String get settingsShareButton => '分享 Bantera';

  @override
  String get settingsContactButton => '聯絡我們';

  @override
  String get localVideoDescription =>
      '從「相片」選擇影片並選擇語音語言，iPhone 會在背景轉錄，完成後即可逐句練習。';

  @override
  String get localVideoStep1Title => '1. 選擇影片';

  @override
  String get localVideoChooseFromPhotos => '從「相片」選擇';

  @override
  String get localVideoChooseDifferent => '選擇其他影片';

  @override
  String get localVideoSelectedFileLabel => '已選檔案';

  @override
  String get localVideoSizeLabel => '大小';

  @override
  String get localVideoDurationLabel => '長度';

  @override
  String get localVideoStep2Title => '2. 轉錄語言';

  @override
  String get localVideoChooseLanguagePlaceholder => '選擇語音語言';

  @override
  String get localVideoLanguageHint => 'Bantera 會記住你上次選擇的語言，練習開始後會預設隱藏轉錄文字。';

  @override
  String get localVideoStep3Title => '3. 練習';

  @override
  String get localVideoPreparing => '正在準備…';

  @override
  String get localVideoPracticeHint =>
      'Bantera 會先在裝置上轉錄，無需上載任何內容，然後打開逐句聆聽練習頁面。';

  @override
  String get localVideoStatusLongVideo => '影片較長，Bantera 可能需要更多時間轉錄和準備。';

  @override
  String get localVideoStatusTranscribing => '正在裝置上轉錄並準備練習句子…';

  @override
  String get localVideoStatusSaving => '正在將影片儲存到裝置上的練習庫…';

  @override
  String get localVideoStatusExtracting => '正在擷取音訊';

  @override
  String localVideoStepRemaining(String time) {
    return '此步驟約剩 $time';
  }

  @override
  String get localVideoPickerTitle => '選擇音訊語言';

  @override
  String get savedCuesTitle => '已儲存的句子';

  @override
  String get savedCuesEmpty => '暫時沒有已儲存的句子。練習時點按書籤圖示即可儲存。';

  @override
  String get savedCuesDeleteTooltip => '移除已儲存的句子';

  @override
  String get savedCuesDeleteConfirmTitle => '要移除此句子嗎？';

  @override
  String get savedCuesDeleteConfirmBody => '此句子將從你的儲存列表中移除。';

  @override
  String get savedCuesDeleteAllTooltip => '刪除所有已儲存的句子';

  @override
  String get savedCuesDeleteAllConfirmTitle => '要刪除所有已儲存的句子嗎？';

  @override
  String get savedCuesDeleteAllConfirmBody => '所有已儲存的句子將被永久刪除。';

  @override
  String get updateAlertTitle => '有可用更新';

  @override
  String get updateAlertMessage => 'Bantera 有新版本。立即更新以獲取最新功能和改進。';

  @override
  String get updateCurrentVersionLabel => '目前版本';

  @override
  String get updateAppStoreVersionLabel => 'App Store 版本';

  @override
  String get updateAlertUpdate => '更新';

  @override
  String get updateAlertLater => '稍後';

  @override
  String get checkForUpdateButton => '檢查更新';

  @override
  String get upToDateAlertTitle => '已是最新版本';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version 已是最新版本。';
  }

  @override
  String get sectionSupport => '支援';

  @override
  String get permissionActionAllow => '允許';

  @override
  String get audioLevelBeginner => '初級';

  @override
  String get audioLevelIntermediate => '中級';

  @override
  String get audioLevelAdvanced => '高級';

  @override
  String get audioLevelAll => '所有級別';

  @override
  String get audioLevelSelect => '選擇級別';

  @override
  String get audioLevelSection => '級別';

  @override
  String get audioLevelRequired => '請先選擇級別，再產生音訊。';

  @override
  String get wordActivityTitle => '我的成就';

  @override
  String get wordActivityToday => '今天';

  @override
  String get wordActivityThisWeek => '本週';

  @override
  String get wordActivityTotal => '累計';

  @override
  String get wordActivityListened => '聽過的詞語';

  @override
  String get wordActivitySpoken => '說過的詞語';

  @override
  String get wordActivityHint => '根據轉寫文字估算，重複播放會再次計數。';

  @override
  String get dailyGoalTitle => '每日目標';

  @override
  String get dailyGoalSet => '設定每日目標';

  @override
  String get dailyGoalEdit => '編輯目標';

  @override
  String get dailyGoalChoose => '選擇每日目標';

  @override
  String dailyGoalPreset(String minutes) {
    return '每天 $minutes 分鐘';
  }

  @override
  String get dailyGoalHourPreset => '每天 1 小時';

  @override
  String get dailyGoalCustom => '自訂';

  @override
  String get dailyGoalListeningTarget => '每天聽多少詞';

  @override
  String get dailyGoalSpeakingTarget => '每天說多少詞';

  @override
  String dailyGoalEstimate(String minutes) {
    return '約 $minutes 分鐘';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return '總共約 $minutes 分鐘';
  }

  @override
  String get dailyGoalTimeHint =>
      '以每分鐘聽 120 詞、說 60 詞估算。停頓和個人語速可能需要更多時間。目標按帳戶儲存在本裝置上。';

  @override
  String get dailyGoalValidation => '請輸入 0 到 100,000 的整數。設為 0 表示不設目標。';

  @override
  String get dailyGoalRemove => '移除目標';

  @override
  String get dailyGoalRemoveConfirmation => '要移除每日目標及其提醒嗎？你的詞語統計會保留。';

  @override
  String get dailyGoalReached => '已達成今天的目標';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target 個詞';
  }

  @override
  String get dailyGoalSaveFailed => '無法儲存目標，請重試。';

  @override
  String get wordActivityShare => '分享';

  @override
  String get wordActivityPreview => '預覽';

  @override
  String wordActivityShareHeading(String language) {
    String _temp0 = intl.Intl.selectLogic(language, {
      'English': '把英語\n說出口。',
      'Mandarin': '把普通話\n說出口。',
      'Cantonese': '把粵語\n說出口。',
      'Japanese': '把日語\n說出口。',
      'Korean': '把韓語\n說出口。',
      'French': '把法語\n說出口。',
      'German': '把德語\n說出口。',
      'Spanish': '把西班牙語\n說出口。',
      'Portuguese': '把葡萄牙語\n說出口。',
      'Italian': '把義大利語\n說出口。',
      'Arabic': '把阿拉伯語\n說出口。',
      'Danish': '把丹麥語\n說出口。',
      'Dutch': '把荷蘭語\n說出口。',
      'Hindi': '把印地語\n說出口。',
      'Indonesian': '把印尼語\n說出口。',
      'Norwegian_Bokmal': '把挪威語\n說出口。',
      'Polish': '把波蘭語\n說出口。',
      'Russian': '把俄語\n說出口。',
      'Swedish': '把瑞典語\n說出口。',
      'Thai': '把泰語\n說出口。',
      'Turkish': '把土耳其語\n說出口。',
      'Ukrainian': '把烏克蘭語\n說出口。',
      'Vietnamese': '把越南語\n說出口。',
      'other': '開口練習\n每一天。',
    });
    return '$_temp0';
  }

  @override
  String get wordActivitySavePhotos => '儲存至相簿';

  @override
  String get wordActivitySaved => '已儲存至相簿';

  @override
  String get wordActivitySaveFailed => '無法儲存圖片，請重試。';

  @override
  String get wordActivityShareFailed => '無法分享圖片，請重試。';

  @override
  String get wordActivityPhotoPermission => '請在設定中允許 Bantera 加入照片，然後重試。';

  @override
  String get wordActivityScanToJoin => '掃碼一起練';

  @override
  String get dailyGoalNoRequirement => '不設目標要求';

  @override
  String wordActivityLearningLanguage(String language) {
    return '正在學習 $language';
  }

  @override
  String get wordActivityLegacyLabel => '之前的活動（語言未知）';

  @override
  String get saveLabel => '儲存';

  @override
  String get wordActivityShareToNativeGroup => '分享到母語群聊';

  @override
  String get wordActivitySentToGroup => '已分享到群組';

  @override
  String get dailyGoalNotificationLabel => '每日目標提醒';

  @override
  String get dailyGoalNotificationHint => '每日目標尚未完成時提醒我，使用我所在的時區。';

  @override
  String get dailyGoalReminderTitle => '今天再練習一會兒';

  @override
  String get dailyGoalReminderBody => '你的每日目標尚未完成，繼續練習聽力和口語吧。';

  @override
  String get dailyGoalNotificationTime => '提醒時間';

  @override
  String get dailyGoalRepeatLabel => '重複';

  @override
  String get dailyGoalRepeatNever => '永不';

  @override
  String get dailyGoalRepeatEveryDay => '每天';

  @override
  String get dailyGoalRepeatWeekdays => '工作日';

  @override
  String get dailyGoalRepeatWeekends => '週末';

  @override
  String get dailyGoalRepeatOnceHint => '在下一個設定時間提醒一次，不重複。';

  @override
  String get discoverAllAccents => '所有口音';

  @override
  String get wordActivityShareToday => '今日練習';

  @override
  String get wordActivityShareSpokenToday => '今天說了';

  @override
  String wordActivityShareWordUnit(int count) {
    return '個詞';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '也聽了 $countString 個詞';
  }

  @override
  String get wordActivityShareEncouragement => '每一次開口，都算數。';

  @override
  String get wordActivityShareInvitation => '一起練，敢開口。';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': '今天聽了 $progress 個詞',
      'week': '本週聽了 $progress 個詞',
      'other': '累計聽了 $progress 個詞',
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
      'today': '今天說了 $progress 個詞',
      'week': '本週說了 $progress 個詞',
      'other': '累計說了 $progress 個詞',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => '聽力';

  @override
  String get wordActivitySpeaking => '口語';

  @override
  String get wordActivityTrend => '練習趨勢';

  @override
  String get wordActivitySevenDays => '近7天';

  @override
  String get wordActivityThirtyDays => '近30天';

  @override
  String get wordActivityWords => '詞數';

  @override
  String get wordActivityTrendEmpty => '這個時段還沒有練習記錄。';

  @override
  String get wordActivityAllTime => '全部';

  @override
  String get profileLibraryTitle => '我的練習庫';

  @override
  String get practiceHistoryTitle => '練習歷史';

  @override
  String get practiceHistorySubtitle => '查看進度，接著上次繼續練習';

  @override
  String get profileSavedMediaSubtitle => '收藏的音訊和影片';

  @override
  String get profileSavedCuesSubtitle => '重溫想要練習的句子';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '已聽完 $completed/$total 條字幕';
  }

  @override
  String get practiceHistoryEmpty => '從下一次練習開始記錄';

  @override
  String get practiceHistoryDeviceNote => '練習課程後，即可在此查看進度。歷史記錄儲存在本裝置上。';

  @override
  String get practiceHistoryRemoveBody =>
      '要移除此課程的歷史記錄並重設進度和繼續位置嗎？收藏的媒體、字幕和詞數統計會保留。';

  @override
  String get practiceHistoryUnavailable => '此媒體已不在本裝置上，你可以將其從歷史記錄中移除。';

  @override
  String get aiSavedDialogues => '已收藏的對話';

  @override
  String get aiSaveDialogue => '收藏對話';

  @override
  String get aiSaveDialogueConfirmTitle => '收藏這段對話？';

  @override
  String get aiSaveDialogueConfirmBody => '你可以從「已收藏的對話」返回這則訊息。';

  @override
  String get aiUnsaveDialogue => '取消收藏對話';

  @override
  String get aiSavedDialoguesEmpty => '還沒有收藏的對話';

  @override
  String get aiDialogueYou => '你';

  @override
  String get aiClearHistory => '清除聊天';

  @override
  String get aiClearHistoryBody =>
      '刪除此裝置上的 AI 訊息、音訊和對話記憶？目前通話也會結束。學習資料、個人資料和預約回撥不會改變。';

  @override
  String get aiLocalHistory =>
      '已接收的AI聊天記錄保存在本機。相關上下文會傳送給AI生成回覆。提醒時間和備註保存在伺服器上；語音提醒音訊僅暫存至接收或取消，最長7天。';

  @override
  String get aiSayingGoodbye => '正在道別';

  @override
  String get aiSend => '傳送';

  @override
  String get aiPlayAudio => '播放音訊';

  @override
  String get aiWelcome => '你的語言練習夥伴。傳送語音訊息，或開始九分鐘語音通話。';

  @override
  String get aiChatSubtitle => '語音訊息和語音通話';

  @override
  String get aiRecordVoiceMessage => '錄製語音訊息';

  @override
  String get aiPrivacyNotice => '私隱說明';

  @override
  String get aiUsageTitle => '使用方法';

  @override
  String get aiUsageBody =>
      '長按語音按鈕，放開即可傳送；也可以點擊麥克風錄音。錄音滿 3 分鐘後會自動傳送。Bantera AI 會使用你正在學習的語言和口音，幫助你練習口語和聽力。\n\n點擊電話圖示，開始 9 分鐘語音通話。AI 會先向你問好。需要時，點擊訊息上的翻譯按鈕。\n\n你可以說：「10 分鐘後打電話提醒我練習英語」，也可以指定時間。請說明要提醒的事情。如果只說了時間，AI 會先詢問提醒內容，再安排回撥。\n\n使用回撥功能時，請在 iPhone 上開啟來電通知並保持網絡連線。接聽來電即可聽到提醒；來電可能會延遲。\n\n說「10分鐘後提醒我練習」即可收到語音訊息。只有明確說「打電話給我」才會來電。以下時間按你目前的時區顯示，近期提醒保留7天。\n\n已接收的AI聊天記錄保存在本機。相關上下文會傳送給AI生成回覆。提醒時間和備註保存在伺服器上；語音提醒音訊僅暫存至接收或取消，最長7天。';

  @override
  String get aiCallConfirmTitle => '開始語音通話？';

  @override
  String get aiCallConfirmBody => '與 Bantera AI 進行最多 9 分鐘的語音通話。AI 會先向你問好。';

  @override
  String get aiCallConfirmStart => '開始通話';

  @override
  String get aiReplying => 'Bantera AI 正在回覆…';

  @override
  String get aiRemindersTitle => '提醒';

  @override
  String get aiReminderMessage => '語音訊息';

  @override
  String get aiReminderCall => '語音通話';

  @override
  String get aiReminderEmpty => '暫無提醒';

  @override
  String get aiReminderCancelTitle => '取消這項提醒？';

  @override
  String get aiReminderPending => '已安排';

  @override
  String get aiReminderPreparing => '進行中';

  @override
  String get aiReminderReady => '已就緒';

  @override
  String get aiReminderDelivered => '已送達';

  @override
  String get aiReminderCancelled => '已取消';

  @override
  String get aiReminderMissedCall => '未接來電';

  @override
  String get aiReminderNoAnswerRecorded => '無接聽記錄';

  @override
  String get aiReminderFailed => '未送達';

  @override
  String get aiReminderScheduleHelp =>
      '說「10分鐘後提醒我練習」即可收到語音訊息。只有明確說「打電話給我」才會來電。以下時間按你目前的時區顯示，近期提醒保留7天。';

  @override
  String get aiReplyInterrupted => '回覆中斷。';

  @override
  String get aiWebSearching => '正在搜尋網頁…';

  @override
  String get aiWebUnavailable => '暫時無法搜尋';

  @override
  String get aiWebSources => '來源';

  @override
  String get aiWebSearchHelp =>
      '你可以請 Bantera AI 搜尋網頁。搜尋由本裝置發起：查詢傳送給 DuckDuckGo，結果摘要傳送給 AI。點按來源即可開啟。搜尋有時可能無法使用。';

  @override
  String get aiImages => '圖片';

  @override
  String get aiImagesSearching => '正在尋找圖片…';

  @override
  String get aiImagesUnavailable => '暫時無法取得圖片，請稍後再試。';

  @override
  String get aiImageShare => '儲存或分享圖片';

  @override
  String get aiImagesHelp =>
      '圖片搜尋在本機進行。你也可以從相機、相片或檔案為語音訊息加入最多4張圖片。附件圖片及語音會經由Bantera傳送給AI處理；Bantera不會在伺服器上儲存這些圖片。副本保留在本機聊天記錄中。點擊圖片可放大。網絡圖片附有來源連結，供查看使用權限。';

  @override
  String get aiImagesRights => '使用權利請查看來源';

  @override
  String get vocabTitle => '詞彙本';

  @override
  String get vocabAdd => '新增詞彙';

  @override
  String get vocabEdit => '編輯詞彙';

  @override
  String get vocabRemove => '移除此詞彙？';

  @override
  String get vocabWord => '單字或片語';

  @override
  String get vocabMeaning => '簡短釋義';

  @override
  String get vocabExample => '例句（選填）';

  @override
  String get vocabRequired => '請填寫此欄。';

  @override
  String get vocabSaved => '個已儲存詞彙';

  @override
  String get vocabDue => '待複習';

  @override
  String get vocabAll => '全部詞彙';

  @override
  String get vocabNewest => '最新優先';

  @override
  String get vocabOldest => '最早優先';

  @override
  String get vocabLearned => '新增於';

  @override
  String get vocabReviewed => '已複習';

  @override
  String get vocabMarkReviewed => '標記為已複習';

  @override
  String get vocabSearch => '搜尋詞彙或釋義';

  @override
  String get vocabEmpty => '從這裡累積新詞彙';

  @override
  String get vocabNoMatches => '沒有符合的詞彙';

  @override
  String get vocabDuplicate => '此詞彙已儲存。';

  @override
  String get vocabHelp => '請 Bantera AI 儲存詞彙、解釋最近學到的詞，或幫你複習。你也可以在這裡新增及編輯詞彙。';

  @override
  String get vocabPrivacy => '僅儲存在此裝置上。按要求查詢的詞彙會傳送給 AI 以協助回覆。清除聊天記錄不會刪除詞彙。';

  @override
  String get aiKeysTitle => 'AI 金鑰偏好';

  @override
  String get aiKeysDescription => '適用於 Google 課程和語音聊天。變更對新請求生效。管理員管理權限和金鑰。';

  @override
  String get aiKeysRegular => '僅使用一般金鑰';

  @override
  String get aiKeysFallback => '使用付費金鑰作為備用';

  @override
  String get aiKeysPaidOnly => '僅使用付費金鑰';

  @override
  String get aiAttachImages => '加入圖片';

  @override
  String get aiAttachmentHint => '最多加入4張圖片，然後錄製語音訊息。';

  @override
  String get aiAttachmentLocked => '錄音時圖片已鎖定。取消錄音後可修改。';

  @override
  String get aiAttachmentError => '無法加入此圖片。請嘗試較小的相片或其他圖片。';

  @override
  String get aiCamera => '相機';

  @override
  String get aiPhotos => '相片';

  @override
  String get aiFiles => '檔案';

  @override
  String get aiRemoveImage => '移除圖片';

  @override
  String get aiConsentTitle => '允許分享 AI 資料？';

  @override
  String get aiConsentIntro => '經你同意，Bantera 會透過伺服器向以下 AI 服務商傳送你使用相關功能所需的資料。';

  @override
  String get aiConsentGoogle =>
      '對話、課程及提醒：語音、轉錄文字、附加圖片、提示詞、相關聊天記錄及摘要、姓名、語言及程度偏好、練習活動、收藏的課程及句子、查詢的詞彙、時區及提醒詳情。Google 使用這些資料理解你的輸入，並產生個人化回覆、課程文字及語音。 Google 也可能將免費服務處理的資料用於產品改進及人工審查。請勿分享敏感或機密資訊。';

  @override
  String get aiConsentCloudflare =>
      '頭像：姓名、所選性別及語言偏好。課程封面：課程標題及語言。Cloudflare 使用這些資料產生圖片。';

  @override
  String get aiConsentChoice =>
      '僅傳送該功能所需的資料。選擇「暫不」仍可使用無需 AI 的功能。你可以在「設定 > AI 資料分享」中關閉此裝置後續的資料分享。';

  @override
  String get aiConsentPolicy => '私隱政策';

  @override
  String get aiConsentDecline => '暫不';

  @override
  String get aiConsentAgree => '同意並繼續';

  @override
  String get aiConsentSettings => 'AI 資料分享';

  @override
  String get aiConsentEnabled => '此裝置已允許 AI 資料分享。';

  @override
  String get aiConsentDisabled => '此裝置已關閉 AI 資料分享。';

  @override
  String get aiConsentRevoke => '關閉 AI 資料分享';

  @override
  String get aiConsentExistingRequests =>
      '已傳送的請求可能仍會完成。已安排的提醒可能繼續執行，請在下方管理及取消。關閉分享不會刪除已傳送的資料。';

  @override
  String get aiConsentSaveFailed => '無法儲存你的選擇，請重試。';

  @override
  String get aiConsentSearch =>
      '使用 AI 網頁或圖片搜尋時，查詢也會傳送至 Microsoft Bing、DuckDuckGo 或 Wikimedia Commons，搜尋結果可能分享給 Google。';

  @override
  String get navPractice => '練習';

  @override
  String get quickInstruction => '先聽，再說出你的回答。';

  @override
  String get quickPreparing => '正在準備練習…';

  @override
  String get quickPreparingHint => '一段簡短對話即將準備好。練習時，我們會繼續準備下一題。';

  @override
  String get quickCue1 => '對話 1 · 聽一聽';

  @override
  String get quickCue2 => '對話 2 · 你的回答';

  @override
  String get quickSpeakHint => '輕點開始，再次輕點檢查；或按住說話，放開檢查。';

  @override
  String get quickSpeak => '輕點或長按作答';

  @override
  String get quickChecking => '正在聽你的回答…';

  @override
  String get quickCorrect => '回答合適，做得不錯。';

  @override
  String get quickIncorrect => '試試另一個回答。';

  @override
  String get quickUnclear => '沒聽清楚，請再試一次。';

  @override
  String get quickNext => '下一個練習';

  @override
  String get quickAgain => '再說一次';

  @override
  String get quickUnavailable => '準備練習需要多一點時間，請重試。';

  @override
  String get quickStart => '開始練習';

  @override
  String get quickChooseLanguage => '請在「編輯個人資料」中選擇學習語言。';

  @override
  String get quickCallActive => '請先結束通話，再開始練習。';

  @override
  String get goalCelebrationMessage => '今天，你為語言學習留出了時間。每個詞都算數。';

  @override
  String get goalCelebrationContinue => '繼續練習';

  @override
  String get quickHeard => '辨識到的內容';

  @override
  String get quickCompareReply => '與這句回覆比較';

  @override
  String get quickDifferenceHint => '醒目標示表示不同或辨識不確定的字詞，不代表一定有發音錯誤。';

  @override
  String get quickRecognitionNote => '語音辨識也可能出錯。';

  @override
  String get quickLevelsLink => '等級如何調整？';

  @override
  String get quickLevelsIntro => '每種語言都從 A0 開始。練習等級會根據你的表現自動調整。';

  @override
  String get quickLevelsWindow => '在目前等級完成 12 次計分練習後，我們會評估最近 12 次的結果。';

  @override
  String get quickLevelsUp => '答對 10–12 道：通過此級別。';

  @override
  String get quickLevelsStay => '答對 5–9 次：維持目前等級。';

  @override
  String get quickLevelsDown => '答對 0–4 次：下降一級。';

  @override
  String get quickLevelsScoring =>
      '每道練習只計算第一次清楚辨識的回答。辨識不清的錄音和跳過的練習不計入。\n\nA1–C2: 查看過翻譯的練習不計入等級調整。未使用翻譯的答題結果會在進入下一題時計入。';

  @override
  String get quickLevelsReset => '等級變化後，重新累計 12 次練習。最低為 A0，最高為 C2。';

  @override
  String get quickSkipTitle => '略過這次練習？';

  @override
  String get quickSkipMessage => '你還沒有正確完成這次練習。要進入下一題嗎？';

  @override
  String get quickSkipAction => '略過練習';

  @override
  String get quickSetGoal => '設定目標';

  @override
  String get quickShowTranslation => '顯示翻譯';

  @override
  String get quickTranslationHint => '查看翻譯後，本題將不計入等級調整。';

  @override
  String get quickTranslationExcluded => '已查看翻譯 · 本題不會影響你的等級。';

  @override
  String get quickCompletedToday => '今日完成';

  @override
  String get quickChooseLevel => '選擇練習等級';

  @override
  String quickCurrentLevel(String level) {
    return '目前等級：$level';
  }

  @override
  String get quickLevelLocked => '尚未達到此等級';

  @override
  String quickSwitchLevel(String level) {
    return '練習 $level 等級？';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return '透過練習達到 $level 後即可解鎖。你目前的等級是 $current。';
  }

  @override
  String quickReviewLevelBody(String current) {
    return '你的 $current 等級和進度會保留。較低等級的練習不會影響等級變化，你可以隨時返回 $current。';
  }

  @override
  String get quickReturnLevelBody => '回到目前等級繼續練習。不使用翻譯的回答將再次計入等級變化。';

  @override
  String quickReviewMode(String level) {
    return '複習 · 目前等級：$level';
  }

  @override
  String get quickA0Label => '從零開始';

  @override
  String get quickA0Description =>
      'A0 是 Bantera 在 A1 之前的入門階段，參考 Pre-A1，並非 CEFR 官方等級。從單字和簡短日常用語開始。';

  @override
  String get quickA0Hint => '先聽示範、理解意思，再嘗試回答。A0 提供學習輔助，第一次清晰的回答計入等級評估。';

  @override
  String get quickSave => '儲存練習';

  @override
  String get quickUnsave => '取消儲存';

  @override
  String get quickSaved => '已儲存的練習';

  @override
  String get quickSavedEmpty => '還沒有儲存的練習。練習時，從 … 選單中選擇「儲存練習」。';

  @override
  String get quickSavedDeviceNote => '按帳號儲存在此裝置上，可再次聆聽問題和回覆。播放音訊需要連接網路。';

  @override
  String get quickSavedError => '無法更新已儲存的練習，請重試。';

  @override
  String get leaderboardTitle => '口語排行榜';

  @override
  String get leaderboardScope => '最近30天';

  @override
  String get leaderboardYourPosition => '你的位置';

  @override
  String get leaderboardSpokenWords => '口語單字';

  @override
  String get leaderboardOpen => '查看排行榜';

  @override
  String get leaderboardError => '無法重新整理排行榜，請重試。';

  @override
  String get leaderboardLearner => '學習者';

  @override
  String get leaderboardYou => '你';

  @override
  String get leaderboardRefresh => '重新整理';

  @override
  String get leaderboardLoading => '正在載入排行榜';

  @override
  String get leaderboardEncouragement => '每次對話都算數，按自己的步調進步。';

  @override
  String get leaderboardUpdate => '新排名已準備好，方便時點選重新整理。';

  @override
  String get leaderboardEmpty => '還沒有口語活動，從一次對話開始吧。';

  @override
  String get leaderboardNoActivity => '在練習或聊天中開口說話，即可獲得排名。';

  @override
  String get leaderboardFootnote => '總數相同則並列。按UTC計算今天及之前29天。離線資料同步後計入。';

  @override
  String get leaderboardLegacy => '較早的活動保留原始記錄日期，新活動使用UTC。';

  @override
  String get leaderboardLoadMore => '載入更多';

  @override
  String quickLevelUpTitle(String level) {
    return '你已達到 $level';
  }

  @override
  String get quickLevelUpBody => '你的聽力和口說練習正在帶來進步。繼續透過每一次對話累積信心。';

  @override
  String get quickTranslationLanguageLabel => '翻譯語言';

  @override
  String get quickTranslationLanguageBody => '選擇此學習語言的翻譯語言。我們會在此裝置上記住你的選擇。';

  @override
  String get quickTranslationFallbackBody =>
      '此學習語言暫不支援翻譯成你的母語。請選擇其他語言。我們會在此裝置上為該學習語言記住你的選擇。';

  @override
  String get quickTranslationDownloadTitle => '下載翻譯語言？';

  @override
  String get quickTranslationDownloadBody => '手機需要翻譯語言檔案，下載時需要連接互聯網。';

  @override
  String get quickTranslationPreparing => '正在準備翻譯語言…';

  @override
  String get quickTranslationChoosePrompt => '請選擇翻譯語言以繼續。';

  @override
  String get quickTranslationDownloadNeeded => '請下載翻譯語言以繼續。';

  @override
  String practiceExplainTitle(String word) {
    return '讓 Bantera AI 解釋「$word」？';
  }

  @override
  String get practiceExplainAction => '詢問 AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return '請解釋這句話中的「$word」：$sentence';
  }

  @override
  String get aiVideosSearching => '正在尋找影片…';

  @override
  String get aiVideosUnavailable => '找不到影片，請稍後再試。';

  @override
  String get aiPlayVideo => '播放影片';

  @override
  String get aiVideoEmbedUnavailable => '此影片無法在此播放，請在瀏覽器中開啟。';

  @override
  String get aiOpenVideoBrowser => '在瀏覽器中開啟';

  @override
  String quickPlaybackSpeed(String speed) {
    return '播放速度：$speed倍。點按切換。';
  }

  @override
  String get quickPauseAudio => '暫停音訊';

  @override
  String get quickResumeAudio => '繼續播放';

  @override
  String get quickClearSavedTitle => '清空所有已儲存的練習？';

  @override
  String get quickClearSavedBody => '要從此裝置移除此帳號儲存的所有練習嗎？';

  @override
  String get practicePronunciation => '發音';

  @override
  String get practicePronunciationPreparing => '正在準備發音…';

  @override
  String get practicePronunciationUnavailable => '暫時無法顯示發音。';

  @override
  String get practicePronunciationSaveFailed => '無法儲存發音設定。';

  @override
  String get practiceReleaseToCheck => '放開以檢查';

  @override
  String get practiceTapToCheck => '輕點以檢查';

  @override
  String get practiceMicStarting => '正在啟動麥克風…';

  @override
  String get quickLevelStateLocked => '未解鎖';

  @override
  String get quickLevelPracticing => '練習中';

  @override
  String get quickLevelPassed => '已通過';

  @override
  String get quickLevelStatesExplanation =>
      '從 A0 開始。最近 12 道計分練習中至少答對 10 道，即可通過目前級別並解鎖下一級。達到 C2 只是解鎖，還需同樣答對至少 10 道才能完成 C2。即使系統建議複習較低級別，已通過的級別仍保留。';

  @override
  String get storageTitle => '儲存空間與快取';

  @override
  String get storageMeasured => '此裝置上的資料';

  @override
  String get storageClearable => '可安全清除';

  @override
  String get storageClear => '清除快取';

  @override
  String get storageKeep => '保留在裝置上';

  @override
  String get storageImages => '照片與圖片';

  @override
  String get storageSnapshots => '排行榜與最近一次練習';

  @override
  String get storageTemporaryAudio => '暫存練習音訊';

  @override
  String get storageAiChats => 'AI 聊天與錄音';

  @override
  String get storageDm => '私訊與錄音';

  @override
  String get storagePracticeVideos => '練習影片';

  @override
  String get storagePractice => '已儲存的練習與下載';

  @override
  String get storageOther => '設定與其他本機檔案';

  @override
  String get storageScope => '僅計算應用程式可存取的檔案，不包括安裝檔案和系統管理的語言模型。使用中的檔案可能繼續保留快取。';

  @override
  String get storageClearExplanation =>
      '清除可重新取得的快取檔案？圖片和練習內容可再次下載。你的錄音、對話、已儲存的練習、下載和設定將被保留。';

  @override
  String get storagePrivacy =>
      '我們盡可能將資料儲存在你的裝置上。AI 請求、訊息、上傳和進度同步仍需傳送相應的資料。清除快取不會刪除你的帳號或伺服器上的資料。';

  @override
  String get storageError => '部分儲存空間無法讀取或清除，請重試。';

  @override
  String storageManageAi(String action) {
    return '如需清除，請開啟 AI 聊天選單，選擇「$action」。';
  }

  @override
  String storageManageDm(String action) {
    return '如需移除，請開啟對應對話的選單，選擇「$action」。';
  }

  @override
  String get storageManagePractice => '如需移除已儲存的練習或下載內容，請刪除對應的已儲存項目。';

  @override
  String get aiClearAudioTitle => '僅清除音訊';

  @override
  String get aiClearAudioBody => '刪除你的錄音及 AI 音訊，保留訊息、轉寫和圖片。';

  @override
  String get aiClearAllTitle => '清除全部訊息及音訊';

  @override
  String get aiClearAllBody => '刪除此聊天的訊息、轉寫、錄音和附件。';

  @override
  String get aiKeepSummary => '保留最近一次摘要';

  @override
  String get aiKeepSummaryBody => '保留最近儲存的摘要作為 AI 記憶，可能不包含最新訊息。';

  @override
  String get aiNoSummary => '尚無已儲存的摘要。';

  @override
  String aiClearFreed(String size) {
    return '預計釋放空間：$size';
  }

  @override
  String get aiClearNotice => '這會結束目前的 AI 通話。詞彙及已安排的提醒不會改變。';

  @override
  String get clearAllLabel => '清除全部';

  @override
  String get aiRemindersClearBody => '清除全部提醒，包括已安排的提醒？待執行的提醒將從伺服器取消。';

  @override
  String get aiRemindersRetained => '部分提醒未能移除，仍保留在此。已響鈴的通話無法在此取消。';

  @override
  String get vocabClearBody => '刪除所有已儲存詞彙及其複習進度，包括目前篩選隱藏的詞彙？此操作無法復原。';

  @override
  String get vocabReviewHelpTitle => '為什麼要複習單字？';

  @override
  String get vocabReviewHelpBody => '記憶會隨時間淡化。隔一段時間複習單字，可以幫助你記得更久。這叫作間隔重複。';

  @override
  String get leaderboardRollingFootnote =>
      '統計截至最近一次重新整理，顯示本地時間。離線詞數會在同步後顯示。舊版應用程式未記錄準確時間，因此可能不包含統計時段開始和結束附近的活動。';

  @override
  String get leaderboardPeriodFootnote =>
      '總數相同則排名相同。日期按 UTC 計算。離線練習的單字數將在同步後顯示。';

  @override
  String leaderboardOpenChat(String name) {
    return '要開啟與$name的私聊嗎？';
  }

  @override
  String get chatDeleteReceivedBody => '此訊息只會從這台裝置刪除。對方的副本將保留。';

  @override
  String get adminDeletePractice => '刪除練習';

  @override
  String get adminDeleteDialogue => '刪除長對話';

  @override
  String get adminDeleteContentBody =>
      '要從伺服器為所有人刪除此內容嗎？此操作無法復原。已下載的副本可能仍保留在裝置上。';

  @override
  String get widgetAdd => '加入小工具';

  @override
  String get widgetSuggestionTitle => '隨時查看學習進度';

  @override
  String get widgetSuggestionBody => '在主畫面上查看每日目標和排行榜名次。';

  @override
  String get widgetHowTo => '如何加入小工具';

  @override
  String get widgetNotNow => '暫時不要';

  @override
  String get widgetHideTitle => '隱藏小工具建議？';

  @override
  String get widgetHideBody => '你仍可在設定中查看小工具加入說明。';

  @override
  String get widgetDontShowAgain => '不再顯示';

  @override
  String get widgetSaveFailed => '無法儲存選擇，請重試。';

  @override
  String get widgetSmall => '小型';

  @override
  String get widgetMedium => '中型';

  @override
  String get widgetLarge => '大型';

  @override
  String get widgetExtraLarge => '特大型';

  @override
  String get widgetStepHold => '在主畫面上長按空白處，直到 App 開始晃動。';

  @override
  String get widgetStepEdit =>
      '選擇「編輯」→「加入小工具」。在較早版本的 iOS 或 iPadOS 上，請點一下「+」按鈕。';

  @override
  String get widgetStepSearch => '搜尋 Bantera，選擇每日練習小工具。';

  @override
  String get widgetStepAdd => '左右滑動選擇尺寸，點一下「加入小工具」，然後點一下「完成」。';

  @override
  String get widgetPreviewDescription => '使用範例進度展示的實際小工具預覽。';

  @override
  String get widgetPreviewRetry => '重新載入預覽';

  @override
  String get widgetLocalNote =>
      '請從主畫面加入小工具。返回 Bantera 時，App 會檢查小工具是否已設定，但不會追蹤你的查看頻率。';

  @override
  String leaderboardPeriodScope(int days) {
    return '最近$days天';
  }

  @override
  String get leaderboardNativeLanguage => '母語';

  @override
  String get leaderboardLearningLanguage => '學習語言';

  @override
  String get leaderboardIpCountry => 'IP 國家';

  @override
  String get practiceSpeakCorrectReply => '第 2 部分 · 說出正確回答';

  @override
  String get practiceFirstAnswerHint => '請大聲說出正確的回答。';

  @override
  String get aiClearSavedDialoguesTitle => '清空已儲存的對話？';

  @override
  String get aiClearSavedDialoguesBody => '移除所有書籤？原始訊息和音訊將保留在聊天中。';

  @override
  String get aiUnsaveDialogueBody => '移除此書籤？原始訊息和音訊將保留在聊天中。';

  @override
  String get vocabReviewScheduleTitle => '你的複習安排';

  @override
  String get vocabReviewScheduleBody =>
      '首次複習：儲存後1天。\n之後每次複習的間隔依次為3 → 7 → 14 → 30天，再往後每30天複習一次。';

  @override
  String get vocabReviewDueNote => '「待複習」表示已到安排好的複習時間，並不代表你忘記了這個單字。';

  @override
  String get vocabReviewIllustration => '此圖僅作說明，並非對你記憶的測量。';

  @override
  String get vocabReviewMemory => '記憶';

  @override
  String get vocabReviewTime => '時間';

  @override
  String get vocabReviewWith => '定期複習';

  @override
  String get vocabReviewWithout => '不複習';

  @override
  String get vocabReviewGotIt => '明白了';

  @override
  String get aiClearConfirmKeepSummary =>
      '永久刪除此聊天中的所有訊息、轉寫文字、錄音和附件？最後的摘要將被保留。此操作無法復原。';

  @override
  String get aiClearConfirmRemoveSummary =>
      '永久刪除此聊天中的所有訊息、轉寫文字、錄音、附件以及最後的摘要？此操作無法復原。';

  @override
  String get aiClearConfirmAudioOnly =>
      '刪除此聊天中你的所有錄音和 AI 音訊？訊息、轉寫文字、圖片和摘要將保留。已刪除的音訊無法復原。';

  @override
  String get aiWaitingForReply => '等待 AI 回覆…';

  @override
  String get aiCheckingVocabulary => '正在查看你的詞彙…';

  @override
  String get rolePlayPause => '暫停';

  @override
  String get rolePlayTitle => '角色扮演';

  @override
  String get rolePlayChooseRole => '選擇你的角色';

  @override
  String get rolePlayChooseRoleDescription => '輪流朗讀長台詞。Bantera 會播放對話中另一方的台詞。';

  @override
  String get rolePlayFirstRole => '我先說';

  @override
  String get rolePlaySecondRole => '我後說';

  @override
  String get rolePlaySave => '在此裝置上儲存本次錄音';

  @override
  String get rolePlayHistory => '角色扮演記錄';

  @override
  String get rolePlayEmptyHistory => '這堂課尚無已儲存的錄音。';

  @override
  String get rolePlaySaving => '正在儲存錄音…';

  @override
  String get rolePlaySaveError => '無法儲存錄音。';

  @override
  String get rolePlayReview => '重聽錄音';

  @override
  String get rolePlayDeleteRecording => '刪除此錄音？';

  @override
  String get rolePlayStart => '開始角色扮演';

  @override
  String get rolePlayYourTurn => '輪到你了';

  @override
  String get rolePlayPartnerTurn => '輪到 Bantera 了';

  @override
  String rolePlayProgress(int cue, int total) {
    return '第 $cue 句，共 $total 句';
  }

  @override
  String rolePlayMatch(int percent) {
    return '符合度 $percent%';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return '符合度達到 $percent% 後，會自動進入下一句。';
  }

  @override
  String get rolePlaySkip => '跳過';

  @override
  String get rolePlaySkipped => '已跳過';

  @override
  String get rolePlayListening => '麥克風已開啟，請開始說話';

  @override
  String get rolePlayGettingReady => '正在準備…';

  @override
  String get rolePlayTryAgain => '重試';

  @override
  String get rolePlayRetryLine => '請再說一遍這句台詞。';

  @override
  String get rolePlayCongratulations => '恭喜你！';

  @override
  String get rolePlayComplete => '對話完成';

  @override
  String get rolePlayPlaybackError => '無法播放這句台詞。';

  @override
  String get rolePlayRecognitionError => '無法辨識語音。請檢查麥克風權限後再試。';

  @override
  String get rolePlayReplay => '再練習一次';

  @override
  String get rolePlayFinish => '完成';

  @override
  String get rolePlayHeard => '辨識結果';
}
