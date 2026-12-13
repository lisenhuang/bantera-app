// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Language practice, cue by cue.';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authAppleUnavailable =>
      'Sign in with Apple is unavailable on this device.';

  @override
  String get authOrSignInEmail => 'or sign in with email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authSigningIn => 'Signing in...';

  @override
  String get authSignIn => 'Sign In';

  @override
  String get authSignInWithEmail => 'Sign in with email';

  @override
  String get validationEnterEmail => 'Enter your email.';

  @override
  String get validationValidEmail => 'Enter a valid email.';

  @override
  String get validationEnterPassword => 'Enter your password.';

  @override
  String get onboardingTitle => 'Set up your profile';

  @override
  String get onboardingSubtitle =>
      'This helps Bantera personalize practice and chat.';

  @override
  String get onboardingNameTitle => 'What should people call you?';

  @override
  String get onboardingNameSubtitle =>
      'We filled this from your account when Apple provided it. You can change it now.';

  @override
  String get onboardingClearName => 'Clear name';

  @override
  String get onboardingNativeLanguageTitle => 'What is your native language?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera uses this for translation and language groups.';

  @override
  String get onboardingLearningLanguageTitle =>
      'What language are you learning?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'This controls practice content and learning groups.';

  @override
  String get onboardingAvatarTitle => 'Add a profile image';

  @override
  String get onboardingAvatarSubtitle =>
      'Choose a photo, or continue and Bantera will generate one for you.';

  @override
  String get onboardingAvatarGenderTitle => 'Generate your profile image';

  @override
  String get onboardingAvatarGenderBody =>
      'Choose how Bantera should generate your profile image. We do not store this choice; it is only used for this image.';

  @override
  String get onboardingAvatarGenderMale => 'Male';

  @override
  String get onboardingAvatarGenderFemale => 'Female';

  @override
  String get onboardingChoosePhoto => 'Choose Photo';

  @override
  String get onboardingChangePhoto => 'Change Photo';

  @override
  String get onboardingUseGeneratedAvatar => 'Use generated avatar instead';

  @override
  String get onboardingUseCurrentPhoto => 'Use current photo';

  @override
  String get onboardingChooseLanguage => 'Choose language';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingFinish => 'Finish';

  @override
  String get onboardingLoadingProfile => 'Loading profile...';

  @override
  String get onboardingSavingProfile => 'Saving profile...';

  @override
  String get onboardingLoadFailed => 'Something went wrong. Please try again.';

  @override
  String get onboardingSearchHint => 'Search languages…';

  @override
  String get onboardingRetry => 'Retry';

  @override
  String get onboardingNoMatching => 'No matching languages.';

  @override
  String get onboardingFailedSave => 'Failed to save.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get sectionAppearance => 'Appearance';

  @override
  String get sectionAccount => 'Account';

  @override
  String get sectionRateAndShare => 'Rate & Share';

  @override
  String get sectionLanguage => 'Display Language';

  @override
  String get sectionPermissions => 'Permissions';

  @override
  String get sectionNotifications => 'Notifications';

  @override
  String get languageSectionSubtitle =>
      'Choose app display language. System follows your device settings.';

  @override
  String get themeLabel => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageChineseSimplified => 'Chinese (Simplified)';

  @override
  String get languageKorean => 'Korean';

  @override
  String get languageJapanese => 'Japanese';

  @override
  String get signedOutLabel => 'Signed out';

  @override
  String get noActiveSession => 'No active Bantera session';

  @override
  String signedInWith(String provider) {
    return 'Signed in with $provider';
  }

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get more => 'More';

  @override
  String get appPermissionsTitle => 'App Permissions';

  @override
  String get appPermissionsSubtitle =>
      'Review access Bantera uses on this device.';

  @override
  String get permissionsIntro =>
      'Bantera uses these device settings for recording, speech comparison, and network access.';

  @override
  String get permissionsOpenSettings => 'Open iPhone Settings';

  @override
  String get permissionsRefresh => 'Refresh';

  @override
  String get permissionMicrophoneTitle => 'Microphone';

  @override
  String get permissionMicrophoneDescription =>
      'Record practice attempts and voice messages.';

  @override
  String get permissionSpeechTitle => 'Speech Recognition';

  @override
  String get permissionSpeechDescription =>
      'Transcribe practice recordings and voice messages.';

  @override
  String get permissionMobileDataTitle => 'Mobile Data';

  @override
  String get permissionMobileDataDescription =>
      'Use Bantera when this iPhone is not connected to Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Allowed';

  @override
  String get permissionStatusLimited => 'Limited';

  @override
  String get permissionStatusNotAllowed => 'Not Allowed';

  @override
  String get permissionStatusUnknown => 'Unknown';

  @override
  String get signOut => 'Sign Out';

  @override
  String get signOutDialogTitle => 'Sign out?';

  @override
  String get signOutDialogBody =>
      'You will need to sign in again to use your account.';

  @override
  String get cancel => 'Cancel';

  @override
  String get closeLabel => 'Close';

  @override
  String get longerDialogues => 'Long dialogues';

  @override
  String get navDiscover => 'Dialogues';

  @override
  String get navCreate => 'Create';

  @override
  String get navProfile => 'Profile';

  @override
  String get navGoal => 'Goal';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get chatNoChatsYet => 'No chats yet.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Hide people with my native language';

  @override
  String get chatOnlineSection => 'Online';

  @override
  String get chatDirectMessagesSection => 'DM';

  @override
  String chatAudioDuration(String duration) {
    return 'Audio $duration';
  }

  @override
  String get chatEnableNotifications => 'Enable notifications';

  @override
  String get chatMuteNotifications => 'Mute notifications';

  @override
  String get chatBlockUser => 'Block user';

  @override
  String get chatDeleteDm => 'Delete DM';

  @override
  String get chatCall => 'Call';

  @override
  String get chatStartAudioCall => 'Audio Call';

  @override
  String get chatStartVideoCall => 'Video Call';

  @override
  String get chatAudioCalling => 'Audio calling...';

  @override
  String get chatVideoCalling => 'Video calling...';

  @override
  String get chatAudioIncoming => 'Incoming audio call';

  @override
  String get chatVideoIncoming => 'Incoming video call';

  @override
  String get chatCallConnecting => 'Connecting...';

  @override
  String get chatCallAccept => 'Accept';

  @override
  String get chatCallDecline => 'Decline';

  @override
  String get chatCallEnd => 'End';

  @override
  String get chatCallMute => 'Mute';

  @override
  String get chatCallUnmute => 'Unmute';

  @override
  String get chatCallSpeaker => 'Speaker';

  @override
  String get chatCallCamera => 'Camera';

  @override
  String get chatCallSwitchCamera => 'Switch';

  @override
  String get chatCallIssueTitle => 'Call issue';

  @override
  String get chatCallMicrophoneDenied =>
      'Bantera needs microphone access before starting a call.';

  @override
  String get chatCallMicrophoneSettings =>
      'Microphone access is turned off for Bantera. Open Settings and enable it for calls.';

  @override
  String get chatCallCameraDenied =>
      'Bantera needs camera access before starting a video call.';

  @override
  String get chatCallCameraSettings =>
      'Camera access is turned off for Bantera. Open Settings and enable it for video calls.';

  @override
  String get chatCallBusy => 'This user is already on another call.';

  @override
  String get chatCallUnavailable =>
      'This user is not available for a call right now.';

  @override
  String get chatCallNetworkRestricted =>
      'This network can\'t connect the call. Try Wi-Fi or another network.';

  @override
  String get chatCallFailed =>
      'The call couldn\'t be started. Please try again.';

  @override
  String get chatGroupReady => 'This group is ready for audio messages.';

  @override
  String get chatHoldToStartDm => 'Hold to record and start the DM.';

  @override
  String get chatNoGroupAudio => 'No group audio yet.';

  @override
  String get chatNoDmAudio => 'No audio in this DM yet.';

  @override
  String get chatSendingAudio => 'Sending audio...';

  @override
  String get chatRecordingReleaseToSend => 'Recording... release to send';

  @override
  String get chatHoldToRecordAudio => 'Hold to record audio';

  @override
  String get chatTapOrHoldToRecordAudio => 'Tap or hold to record';

  @override
  String get chatTapToSendAudio => 'Tap to send';

  @override
  String get chatRecordingStatus => 'Recording...';

  @override
  String get chatGroupLabel => 'Group';

  @override
  String get chatNotificationsEnabledForDm =>
      'Notifications enabled for this DM.';

  @override
  String get chatNotificationsMutedForDm => 'Notifications muted for this DM.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Block $user?';
  }

  @override
  String get chatBlockUserBody =>
      'You will stop seeing each other in DM sends and shared group messages until you unblock.';

  @override
  String chatBlockUserSuccess(String user) {
    return '$user has been blocked.';
  }

  @override
  String get chatBlockUserFailed =>
      'Could not block this user. Please try again.';

  @override
  String get chatDeleteMessage => 'Delete message';

  @override
  String get chatDeleteMessageTitle => 'Delete this message?';

  @override
  String get chatDeleteMessageBody =>
      'This message will be removed for everyone in the conversation. This can\'t be undone.';

  @override
  String get chatDeleteMessageSuccess => 'Message deleted';

  @override
  String get chatDeleteMessageFailed =>
      'Couldn\'t delete the message. Please try again.';

  @override
  String get chatDeleteDmTitle => 'Delete this DM?';

  @override
  String get chatDeleteDmBody =>
      'This only removes it from your list. A new message can bring it back later.';

  @override
  String get chatMicrophoneRequiredTitle => 'Microphone required';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera needs microphone access to record chat audio. Enable it in Settings.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Bantera needs microphone access to record chat audio.';

  @override
  String get chatGroupNotReady => 'This group is not ready yet.';

  @override
  String get chatMessageAction => 'Message';

  @override
  String get chatRetranscribe => 'Retranscribe';

  @override
  String get chatTranscribe => 'Transcribe';

  @override
  String get chatTranscribingOnDevice => 'Transcribing on this iPhone...';

  @override
  String get chatTranscriptionFailed => 'Transcription failed. Try again.';

  @override
  String get chatTranslate => 'Translate';

  @override
  String get chatRetranslate => 'Retranslate';

  @override
  String get chatTranslating => 'Translating on this iPhone...';

  @override
  String get chatTranslationFailed => 'Translation failed. Please try again.';

  @override
  String get chatGroupSettingsTitle => 'Group settings';

  @override
  String get chatNotifications => 'Notifications';

  @override
  String get chatBlockedUsersMenu => 'Blocked Users';

  @override
  String get chatBlockedUsersTitle => 'Blocked Users';

  @override
  String get chatBlockedPeople => 'Blocked people';

  @override
  String get chatNoBlockedUsers => 'No blocked users yet.';

  @override
  String get chatNoBlockedPeople => 'No blocked people yet.';

  @override
  String get chatUnblock => 'Unblock';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Unblock $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'You may see each other again in DMs and shared group messages.';

  @override
  String get chatUnblockFailed =>
      'Could not unblock this user. Please try again.';

  @override
  String get chatNotificationsTitle => 'Chat notifications';

  @override
  String get chatNotificationsSubtitle =>
      'Use one account-wide switch across your devices.';

  @override
  String get chatDisableAllNotificationsTitle => 'Mute chat notifications?';

  @override
  String get chatDisableAllNotificationsBody =>
      'This turns off chat alerts, incoming calls and AI reminders across your devices. You can enable them again from this menu or Settings.';

  @override
  String get chatNotificationsDisabledTitle => 'Notifications disabled';

  @override
  String get chatNotificationsDisabledSettings =>
      'Enable notifications in Settings to receive Bantera chat alerts.';

  @override
  String get chatNotificationsDisabledBody =>
      'Bantera needs notification permission before chat alerts can be enabled.';

  @override
  String get chatNotificationUpdateFailed =>
      'Could not update chat notifications. Please try again.';

  @override
  String get savedTitle => 'Saved Media';

  @override
  String get generateWithAiTitle => 'Generate with AI';

  @override
  String get practiceWithVideo => 'Practice with a video';

  @override
  String get practiceLocalVideoTitle => 'Practice Local Video';

  @override
  String get uploadVideoTitle => 'Upload Video';

  @override
  String get lessonDetailsTitle => 'Lesson Details';

  @override
  String get accountMoreTitle => 'More';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountSubtitle =>
      'Permanently remove your account and server data';

  @override
  String get confirmDeletionTitle => 'Confirm deletion';

  @override
  String get deleteAccountImmediateBody =>
      'Your account will be deleted immediately. You will need to create a new account to use Bantera again.';

  @override
  String get deleteAccountConfirm => 'Delete account';

  @override
  String get couldNotDeleteAccount =>
      'Could not delete account. Please try again.';

  @override
  String get deleteAccountQuestionTitle => 'Delete account?';

  @override
  String get deleteAccountQuestionBody =>
      'All of your personal information and data will be permanently removed from our servers and can\'t be recovered.';

  @override
  String get typeDeleteLabel => 'Type \"DELETE\" to continue';

  @override
  String get continueLabel => 'Continue';

  @override
  String get confirmLabel => 'Confirm';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get removeFromListLabel => 'Remove from list';

  @override
  String get startLabel => 'Start';

  @override
  String get doneLabel => 'Done';

  @override
  String get discoverSearchHint => 'Search title or transcript…';

  @override
  String get discoverNoMoreResults => 'No more results';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Set your learning language to see content here';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'No public content in $language yet';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'No public content in $language for $level level yet';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Set a learning language to discover content';

  @override
  String get mediaStartPractice => 'Start Practice';

  @override
  String get mediaTranscript => 'Transcript';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count lines)';
  }

  @override
  String get mediaShow => 'Show';

  @override
  String get mediaHide => 'Hide';

  @override
  String get mediaNoTranscriptAvailable => 'No transcript available.';

  @override
  String get lessonSaveTooltip => 'Save';

  @override
  String get lessonUnsaveTooltip => 'Unsave';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get practiceNoCues => 'No cues';

  @override
  String get practiceTranslating => 'Translating…';

  @override
  String get practiceShowTranscript => 'Show Transcript';

  @override
  String get practiceTranslate => 'Translate';

  @override
  String get practiceHideText => 'Hide Text';

  @override
  String get practiceTextLabel => 'Text';

  @override
  String get practiceStop => 'Stop';

  @override
  String get practicePlayAll => 'Shadowing';

  @override
  String get practiceCompare => 'Compare';

  @override
  String get practiceRecord => 'Record';

  @override
  String get practiceStopRecording => 'Stop';

  @override
  String get practiceRecords => 'Records';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Attempts are stored only on this device and are not uploaded.';

  @override
  String get practiceRecordsEmpty => 'No saved attempts for this cue yet.';

  @override
  String get practiceRecordingProcessError =>
      'Something went wrong while processing your recording.';

  @override
  String get practiceStartOver => 'Start Over';

  @override
  String get practiceTranscriptHidden => 'Transcript hidden';

  @override
  String get practiceListenCarefully => 'Listen carefully…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Translation unavailable for this cue right now.';

  @override
  String get practiceChooseTranslationLanguageTitle =>
      'Choose Translation Language';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera will translate listening practice into this language and save it to your profile for future sessions.';

  @override
  String get practiceChangeTranslationLanguageTitle =>
      'Change Translation Language';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Choose the language Bantera should translate into. The new choice will be saved to your profile.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Confirm Translation Language';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera will save this language to your profile and use it as the default translation language in future listening practice.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera could not save your translation language.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera could not find any translation languages for this transcript.';

  @override
  String get practicePlayAllTitle => 'Shadowing';

  @override
  String get practicePlayAllDescription => 'Pause between cues for shadowing:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 s';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 s';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 cue + 1 s';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 cue + 2 s';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Times per cue';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Search languages';

  @override
  String get practiceTranslationInstalled => 'Installed';

  @override
  String get practiceTranslationDownload => 'Download';

  @override
  String get practiceStartOverTitle => 'Start over?';

  @override
  String get practiceStartOverBody => 'Go back to the first cue?';

  @override
  String get practiceNextFromLastTitle => 'Go to first cue?';

  @override
  String get practiceNextFromLastBody =>
      'You\'re on the last cue. Return to the first cue?';

  @override
  String get practiceGoToFirstCue => 'Go to first cue';

  @override
  String get practiceVideoOpenError =>
      'The selected video could not be opened for practice.';

  @override
  String get practiceAudioLoading => 'Loading audio…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Loading audio $percent%';
  }

  @override
  String get practiceAudioError => 'Could not load audio. Please try again.';

  @override
  String get compareRecordYourVersion => 'Record your version';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Transcription language: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Open iPhone Settings';

  @override
  String get comparePauseAttempt => 'Pause Attempt';

  @override
  String get comparePlayAttempt => 'Play Attempt';

  @override
  String get compareYourTranscribedAttempt => 'Your transcribed attempt';

  @override
  String get compareHighlightHint =>
      'Words that Bantera recognised differently are highlighted.';

  @override
  String get compareUncertainHint =>
      'Dotted words were recognised but Bantera wasn\'t sure — check your pronunciation.';

  @override
  String get compareTryAgain => 'Try Again';

  @override
  String get compareDone => 'Done';

  @override
  String get compareStatusTranscribing =>
      'Transcribing your attempt on iPhone…';

  @override
  String get compareStatusRecording => 'Recording… Tap again to stop.';

  @override
  String get compareStatusSavedAttempt =>
      'Showing a saved attempt for this cue. You can replay it or try again.';

  @override
  String get compareStatusReplayOrRetry =>
      'You can replay this attempt or try the cue again.';

  @override
  String get compareStatusTapToRecord =>
      'Tap to start recording your version of this cue.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera could not start recording right now.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera could not access the recorded audio.';

  @override
  String get compareNoTranscriptGenerated =>
      'No transcript could be generated for this attempt. Try again closer to the microphone.';

  @override
  String get compareRecentAttempts => 'Recent attempts';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera keeps your attempts on this iPhone so you can review progress on the same cue.';

  @override
  String compareMatchedCount(int count) {
    return '$count matched';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count different';
  }

  @override
  String compareMissingCount(int count) {
    return '$count missing';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count unclear';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Microphone access is turned off for Bantera. Open iPhone Settings > Bantera > Microphone and enable it to record your own version.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'This iPhone is currently restricting microphone access for Bantera. Check Screen Time, device management, or system settings to enable it.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Microphone permission is required to record your own version. If you dismissed the prompt before, open iPhone Settings > Bantera > Microphone and enable it.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Speech Recognition access is turned off for Bantera. Open iPhone Settings > Bantera > Speech Recognition and enable it to compare your recording.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'This iPhone is currently restricting Speech Recognition for Bantera. Check Screen Time, device management, or system settings to enable it.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Speech Recognition is not available on this iPhone right now.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Speech Recognition is not available for this practice language on this iPhone.';

  @override
  String get comparePlayAttemptTooltip => 'Play attempt';

  @override
  String get comparePauseAttemptTooltip => 'Pause attempt';

  @override
  String get createWhatToday => 'What would you like to do today?';

  @override
  String get createPracticeVideo => 'Practice Video';

  @override
  String get createYourMedia => 'Your Media';

  @override
  String get createTryAgain => 'Try Again';

  @override
  String get createUploadedVideosEmptyHint =>
      'Your uploaded videos will show up here so you can reopen them and practice cue by cue.';

  @override
  String get createUploadingTips => 'Uploading Tips';

  @override
  String get createUploadingTipsBody =>
      'Keep your audio under 3 minutes for the best engagement. Clear subtitles are generated automatically!';

  @override
  String get createOnThisIphone => 'On This iPhone';

  @override
  String get createLocalVideosEmptyHint =>
      'Videos you practice locally will be saved on this iPhone so you can reopen them later without retranscribing.';

  @override
  String get createOnDeviceBadge => 'On Device';

  @override
  String get createSignInToLoadVideos =>
      'Sign in again to load your uploaded videos.';

  @override
  String createVideoMetaCues(int count) {
    return '$count cues';
  }

  @override
  String get createPublicBadge => 'Public';

  @override
  String get createPrivateBadge => 'Private';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => 'Delete Saved Video?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera will remove \"$title\" from this iPhone and delete its saved transcript cues.';
  }

  @override
  String get createDeleteMediaTitle => 'Delete media?';

  @override
  String createDeleteMediaBody(String title) {
    return 'This will permanently delete \"$title\" and its transcript. This cannot be undone.';
  }

  @override
  String get removeFromListTitle => 'Remove from list?';

  @override
  String get removeFromListBody =>
      'This will be removed from the list and cannot be undone.';

  @override
  String get editProfileChangeImage => 'Change Profile Image';

  @override
  String get editProfileUploading => 'Uploading…';

  @override
  String get editProfileNameLabel => 'Name';

  @override
  String get editProfileNameHint => 'How should Bantera show your name?';

  @override
  String get editProfileSaveNameButton => 'Save Name';

  @override
  String get editProfileSaving => 'Saving…';

  @override
  String get editProfileLanguagesSection => 'Languages';

  @override
  String get editProfileMyNativeLanguage => 'My Native Language';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Your native or first language';

  @override
  String get editProfileLearningLanguage => 'Learning Language';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'The language you want to practice';

  @override
  String get editProfileImageUpdated => 'Profile image updated.';

  @override
  String get editProfileNameUpdated => 'Name updated.';

  @override
  String get editProfileEnterName => 'Enter a name.';

  @override
  String get editProfileNameMaxLength => 'Use 80 characters or fewer.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Could not load language list.';

  @override
  String get languagePickerNone => 'None';

  @override
  String get languagePickerClearSelection => 'Clear selection';

  @override
  String get languagePickerNoMatchingLanguages => 'No languages found.';

  @override
  String languagePickerTotals(int languages, int accents) {
    String _temp0 = intl.Intl.pluralLogic(
      languages,
      locale: localeName,
      other: '$languages languages',
      one: '1 language',
    );
    String _temp1 = intl.Intl.pluralLogic(
      accents,
      locale: localeName,
      other: '$accents accents',
      one: '1 accent',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Native language cleared.';

  @override
  String get editProfileLearningLanguageCleared => 'Learning language cleared.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Native language set to $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Learning language set to $language.';
  }

  @override
  String get profileLanguageSettings => 'Language Settings';

  @override
  String get profileLearningLabel => 'Learning';

  @override
  String get profileNotSet => 'Not set';

  @override
  String get uploadedDetailYourAudio => 'Your Audio';

  @override
  String get uploadedDetailYourVideo => 'Your Video';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Delete audio?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'This will permanently delete the audio and its transcript. This cannot be undone.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Delete video?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'This will permanently delete the video and its transcript. This cannot be undone.';

  @override
  String get uploadedDetailAiGenerated => 'AI Generated';

  @override
  String get uploadedDetailFileSize => 'File size';

  @override
  String get uploadedDetailResolution => 'Resolution';

  @override
  String get uploadedDetailResolutionUnknown => 'Unknown';

  @override
  String get uploadedDetailTranscribing => 'Transcribing…';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'No transcript cues are available yet.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Your uploaded practice clip with $count transcript cues.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Transcription failed. Using estimated cues.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'The transcription returned no cues.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Your Upload';

  @override
  String get aiGenLeaveTitle => 'Leave this page?';

  @override
  String get aiGenLeaveBody =>
      'Audio is still being generated. Leaving now will cancel the process.';

  @override
  String get aiGenStay => 'Stay';

  @override
  String get aiGenLeave => 'Leave';

  @override
  String get aiGenLoadingTitle => 'Creating your audio…';

  @override
  String get aiGenLoadingSubtitle => 'This may take up to a minute.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Preparing on-device speech model';

  @override
  String get aiGenStepWritingDialogue => 'Writing dialogue';

  @override
  String get aiGenStepGeneratingAudio => 'Generating audio';

  @override
  String get aiGenStepAligningAudio => 'Aligning audio';

  @override
  String get aiGenStepTranscribing => 'Transcribing';

  @override
  String get aiGenStepCorrectingTranscript => 'Correcting transcript';

  @override
  String get aiGenLanguageSection => 'Language';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Set your learning language to enable generation';

  @override
  String get aiGenLoadingLanguage => 'Loading language…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'Language \"$language\" is not supported for generation.';
  }

  @override
  String get aiGenScenarioSection => 'Scenario';

  @override
  String get aiGenScenarioOptionalHint =>
      'Optional — leave unselected for a random scenario.';

  @override
  String get aiGenCustomScenarioHint => 'Describe your scenario…';

  @override
  String get aiGenDurationSection => 'Duration';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get aiGenGenerateButton => 'Generate';

  @override
  String get aiGenOwnershipNotice =>
      'Audio you generate here becomes Bantera community content — shared publicly as practice material for all learners.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Share this audio as Bantera community content';

  @override
  String get aiGenOwnershipConfirmTitle => 'Share as community content?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Cancel';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Generate';

  @override
  String get aiGenFooterNotice =>
      'AI will write a two-speaker dialogue and synthesise it as audio. The result will be saved as a public practice audio.';

  @override
  String get aiScenarioCoffeeShop => 'Coffee shop';

  @override
  String get aiScenarioLatestNews => 'Latest News';

  @override
  String get aiScenarioAirportReunion => 'Airport reunion';

  @override
  String get aiScenarioGroceryStore => 'Grocery store';

  @override
  String get aiScenarioDoctorVisit => 'Doctor visit';

  @override
  String get aiScenarioJobInterview => 'Job interview';

  @override
  String get aiScenarioNewNeighbour => 'New neighbour';

  @override
  String get aiScenarioTechSupport => 'Tech support';

  @override
  String get aiScenarioBirthdaySurprise => 'Birthday surprise';

  @override
  String get aiScenarioGymTips => 'Gym tips';

  @override
  String get aiScenarioWeatherSmalltalk => 'Weather small talk';

  @override
  String get aiScenarioRestaurantOrder => 'Restaurant order';

  @override
  String get aiScenarioBookRecommendation => 'Book recommendation';

  @override
  String get aiScenarioBusDelay => 'Bus delay';

  @override
  String get aiScenarioMovieDebate => 'Movie debate';

  @override
  String get aiScenarioCustom => 'Custom…';

  @override
  String get errorNetworkUnreachable =>
      'Could not connect to Bantera. Check your internet connection.';

  @override
  String get errorNetworkCellularBlocked =>
      'Mobile data is turned off for Bantera. In Settings, open Bantera and turn on Mobile Data, or connect to Wi-Fi.';

  @override
  String get errorTlsConnection => 'Could not establish a secure connection.';

  @override
  String get settingsRateAppPrompt =>
      'Enjoying Bantera? A quick rating on the App Store means a lot to us.';

  @override
  String get settingsRateAppButton => 'Rate on the App Store';

  @override
  String get settingsSharePrompt =>
      'Know someone learning a language? Share Bantera with them.';

  @override
  String get settingsShareButton => 'Share Bantera';

  @override
  String get settingsContactButton => 'Contact us';

  @override
  String get localVideoDescription =>
      'Choose a video from Photos, pick the spoken language, then let iPhone transcribe it in the background before cue-by-cue practice.';

  @override
  String get localVideoStep1Title => '1. Choose video';

  @override
  String get localVideoChooseFromPhotos => 'Choose from Photos';

  @override
  String get localVideoChooseDifferent => 'Choose a Different Video';

  @override
  String get localVideoSelectedFileLabel => 'Selected file';

  @override
  String get localVideoSizeLabel => 'Size';

  @override
  String get localVideoDurationLabel => 'Duration';

  @override
  String get localVideoLongVideoWarning =>
      'This video is longer than 3 minutes, so Bantera may need longer to prepare the transcript and translation.';

  @override
  String get localVideoStep2Title => '2. Transcription language';

  @override
  String get localVideoChooseLanguagePlaceholder =>
      'Choose the spoken language';

  @override
  String get localVideoLanguageHint =>
      'Bantera remembers your last language choice and keeps transcription hidden by default once practice starts.';

  @override
  String get localVideoStep3Title => '3. Practice';

  @override
  String get localVideoPreparing => 'Preparing...';

  @override
  String get localVideoPracticeHint =>
      'Bantera transcribes on device first, then opens the cue-by-cue listening page without uploading anything.';

  @override
  String get localVideoStatusLongVideo =>
      'This is a longer video, so Bantera may need extra time to transcribe and prepare it.';

  @override
  String get localVideoStatusTranscribing =>
      'Transcribing on device and preparing practice cues...';

  @override
  String get localVideoStatusSaving =>
      'Saving this video to your on-device practice library...';

  @override
  String get localVideoStatusTranslationLong =>
      'Transcription finished. Bantera is also preparing translation for your saved language, so this longer video may take a bit more time.';

  @override
  String get localVideoStatusTranslation =>
      'Transcription finished. Preparing translation for your saved language...';

  @override
  String get localVideoPickerTitle => 'Choose Audio Language';

  @override
  String get savedCuesTitle => 'Saved Cues';

  @override
  String get savedCuesEmpty =>
      'No saved cues yet. Tap the bookmark icon while practicing to save a cue.';

  @override
  String get savedCuesDeleteTooltip => 'Remove saved cue';

  @override
  String get savedCuesDeleteConfirmTitle => 'Remove this cue?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'This cue will be removed from your saved list.';

  @override
  String get savedCuesDeleteAllTooltip => 'Delete all saved cues';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'Delete all saved cues?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'All saved cues will be permanently removed.';

  @override
  String get updateAlertTitle => 'Update Available';

  @override
  String get updateAlertMessage =>
      'A new version of Bantera is available. Update now to get the latest features and improvements.';

  @override
  String get updateCurrentVersionLabel => 'Current version';

  @override
  String get updateAppStoreVersionLabel => 'App Store version';

  @override
  String get updateAlertUpdate => 'Update';

  @override
  String get updateAlertLater => 'Later';

  @override
  String get checkForUpdateButton => 'Check for Updates';

  @override
  String get upToDateAlertTitle => 'Up to Date';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version is the latest version.';
  }

  @override
  String get sectionSupport => 'Support';

  @override
  String get permissionActionAllow => 'Allow';

  @override
  String get audioLevelBeginner => 'Beginner';

  @override
  String get audioLevelIntermediate => 'Intermediate';

  @override
  String get audioLevelAdvanced => 'Advanced';

  @override
  String get audioLevelAll => 'All levels';

  @override
  String get audioLevelSelect => 'Select level';

  @override
  String get audioLevelSection => 'Level';

  @override
  String get audioLevelRequired => 'Select a level before generating audio.';

  @override
  String get wordActivityTitle => 'My Achievements';

  @override
  String get wordActivityToday => 'Today';

  @override
  String get wordActivityThisWeek => 'This week';

  @override
  String get wordActivityTotal => 'Total';

  @override
  String get wordActivityListened => 'Words listened';

  @override
  String get wordActivitySpoken => 'Words spoken';

  @override
  String get wordActivityHint =>
      'Estimated from transcripts. Replays count again.';

  @override
  String get dailyGoalTitle => 'Daily goal';

  @override
  String get dailyGoalSet => 'Set daily goal';

  @override
  String get dailyGoalEdit => 'Edit goal';

  @override
  String get dailyGoalChoose => 'Choose your daily goal';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes min / day';
  }

  @override
  String get dailyGoalHourPreset => '1 h / day';

  @override
  String get dailyGoalCustom => 'Custom';

  @override
  String get dailyGoalListeningTarget => 'Listening words per day';

  @override
  String get dailyGoalSpeakingTarget => 'Speaking words per day';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'About $minutes min';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'About $minutes min in total';
  }

  @override
  String get dailyGoalTimeHint =>
      'Estimates use 120 listening words and 60 speaking words per minute. Pauses and your pace may take longer. Goals are saved on this device for your account.';

  @override
  String get dailyGoalValidation =>
      'Enter a whole number from 0 to 100,000. Set 0 for no requirement.';

  @override
  String get dailyGoalRemove => 'Remove goal';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Remove your daily goal and its reminders? Your word counts will stay saved.';

  @override
  String get dailyGoalReached => 'Today’s goals reached';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target words';
  }

  @override
  String get dailyGoalSaveFailed =>
      'Could not save your goal. Please try again.';

  @override
  String get wordActivityShare => 'Share';

  @override
  String get wordActivityPreview => 'Preview';

  @override
  String wordActivityShareHeading(String language) {
    return 'Say it.\nOut loud.';
  }

  @override
  String get wordActivitySavePhotos => 'Save to Photos';

  @override
  String get wordActivitySaved => 'Saved to Photos';

  @override
  String get wordActivitySaveFailed =>
      'Could not save the image. Please try again.';

  @override
  String get wordActivityShareFailed =>
      'Could not share the image. Please try again.';

  @override
  String get wordActivityPhotoPermission =>
      'Allow Bantera to add photos in Settings, then try again.';

  @override
  String get wordActivityScanToJoin => 'Scan to practise';

  @override
  String get dailyGoalNoRequirement => 'No goal requirement';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Learning $language';
  }

  @override
  String get wordActivityLegacyLabel => 'Earlier activity (language unknown)';

  @override
  String get saveLabel => 'Save';

  @override
  String get wordActivityShareToNativeGroup => 'Share to native group';

  @override
  String get wordActivitySentToGroup => 'Shared to the group';

  @override
  String get dailyGoalNotificationLabel => 'Daily goal reminder';

  @override
  String get dailyGoalNotificationHint =>
      'Remind me when my daily goals are unfinished. Uses my timezone.';

  @override
  String get dailyGoalReminderTitle => 'A little more practice today';

  @override
  String get dailyGoalReminderBody =>
      'Your daily goals are still unfinished. Keep listening and speaking.';

  @override
  String get dailyGoalNotificationTime => 'Reminder time';

  @override
  String get dailyGoalRepeatLabel => 'Repeat';

  @override
  String get dailyGoalRepeatNever => 'Never';

  @override
  String get dailyGoalRepeatEveryDay => 'Every day';

  @override
  String get dailyGoalRepeatWeekdays => 'Weekdays';

  @override
  String get dailyGoalRepeatWeekends => 'Weekends';

  @override
  String get dailyGoalRepeatOnceHint =>
      'One reminder at the next chosen time, without repeating.';

  @override
  String get discoverAllAccents => 'All accents';

  @override
  String get wordActivityShareToday => 'Today’s practice';

  @override
  String get wordActivityShareSpokenToday => 'Today I spoke';

  @override
  String wordActivityShareWordUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'words',
      one: 'word',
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
      other: 'Also listened to $countString words',
      one: 'Also listened to $countString word',
    );
    return '$_temp0';
  }

  @override
  String get wordActivityShareEncouragement => 'Every word you say counts.';

  @override
  String get wordActivityShareInvitation => 'Practice together. Speak freely.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heard $progress words today',
      one: 'Heard $progress word today',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heard $progress words this week',
      one: 'Heard $progress word this week',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heard $progress words in total',
      one: 'Heard $progress word in total',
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
      other: 'Said $progress words today',
      one: 'Said $progress word today',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Said $progress words this week',
      one: 'Said $progress word this week',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Said $progress words in total',
      one: 'Said $progress word in total',
    );
    String _temp3 = intl.Intl.selectLogic(period, {
      'today': '$_temp0',
      'week': '$_temp1',
      'other': '$_temp2',
    });
    return '$_temp3';
  }

  @override
  String get wordActivityListening => 'Listening';

  @override
  String get wordActivitySpeaking => 'Speaking';

  @override
  String get wordActivityTrend => 'Practice over time';

  @override
  String get wordActivitySevenDays => '7 days';

  @override
  String get wordActivityThirtyDays => '30 days';

  @override
  String get wordActivityWords => 'Words';

  @override
  String get wordActivityTrendEmpty =>
      'No practice recorded in this period yet.';

  @override
  String get wordActivityAllTime => 'All time';

  @override
  String get profileLibraryTitle => 'Your practice library';

  @override
  String get practiceHistoryTitle => 'Practice History';

  @override
  String get practiceHistorySubtitle =>
      'See your progress and pick up where you left off';

  @override
  String get profileSavedMediaSubtitle => 'Your collection of audio and video';

  @override
  String get profileSavedCuesSubtitle => 'Revisit phrases you want to practise';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$completed/$total cues heard';
  }

  @override
  String get practiceHistoryEmpty => 'Your next practice starts here';

  @override
  String get practiceHistoryDeviceNote =>
      'Practice a lesson to see your progress here. History is saved on this device.';

  @override
  String get practiceHistoryRemoveBody =>
      'Remove this lesson from history and reset its progress and resume point? Your saved media, saved cues and word totals will stay.';

  @override
  String get practiceHistoryUnavailable =>
      'This media is no longer on this device. You can remove it from history.';

  @override
  String get aiSavedDialogues => 'Saved dialogues';

  @override
  String get aiSaveDialogue => 'Save dialogue';

  @override
  String get aiSaveDialogueConfirmTitle => 'Save this dialogue?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'You can return to this message from Saved dialogues.';

  @override
  String get aiUnsaveDialogue => 'Unsave dialogue';

  @override
  String get aiSavedDialoguesEmpty => 'No saved dialogues yet';

  @override
  String get aiDialogueYou => 'You';

  @override
  String get aiClearHistory => 'Clear chat';

  @override
  String get aiClearHistoryBody =>
      'Delete this device’s AI messages, audio and conversation memory? This ends the current call. Your learning library, profile and scheduled callbacks stay unchanged.';

  @override
  String get aiLocalHistory =>
      'Received AI chat history stays on this device. Relevant context is sent to AI to reply. Reminder schedules and notes are stored on the server. Voice reminder audio is stored temporarily until received or cancelled, for up to seven days.';

  @override
  String get aiSayingGoodbye => 'Saying goodbye';

  @override
  String get aiSend => 'Send';

  @override
  String get aiPlayAudio => 'Play audio';

  @override
  String get aiWelcome =>
      'Your language practice partner. Send a voice message or start a nine-minute audio call.';

  @override
  String get aiChatSubtitle => 'Voice messages and audio calls';

  @override
  String get aiRecordVoiceMessage => 'Record a voice message';

  @override
  String get aiPrivacyNotice => 'Privacy notice';

  @override
  String get aiUsageTitle => 'How to Use';

  @override
  String get aiUsageBody =>
      'Hold the voice button and release to send, or tap the microphone to record. Recordings send automatically after 3 minutes. Bantera AI helps you practise speaking and listening in your learning language and accent.\n\nTap the phone for a 9-minute audio call. AI greets you first. Tap Translate on a message whenever you need help.\n\nAsk “Call me in 10 minutes to remind me to practise English,” or give a specific time. Include what you want to be reminded about. If you only give a time, AI will ask what the reminder is for before scheduling.\n\nFor callbacks, enable call notifications on your iPhone and keep an internet connection. Answer the incoming call to hear your reminder; delivery may be delayed.\n\nAsk “Remind me in 10 minutes to practise” for a voice message. Say “Call me” only if you want a call. Times below use your current timezone. Recent reminders stay here for seven days.\n\nReceived AI chat history stays on this device. Relevant context is sent to AI to reply. Reminder schedules and notes are stored on the server. Voice reminder audio is stored temporarily until received or cancelled, for up to seven days.';

  @override
  String get aiCallConfirmTitle => 'Start an audio call?';

  @override
  String get aiCallConfirmBody =>
      'Talk with Bantera AI for up to 9 minutes. It will greet you first.';

  @override
  String get aiCallConfirmStart => 'Start call';

  @override
  String get aiReplying => 'Bantera AI is replying…';

  @override
  String get aiRemindersTitle => 'Reminders';

  @override
  String get aiReminderMessage => 'Voice message';

  @override
  String get aiReminderCall => 'Audio call';

  @override
  String get aiReminderEmpty => 'No reminders yet';

  @override
  String get aiReminderCancelTitle => 'Cancel this reminder?';

  @override
  String get aiReminderPending => 'Scheduled';

  @override
  String get aiReminderPreparing => 'In progress';

  @override
  String get aiReminderReady => 'Ready';

  @override
  String get aiReminderDelivered => 'Delivered';

  @override
  String get aiReminderCancelled => 'Cancelled';

  @override
  String get aiReminderMissedCall => 'Missed call';

  @override
  String get aiReminderNoAnswerRecorded => 'No answer recorded';

  @override
  String get aiReminderFailed => 'Not delivered';

  @override
  String get aiReminderScheduleHelp =>
      'Ask “Remind me in 10 minutes to practise” for a voice message. Say “Call me” only if you want a call. Times below use your current timezone. Recent reminders stay here for seven days.';

  @override
  String get aiReplyInterrupted => 'Reply interrupted.';

  @override
  String get aiWebSearching => 'Searching the web…';

  @override
  String get aiWebUnavailable => 'Search unavailable';

  @override
  String get aiWebSources => 'Sources';

  @override
  String get aiWebSearchHelp =>
      'You can ask Bantera AI to search the web. Searches run on this device: queries go to DuckDuckGo, and result excerpts go to AI. Tap a source to open it. Search may sometimes be unavailable.';

  @override
  String get aiImages => 'Images';

  @override
  String get aiImagesSearching => 'Finding pictures…';

  @override
  String get aiImagesUnavailable => 'Pictures unavailable. Try again later.';

  @override
  String get aiImageShare => 'Save or share image';

  @override
  String get aiImagesHelp =>
      'Image searches run on this device. You can also attach up to 4 images to a voice message from Camera, Photos or Files. Attached images and voice are sent through Bantera to the AI for processing; Bantera does not store these images on its servers. Copies stay in this device’s chat history. Tap an image to enlarge it. Web images include source links for usage rights.';

  @override
  String get aiImagesRights => 'Check source for usage rights';

  @override
  String get vocabTitle => 'Vocabulary';

  @override
  String get vocabAdd => 'Add a word';

  @override
  String get vocabEdit => 'Edit word';

  @override
  String get vocabRemove => 'Remove this word?';

  @override
  String get vocabWord => 'Word or phrase';

  @override
  String get vocabMeaning => 'Short meaning';

  @override
  String get vocabExample => 'Example (optional)';

  @override
  String get vocabRequired => 'Please fill in this field.';

  @override
  String get vocabSaved => 'words saved';

  @override
  String get vocabDue => 'Due for review';

  @override
  String get vocabAll => 'All words';

  @override
  String get vocabNewest => 'Newest first';

  @override
  String get vocabOldest => 'Oldest first';

  @override
  String get vocabLearned => 'Added';

  @override
  String get vocabReviewed => 'Reviewed';

  @override
  String get vocabMarkReviewed => 'Mark as reviewed';

  @override
  String get vocabSearch => 'Search words or meanings';

  @override
  String get vocabEmpty => 'Your next word starts here';

  @override
  String get vocabNoMatches => 'No matching words';

  @override
  String get vocabDuplicate => 'This word is already saved.';

  @override
  String get vocabHelp =>
      'Ask Bantera AI to save a word, explain your latest word or revise your vocabulary. You can also add and edit words here.';

  @override
  String get vocabPrivacy =>
      'Saved only on this device. Requested vocabulary is shared with AI to help it reply. Clearing chat history keeps your vocabulary.';

  @override
  String get aiKeysTitle => 'AI key preference';

  @override
  String get aiKeysDescription =>
      'Applies to Google lessons and voice chats. Changes affect new requests. Your administrator manages access and the key.';

  @override
  String get aiKeysRegular => 'Regular keys only';

  @override
  String get aiKeysFallback => 'Use paid key as fallback';

  @override
  String get aiKeysPaidOnly => 'Paid key only';

  @override
  String get aiAttachImages => 'Attach images';

  @override
  String get aiAttachmentHint =>
      'Add up to 4 images, then record a voice message.';

  @override
  String get aiAttachmentLocked =>
      'Images are locked while recording. Cancel to change them.';

  @override
  String get aiAttachmentError =>
      'Could not add this image. Try a smaller photo or another image.';

  @override
  String get aiCamera => 'Camera';

  @override
  String get aiPhotos => 'Photos';

  @override
  String get aiFiles => 'Files';

  @override
  String get aiRemoveImage => 'Remove image';

  @override
  String get aiConsentTitle => 'Allow AI data sharing?';

  @override
  String get aiConsentIntro =>
      'With your permission, Bantera sends the following data through its servers to these AI providers for the features you use.';

  @override
  String get aiConsentGoogle =>
      'For conversations, lessons and reminders: your voice audio, transcripts, attached images, prompts, relevant chat history and summaries, name, language and level preferences, practice activity, saved lessons and phrases, requested vocabulary, time zone, and reminder details. Google uses this data to understand your input and generate personalised replies, lesson text and speech. Google may also use data from unpaid processing for product improvement and human review. Do not share sensitive or confidential information.';

  @override
  String get aiConsentCloudflare =>
      'For avatars: your name, selected gender and language preferences. For lesson covers: the lesson title and language. Cloudflare uses this data to generate images.';

  @override
  String get aiConsentChoice =>
      'Only the data needed for the feature is sent. Choose Not now to keep using features that do not need AI. You can turn off future sharing on this device in Settings > AI data sharing.';

  @override
  String get aiConsentPolicy => 'Privacy Policy';

  @override
  String get aiConsentDecline => 'Not now';

  @override
  String get aiConsentAgree => 'Agree and continue';

  @override
  String get aiConsentSettings => 'AI data sharing';

  @override
  String get aiConsentEnabled => 'AI data sharing is allowed on this device.';

  @override
  String get aiConsentDisabled => 'AI data sharing is off on this device.';

  @override
  String get aiConsentRevoke => 'Turn off AI sharing';

  @override
  String get aiConsentExistingRequests =>
      'Requests already sent may finish. Scheduled reminders may still run; manage and cancel them below. Turning off sharing does not delete data already sent.';

  @override
  String get aiConsentSaveFailed =>
      'Your choice could not be saved. Please try again.';

  @override
  String get aiConsentSearch =>
      'If you use AI web or image search, queries are also sent to Microsoft Bing, DuckDuckGo or Wikimedia Commons, and results may be shared with Google.';

  @override
  String get navPractice => 'Practice';

  @override
  String get quickInstruction => 'Listen, then say your reply.';

  @override
  String get quickPreparing => 'Preparing your practice…';

  @override
  String get quickPreparingHint =>
      'A short conversation is on its way. We’ll prepare the next ones while you practise.';

  @override
  String get quickCue1 => 'Cue 1 · Listen';

  @override
  String get quickCue2 => 'Cue 2 · Your reply';

  @override
  String get quickSpeakHint =>
      'Tap to start and tap again to check, or hold while speaking and release to check.';

  @override
  String get quickSpeak => 'Tap or hold to answer';

  @override
  String get quickChecking => 'Listening to your answer…';

  @override
  String get quickCorrect => 'That reply fits. Nicely done.';

  @override
  String get quickIncorrect => 'Try the other reply.';

  @override
  String get quickUnclear => 'I couldn’t hear clearly. Please try again.';

  @override
  String get quickNext => 'Next practice';

  @override
  String get quickAgain => 'Say it again';

  @override
  String get quickUnavailable =>
      'Practice is taking a little longer. Please try again.';

  @override
  String get quickStart => 'Start practising';

  @override
  String get quickChooseLanguage =>
      'Choose a learning language in Edit Profile.';

  @override
  String get quickCallActive => 'Finish your call before practising.';

  @override
  String get goalCelebrationMessage =>
      'You made time for your language today. Every word counts.';

  @override
  String get goalCelebrationContinue => 'Keep practising';

  @override
  String get quickHeard => 'What we heard';

  @override
  String get quickCompareReply => 'Compare with this reply';

  @override
  String get quickDifferenceHint =>
      'Highlights show differences or uncertain words, not proven pronunciation errors.';

  @override
  String get quickRecognitionNote => 'Speech recognition can make mistakes.';

  @override
  String get quickLevelsLink => 'How levels work?';

  @override
  String get quickLevelsIntro =>
      'Each language starts at A0. Your level adjusts automatically as you practise.';

  @override
  String get quickLevelsWindow =>
      'After 12 scored exercises at your current level, we review your latest 12 results.';

  @override
  String get quickLevelsUp => '10–12 correct: pass this level.';

  @override
  String get quickLevelsStay => '5–9 correct: stay at this level.';

  @override
  String get quickLevelsDown => '0–4 correct: move down one level.';

  @override
  String get quickLevelsScoring =>
      'Only your first clear answer to each exercise counts. Unclear recordings and skipped exercises do not count.\n\nA1–C2: Exercises with translation do not count toward level changes. Unassisted results count when you move to the next practice.';

  @override
  String get quickLevelsReset =>
      'After a level change, a new set of 12 begins. A0 is the lowest level and C2 the highest.';

  @override
  String get quickSkipTitle => 'Skip this practice?';

  @override
  String get quickSkipMessage =>
      'You haven’t completed this exercise correctly yet. Move to the next one?';

  @override
  String get quickSkipAction => 'Skip practice';

  @override
  String get quickSetGoal => 'Set goal';

  @override
  String get quickShowTranslation => 'Show translation';

  @override
  String get quickTranslationHint =>
      'Showing translation excludes this exercise from level changes.';

  @override
  String get quickTranslationExcluded =>
      'Translation used · This exercise won’t change your level.';

  @override
  String get quickCompletedToday => 'Completed today';

  @override
  String get quickChooseLevel => 'Choose practice level';

  @override
  String quickCurrentLevel(String level) {
    return 'Current level: $level';
  }

  @override
  String get quickLevelLocked => 'Level not reached yet';

  @override
  String quickSwitchLevel(String level) {
    return 'Practise at $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Reach $level through practice to unlock it. Your current level is $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Your $current level and progress stay saved. Easier practice does not affect level changes. You can return to $current at any time.';
  }

  @override
  String get quickReturnLevelBody =>
      'Continue at your current level. Answers without translation will count towards level changes again.';

  @override
  String quickReviewMode(String level) {
    return 'Review · Current level: $level';
  }

  @override
  String get quickA0Label => 'Starting from zero';

  @override
  String get quickA0Description =>
      'A0 is Bantera’s beginner stage before A1, inspired by Pre-A1. It is not an official CEFR level. Start with single words and short everyday expressions.';

  @override
  String get quickA0Hint =>
      'Listen to the examples and their meanings, then try a reply. A0 includes learning support; your first clear answer counts.';

  @override
  String get quickSave => 'Save practice';

  @override
  String get quickUnsave => 'Remove from saved';

  @override
  String get quickSaved => 'Saved practice';

  @override
  String get quickSavedEmpty =>
      'No saved practice yet. Choose “Save practice” from the … menu during practice.';

  @override
  String get quickSavedDeviceNote =>
      'Saved on this device for your account. Listen to the question and replies again. Audio requires an internet connection.';

  @override
  String get quickSavedError =>
      'Could not update saved practice. Please try again.';

  @override
  String get leaderboardTitle => 'Speaking leaderboard';

  @override
  String get leaderboardScope => 'Last 30 days';

  @override
  String get leaderboardYourPosition => 'Your position';

  @override
  String get leaderboardSpokenWords => 'spoken words';

  @override
  String get leaderboardOpen => 'View leaderboard';

  @override
  String get leaderboardError => 'Could not refresh rankings. Try again.';

  @override
  String get leaderboardLearner => 'Learner';

  @override
  String get leaderboardYou => 'You';

  @override
  String get leaderboardRefresh => 'Refresh';

  @override
  String get leaderboardLoading => 'Loading rankings';

  @override
  String get leaderboardEncouragement =>
      'Every conversation counts. Keep growing at your own pace.';

  @override
  String get leaderboardUpdate =>
      'Updated rankings are ready. Refresh when you’re ready.';

  @override
  String get leaderboardEmpty =>
      'No speaking activity yet. A conversation is a great place to start.';

  @override
  String get leaderboardNoActivity =>
      'Speak in Practice or Chats to earn a position.';

  @override
  String get leaderboardFootnote =>
      'Equal totals share a rank. Today and the previous 29 days, in UTC. Offline words appear after syncing.';

  @override
  String get leaderboardLegacy =>
      'Earlier activity keeps its originally recorded calendar date. New activity uses UTC.';

  @override
  String get leaderboardLoadMore => 'Load more';

  @override
  String quickLevelUpTitle(String level) {
    return 'You reached $level';
  }

  @override
  String get quickLevelUpBody =>
      'Your listening and speaking practice is paying off. Keep building your confidence, one conversation at a time.';

  @override
  String get quickTranslationLanguageLabel => 'Translation language';

  @override
  String get quickTranslationLanguageBody =>
      'Choose the translation language for this learning language. We’ll remember your choice on this device.';

  @override
  String get quickTranslationFallbackBody =>
      'Translation into your native language is unavailable for this learning language. Choose another language. We’ll remember it for this learning language on this device.';

  @override
  String get quickTranslationDownloadTitle => 'Download translation languages?';

  @override
  String get quickTranslationDownloadBody =>
      'Your phone needs translation language files. An internet connection is required to download them.';

  @override
  String get quickTranslationPreparing => 'Preparing translation languages…';

  @override
  String get quickTranslationChoosePrompt =>
      'Choose a translation language to continue.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Download translation languages to continue.';

  @override
  String practiceExplainTitle(String word) {
    return 'Explain “$word” with Bantera AI?';
  }

  @override
  String get practiceExplainAction => 'Ask AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Explain “$word” in this sentence: $sentence';
  }

  @override
  String get aiVideosSearching => 'Finding videos…';

  @override
  String get aiVideosUnavailable => 'No videos found. Try again later.';

  @override
  String get aiPlayVideo => 'Play video';

  @override
  String get aiVideoEmbedUnavailable =>
      'This video cannot play here. Open it in the browser.';

  @override
  String get aiOpenVideoBrowser => 'Open in browser';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Playback speed: $speed×. Tap to change.';
  }

  @override
  String get quickPauseAudio => 'Pause audio';

  @override
  String get quickResumeAudio => 'Resume audio';

  @override
  String get quickClearSavedTitle => 'Clear all saved practice?';

  @override
  String get quickClearSavedBody =>
      'Remove all saved practices for this account from this device?';

  @override
  String get practicePronunciation => 'Pronunciation';

  @override
  String get practicePronunciationPreparing => 'Preparing pronunciation…';

  @override
  String get practicePronunciationUnavailable =>
      'Pronunciation is unavailable right now.';

  @override
  String get practicePronunciationSaveFailed =>
      'Could not save the pronunciation setting.';

  @override
  String get practiceReleaseToCheck => 'Release to check';

  @override
  String get practiceTapToCheck => 'Tap to check';

  @override
  String get practiceMicStarting => 'Starting microphone…';

  @override
  String get quickLevelStateLocked => 'Locked';

  @override
  String get quickLevelPracticing => 'Practicing';

  @override
  String get quickLevelPassed => 'Passed';

  @override
  String get quickLevelStatesExplanation =>
      'Start at A0. Pass a level with at least 10 correct answers in your latest 12 scored exercises to unlock the next level. Reaching C2 unlocks it; pass the same 10-out-of-12 test to complete C2. Passed levels stay passed, even when an easier level is recommended for review.';

  @override
  String get storageTitle => 'Storage & Cache';

  @override
  String get storageMeasured => 'Stored on this device';

  @override
  String get storageClearable => 'Safe to clear';

  @override
  String get storageClear => 'Clear cache';

  @override
  String get storageKeep => 'Kept on device';

  @override
  String get storageImages => 'Photos & images';

  @override
  String get storageSnapshots => 'Leaderboard & last Practice';

  @override
  String get storageTemporaryAudio => 'Temporary Practice audio';

  @override
  String get storageAiChats => 'AI chats & recordings';

  @override
  String get storageDm => 'Direct messages & recordings';

  @override
  String get storagePractice => 'Saved Practice & downloads';

  @override
  String get storageOther => 'Settings & other local files';

  @override
  String get storageScope =>
      'Measured app files only. App installation and system-managed language models are not included. Files in use may remain cached.';

  @override
  String get storageClearExplanation =>
      'Remove replaceable cached files? Images and Practice content can download again. Your recordings, conversations, saved practices, downloads and settings will be kept.';

  @override
  String get storagePrivacy =>
      'We store data on your device where possible. AI requests, messaging, uploads and progress sync still send the data needed for those features. Clearing cache does not delete your account or server data.';

  @override
  String get storageError =>
      'Some storage could not be read or cleared. Please try again.';

  @override
  String storageManageAi(String action) {
    return 'To clear these, open the AI chat menu and choose “$action”.';
  }

  @override
  String storageManageDm(String action) {
    return 'To remove these, open the conversation menu and choose “$action”.';
  }

  @override
  String get storageManagePractice =>
      'To remove saved practices or downloads, delete the corresponding saved items.';

  @override
  String get aiClearAudioTitle => 'Audio only';

  @override
  String get aiClearAudioBody =>
      'Remove your recordings and AI audio. Keep messages, transcripts and images.';

  @override
  String get aiClearAllTitle => 'All messages and audio';

  @override
  String get aiClearAllBody =>
      'Remove this chat’s messages, transcripts, recordings and attachments.';

  @override
  String get aiKeepSummary => 'Keep the last summary';

  @override
  String get aiKeepSummaryBody =>
      'Keep the latest saved summary as AI memory. Recent messages may not be included.';

  @override
  String get aiNoSummary => 'No saved summary yet.';

  @override
  String aiClearFreed(String size) {
    return 'Estimated space freed: $size';
  }

  @override
  String get aiClearNotice =>
      'This ends any current AI call. Vocabulary and scheduled reminders stay unchanged.';

  @override
  String get clearAllLabel => 'Clear all';

  @override
  String get aiRemindersClearBody =>
      'Remove all reminders, including scheduled ones? Pending reminders will be cancelled on the server.';

  @override
  String get aiRemindersRetained =>
      'Some reminders could not be removed and remain here. A call already ringing cannot be cancelled here.';

  @override
  String get vocabClearBody =>
      'Delete all saved vocabulary words and their review progress, including words hidden by your current filter? This cannot be undone.';

  @override
  String get vocabReviewHelpTitle => 'Why review words again?';

  @override
  String get vocabReviewHelpBody =>
      'Memories fade over time. Revisiting words at spaced intervals can help you remember them longer. This is called spaced repetition.';

  @override
  String get leaderboardRollingFootnote =>
      'Periods end at the latest refresh. Times are local. Offline words appear after syncing. Older app versions may omit activity near the start and end of the period because exact times were not recorded.';

  @override
  String get leaderboardPeriodFootnote =>
      'Equal totals share a rank. Dates are in UTC. Offline words appear after syncing.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Open a direct chat with $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'This message will be removed from this device only. The other person’s copy will stay.';

  @override
  String get adminDeletePractice => 'Delete practice';

  @override
  String get adminDeleteDialogue => 'Delete dialogue';

  @override
  String get adminDeleteContentBody =>
      'Delete this content from the server for everyone? This cannot be undone. Previously downloaded copies may remain on devices.';

  @override
  String get widgetAdd => 'Add a widget';

  @override
  String get widgetSuggestionTitle => 'Keep your progress in sight';

  @override
  String get widgetSuggestionBody =>
      'See your daily goal and leaderboard position on your Home Screen.';

  @override
  String get widgetHowTo => 'How to add a widget';

  @override
  String get widgetNotNow => 'Not now';

  @override
  String get widgetHideTitle => 'Hide widget suggestion?';

  @override
  String get widgetHideBody =>
      'You can still find widget instructions in Settings.';

  @override
  String get widgetDontShowAgain => 'Don’t show again';

  @override
  String get widgetSaveFailed =>
      'Could not save your choice. Please try again.';

  @override
  String get widgetSmall => 'Small';

  @override
  String get widgetMedium => 'Medium';

  @override
  String get widgetLarge => 'Large';

  @override
  String get widgetExtraLarge => 'Extra large';

  @override
  String get widgetStepHold =>
      'On your Home Screen, touch and hold an empty area until the apps jiggle.';

  @override
  String get widgetStepEdit =>
      'Choose Edit → Add Widget. On earlier iOS or iPadOS versions, tap the + button instead.';

  @override
  String get widgetStepSearch =>
      'Search for Bantera and choose the Daily practice widget.';

  @override
  String get widgetStepAdd =>
      'Swipe to select a size, tap Add Widget, then tap Done.';

  @override
  String get widgetPreviewDescription =>
      'Actual widget preview with example progress.';

  @override
  String get widgetPreviewRetry => 'Reload preview';

  @override
  String get widgetLocalNote =>
      'You add the widget from your Home Screen. Bantera checks its configuration when you return; it does not track how often you view it.';

  @override
  String leaderboardPeriodScope(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Last $days days',
      one: 'Last $days day',
    );
    return '$_temp0';
  }

  @override
  String get leaderboardNativeLanguage => 'Native language';

  @override
  String get leaderboardLearningLanguage => 'Learning language';

  @override
  String get leaderboardIpCountry => 'IP country';

  @override
  String get practiceSpeakCorrectReply => 'Cue 2 · Speak the correct reply';

  @override
  String get practiceFirstAnswerHint => 'Say the correct reply aloud.';

  @override
  String get aiClearSavedDialoguesTitle => 'Clear all saved dialogues?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Remove all bookmarks? Your original chat messages and audio will stay in the conversation.';

  @override
  String get aiUnsaveDialogueBody =>
      'Remove this bookmark? The original message and audio will stay in the conversation.';

  @override
  String get vocabReviewScheduleTitle => 'Your review schedule';

  @override
  String get vocabReviewScheduleBody =>
      'First review: 1 day after saving.\nThen wait 3 → 7 → 14 → 30 days between reviews. After that, review every 30 days.';

  @override
  String get vocabReviewDueNote =>
      '“Due” means it’s time for your scheduled review, not that you’ve forgotten the word.';

  @override
  String get vocabReviewIllustration =>
      'Illustration, not a measure of your memory.';

  @override
  String get vocabReviewMemory => 'Memory';

  @override
  String get vocabReviewTime => 'Time';

  @override
  String get vocabReviewWith => 'With reviews';

  @override
  String get vocabReviewWithout => 'Without review';

  @override
  String get vocabReviewGotIt => 'Got it';

  @override
  String get aiClearConfirmKeepSummary =>
      'Permanently delete all messages, transcripts, recordings and attachments in this chat? The last summary will be kept. This cannot be undone.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Permanently delete all messages, transcripts, recordings, attachments and the last summary in this chat? This cannot be undone.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Delete all your recordings and AI audio in this chat? Messages, transcripts, images and the summary will stay. Deleted audio cannot be restored.';

  @override
  String get aiWaitingForReply => 'Waiting for AI…';

  @override
  String get aiCheckingVocabulary => 'Checking your vocabulary…';

  @override
  String get rolePlayPause => 'Pause';

  @override
  String get rolePlayAdjust => 'Adjust speaker turns';

  @override
  String get rolePlayAdjustHint => 'Tick each line where a new speaker starts.';

  @override
  String get rolePlayTitle => 'Role-play';

  @override
  String get rolePlayChooseRole => 'Choose your role';

  @override
  String get rolePlayChooseRoleDescription =>
      'Take turns reading the long cues. Bantera plays the other lines from the dialogue.';

  @override
  String get rolePlayFirstRole => 'Speak first';

  @override
  String get rolePlaySecondRole => 'Speak second';

  @override
  String get rolePlaySave => 'Save this recording on this device';

  @override
  String get rolePlayHistory => 'Role-play history';

  @override
  String get rolePlayEmptyHistory => 'No recordings saved for this lesson yet.';

  @override
  String get rolePlaySaving => 'Saving recording…';

  @override
  String get rolePlaySaveError => 'Couldn’t save the recording.';

  @override
  String get rolePlayReview => 'Review recording';

  @override
  String get rolePlayDeleteRecording => 'Delete this recording?';

  @override
  String get rolePlayStart => 'Start role-play';

  @override
  String get rolePlayYourTurn => 'Your turn';

  @override
  String get rolePlayPartnerTurn => 'Bantera’s turn';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Line $cue of $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent% match';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Read the whole line and match at least $percent%.';
  }

  @override
  String get rolePlaySkip => 'Skip';

  @override
  String get rolePlaySkipped => 'Skipped';

  @override
  String get rolePlayListening => 'Mic on · Speak now';

  @override
  String get rolePlayGettingReady => 'Getting ready…';

  @override
  String get rolePlayTryAgain => 'Try again';

  @override
  String get rolePlayRetryLine => 'Try the line again.';

  @override
  String get rolePlayCongratulations => 'Congratulations!';

  @override
  String get rolePlayComplete => 'Dialogue complete';

  @override
  String get rolePlayPlaybackError => 'Couldn’t play this line.';

  @override
  String get rolePlayRecognitionError =>
      'Couldn’t recognize speech. Check microphone access and try again.';

  @override
  String get rolePlayReplay => 'Play again';

  @override
  String get rolePlayFinish => 'Done';

  @override
  String get rolePlayHeard => 'Recognized speech';
}
