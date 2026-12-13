// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Cümle cümle dil pratiği.';

  @override
  String get authContinueWithApple => 'Apple ile devam et';

  @override
  String get authContinueWithGoogle => 'Google ile devam et';

  @override
  String get authAppleUnavailable =>
      'Apple ile giriş bu cihazda kullanılamıyor.';

  @override
  String get authOrSignInEmail => 'veya e-postayla giriş yap';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authPassword => 'Parola';

  @override
  String get authSigningIn => 'Giriş yapılıyor...';

  @override
  String get authSignIn => 'Giriş Yap';

  @override
  String get authSignInWithEmail => 'E-postayla giriş yap';

  @override
  String get validationEnterEmail => 'E-posta adresini gir.';

  @override
  String get validationValidEmail => 'Geçerli bir e-posta adresi gir.';

  @override
  String get validationEnterPassword => 'Parolanı gir.';

  @override
  String get onboardingTitle => 'Profilini oluştur';

  @override
  String get onboardingSubtitle =>
      'Bu bilgiler, Bantera\'nın pratik ve sohbeti sana göre uyarlamasına yardımcı olur.';

  @override
  String get onboardingNameTitle => 'Sana nasıl hitap edilsin?';

  @override
  String get onboardingNameSubtitle =>
      'Apple paylaştıysa bunu hesabından doldurduk. İstersen şimdi değiştirebilirsin.';

  @override
  String get onboardingClearName => 'Adı temizle';

  @override
  String get onboardingNativeLanguageTitle => 'Ana dilin ne?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera bunu çeviri ve dil grupları için kullanır.';

  @override
  String get onboardingLearningLanguageTitle => 'Hangi dili öğreniyorsun?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Pratik içerikleri ve öğrenme grupları buna göre belirlenir.';

  @override
  String get onboardingAvatarTitle => 'Profil fotoğrafı ekle';

  @override
  String get onboardingAvatarSubtitle =>
      'Bir fotoğraf seç ya da devam et, Bantera senin için bir tane oluştursun.';

  @override
  String get onboardingAvatarGenderTitle => 'Profil görselini oluştur';

  @override
  String get onboardingAvatarGenderBody =>
      'Bantera\'nın profil görselini nasıl oluşturacağını seç. Bu seçimi saklamıyoruz; yalnızca bu görsel için kullanılır.';

  @override
  String get onboardingAvatarGenderMale => 'Erkek';

  @override
  String get onboardingAvatarGenderFemale => 'Kadın';

  @override
  String get onboardingChoosePhoto => 'Fotoğraf Seç';

  @override
  String get onboardingChangePhoto => 'Fotoğrafı Değiştir';

  @override
  String get onboardingUseGeneratedAvatar =>
      'Bunun yerine oluşturulan avatarı kullan';

  @override
  String get onboardingUseCurrentPhoto => 'Mevcut fotoğrafı kullan';

  @override
  String get onboardingChooseLanguage => 'Dil seç';

  @override
  String get onboardingBack => 'Geri';

  @override
  String get onboardingFinish => 'Bitir';

  @override
  String get onboardingLoadingProfile => 'Profil yükleniyor...';

  @override
  String get onboardingSavingProfile => 'Profil kaydediliyor...';

  @override
  String get onboardingLoadFailed =>
      'Bir şeyler ters gitti. Lütfen tekrar dene.';

  @override
  String get onboardingSearchHint => 'Dil ara…';

  @override
  String get onboardingRetry => 'Tekrar Dene';

  @override
  String get onboardingNoMatching => 'Eşleşen dil yok.';

  @override
  String get onboardingFailedSave => 'Kaydedilemedi.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get sectionAppearance => 'Görünüm';

  @override
  String get sectionAccount => 'Hesap';

  @override
  String get sectionRateAndShare => 'Puanla ve Paylaş';

  @override
  String get sectionLanguage => 'Arayüz Dili';

  @override
  String get sectionPermissions => 'İzinler';

  @override
  String get sectionNotifications => 'Bildirimler';

  @override
  String get languageSectionSubtitle =>
      'Uygulamanın arayüz dilini seç. Sistem seçeneği cihaz ayarlarını izler.';

  @override
  String get themeLabel => 'Tema';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get languageEnglish => 'İngilizce';

  @override
  String get languageChineseSimplified => 'Çince (Basitleştirilmiş)';

  @override
  String get languageKorean => 'Korece';

  @override
  String get languageJapanese => 'Japonca';

  @override
  String get signedOutLabel => 'Çıkış yapıldı';

  @override
  String get noActiveSession => 'Etkin Bantera oturumu yok';

  @override
  String signedInWith(String provider) {
    return '$provider ile giriş yapıldı';
  }

  @override
  String get editProfile => 'Profili Düzenle';

  @override
  String get more => 'Diğer';

  @override
  String get appPermissionsTitle => 'Uygulama İzinleri';

  @override
  String get appPermissionsSubtitle =>
      'Bantera\'nın bu cihazda kullandığı erişimleri gözden geçir.';

  @override
  String get permissionsIntro =>
      'Bantera bu cihaz ayarlarını kayıt, konuşma karşılaştırma ve ağ erişimi için kullanır.';

  @override
  String get permissionsOpenSettings => 'iPhone Ayarlarını Aç';

  @override
  String get permissionsRefresh => 'Yenile';

  @override
  String get permissionMicrophoneTitle => 'Mikrofon';

  @override
  String get permissionMicrophoneDescription =>
      'Pratik denemelerini ve sesli mesajları kaydet.';

  @override
  String get permissionSpeechTitle => 'Konuşma Tanıma';

  @override
  String get permissionSpeechDescription =>
      'Pratik kayıtlarını ve sesli mesajları yazıya dök.';

  @override
  String get permissionMobileDataTitle => 'Mobil Veri';

  @override
  String get permissionMobileDataDescription =>
      'Bu iPhone Wi-Fi\'ye bağlı değilken Bantera\'yı kullan.';

  @override
  String get permissionStatusAllowed => 'İzin Verildi';

  @override
  String get permissionStatusLimited => 'Sınırlı';

  @override
  String get permissionStatusNotAllowed => 'İzin Verilmedi';

  @override
  String get permissionStatusUnknown => 'Bilinmiyor';

  @override
  String get signOut => 'Çıkış Yap';

  @override
  String get signOutDialogTitle => 'Çıkış yapılsın mı?';

  @override
  String get signOutDialogBody =>
      'Hesabını kullanmak için tekrar giriş yapman gerekecek.';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get closeLabel => 'Kapat';

  @override
  String get longerDialogues => 'Uzun diyaloglar';

  @override
  String get navDiscover => 'Diyaloglar';

  @override
  String get navCreate => 'Oluştur';

  @override
  String get navProfile => 'Profil';

  @override
  String get navGoal => 'Hedef';

  @override
  String get chatsTitle => 'Sohbetler';

  @override
  String get chatNoChatsYet => 'Henüz sohbet yok.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Ana dili benimle aynı olanları gizle';

  @override
  String get chatOnlineSection => 'Çevrimiçi';

  @override
  String get chatDirectMessagesSection => 'DM';

  @override
  String chatAudioDuration(String duration) {
    return 'Ses $duration';
  }

  @override
  String get chatEnableNotifications => 'Bildirimleri aç';

  @override
  String get chatMuteNotifications => 'Bildirimleri sessize al';

  @override
  String get chatBlockUser => 'Kullanıcıyı engelle';

  @override
  String get chatDeleteDm => 'Özel sohbeti sil';

  @override
  String get chatCall => 'Ara';

  @override
  String get chatStartAudioCall => 'Sesli Arama';

  @override
  String get chatStartVideoCall => 'Görüntülü Arama';

  @override
  String get chatAudioCalling => 'Sesli arama yapılıyor...';

  @override
  String get chatVideoCalling => 'Görüntülü arama yapılıyor...';

  @override
  String get chatAudioIncoming => 'Gelen sesli arama';

  @override
  String get chatVideoIncoming => 'Gelen görüntülü arama';

  @override
  String get chatCallConnecting => 'Bağlanıyor...';

  @override
  String get chatCallAccept => 'Kabul Et';

  @override
  String get chatCallDecline => 'Reddet';

  @override
  String get chatCallEnd => 'Bitir';

  @override
  String get chatCallMute => 'Sessiz';

  @override
  String get chatCallUnmute => 'Sesi Aç';

  @override
  String get chatCallSpeaker => 'Hoparlör';

  @override
  String get chatCallCamera => 'Kamera';

  @override
  String get chatCallSwitchCamera => 'Çevir';

  @override
  String get chatCallIssueTitle => 'Arama sorunu';

  @override
  String get chatCallMicrophoneDenied =>
      'Arama başlatmak için Bantera\'nın mikrofon erişimine ihtiyacı var.';

  @override
  String get chatCallMicrophoneSettings =>
      'Bantera için mikrofon erişimi kapalı. Aramalar için Ayarlar\'dan aç.';

  @override
  String get chatCallCameraDenied =>
      'Görüntülü arama başlatmak için Bantera\'nın kamera erişimine ihtiyacı var.';

  @override
  String get chatCallCameraSettings =>
      'Bantera için kamera erişimi kapalı. Görüntülü aramalar için Ayarlar\'dan aç.';

  @override
  String get chatCallBusy => 'Bu kullanıcı şu anda başka bir aramada.';

  @override
  String get chatCallUnavailable =>
      'Bu kullanıcı şu anda arama için uygun değil.';

  @override
  String get chatCallNetworkRestricted =>
      'Bu ağ aramayı bağlayamıyor. Wi-Fi\'yi veya başka bir ağı dene.';

  @override
  String get chatCallFailed => 'Arama başlatılamadı. Lütfen tekrar dene.';

  @override
  String get chatGroupReady => 'Bu grup sesli mesajlar için hazır.';

  @override
  String get chatHoldToStartDm =>
      'Kaydetmek ve özel sohbeti başlatmak için basılı tut.';

  @override
  String get chatNoGroupAudio => 'Henüz grup sesi yok.';

  @override
  String get chatNoDmAudio => 'Bu özel sohbette henüz ses yok.';

  @override
  String get chatSendingAudio => 'Ses gönderiliyor...';

  @override
  String get chatRecordingReleaseToSend =>
      'Kaydediliyor... göndermek için bırak';

  @override
  String get chatHoldToRecordAudio => 'Ses kaydetmek için basılı tut';

  @override
  String get chatTapOrHoldToRecordAudio =>
      'Kaydetmek için dokun veya basılı tut';

  @override
  String get chatTapToSendAudio => 'Göndermek için dokun';

  @override
  String get chatRecordingStatus => 'Kaydediliyor...';

  @override
  String get chatGroupLabel => 'Grup';

  @override
  String get chatNotificationsEnabledForDm =>
      'Bu özel sohbet için bildirimler açıldı.';

  @override
  String get chatNotificationsMutedForDm =>
      'Bu özel sohbet için bildirimler sessize alındı.';

  @override
  String chatBlockUserTitle(String user) {
    return '$user engellensin mi?';
  }

  @override
  String get chatBlockUserBody =>
      'Engeli kaldırana kadar birbirinizi özel mesajlarda ve ortak grup mesajlarında görmeyeceksiniz.';

  @override
  String chatBlockUserSuccess(String user) {
    return '$user engellendi.';
  }

  @override
  String get chatBlockUserFailed =>
      'Bu kullanıcı engellenemedi. Lütfen tekrar dene.';

  @override
  String get chatDeleteMessage => 'Mesajı sil';

  @override
  String get chatDeleteMessageTitle => 'Bu mesaj silinsin mi?';

  @override
  String get chatDeleteMessageBody =>
      'Bu mesaj, sohbetteki herkes için kaldırılacak. Bu işlem geri alınamaz.';

  @override
  String get chatDeleteMessageSuccess => 'Mesaj silindi';

  @override
  String get chatDeleteMessageFailed => 'Mesaj silinemedi. Lütfen tekrar dene.';

  @override
  String get chatDeleteDmTitle => 'Bu özel sohbet silinsin mi?';

  @override
  String get chatDeleteDmBody =>
      'Bu işlem sohbeti yalnızca listenden kaldırır. Yeni bir mesaj gelirse sohbet geri gelebilir.';

  @override
  String get chatMicrophoneRequiredTitle => 'Mikrofon gerekli';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Sohbet sesi kaydetmek için Bantera\'nın mikrofon erişimine ihtiyacı var. Ayarlar\'dan aç.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Sohbet sesi kaydetmek için Bantera\'nın mikrofon erişimine ihtiyacı var.';

  @override
  String get chatGroupNotReady => 'Bu grup henüz hazır değil.';

  @override
  String get chatMessageAction => 'Mesaj';

  @override
  String get chatRetranscribe => 'Yeniden Yazıya Dök';

  @override
  String get chatTranscribe => 'Yazıya Dök';

  @override
  String get chatTranscribingOnDevice => 'Bu iPhone\'da yazıya dökülüyor...';

  @override
  String get chatTranscriptionFailed => 'Yazıya dökme başarısız. Tekrar dene.';

  @override
  String get chatTranslate => 'Çevir';

  @override
  String get chatRetranslate => 'Yeniden Çevir';

  @override
  String get chatTranslating => 'Bu iPhone\'da çevriliyor...';

  @override
  String get chatTranslationFailed => 'Çeviri başarısız. Lütfen tekrar dene.';

  @override
  String get chatGroupSettingsTitle => 'Grup ayarları';

  @override
  String get chatNotifications => 'Bildirimler';

  @override
  String get chatBlockedUsersMenu => 'Engellenen Kullanıcılar';

  @override
  String get chatBlockedUsersTitle => 'Engellenen Kullanıcılar';

  @override
  String get chatBlockedPeople => 'Engellenen kişiler';

  @override
  String get chatNoBlockedUsers => 'Henüz engellenen kullanıcı yok.';

  @override
  String get chatNoBlockedPeople => 'Henüz engellenen kişi yok.';

  @override
  String get chatUnblock => 'Engeli Kaldır';

  @override
  String chatUnblockUserTitle(String user) {
    return '$user için engel kaldırılsın mı?';
  }

  @override
  String get chatUnblockUserBody =>
      'Birbirinizi özel mesajlarda ve ortak grup mesajlarında yeniden görebilirsiniz.';

  @override
  String get chatUnblockFailed => 'Engel kaldırılamadı. Lütfen tekrar dene.';

  @override
  String get chatNotificationsTitle => 'Sohbet bildirimleri';

  @override
  String get chatNotificationsSubtitle =>
      'Tüm cihazlarında geçerli tek bir hesap ayarı.';

  @override
  String get chatDisableAllNotificationsTitle =>
      'Sohbet bildirimleri sessize alınsın mı?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Bu işlem tüm cihazlarınızda sohbet uyarılarını, gelen aramaları ve yapay zekâ hatırlatıcılarını kapatır. Bu menüden veya Ayarlar’dan yeniden açabilirsiniz.';

  @override
  String get chatNotificationsDisabledTitle => 'Bildirimler kapalı';

  @override
  String get chatNotificationsDisabledSettings =>
      'Bantera sohbet uyarılarını almak için Ayarlar\'dan bildirimleri aç.';

  @override
  String get chatNotificationsDisabledBody =>
      'Sohbet uyarılarını açabilmek için Bantera\'nın bildirim iznine ihtiyacı var.';

  @override
  String get chatNotificationUpdateFailed =>
      'Sohbet bildirimleri güncellenemedi. Lütfen tekrar dene.';

  @override
  String get savedTitle => 'Kaydedilen Medya';

  @override
  String get generateWithAiTitle => 'YZ ile Oluştur';

  @override
  String get practiceWithVideo => 'Videoyla pratik yap';

  @override
  String get practiceLocalVideoTitle => 'Yerel Video ile Pratik';

  @override
  String get uploadVideoTitle => 'Video Yükle';

  @override
  String get lessonDetailsTitle => 'Ders Ayrıntıları';

  @override
  String get accountMoreTitle => 'Diğer';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountSubtitle =>
      'Hesabını ve sunucudaki verilerini kalıcı olarak kaldır';

  @override
  String get confirmDeletionTitle => 'Silmeyi onayla';

  @override
  String get deleteAccountImmediateBody =>
      'Hesabın hemen silinecek. Bantera\'yı tekrar kullanmak için yeni bir hesap oluşturman gerekecek.';

  @override
  String get deleteAccountConfirm => 'Hesabı sil';

  @override
  String get couldNotDeleteAccount => 'Hesap silinemedi. Lütfen tekrar dene.';

  @override
  String get deleteAccountQuestionTitle => 'Hesap silinsin mi?';

  @override
  String get deleteAccountQuestionBody =>
      'Tüm kişisel bilgilerin ve verilerin sunucularımızdan kalıcı olarak kaldırılacak ve geri getirilemeyecek.';

  @override
  String get typeDeleteLabel => 'Devam etmek için \"DELETE\" yaz';

  @override
  String get continueLabel => 'Devam Et';

  @override
  String get confirmLabel => 'Onayla';

  @override
  String get deleteLabel => 'Sil';

  @override
  String get removeFromListLabel => 'Listeden kaldır';

  @override
  String get startLabel => 'Başla';

  @override
  String get doneLabel => 'Bitti';

  @override
  String get discoverSearchHint => 'Başlık veya transkriptte ara…';

  @override
  String get discoverNoMoreResults => 'Başka sonuç yok';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Burada içerik görmek için öğrendiğin dili ayarla';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return '$language dilinde henüz herkese açık içerik yok';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return '$language dilinde $level seviyesi için henüz herkese açık içerik yok';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'İçerik keşfetmek için öğrendiğin dili ayarla';

  @override
  String get mediaStartPractice => 'Pratiğe Başla';

  @override
  String get mediaTranscript => 'Transkript';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count satır)';
  }

  @override
  String get mediaShow => 'Göster';

  @override
  String get mediaHide => 'Gizle';

  @override
  String get mediaNoTranscriptAvailable => 'Transkript yok.';

  @override
  String get lessonSaveTooltip => 'Kaydet';

  @override
  String get lessonUnsaveTooltip => 'Kaydedilenlerden çıkar';

  @override
  String get mediaKindAudio => 'Ses';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get practiceNoCues => 'Cümle yok';

  @override
  String get practiceTranslating => 'Çevriliyor…';

  @override
  String get practiceShowTranscript => 'Transkripti Göster';

  @override
  String get practiceTranslate => 'Çevir';

  @override
  String get practiceHideText => 'Metni Gizle';

  @override
  String get practiceTextLabel => 'Metin';

  @override
  String get practiceStop => 'Durdur';

  @override
  String get practicePlayAll => 'Gölgeleme';

  @override
  String get practiceCompare => 'Karşılaştır';

  @override
  String get practiceRecord => 'Kaydet';

  @override
  String get practiceStopRecording => 'Durdur';

  @override
  String get practiceRecords => 'Kayıtlar';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Denemeler yalnızca bu cihazda saklanır ve yüklenmez.';

  @override
  String get practiceRecordsEmpty => 'Bu cümle için henüz kayıtlı deneme yok.';

  @override
  String get practiceRecordingProcessError =>
      'Kaydın işlenirken bir sorun oluştu.';

  @override
  String get practiceStartOver => 'Baştan Başla';

  @override
  String get practiceTranscriptHidden => 'Transkript gizli';

  @override
  String get practiceListenCarefully => 'Dikkatlice dinle…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Bu cümlenin çevirisi şu anda kullanılamıyor.';

  @override
  String get practiceChooseTranslationLanguageTitle => 'Çeviri Dilini Seç';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera dinleme pratiğini bu dile çevirecek ve sonraki oturumlar için profiline kaydedecek.';

  @override
  String get practiceChangeTranslationLanguageTitle => 'Çeviri Dilini Değiştir';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Bantera\'nın çeviri yapacağı dili seç. Yeni seçimin profiline kaydedilecek.';

  @override
  String get practiceConfirmTranslationLanguageTitle => 'Çeviri Dilini Onayla';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera bu dili profiline kaydedecek ve sonraki dinleme pratiklerinde varsayılan çeviri dili olarak kullanacak.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera çeviri dilini kaydedemedi.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera bu transkript için çeviri dili bulamadı.';

  @override
  String get practicePlayAllTitle => 'Gölgeleme';

  @override
  String get practicePlayAllDescription =>
      'Gölgeleme için cümleler arası duraklama:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 sn';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 sn';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 cümle + 1 sn';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 cümle + 2 sn';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Cümle başına tekrar';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Dil ara';

  @override
  String get practiceTranslationInstalled => 'Yüklü';

  @override
  String get practiceTranslationDownload => 'İndir';

  @override
  String get practiceStartOverTitle => 'Baştan başlansın mı?';

  @override
  String get practiceStartOverBody => 'İlk cümleye dönülsün mü?';

  @override
  String get practiceNextFromLastTitle => 'İlk cümleye gidilsin mi?';

  @override
  String get practiceNextFromLastBody =>
      'Son cümledesin. İlk cümleye dönmek ister misin?';

  @override
  String get practiceGoToFirstCue => 'İlk cümleye git';

  @override
  String get practiceVideoOpenError => 'Seçilen video pratik için açılamadı.';

  @override
  String get practiceAudioLoading => 'Ses yükleniyor…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Ses yükleniyor %$percent';
  }

  @override
  String get practiceAudioError => 'Ses yüklenemedi. Lütfen tekrar dene.';

  @override
  String get compareRecordYourVersion => 'Kendi versiyonunu kaydet';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Yazıya dökme dili: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'iPhone Ayarlarını Aç';

  @override
  String get comparePauseAttempt => 'Denemeyi Duraklat';

  @override
  String get comparePlayAttempt => 'Denemeyi Oynat';

  @override
  String get compareYourTranscribedAttempt => 'Yazıya dökülen denemen';

  @override
  String get compareHighlightHint =>
      'Bantera\'nın farklı tanıdığı kelimeler vurgulanır.';

  @override
  String get compareUncertainHint =>
      'Noktalı kelimeler tanındı ama Bantera emin olamadı; telaffuzunu kontrol et.';

  @override
  String get compareTryAgain => 'Tekrar Dene';

  @override
  String get compareDone => 'Bitti';

  @override
  String get compareStatusTranscribing =>
      'Denemen iPhone\'da yazıya dökülüyor…';

  @override
  String get compareStatusRecording =>
      'Kaydediliyor… Durdurmak için tekrar dokun.';

  @override
  String get compareStatusSavedAttempt =>
      'Bu cümle için kayıtlı bir deneme gösteriliyor. Tekrar dinleyebilir ya da yeniden deneyebilirsin.';

  @override
  String get compareStatusReplayOrRetry =>
      'Bu denemeyi tekrar dinleyebilir ya da cümleyi yeniden deneyebilirsin.';

  @override
  String get compareStatusTapToRecord =>
      'Bu cümleyi kendi sesinle kaydetmeye başlamak için dokun.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera şu anda kayda başlayamadı.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera kaydedilen sese erişemedi.';

  @override
  String get compareNoTranscriptGenerated =>
      'Bu deneme için transkript oluşturulamadı. Mikrofona daha yakın konuşarak tekrar dene.';

  @override
  String get compareRecentAttempts => 'Son denemeler';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera, aynı cümledeki ilerlemeni görebilmen için denemelerini bu iPhone\'da saklar.';

  @override
  String compareMatchedCount(int count) {
    return '$count eşleşti';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count farklı';
  }

  @override
  String compareMissingCount(int count) {
    return '$count eksik';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count belirsiz';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Bantera için mikrofon erişimi kapalı. Kendi versiyonunu kaydetmek için iPhone Ayarları > Bantera > Mikrofon yolunu izleyip aç.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'Bu iPhone şu anda Bantera\'nın mikrofon erişimini kısıtlıyor. Açmak için Ekran Süresi\'ni, cihaz yönetimini veya sistem ayarlarını kontrol et.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Kendi versiyonunu kaydetmek için mikrofon izni gerekli. İzin isteğini daha önce kapattıysan iPhone Ayarları > Bantera > Mikrofon yolunu izleyip aç.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Bantera için Konuşma Tanıma erişimi kapalı. Kaydını karşılaştırmak için iPhone Ayarları > Bantera > Konuşma Tanıma yolunu izleyip aç.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'Bu iPhone şu anda Bantera\'nın Konuşma Tanıma erişimini kısıtlıyor. Açmak için Ekran Süresi\'ni, cihaz yönetimini veya sistem ayarlarını kontrol et.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Konuşma Tanıma şu anda bu iPhone\'da kullanılamıyor.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Konuşma Tanıma bu iPhone\'da bu pratik dili için kullanılamıyor.';

  @override
  String get comparePlayAttemptTooltip => 'Denemeyi oynat';

  @override
  String get comparePauseAttemptTooltip => 'Denemeyi duraklat';

  @override
  String get createWhatToday => 'Bugün ne yapmak istersin?';

  @override
  String get createPracticeVideo => 'Video ile Pratik';

  @override
  String get createYourMedia => 'Medyan';

  @override
  String get createTryAgain => 'Tekrar Dene';

  @override
  String get createUploadedVideosEmptyHint =>
      'Yüklediğin videolar burada görünür; böylece onları yeniden açıp cümle cümle pratik yapabilirsin.';

  @override
  String get createUploadingTips => 'Yükleme İpuçları';

  @override
  String get createUploadingTipsBody =>
      'En iyi sonuç için sesini 3 dakikanın altında tut. Net altyazılar otomatik olarak oluşturulur!';

  @override
  String get createOnThisIphone => 'Bu iPhone\'da';

  @override
  String get createLocalVideosEmptyHint =>
      'Yerel olarak pratik yaptığın videolar bu iPhone\'a kaydedilir; böylece onları daha sonra yeniden yazıya dökmeden açabilirsin.';

  @override
  String get createOnDeviceBadge => 'Cihazda';

  @override
  String get createSignInToLoadVideos =>
      'Yüklediğin videoları görmek için tekrar giriş yap.';

  @override
  String createVideoMetaCues(int count) {
    return '$count cümle';
  }

  @override
  String get createPublicBadge => 'Herkese Açık';

  @override
  String get createPrivateBadge => 'Özel';

  @override
  String get createAiBadge => 'YZ';

  @override
  String get createDeleteSavedVideoTitle => 'Kayıtlı Video Silinsin mi?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera, \"$title\" adlı videoyu bu iPhone\'dan kaldıracak ve kayıtlı transkript cümlelerini silecek.';
  }

  @override
  String get createDeleteMediaTitle => 'Medya silinsin mi?';

  @override
  String createDeleteMediaBody(String title) {
    return '\"$title\" ve transkripti kalıcı olarak silinecek. Bu işlem geri alınamaz.';
  }

  @override
  String get removeFromListTitle => 'Listeden kaldırılsın mı?';

  @override
  String get removeFromListBody =>
      'Bu öğe listeden kaldırılacak. Bu işlem geri alınamaz.';

  @override
  String get editProfileChangeImage => 'Profil Fotoğrafını Değiştir';

  @override
  String get editProfileUploading => 'Yükleniyor…';

  @override
  String get editProfileNameLabel => 'Ad';

  @override
  String get editProfileNameHint => 'Bantera adını nasıl göstersin?';

  @override
  String get editProfileSaveNameButton => 'Adı Kaydet';

  @override
  String get editProfileSaving => 'Kaydediliyor…';

  @override
  String get editProfileLanguagesSection => 'Diller';

  @override
  String get editProfileMyNativeLanguage => 'Ana Dilim';

  @override
  String get editProfileMyNativeLanguageSubtitle => 'Ana dilin ya da ilk dilin';

  @override
  String get editProfileLearningLanguage => 'Öğrendiğim Dil';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'Pratik yapmak istediğin dil';

  @override
  String get editProfileImageUpdated => 'Profil fotoğrafı güncellendi.';

  @override
  String get editProfileNameUpdated => 'Ad güncellendi.';

  @override
  String get editProfileEnterName => 'Bir ad gir.';

  @override
  String get editProfileNameMaxLength => 'En fazla 80 karakter kullan.';

  @override
  String get editProfileCouldNotLoadLanguages => 'Dil listesi yüklenemedi.';

  @override
  String get languagePickerNone => 'Yok';

  @override
  String get languagePickerClearSelection => 'Seçimi temizle';

  @override
  String get languagePickerNoMatchingLanguages => 'Dil bulunamadı.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages dil · $accents aksan';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Ana dil temizlendi.';

  @override
  String get editProfileLearningLanguageCleared => 'Öğrenilen dil temizlendi.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Ana dil $language olarak ayarlandı.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Öğrenilen dil $language olarak ayarlandı.';
  }

  @override
  String get profileLanguageSettings => 'Dil Ayarları';

  @override
  String get profileLearningLabel => 'Öğrenilen';

  @override
  String get profileNotSet => 'Ayarlanmadı';

  @override
  String get uploadedDetailYourAudio => 'Sesin';

  @override
  String get uploadedDetailYourVideo => 'Videon';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Ses silinsin mi?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Ses ve transkripti kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Video silinsin mi?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Video ve transkripti kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get uploadedDetailAiGenerated => 'YZ ile Oluşturuldu';

  @override
  String get uploadedDetailFileSize => 'Dosya boyutu';

  @override
  String get uploadedDetailResolution => 'Çözünürlük';

  @override
  String get uploadedDetailResolutionUnknown => 'Bilinmiyor';

  @override
  String get uploadedDetailTranscribing => 'Yazıya dökülüyor…';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'Henüz transkript cümlesi yok.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Yüklediğin pratik klibi. Transkript cümlesi sayısı: $count.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Yazıya dökme başarısız. Tahmini cümleler kullanılıyor.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'Yazıya dökme hiç cümle döndürmedi.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Yüklemen';

  @override
  String get aiGenLeaveTitle => 'Bu sayfadan çıkılsın mı?';

  @override
  String get aiGenLeaveBody =>
      'Ses hâlâ oluşturuluyor. Şimdi çıkarsan işlem iptal edilir.';

  @override
  String get aiGenStay => 'Kal';

  @override
  String get aiGenLeave => 'Çık';

  @override
  String get aiGenLoadingTitle => 'Sesin oluşturuluyor…';

  @override
  String get aiGenLoadingSubtitle => 'Bu işlem bir dakika kadar sürebilir.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Cihaz üzerindeki konuşma modeli hazırlanıyor';

  @override
  String get aiGenStepWritingDialogue => 'Diyalog yazılıyor';

  @override
  String get aiGenStepGeneratingAudio => 'Ses oluşturuluyor';

  @override
  String get aiGenStepAligningAudio => 'Ses hizalanıyor';

  @override
  String get aiGenStepTranscribing => 'Yazıya dökülüyor';

  @override
  String get aiGenStepCorrectingTranscript => 'Transkript düzeltiliyor';

  @override
  String get aiGenLanguageSection => 'Dil';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Oluşturmayı etkinleştirmek için öğrendiğin dili ayarla';

  @override
  String get aiGenLoadingLanguage => 'Dil yükleniyor…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return '\"$language\" dili için oluşturma desteklenmiyor.';
  }

  @override
  String get aiGenScenarioSection => 'Senaryo';

  @override
  String get aiGenScenarioOptionalHint =>
      'İsteğe bağlı; rastgele bir senaryo için seçim yapma.';

  @override
  String get aiGenCustomScenarioHint => 'Senaryonu anlat…';

  @override
  String get aiGenDurationSection => 'Süre';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get aiGenGenerateButton => 'Oluştur';

  @override
  String get aiGenOwnershipNotice =>
      'Burada oluşturduğun sesler Bantera topluluk içeriği olur ve tüm öğrenenler için pratik materyali olarak herkese açık paylaşılır.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Bu sesi Bantera topluluk içeriği olarak paylaş';

  @override
  String get aiGenOwnershipConfirmTitle =>
      'Topluluk içeriği olarak paylaşılsın mı?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Vazgeç';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Oluştur';

  @override
  String get aiGenFooterNotice =>
      'YZ iki kişilik bir diyalog yazıp seslendirecek. Sonuç, herkese açık bir pratik sesi olarak kaydedilecek.';

  @override
  String get aiScenarioCoffeeShop => 'Kafede';

  @override
  String get aiScenarioLatestNews => 'Son Haberler';

  @override
  String get aiScenarioAirportReunion => 'Havalimanında buluşma';

  @override
  String get aiScenarioGroceryStore => 'Markette';

  @override
  String get aiScenarioDoctorVisit => 'Doktor ziyareti';

  @override
  String get aiScenarioJobInterview => 'İş görüşmesi';

  @override
  String get aiScenarioNewNeighbour => 'Yeni komşu';

  @override
  String get aiScenarioTechSupport => 'Teknik destek';

  @override
  String get aiScenarioBirthdaySurprise => 'Doğum günü sürprizi';

  @override
  String get aiScenarioGymTips => 'Spor salonu ipuçları';

  @override
  String get aiScenarioWeatherSmalltalk => 'Hava durumu sohbeti';

  @override
  String get aiScenarioRestaurantOrder => 'Restoranda sipariş';

  @override
  String get aiScenarioBookRecommendation => 'Kitap önerisi';

  @override
  String get aiScenarioBusDelay => 'Otobüs gecikmesi';

  @override
  String get aiScenarioMovieDebate => 'Film tartışması';

  @override
  String get aiScenarioCustom => 'Özel…';

  @override
  String get errorNetworkUnreachable =>
      'Bantera\'ya bağlanılamadı. İnternet bağlantını kontrol et.';

  @override
  String get errorNetworkCellularBlocked =>
      'Bantera için mobil veri kapalı. Ayarlar\'da Bantera\'yı açıp Mobil Veri\'yi etkinleştir ya da Wi-Fi\'ye bağlan.';

  @override
  String get errorTlsConnection => 'Güvenli bağlantı kurulamadı.';

  @override
  String get settingsRateAppPrompt =>
      'Bantera\'yı beğendin mi? App Store\'da kısa bir puan bizim için çok değerli.';

  @override
  String get settingsRateAppButton => 'App Store\'da Puanla';

  @override
  String get settingsSharePrompt =>
      'Dil öğrenen birini tanıyor musun? Bantera\'yı onunla paylaş.';

  @override
  String get settingsShareButton => 'Bantera\'yı Paylaş';

  @override
  String get settingsContactButton => 'Bize ulaş';

  @override
  String get localVideoDescription =>
      'Fotoğraflar\'dan bir video seç, konuşulan dili belirle ve cümle cümle pratikten önce iPhone\'un videoyu arka planda yazıya döksün.';

  @override
  String get localVideoStep1Title => '1. Video seç';

  @override
  String get localVideoChooseFromPhotos => 'Fotoğraflar\'dan Seç';

  @override
  String get localVideoChooseDifferent => 'Başka Bir Video Seç';

  @override
  String get localVideoSelectedFileLabel => 'Seçilen dosya';

  @override
  String get localVideoSizeLabel => 'Boyut';

  @override
  String get localVideoDurationLabel => 'Süre';

  @override
  String get localVideoLongVideoWarning =>
      'Bu video 3 dakikadan uzun; Bantera\'nın transkripti ve çeviriyi hazırlaması daha uzun sürebilir.';

  @override
  String get localVideoStep2Title => '2. Yazıya dökme dili';

  @override
  String get localVideoChooseLanguagePlaceholder => 'Konuşulan dili seç';

  @override
  String get localVideoLanguageHint =>
      'Bantera son dil seçimini hatırlar ve pratik başladığında transkripti varsayılan olarak gizli tutar.';

  @override
  String get localVideoStep3Title => '3. Pratik';

  @override
  String get localVideoPreparing => 'Hazırlanıyor...';

  @override
  String get localVideoPracticeHint =>
      'Bantera önce cihazda yazıya döker, ardından hiçbir şey yüklemeden cümle cümle dinleme sayfasını açar.';

  @override
  String get localVideoStatusLongVideo =>
      'Bu video uzun olduğu için Bantera\'nın yazıya dökmesi ve hazırlaması biraz daha zaman alabilir.';

  @override
  String get localVideoStatusTranscribing =>
      'Cihazda yazıya dökülüyor ve pratik cümleleri hazırlanıyor...';

  @override
  String get localVideoStatusSaving =>
      'Bu video, cihazdaki pratik kitaplığına kaydediliyor...';

  @override
  String get localVideoStatusTranslationLong =>
      'Yazıya dökme tamamlandı. Bantera kayıtlı dilin için çeviriyi de hazırlıyor; bu uzun video biraz daha zaman alabilir.';

  @override
  String get localVideoStatusTranslation =>
      'Yazıya dökme tamamlandı. Kayıtlı dilin için çeviri hazırlanıyor...';

  @override
  String get localVideoPickerTitle => 'Ses Dilini Seç';

  @override
  String get savedCuesTitle => 'Kaydedilen Cümleler';

  @override
  String get savedCuesEmpty =>
      'Henüz kaydedilen cümle yok. Pratik yaparken bir cümleyi kaydetmek için yer işareti simgesine dokun.';

  @override
  String get savedCuesDeleteTooltip => 'Kaydedilen cümleyi kaldır';

  @override
  String get savedCuesDeleteConfirmTitle => 'Bu cümle kaldırılsın mı?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Bu cümle kaydedilenler listenden kaldırılacak.';

  @override
  String get savedCuesDeleteAllTooltip => 'Kaydedilen tüm cümleleri sil';

  @override
  String get savedCuesDeleteAllConfirmTitle =>
      'Kaydedilen tüm cümleler silinsin mi?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Kaydedilen tüm cümleler kalıcı olarak kaldırılacak.';

  @override
  String get updateAlertTitle => 'Güncelleme Mevcut';

  @override
  String get updateAlertMessage =>
      'Bantera\'nın yeni bir sürümü mevcut. En yeni özellikler ve iyileştirmeler için hemen güncelle.';

  @override
  String get updateCurrentVersionLabel => 'Mevcut sürüm';

  @override
  String get updateAppStoreVersionLabel => 'App Store sürümü';

  @override
  String get updateAlertUpdate => 'Güncelle';

  @override
  String get updateAlertLater => 'Sonra';

  @override
  String get checkForUpdateButton => 'Güncellemeleri Denetle';

  @override
  String get upToDateAlertTitle => 'Güncel';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version en son sürüm.';
  }

  @override
  String get sectionSupport => 'Destek';

  @override
  String get permissionActionAllow => 'İzin Ver';

  @override
  String get audioLevelBeginner => 'Başlangıç';

  @override
  String get audioLevelIntermediate => 'Orta';

  @override
  String get audioLevelAdvanced => 'İleri';

  @override
  String get audioLevelAll => 'Tüm seviyeler';

  @override
  String get audioLevelSelect => 'Seviye seç';

  @override
  String get audioLevelSection => 'Seviye';

  @override
  String get audioLevelRequired => 'Ses oluşturmadan önce bir seviye seçin.';

  @override
  String get wordActivityTitle => 'Başarılarım';

  @override
  String get wordActivityToday => 'Bugün';

  @override
  String get wordActivityThisWeek => 'Bu hafta';

  @override
  String get wordActivityTotal => 'Toplam';

  @override
  String get wordActivityListened => 'Dinlenen kelimeler';

  @override
  String get wordActivitySpoken => 'Söylenen kelimeler';

  @override
  String get wordActivityHint =>
      'Transkriptlerden tahmin edilir. Tekrarlar yeniden sayılır.';

  @override
  String get dailyGoalTitle => 'Günlük hedef';

  @override
  String get dailyGoalSet => 'Günlük hedef belirle';

  @override
  String get dailyGoalEdit => 'Hedefi düzenle';

  @override
  String get dailyGoalChoose => 'Günlük hedefini seç';

  @override
  String dailyGoalPreset(String minutes) {
    return 'Günde $minutes dk';
  }

  @override
  String get dailyGoalHourPreset => '1 sa. / gün';

  @override
  String get dailyGoalCustom => 'Özel';

  @override
  String get dailyGoalListeningTarget => 'Günlük dinlenen kelime';

  @override
  String get dailyGoalSpeakingTarget => 'Günlük konuşulan kelime';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Yaklaşık $minutes dk';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Toplam yaklaşık $minutes dk';
  }

  @override
  String get dailyGoalTimeHint =>
      'Dakikada 120 dinlenen ve 60 konuşulan kelimeyle tahmin edilir. Molalar ve hızın süreyi uzatabilir. Hedefler hesabın için bu cihazda kaydedilir.';

  @override
  String get dailyGoalValidation =>
      '0 ile 100.000 arasında tam sayı gir. Hedef istemiyorsan 0 gir.';

  @override
  String get dailyGoalRemove => 'Hedefi kaldır';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Günlük hedefiniz ve hatırlatıcıları kaldırılsın mı? Kelime sayılarınız kayıtlı kalacak.';

  @override
  String get dailyGoalReached => 'Bugünün hedeflerine ulaşıldı';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target kelime';
  }

  @override
  String get dailyGoalSaveFailed => 'Hedef kaydedilemedi. Tekrar dene.';

  @override
  String get wordActivityShare => 'Paylaş';

  @override
  String get wordActivityPreview => 'Önizleme';

  @override
  String wordActivityShareHeading(String language) {
    return 'Söyle.\nSesini duyur.';
  }

  @override
  String get wordActivitySavePhotos => 'Fotoğraflara kaydet';

  @override
  String get wordActivitySaved => 'Fotoğraflara kaydedildi';

  @override
  String get wordActivitySaveFailed => 'Görsel kaydedilemedi. Tekrar dene.';

  @override
  String get wordActivityShareFailed => 'Görsel paylaşılamadı. Tekrar dene.';

  @override
  String get wordActivityPhotoPermission =>
      'Ayarlarda Bantera’nın fotoğraf eklemesine izin verip tekrar dene.';

  @override
  String get wordActivityScanToJoin => 'Tara ve pratik yap';

  @override
  String get dailyGoalNoRequirement => 'Hedef gerekmiyor';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Öğrendiğim dil: $language';
  }

  @override
  String get wordActivityLegacyLabel => 'Önceki etkinlik (dil bilinmiyor)';

  @override
  String get saveLabel => 'Kaydet';

  @override
  String get wordActivityShareToNativeGroup => 'Ana dil grubunda paylaş';

  @override
  String get wordActivitySentToGroup => 'Grupta paylaşıldı';

  @override
  String get dailyGoalNotificationLabel => 'Günlük hedef hatırlatıcısı';

  @override
  String get dailyGoalNotificationHint =>
      'Günlük hedeflerim tamamlanmadıysa hatırlat. Saat dilimimi kullanır.';

  @override
  String get dailyGoalReminderTitle => 'Bugün biraz daha pratik yap';

  @override
  String get dailyGoalReminderBody =>
      'Günlük hedeflerin henüz tamamlanmadı. Dinlemeye ve konuşmaya devam et.';

  @override
  String get dailyGoalNotificationTime => 'Hatırlatma saati';

  @override
  String get dailyGoalRepeatLabel => 'Tekrarla';

  @override
  String get dailyGoalRepeatNever => 'Asla';

  @override
  String get dailyGoalRepeatEveryDay => 'Her gün';

  @override
  String get dailyGoalRepeatWeekdays => 'Hafta içi';

  @override
  String get dailyGoalRepeatWeekends => 'Hafta sonu';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Bir sonraki seçilen saatte tek hatırlatma, tekrar etmez.';

  @override
  String get discoverAllAccents => 'Tüm aksanlar';

  @override
  String get wordActivityShareToday => 'Bugünkü pratik';

  @override
  String get wordActivityShareSpokenToday => 'Bugün söylenen';

  @override
  String wordActivityShareWordUnit(int count) {
    return 'kelime';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ayrıca $countString kelime dinlendi';
  }

  @override
  String get wordActivityShareEncouragement => 'Söylediğin her kelime değerli.';

  @override
  String get wordActivityShareInvitation =>
      'Birlikte pratik yap, cesaretle konuş.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': 'Bugün $progress kelime dinledim',
      'week': 'Bu hafta $progress kelime dinledim',
      'other': 'Toplam $progress kelime dinledim',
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
      'today': 'Bugün $progress kelime söyledim',
      'week': 'Bu hafta $progress kelime söyledim',
      'other': 'Toplam $progress kelime söyledim',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => 'Dinleme';

  @override
  String get wordActivitySpeaking => 'Konuşma';

  @override
  String get wordActivityTrend => 'Pratik geçmişi';

  @override
  String get wordActivitySevenDays => '7 gün';

  @override
  String get wordActivityThirtyDays => '30 gün';

  @override
  String get wordActivityWords => 'Kelime';

  @override
  String get wordActivityTrendEmpty => 'Bu dönemde henüz kayıtlı pratik yok.';

  @override
  String get wordActivityAllTime => 'Tümü';

  @override
  String get profileLibraryTitle => 'Alıştırma kitaplığın';

  @override
  String get practiceHistoryTitle => 'Alıştırma Geçmişi';

  @override
  String get practiceHistorySubtitle =>
      'İlerlemeni gör ve kaldığın yerden devam et';

  @override
  String get profileSavedMediaSubtitle => 'Kaydettiğin sesler ve videolar';

  @override
  String get profileSavedCuesSubtitle =>
      'Çalışmak istediğin cümleleri tekrar et';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$completed/$total bölüm dinlendi';
  }

  @override
  String get practiceHistoryEmpty => 'Bir sonraki alıştırman burada başlıyor';

  @override
  String get practiceHistoryDeviceNote =>
      'İlerlemeni burada görmek için bir ders çalış. Geçmiş bu cihazda saklanır.';

  @override
  String get practiceHistoryRemoveBody =>
      'Bu ders geçmişten kaldırılsın ve ilerleme ile devam noktası sıfırlansın mı? Kayıtlı medya, cümleler ve toplam kelime sayıları korunur.';

  @override
  String get practiceHistoryUnavailable =>
      'Bu medya artık cihazda yok. Geçmişten kaldırabilirsin.';

  @override
  String get aiSavedDialogues => 'Kaydedilen diyaloglar';

  @override
  String get aiSaveDialogue => 'Diyaloğu kaydet';

  @override
  String get aiSaveDialogueConfirmTitle => 'Bu diyalog kaydedilsin mi?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Kaydedilen diyaloglar bölümünden bu mesaja geri dönebilirsiniz.';

  @override
  String get aiUnsaveDialogue => 'Diyaloğu kaydedilenlerden kaldır';

  @override
  String get aiSavedDialoguesEmpty => 'Henüz kaydedilen diyalog yok';

  @override
  String get aiDialogueYou => 'Siz';

  @override
  String get aiClearHistory => 'Sohbeti temizle';

  @override
  String get aiClearHistoryBody =>
      'Bu cihazdaki AI mesajları, sesler ve konuşma hafızası silinsin mi? Arama sona erer. Öğrenme içerikleri, profil ve planlanan aramalar korunur.';

  @override
  String get aiLocalHistory =>
      'Alınan AI sohbet geçmişi bu cihazda kalır. Yanıt için ilgili bağlam AI’a gönderilir. Hatırlatıcı zamanları ve notları sunucuda saklanır. Ses, alınana veya iptal edilene kadar en fazla yedi gün geçici tutulur.';

  @override
  String get aiSayingGoodbye => 'Vedalaşıyor';

  @override
  String get aiSend => 'Gönder';

  @override
  String get aiPlayAudio => 'Sesi oynat';

  @override
  String get aiWelcome =>
      'Dil pratiği arkadaşınız. Sesli mesaj gönderin veya dokuz dakikalık sesli arama başlatın.';

  @override
  String get aiChatSubtitle => 'Sesli mesajlar ve sesli aramalar';

  @override
  String get aiRecordVoiceMessage => 'Sesli mesaj kaydet';

  @override
  String get aiPrivacyNotice => 'Gizlilik bildirimi';

  @override
  String get aiUsageTitle => 'Nasıl Kullanılır';

  @override
  String get aiUsageBody =>
      'Ses düğmesini basılı tutup gönderirken bırakın veya kayıt için mikrofona dokunun. Kayıt 3 dakika sonra otomatik gönderilir. Bantera AI ile öğrendiğiniz dil ve aksanda konuşma ve dinleme pratiği yapın.\n\n9 dakikalık sesli görüşme için telefon simgesine dokunun. İlk selamı yapay zekâ verir. Gerektiğinde mesajdaki Çevir düğmesine dokunun.\n\n“10 dakika sonra arayıp İngilizce çalışmamı hatırlat” deyin veya bir saat belirtin. Hatırlatılacak konuyu da söyleyin. Yalnızca saat verirseniz AI aramayı planlamadan önce konuyu sorar.\n\niPhone’da arama bildirimlerini açın ve internete bağlı kalın. Hatırlatmayı duymak için aramayı yanıtlayın. Arama gecikebilir.\n\nSesli mesaj için on dakika sonra pratik yapmayı hatırlatmasını iste. Yalnızca arama istiyorsan “Beni ara” de. Saatler mevcut saat dilimindedir. Hatırlatıcılar yedi gün görünür.\n\nAlınan AI sohbet geçmişi bu cihazda kalır. Yanıt için ilgili bağlam AI’a gönderilir. Hatırlatıcı zamanları ve notları sunucuda saklanır. Ses, alınana veya iptal edilene kadar en fazla yedi gün geçici tutulur.';

  @override
  String get aiCallConfirmTitle => 'Sesli görüşme başlatılsın mı?';

  @override
  String get aiCallConfirmBody =>
      'Bantera AI ile 9 dakikaya kadar konuşun. İlk selamı yapay zekâ verir.';

  @override
  String get aiCallConfirmStart => 'Aramayı başlat';

  @override
  String get aiReplying => 'Bantera AI yanıtlıyor…';

  @override
  String get aiRemindersTitle => 'Hatırlatıcılar';

  @override
  String get aiReminderMessage => 'Sesli mesaj';

  @override
  String get aiReminderCall => 'Sesli arama';

  @override
  String get aiReminderEmpty => 'Henüz hatırlatıcı yok';

  @override
  String get aiReminderCancelTitle => 'Bu hatırlatıcı iptal edilsin mi?';

  @override
  String get aiReminderPending => 'Planlandı';

  @override
  String get aiReminderPreparing => 'İşleniyor';

  @override
  String get aiReminderReady => 'Hazır';

  @override
  String get aiReminderDelivered => 'İletildi';

  @override
  String get aiReminderCancelled => 'İptal edildi';

  @override
  String get aiReminderMissedCall => 'Cevapsız arama';

  @override
  String get aiReminderNoAnswerRecorded => 'Yanıt kaydı yok';

  @override
  String get aiReminderFailed => 'İletilemedi';

  @override
  String get aiReminderScheduleHelp =>
      'Sesli mesaj için on dakika sonra pratik yapmayı hatırlatmasını iste. Yalnızca arama istiyorsan “Beni ara” de. Saatler mevcut saat dilimindedir. Hatırlatıcılar yedi gün görünür.';

  @override
  String get aiReplyInterrupted => 'Yanıt kesildi.';

  @override
  String get aiWebSearching => 'Web’de aranıyor…';

  @override
  String get aiWebUnavailable => 'Arama kullanılamıyor';

  @override
  String get aiWebSources => 'Kaynaklar';

  @override
  String get aiWebSearchHelp =>
      'Bantera AI’dan web’de arama yapmasını isteyebilirsiniz. Bu cihaz sorguyu DuckDuckGo’ya, sonuç alıntılarını ise yapay zekâya gönderir. Açmak için kaynağa dokunun. Arama bazen kullanılamayabilir.';

  @override
  String get aiImages => 'Görseller';

  @override
  String get aiImagesSearching => 'Görseller aranıyor…';

  @override
  String get aiImagesUnavailable =>
      'Görseller kullanılamıyor. Daha sonra tekrar dene.';

  @override
  String get aiImageShare => 'Görseli kaydet veya paylaş';

  @override
  String get aiImagesHelp =>
      'Görsel aramaları bu cihazda yapılır. Kamera, Fotoğraflar veya Dosyalardan sesli mesaja en fazla 4 görsel ekleyebilirsiniz. Görseller ve ses, işlenmek üzere Bantera üzerinden yapay zekâya gönderilir; Bantera bu görselleri sunucularında saklamaz. Kopyalar bu cihazın sohbet geçmişinde kalır. Büyütmek için görsele dokunun. Web görselleri kullanım hakları için kaynak bağlantıları içerir.';

  @override
  String get aiImagesRights => 'Kullanım haklarını kaynakta kontrol et';

  @override
  String get vocabTitle => 'Kelime defteri';

  @override
  String get vocabAdd => 'Kelime ekle';

  @override
  String get vocabEdit => 'Kelimeyi düzenle';

  @override
  String get vocabRemove => 'Bu kelime kaldırılsın mı?';

  @override
  String get vocabWord => 'Kelime veya ifade';

  @override
  String get vocabMeaning => 'Kısa anlam';

  @override
  String get vocabExample => 'Örnek (isteğe bağlı)';

  @override
  String get vocabRequired => 'Bu alanı doldurun.';

  @override
  String get vocabSaved => 'kayıtlı kelime';

  @override
  String get vocabDue => 'Tekrar zamanı';

  @override
  String get vocabAll => 'Tüm kelimeler';

  @override
  String get vocabNewest => 'Önce en yeni';

  @override
  String get vocabOldest => 'Önce en eski';

  @override
  String get vocabLearned => 'Eklendi';

  @override
  String get vocabReviewed => 'Tekrarlandı';

  @override
  String get vocabMarkReviewed => 'Tekrarlandı olarak işaretle';

  @override
  String get vocabSearch => 'Kelime veya anlam ara';

  @override
  String get vocabEmpty => 'Yeni kelimeleriniz burada başlar';

  @override
  String get vocabNoMatches => 'Eşleşen kelime yok';

  @override
  String get vocabDuplicate => 'Bu kelime zaten kayıtlı.';

  @override
  String get vocabHelp =>
      'Bantera AI’dan kelime kaydetmesini, son kelimenizi açıklamasını veya kelimeleri tekrar etmenizi isteyin. Buradan da kelime ekleyip düzenleyebilirsiniz.';

  @override
  String get vocabPrivacy =>
      'Yalnızca bu cihazda saklanır. İstenen kelimeler yanıt vermesi için AI ile paylaşılır. Sohbet geçmişini temizlemek kelimeleri silmez.';

  @override
  String get aiKeysTitle => 'AI anahtar tercihi';

  @override
  String get aiKeysDescription =>
      'Google dersleri ve sesli sohbetleri için geçerlidir. Değişiklikler yeni isteklere uygulanır. Erişimi ve anahtarı yönetici yönetir.';

  @override
  String get aiKeysRegular => 'Yalnızca normal anahtarlar';

  @override
  String get aiKeysFallback => 'Ücretli anahtarı yedek olarak kullan';

  @override
  String get aiKeysPaidOnly => 'Yalnızca ücretli anahtar';

  @override
  String get aiAttachImages => 'Görsel ekle';

  @override
  String get aiAttachmentHint =>
      'En fazla 4 görsel ekleyin, ardından sesli mesaj kaydedin.';

  @override
  String get aiAttachmentLocked =>
      'Kayıt sırasında görseller kilitlidir. Değiştirmek için kaydı iptal edin.';

  @override
  String get aiAttachmentError =>
      'Bu görsel eklenemedi. Daha küçük bir fotoğraf veya başka bir görsel deneyin.';

  @override
  String get aiCamera => 'Kamera';

  @override
  String get aiPhotos => 'Fotoğraflar';

  @override
  String get aiFiles => 'Dosyalar';

  @override
  String get aiRemoveImage => 'Görseli kaldır';

  @override
  String get aiConsentTitle => 'AI veri paylaşımına izin verilsin mi?';

  @override
  String get aiConsentIntro =>
      'İzninizle Bantera, kullandığınız özellikler için aşağıdaki verileri sunucuları üzerinden AI sağlayıcılarına gönderir.';

  @override
  String get aiConsentGoogle =>
      'Sohbet, ders ve hatırlatıcılar: ses, dökümler, eklenen görseller, istemler, ilgili sohbet geçmişi ve özetler, ad, dil ve seviye tercihleri, pratik etkinliği, kayıtlı dersler ve ifadeler, istenen kelimeler, saat dilimi ve hatırlatıcı ayrıntıları. Google bunları girdinizi anlamak, kişisel yanıtlar, ders metinleri ve ses üretmek için kullanır. Google, ücretsiz işlenen verileri ürün iyileştirme ve insan incelemesi için de kullanabilir. Hassas veya gizli bilgi paylaşmayın.';

  @override
  String get aiConsentCloudflare =>
      'Avatarlar: ad, seçilen cinsiyet ve dil tercihleri. Ders kapakları: ders başlığı ve dili. Cloudflare bu verilerle görsel üretir.';

  @override
  String get aiConsentChoice =>
      'Yalnızca gerekli veriler gönderilir. “Şimdi değil” ile AI gerektirmeyen özellikleri kullanabilirsiniz. Bu cihazdaki gelecekteki paylaşımı Ayarlar > AI veri paylaşımı bölümünde kapatabilirsiniz.';

  @override
  String get aiConsentPolicy => 'Gizlilik Politikası';

  @override
  String get aiConsentDecline => 'Şimdi değil';

  @override
  String get aiConsentAgree => 'Kabul et ve devam et';

  @override
  String get aiConsentSettings => 'AI veri paylaşımı';

  @override
  String get aiConsentEnabled =>
      'Bu cihazda AI veri paylaşımına izin veriliyor.';

  @override
  String get aiConsentDisabled => 'Bu cihazda AI veri paylaşımı kapalı.';

  @override
  String get aiConsentRevoke => 'AI paylaşımını kapat';

  @override
  String get aiConsentExistingRequests =>
      'Gönderilmiş istekler tamamlanabilir. Planlanan hatırlatıcılar devam edebilir; aşağıdan yönetin ve iptal edin. Paylaşımı kapatmak gönderilen verileri silmez.';

  @override
  String get aiConsentSaveFailed => 'Seçiminiz kaydedilemedi. Tekrar deneyin.';

  @override
  String get aiConsentSearch =>
      'AI web veya görsel aramasında sorgular Microsoft Bing, DuckDuckGo veya Wikimedia Commons’a da gönderilir ve sonuçlar Google ile paylaşılabilir.';

  @override
  String get navPractice => 'Pratik';

  @override
  String get quickInstruction => 'Dinle, sonra yanıtını söyle.';

  @override
  String get quickPreparing => 'Pratiğin hazırlanıyor…';

  @override
  String get quickPreparingHint =>
      'Kısa bir diyalog hazırlanıyor. Sen pratik yaparken sıradakileri hazırlayacağız.';

  @override
  String get quickCue1 => 'Replik 1 · Dinle';

  @override
  String get quickCue2 => 'Replik 2 · Yanıtın';

  @override
  String get quickSpeakHint =>
      'Başlamak için dokunun, kontrol etmek için tekrar dokunun. Ya da konuşurken basılı tutup kontrol etmek için bırakın.';

  @override
  String get quickSpeak => 'Yanıtlamak için dokun veya basılı tut';

  @override
  String get quickChecking => 'Yanıtın kontrol ediliyor…';

  @override
  String get quickCorrect => 'Bu yanıt uygun. Güzel iş.';

  @override
  String get quickIncorrect => 'Diğer yanıtı dene.';

  @override
  String get quickUnclear => 'Net duyamadım. Lütfen tekrar dene.';

  @override
  String get quickNext => 'Sonraki pratik';

  @override
  String get quickAgain => 'Tekrar söyle';

  @override
  String get quickUnavailable =>
      'Hazırlık biraz daha uzun sürüyor. Lütfen tekrar dene.';

  @override
  String get quickStart => 'Başla';

  @override
  String get quickChooseLanguage =>
      'Profili Düzenle bölümünde öğrenmek istediğiniz dili seçin.';

  @override
  String get quickCallActive => 'Pratik yapmadan önce aramanı bitir.';

  @override
  String get goalCelebrationMessage =>
      'Bugün dil öğrenmeye zaman ayırdın. Her kelime önemli.';

  @override
  String get goalCelebrationContinue => 'Pratiğe devam et';

  @override
  String get quickHeard => 'Duyduğumuz ifade';

  @override
  String get quickCompareReply => 'Bu yanıtla karşılaştırın';

  @override
  String get quickDifferenceHint =>
      'Vurgular, farklılıkları veya belirsiz algılanan sözcükleri gösterir; kesin telaffuz hataları değildir.';

  @override
  String get quickRecognitionNote => 'Ses tanıma sistemi de hata yapabilir.';

  @override
  String get quickLevelsLink => 'Seviyeler nasıl çalışır?';

  @override
  String get quickLevelsIntro =>
      'Her dil A0 seviyesinden başlar. Seviyen pratik yaptıkça otomatik olarak ayarlanır.';

  @override
  String get quickLevelsWindow =>
      'Mevcut seviyende puanlanan 12 alıştırmadan sonra son 12 sonucunu değerlendiririz.';

  @override
  String get quickLevelsUp => '10–12 doğru: bu seviye geçilir.';

  @override
  String get quickLevelsStay => '5–9 doğru: aynı seviyede kalırsın.';

  @override
  String get quickLevelsDown => '0–4 doğru: bir seviye düşersin.';

  @override
  String get quickLevelsScoring =>
      'Her alıştırmada yalnızca net olarak tanınan ilk yanıtın sayılır. Anlaşılmayan kayıtlar ve atlanan alıştırmalar sayılmaz.\n\nA1–C2: Çeviri kullanılan alıştırmalar seviye değişikliklerinde sayılmaz. Çevirisiz sonuçlar bir sonraki alıştırmaya geçtiğinde sayılır.';

  @override
  String get quickLevelsReset =>
      'Seviye değiştiğinde 12 alıştırmalık yeni bir grup başlar. En düşük seviye A0, en yüksek seviye C2’dir.';

  @override
  String get quickSkipTitle => 'Bu alıştırma atlansın mı?';

  @override
  String get quickSkipMessage =>
      'Bu alıştırmayı henüz doğru tamamlamadın. Sonrakine geçilsin mi?';

  @override
  String get quickSkipAction => 'Alıştırmayı atla';

  @override
  String get quickSetGoal => 'Hedef belirle';

  @override
  String get quickShowTranslation => 'Çeviriyi göster';

  @override
  String get quickTranslationHint =>
      'Çeviriyi açarsan bu alıştırma seviye değişikliklerinde sayılmaz.';

  @override
  String get quickTranslationExcluded =>
      'Çeviri kullanıldı · Bu alıştırma seviyeni değiştirmez.';

  @override
  String get quickCompletedToday => 'Bugün tamamlanan';

  @override
  String get quickChooseLevel => 'Alıştırma düzeyini seç';

  @override
  String quickCurrentLevel(String level) {
    return 'Mevcut düzey: $level';
  }

  @override
  String get quickLevelLocked => 'Bu düzeye henüz ulaşmadın';

  @override
  String quickSwitchLevel(String level) {
    return '$level düzeyinde çalışılsın mı?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Kilidini açmak için pratik yaparak $level düzeyine ulaş. Mevcut düzeyin $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return '$current düzeyin ve ilerlemen korunur. Daha kolay alıştırmalar düzey değişikliklerini etkilemez. İstediğin zaman $current düzeyine dönebilirsin.';
  }

  @override
  String get quickReturnLevelBody =>
      'Mevcut düzeyinde devam et. Çeviri kullanmadan verilen yanıtlar düzey değişiklikleri için yeniden sayılacak.';

  @override
  String quickReviewMode(String level) {
    return 'Tekrar · Mevcut düzey: $level';
  }

  @override
  String get quickA0Label => 'Sıfırdan başla';

  @override
  String get quickA0Description =>
      'A0, Pre-A1’den esinlenen, Bantera’nın A1 öncesi başlangıç aşamasıdır. Resmî bir CEFR seviyesi değildir. Tek kelimeler ve kısa günlük ifadelerle başlayın.';

  @override
  String get quickA0Hint =>
      'Örnekleri dinleyip anlamlarını öğrenin, ardından yanıt verin. A0 öğrenme desteği içerir; ilk net algılanan yanıtınız değerlendirilir.';

  @override
  String get quickSave => 'Alıştırmayı kaydet';

  @override
  String get quickUnsave => 'Kaydedilenlerden kaldır';

  @override
  String get quickSaved => 'Kaydedilen alıştırmalar';

  @override
  String get quickSavedEmpty =>
      'Henüz kaydedilmiş alıştırma yok. Alıştırma sırasında … menüsünden “Alıştırmayı kaydet” seçeneğini seç.';

  @override
  String get quickSavedDeviceNote =>
      'Hesabın için bu cihaza kaydedilir. Soruyu ve yanıtları tekrar dinle. Ses için internet bağlantısı gerekir.';

  @override
  String get quickSavedError =>
      'Kaydedilen alıştırmalar güncellenemedi. Lütfen tekrar dene.';

  @override
  String get leaderboardTitle => 'Konuşma sıralaması';

  @override
  String get leaderboardScope => 'Son 30 gün';

  @override
  String get leaderboardYourPosition => 'Konumun';

  @override
  String get leaderboardSpokenWords => 'konuşulan kelime';

  @override
  String get leaderboardOpen => 'Sıralamayı gör';

  @override
  String get leaderboardError => 'Yenilenemedi. Tekrar dene.';

  @override
  String get leaderboardLearner => 'Öğrenci';

  @override
  String get leaderboardYou => 'Sen';

  @override
  String get leaderboardRefresh => 'Yenile';

  @override
  String get leaderboardLoading => 'Sıralama yükleniyor';

  @override
  String get leaderboardEncouragement =>
      'Her konuşma önemlidir. Kendi hızında geliş.';

  @override
  String get leaderboardUpdate =>
      'Yeni sıralama hazır. Hazır olduğunda yenile.';

  @override
  String get leaderboardEmpty =>
      'Henüz konuşma etkinliği yok. Bir sohbetle başla.';

  @override
  String get leaderboardNoActivity =>
      'Sıralamaya girmek için Alıştırma veya Sohbetlerde konuş.';

  @override
  String get leaderboardFootnote =>
      'Eşit toplamlar aynı sırayı paylaşır. UTC ile bugün ve önceki 29 gün. Çevrimdışı kelimeler eşitlemeden sonra görünür.';

  @override
  String get leaderboardLegacy =>
      'Önceki etkinlik özgün tarihini korur. Yeni etkinlik UTC kullanır.';

  @override
  String get leaderboardLoadMore => 'Daha fazla yükle';

  @override
  String quickLevelUpTitle(String level) {
    return '$level seviyesine ulaştın';
  }

  @override
  String get quickLevelUpBody =>
      'Dinleme ve konuşma pratiğin sonuç veriyor. Her konuşmayla özgüvenini geliştirmeye devam et.';

  @override
  String get quickTranslationLanguageLabel => 'Çeviri dili';

  @override
  String get quickTranslationLanguageBody =>
      'Bu öğrenme dili için çeviri dilini seçin. Seçiminizi bu cihazda hatırlayacağız.';

  @override
  String get quickTranslationFallbackBody =>
      'Bu öğrenme dilinden ana dilinize çeviri kullanılamıyor. Başka bir dil seçin. Seçiminizi bu cihazda bu öğrenme dili için hatırlayacağız.';

  @override
  String get quickTranslationDownloadTitle => 'Çeviri dilleri indirilsin mi?';

  @override
  String get quickTranslationDownloadBody =>
      'Telefonunuzun çeviri için dil dosyalarına ihtiyacı var. İndirmek için internet bağlantısı gerekir.';

  @override
  String get quickTranslationPreparing => 'Çeviri dilleri hazırlanıyor…';

  @override
  String get quickTranslationChoosePrompt =>
      'Devam etmek için bir çeviri dili seçin.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Devam etmek için çeviri dillerini indirin.';

  @override
  String practiceExplainTitle(String word) {
    return 'Bantera AI “$word” ifadesini açıklasın mı?';
  }

  @override
  String get practiceExplainAction => 'AI’a sor';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Bu cümledeki “$word” ifadesini açıkla: $sentence';
  }

  @override
  String get aiVideosSearching => 'Videolar aranıyor…';

  @override
  String get aiVideosUnavailable =>
      'Video bulunamadı. Daha sonra tekrar deneyin.';

  @override
  String get aiPlayVideo => 'Videoyu oynat';

  @override
  String get aiVideoEmbedUnavailable =>
      'Bu video burada oynatılamıyor. Tarayıcıda açın.';

  @override
  String get aiOpenVideoBrowser => 'Tarayıcıda aç';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Oynatma hızı: $speed×. Değiştirmek için dokunun.';
  }

  @override
  String get quickPauseAudio => 'Sesi duraklat';

  @override
  String get quickResumeAudio => 'Sesi sürdür';

  @override
  String get quickClearSavedTitle =>
      'Kaydedilen tüm alıştırmalar kaldırılsın mı?';

  @override
  String get quickClearSavedBody =>
      'Bu hesap için kaydedilen tüm alıştırmalar bu cihazdan kaldırılsın mı?';

  @override
  String get practicePronunciation => 'Telaffuz';

  @override
  String get practicePronunciationPreparing => 'Telaffuz hazırlanıyor…';

  @override
  String get practicePronunciationUnavailable =>
      'Telaffuz şu anda kullanılamıyor.';

  @override
  String get practicePronunciationSaveFailed => 'Telaffuz ayarı kaydedilemedi.';

  @override
  String get practiceReleaseToCheck => 'Kontrol etmek için bırakın';

  @override
  String get practiceTapToCheck => 'Kontrol etmek için dokunun';

  @override
  String get practiceMicStarting => 'Mikrofon başlatılıyor…';

  @override
  String get quickLevelStateLocked => 'Kilitli';

  @override
  String get quickLevelPracticing => 'Çalışılıyor';

  @override
  String get quickLevelPassed => 'Geçildi';

  @override
  String get quickLevelStatesExplanation =>
      'A0\'dan başlayın. Son 12 puanlanan alıştırmanın en az 10\'unu doğru yanıtlayarak seviyeyi geçin ve bir sonrakini açın. C2\'ye ulaşmak yalnızca kilidini açar; tamamlamak için yine 12 sorudan en az 10\'unu doğru yanıtlamalısınız. Tekrar için daha kolay bir seviye önerilse bile geçilen seviyeler korunur.';

  @override
  String get storageTitle => 'Depolama ve önbellek';

  @override
  String get storageMeasured => 'Bu cihazda saklanan';

  @override
  String get storageClearable => 'Güvenle temizlenebilir';

  @override
  String get storageClear => 'Önbelleği temizle';

  @override
  String get storageKeep => 'Cihazda tutulur';

  @override
  String get storageImages => 'Fotoğraf ve görseller';

  @override
  String get storageSnapshots => 'Sıralama ve son alıştırma';

  @override
  String get storageTemporaryAudio => 'Geçici alıştırma sesleri';

  @override
  String get storageAiChats => 'Yapay zekâ sohbetleri ve kayıtlar';

  @override
  String get storageDm => 'Özel mesajlar ve kayıtlar';

  @override
  String get storagePractice => 'Kaydedilen alıştırmalar ve indirmeler';

  @override
  String get storageOther => 'Ayarlar ve diğer yerel dosyalar';

  @override
  String get storageScope =>
      'Yalnızca erişilebilir uygulama dosyaları ölçülür. Uygulama kurulumu ve sistemin yönettiği dil modelleri dahil değildir. Kullanılan dosyalar önbellekte kalabilir.';

  @override
  String get storageClearExplanation =>
      'Yeniden indirilebilen önbellek dosyaları silinsin mi? Görseller ve alıştırmalar yeniden indirilebilir. Kayıtlar, konuşmalar, kaydedilen alıştırmalar, indirmeler ve ayarlar korunur.';

  @override
  String get storagePrivacy =>
      'Mümkün olduğunda verileri cihazınızda saklarız. Yapay zekâ istekleri, mesajlar, yüklemeler ve ilerleme eşitlemesi bu özellikler için gereken verileri göndermeye devam eder. Önbelleği temizlemek hesabınızı veya sunucu verilerini silmez.';

  @override
  String get storageError =>
      'Bazı veriler okunamadı veya temizlenemedi. Lütfen tekrar deneyin.';

  @override
  String storageManageAi(String action) {
    return 'Temizlemek için yapay zekâ sohbet menüsünü açıp “$action” seçeneğini seçin.';
  }

  @override
  String storageManageDm(String action) {
    return 'Kaldırmak için konuşma menüsünü açıp “$action” seçeneğini seçin.';
  }

  @override
  String get storageManagePractice =>
      'Kaydedilen alıştırmaları veya indirmeleri kaldırmak için ilgili kayıtlı öğeleri silin.';

  @override
  String get aiClearAudioTitle => 'Yalnızca ses';

  @override
  String get aiClearAudioBody =>
      'Kayıtlarınızı ve AI sesini silin. Mesajlar, dökümler ve görseller kalsın.';

  @override
  String get aiClearAllTitle => 'Tüm mesajlar ve sesler';

  @override
  String get aiClearAllBody =>
      'Bu sohbetin mesajlarını, dökümlerini, kayıtlarını ve eklerini silin.';

  @override
  String get aiKeepSummary => 'Son özeti sakla';

  @override
  String get aiKeepSummaryBody =>
      'Son kaydedilen özeti AI belleği olarak saklayın. Yeni mesajlar özette olmayabilir.';

  @override
  String get aiNoSummary => 'Henüz kaydedilmiş özet yok.';

  @override
  String aiClearFreed(String size) {
    return 'Tahmini boşalacak alan: $size';
  }

  @override
  String get aiClearNotice =>
      'Devam eden AI araması sona erer. Kelimeler ve planlanmış hatırlatmalar değişmez.';

  @override
  String get clearAllLabel => 'Tümünü sil';

  @override
  String get aiRemindersClearBody =>
      'Planlanmış olanlar dahil tüm hatırlatmalar silinsin mi? Bekleyen hatırlatmalar sunucuda iptal edilir.';

  @override
  String get aiRemindersRetained =>
      'Bazı hatırlatmalar silinemedi ve burada kalıyor. Çalmaya başlamış bir arama buradan iptal edilemez.';

  @override
  String get vocabClearBody =>
      'Filtreyle gizlenenler dahil tüm kayıtlı kelimeler ve tekrar ilerlemesi silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get vocabReviewHelpTitle => 'Kelimeleri neden tekrar etmeliyiz?';

  @override
  String get vocabReviewHelpBody =>
      'Anılar zamanla zayıflar. Kelimeleri aralıklarla tekrar etmek onları daha uzun süre hatırlamanıza yardımcı olabilir. Buna aralıklı tekrar denir.';

  @override
  String get leaderboardRollingFootnote =>
      'Dönemler son yenileme anında biter. Saatler yereldir. Çevrimdışı kelimeler eşitlemeden sonra görünür. Eski uygulama sürümleri kesin saatleri kaydetmediğinden dönemin başındaki ve sonundaki etkinlikler eksik olabilir.';

  @override
  String get leaderboardPeriodFootnote =>
      'Eşit toplamlar aynı sırayı paylaşır. Tarihler UTC esaslıdır. Çevrimdışı kelimeler eşitlemeden sonra görünür.';

  @override
  String leaderboardOpenChat(String name) {
    return '$name ile özel sohbet açılsın mı?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Bu mesaj yalnızca bu cihazdan kaldırılacak. Diğer kişinin kopyası kalacak.';

  @override
  String get adminDeletePractice => 'Alıştırmayı sil';

  @override
  String get adminDeleteDialogue => 'Diyaloğu sil';

  @override
  String get adminDeleteContentBody =>
      'Bu içerik sunucudan herkes için silinsin mi? Bu işlem geri alınamaz. İndirilen kopyalar cihazlarda kalabilir.';

  @override
  String get widgetAdd => 'Araç takımı ekle';

  @override
  String get widgetSuggestionTitle => 'İlerlemen göz önünde olsun';

  @override
  String get widgetSuggestionBody =>
      'Günlük hedefini ve sıralamadaki yerini Ana Ekran’da gör.';

  @override
  String get widgetHowTo => 'Araç takımı nasıl eklenir';

  @override
  String get widgetNotNow => 'Şimdi değil';

  @override
  String get widgetHideTitle => 'Araç takımı önerisi gizlensin mi?';

  @override
  String get widgetHideBody =>
      'Talimatları Ayarlar’da bulmaya devam edebilirsin.';

  @override
  String get widgetDontShowAgain => 'Bir daha gösterme';

  @override
  String get widgetSaveFailed => 'Seçimin kaydedilemedi. Lütfen tekrar dene.';

  @override
  String get widgetSmall => 'Küçük';

  @override
  String get widgetMedium => 'Orta';

  @override
  String get widgetLarge => 'Büyük';

  @override
  String get widgetExtraLarge => 'Çok büyük';

  @override
  String get widgetStepHold =>
      'Ana Ekran’da boş bir alana, uygulamalar titreyene kadar dokunup basılı tut.';

  @override
  String get widgetStepEdit =>
      'Düzenle → Araç Takımı Ekle’yi seç. Eski iOS veya iPadOS sürümlerinde + düğmesine dokun.';

  @override
  String get widgetStepSearch =>
      'Bantera’yı ara ve günlük alıştırma araç takımını seç.';

  @override
  String get widgetStepAdd =>
      'Boyut seçmek için kaydır, Araç Takımı Ekle’ye, ardından Bitti’ye dokun.';

  @override
  String get widgetPreviewDescription =>
      'Örnek ilerleme içeren gerçek araç takımı önizlemesi.';

  @override
  String get widgetPreviewRetry => 'Önizlemeyi yenile';

  @override
  String get widgetLocalNote =>
      'Araç takımını Ana Ekran’dan eklersin. Bantera döndüğünde yapılandırmayı kontrol eder; ne sıklıkla baktığını izlemez.';

  @override
  String leaderboardPeriodScope(int days) {
    return 'Son $days gün';
  }

  @override
  String get leaderboardNativeLanguage => 'Ana dil';

  @override
  String get leaderboardLearningLanguage => 'Öğrenilen dil';

  @override
  String get leaderboardIpCountry => 'IP ülkesi';

  @override
  String get practiceSpeakCorrectReply => 'Bölüm 2 · Doğru yanıtı söyle';

  @override
  String get practiceFirstAnswerHint => 'Doğru yanıtı sesli söyle.';

  @override
  String get aiClearSavedDialoguesTitle =>
      'Kaydedilen tüm diyaloglar kaldırılsın mı?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Tüm yer işaretleri kaldırılsın mı? Orijinal mesajlar ve sesler sohbette kalır.';

  @override
  String get aiUnsaveDialogueBody =>
      'Bu yer işareti kaldırılsın mı? Orijinal mesaj ve ses sohbette kalır.';

  @override
  String get vocabReviewScheduleTitle => 'Tekrar programınız';

  @override
  String get vocabReviewScheduleBody =>
      'İlk tekrar: kaydettikten 1 gün sonra.\nSonra tekrarlar arasında 3 → 7 → 14 → 30 gün bekleyin. Daha sonra her 30 günde bir tekrar edin.';

  @override
  String get vocabReviewDueNote =>
      '“Zamanı geldi” ifadesi, kelimeyi unuttuğunuz değil, planlanan tekrar gününün geldiği anlamına gelir.';

  @override
  String get vocabReviewIllustration =>
      'Bu bir örnek çizimdir, hafızanızın ölçümü değildir.';

  @override
  String get vocabReviewMemory => 'Hafıza';

  @override
  String get vocabReviewTime => 'Zaman';

  @override
  String get vocabReviewWith => 'Tekrarlı';

  @override
  String get vocabReviewWithout => 'Tekrarsız';

  @override
  String get vocabReviewGotIt => 'Anladım';

  @override
  String get aiClearConfirmKeepSummary =>
      'Bu sohbetteki tüm mesajlar, dökümler, kayıtlar ve ekler kalıcı olarak silinsin mi? Son özet korunacak. Bu işlem geri alınamaz.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Bu sohbetteki tüm mesajlar, dökümler, kayıtlar, ekler ve son özet kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Bu sohbetteki tüm kayıtlarınız ve yapay zekâ sesleri silinsin mi? Mesajlar, dökümler, görseller ve özet korunacak. Silinen sesler geri yüklenemez.';

  @override
  String get aiWaitingForReply => 'Yapay zekâ yanıtı bekleniyor…';

  @override
  String get aiCheckingVocabulary => 'Kelime listeniz kontrol ediliyor…';

  @override
  String get rolePlayPause => 'Duraklat';

  @override
  String get rolePlayAdjust => 'Konuşma sırasını ayarla';

  @override
  String get rolePlayAdjustHint => 'Konuşmacının değiştiği satırları işaretle.';

  @override
  String get rolePlayTitle => 'Rol yapma';

  @override
  String get rolePlayChooseRole => 'Rolünü seç';

  @override
  String get rolePlayChooseRoleDescription =>
      'Uzun replikleri sırayla okuyun. Bantera diyalogdaki diğer replikleri çalar.';

  @override
  String get rolePlayFirstRole => 'İlk sen konuş';

  @override
  String get rolePlaySecondRole => 'İkinci sen konuş';

  @override
  String get rolePlaySave => 'Bu kaydı bu cihaza kaydet';

  @override
  String get rolePlayHistory => 'Rol yapma geçmişi';

  @override
  String get rolePlayEmptyHistory => 'Bu ders için henüz kayıt yok.';

  @override
  String get rolePlaySaving => 'Kayıt saklanıyor…';

  @override
  String get rolePlaySaveError => 'Kayıt kaydedilemedi.';

  @override
  String get rolePlayReview => 'Kaydı dinle';

  @override
  String get rolePlayDeleteRecording => 'Bu kayıt silinsin mi?';

  @override
  String get rolePlayStart => 'Rol yapmaya başla';

  @override
  String get rolePlayYourTurn => 'Sıra sende';

  @override
  String get rolePlayPartnerTurn => 'Sıra Bantera’da';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Replik $cue / $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '%$percent eşleşme';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Repliğin tamamını en az %$percent eşleşmeyle oku.';
  }

  @override
  String get rolePlaySkip => 'Atla';

  @override
  String get rolePlaySkipped => 'Atlandı';

  @override
  String get rolePlayListening => 'Mikrofon açık · Şimdi konuşun';

  @override
  String get rolePlayGettingReady => 'Hazırlanıyor…';

  @override
  String get rolePlayTryAgain => 'Tekrar dene';

  @override
  String get rolePlayRetryLine => 'Repliği tekrar söyle.';

  @override
  String get rolePlayCongratulations => 'Tebrikler!';

  @override
  String get rolePlayComplete => 'Diyalog tamamlandı';

  @override
  String get rolePlayPlaybackError => 'Bu replik çalınamadı.';

  @override
  String get rolePlayRecognitionError =>
      'Konuşma tanınamadı. Mikrofon erişimini kontrol edip tekrar dene.';

  @override
  String get rolePlayReplay => 'Yeniden oyna';

  @override
  String get rolePlayFinish => 'Bitti';

  @override
  String get rolePlayHeard => 'Tanınan konuşma';
}
