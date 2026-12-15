// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => '言語練習を、キューごとに。';

  @override
  String get authContinueWithApple => 'Appleで続行';

  @override
  String get authContinueWithGoogle => 'Googleで続行';

  @override
  String get authAppleUnavailable => 'このデバイスではAppleでサインインを利用できません。';

  @override
  String get authOrSignInEmail => 'またはメールでサインイン';

  @override
  String get authEmail => 'メール';

  @override
  String get authPassword => 'パスワード';

  @override
  String get authSigningIn => 'サインイン中…';

  @override
  String get authSignIn => 'サインイン';

  @override
  String get authSignInWithEmail => 'メールでサインイン';

  @override
  String get validationEnterEmail => 'メールアドレスを入力してください。';

  @override
  String get validationValidEmail => '有効なメールアドレスを入力してください。';

  @override
  String get validationEnterPassword => 'パスワードを入力してください。';

  @override
  String get onboardingTitle => 'プロフィールを設定';

  @override
  String get onboardingSubtitle => 'Banteraの練習とチャットをあなたに合わせます。';

  @override
  String get onboardingNameTitle => '表示名を設定しましょう';

  @override
  String get onboardingNameSubtitle => 'Appleから名前が提供された場合は入力済みです。ここで変更できます。';

  @override
  String get onboardingClearName => '名前をクリア';

  @override
  String get onboardingNativeLanguageTitle => '母語は何ですか？';

  @override
  String get onboardingNativeLanguageSubtitle => '翻訳と言語グループに使います。';

  @override
  String get onboardingLearningLanguageTitle => '学習中の言語は何ですか？';

  @override
  String get onboardingLearningLanguageSubtitle => '練習コンテンツと学習グループに使います。';

  @override
  String get onboardingAvatarTitle => 'プロフィール画像を追加';

  @override
  String get onboardingAvatarSubtitle => '写真を選ぶか、このまま進むとBanteraが生成します。';

  @override
  String get onboardingAvatarGenderTitle => 'プロフィール画像を生成';

  @override
  String get onboardingAvatarGenderBody =>
      'Banteraがプロフィール画像を生成する方法を選んでください。この選択は保存されず、この画像の生成にのみ使われます。';

  @override
  String get onboardingAvatarGenderMale => '男性';

  @override
  String get onboardingAvatarGenderFemale => '女性';

  @override
  String get onboardingChoosePhoto => '写真を選択';

  @override
  String get onboardingChangePhoto => '写真を変更';

  @override
  String get onboardingUseGeneratedAvatar => '生成アバターを使う';

  @override
  String get onboardingUseCurrentPhoto => '現在の写真を使う';

  @override
  String get onboardingChooseLanguage => '言語を選択';

  @override
  String get onboardingBack => '戻る';

  @override
  String get onboardingFinish => '完了';

  @override
  String get onboardingLoadingProfile => 'プロフィールを読み込み中...';

  @override
  String get onboardingSavingProfile => 'プロフィールを保存中...';

  @override
  String get onboardingLoadFailed => '問題が発生しました。もう一度お試しください。';

  @override
  String get onboardingSearchHint => '言語を検索…';

  @override
  String get onboardingRetry => '再試行';

  @override
  String get onboardingNoMatching => '一致する言語がありません。';

  @override
  String get onboardingFailedSave => '保存に失敗しました。';

  @override
  String get settingsTitle => '設定';

  @override
  String get sectionAppearance => '外観';

  @override
  String get sectionAccount => 'アカウント';

  @override
  String get sectionRateAndShare => '評価とシェア';

  @override
  String get sectionLanguage => '表示言語';

  @override
  String get sectionPermissions => '権限';

  @override
  String get sectionNotifications => '通知';

  @override
  String get languageSectionSubtitle => 'アプリの表示言語を選びます。「システムに合わせる」は端末の設定に従います。';

  @override
  String get themeLabel => 'テーマ';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeSystem => 'システム';

  @override
  String get languageEnglish => '英語';

  @override
  String get languageChineseSimplified => '中国語（簡体字）';

  @override
  String get languageKorean => '韓国語';

  @override
  String get languageJapanese => '日本語';

  @override
  String get signedOutLabel => 'サインアウト済み';

  @override
  String get noActiveSession => '有効なBanteraセッションがありません';

  @override
  String signedInWith(String provider) {
    return '$providerでサインイン中';
  }

  @override
  String get editProfile => 'プロフィールを編集';

  @override
  String get more => 'その他';

  @override
  String get appPermissionsTitle => 'アプリの権限';

  @override
  String get appPermissionsSubtitle => 'このデバイスでBanteraが使うアクセスを確認します。';

  @override
  String get permissionsIntro => 'Banteraは録音、発音比較、ネットワーク接続のためにこれらのデバイス設定を使います。';

  @override
  String get permissionsOpenSettings => 'iPhoneの設定を開く';

  @override
  String get permissionsRefresh => '更新';

  @override
  String get permissionMicrophoneTitle => 'マイク';

  @override
  String get permissionMicrophoneDescription => '練習の録音とボイスメッセージに使います。';

  @override
  String get permissionSpeechTitle => '音声認識';

  @override
  String get permissionSpeechDescription => '練習録音とボイスメッセージの書き起こしに使います。';

  @override
  String get permissionMobileDataTitle => 'モバイルデータ通信';

  @override
  String get permissionMobileDataDescription =>
      'このiPhoneがWi-Fiに接続されていないときにBanteraを使います。';

  @override
  String get permissionStatusAllowed => '許可済み';

  @override
  String get permissionStatusLimited => '制限あり';

  @override
  String get permissionStatusNotAllowed => '未許可';

  @override
  String get permissionStatusUnknown => '不明';

  @override
  String get signOut => 'サインアウト';

  @override
  String get signOutDialogTitle => 'サインアウトしますか？';

  @override
  String get signOutDialogBody => '再度利用するにはサインインが必要です。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get closeLabel => '閉じる';

  @override
  String get longerDialogues => '長い会話';

  @override
  String get navDiscover => '会話';

  @override
  String get navCreate => '作成';

  @override
  String get navProfile => 'プロフィール';

  @override
  String get navGoal => '目標';

  @override
  String get chatsTitle => 'チャット';

  @override
  String get chatNoChatsYet => 'まだチャットがありません。';

  @override
  String get chatHideSameNativeSpeakers => '母語が同じ人を非表示';

  @override
  String get chatOnlineSection => 'オンライン';

  @override
  String get chatDirectMessagesSection => 'DM';

  @override
  String chatAudioDuration(String duration) {
    return 'オーディオ $duration';
  }

  @override
  String get chatEnableNotifications => '通知をオンにする';

  @override
  String get chatMuteNotifications => '通知をミュート';

  @override
  String get chatBlockUser => 'ユーザーをブロック';

  @override
  String get chatDeleteDm => 'DMを削除';

  @override
  String get chatCall => '通話';

  @override
  String get chatStartAudioCall => '音声通話';

  @override
  String get chatStartVideoCall => 'ビデオ通話';

  @override
  String get chatAudioCalling => '音声通話を発信中...';

  @override
  String get chatVideoCalling => 'ビデオ通話を発信中...';

  @override
  String get chatAudioIncoming => '音声着信';

  @override
  String get chatVideoIncoming => 'ビデオ着信';

  @override
  String get chatCallConnecting => '接続中...';

  @override
  String get chatCallAccept => '応答';

  @override
  String get chatCallDecline => '拒否';

  @override
  String get chatCallEnd => '終了';

  @override
  String get chatCallMute => 'ミュート';

  @override
  String get chatCallUnmute => 'ミュート解除';

  @override
  String get chatCallSpeaker => 'スピーカー';

  @override
  String get chatCallCamera => 'カメラ';

  @override
  String get chatCallSwitchCamera => '切替';

  @override
  String get chatCallIssueTitle => '通話の問題';

  @override
  String get chatCallMicrophoneDenied => '通話を開始するには、Bantera にマイクへのアクセスが必要です。';

  @override
  String get chatCallMicrophoneSettings =>
      'Bantera のマイクアクセスがオフです。設定で通話用に有効にしてください。';

  @override
  String get chatCallCameraDenied => 'ビデオ通話を開始するには、Bantera にカメラへのアクセスが必要です。';

  @override
  String get chatCallCameraSettings =>
      'Bantera のカメラアクセスがオフです。設定でビデオ通話用に有効にしてください。';

  @override
  String get chatCallBusy => 'このユーザーは別の通話中です。';

  @override
  String get chatCallUnavailable => 'このユーザーは現在通話できません。';

  @override
  String get chatCallNetworkRestricted =>
      'このネットワークでは通話を接続できません。Wi-Fi または別のネットワークを試してください。';

  @override
  String get chatCallFailed => '通話を開始できませんでした。もう一度お試しください。';

  @override
  String get chatGroupReady => 'このグループは音声メッセージを送信できます。';

  @override
  String get chatHoldToStartDm => '長押しして録音し、DMを始めます。';

  @override
  String get chatNoGroupAudio => 'グループ音声はまだありません。';

  @override
  String get chatNoDmAudio => 'このDMにはまだ音声がありません。';

  @override
  String get chatSendingAudio => '音声を送信中...';

  @override
  String get chatRecordingReleaseToSend => '録音中...離すと送信';

  @override
  String get chatHoldToRecordAudio => '長押しして音声を録音';

  @override
  String get chatTapOrHoldToRecordAudio => 'タップまたは長押しで録音';

  @override
  String get chatTapToSendAudio => 'タップして送信';

  @override
  String get chatRecordingStatus => '録音中...';

  @override
  String get chatGroupLabel => 'グループ';

  @override
  String get chatNotificationsEnabledForDm => 'このDMの通知をオンにしました。';

  @override
  String get chatNotificationsMutedForDm => 'このDMの通知をミュートしました。';

  @override
  String chatBlockUserTitle(String user) {
    return '$userをブロックしますか？';
  }

  @override
  String get chatBlockUserBody => 'ブロックを解除するまで、DM送信や共有グループメッセージで互いに表示されなくなります。';

  @override
  String chatBlockUserSuccess(String user) {
    return '$userをブロックしました。';
  }

  @override
  String get chatBlockUserFailed => 'このユーザーをブロックできませんでした。もう一度お試しください。';

  @override
  String get chatDeleteMessage => 'メッセージを削除';

  @override
  String get chatDeleteMessageTitle => 'このメッセージを削除しますか？';

  @override
  String get chatDeleteMessageBody => 'このメッセージは会話の全員に対して削除されます。元に戻すことはできません。';

  @override
  String get chatDeleteMessageSuccess => 'メッセージを削除しました';

  @override
  String get chatDeleteMessageFailed => 'メッセージを削除できませんでした。もう一度お試しください。';

  @override
  String get chatDeleteDmTitle => 'このDMを削除しますか？';

  @override
  String get chatDeleteDmBody => 'これはリストから削除するだけです。新しいメッセージで後から戻ることがあります。';

  @override
  String get chatMicrophoneRequiredTitle => 'マイクが必要です';

  @override
  String get chatMicrophoneRequiredSettings =>
      'チャット音声を録音するにはBanteraにマイクアクセスが必要です。設定で有効にしてください。';

  @override
  String get chatMicrophoneRequiredBody => 'チャット音声を録音するにはBanteraにマイクアクセスが必要です。';

  @override
  String get chatGroupNotReady => 'このグループはまだ準備できていません。';

  @override
  String get chatMessageAction => 'メッセージ';

  @override
  String get chatRetranscribe => '再文字起こし';

  @override
  String get chatTranscribe => '文字起こし';

  @override
  String get chatTranscribingOnDevice => 'このiPhoneで文字起こし中...';

  @override
  String get chatTranscriptionFailed => '文字起こしに失敗しました。もう一度お試しください。';

  @override
  String get chatTranslate => '翻訳';

  @override
  String get chatRetranslate => '再翻訳';

  @override
  String get chatTranslating => 'このiPhoneで翻訳中...';

  @override
  String get chatTranslationFailed => '翻訳に失敗しました。もう一度お試しください。';

  @override
  String get chatGroupSettingsTitle => 'グループ設定';

  @override
  String get chatNotifications => '通知';

  @override
  String get chatBlockedUsersMenu => 'ブロック中のユーザー';

  @override
  String get chatBlockedUsersTitle => 'ブロック中のユーザー';

  @override
  String get chatBlockedPeople => 'ブロックした人';

  @override
  String get chatNoBlockedUsers => 'ブロック中のユーザーはいません。';

  @override
  String get chatNoBlockedPeople => 'ブロックした人はいません。';

  @override
  String get chatUnblock => 'ブロック解除';

  @override
  String chatUnblockUserTitle(String user) {
    return '$userのブロックを解除しますか？';
  }

  @override
  String get chatUnblockUserBody => 'DMや共有グループメッセージで再び互いに表示されることがあります。';

  @override
  String get chatUnblockFailed => 'このユーザーのブロックを解除できませんでした。もう一度お試しください。';

  @override
  String get chatNotificationsTitle => 'チャット通知';

  @override
  String get chatNotificationsSubtitle => 'アカウント共通の切り替えをすべてのデバイスで使います。';

  @override
  String get chatDisableAllNotificationsTitle => 'チャット通知をミュートしますか？';

  @override
  String get chatDisableAllNotificationsBody =>
      'すべての端末でチャット通知、着信、AIリマインダーが無効になります。このメニューまたは設定から再び有効にできます。';

  @override
  String get chatNotificationsDisabledTitle => '通知が無効です';

  @override
  String get chatNotificationsDisabledSettings =>
      'Banteraのチャット通知を受け取るには、設定で通知を有効にしてください。';

  @override
  String get chatNotificationsDisabledBody => 'チャット通知を有効にするには通知の許可が必要です。';

  @override
  String get chatNotificationUpdateFailed => 'チャット通知を更新できませんでした。もう一度お試しください。';

  @override
  String get savedTitle => '保存済みメディア';

  @override
  String get generateWithAiTitle => 'AIで生成';

  @override
  String get practiceWithVideo => '動画で練習';

  @override
  String get practiceLocalVideoTitle => 'ローカル動画の練習';

  @override
  String get uploadVideoTitle => '動画をアップロード';

  @override
  String get lessonDetailsTitle => 'レッスン詳細';

  @override
  String get accountMoreTitle => 'その他';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountSubtitle => 'アカウントとサーバーデータを完全に削除';

  @override
  String get confirmDeletionTitle => '削除の確認';

  @override
  String get deleteAccountImmediateBody =>
      'アカウントはすぐに削除されます。Banteraを再度使うには新しいアカウントが必要です。';

  @override
  String get deleteAccountConfirm => 'アカウントを削除';

  @override
  String get couldNotDeleteAccount => 'アカウントを削除できませんでした。もう一度お試しください。';

  @override
  String get deleteAccountQuestionTitle => 'アカウントを削除しますか？';

  @override
  String get deleteAccountQuestionBody =>
      'お客様の個人情報とデータはすべて、当社のサーバーから永久に削除され、復元することはできません。';

  @override
  String get typeDeleteLabel => '続行するには「DELETE」と入力';

  @override
  String get continueLabel => '続行';

  @override
  String get confirmLabel => '確認';

  @override
  String get deleteLabel => '削除';

  @override
  String get removeFromListLabel => 'リストから削除';

  @override
  String get startLabel => '開始';

  @override
  String get doneLabel => '完了';

  @override
  String get discoverSearchHint => 'タイトルまたは書き起こしを検索…';

  @override
  String get discoverNoMoreResults => 'これ以上結果はありません';

  @override
  String get discoverSetLearningLanguagePrompt => '学習言語を設定するとここにコンテンツが表示されます';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return '$language の公開コンテンツはまだありません';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return '$language の「$level」レベルの公開コンテンツはまだありません';
  }

  @override
  String get discoverSetLanguageToDiscover => '学習言語を設定してコンテンツを見つけましょう';

  @override
  String get mediaStartPractice => '練習を開始';

  @override
  String get mediaTranscript => '書き起こし';

  @override
  String mediaTranscriptLineCount(int count) {
    return '（$count 行）';
  }

  @override
  String get mediaShow => '表示';

  @override
  String get mediaHide => '非表示';

  @override
  String get mediaNoTranscriptAvailable => '書き起こしはありません。';

  @override
  String get lessonSaveTooltip => '保存';

  @override
  String get lessonUnsaveTooltip => '保存解除';

  @override
  String get mediaKindAudio => '音声';

  @override
  String get mediaKindVideo => '動画';

  @override
  String get practiceNoCues => 'キューがありません';

  @override
  String get practiceTranslating => '翻訳中…';

  @override
  String get practiceShowTranscript => '書き起こしを表示';

  @override
  String get practiceShowBoth => '両方を表示';

  @override
  String get practiceShowTranslationWithTranscript => '書き起こしと翻訳を同時に表示';

  @override
  String get practiceSeparateTranslationHint => 'オフのときは、もう一度タップすると翻訳が表示されます。';

  @override
  String get practiceTranslate => '翻訳';

  @override
  String get practiceHideText => 'テキストを隠す';

  @override
  String get practiceTextLabel => 'テキスト';

  @override
  String get practiceStop => '停止';

  @override
  String get practicePlayAll => 'すべて再生';

  @override
  String get practiceCompare => '比較';

  @override
  String get practiceRecord => '録音';

  @override
  String get practiceStopRecording => '停止';

  @override
  String get practiceRecords => '記録';

  @override
  String get practiceRecordsLocalOnlyFooter => '試行はこのデバイスにのみ保存され、アップロードされません。';

  @override
  String get practiceRecordsEmpty => 'この文にはまだ保存された試行がありません。';

  @override
  String get practiceRecordingProcessError => '録音の処理中に問題が発生しました。';

  @override
  String get practiceStartOver => '最初から';

  @override
  String get practiceTranscriptHidden => '書き起こしを非表示';

  @override
  String get practiceListenCarefully => 'よく聞いてください…';

  @override
  String get practiceTranslationUnavailableForCue => 'このキューは今は翻訳できません。';

  @override
  String get practiceChooseTranslationLanguageTitle => '翻訳言語を選択';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Banteraはリスニング練習をこの言語に翻訳し、プロフィールに保存して次回以降も使います。';

  @override
  String get practiceChangeTranslationLanguageTitle => '翻訳言語を変更';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Banteraが翻訳する言語を選んでください。新しい選択はプロフィールに保存されます。';

  @override
  String get practiceConfirmTranslationLanguageTitle => '翻訳言語の確認';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'この言語がプロフィールに保存され、今後のリスニング練習の既定の翻訳言語になります。';

  @override
  String get practiceCouldNotSaveTranslationLanguage => '翻訳言語を保存できませんでした。';

  @override
  String get practiceNoTranslationLanguagesFound => 'この書き起こしに使える翻訳言語が見つかりません。';

  @override
  String get practicePlayAllTitle => 'シャドーイング';

  @override
  String get practicePlayAllDescription => 'キュー間に一時停止（シャドーイング）：';

  @override
  String get practicePlayAllPauseZeroSeconds => '0秒';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1秒';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1キュー + 1秒';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1キュー + 2秒';

  @override
  String get practicePlayAllTimesPerCueTitle => '各キューの再生回数';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => '言語を検索';

  @override
  String get practiceTranslationInstalled => 'インストール済み';

  @override
  String get practiceTranslationDownload => 'ダウンロード';

  @override
  String get practiceStartOverTitle => '最初からやり直しますか？';

  @override
  String get practiceStartOverBody => '最初のキューに戻りますか？';

  @override
  String get practiceNextFromLastTitle => '最初のキューに移動しますか？';

  @override
  String get practiceNextFromLastBody => '最後のキューです。最初のキューに戻りますか？';

  @override
  String get practiceGoToFirstCue => '最初のキューへ';

  @override
  String get practiceVideoOpenError => '選択した動画を開けませんでした。';

  @override
  String get practiceAudioLoading => '音声を読み込み中…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return '音声を読み込み中 $percent%';
  }

  @override
  String get practiceAudioError => '音声を読み込めませんでした。もう一度お試しください。';

  @override
  String get compareRecordYourVersion => '自分のバージョンを録音';

  @override
  String compareTranscriptionLanguage(String locale) {
    return '書き起こし言語: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'iPhoneの設定を開く';

  @override
  String get comparePauseAttempt => '試行を一時停止';

  @override
  String get comparePlayAttempt => '試行を再生';

  @override
  String get compareYourTranscribedAttempt => '書き起こされた試行';

  @override
  String get compareHighlightHint => 'Banteraが異なると認識した語は強調表示されます。';

  @override
  String get compareUncertainHint => '点線の語は認識されましたが確信は低めです。発音を確認しましょう。';

  @override
  String get compareTryAgain => 'やり直す';

  @override
  String get compareDone => '完了';

  @override
  String get compareStatusTranscribing => 'iPhoneで試行を書き起こし中…';

  @override
  String get compareStatusRecording => '録音中…もう一度タップで停止します。';

  @override
  String get compareStatusSavedAttempt => 'このキューに保存した試行を表示中です。再生するか、もう一度試せます。';

  @override
  String get compareStatusReplayOrRetry => 'この試行を再生するか、キューをやり直せます。';

  @override
  String get compareStatusTapToRecord => 'タップしてこのキューの自分のバージョンを録音します。';

  @override
  String get compareCouldNotStartRecording => '今は録音を開始できません。';

  @override
  String get compareCouldNotAccessRecording => '録音された音声にアクセスできません。';

  @override
  String get compareNoTranscriptGenerated =>
      'この試行の書き起こしを生成できませんでした。マイクに近づいてやり直してください。';

  @override
  String get compareRecentAttempts => '最近の試行';

  @override
  String get compareAttemptsFooterNote =>
      'Banteraは同じキューでの進捗を確認できるよう、このiPhoneに試行を保存します。';

  @override
  String compareMatchedCount(int count) {
    return '一致 $count';
  }

  @override
  String compareDifferentCount(int count) {
    return '相違 $count';
  }

  @override
  String compareMissingCount(int count) {
    return '欠落 $count';
  }

  @override
  String compareUncertainCount(int count) {
    return '不明瞭 $count';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Banteraのマイクがオフです。iPhoneの設定 > Bantera > マイクでオンにしてください。';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'このiPhoneがBanteraのマイクを制限しています。スクリーンタイムや管理設定を確認してください。';

  @override
  String get compareMicrophoneDeniedDefault =>
      '自分のバージョンを録音するにはマイクの許可が必要です。以前に拒否した場合は、iPhoneの設定 > Bantera > マイクでオンにしてください。';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Banteraの音声認識がオフです。iPhoneの設定 > Bantera > 音声認識でオンにしてください。';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'このiPhoneがBanteraの音声認識を制限しています。スクリーンタイムや管理設定を確認してください。';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'このiPhoneでは現在、音声認識を利用できません。';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'このiPhoneでは、この練習言語の音声認識を利用できません。';

  @override
  String get comparePlayAttemptTooltip => '試行を再生';

  @override
  String get comparePauseAttemptTooltip => '試行を一時停止';

  @override
  String get createWhatToday => '今日は何をしますか？';

  @override
  String get createPracticeVideo => '動画で練習';

  @override
  String get createYourMedia => '自分のメディア';

  @override
  String get createTryAgain => '再試行';

  @override
  String get createUploadedVideosEmptyHint =>
      'アップロードした動画がここに表示され、いつでも開いてキューごとに練習できます。';

  @override
  String get createUploadingTips => 'アップロードのヒント';

  @override
  String get createUploadingTipsBody =>
      'エンゲージメントのため音声は3分以内がおすすめです。字幕は自動で生成されます！';

  @override
  String get createOnThisIphone => 'このiPhone上の動画';

  @override
  String get createLocalVideosEmptyHint =>
      'ローカルで練習した動画はこのiPhoneに保存され、後から再び開けます（再書き起こし不要）。';

  @override
  String get createOnDeviceBadge => '端末内';

  @override
  String get createSignInToLoadVideos => 'アップロードした動画を読み込むには再度サインインしてください。';

  @override
  String createVideoMetaCues(int count) {
    return 'キュー $count件';
  }

  @override
  String get createPublicBadge => '公開';

  @override
  String get createPrivateBadge => '非公開';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => '保存した動画を削除しますか？';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'BanteraはこのiPhoneから「$title」を削除し、保存した書き起こしキューも削除します。';
  }

  @override
  String get createDeleteMediaTitle => 'メディアを削除しますか？';

  @override
  String createDeleteMediaBody(String title) {
    return '「$title」と書き起こしが完全に削除されます。元に戻せません。';
  }

  @override
  String get removeFromListTitle => 'リストから削除しますか？';

  @override
  String get removeFromListBody => 'この項目はリストから削除され、元に戻せません。';

  @override
  String get editProfileChangeImage => 'プロフィール写真を変更';

  @override
  String get editProfileUploading => 'アップロード中…';

  @override
  String get editProfileNameLabel => '名前';

  @override
  String get editProfileNameHint => 'Banteraにどのように表示しますか？';

  @override
  String get editProfileSaveNameButton => '名前を保存';

  @override
  String get editProfileSaving => '保存中…';

  @override
  String get editProfileLanguagesSection => '言語';

  @override
  String get editProfileMyNativeLanguage => '母語';

  @override
  String get editProfileMyNativeLanguageSubtitle => '母語または第一言語';

  @override
  String get editProfileLearningLanguage => '学習言語';

  @override
  String get editProfileLearningLanguageSubtitle => '練習したい言語';

  @override
  String get editProfileImageUpdated => 'プロフィール写真を更新しました。';

  @override
  String get editProfileNameUpdated => '名前を更新しました。';

  @override
  String get editProfileEnterName => '名前を入力してください。';

  @override
  String get editProfileNameMaxLength => '80文字以内にしてください。';

  @override
  String get editProfileCouldNotLoadLanguages => '言語リストを読み込めませんでした。';

  @override
  String get languagePickerNone => 'なし';

  @override
  String get languagePickerClearSelection => '選択をクリア';

  @override
  String get languagePickerNoMatchingLanguages => '該当する言語がありません。';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages言語・$accentsアクセント';
  }

  @override
  String get editProfileNativeLanguageCleared => '母語をクリアしました。';

  @override
  String get editProfileLearningLanguageCleared => '学習言語をクリアしました。';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return '母語を$languageに設定しました。';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return '学習言語を$languageに設定しました。';
  }

  @override
  String get profileLanguageSettings => '言語設定';

  @override
  String get profileLearningLabel => '学習';

  @override
  String get profileNotSet => '未設定';

  @override
  String get uploadedDetailYourAudio => 'あなたの音声';

  @override
  String get uploadedDetailYourVideo => 'あなたの動画';

  @override
  String get uploadedDetailDeleteAudioTitle => '音声を削除しますか？';

  @override
  String get uploadedDetailDeleteAudioBody => '音声と書き起こしが永久に削除されます。元に戻せません。';

  @override
  String get uploadedDetailDeleteVideoTitle => '動画を削除しますか？';

  @override
  String get uploadedDetailDeleteVideoBody => '動画と書き起こしが永久に削除されます。元に戻せません。';

  @override
  String get uploadedDetailAiGenerated => 'AI生成';

  @override
  String get uploadedDetailFileSize => 'ファイルサイズ';

  @override
  String get uploadedDetailResolution => '解像度';

  @override
  String get uploadedDetailResolutionUnknown => '不明';

  @override
  String get uploadedDetailTranscribing => '書き起こし中…';

  @override
  String get uploadedDetailNoTranscriptCuesYet => '書き起こしのキューはまだありません。';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'アップロードした練習クリップ。書き起こしキューは$count件。';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      '書き起こしに失敗しました。推定キューを使用します。';

  @override
  String get uploadedDetailTranscriptionNoCues => '書き起こし結果にキューがありません。';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'あなたのアップロード';

  @override
  String get aiGenLeaveTitle => 'このページを離れますか？';

  @override
  String get aiGenLeaveBody => '音声を生成中です。今離れると処理がキャンセルされます。';

  @override
  String get aiGenStay => '留まる';

  @override
  String get aiGenLeave => '離れる';

  @override
  String get aiGenLoadingTitle => '音声を作成しています…';

  @override
  String get aiGenLoadingSubtitle => '最大で1分ほどかかることがあります。';

  @override
  String get aiGenStepPreparingSpeechModel => '端末内音声モデルを準備中';

  @override
  String get aiGenStepWritingDialogue => '台本を作成中';

  @override
  String get aiGenStepGeneratingAudio => '音声を生成中';

  @override
  String get aiGenStepAligningAudio => '音声を調整中';

  @override
  String get aiGenStepTranscribing => '書き起こし中';

  @override
  String get aiGenStepCorrectingTranscript => '書き起こしを校正';

  @override
  String get aiGenLanguageSection => '言語';

  @override
  String get aiGenSetLearningLanguagePrompt => '生成を使うには学習言語を設定してください';

  @override
  String get aiGenLoadingLanguage => '言語を読み込み中…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return '「$language」は生成に対応していません。';
  }

  @override
  String get aiGenScenarioSection => 'シナリオ';

  @override
  String get aiGenScenarioOptionalHint => '任意 — 選ばない場合はランダムなシナリオになります。';

  @override
  String get aiGenCustomScenarioHint => 'シナリオを説明…';

  @override
  String get aiGenDurationSection => '長さ';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get aiGenGenerateButton => '生成';

  @override
  String get aiGenOwnershipNotice =>
      'ここで生成した音声は Bantera のコミュニティコンテンツとなり、すべての学習者向けの練習素材として公開共有されます。';

  @override
  String get aiGenOwnershipCheckbox => 'この音声を Bantera コミュニティコンテンツとして共有する';

  @override
  String get aiGenOwnershipConfirmTitle => 'コミュニティコンテンツとして共有しますか？';

  @override
  String get aiGenOwnershipConfirmCancel => 'キャンセル';

  @override
  String get aiGenOwnershipConfirmGenerate => '生成';

  @override
  String get aiGenFooterNotice =>
      'AIが2人の会話を書き起こし、音声に合成します。結果は公開の練習用音声として保存されます。';

  @override
  String get aiScenarioCoffeeShop => 'コーヒーショップ';

  @override
  String get aiScenarioLatestNews => '最新ニュース';

  @override
  String get aiScenarioAirportReunion => '空港の再会';

  @override
  String get aiScenarioGroceryStore => 'スーパー';

  @override
  String get aiScenarioDoctorVisit => '診察';

  @override
  String get aiScenarioJobInterview => '就職面接';

  @override
  String get aiScenarioNewNeighbour => '新しいご近所さん';

  @override
  String get aiScenarioTechSupport => 'テックサポート';

  @override
  String get aiScenarioBirthdaySurprise => '誕生日サプライズ';

  @override
  String get aiScenarioGymTips => 'ジムのアドバイス';

  @override
  String get aiScenarioWeatherSmalltalk => '天気の雑談';

  @override
  String get aiScenarioRestaurantOrder => 'レストランで注文';

  @override
  String get aiScenarioBookRecommendation => '本のおすすめ';

  @override
  String get aiScenarioBusDelay => 'バスの遅延';

  @override
  String get aiScenarioMovieDebate => '映画の議論';

  @override
  String get aiScenarioCustom => 'カスタム…';

  @override
  String get errorNetworkUnreachable => 'Bantera に接続できません。インターネット接続を確認してください。';

  @override
  String get errorNetworkCellularBlocked =>
      'Bantera のモバイルデータ通信がオフです。「設定」で Bantera を開き「モバイルデータ通信」をオンにするか、Wi-Fi に接続してください。';

  @override
  String get errorTlsConnection => '安全な接続を確立できませんでした。';

  @override
  String get settingsRateAppPrompt =>
      'Bantera を気に入っていただけましたか？App Store でご評価いただけると、大変励みになります。';

  @override
  String get settingsRateAppButton => 'App Store で評価する';

  @override
  String get settingsSharePrompt => '語学学習中の友人はいますか？Bantera をシェアしてみましょう。';

  @override
  String get settingsShareButton => 'Bantera をシェア';

  @override
  String get settingsContactButton => 'お問い合わせ';

  @override
  String get localVideoDescription =>
      '写真から動画を選択し、言語を選んだ後、iPhone がバックグラウンドで文字起こしをして、キューごとの練習が始まります。';

  @override
  String get localVideoStep1Title => '1. 動画を選択';

  @override
  String get localVideoChooseFromPhotos => '写真から選択';

  @override
  String get localVideoChooseDifferent => '別の動画を選択';

  @override
  String get localVideoSelectedFileLabel => '選択したファイル';

  @override
  String get localVideoSizeLabel => 'サイズ';

  @override
  String get localVideoDurationLabel => '再生時間';

  @override
  String get localVideoStep2Title => '2. 文字起こし言語';

  @override
  String get localVideoChooseLanguagePlaceholder => '音声言語を選択';

  @override
  String get localVideoLanguageHint =>
      'Bantera は最後に選択した言語を記憶し、練習開始時はデフォルトで文字起こしを非表示にします。';

  @override
  String get localVideoStep3Title => '3. 練習';

  @override
  String get localVideoPreparing => '準備中...';

  @override
  String get localVideoPracticeHint =>
      'Bantera はまずデバイスで文字起こしを行い、アップロードなしでキューごとのリスニングページを開きます。';

  @override
  String get localVideoStatusLongVideo =>
      '動画が長いため、Bantera が文字起こしと準備に時間がかかる場合があります。';

  @override
  String get localVideoStatusTranscribing => 'デバイスで文字起こしし、練習キューを準備しています...';

  @override
  String get localVideoStatusSaving => '動画をデバイスの練習ライブラリに保存しています...';

  @override
  String get localVideoStatusExtracting => '音声を抽出中';

  @override
  String localVideoStepRemaining(String time) {
    return 'このステップは残り約 $time';
  }

  @override
  String get localVideoPickerTitle => '音声言語を選択';

  @override
  String get savedCuesTitle => '保存したキュー';

  @override
  String get savedCuesEmpty => 'まだ保存したキューはありません。練習中にブックマークアイコンをタップして保存できます。';

  @override
  String get savedCuesDeleteTooltip => '保存したキューを削除';

  @override
  String get savedCuesDeleteConfirmTitle => 'このキューを削除しますか？';

  @override
  String get savedCuesDeleteConfirmBody => 'このキューが保存リストから削除されます。';

  @override
  String get savedCuesDeleteAllTooltip => '保存したキューをすべて削除';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'すべての保存したキューを削除しますか？';

  @override
  String get savedCuesDeleteAllConfirmBody => '保存したキューがすべて完全に削除されます。';

  @override
  String get updateAlertTitle => 'アップデートがあります';

  @override
  String get updateAlertMessage =>
      'Bantera の新しいバージョンが利用可能です。今すぐアップデートして最新の機能と改善をお楽しみください。';

  @override
  String get updateCurrentVersionLabel => '現在のバージョン';

  @override
  String get updateAppStoreVersionLabel => 'App Store のバージョン';

  @override
  String get updateAlertUpdate => 'アップデート';

  @override
  String get updateAlertLater => '後で';

  @override
  String get checkForUpdateButton => 'アップデートを確認';

  @override
  String get upToDateAlertTitle => '最新版です';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version は最新バージョンです。';
  }

  @override
  String get sectionSupport => 'サポート';

  @override
  String get permissionActionAllow => '許可';

  @override
  String get audioLevelBeginner => '初級';

  @override
  String get audioLevelIntermediate => '中級';

  @override
  String get audioLevelAdvanced => '上級';

  @override
  String get audioLevelAll => 'すべてのレベル';

  @override
  String get audioLevelSelect => 'レベルを選択';

  @override
  String get audioLevelSection => 'レベル';

  @override
  String get audioLevelRequired => '音声を生成する前にレベルを選択してください。';

  @override
  String get wordActivityTitle => '私の成果';

  @override
  String get wordActivityToday => '今日';

  @override
  String get wordActivityThisWeek => '今週';

  @override
  String get wordActivityTotal => '累計';

  @override
  String get wordActivityListened => '聞いた単語';

  @override
  String get wordActivitySpoken => '話した単語';

  @override
  String get wordActivityHint => '文字起こしに基づく推定値です。繰り返し再生も加算されます。';

  @override
  String get dailyGoalTitle => '毎日の目標';

  @override
  String get dailyGoalSet => '毎日の目標を設定';

  @override
  String get dailyGoalEdit => '目標を編集';

  @override
  String get dailyGoalChoose => '毎日の目標を選ぶ';

  @override
  String dailyGoalPreset(String minutes) {
    return '1日 $minutes 分';
  }

  @override
  String get dailyGoalHourPreset => '1時間 / 日';

  @override
  String get dailyGoalCustom => 'カスタム';

  @override
  String get dailyGoalListeningTarget => '1日に聞く単語数';

  @override
  String get dailyGoalSpeakingTarget => '1日に話す単語数';

  @override
  String dailyGoalEstimate(String minutes) {
    return '約 $minutes 分';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return '合計約 $minutes 分';
  }

  @override
  String get dailyGoalTimeHint =>
      '毎分聞く単語120語、話す単語60語で計算。休憩や話す速さにより時間が増えます。目標はアカウント別にこの端末に保存されます。';

  @override
  String get dailyGoalValidation => '0から100,000までの整数を入力してください。0は目標なしです。';

  @override
  String get dailyGoalRemove => '目標を削除';

  @override
  String get dailyGoalRemoveConfirmation =>
      '毎日の目標とリマインダーを削除しますか？単語数の記録は保持されます。';

  @override
  String get dailyGoalReached => '今日の目標を達成';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target 語';
  }

  @override
  String get dailyGoalSaveFailed => '目標を保存できませんでした。再試行してください。';

  @override
  String get wordActivityShare => '共有';

  @override
  String get wordActivityPreview => 'プレビュー';

  @override
  String wordActivityShareHeading(String language) {
    return '声に出そう。\n自分の言葉で。';
  }

  @override
  String get wordActivitySavePhotos => '写真に保存';

  @override
  String get wordActivitySaved => '写真に保存しました';

  @override
  String get wordActivitySaveFailed => '画像を保存できませんでした。再試行してください。';

  @override
  String get wordActivityShareFailed => '画像を共有できませんでした。再試行してください。';

  @override
  String get wordActivityPhotoPermission => '設定でBanteraの写真追加を許可して再試行してください。';

  @override
  String get wordActivityScanToJoin => 'スキャンして一緒に練習';

  @override
  String get dailyGoalNoRequirement => '目標なし';

  @override
  String wordActivityLearningLanguage(String language) {
    return '学習中: $language';
  }

  @override
  String get wordActivityLegacyLabel => '過去のアクティビティ（言語不明）';

  @override
  String get saveLabel => '保存';

  @override
  String get wordActivityShareToNativeGroup => '母語グループに共有';

  @override
  String get wordActivitySentToGroup => 'グループに共有しました';

  @override
  String get dailyGoalNotificationLabel => '毎日の目標リマインダー';

  @override
  String get dailyGoalNotificationHint => '毎日の目標が未達成の場合に通知します。自分のタイムゾーンを使用します。';

  @override
  String get dailyGoalReminderTitle => '今日はもう少し練習しましょう';

  @override
  String get dailyGoalReminderBody => '今日の目標はまだ達成していません。聞く練習と話す練習を続けましょう。';

  @override
  String get dailyGoalNotificationTime => '通知時刻';

  @override
  String get dailyGoalRepeatLabel => '繰り返し';

  @override
  String get dailyGoalRepeatNever => 'なし';

  @override
  String get dailyGoalRepeatEveryDay => '毎日';

  @override
  String get dailyGoalRepeatWeekdays => '平日';

  @override
  String get dailyGoalRepeatWeekends => '週末';

  @override
  String get dailyGoalRepeatOnceHint => '次の設定時刻に一度だけ通知し、繰り返しません。';

  @override
  String get discoverAllAccents => 'すべてのアクセント';

  @override
  String get wordActivityShareToday => '今日の練習';

  @override
  String get wordActivityShareSpokenToday => '今日、声に出した言葉';

  @override
  String wordActivityShareWordUnit(int count) {
    return '語';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '聞いた言葉は $countString 語';
  }

  @override
  String get wordActivityShareEncouragement => 'ひと言ずつ、積み重ねよう。';

  @override
  String get wordActivityShareInvitation => '一緒に練習。声に出そう。';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': '今日は $progress 語聞きました',
      'week': '今週は $progress 語聞きました',
      'other': 'これまでに $progress 語聞きました',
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
      'today': '今日は $progress 語話しました',
      'week': '今週は $progress 語話しました',
      'other': 'これまでに $progress 語話しました',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => 'リスニング';

  @override
  String get wordActivitySpeaking => 'スピーキング';

  @override
  String get wordActivityTrend => '練習の推移';

  @override
  String get wordActivitySevenDays => '7日間';

  @override
  String get wordActivityThirtyDays => '30日間';

  @override
  String get wordActivityWords => '語数';

  @override
  String get wordActivityTrendEmpty => 'この期間の練習記録はまだありません。';

  @override
  String get wordActivityAllTime => '全期間';

  @override
  String get profileLibraryTitle => '練習ライブラリ';

  @override
  String get practiceHistoryTitle => '練習履歴';

  @override
  String get practiceHistorySubtitle => '進捗を確認して、続きから練習';

  @override
  String get profileSavedMediaSubtitle => '保存した音声と動画';

  @override
  String get profileSavedCuesSubtitle => '練習したいフレーズを復習';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$total 個中 $completed 個の字幕を聞きました';
  }

  @override
  String get practiceHistoryEmpty => '次の練習から記録しましょう';

  @override
  String get practiceHistoryDeviceNote => 'レッスンを練習すると進捗が表示されます。履歴はこの端末に保存されます。';

  @override
  String get practiceHistoryRemoveBody =>
      'このレッスンを履歴から削除し、進捗と再開位置をリセットしますか？保存したメディア、字幕、単語数の合計は残ります。';

  @override
  String get practiceHistoryUnavailable => 'このメディアは端末にありません。履歴から削除できます。';

  @override
  String get aiSavedDialogues => '保存した会話';

  @override
  String get aiSaveDialogue => '会話を保存';

  @override
  String get aiSaveDialogueConfirmTitle => 'この会話を保存しますか？';

  @override
  String get aiSaveDialogueConfirmBody => '「保存した会話」からこのメッセージに戻れます。';

  @override
  String get aiUnsaveDialogue => '会話の保存を解除';

  @override
  String get aiSavedDialoguesEmpty => '保存した会話はまだありません';

  @override
  String get aiDialogueYou => 'あなた';

  @override
  String get aiClearHistory => 'チャットを削除';

  @override
  String get aiClearHistoryBody =>
      'この端末のAIメッセージ、音声、会話の記憶を削除しますか？通話も終了します。学習資料、プロフィール、折り返し予約は残ります。';

  @override
  String get aiLocalHistory =>
      '受信済みのAIチャット履歴はこの端末に保存されます。返信に必要な文脈はAIに送信されます。リマインダーの予定と内容はサーバーに保存され、音声は受信またはキャンセルまで、最長7日間一時保存されます。';

  @override
  String get aiSayingGoodbye => 'お別れの挨拶中';

  @override
  String get aiSend => '送信';

  @override
  String get aiPlayAudio => '音声を再生';

  @override
  String get aiWelcome => 'あなたの語学練習パートナー。ボイスメッセージを送るか、9分間の音声通話を始めましょう。';

  @override
  String get aiChatSubtitle => 'ボイスメッセージと音声通話';

  @override
  String get aiRecordVoiceMessage => 'ボイスメッセージを録音';

  @override
  String get aiPrivacyNotice => 'プライバシーに関するお知らせ';

  @override
  String get aiUsageTitle => '使い方';

  @override
  String get aiUsageBody =>
      '音声ボタンを長押しし、離すと送信できます。マイクをタップして録音することもできます。3分で自動送信されます。Bantera AIと、学習中の言語とアクセントで会話や聞き取りを練習しましょう。\n\n電話アイコンから9分間の音声通話を始められます。AIが先に挨拶します。必要なときはメッセージの翻訳ボタンをタップしてください。\n\n「10分後に電話して、英語の練習を思い出させて」のように、時刻と用件を伝えてください。時刻だけの場合、AIは予約する前に何を知らせるか尋ねます。\n\niPhoneの着信通知を有効にし、インターネット接続を維持してください。着信に応答すると用件を聞けます。着信が遅れる場合があります。\n\n「10分後に練習するようリマインドして」と頼むと音声メッセージが届きます。通話を希望する場合のみ「電話して」と伝えてください。時刻は現在のタイムゾーンで表示され、履歴は7日間残ります。\n\n受信済みのAIチャット履歴はこの端末に保存されます。返信に必要な文脈はAIに送信されます。リマインダーの予定と内容はサーバーに保存され、音声は受信またはキャンセルまで、最長7日間一時保存されます。';

  @override
  String get aiCallConfirmTitle => '音声通話を始めますか？';

  @override
  String get aiCallConfirmBody => 'Bantera AIと最大9分間話せます。AIが先に挨拶します。';

  @override
  String get aiCallConfirmStart => '通話を開始';

  @override
  String get aiReplying => 'Bantera AIが返信中…';

  @override
  String get aiRemindersTitle => 'リマインダー';

  @override
  String get aiReminderMessage => '音声メッセージ';

  @override
  String get aiReminderCall => '音声通話';

  @override
  String get aiReminderEmpty => 'リマインダーはありません';

  @override
  String get aiReminderCancelTitle => 'このリマインダーをキャンセルしますか？';

  @override
  String get aiReminderPending => '予定済み';

  @override
  String get aiReminderPreparing => '処理中';

  @override
  String get aiReminderReady => '準備完了';

  @override
  String get aiReminderDelivered => '配信済み';

  @override
  String get aiReminderCancelled => 'キャンセル済み';

  @override
  String get aiReminderMissedCall => '不在着信';

  @override
  String get aiReminderNoAnswerRecorded => '応答記録なし';

  @override
  String get aiReminderFailed => '未配信';

  @override
  String get aiReminderScheduleHelp =>
      '「10分後に練習するようリマインドして」と頼むと音声メッセージが届きます。通話を希望する場合のみ「電話して」と伝えてください。時刻は現在のタイムゾーンで表示され、履歴は7日間残ります。';

  @override
  String get aiReplyInterrupted => '応答が中断されました。';

  @override
  String get aiWebSearching => 'ウェブを検索中…';

  @override
  String get aiWebUnavailable => '検索できません';

  @override
  String get aiWebSources => '情報源';

  @override
  String get aiWebSearchHelp =>
      'Bantera AI にウェブ検索を頼めます。この端末から検索語を DuckDuckGo に送り、結果の抜粋を AI に送信します。情報源をタップして開けます。検索できない場合もあります。';

  @override
  String get aiImages => '画像';

  @override
  String get aiImagesSearching => '画像を検索中…';

  @override
  String get aiImagesUnavailable => '画像を取得できません。後でもう一度お試しください。';

  @override
  String get aiImageShare => '画像を保存・共有';

  @override
  String get aiImagesHelp =>
      '画像検索はこの端末で行われます。カメラ、写真、ファイルから最大4枚の画像を音声メッセージに添付できます。添付画像と音声はBanteraを経由してAIに送信され、処理されます。Banteraのサーバーにこれらの画像は保存されません。コピーはこの端末のチャット履歴に残ります。画像をタップすると拡大できます。ウェブ画像には利用権限を確認できる出典リンクが付きます。';

  @override
  String get aiImagesRights => '利用条件は出典で確認してください';

  @override
  String get vocabTitle => '単語帳';

  @override
  String get vocabAdd => '単語を追加';

  @override
  String get vocabEdit => '単語を編集';

  @override
  String get vocabRemove => 'この単語を削除しますか？';

  @override
  String get vocabWord => '単語やフレーズ';

  @override
  String get vocabMeaning => '短い意味';

  @override
  String get vocabExample => '例文（任意）';

  @override
  String get vocabRequired => 'この項目を入力してください。';

  @override
  String get vocabSaved => '件の保存済み単語';

  @override
  String get vocabDue => '復習する単語';

  @override
  String get vocabAll => 'すべての単語';

  @override
  String get vocabNewest => '新しい順';

  @override
  String get vocabOldest => '古い順';

  @override
  String get vocabLearned => '追加日';

  @override
  String get vocabReviewed => '復習済み';

  @override
  String get vocabMarkReviewed => '復習済みにする';

  @override
  String get vocabSearch => '単語や意味を検索';

  @override
  String get vocabEmpty => 'ここから新しい単語を覚えましょう';

  @override
  String get vocabNoMatches => '該当する単語はありません';

  @override
  String get vocabDuplicate => 'この単語は保存済みです。';

  @override
  String get vocabHelp =>
      'Bantera AI に単語の保存、最近の単語の説明、復習を頼めます。ここでも単語を追加・編集できます。';

  @override
  String get vocabPrivacy =>
      'この端末のみに保存されます。リクエストされた単語は返答のため AI と共有されます。履歴を消しても単語帳は残ります。';

  @override
  String get aiKeysTitle => 'AI キー設定';

  @override
  String get aiKeysDescription =>
      'Google のレッスンと音声チャットに適用されます。変更は新しいリクエストから有効です。アクセス権とキーは管理者が管理します。';

  @override
  String get aiKeysRegular => '通常のキーのみ';

  @override
  String get aiKeysFallback => '有料キーを予備として使用';

  @override
  String get aiKeysPaidOnly => '有料キーのみ';

  @override
  String get aiAttachImages => '画像を添付';

  @override
  String get aiAttachmentHint => '画像を4枚まで追加してから、音声メッセージを録音してください。';

  @override
  String get aiAttachmentLocked => '録音中は画像を変更できません。変更するには録音をキャンセルしてください。';

  @override
  String get aiAttachmentError => '画像を追加できませんでした。小さい写真か別の画像をお試しください。';

  @override
  String get aiCamera => 'カメラ';

  @override
  String get aiPhotos => '写真';

  @override
  String get aiFiles => 'ファイル';

  @override
  String get aiRemoveImage => '画像を削除';

  @override
  String get aiConsentTitle => 'AI へのデータ共有を許可しますか？';

  @override
  String get aiConsentIntro =>
      '同意すると、Bantera は利用する機能に必要な以下のデータを、サーバー経由で各 AI 提供元に送信します。';

  @override
  String get aiConsentGoogle =>
      '会話・レッスン・リマインダー：音声、文字起こし、添付画像、プロンプト、関連するチャット履歴と要約、名前、言語とレベルの設定、練習状況、保存したレッスンやフレーズ、調べた単語、タイムゾーン、リマインダーの詳細。Google は入力の理解と、あなたに合わせた返信、レッスンの文章や音声の生成に使用します。 Google は無料サービスで処理したデータを製品改善や人による確認にも使用する場合があります。機密情報やセンシティブな情報を共有しないでください。';

  @override
  String get aiConsentCloudflare =>
      'アバター：名前、選択した性別、言語設定。レッスンの表紙：タイトルと言語。Cloudflare は画像の生成に使用します。';

  @override
  String get aiConsentChoice =>
      '機能に必要なデータのみ送信します。「今はしない」を選んでも AI が不要な機能は使えます。設定 > AI データ共有で、この端末からの今後の共有を停止できます。';

  @override
  String get aiConsentPolicy => 'プライバシーポリシー';

  @override
  String get aiConsentDecline => '今はしない';

  @override
  String get aiConsentAgree => '同意して続ける';

  @override
  String get aiConsentSettings => 'AI データ共有';

  @override
  String get aiConsentEnabled => 'この端末で AI データ共有が許可されています。';

  @override
  String get aiConsentDisabled => 'この端末の AI データ共有はオフです。';

  @override
  String get aiConsentRevoke => 'AI 共有をオフにする';

  @override
  String get aiConsentExistingRequests =>
      '送信済みの処理は完了する場合があります。予定済みのリマインダーは継続する場合があるため、以下で管理・取消してください。共有をオフにしても送信済みのデータは削除されません。';

  @override
  String get aiConsentSaveFailed => '選択を保存できませんでした。もう一度お試しください。';

  @override
  String get aiConsentSearch =>
      'AI のウェブ・画像検索では、検索語が Microsoft Bing、DuckDuckGo または Wikimedia Commons にも送られ、結果が Google と共有される場合があります。';

  @override
  String get navPractice => '練習';

  @override
  String get quickInstruction => '聞いてから、返事を声に出しましょう。';

  @override
  String get quickPreparing => '練習を準備中…';

  @override
  String get quickPreparingHint => '短い会話を準備しています。練習中に次の問題も用意します。';

  @override
  String get quickCue1 => 'セリフ1 · 聞く';

  @override
  String get quickCue2 => 'セリフ2 · あなたの返事';

  @override
  String get quickSpeakHint => 'タップで開始し、もう一度タップで確認。長押しして話し、指を離して確認することもできます。';

  @override
  String get quickSpeak => 'タップまたは長押しで回答';

  @override
  String get quickChecking => '返事を確認中…';

  @override
  String get quickCorrect => '会話に合う返事です。';

  @override
  String get quickIncorrect => 'もう一方の返事を試しましょう。';

  @override
  String get quickUnclear => 'よく聞き取れませんでした。もう一度どうぞ。';

  @override
  String get quickNext => '次の練習';

  @override
  String get quickAgain => 'もう一度話す';

  @override
  String get quickUnavailable => '準備に時間がかかっています。もう一度お試しください。';

  @override
  String get quickStart => '練習を始める';

  @override
  String get quickChooseLanguage => '「プロフィールを編集」で学習言語を選んでください。';

  @override
  String get quickCallActive => '通話を終えてから練習してください。';

  @override
  String get goalCelebrationMessage => '今日も言語学習に取り組めました。一語一語が力になります。';

  @override
  String get goalCelebrationContinue => '練習を続ける';

  @override
  String get quickHeard => '聞き取れた内容';

  @override
  String get quickCompareReply => 'この返答と比較';

  @override
  String get quickDifferenceHint => '強調表示は違いや認識が不確かな箇所です。発音の誤りと断定するものではありません。';

  @override
  String get quickRecognitionNote => '音声認識が間違うこともあります。';

  @override
  String get quickLevelsLink => 'レベルの仕組み？';

  @override
  String get quickLevelsIntro => '各言語は A0 から始まります。練習に応じてレベルが自動で調整されます。';

  @override
  String get quickLevelsWindow => '現在のレベルで採点対象の練習を12問終えると、直近12問の結果を確認します。';

  @override
  String get quickLevelsUp => '10〜12問正解：このレベルに合格。';

  @override
  String get quickLevelsStay => '5〜9問正解：現在のレベルを維持します。';

  @override
  String get quickLevelsDown => '0〜4問正解：1レベル下がります。';

  @override
  String get quickLevelsScoring =>
      '各練習で最初にはっきり認識された回答だけがカウントされます。不明瞭な録音やスキップした練習はカウントされません。\n\nA1–C2: 翻訳を使用した練習はレベル判定に含まれません。翻訳を使用しなかった結果は、次の練習に進むと反映されます。';

  @override
  String get quickLevelsReset => 'レベルが変わると、新たに12問のカウントを始めます。最低は A0、最高は C2 です。';

  @override
  String get quickSkipTitle => 'この練習をスキップしますか？';

  @override
  String get quickSkipMessage => 'この問題にはまだ正解していません。次の問題に進みますか？';

  @override
  String get quickSkipAction => 'スキップ';

  @override
  String get quickSetGoal => '目標を設定';

  @override
  String get quickShowTranslation => '翻訳を表示';

  @override
  String get quickTranslationHint => '翻訳を表示すると、この練習はレベル判定の対象外になります。';

  @override
  String get quickTranslationExcluded => '翻訳を使用 · この練習はレベルに影響しません。';

  @override
  String get quickCompletedToday => '今日の完了数';

  @override
  String get quickChooseLevel => '練習レベルを選ぶ';

  @override
  String quickCurrentLevel(String level) {
    return '現在のレベル：$level';
  }

  @override
  String get quickLevelLocked => 'まだ到達していないレベルです';

  @override
  String quickSwitchLevel(String level) {
    return '$level で練習しますか？';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return '練習で $level に到達すると利用できます。現在のレベルは $current です。';
  }

  @override
  String quickReviewLevelBody(String current) {
    return '$current のレベルと進捗は保存されます。低いレベルでの練習はレベルの変化に影響しません。いつでも $current に戻れます。';
  }

  @override
  String get quickReturnLevelBody =>
      '現在のレベルで練習を続けます。翻訳を使わない回答が再びレベルの判定に反映されます。';

  @override
  String quickReviewMode(String level) {
    return '復習 · 現在のレベル：$level';
  }

  @override
  String get quickA0Label => 'ゼロからスタート';

  @override
  String get quickA0Description =>
      'A0 は Pre-A1 を参考にした、A1 より前の Bantera 独自の入門段階です。CEFR の正式なレベルではありません。単語や短い日常表現から始めます。';

  @override
  String get quickA0Hint =>
      '音声と意味を確認してから答えてみましょう。A0 では学習サポートを利用でき、最初にはっきり認識された回答が評価に反映されます。';

  @override
  String get quickSave => '練習を保存';

  @override
  String get quickUnsave => '保存済みから削除';

  @override
  String get quickSaved => '保存した練習';

  @override
  String get quickSavedEmpty => '保存した練習はまだありません。練習中に … メニューから「練習を保存」を選んでください。';

  @override
  String get quickSavedDeviceNote =>
      'この端末にアカウント別に保存されます。質問と返答をもう一度聞くことができます。音声の再生にはインターネット接続が必要です。';

  @override
  String get quickSavedError => '保存した練習を更新できませんでした。もう一度お試しください。';

  @override
  String get leaderboardTitle => 'スピーキングランキング';

  @override
  String get leaderboardScope => '過去30日間';

  @override
  String get leaderboardYourPosition => 'あなたの順位';

  @override
  String get leaderboardSpokenWords => '話した単語';

  @override
  String get leaderboardOpen => 'ランキングを見る';

  @override
  String get leaderboardError => 'ランキングを更新できません。もう一度お試しください。';

  @override
  String get leaderboardLearner => '学習者';

  @override
  String get leaderboardYou => 'あなた';

  @override
  String get leaderboardRefresh => '更新';

  @override
  String get leaderboardLoading => 'ランキングを読み込み中';

  @override
  String get leaderboardEncouragement => 'どの会話も一歩前進。自分のペースで続けましょう。';

  @override
  String get leaderboardUpdate => '新しいランキングがあります。準備ができたら更新してください。';

  @override
  String get leaderboardEmpty => 'まだ会話の記録がありません。会話から始めましょう。';

  @override
  String get leaderboardNoActivity => '練習やチャットで話すと順位がつきます。';

  @override
  String get leaderboardFootnote => '同じ合計は同順位。UTCの今日と過去29日間。オフライン分は同期後に反映。';

  @override
  String get leaderboardLegacy => '過去の記録は元の日付を保持し、新しい記録はUTCを使います。';

  @override
  String get leaderboardLoadMore => 'さらに読み込む';

  @override
  String quickLevelUpTitle(String level) {
    return '$level に到達しました';
  }

  @override
  String get quickLevelUpBody =>
      'リスニングとスピーキングの練習が実を結んでいます。会話を重ねて、少しずつ自信をつけていきましょう。';

  @override
  String get quickTranslationLanguageLabel => '翻訳言語';

  @override
  String get quickTranslationLanguageBody =>
      'この学習言語の翻訳先を選んでください。この端末に選択を保存します。';

  @override
  String get quickTranslationFallbackBody =>
      'この学習言語から母語への翻訳は利用できません。別の言語を選んでください。この端末で学習言語ごとに選択を保存します。';

  @override
  String get quickTranslationDownloadTitle => '翻訳言語をダウンロードしますか？';

  @override
  String get quickTranslationDownloadBody =>
      '翻訳用の言語ファイルが必要です。ダウンロードにはインターネット接続が必要です。';

  @override
  String get quickTranslationPreparing => '翻訳言語を準備中…';

  @override
  String get quickTranslationChoosePrompt => '続けるには翻訳言語を選んでください。';

  @override
  String get quickTranslationDownloadNeeded => '続けるには翻訳言語をダウンロードしてください。';

  @override
  String practiceExplainTitle(String word) {
    return 'Bantera AIに「$word」を説明してもらいますか？';
  }

  @override
  String get practiceExplainAction => 'AIに聞く';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'この文の「$word」を説明してください：$sentence';
  }

  @override
  String get aiVideosSearching => '動画を検索中…';

  @override
  String get aiVideosUnavailable => '動画が見つかりません。後でもう一度お試しください。';

  @override
  String get aiPlayVideo => '動画を再生';

  @override
  String get aiVideoEmbedUnavailable => 'ここでは再生できません。ブラウザで開いてください。';

  @override
  String get aiOpenVideoBrowser => 'ブラウザで開く';

  @override
  String quickPlaybackSpeed(String speed) {
    return '再生速度：$speed倍。タップして変更。';
  }

  @override
  String get quickPauseAudio => '音声を一時停止';

  @override
  String get quickResumeAudio => '音声を再開';

  @override
  String get quickClearSavedTitle => '保存した練習をすべて削除しますか？';

  @override
  String get quickClearSavedBody => 'このアカウントで保存したすべての練習を、この端末から削除しますか？';

  @override
  String get practicePronunciation => '発音';

  @override
  String get practicePronunciationPreparing => '発音を準備中…';

  @override
  String get practicePronunciationUnavailable => '現在、発音を表示できません。';

  @override
  String get practicePronunciationSaveFailed => '発音の設定を保存できませんでした。';

  @override
  String get practiceReleaseToCheck => '指を離して確認';

  @override
  String get practiceTapToCheck => 'タップして確認';

  @override
  String get practiceMicStarting => 'マイクを起動中…';

  @override
  String get quickLevelStateLocked => 'ロック中';

  @override
  String get quickLevelPracticing => '練習中';

  @override
  String get quickLevelPassed => '合格済み';

  @override
  String get quickLevelStatesExplanation =>
      'A0から始めます。直近12問の採点対象の練習で10問以上正解すると合格し、次のレベルが解放されます。C2到達は解放を意味し、修了には同じく12問中10問以上の正解が必要です。復習のために低いレベルを勧められても、合格は取り消されません。';

  @override
  String get storageTitle => 'ストレージとキャッシュ';

  @override
  String get storageMeasured => 'この端末のデータ';

  @override
  String get storageClearable => '安全に削除可能';

  @override
  String get storageClear => 'キャッシュを削除';

  @override
  String get storageKeep => '端末に保持';

  @override
  String get storageImages => '写真と画像';

  @override
  String get storageSnapshots => 'ランキングと直近の練習';

  @override
  String get storageTemporaryAudio => '練習の一時音声';

  @override
  String get storageAiChats => 'AI チャットと録音';

  @override
  String get storageDm => 'ダイレクトメッセージと録音';

  @override
  String get storagePracticeVideos => '練習用の動画';

  @override
  String get storagePractice => '保存した練習とダウンロード';

  @override
  String get storageOther => '設定とその他のローカルファイル';

  @override
  String get storageScope =>
      'アプリがアクセスできるファイルのみを集計します。アプリ本体とシステム管理の言語モデルは含みません。使用中のキャッシュは残る場合があります。';

  @override
  String get storageClearExplanation =>
      '再取得できるキャッシュを削除しますか？画像や練習内容は再ダウンロードできます。録音、会話、保存した練習、ダウンロード、設定は保持されます。';

  @override
  String get storagePrivacy =>
      '可能な限り端末にデータを保存します。AI リクエスト、メッセージ、アップロード、進捗の同期には必要なデータを送信します。キャッシュを削除してもアカウントやサーバー上のデータは削除されません。';

  @override
  String get storageError => '一部のデータを読み取り、または削除できませんでした。再試行してください。';

  @override
  String storageManageAi(String action) {
    return '削除するには、AI チャットのメニューで「$action」を選択してください。';
  }

  @override
  String storageManageDm(String action) {
    return '削除するには、該当する会話のメニューで「$action」を選択してください。';
  }

  @override
  String get storageManagePractice =>
      '保存した練習やダウンロードを削除するには、該当する保存済みの項目を削除してください。';

  @override
  String get aiClearAudioTitle => '音声のみ';

  @override
  String get aiClearAudioBody => '自分の録音と AI の音声を削除します。メッセージ、文字起こし、画像は残ります。';

  @override
  String get aiClearAllTitle => 'すべてのメッセージと音声';

  @override
  String get aiClearAllBody => 'このチャットのメッセージ、文字起こし、録音、添付ファイルを削除します。';

  @override
  String get aiKeepSummary => '最後の要約を残す';

  @override
  String get aiKeepSummaryBody =>
      '最後に保存した要約を AI の記憶として残します。最近のメッセージは含まれない場合があります。';

  @override
  String get aiNoSummary => '保存済みの要約はありません。';

  @override
  String aiClearFreed(String size) {
    return '解放される容量の目安：$size';
  }

  @override
  String get aiClearNotice => '現在の AI 通話は終了します。単語帳と予約済みのリマインダーは変わりません。';

  @override
  String get clearAllLabel => 'すべて削除';

  @override
  String get aiRemindersClearBody =>
      '予約済みを含め、すべてのリマインダーを削除しますか？未実行のリマインダーはサーバーでキャンセルされます。';

  @override
  String get aiRemindersRetained =>
      '削除できなかったリマインダーは残っています。すでに着信中の通話はここではキャンセルできません。';

  @override
  String get vocabClearBody =>
      '現在の絞り込みで非表示の単語も含め、すべての保存済み単語と復習履歴を削除しますか？元に戻せません。';

  @override
  String get vocabReviewHelpTitle => 'なぜ単語を復習するの？';

  @override
  String get vocabReviewHelpBody =>
      '記憶は時間とともに薄れます。間隔を空けて単語を復習すると、より長く覚えておく助けになります。これを「間隔反復」といいます。';

  @override
  String get leaderboardRollingFootnote =>
      '期間は最後に更新した時点までです。時刻は現地時間です。オフラインの単語数は同期後に反映されます。旧バージョンでは正確な時刻を記録していないため、期間の開始・終了付近の活動が含まれない場合があります。';

  @override
  String get leaderboardPeriodFootnote =>
      '合計が同じ場合は同じ順位になります。日付はUTCです。オフラインの単語数は同期後に反映されます。';

  @override
  String leaderboardOpenChat(String name) {
    return '$nameさんとのダイレクトチャットを開きますか？';
  }

  @override
  String get chatDeleteReceivedBody => 'このメッセージはこの端末からのみ削除されます。相手のコピーは残ります。';

  @override
  String get adminDeletePractice => '練習を削除';

  @override
  String get adminDeleteDialogue => '会話を削除';

  @override
  String get adminDeleteContentBody =>
      'このコンテンツをサーバーから削除し、全員が利用できなくなるようにしますか？元に戻せません。ダウンロード済みのコピーは端末に残る場合があります。';

  @override
  String get widgetAdd => 'ウィジェットを追加';

  @override
  String get widgetSuggestionTitle => '進み具合をいつでも確認';

  @override
  String get widgetSuggestionBody => 'ホーム画面で毎日の目標とランキング順位を確認できます。';

  @override
  String get widgetHowTo => 'ウィジェットの追加方法';

  @override
  String get widgetNotNow => '今はしない';

  @override
  String get widgetHideTitle => 'ウィジェットの提案を非表示にしますか？';

  @override
  String get widgetHideBody => '追加方法は引き続き設定で確認できます。';

  @override
  String get widgetDontShowAgain => '今後表示しない';

  @override
  String get widgetSaveFailed => '選択を保存できませんでした。もう一度お試しください。';

  @override
  String get widgetSmall => '小';

  @override
  String get widgetMedium => '中';

  @override
  String get widgetLarge => '大';

  @override
  String get widgetExtraLarge => '特大';

  @override
  String get widgetStepHold => 'ホーム画面の何もない場所を、アプリが揺れるまで長押しします。';

  @override
  String get widgetStepEdit =>
      '「編集」→「ウィジェットを追加」を選びます。以前のiOS・iPadOSでは「＋」をタップします。';

  @override
  String get widgetStepSearch => 'Banteraを検索し、毎日の練習ウィジェットを選びます。';

  @override
  String get widgetStepAdd => 'スワイプしてサイズを選び、「ウィジェットを追加」、次に「完了」をタップします。';

  @override
  String get widgetPreviewDescription => 'サンプルの進捗を使った実際のウィジェットのプレビュー。';

  @override
  String get widgetPreviewRetry => 'プレビューを再読み込み';

  @override
  String get widgetLocalNote =>
      'ウィジェットはホーム画面から追加します。Banteraに戻ると設定状況を確認しますが、閲覧頻度は追跡しません。';

  @override
  String leaderboardPeriodScope(int days) {
    return '過去$days日間';
  }

  @override
  String get leaderboardNativeLanguage => '母語';

  @override
  String get leaderboardLearningLanguage => '学習言語';

  @override
  String get leaderboardIpCountry => 'IPアドレスの国';

  @override
  String get practiceSpeakCorrectReply => 'パート2 · 正しい返答を声に出そう';

  @override
  String get practiceFirstAnswerHint => '正しい返答を声に出して言ってみましょう。';

  @override
  String get aiClearSavedDialoguesTitle => '保存した会話をすべて解除しますか？';

  @override
  String get aiClearSavedDialoguesBody =>
      'すべてのブックマークを削除しますか？元のメッセージと音声はチャットに残ります。';

  @override
  String get aiUnsaveDialogueBody => 'このブックマークを削除しますか？元のメッセージと音声はチャットに残ります。';

  @override
  String get vocabReviewScheduleTitle => '復習のスケジュール';

  @override
  String get vocabReviewScheduleBody =>
      '最初の復習：保存した1日後。\nその後は復習の間隔を3 → 7 → 14 → 30日と延ばします。以降は30日ごとに復習します。';

  @override
  String get vocabReviewDueNote => '「復習の時期」は予定の日が来たという意味で、単語を忘れたという意味ではありません。';

  @override
  String get vocabReviewIllustration => '理解のための図であり、あなたの記憶を測定したものではありません。';

  @override
  String get vocabReviewMemory => '記憶';

  @override
  String get vocabReviewTime => '時間';

  @override
  String get vocabReviewWith => '復習あり';

  @override
  String get vocabReviewWithout => '復習なし';

  @override
  String get vocabReviewGotIt => 'わかりました';

  @override
  String get aiClearConfirmKeepSummary =>
      'このチャットのすべてのメッセージ、文字起こし、録音、添付ファイルを完全に削除しますか？最後の要約は保持されます。この操作は取り消せません。';

  @override
  String get aiClearConfirmRemoveSummary =>
      'このチャットのすべてのメッセージ、文字起こし、録音、添付ファイル、最後の要約を完全に削除しますか？この操作は取り消せません。';

  @override
  String get aiClearConfirmAudioOnly =>
      'このチャットのあなたの録音とAIの音声をすべて削除しますか？メッセージ、文字起こし、画像、要約は残ります。削除した音声は復元できません。';

  @override
  String get aiWaitingForReply => 'AIの返答を待っています…';

  @override
  String get aiCheckingVocabulary => '単語帳を確認しています…';

  @override
  String get rolePlayPause => '一時停止';

  @override
  String get rolePlayTitle => 'ロールプレイ';

  @override
  String get rolePlayChooseRole => '役を選ぶ';

  @override
  String get rolePlayChooseRoleDescription =>
      '長いセリフを交互に読みます。Banteraが相手役のセリフを再生します。';

  @override
  String get rolePlayFirstRole => '先に話す';

  @override
  String get rolePlaySecondRole => '後から話す';

  @override
  String get rolePlaySave => 'この録音をこの端末に保存';

  @override
  String get rolePlayHistory => 'ロールプレイ履歴';

  @override
  String get rolePlayEmptyHistory => 'このレッスンの録音はまだありません。';

  @override
  String get rolePlaySaving => '録音を保存中…';

  @override
  String get rolePlaySaveError => '録音を保存できませんでした。';

  @override
  String get rolePlayReview => '録音を聞き返す';

  @override
  String get rolePlayDeleteRecording => 'この録音を削除しますか？';

  @override
  String get rolePlayStart => 'ロールプレイを始める';

  @override
  String get rolePlayYourTurn => 'あなたの番';

  @override
  String get rolePlayPartnerTurn => 'Banteraの番';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'セリフ $cue / $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '一致率 $percent%';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'セリフを最後まで読み、一致率$percent%以上を目指しましょう。';
  }

  @override
  String get rolePlaySkip => 'スキップ';

  @override
  String get rolePlaySkipped => 'スキップ済み';

  @override
  String get rolePlayListening => 'マイクがオンです。話してください';

  @override
  String get rolePlayGettingReady => '準備中…';

  @override
  String get rolePlayTryAgain => 'もう一度試す';

  @override
  String get rolePlayRetryLine => 'もう一度このセリフを読んでください。';

  @override
  String get rolePlayCongratulations => 'おめでとうございます！';

  @override
  String get rolePlayComplete => '会話完了';

  @override
  String get rolePlayPlaybackError => 'このセリフを再生できませんでした。';

  @override
  String get rolePlayRecognitionError =>
      '音声を認識できませんでした。マイクへのアクセスを確認して、もう一度お試しください。';

  @override
  String get rolePlayReplay => 'もう一度練習する';

  @override
  String get rolePlayFinish => '完了';

  @override
  String get rolePlayHeard => '認識した内容';
}
