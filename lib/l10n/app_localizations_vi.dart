// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Luyện ngôn ngữ, từng câu một.';

  @override
  String get authContinueWithApple => 'Tiếp tục với Apple';

  @override
  String get authContinueWithGoogle => 'Tiếp tục với Google';

  @override
  String get authAppleUnavailable =>
      'Đăng nhập bằng Apple không khả dụng trên thiết bị này.';

  @override
  String get authOrSignInEmail => 'hoặc đăng nhập bằng email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Mật khẩu';

  @override
  String get authSigningIn => 'Đang đăng nhập...';

  @override
  String get authSignIn => 'Đăng nhập';

  @override
  String get authSignInWithEmail => 'Đăng nhập bằng email';

  @override
  String get validationEnterEmail => 'Nhập email của bạn.';

  @override
  String get validationValidEmail => 'Nhập email hợp lệ.';

  @override
  String get validationEnterPassword => 'Nhập mật khẩu của bạn.';

  @override
  String get onboardingTitle => 'Thiết lập hồ sơ';

  @override
  String get onboardingSubtitle =>
      'Giúp Bantera cá nhân hóa bài luyện và trò chuyện cho bạn.';

  @override
  String get onboardingNameTitle => 'Mọi người nên gọi bạn là gì?';

  @override
  String get onboardingNameSubtitle =>
      'Tên này được lấy từ tài khoản Apple của bạn (nếu có). Bạn có thể đổi ngay bây giờ.';

  @override
  String get onboardingClearName => 'Xóa tên';

  @override
  String get onboardingNativeLanguageTitle => 'Tiếng mẹ đẻ của bạn là gì?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera dùng thông tin này để dịch và xếp nhóm ngôn ngữ.';

  @override
  String get onboardingLearningLanguageTitle => 'Bạn đang học ngôn ngữ nào?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Quyết định nội dung luyện tập và nhóm học của bạn.';

  @override
  String get onboardingAvatarTitle => 'Thêm ảnh hồ sơ';

  @override
  String get onboardingAvatarSubtitle =>
      'Chọn một ảnh, hoặc tiếp tục để Bantera tạo ảnh cho bạn.';

  @override
  String get onboardingAvatarGenderTitle => 'Tạo ảnh hồ sơ';

  @override
  String get onboardingAvatarGenderBody =>
      'Chọn cách Bantera tạo ảnh hồ sơ cho bạn. Lựa chọn này không được lưu lại mà chỉ dùng để tạo ảnh này.';

  @override
  String get onboardingAvatarGenderMale => 'Nam';

  @override
  String get onboardingAvatarGenderFemale => 'Nữ';

  @override
  String get onboardingChoosePhoto => 'Chọn ảnh';

  @override
  String get onboardingChangePhoto => 'Đổi ảnh';

  @override
  String get onboardingUseGeneratedAvatar => 'Dùng ảnh đại diện được tạo';

  @override
  String get onboardingUseCurrentPhoto => 'Dùng ảnh hiện tại';

  @override
  String get onboardingChooseLanguage => 'Chọn ngôn ngữ';

  @override
  String get onboardingBack => 'Quay lại';

  @override
  String get onboardingFinish => 'Hoàn tất';

  @override
  String get onboardingLoadingProfile => 'Đang tải hồ sơ...';

  @override
  String get onboardingSavingProfile => 'Đang lưu hồ sơ...';

  @override
  String get onboardingLoadFailed => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get onboardingSearchHint => 'Tìm ngôn ngữ…';

  @override
  String get onboardingRetry => 'Thử lại';

  @override
  String get onboardingNoMatching => 'Không có ngôn ngữ phù hợp.';

  @override
  String get onboardingFailedSave => 'Không lưu được.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get sectionAppearance => 'Giao diện';

  @override
  String get sectionAccount => 'Tài khoản';

  @override
  String get sectionRateAndShare => 'Đánh giá & Chia sẻ';

  @override
  String get sectionLanguage => 'Ngôn ngữ hiển thị';

  @override
  String get sectionPermissions => 'Quyền truy cập';

  @override
  String get sectionNotifications => 'Thông báo';

  @override
  String get languageSectionSubtitle =>
      'Chọn ngôn ngữ hiển thị của ứng dụng. Chọn Hệ thống để theo cài đặt thiết bị.';

  @override
  String get themeLabel => 'Chủ đề';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeSystem => 'Hệ thống';

  @override
  String get languageEnglish => 'Tiếng Anh';

  @override
  String get languageChineseSimplified => 'Tiếng Trung (Giản thể)';

  @override
  String get languageKorean => 'Tiếng Hàn';

  @override
  String get languageJapanese => 'Tiếng Nhật';

  @override
  String get signedOutLabel => 'Đã đăng xuất';

  @override
  String get noActiveSession => 'Không có phiên Bantera nào đang hoạt động';

  @override
  String signedInWith(String provider) {
    return 'Đã đăng nhập bằng $provider';
  }

  @override
  String get editProfile => 'Sửa hồ sơ';

  @override
  String get more => 'Thêm';

  @override
  String get appPermissionsTitle => 'Quyền của ứng dụng';

  @override
  String get appPermissionsSubtitle =>
      'Xem các quyền Bantera sử dụng trên thiết bị này.';

  @override
  String get permissionsIntro =>
      'Bantera dùng các cài đặt thiết bị này để ghi âm, so sánh giọng nói và truy cập mạng.';

  @override
  String get permissionsOpenSettings => 'Mở Cài đặt iPhone';

  @override
  String get permissionsRefresh => 'Làm mới';

  @override
  String get permissionMicrophoneTitle => 'Micrô';

  @override
  String get permissionMicrophoneDescription =>
      'Ghi âm bài luyện và tin nhắn thoại.';

  @override
  String get permissionSpeechTitle => 'Nhận dạng lời nói';

  @override
  String get permissionSpeechDescription =>
      'Chép lời bản ghi luyện tập và tin nhắn thoại.';

  @override
  String get permissionMobileDataTitle => 'Dữ liệu di động';

  @override
  String get permissionMobileDataDescription =>
      'Dùng Bantera khi iPhone này không kết nối Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Đã cho phép';

  @override
  String get permissionStatusLimited => 'Giới hạn';

  @override
  String get permissionStatusNotAllowed => 'Không cho phép';

  @override
  String get permissionStatusUnknown => 'Không xác định';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get signOutDialogTitle => 'Đăng xuất?';

  @override
  String get signOutDialogBody =>
      'Bạn sẽ cần đăng nhập lại để sử dụng tài khoản.';

  @override
  String get cancel => 'Hủy';

  @override
  String get closeLabel => 'Đóng';

  @override
  String get longerDialogues => 'Hội thoại dài';

  @override
  String get navDiscover => 'Hội thoại';

  @override
  String get navCreate => 'Tạo';

  @override
  String get navProfile => 'Hồ sơ';

  @override
  String get navGoal => 'Mục tiêu';

  @override
  String get chatsTitle => 'Trò chuyện';

  @override
  String get chatNoChatsYet => 'Chưa có cuộc trò chuyện nào.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Ẩn người có cùng tiếng mẹ đẻ với tôi';

  @override
  String get chatOnlineSection => 'Trực tuyến';

  @override
  String get chatDirectMessagesSection => 'Tin nhắn riêng';

  @override
  String chatAudioDuration(String duration) {
    return 'Âm thanh $duration';
  }

  @override
  String get chatEnableNotifications => 'Bật thông báo';

  @override
  String get chatMuteNotifications => 'Tắt thông báo';

  @override
  String get chatBlockUser => 'Chặn người dùng';

  @override
  String get chatDeleteDm => 'Xóa tin nhắn riêng';

  @override
  String get chatCall => 'Gọi';

  @override
  String get chatStartAudioCall => 'Gọi thoại';

  @override
  String get chatStartVideoCall => 'Gọi video';

  @override
  String get chatAudioCalling => 'Đang gọi thoại...';

  @override
  String get chatVideoCalling => 'Đang gọi video...';

  @override
  String get chatAudioIncoming => 'Cuộc gọi thoại đến';

  @override
  String get chatVideoIncoming => 'Cuộc gọi video đến';

  @override
  String get chatCallConnecting => 'Đang kết nối...';

  @override
  String get chatCallAccept => 'Chấp nhận';

  @override
  String get chatCallDecline => 'Từ chối';

  @override
  String get chatCallEnd => 'Kết thúc';

  @override
  String get chatCallMute => 'Tắt tiếng';

  @override
  String get chatCallUnmute => 'Bật tiếng';

  @override
  String get chatCallSpeaker => 'Loa ngoài';

  @override
  String get chatCallCamera => 'Camera';

  @override
  String get chatCallSwitchCamera => 'Đổi camera';

  @override
  String get chatCallIssueTitle => 'Sự cố cuộc gọi';

  @override
  String get chatCallMicrophoneDenied =>
      'Bantera cần quyền truy cập micrô để bắt đầu cuộc gọi.';

  @override
  String get chatCallMicrophoneSettings =>
      'Quyền truy cập micrô của Bantera đang tắt. Hãy mở Cài đặt và bật quyền này để gọi.';

  @override
  String get chatCallCameraDenied =>
      'Bantera cần quyền truy cập camera để bắt đầu cuộc gọi video.';

  @override
  String get chatCallCameraSettings =>
      'Quyền truy cập camera của Bantera đang tắt. Hãy mở Cài đặt và bật quyền này để gọi video.';

  @override
  String get chatCallBusy => 'Người dùng này đang trong một cuộc gọi khác.';

  @override
  String get chatCallUnavailable =>
      'Người dùng này hiện không thể nhận cuộc gọi.';

  @override
  String get chatCallNetworkRestricted =>
      'Mạng này không thể kết nối cuộc gọi. Hãy thử Wi-Fi hoặc mạng khác.';

  @override
  String get chatCallFailed => 'Không thể bắt đầu cuộc gọi. Vui lòng thử lại.';

  @override
  String get chatGroupReady => 'Nhóm này đã sẵn sàng nhận tin nhắn thoại.';

  @override
  String get chatHoldToStartDm =>
      'Nhấn giữ để ghi âm và bắt đầu nhắn tin riêng.';

  @override
  String get chatNoGroupAudio => 'Nhóm chưa có tin nhắn thoại nào.';

  @override
  String get chatNoDmAudio => 'Cuộc trò chuyện này chưa có tin nhắn thoại nào.';

  @override
  String get chatSendingAudio => 'Đang gửi âm thanh...';

  @override
  String get chatRecordingReleaseToSend => 'Đang ghi âm... thả tay để gửi';

  @override
  String get chatHoldToRecordAudio => 'Nhấn giữ để ghi âm';

  @override
  String get chatTapOrHoldToRecordAudio => 'Chạm hoặc nhấn giữ để ghi âm';

  @override
  String get chatTapToSendAudio => 'Chạm để gửi';

  @override
  String get chatRecordingStatus => 'Đang ghi âm...';

  @override
  String get chatGroupLabel => 'Nhóm';

  @override
  String get chatNotificationsEnabledForDm =>
      'Đã bật thông báo cho cuộc trò chuyện này.';

  @override
  String get chatNotificationsMutedForDm =>
      'Đã tắt thông báo cho cuộc trò chuyện này.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Chặn $user?';
  }

  @override
  String get chatBlockUserBody =>
      'Hai bạn sẽ không còn thấy nhau trong tin nhắn riêng và tin nhắn nhóm chung cho đến khi bỏ chặn.';

  @override
  String chatBlockUserSuccess(String user) {
    return 'Đã chặn $user.';
  }

  @override
  String get chatBlockUserFailed =>
      'Không thể chặn người dùng này. Vui lòng thử lại.';

  @override
  String get chatDeleteMessage => 'Xóa tin nhắn';

  @override
  String get chatDeleteMessageTitle => 'Xóa tin nhắn này?';

  @override
  String get chatDeleteMessageBody =>
      'Tin nhắn này sẽ bị xóa với mọi người trong cuộc trò chuyện. Không thể hoàn tác thao tác này.';

  @override
  String get chatDeleteMessageSuccess => 'Đã xóa tin nhắn';

  @override
  String get chatDeleteMessageFailed =>
      'Không thể xóa tin nhắn. Vui lòng thử lại.';

  @override
  String get chatDeleteDmTitle => 'Xóa cuộc trò chuyện này?';

  @override
  String get chatDeleteDmBody =>
      'Thao tác này chỉ xóa khỏi danh sách của bạn. Cuộc trò chuyện có thể xuất hiện lại khi có tin nhắn mới.';

  @override
  String get chatMicrophoneRequiredTitle => 'Cần quyền micrô';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera cần quyền truy cập micrô để ghi âm tin nhắn thoại. Hãy bật quyền này trong Cài đặt.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Bantera cần quyền truy cập micrô để ghi âm tin nhắn thoại.';

  @override
  String get chatGroupNotReady => 'Nhóm này chưa sẵn sàng.';

  @override
  String get chatMessageAction => 'Nhắn tin';

  @override
  String get chatRetranscribe => 'Chép lời lại';

  @override
  String get chatTranscribe => 'Chép lời';

  @override
  String get chatTranscribingOnDevice => 'Đang chép lời trên iPhone này...';

  @override
  String get chatTranscriptionFailed => 'Chép lời thất bại. Hãy thử lại.';

  @override
  String get chatTranslate => 'Dịch';

  @override
  String get chatRetranslate => 'Dịch lại';

  @override
  String get chatTranslating => 'Đang dịch trên iPhone này...';

  @override
  String get chatTranslationFailed => 'Dịch thất bại. Vui lòng thử lại.';

  @override
  String get chatGroupSettingsTitle => 'Cài đặt nhóm';

  @override
  String get chatNotifications => 'Thông báo';

  @override
  String get chatBlockedUsersMenu => 'Người dùng bị chặn';

  @override
  String get chatBlockedUsersTitle => 'Người dùng bị chặn';

  @override
  String get chatBlockedPeople => 'Người bị chặn';

  @override
  String get chatNoBlockedUsers => 'Chưa chặn người dùng nào.';

  @override
  String get chatNoBlockedPeople => 'Chưa chặn ai.';

  @override
  String get chatUnblock => 'Bỏ chặn';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Bỏ chặn $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'Hai bạn có thể thấy lại nhau trong tin nhắn riêng và tin nhắn nhóm chung.';

  @override
  String get chatUnblockFailed =>
      'Không thể bỏ chặn người dùng này. Vui lòng thử lại.';

  @override
  String get chatNotificationsTitle => 'Thông báo trò chuyện';

  @override
  String get chatNotificationsSubtitle =>
      'Một công tắc chung cho tài khoản trên mọi thiết bị của bạn.';

  @override
  String get chatDisableAllNotificationsTitle => 'Tắt thông báo trò chuyện?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Thao tác này tắt thông báo trò chuyện, cuộc gọi đến và lời nhắc AI trên tất cả thiết bị của bạn. Bạn có thể bật lại từ menu này hoặc Cài đặt.';

  @override
  String get chatNotificationsDisabledTitle => 'Thông báo đang tắt';

  @override
  String get chatNotificationsDisabledSettings =>
      'Bật thông báo trong Cài đặt để nhận thông báo trò chuyện từ Bantera.';

  @override
  String get chatNotificationsDisabledBody =>
      'Bantera cần quyền gửi thông báo trước khi bật thông báo trò chuyện.';

  @override
  String get chatNotificationUpdateFailed =>
      'Không thể cập nhật thông báo trò chuyện. Vui lòng thử lại.';

  @override
  String get savedTitle => 'Nội dung đã lưu';

  @override
  String get generateWithAiTitle => 'Tạo bằng AI';

  @override
  String get practiceWithVideo => 'Luyện tập với video';

  @override
  String get practiceLocalVideoTitle => 'Luyện với video trên máy';

  @override
  String get uploadVideoTitle => 'Tải video lên';

  @override
  String get lessonDetailsTitle => 'Chi tiết bài học';

  @override
  String get accountMoreTitle => 'Thêm';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountSubtitle =>
      'Xóa vĩnh viễn tài khoản và dữ liệu trên máy chủ';

  @override
  String get confirmDeletionTitle => 'Xác nhận xóa';

  @override
  String get deleteAccountImmediateBody =>
      'Tài khoản của bạn sẽ bị xóa ngay lập tức. Bạn sẽ cần tạo tài khoản mới để dùng lại Bantera.';

  @override
  String get deleteAccountConfirm => 'Xóa tài khoản';

  @override
  String get couldNotDeleteAccount =>
      'Không thể xóa tài khoản. Vui lòng thử lại.';

  @override
  String get deleteAccountQuestionTitle => 'Xóa tài khoản?';

  @override
  String get deleteAccountQuestionBody =>
      'Toàn bộ thông tin cá nhân và dữ liệu của bạn sẽ bị xóa vĩnh viễn khỏi máy chủ và không thể khôi phục.';

  @override
  String get typeDeleteLabel => 'Nhập \"DELETE\" để tiếp tục';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get confirmLabel => 'Xác nhận';

  @override
  String get deleteLabel => 'Xóa';

  @override
  String get removeFromListLabel => 'Xóa khỏi danh sách';

  @override
  String get startLabel => 'Bắt đầu';

  @override
  String get doneLabel => 'Xong';

  @override
  String get discoverSearchHint => 'Tìm tiêu đề hoặc lời thoại…';

  @override
  String get discoverNoMoreResults => 'Không còn kết quả';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Đặt ngôn ngữ đang học để xem nội dung tại đây';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Chưa có nội dung công khai bằng $language';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Chưa có nội dung công khai bằng $language cho trình độ $level';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Đặt ngôn ngữ đang học để khám phá nội dung';

  @override
  String get mediaStartPractice => 'Bắt đầu luyện tập';

  @override
  String get mediaTranscript => 'Lời thoại';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count dòng)';
  }

  @override
  String get mediaShow => 'Hiện';

  @override
  String get mediaHide => 'Ẩn';

  @override
  String get mediaNoTranscriptAvailable => 'Không có lời thoại.';

  @override
  String get lessonSaveTooltip => 'Lưu';

  @override
  String get lessonUnsaveTooltip => 'Bỏ lưu';

  @override
  String get mediaKindAudio => 'Âm thanh';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get practiceNoCues => 'Không có câu nào';

  @override
  String get practiceTranslating => 'Đang dịch…';

  @override
  String get practiceShowTranscript => 'Hiện lời thoại';

  @override
  String get practiceTranslate => 'Dịch';

  @override
  String get practiceHideText => 'Ẩn chữ';

  @override
  String get practiceTextLabel => 'Chữ';

  @override
  String get practiceStop => 'Dừng';

  @override
  String get practicePlayAll => 'Nói đuổi';

  @override
  String get practiceCompare => 'So sánh';

  @override
  String get practiceRecord => 'Ghi âm';

  @override
  String get practiceStopRecording => 'Dừng';

  @override
  String get practiceRecords => 'Bản ghi';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Các lượt thử chỉ được lưu trên thiết bị này và không được tải lên.';

  @override
  String get practiceRecordsEmpty =>
      'Chưa có lượt thử nào được lưu cho câu này.';

  @override
  String get practiceRecordingProcessError =>
      'Đã xảy ra lỗi khi xử lý bản ghi âm của bạn.';

  @override
  String get practiceStartOver => 'Bắt đầu lại';

  @override
  String get practiceTranscriptHidden => 'Đã ẩn lời thoại';

  @override
  String get practiceListenCarefully => 'Hãy nghe kỹ…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Hiện chưa có bản dịch cho câu này.';

  @override
  String get practiceChooseTranslationLanguageTitle => 'Chọn ngôn ngữ dịch';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera sẽ dịch bài luyện nghe sang ngôn ngữ này và lưu vào hồ sơ của bạn cho các lần sau.';

  @override
  String get practiceChangeTranslationLanguageTitle => 'Đổi ngôn ngữ dịch';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Chọn ngôn ngữ mà Bantera sẽ dịch sang. Lựa chọn mới sẽ được lưu vào hồ sơ của bạn.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Xác nhận ngôn ngữ dịch';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera sẽ lưu ngôn ngữ này vào hồ sơ của bạn và dùng làm ngôn ngữ dịch mặc định cho các bài luyện nghe sau này.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera không thể lưu ngôn ngữ dịch của bạn.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera không tìm thấy ngôn ngữ dịch nào cho lời thoại này.';

  @override
  String get practicePlayAllTitle => 'Nói đuổi';

  @override
  String get practicePlayAllDescription =>
      'Khoảng dừng giữa các câu để nói đuổi:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 giây';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 giây';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 câu + 1 giây';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 câu + 2 giây';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Số lần mỗi câu';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Tìm ngôn ngữ';

  @override
  String get practiceTranslationInstalled => 'Đã cài đặt';

  @override
  String get practiceTranslationDownload => 'Tải về';

  @override
  String get practiceStartOverTitle => 'Bắt đầu lại?';

  @override
  String get practiceStartOverBody => 'Quay về câu đầu tiên?';

  @override
  String get practiceNextFromLastTitle => 'Đến câu đầu tiên?';

  @override
  String get practiceNextFromLastBody =>
      'Bạn đang ở câu cuối. Quay về câu đầu tiên?';

  @override
  String get practiceGoToFirstCue => 'Đến câu đầu tiên';

  @override
  String get practiceVideoOpenError =>
      'Không thể mở video đã chọn để luyện tập.';

  @override
  String get practiceAudioLoading => 'Đang tải âm thanh…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Đang tải âm thanh $percent%';
  }

  @override
  String get practiceAudioError => 'Không thể tải âm thanh. Vui lòng thử lại.';

  @override
  String get compareRecordYourVersion => 'Ghi âm phiên bản của bạn';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Ngôn ngữ chép lời: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Mở Cài đặt iPhone';

  @override
  String get comparePauseAttempt => 'Tạm dừng lượt thử';

  @override
  String get comparePlayAttempt => 'Phát lượt thử';

  @override
  String get compareYourTranscribedAttempt => 'Lời chép từ lượt thử của bạn';

  @override
  String get compareHighlightHint =>
      'Những từ Bantera nhận dạng khác đi sẽ được tô sáng.';

  @override
  String get compareUncertainHint =>
      'Từ gạch chấm là từ Bantera nhận dạng được nhưng chưa chắc chắn — hãy kiểm tra lại phát âm.';

  @override
  String get compareTryAgain => 'Thử lại';

  @override
  String get compareDone => 'Xong';

  @override
  String get compareStatusTranscribing =>
      'Đang chép lời lượt thử của bạn trên iPhone…';

  @override
  String get compareStatusRecording => 'Đang ghi âm… Chạm lần nữa để dừng.';

  @override
  String get compareStatusSavedAttempt =>
      'Đang hiển thị lượt thử đã lưu của câu này. Bạn có thể phát lại hoặc thử lại.';

  @override
  String get compareStatusReplayOrRetry =>
      'Bạn có thể phát lại lượt thử này hoặc thử lại câu này.';

  @override
  String get compareStatusTapToRecord =>
      'Chạm để bắt đầu ghi âm phiên bản của bạn cho câu này.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera hiện không thể bắt đầu ghi âm.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera không thể truy cập âm thanh đã ghi.';

  @override
  String get compareNoTranscriptGenerated =>
      'Không thể chép lời lượt thử này. Hãy thử lại gần micrô hơn.';

  @override
  String get compareRecentAttempts => 'Lượt thử gần đây';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera lưu các lượt thử trên iPhone này để bạn theo dõi tiến bộ với cùng một câu.';

  @override
  String compareMatchedCount(int count) {
    return '$count khớp';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count khác';
  }

  @override
  String compareMissingCount(int count) {
    return '$count thiếu';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count chưa rõ';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Quyền truy cập micrô của Bantera đang tắt. Mở Cài đặt iPhone > Bantera > Micrô và bật quyền này để ghi âm phiên bản của bạn.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'iPhone này đang hạn chế quyền truy cập micrô của Bantera. Hãy kiểm tra Thời gian sử dụng, quản lý thiết bị hoặc cài đặt hệ thống để bật quyền này.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Cần quyền micrô để ghi âm phiên bản của bạn. Nếu trước đó bạn đã bỏ qua lời nhắc, hãy mở Cài đặt iPhone > Bantera > Micrô và bật quyền này.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Quyền Nhận dạng lời nói của Bantera đang tắt. Mở Cài đặt iPhone > Bantera > Nhận dạng lời nói và bật quyền này để so sánh bản ghi âm.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'iPhone này đang hạn chế Nhận dạng lời nói của Bantera. Hãy kiểm tra Thời gian sử dụng, quản lý thiết bị hoặc cài đặt hệ thống để bật quyền này.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Nhận dạng lời nói hiện không khả dụng trên iPhone này.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Nhận dạng lời nói không hỗ trợ ngôn ngữ luyện tập này trên iPhone này.';

  @override
  String get comparePlayAttemptTooltip => 'Phát lượt thử';

  @override
  String get comparePauseAttemptTooltip => 'Tạm dừng lượt thử';

  @override
  String get createWhatToday => 'Hôm nay bạn muốn làm gì?';

  @override
  String get createPracticeVideo => 'Luyện với video';

  @override
  String get createYourMedia => 'Nội dung của bạn';

  @override
  String get createTryAgain => 'Thử lại';

  @override
  String get createUploadedVideosEmptyHint =>
      'Video bạn tải lên sẽ hiển thị tại đây để bạn mở lại và luyện từng câu.';

  @override
  String get createUploadingTips => 'Mẹo tải lên';

  @override
  String get createUploadingTipsBody =>
      'Giữ âm thanh dưới 3 phút để đạt hiệu quả tốt nhất. Phụ đề rõ ràng được tạo tự động!';

  @override
  String get createOnThisIphone => 'Trên iPhone này';

  @override
  String get createLocalVideosEmptyHint =>
      'Video bạn luyện trên máy sẽ được lưu trên iPhone này để bạn mở lại sau mà không cần chép lời lại.';

  @override
  String get createOnDeviceBadge => 'Trên máy';

  @override
  String get createSignInToLoadVideos =>
      'Đăng nhập lại để tải các video bạn đã tải lên.';

  @override
  String createVideoMetaCues(int count) {
    return '$count câu';
  }

  @override
  String get createPublicBadge => 'Công khai';

  @override
  String get createPrivateBadge => 'Riêng tư';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => 'Xóa video đã lưu?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera sẽ xóa \"$title\" khỏi iPhone này cùng các câu lời thoại đã lưu.';
  }

  @override
  String get createDeleteMediaTitle => 'Xóa nội dung?';

  @override
  String createDeleteMediaBody(String title) {
    return 'Thao tác này sẽ xóa vĩnh viễn \"$title\" cùng lời thoại. Không thể hoàn tác.';
  }

  @override
  String get removeFromListTitle => 'Xóa khỏi danh sách?';

  @override
  String get removeFromListBody =>
      'Mục này sẽ bị xóa khỏi danh sách và không thể hoàn tác.';

  @override
  String get editProfileChangeImage => 'Đổi ảnh hồ sơ';

  @override
  String get editProfileUploading => 'Đang tải lên…';

  @override
  String get editProfileNameLabel => 'Tên';

  @override
  String get editProfileNameHint => 'Bantera nên hiển thị tên bạn thế nào?';

  @override
  String get editProfileSaveNameButton => 'Lưu tên';

  @override
  String get editProfileSaving => 'Đang lưu…';

  @override
  String get editProfileLanguagesSection => 'Ngôn ngữ';

  @override
  String get editProfileMyNativeLanguage => 'Tiếng mẹ đẻ';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Tiếng mẹ đẻ hoặc ngôn ngữ đầu tiên của bạn';

  @override
  String get editProfileLearningLanguage => 'Ngôn ngữ đang học';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'Ngôn ngữ bạn muốn luyện tập';

  @override
  String get editProfileImageUpdated => 'Đã cập nhật ảnh hồ sơ.';

  @override
  String get editProfileNameUpdated => 'Đã cập nhật tên.';

  @override
  String get editProfileEnterName => 'Nhập tên.';

  @override
  String get editProfileNameMaxLength => 'Tối đa 80 ký tự.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Không thể tải danh sách ngôn ngữ.';

  @override
  String get languagePickerNone => 'Không có';

  @override
  String get languagePickerClearSelection => 'Bỏ chọn';

  @override
  String get languagePickerNoMatchingLanguages =>
      'Không tìm thấy ngôn ngữ nào.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages ngôn ngữ · $accents giọng';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Đã xóa tiếng mẹ đẻ.';

  @override
  String get editProfileLearningLanguageCleared => 'Đã xóa ngôn ngữ đang học.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Đã đặt tiếng mẹ đẻ là $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Đã đặt ngôn ngữ đang học là $language.';
  }

  @override
  String get profileLanguageSettings => 'Cài đặt ngôn ngữ';

  @override
  String get profileLearningLabel => 'Đang học';

  @override
  String get profileNotSet => 'Chưa đặt';

  @override
  String get uploadedDetailYourAudio => 'Âm thanh của bạn';

  @override
  String get uploadedDetailYourVideo => 'Video của bạn';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Xóa âm thanh?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Thao tác này sẽ xóa vĩnh viễn âm thanh cùng lời thoại. Không thể hoàn tác.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Xóa video?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Thao tác này sẽ xóa vĩnh viễn video cùng lời thoại. Không thể hoàn tác.';

  @override
  String get uploadedDetailAiGenerated => 'Do AI tạo';

  @override
  String get uploadedDetailFileSize => 'Kích thước tệp';

  @override
  String get uploadedDetailResolution => 'Độ phân giải';

  @override
  String get uploadedDetailResolutionUnknown => 'Không xác định';

  @override
  String get uploadedDetailTranscribing => 'Đang chép lời…';

  @override
  String get uploadedDetailNoTranscriptCuesYet => 'Chưa có câu lời thoại nào.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Đoạn luyện tập bạn đã tải lên với $count câu lời thoại.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Chép lời thất bại. Đang dùng các câu ước tính.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'Kết quả chép lời không có câu nào.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Bạn tải lên';

  @override
  String get aiGenLeaveTitle => 'Rời khỏi trang này?';

  @override
  String get aiGenLeaveBody =>
      'Âm thanh vẫn đang được tạo. Rời đi bây giờ sẽ hủy quá trình này.';

  @override
  String get aiGenStay => 'Ở lại';

  @override
  String get aiGenLeave => 'Rời đi';

  @override
  String get aiGenLoadingTitle => 'Đang tạo âm thanh cho bạn…';

  @override
  String get aiGenLoadingSubtitle => 'Quá trình này có thể mất đến một phút.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Chuẩn bị mô hình giọng nói trên máy';

  @override
  String get aiGenStepWritingDialogue => 'Viết hội thoại';

  @override
  String get aiGenStepGeneratingAudio => 'Tạo âm thanh';

  @override
  String get aiGenStepAligningAudio => 'Căn chỉnh âm thanh';

  @override
  String get aiGenStepTranscribing => 'Chép lời';

  @override
  String get aiGenStepCorrectingTranscript => 'Chỉnh sửa lời thoại';

  @override
  String get aiGenLanguageSection => 'Ngôn ngữ';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Đặt ngôn ngữ đang học để bật tính năng tạo';

  @override
  String get aiGenLoadingLanguage => 'Đang tải ngôn ngữ…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'Chưa hỗ trợ tạo nội dung bằng \"$language\".';
  }

  @override
  String get aiGenScenarioSection => 'Tình huống';

  @override
  String get aiGenScenarioOptionalHint =>
      'Không bắt buộc — để trống để chọn tình huống ngẫu nhiên.';

  @override
  String get aiGenCustomScenarioHint => 'Mô tả tình huống của bạn…';

  @override
  String get aiGenDurationSection => 'Thời lượng';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get aiGenGenerateButton => 'Tạo';

  @override
  String get aiGenOwnershipNotice =>
      'Âm thanh bạn tạo tại đây sẽ trở thành nội dung cộng đồng Bantera — được chia sẻ công khai làm tài liệu luyện tập cho mọi người học.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Chia sẻ âm thanh này làm nội dung cộng đồng Bantera';

  @override
  String get aiGenOwnershipConfirmTitle => 'Chia sẻ làm nội dung cộng đồng?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Hủy';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Tạo';

  @override
  String get aiGenFooterNotice =>
      'AI sẽ viết một đoạn hội thoại hai người và chuyển thành âm thanh. Kết quả sẽ được lưu thành âm thanh luyện tập công khai.';

  @override
  String get aiScenarioCoffeeShop => 'Quán cà phê';

  @override
  String get aiScenarioLatestNews => 'Tin tức mới nhất';

  @override
  String get aiScenarioAirportReunion => 'Đoàn tụ ở sân bay';

  @override
  String get aiScenarioGroceryStore => 'Cửa hàng tạp hóa';

  @override
  String get aiScenarioDoctorVisit => 'Đi khám bác sĩ';

  @override
  String get aiScenarioJobInterview => 'Phỏng vấn xin việc';

  @override
  String get aiScenarioNewNeighbour => 'Hàng xóm mới';

  @override
  String get aiScenarioTechSupport => 'Hỗ trợ kỹ thuật';

  @override
  String get aiScenarioBirthdaySurprise => 'Bất ngờ sinh nhật';

  @override
  String get aiScenarioGymTips => 'Mẹo tập gym';

  @override
  String get aiScenarioWeatherSmalltalk => 'Chuyện phiếm về thời tiết';

  @override
  String get aiScenarioRestaurantOrder => 'Gọi món ở nhà hàng';

  @override
  String get aiScenarioBookRecommendation => 'Gợi ý sách';

  @override
  String get aiScenarioBusDelay => 'Xe buýt đến trễ';

  @override
  String get aiScenarioMovieDebate => 'Tranh luận về phim';

  @override
  String get aiScenarioCustom => 'Tùy chỉnh…';

  @override
  String get errorNetworkUnreachable =>
      'Không thể kết nối với Bantera. Hãy kiểm tra kết nối Internet.';

  @override
  String get errorNetworkCellularBlocked =>
      'Dữ liệu di động đang tắt cho Bantera. Trong Cài đặt, hãy mở Bantera và bật Dữ liệu di động, hoặc kết nối Wi-Fi.';

  @override
  String get errorTlsConnection => 'Không thể thiết lập kết nối bảo mật.';

  @override
  String get settingsRateAppPrompt =>
      'Bạn thích Bantera? Một đánh giá nhanh trên App Store sẽ có ý nghĩa rất lớn với chúng tôi.';

  @override
  String get settingsRateAppButton => 'Đánh giá trên App Store';

  @override
  String get settingsSharePrompt =>
      'Bạn biết ai đang học ngoại ngữ? Hãy chia sẻ Bantera với họ.';

  @override
  String get settingsShareButton => 'Chia sẻ Bantera';

  @override
  String get settingsContactButton => 'Liên hệ với chúng tôi';

  @override
  String get localVideoDescription =>
      'Chọn video từ Ảnh, chọn ngôn ngữ nói, rồi để iPhone chép lời trong nền trước khi luyện từng câu.';

  @override
  String get localVideoStep1Title => '1. Chọn video';

  @override
  String get localVideoChooseFromPhotos => 'Chọn từ Ảnh';

  @override
  String get localVideoChooseDifferent => 'Chọn video khác';

  @override
  String get localVideoSelectedFileLabel => 'Tệp đã chọn';

  @override
  String get localVideoSizeLabel => 'Kích thước';

  @override
  String get localVideoDurationLabel => 'Thời lượng';

  @override
  String get localVideoLongVideoWarning =>
      'Video này dài hơn 3 phút nên Bantera có thể cần thêm thời gian để chuẩn bị lời thoại và bản dịch.';

  @override
  String get localVideoStep2Title => '2. Ngôn ngữ chép lời';

  @override
  String get localVideoChooseLanguagePlaceholder => 'Chọn ngôn ngữ nói';

  @override
  String get localVideoLanguageHint =>
      'Bantera ghi nhớ lựa chọn ngôn ngữ gần nhất của bạn và mặc định ẩn lời thoại khi bắt đầu luyện tập.';

  @override
  String get localVideoStep3Title => '3. Luyện tập';

  @override
  String get localVideoPreparing => 'Đang chuẩn bị...';

  @override
  String get localVideoPracticeHint =>
      'Bantera chép lời trên máy trước, rồi mở trang luyện nghe từng câu mà không tải lên bất cứ thứ gì.';

  @override
  String get localVideoStatusLongVideo =>
      'Đây là video dài nên Bantera có thể cần thêm thời gian để chép lời và chuẩn bị.';

  @override
  String get localVideoStatusTranscribing =>
      'Đang chép lời trên máy và chuẩn bị các câu luyện tập...';

  @override
  String get localVideoStatusSaving =>
      'Đang lưu video này vào thư viện luyện tập trên máy...';

  @override
  String get localVideoStatusTranslationLong =>
      'Đã chép lời xong. Bantera cũng đang chuẩn bị bản dịch sang ngôn ngữ bạn đã lưu, nên video dài này có thể mất thêm chút thời gian.';

  @override
  String get localVideoStatusTranslation =>
      'Đã chép lời xong. Đang chuẩn bị bản dịch sang ngôn ngữ bạn đã lưu...';

  @override
  String get localVideoPickerTitle => 'Chọn ngôn ngữ âm thanh';

  @override
  String get savedCuesTitle => 'Câu đã lưu';

  @override
  String get savedCuesEmpty =>
      'Chưa có câu nào được lưu. Chạm vào biểu tượng dấu trang khi luyện tập để lưu câu.';

  @override
  String get savedCuesDeleteTooltip => 'Xóa câu đã lưu';

  @override
  String get savedCuesDeleteConfirmTitle => 'Xóa câu này?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Câu này sẽ bị xóa khỏi danh sách đã lưu.';

  @override
  String get savedCuesDeleteAllTooltip => 'Xóa tất cả câu đã lưu';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'Xóa tất cả câu đã lưu?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Tất cả câu đã lưu sẽ bị xóa vĩnh viễn.';

  @override
  String get updateAlertTitle => 'Có bản cập nhật';

  @override
  String get updateAlertMessage =>
      'Đã có phiên bản Bantera mới. Cập nhật ngay để dùng các tính năng và cải tiến mới nhất.';

  @override
  String get updateCurrentVersionLabel => 'Phiên bản hiện tại';

  @override
  String get updateAppStoreVersionLabel => 'Phiên bản trên App Store';

  @override
  String get updateAlertUpdate => 'Cập nhật';

  @override
  String get updateAlertLater => 'Để sau';

  @override
  String get checkForUpdateButton => 'Kiểm tra cập nhật';

  @override
  String get upToDateAlertTitle => 'Đã cập nhật';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version là phiên bản mới nhất.';
  }

  @override
  String get sectionSupport => 'Hỗ trợ';

  @override
  String get permissionActionAllow => 'Cho phép';

  @override
  String get audioLevelBeginner => 'Sơ cấp';

  @override
  String get audioLevelIntermediate => 'Trung cấp';

  @override
  String get audioLevelAdvanced => 'Nâng cao';

  @override
  String get audioLevelAll => 'Tất cả trình độ';

  @override
  String get audioLevelSelect => 'Chọn trình độ';

  @override
  String get audioLevelSection => 'Trình độ';

  @override
  String get audioLevelRequired => 'Hãy chọn trình độ trước khi tạo âm thanh.';

  @override
  String get wordActivityTitle => 'Thành tích của tôi';

  @override
  String get wordActivityToday => 'Hôm nay';

  @override
  String get wordActivityThisWeek => 'Tuần này';

  @override
  String get wordActivityTotal => 'Tổng cộng';

  @override
  String get wordActivityListened => 'Từ đã nghe';

  @override
  String get wordActivitySpoken => 'Từ đã nói';

  @override
  String get wordActivityHint =>
      'Ước tính từ bản chép lời. Nghe lại được tính thêm.';

  @override
  String get dailyGoalTitle => 'Mục tiêu hằng ngày';

  @override
  String get dailyGoalSet => 'Đặt mục tiêu hằng ngày';

  @override
  String get dailyGoalEdit => 'Sửa mục tiêu';

  @override
  String get dailyGoalChoose => 'Chọn mục tiêu hằng ngày';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes phút mỗi ngày';
  }

  @override
  String get dailyGoalHourPreset => '1 giờ / ngày';

  @override
  String get dailyGoalCustom => 'Tùy chỉnh';

  @override
  String get dailyGoalListeningTarget => 'Số từ nghe mỗi ngày';

  @override
  String get dailyGoalSpeakingTarget => 'Số từ nói mỗi ngày';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Khoảng $minutes phút';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Tổng khoảng $minutes phút';
  }

  @override
  String get dailyGoalTimeHint =>
      'Ước tính: 120 từ nghe và 60 từ nói mỗi phút. Nghỉ và tốc độ của bạn có thể cần thêm thời gian. Mục tiêu được lưu trên thiết bị này cho tài khoản của bạn.';

  @override
  String get dailyGoalValidation =>
      'Nhập số nguyên từ 0 đến 100.000. Đặt 0 nếu không yêu cầu mục tiêu.';

  @override
  String get dailyGoalRemove => 'Xóa mục tiêu';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Xóa mục tiêu hằng ngày và lời nhắc? Số từ của bạn vẫn sẽ được lưu.';

  @override
  String get dailyGoalReached => 'Đã đạt mục tiêu hôm nay';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target từ';
  }

  @override
  String get dailyGoalSaveFailed => 'Không thể lưu mục tiêu. Vui lòng thử lại.';

  @override
  String get wordActivityShare => 'Chia sẻ';

  @override
  String get wordActivityPreview => 'Xem trước';

  @override
  String wordActivityShareHeading(String language) {
    return 'Cứ nói ra.\nBằng lời của bạn.';
  }

  @override
  String get wordActivitySavePhotos => 'Lưu vào Ảnh';

  @override
  String get wordActivitySaved => 'Đã lưu vào Ảnh';

  @override
  String get wordActivitySaveFailed => 'Không thể lưu ảnh. Vui lòng thử lại.';

  @override
  String get wordActivityShareFailed =>
      'Không thể chia sẻ ảnh. Vui lòng thử lại.';

  @override
  String get wordActivityPhotoPermission =>
      'Cho phép Bantera thêm ảnh trong Cài đặt rồi thử lại.';

  @override
  String get wordActivityScanToJoin => 'Quét mã để cùng luyện';

  @override
  String get dailyGoalNoRequirement => 'Không yêu cầu mục tiêu';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Đang học $language';
  }

  @override
  String get wordActivityLegacyLabel =>
      'Hoạt động trước đây (không rõ ngôn ngữ)';

  @override
  String get saveLabel => 'Lưu';

  @override
  String get wordActivityShareToNativeGroup => 'Chia sẻ vào nhóm tiếng mẹ đẻ';

  @override
  String get wordActivitySentToGroup => 'Đã chia sẻ vào nhóm';

  @override
  String get dailyGoalNotificationLabel => 'Nhắc nhở mục tiêu hằng ngày';

  @override
  String get dailyGoalNotificationHint =>
      'Nhắc tôi nếu chưa hoàn thành mục tiêu hằng ngày. Sử dụng múi giờ của tôi.';

  @override
  String get dailyGoalReminderTitle => 'Luyện tập thêm một chút hôm nay';

  @override
  String get dailyGoalReminderBody =>
      'Bạn chưa hoàn thành mục tiêu hôm nay. Hãy tiếp tục luyện nghe và nói.';

  @override
  String get dailyGoalNotificationTime => 'Giờ nhắc nhở';

  @override
  String get dailyGoalRepeatLabel => 'Lặp lại';

  @override
  String get dailyGoalRepeatNever => 'Không bao giờ';

  @override
  String get dailyGoalRepeatEveryDay => 'Mỗi ngày';

  @override
  String get dailyGoalRepeatWeekdays => 'Ngày trong tuần';

  @override
  String get dailyGoalRepeatWeekends => 'Cuối tuần';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Nhắc một lần vào thời điểm đã chọn tiếp theo, không lặp lại.';

  @override
  String get discoverAllAccents => 'Tất cả giọng';

  @override
  String get wordActivityShareToday => 'Luyện tập hôm nay';

  @override
  String get wordActivityShareSpokenToday => 'Hôm nay đã nói';

  @override
  String wordActivityShareWordUnit(int count) {
    return 'từ';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Cũng đã nghe $countString từ';
  }

  @override
  String get wordActivityShareEncouragement =>
      'Mỗi lần cất lời đều có ý nghĩa.';

  @override
  String get wordActivityShareInvitation => 'Cùng luyện tập, tự tin cất lời.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': 'Hôm nay đã nghe $progress từ',
      'week': 'Tuần này đã nghe $progress từ',
      'other': 'Tổng cộng đã nghe $progress từ',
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
      'today': 'Hôm nay đã nói $progress từ',
      'week': 'Tuần này đã nói $progress từ',
      'other': 'Tổng cộng đã nói $progress từ',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => 'Nghe';

  @override
  String get wordActivitySpeaking => 'Nói';

  @override
  String get wordActivityTrend => 'Tiến trình luyện tập';

  @override
  String get wordActivitySevenDays => '7 ngày';

  @override
  String get wordActivityThirtyDays => '30 ngày';

  @override
  String get wordActivityWords => 'Số từ';

  @override
  String get wordActivityTrendEmpty =>
      'Chưa có buổi luyện tập nào trong khoảng thời gian này.';

  @override
  String get wordActivityAllTime => 'Tất cả';

  @override
  String get profileLibraryTitle => 'Thư viện luyện tập';

  @override
  String get practiceHistoryTitle => 'Lịch sử luyện tập';

  @override
  String get practiceHistorySubtitle => 'Xem tiến độ và tiếp tục luyện tập';

  @override
  String get profileSavedMediaSubtitle => 'Âm thanh và video đã lưu';

  @override
  String get profileSavedCuesSubtitle => 'Ôn lại những câu bạn muốn luyện tập';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return 'Đã nghe $completed/$total đoạn';
  }

  @override
  String get practiceHistoryEmpty => 'Bắt đầu buổi luyện tập tiếp theo';

  @override
  String get practiceHistoryDeviceNote =>
      'Luyện tập một bài học để xem tiến độ tại đây. Lịch sử được lưu trên thiết bị này.';

  @override
  String get practiceHistoryRemoveBody =>
      'Xóa bài học này khỏi lịch sử và đặt lại tiến độ cùng vị trí tiếp tục? Nội dung, câu đã lưu và tổng số từ sẽ được giữ lại.';

  @override
  String get practiceHistoryUnavailable =>
      'Nội dung này không còn trên thiết bị. Bạn có thể xóa khỏi lịch sử.';

  @override
  String get aiSavedDialogues => 'Hội thoại đã lưu';

  @override
  String get aiSaveDialogue => 'Lưu hội thoại';

  @override
  String get aiSaveDialogueConfirmTitle => 'Lưu hội thoại này?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Bạn có thể quay lại tin nhắn này từ Hội thoại đã lưu.';

  @override
  String get aiUnsaveDialogue => 'Bỏ lưu hội thoại';

  @override
  String get aiSavedDialoguesEmpty => 'Chưa có hội thoại nào được lưu';

  @override
  String get aiDialogueYou => 'Bạn';

  @override
  String get aiClearHistory => 'Xóa trò chuyện';

  @override
  String get aiClearHistoryBody =>
      'Xóa tin nhắn AI, âm thanh và ký ức hội thoại trên thiết bị này? Cuộc gọi sẽ kết thúc. Tài liệu học, hồ sơ và lịch gọi lại vẫn được giữ.';

  @override
  String get aiLocalHistory =>
      'Lịch sử AI đã nhận nằm trên thiết bị này. Ngữ cảnh liên quan được gửi cho AI để trả lời. Lịch và nội dung nhắc được lưu trên máy chủ. Âm thanh được giữ tạm đến khi nhận hoặc hủy, tối đa bảy ngày.';

  @override
  String get aiSayingGoodbye => 'Đang chào tạm biệt';

  @override
  String get aiSend => 'Gửi';

  @override
  String get aiPlayAudio => 'Phát âm thanh';

  @override
  String get aiWelcome =>
      'Bạn đồng hành luyện ngôn ngữ. Gửi tin nhắn thoại hoặc bắt đầu cuộc gọi thoại chín phút.';

  @override
  String get aiChatSubtitle => 'Tin nhắn thoại và cuộc gọi thoại';

  @override
  String get aiRecordVoiceMessage => 'Ghi âm tin nhắn thoại';

  @override
  String get aiPrivacyNotice => 'Thông báo quyền riêng tư';

  @override
  String get aiUsageTitle => 'Cách sử dụng';

  @override
  String get aiUsageBody =>
      'Giữ nút thoại rồi thả để gửi, hoặc chạm micrô để ghi âm. Bản ghi tự gửi sau 3 phút. Luyện nói và nghe với Bantera AI bằng ngôn ngữ và giọng bạn đang học.\n\nChạm biểu tượng điện thoại để gọi thoại trong 9 phút. AI sẽ chào trước. Chạm Dịch trên tin nhắn khi cần.\n\nNói “Gọi tôi sau 10 phút để nhắc tôi luyện tiếng Anh”, hoặc nêu giờ cụ thể. Hãy nói cả việc cần nhắc. Nếu chỉ nói thời gian, AI sẽ hỏi nội dung trước khi lên lịch.\n\nBật thông báo cuộc gọi trên iPhone và duy trì kết nối Internet. Trả lời cuộc gọi để nghe lời nhắc. Cuộc gọi có thể đến trễ.\n\nYêu cầu nhắc luyện tập sau mười phút để nhận tin nhắn thoại. Chỉ nói “Gọi cho tôi” khi muốn cuộc gọi. Giờ hiển thị theo múi giờ hiện tại. Lời nhắc được giữ trong bảy ngày.\n\nLịch sử AI đã nhận nằm trên thiết bị này. Ngữ cảnh liên quan được gửi cho AI để trả lời. Lịch và nội dung nhắc được lưu trên máy chủ. Âm thanh được giữ tạm đến khi nhận hoặc hủy, tối đa bảy ngày.';

  @override
  String get aiCallConfirmTitle => 'Bắt đầu cuộc gọi thoại?';

  @override
  String get aiCallConfirmBody =>
      'Trò chuyện với Bantera AI tối đa 9 phút. AI sẽ chào bạn trước.';

  @override
  String get aiCallConfirmStart => 'Bắt đầu gọi';

  @override
  String get aiReplying => 'Bantera AI đang trả lời…';

  @override
  String get aiRemindersTitle => 'Lời nhắc';

  @override
  String get aiReminderMessage => 'Tin nhắn thoại';

  @override
  String get aiReminderCall => 'Cuộc gọi thoại';

  @override
  String get aiReminderEmpty => 'Chưa có lời nhắc';

  @override
  String get aiReminderCancelTitle => 'Hủy lời nhắc này?';

  @override
  String get aiReminderPending => 'Đã lên lịch';

  @override
  String get aiReminderPreparing => 'Đang xử lý';

  @override
  String get aiReminderReady => 'Sẵn sàng';

  @override
  String get aiReminderDelivered => 'Đã gửi';

  @override
  String get aiReminderCancelled => 'Đã hủy';

  @override
  String get aiReminderMissedCall => 'Cuộc gọi nhỡ';

  @override
  String get aiReminderNoAnswerRecorded => 'Chưa ghi nhận trả lời';

  @override
  String get aiReminderFailed => 'Chưa gửi';

  @override
  String get aiReminderScheduleHelp =>
      'Yêu cầu nhắc luyện tập sau mười phút để nhận tin nhắn thoại. Chỉ nói “Gọi cho tôi” khi muốn cuộc gọi. Giờ hiển thị theo múi giờ hiện tại. Lời nhắc được giữ trong bảy ngày.';

  @override
  String get aiReplyInterrupted => 'Phản hồi bị gián đoạn.';

  @override
  String get aiWebSearching => 'Đang tìm trên web…';

  @override
  String get aiWebUnavailable => 'Không thể tìm kiếm';

  @override
  String get aiWebSources => 'Nguồn';

  @override
  String get aiWebSearchHelp =>
      'Bạn có thể nhờ Bantera AI tìm trên web. Thiết bị gửi truy vấn đến DuckDuckGo và đoạn trích kết quả đến AI. Chạm vào nguồn để mở. Đôi khi tính năng tìm kiếm không khả dụng.';

  @override
  String get aiImages => 'Hình ảnh';

  @override
  String get aiImagesSearching => 'Đang tìm hình ảnh…';

  @override
  String get aiImagesUnavailable => 'Không có hình ảnh. Hãy thử lại sau.';

  @override
  String get aiImageShare => 'Lưu hoặc chia sẻ hình ảnh';

  @override
  String get aiImagesHelp =>
      'Việc tìm ảnh được thực hiện trên thiết bị này. Bạn có thể đính kèm tối đa 4 ảnh từ Máy ảnh, Ảnh hoặc Tệp vào tin nhắn thoại. Ảnh và giọng nói được gửi qua Bantera tới AI để xử lý; Bantera không lưu các ảnh này trên máy chủ. Bản sao vẫn ở trong lịch sử trò chuyện trên thiết bị này. Chạm vào ảnh để phóng to. Ảnh trên web có liên kết nguồn để xem quyền sử dụng.';

  @override
  String get aiImagesRights => 'Kiểm tra quyền sử dụng tại nguồn';

  @override
  String get vocabTitle => 'Từ vựng';

  @override
  String get vocabAdd => 'Thêm từ';

  @override
  String get vocabEdit => 'Sửa từ';

  @override
  String get vocabRemove => 'Xóa từ này?';

  @override
  String get vocabWord => 'Từ hoặc cụm từ';

  @override
  String get vocabMeaning => 'Nghĩa ngắn gọn';

  @override
  String get vocabExample => 'Ví dụ (tùy chọn)';

  @override
  String get vocabRequired => 'Vui lòng điền mục này.';

  @override
  String get vocabSaved => 'từ đã lưu';

  @override
  String get vocabDue => 'Đến lúc ôn tập';

  @override
  String get vocabAll => 'Tất cả từ';

  @override
  String get vocabNewest => 'Mới nhất trước';

  @override
  String get vocabOldest => 'Cũ nhất trước';

  @override
  String get vocabLearned => 'Đã thêm';

  @override
  String get vocabReviewed => 'Đã ôn tập';

  @override
  String get vocabMarkReviewed => 'Đánh dấu đã ôn tập';

  @override
  String get vocabSearch => 'Tìm từ hoặc nghĩa';

  @override
  String get vocabEmpty => 'Bắt đầu lưu từ mới tại đây';

  @override
  String get vocabNoMatches => 'Không có từ phù hợp';

  @override
  String get vocabDuplicate => 'Từ này đã được lưu.';

  @override
  String get vocabHelp =>
      'Nhờ Bantera AI lưu từ, giải thích từ mới nhất hoặc ôn tập từ vựng. Bạn cũng có thể thêm và sửa từ tại đây.';

  @override
  String get vocabPrivacy =>
      'Chỉ lưu trên thiết bị này. Từ vựng được yêu cầu sẽ chia sẻ với AI để trả lời. Xóa lịch sử trò chuyện vẫn giữ từ vựng.';

  @override
  String get aiKeysTitle => 'Tùy chọn khóa AI';

  @override
  String get aiKeysDescription =>
      'Áp dụng cho bài học và trò chuyện thoại Google. Thay đổi áp dụng cho yêu cầu mới. Quản trị viên quản lý quyền truy cập và khóa.';

  @override
  String get aiKeysRegular => 'Chỉ dùng khóa thông thường';

  @override
  String get aiKeysFallback => 'Dùng khóa trả phí dự phòng';

  @override
  String get aiKeysPaidOnly => 'Chỉ dùng khóa trả phí';

  @override
  String get aiAttachImages => 'Đính kèm ảnh';

  @override
  String get aiAttachmentHint =>
      'Thêm tối đa 4 ảnh, sau đó ghi tin nhắn thoại.';

  @override
  String get aiAttachmentLocked =>
      'Ảnh bị khóa khi đang ghi âm. Hủy ghi âm để thay đổi ảnh.';

  @override
  String get aiAttachmentError =>
      'Không thể thêm ảnh này. Hãy thử ảnh nhỏ hơn hoặc ảnh khác.';

  @override
  String get aiCamera => 'Máy ảnh';

  @override
  String get aiPhotos => 'Ảnh';

  @override
  String get aiFiles => 'Tệp';

  @override
  String get aiRemoveImage => 'Xóa ảnh';

  @override
  String get aiConsentTitle => 'Cho phép chia sẻ dữ liệu AI?';

  @override
  String get aiConsentIntro =>
      'Khi bạn đồng ý, Bantera gửi dữ liệu sau qua máy chủ của mình đến các nhà cung cấp AI cho tính năng bạn sử dụng.';

  @override
  String get aiConsentGoogle =>
      'Hội thoại, bài học và lời nhắc: giọng nói, bản chép lời, ảnh đính kèm, yêu cầu, lịch sử và tóm tắt trò chuyện liên quan, tên, ngôn ngữ và trình độ, hoạt động luyện tập, bài học và câu đã lưu, từ vựng được hỏi, múi giờ và chi tiết lời nhắc. Google dùng dữ liệu này để hiểu yêu cầu và tạo phản hồi cá nhân hóa, văn bản bài học và giọng nói. Google cũng có thể dùng dữ liệu xử lý miễn phí để cải thiện sản phẩm và cho nhân viên đánh giá. Không chia sẻ thông tin nhạy cảm hoặc bí mật.';

  @override
  String get aiConsentCloudflare =>
      'Ảnh đại diện: tên, giới tính đã chọn và ngôn ngữ. Bìa bài học: tiêu đề và ngôn ngữ. Cloudflare dùng dữ liệu này để tạo ảnh.';

  @override
  String get aiConsentChoice =>
      'Chỉ gửi dữ liệu cần thiết. Chọn “Để sau” vẫn dùng được các tính năng không cần AI. Tắt chia sẻ sau này trên thiết bị này tại Cài đặt > Chia sẻ dữ liệu AI.';

  @override
  String get aiConsentPolicy => 'Chính sách quyền riêng tư';

  @override
  String get aiConsentDecline => 'Để sau';

  @override
  String get aiConsentAgree => 'Đồng ý và tiếp tục';

  @override
  String get aiConsentSettings => 'Chia sẻ dữ liệu AI';

  @override
  String get aiConsentEnabled =>
      'Đã cho phép chia sẻ dữ liệu AI trên thiết bị này.';

  @override
  String get aiConsentDisabled =>
      'Đã tắt chia sẻ dữ liệu AI trên thiết bị này.';

  @override
  String get aiConsentRevoke => 'Tắt chia sẻ AI';

  @override
  String get aiConsentExistingRequests =>
      'Yêu cầu đã gửi có thể vẫn hoàn tất. Lời nhắc đã lên lịch có thể tiếp tục; quản lý và hủy bên dưới. Tắt chia sẻ không xóa dữ liệu đã gửi.';

  @override
  String get aiConsentSaveFailed => 'Không thể lưu lựa chọn. Vui lòng thử lại.';

  @override
  String get aiConsentSearch =>
      'Khi tìm web hoặc ảnh bằng AI, truy vấn cũng được gửi đến Microsoft Bing, DuckDuckGo hoặc Wikimedia Commons và kết quả có thể được chia sẻ với Google.';

  @override
  String get navPractice => 'Luyện tập';

  @override
  String get quickInstruction => 'Nghe rồi nói câu trả lời.';

  @override
  String get quickPreparing => 'Đang chuẩn bị bài tập…';

  @override
  String get quickPreparingHint =>
      'Một hội thoại ngắn sắp sẵn sàng. Chúng tôi chuẩn bị bài tiếp theo khi bạn luyện tập.';

  @override
  String get quickCue1 => 'Lời thoại 1 · Nghe';

  @override
  String get quickCue2 => 'Lời thoại 2 · Câu trả lời';

  @override
  String get quickSpeakHint =>
      'Chạm để bắt đầu rồi chạm lần nữa để kiểm tra, hoặc giữ khi nói và thả ra để kiểm tra.';

  @override
  String get quickSpeak => 'Chạm hoặc giữ để trả lời';

  @override
  String get quickChecking => 'Đang kiểm tra câu trả lời…';

  @override
  String get quickCorrect => 'Câu trả lời phù hợp. Làm tốt lắm.';

  @override
  String get quickIncorrect => 'Hãy thử câu trả lời còn lại.';

  @override
  String get quickUnclear => 'Chưa nghe rõ. Vui lòng thử lại.';

  @override
  String get quickNext => 'Bài tập tiếp theo';

  @override
  String get quickAgain => 'Nói lại';

  @override
  String get quickUnavailable => 'Chuẩn bị lâu hơn một chút. Vui lòng thử lại.';

  @override
  String get quickStart => 'Bắt đầu luyện tập';

  @override
  String get quickChooseLanguage =>
      'Chọn ngôn ngữ học trong mục Chỉnh sửa hồ sơ.';

  @override
  String get quickCallActive => 'Kết thúc cuộc gọi trước khi luyện tập.';

  @override
  String get goalCelebrationMessage =>
      'Hôm nay bạn đã dành thời gian học ngôn ngữ. Mỗi từ đều có ý nghĩa.';

  @override
  String get goalCelebrationContinue => 'Tiếp tục luyện tập';

  @override
  String get quickHeard => 'Nội dung nhận dạng được';

  @override
  String get quickCompareReply => 'So sánh với câu trả lời này';

  @override
  String get quickDifferenceHint =>
      'Phần tô sáng cho biết sự khác biệt hoặc từ được nhận dạng chưa chắc chắn, không khẳng định lỗi phát âm.';

  @override
  String get quickRecognitionNote => 'Nhận dạng giọng nói cũng có thể nhầm.';

  @override
  String get quickLevelsLink => 'Cách hoạt động của cấp độ?';

  @override
  String get quickLevelsIntro =>
      'Mỗi ngôn ngữ bắt đầu từ A0. Cấp độ tự động điều chỉnh khi bạn luyện tập.';

  @override
  String get quickLevelsWindow =>
      'Sau 12 bài tập được chấm ở cấp độ hiện tại, chúng tôi xem xét 12 kết quả gần nhất.';

  @override
  String get quickLevelsUp => 'Đúng 10–12 câu: vượt qua cấp độ này.';

  @override
  String get quickLevelsStay => 'Đúng 5–9 bài: giữ nguyên cấp độ.';

  @override
  String get quickLevelsDown => 'Đúng 0–4 bài: giảm một cấp độ.';

  @override
  String get quickLevelsScoring =>
      'Chỉ câu trả lời đầu tiên được nhận dạng rõ ràng trong mỗi bài tập mới được tính. Bản ghi âm không rõ và bài tập bỏ qua không được tính.\n\nA1–C2: Bài tập có dùng bản dịch không được tính khi điều chỉnh trình độ. Kết quả không dùng bản dịch được tính khi chuyển sang bài tiếp theo.';

  @override
  String get quickLevelsReset =>
      'Sau khi đổi cấp độ, một nhóm 12 bài mới bắt đầu. A0 là cấp thấp nhất và C2 là cấp cao nhất.';

  @override
  String get quickSkipTitle => 'Bỏ qua bài luyện tập này?';

  @override
  String get quickSkipMessage =>
      'Bạn chưa hoàn thành đúng bài tập này. Chuyển sang bài tiếp theo?';

  @override
  String get quickSkipAction => 'Bỏ qua bài luyện tập';

  @override
  String get quickSetGoal => 'Đặt mục tiêu';

  @override
  String get quickShowTranslation => 'Hiện bản dịch';

  @override
  String get quickTranslationHint =>
      'Nếu xem bản dịch, bài tập này sẽ không được tính khi điều chỉnh trình độ.';

  @override
  String get quickTranslationExcluded =>
      'Đã dùng bản dịch · Bài tập này không thay đổi trình độ của bạn.';

  @override
  String get quickCompletedToday => 'Hoàn thành hôm nay';

  @override
  String get quickChooseLevel => 'Chọn cấp độ luyện tập';

  @override
  String quickCurrentLevel(String level) {
    return 'Cấp độ hiện tại: $level';
  }

  @override
  String get quickLevelLocked => 'Chưa đạt cấp độ này';

  @override
  String quickSwitchLevel(String level) {
    return 'Luyện tập ở $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Hãy luyện tập để đạt $level và mở khóa. Cấp độ hiện tại của bạn là $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Cấp độ $current và tiến độ của bạn vẫn được lưu. Bài tập dễ hơn không ảnh hưởng đến thay đổi cấp độ. Bạn có thể quay lại $current bất cứ lúc nào.';
  }

  @override
  String get quickReturnLevelBody =>
      'Tiếp tục ở cấp độ hiện tại. Các câu trả lời không dùng bản dịch sẽ lại được tính để điều chỉnh cấp độ.';

  @override
  String quickReviewMode(String level) {
    return 'Ôn tập · Cấp độ hiện tại: $level';
  }

  @override
  String get quickA0Label => 'Bắt đầu từ con số không';

  @override
  String get quickA0Description =>
      'A0 là giai đoạn nhập môn của Bantera trước A1, tham khảo Pre-A1. Đây không phải cấp độ CEFR chính thức. Bắt đầu với từ đơn và các cách nói ngắn hằng ngày.';

  @override
  String get quickA0Hint =>
      'Nghe ví dụ và xem nghĩa, rồi thử trả lời. A0 có hỗ trợ học tập; câu trả lời đầu tiên được nhận diện rõ sẽ được tính.';

  @override
  String get quickSave => 'Lưu bài luyện tập';

  @override
  String get quickUnsave => 'Xóa khỏi mục đã lưu';

  @override
  String get quickSaved => 'Bài luyện tập đã lưu';

  @override
  String get quickSavedEmpty =>
      'Chưa có bài luyện tập đã lưu. Chọn “Lưu bài luyện tập” trong menu … khi luyện tập.';

  @override
  String get quickSavedDeviceNote =>
      'Được lưu trên thiết bị này cho tài khoản của bạn. Nghe lại câu hỏi và các câu trả lời. Âm thanh cần kết nối internet.';

  @override
  String get quickSavedError =>
      'Không thể cập nhật bài luyện tập đã lưu. Vui lòng thử lại.';

  @override
  String get leaderboardTitle => 'Bảng xếp hạng nói';

  @override
  String get leaderboardScope => '30 ngày qua';

  @override
  String get leaderboardYourPosition => 'Vị trí của bạn';

  @override
  String get leaderboardSpokenWords => 'từ đã nói';

  @override
  String get leaderboardOpen => 'Xem bảng xếp hạng';

  @override
  String get leaderboardError => 'Không thể cập nhật. Vui lòng thử lại.';

  @override
  String get leaderboardLearner => 'Người học';

  @override
  String get leaderboardYou => 'Bạn';

  @override
  String get leaderboardRefresh => 'Làm mới';

  @override
  String get leaderboardLoading => 'Đang tải bảng xếp hạng';

  @override
  String get leaderboardEncouragement =>
      'Mọi cuộc trò chuyện đều có ý nghĩa. Tiến bộ theo nhịp của bạn.';

  @override
  String get leaderboardUpdate =>
      'Có bảng xếp hạng mới. Làm mới khi bạn sẵn sàng.';

  @override
  String get leaderboardEmpty =>
      'Chưa có hoạt động nói. Hãy bắt đầu trò chuyện.';

  @override
  String get leaderboardNoActivity =>
      'Nói trong Luyện tập hoặc Trò chuyện để có thứ hạng.';

  @override
  String get leaderboardFootnote =>
      'Tổng bằng nhau có cùng hạng. Hôm nay và 29 ngày trước theo UTC. Từ ngoại tuyến xuất hiện sau đồng bộ.';

  @override
  String get leaderboardLegacy =>
      'Hoạt động cũ giữ ngày ghi ban đầu. Hoạt động mới dùng UTC.';

  @override
  String get leaderboardLoadMore => 'Tải thêm';

  @override
  String quickLevelUpTitle(String level) {
    return 'Bạn đã đạt cấp độ $level';
  }

  @override
  String get quickLevelUpBody =>
      'Việc luyện nghe và nói đang mang lại kết quả. Hãy tiếp tục xây dựng sự tự tin qua từng cuộc trò chuyện.';

  @override
  String get quickTranslationLanguageLabel => 'Ngôn ngữ dịch';

  @override
  String get quickTranslationLanguageBody =>
      'Chọn ngôn ngữ dịch cho ngôn ngữ đang học này. Chúng tôi sẽ ghi nhớ lựa chọn trên thiết bị này.';

  @override
  String get quickTranslationFallbackBody =>
      'Không hỗ trợ dịch từ ngôn ngữ đang học này sang tiếng mẹ đẻ của bạn. Hãy chọn ngôn ngữ khác. Chúng tôi sẽ ghi nhớ lựa chọn cho ngôn ngữ đang học này trên thiết bị này.';

  @override
  String get quickTranslationDownloadTitle => 'Tải ngôn ngữ dịch xuống?';

  @override
  String get quickTranslationDownloadBody =>
      'Điện thoại cần các tệp ngôn ngữ để dịch. Cần kết nối internet để tải xuống.';

  @override
  String get quickTranslationPreparing => 'Đang chuẩn bị ngôn ngữ dịch…';

  @override
  String get quickTranslationChoosePrompt => 'Chọn ngôn ngữ dịch để tiếp tục.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Tải ngôn ngữ dịch xuống để tiếp tục.';

  @override
  String practiceExplainTitle(String word) {
    return 'Nhờ Bantera AI giải thích “$word”?';
  }

  @override
  String get practiceExplainAction => 'Hỏi AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Hãy giải thích “$word” trong câu này: $sentence';
  }

  @override
  String get aiVideosSearching => 'Đang tìm video…';

  @override
  String get aiVideosUnavailable =>
      'Không tìm thấy video. Vui lòng thử lại sau.';

  @override
  String get aiPlayVideo => 'Phát video';

  @override
  String get aiVideoEmbedUnavailable =>
      'Không thể phát video này tại đây. Hãy mở trong trình duyệt.';

  @override
  String get aiOpenVideoBrowser => 'Mở trong trình duyệt';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Tốc độ phát: $speed×. Nhấn để thay đổi.';
  }

  @override
  String get quickPauseAudio => 'Tạm dừng âm thanh';

  @override
  String get quickResumeAudio => 'Tiếp tục phát';

  @override
  String get quickClearSavedTitle => 'Xóa tất cả bài luyện tập đã lưu?';

  @override
  String get quickClearSavedBody =>
      'Xóa tất cả bài luyện tập đã lưu của tài khoản này khỏi thiết bị này?';

  @override
  String get practicePronunciation => 'Phát âm';

  @override
  String get practicePronunciationPreparing => 'Đang chuẩn bị cách phát âm…';

  @override
  String get practicePronunciationUnavailable => 'Hiện chưa có cách phát âm.';

  @override
  String get practicePronunciationSaveFailed =>
      'Không thể lưu cài đặt phát âm.';

  @override
  String get practiceReleaseToCheck => 'Thả ra để kiểm tra';

  @override
  String get practiceTapToCheck => 'Chạm để kiểm tra';

  @override
  String get practiceMicStarting => 'Đang bật micrô…';

  @override
  String get quickLevelStateLocked => 'Đã khóa';

  @override
  String get quickLevelPracticing => 'Đang luyện tập';

  @override
  String get quickLevelPassed => 'Đã vượt qua';

  @override
  String get quickLevelStatesExplanation =>
      'Bắt đầu từ A0. Trả lời đúng ít nhất 10 trong 12 bài tập được chấm điểm gần nhất để vượt qua cấp độ và mở cấp độ tiếp theo. Đạt C2 chỉ mở khóa cấp độ đó; bạn vẫn cần đúng 10 trên 12 để hoàn thành. Các cấp độ đã vượt qua được giữ nguyên, kể cả khi được đề xuất ôn tập cấp độ dễ hơn.';

  @override
  String get storageTitle => 'Bộ nhớ và bộ nhớ đệm';

  @override
  String get storageMeasured => 'Được lưu trên thiết bị này';

  @override
  String get storageClearable => 'Có thể xóa an toàn';

  @override
  String get storageClear => 'Xóa bộ nhớ đệm';

  @override
  String get storageKeep => 'Giữ lại trên thiết bị';

  @override
  String get storageImages => 'Ảnh và hình ảnh';

  @override
  String get storageSnapshots => 'Bảng xếp hạng và bài luyện gần nhất';

  @override
  String get storageTemporaryAudio => 'Âm thanh luyện tập tạm thời';

  @override
  String get storageAiChats => 'Trò chuyện AI và bản ghi âm';

  @override
  String get storageDm => 'Tin nhắn trực tiếp và bản ghi âm';

  @override
  String get storagePractice => 'Bài luyện đã lưu và nội dung tải về';

  @override
  String get storageOther => 'Cài đặt và tệp cục bộ khác';

  @override
  String get storageScope =>
      'Chỉ tính các tệp ứng dụng có thể truy cập. Không gồm phần cài đặt ứng dụng và mô hình ngôn ngữ do hệ thống quản lý. Tệp đang dùng có thể vẫn được lưu đệm.';

  @override
  String get storageClearExplanation =>
      'Xóa các tệp đệm có thể tải lại? Hình ảnh và bài luyện có thể được tải lại. Bản ghi âm, cuộc trò chuyện, bài luyện đã lưu, nội dung tải về và cài đặt sẽ được giữ lại.';

  @override
  String get storagePrivacy =>
      'Chúng tôi lưu dữ liệu trên thiết bị khi có thể. Yêu cầu AI, tin nhắn, tải lên và đồng bộ tiến độ vẫn gửi dữ liệu cần thiết cho các tính năng đó. Xóa bộ nhớ đệm không xóa tài khoản hoặc dữ liệu trên máy chủ.';

  @override
  String get storageError =>
      'Không thể đọc hoặc xóa một số dữ liệu. Vui lòng thử lại.';

  @override
  String storageManageAi(String action) {
    return 'Để xóa, hãy mở menu trò chuyện AI và chọn “$action”.';
  }

  @override
  String storageManageDm(String action) {
    return 'Để xóa, hãy mở menu của cuộc trò chuyện và chọn “$action”.';
  }

  @override
  String get storageManagePractice =>
      'Để xóa bài luyện đã lưu hoặc nội dung tải về, hãy xóa các mục đã lưu tương ứng.';

  @override
  String get aiClearAudioTitle => 'Chỉ âm thanh';

  @override
  String get aiClearAudioBody =>
      'Xóa bản ghi của bạn và âm thanh AI. Giữ tin nhắn, bản chép lời và hình ảnh.';

  @override
  String get aiClearAllTitle => 'Tất cả tin nhắn và âm thanh';

  @override
  String get aiClearAllBody =>
      'Xóa tin nhắn, bản chép lời, bản ghi và tệp đính kèm của cuộc trò chuyện này.';

  @override
  String get aiKeepSummary => 'Giữ bản tóm tắt cuối';

  @override
  String get aiKeepSummaryBody =>
      'Giữ bản tóm tắt đã lưu gần nhất làm trí nhớ AI. Có thể chưa bao gồm tin nhắn mới.';

  @override
  String get aiNoSummary => 'Chưa có bản tóm tắt đã lưu.';

  @override
  String aiClearFreed(String size) {
    return 'Dung lượng dự kiến giải phóng: $size';
  }

  @override
  String get aiClearNotice =>
      'Cuộc gọi AI hiện tại sẽ kết thúc. Từ vựng và lời nhắc đã lên lịch không thay đổi.';

  @override
  String get clearAllLabel => 'Xóa tất cả';

  @override
  String get aiRemindersClearBody =>
      'Xóa mọi lời nhắc, kể cả lời nhắc đã lên lịch? Các lời nhắc đang chờ sẽ được hủy trên máy chủ.';

  @override
  String get aiRemindersRetained =>
      'Một số lời nhắc chưa xóa được và vẫn hiển thị. Không thể hủy cuộc gọi đang đổ chuông ở đây.';

  @override
  String get vocabClearBody =>
      'Xóa tất cả từ vựng đã lưu và tiến độ ôn tập, kể cả từ bị bộ lọc ẩn? Không thể hoàn tác.';

  @override
  String get vocabReviewHelpTitle => 'Tại sao cần ôn lại từ?';

  @override
  String get vocabReviewHelpBody =>
      'Ký ức phai dần theo thời gian. Ôn lại từ sau những khoảng nghỉ có thể giúp bạn nhớ lâu hơn. Đây là phương pháp lặp lại ngắt quãng.';

  @override
  String get leaderboardRollingFootnote =>
      'Khoảng thời gian kết thúc ở lần làm mới gần nhất. Giờ được hiển thị theo địa phương. Số từ ngoại tuyến sẽ xuất hiện sau khi đồng bộ. Phiên bản cũ có thể thiếu hoạt động ở đầu và cuối khoảng thời gian vì không lưu thời điểm chính xác.';

  @override
  String get leaderboardPeriodFootnote =>
      'Tổng bằng nhau có cùng thứ hạng. Ngày tính theo UTC. Từ ngoại tuyến xuất hiện sau khi đồng bộ.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Mở cuộc trò chuyện riêng với $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Tin nhắn này chỉ bị xóa khỏi thiết bị này. Bản sao của người kia vẫn còn.';

  @override
  String get adminDeletePractice => 'Xóa bài luyện tập';

  @override
  String get adminDeleteDialogue => 'Xóa hội thoại';

  @override
  String get adminDeleteContentBody =>
      'Xóa nội dung này khỏi máy chủ cho tất cả mọi người? Không thể hoàn tác. Các bản đã tải xuống có thể vẫn còn trên thiết bị.';

  @override
  String get widgetAdd => 'Thêm tiện ích';

  @override
  String get widgetSuggestionTitle => 'Luôn thấy tiến bộ của bạn';

  @override
  String get widgetSuggestionBody =>
      'Xem mục tiêu hằng ngày và vị trí trên bảng xếp hạng ngay trên Màn hình chính.';

  @override
  String get widgetHowTo => 'Cách thêm tiện ích';

  @override
  String get widgetNotNow => 'Để sau';

  @override
  String get widgetHideTitle => 'Ẩn gợi ý tiện ích?';

  @override
  String get widgetHideBody => 'Bạn vẫn có thể xem hướng dẫn trong Cài đặt.';

  @override
  String get widgetDontShowAgain => 'Không hiển thị lại';

  @override
  String get widgetSaveFailed => 'Không thể lưu lựa chọn. Vui lòng thử lại.';

  @override
  String get widgetSmall => 'Nhỏ';

  @override
  String get widgetMedium => 'Vừa';

  @override
  String get widgetLarge => 'Lớn';

  @override
  String get widgetExtraLarge => 'Rất lớn';

  @override
  String get widgetStepHold =>
      'Trên Màn hình chính, chạm và giữ vùng trống cho đến khi các ứng dụng rung lắc.';

  @override
  String get widgetStepEdit =>
      'Chọn Sửa → Thêm tiện ích. Trên các phiên bản iOS hoặc iPadOS cũ hơn, chạm nút +.';

  @override
  String get widgetStepSearch =>
      'Tìm Bantera và chọn tiện ích luyện tập hằng ngày.';

  @override
  String get widgetStepAdd =>
      'Vuốt để chọn kích cỡ, chạm Thêm tiện ích, rồi chạm Xong.';

  @override
  String get widgetPreviewDescription =>
      'Bản xem trước tiện ích thực với tiến độ minh họa.';

  @override
  String get widgetPreviewRetry => 'Tải lại bản xem trước';

  @override
  String get widgetLocalNote =>
      'Bạn thêm tiện ích từ Màn hình chính. Bantera kiểm tra cấu hình khi bạn quay lại, không theo dõi tần suất bạn xem tiện ích.';

  @override
  String leaderboardPeriodScope(int days) {
    return '$days ngày qua';
  }

  @override
  String get leaderboardNativeLanguage => 'Tiếng mẹ đẻ';

  @override
  String get leaderboardLearningLanguage => 'Ngôn ngữ đang học';

  @override
  String get leaderboardIpCountry => 'Quốc gia IP';

  @override
  String get practiceSpeakCorrectReply => 'Phần 2 · Nói câu trả lời đúng';

  @override
  String get practiceFirstAnswerHint => 'Hãy nói to câu trả lời đúng.';

  @override
  String get aiClearSavedDialoguesTitle => 'Xóa tất cả hội thoại đã lưu?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Xóa tất cả dấu trang? Tin nhắn và âm thanh gốc vẫn sẽ được giữ trong cuộc trò chuyện.';

  @override
  String get aiUnsaveDialogueBody =>
      'Xóa dấu trang này? Tin nhắn và âm thanh gốc vẫn sẽ được giữ trong cuộc trò chuyện.';

  @override
  String get vocabReviewScheduleTitle => 'Lịch ôn tập của bạn';

  @override
  String get vocabReviewScheduleBody =>
      'Lần ôn đầu tiên: 1 ngày sau khi lưu.\nSau đó, chờ 3 → 7 → 14 → 30 ngày giữa các lần ôn. Tiếp theo, ôn mỗi 30 ngày.';

  @override
  String get vocabReviewDueNote =>
      '“Đến hạn” nghĩa là đã đến ngày ôn theo lịch, không có nghĩa là bạn đã quên từ đó.';

  @override
  String get vocabReviewIllustration =>
      'Hình minh họa, không phải phép đo trí nhớ của bạn.';

  @override
  String get vocabReviewMemory => 'Trí nhớ';

  @override
  String get vocabReviewTime => 'Thời gian';

  @override
  String get vocabReviewWith => 'Có ôn tập';

  @override
  String get vocabReviewWithout => 'Không ôn tập';

  @override
  String get vocabReviewGotIt => 'Đã hiểu';

  @override
  String get aiClearConfirmKeepSummary =>
      'Xóa vĩnh viễn tất cả tin nhắn, bản chép lời, bản ghi âm và tệp đính kèm trong cuộc trò chuyện này? Bản tóm tắt cuối cùng sẽ được giữ lại. Không thể hoàn tác thao tác này.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Xóa vĩnh viễn tất cả tin nhắn, bản chép lời, bản ghi âm, tệp đính kèm và bản tóm tắt cuối cùng trong cuộc trò chuyện này? Không thể hoàn tác thao tác này.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Xóa tất cả bản ghi âm của bạn và âm thanh AI trong cuộc trò chuyện này? Tin nhắn, bản chép lời, hình ảnh và bản tóm tắt sẽ được giữ lại. Không thể khôi phục âm thanh đã xóa.';

  @override
  String get aiWaitingForReply => 'Đang chờ AI…';

  @override
  String get aiCheckingVocabulary => 'Đang kiểm tra từ vựng của bạn…';

  @override
  String get rolePlayPause => 'Tạm dừng';

  @override
  String get rolePlayAdjust => 'Điều chỉnh lượt nói';

  @override
  String get rolePlayAdjustHint => 'Đánh dấu mỗi dòng khi đổi người nói.';

  @override
  String get rolePlayTitle => 'Nhập vai';

  @override
  String get rolePlayChooseRole => 'Chọn vai của bạn';

  @override
  String get rolePlayChooseRoleDescription =>
      'Thay phiên nhau đọc các câu thoại dài. Bantera phát những câu thoại của vai còn lại.';

  @override
  String get rolePlayFirstRole => 'Nói trước';

  @override
  String get rolePlaySecondRole => 'Nói thứ hai';

  @override
  String get rolePlaySave => 'Lưu bản ghi âm này trên thiết bị';

  @override
  String get rolePlayHistory => 'Lịch sử nhập vai';

  @override
  String get rolePlayEmptyHistory =>
      'Chưa có bản ghi âm nào được lưu cho bài học này.';

  @override
  String get rolePlaySaving => 'Đang lưu bản ghi…';

  @override
  String get rolePlaySaveError => 'Không thể lưu bản ghi.';

  @override
  String get rolePlayReview => 'Nghe lại bản ghi';

  @override
  String get rolePlayDeleteRecording => 'Xóa bản ghi âm này?';

  @override
  String get rolePlayStart => 'Bắt đầu nhập vai';

  @override
  String get rolePlayYourTurn => 'Đến lượt bạn';

  @override
  String get rolePlayPartnerTurn => 'Đến lượt Bantera';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Câu thoại $cue/$total';
  }

  @override
  String rolePlayMatch(int percent) {
    return 'Khớp $percent%';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Đọc hết câu thoại và khớp ít nhất $percent%.';
  }

  @override
  String get rolePlaySkip => 'Bỏ qua';

  @override
  String get rolePlaySkipped => 'Đã bỏ qua';

  @override
  String get rolePlayListening => 'Micrô đang bật · Hãy nói ngay';

  @override
  String get rolePlayGettingReady => 'Đang chuẩn bị…';

  @override
  String get rolePlayTryAgain => 'Thử lại';

  @override
  String get rolePlayRetryLine => 'Hãy nói lại câu thoại này.';

  @override
  String get rolePlayCongratulations => 'Chúc mừng bạn!';

  @override
  String get rolePlayComplete => 'Đã hoàn thành hội thoại';

  @override
  String get rolePlayPlaybackError => 'Không thể phát câu thoại này.';

  @override
  String get rolePlayRecognitionError =>
      'Không thể nhận dạng giọng nói. Hãy kiểm tra quyền truy cập micrô rồi thử lại.';

  @override
  String get rolePlayReplay => 'Luyện tập lại';

  @override
  String get rolePlayFinish => 'Xong';

  @override
  String get rolePlayHeard => 'Lời nói đã nhận dạng';
}
