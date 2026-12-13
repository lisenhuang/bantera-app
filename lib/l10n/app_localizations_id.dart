// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Bantera';

  @override
  String get appTagline => 'Latihan bahasa, kalimat demi kalimat.';

  @override
  String get authContinueWithApple => 'Lanjutkan dengan Apple';

  @override
  String get authContinueWithGoogle => 'Lanjutkan dengan Google';

  @override
  String get authAppleUnavailable =>
      'Masuk dengan Apple tidak tersedia di perangkat ini.';

  @override
  String get authOrSignInEmail => 'atau masuk dengan email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Kata Sandi';

  @override
  String get authSigningIn => 'Sedang masuk...';

  @override
  String get authSignIn => 'Masuk';

  @override
  String get authSignInWithEmail => 'Masuk dengan email';

  @override
  String get validationEnterEmail => 'Masukkan email kamu.';

  @override
  String get validationValidEmail => 'Masukkan email yang valid.';

  @override
  String get validationEnterPassword => 'Masukkan kata sandi kamu.';

  @override
  String get onboardingTitle => 'Siapkan profil kamu';

  @override
  String get onboardingSubtitle =>
      'Ini membantu Bantera menyesuaikan latihan dan chat untukmu.';

  @override
  String get onboardingNameTitle => 'Orang lain harus memanggilmu apa?';

  @override
  String get onboardingNameSubtitle =>
      'Kami mengisinya dari akunmu saat Apple menyediakannya. Kamu bisa mengubahnya sekarang.';

  @override
  String get onboardingClearName => 'Hapus nama';

  @override
  String get onboardingNativeLanguageTitle => 'Apa bahasa ibumu?';

  @override
  String get onboardingNativeLanguageSubtitle =>
      'Bantera menggunakan ini untuk terjemahan dan grup bahasa.';

  @override
  String get onboardingLearningLanguageTitle =>
      'Bahasa apa yang sedang kamu pelajari?';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Ini menentukan konten latihan dan grup belajar.';

  @override
  String get onboardingAvatarTitle => 'Tambahkan foto profil';

  @override
  String get onboardingAvatarSubtitle =>
      'Pilih foto, atau lanjutkan dan Bantera akan membuatkannya untukmu.';

  @override
  String get onboardingAvatarGenderTitle => 'Buat foto profilmu';

  @override
  String get onboardingAvatarGenderBody =>
      'Pilih cara Bantera membuat foto profilmu. Kami tidak menyimpan pilihan ini; pilihan ini hanya digunakan untuk gambar ini.';

  @override
  String get onboardingAvatarGenderMale => 'Pria';

  @override
  String get onboardingAvatarGenderFemale => 'Wanita';

  @override
  String get onboardingChoosePhoto => 'Pilih Foto';

  @override
  String get onboardingChangePhoto => 'Ganti Foto';

  @override
  String get onboardingUseGeneratedAvatar => 'Gunakan avatar buatan saja';

  @override
  String get onboardingUseCurrentPhoto => 'Gunakan foto saat ini';

  @override
  String get onboardingChooseLanguage => 'Pilih bahasa';

  @override
  String get onboardingBack => 'Kembali';

  @override
  String get onboardingFinish => 'Selesai';

  @override
  String get onboardingLoadingProfile => 'Memuat profil...';

  @override
  String get onboardingSavingProfile => 'Menyimpan profil...';

  @override
  String get onboardingLoadFailed => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get onboardingSearchHint => 'Cari bahasa…';

  @override
  String get onboardingRetry => 'Coba Lagi';

  @override
  String get onboardingNoMatching => 'Tidak ada bahasa yang cocok.';

  @override
  String get onboardingFailedSave => 'Gagal menyimpan.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get sectionAppearance => 'Tampilan';

  @override
  String get sectionAccount => 'Akun';

  @override
  String get sectionRateAndShare => 'Beri Nilai & Bagikan';

  @override
  String get sectionLanguage => 'Bahasa Tampilan';

  @override
  String get sectionPermissions => 'Izin';

  @override
  String get sectionNotifications => 'Notifikasi';

  @override
  String get languageSectionSubtitle =>
      'Pilih bahasa tampilan app. Sistem mengikuti pengaturan perangkatmu.';

  @override
  String get themeLabel => 'Tema';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get languageEnglish => 'Inggris';

  @override
  String get languageChineseSimplified => 'Mandarin (Sederhana)';

  @override
  String get languageKorean => 'Korea';

  @override
  String get languageJapanese => 'Jepang';

  @override
  String get signedOutLabel => 'Belum masuk';

  @override
  String get noActiveSession => 'Tidak ada sesi Bantera yang aktif';

  @override
  String signedInWith(String provider) {
    return 'Masuk dengan $provider';
  }

  @override
  String get editProfile => 'Edit Profil';

  @override
  String get more => 'Lainnya';

  @override
  String get appPermissionsTitle => 'Izin App';

  @override
  String get appPermissionsSubtitle =>
      'Tinjau akses yang digunakan Bantera di perangkat ini.';

  @override
  String get permissionsIntro =>
      'Bantera menggunakan pengaturan perangkat ini untuk merekam, membandingkan ucapan, dan akses jaringan.';

  @override
  String get permissionsOpenSettings => 'Buka Pengaturan iPhone';

  @override
  String get permissionsRefresh => 'Segarkan';

  @override
  String get permissionMicrophoneTitle => 'Mikrofon';

  @override
  String get permissionMicrophoneDescription =>
      'Rekam percobaan latihan dan pesan suara.';

  @override
  String get permissionSpeechTitle => 'Pengenalan Ucapan';

  @override
  String get permissionSpeechDescription =>
      'Transkripsikan rekaman latihan dan pesan suara.';

  @override
  String get permissionMobileDataTitle => 'Data Seluler';

  @override
  String get permissionMobileDataDescription =>
      'Gunakan Bantera saat iPhone ini tidak terhubung ke Wi-Fi.';

  @override
  String get permissionStatusAllowed => 'Diizinkan';

  @override
  String get permissionStatusLimited => 'Terbatas';

  @override
  String get permissionStatusNotAllowed => 'Tidak Diizinkan';

  @override
  String get permissionStatusUnknown => 'Tidak Diketahui';

  @override
  String get signOut => 'Keluar';

  @override
  String get signOutDialogTitle => 'Keluar?';

  @override
  String get signOutDialogBody =>
      'Kamu harus masuk lagi untuk menggunakan akunmu.';

  @override
  String get cancel => 'Batal';

  @override
  String get closeLabel => 'Tutup';

  @override
  String get longerDialogues => 'Dialog panjang';

  @override
  String get navDiscover => 'Dialog';

  @override
  String get navCreate => 'Buat';

  @override
  String get navProfile => 'Profil';

  @override
  String get navGoal => 'Target';

  @override
  String get chatsTitle => 'Chat';

  @override
  String get chatNoChatsYet => 'Belum ada chat.';

  @override
  String get chatHideSameNativeSpeakers =>
      'Sembunyikan orang dengan bahasa ibu yang sama';

  @override
  String get chatOnlineSection => 'Online';

  @override
  String get chatDirectMessagesSection => 'DM';

  @override
  String chatAudioDuration(String duration) {
    return 'Audio $duration';
  }

  @override
  String get chatEnableNotifications => 'Aktifkan notifikasi';

  @override
  String get chatMuteNotifications => 'Bisukan notifikasi';

  @override
  String get chatBlockUser => 'Blokir pengguna';

  @override
  String get chatDeleteDm => 'Hapus DM';

  @override
  String get chatCall => 'Panggil';

  @override
  String get chatStartAudioCall => 'Panggilan Suara';

  @override
  String get chatStartVideoCall => 'Panggilan Video';

  @override
  String get chatAudioCalling => 'Memanggil (suara)...';

  @override
  String get chatVideoCalling => 'Memanggil (video)...';

  @override
  String get chatAudioIncoming => 'Panggilan suara masuk';

  @override
  String get chatVideoIncoming => 'Panggilan video masuk';

  @override
  String get chatCallConnecting => 'Menghubungkan...';

  @override
  String get chatCallAccept => 'Terima';

  @override
  String get chatCallDecline => 'Tolak';

  @override
  String get chatCallEnd => 'Akhiri';

  @override
  String get chatCallMute => 'Bisukan';

  @override
  String get chatCallUnmute => 'Bunyikan';

  @override
  String get chatCallSpeaker => 'Speaker';

  @override
  String get chatCallCamera => 'Kamera';

  @override
  String get chatCallSwitchCamera => 'Balik';

  @override
  String get chatCallIssueTitle => 'Masalah panggilan';

  @override
  String get chatCallMicrophoneDenied =>
      'Bantera memerlukan akses mikrofon sebelum memulai panggilan.';

  @override
  String get chatCallMicrophoneSettings =>
      'Akses mikrofon untuk Bantera nonaktif. Buka Pengaturan dan aktifkan untuk panggilan.';

  @override
  String get chatCallCameraDenied =>
      'Bantera memerlukan akses kamera sebelum memulai panggilan video.';

  @override
  String get chatCallCameraSettings =>
      'Akses kamera untuk Bantera nonaktif. Buka Pengaturan dan aktifkan untuk panggilan video.';

  @override
  String get chatCallBusy => 'Pengguna ini sedang dalam panggilan lain.';

  @override
  String get chatCallUnavailable =>
      'Pengguna ini tidak dapat menerima panggilan saat ini.';

  @override
  String get chatCallNetworkRestricted =>
      'Jaringan ini tidak dapat menyambungkan panggilan. Coba Wi-Fi atau jaringan lain.';

  @override
  String get chatCallFailed => 'Panggilan tidak dapat dimulai. Coba lagi.';

  @override
  String get chatGroupReady => 'Grup ini siap untuk pesan audio.';

  @override
  String get chatHoldToStartDm => 'Tahan untuk merekam dan memulai DM.';

  @override
  String get chatNoGroupAudio => 'Belum ada audio di grup.';

  @override
  String get chatNoDmAudio => 'Belum ada audio di DM ini.';

  @override
  String get chatSendingAudio => 'Mengirim audio...';

  @override
  String get chatRecordingReleaseToSend => 'Merekam... lepaskan untuk mengirim';

  @override
  String get chatHoldToRecordAudio => 'Tahan untuk merekam audio';

  @override
  String get chatTapOrHoldToRecordAudio => 'Ketuk atau tahan untuk merekam';

  @override
  String get chatTapToSendAudio => 'Ketuk untuk mengirim';

  @override
  String get chatRecordingStatus => 'Merekam...';

  @override
  String get chatGroupLabel => 'Grup';

  @override
  String get chatNotificationsEnabledForDm =>
      'Notifikasi diaktifkan untuk DM ini.';

  @override
  String get chatNotificationsMutedForDm =>
      'Notifikasi dibisukan untuk DM ini.';

  @override
  String chatBlockUserTitle(String user) {
    return 'Blokir $user?';
  }

  @override
  String get chatBlockUserBody =>
      'Kalian tidak akan saling melihat di DM dan pesan grup bersama sampai kamu membuka blokir.';

  @override
  String chatBlockUserSuccess(String user) {
    return '$user telah diblokir.';
  }

  @override
  String get chatBlockUserFailed =>
      'Tidak dapat memblokir pengguna ini. Coba lagi.';

  @override
  String get chatDeleteMessage => 'Hapus pesan';

  @override
  String get chatDeleteMessageTitle => 'Hapus pesan ini?';

  @override
  String get chatDeleteMessageBody =>
      'Pesan ini akan dihapus untuk semua orang dalam percakapan. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get chatDeleteMessageSuccess => 'Pesan dihapus';

  @override
  String get chatDeleteMessageFailed =>
      'Tidak dapat menghapus pesan. Coba lagi.';

  @override
  String get chatDeleteDmTitle => 'Hapus DM ini?';

  @override
  String get chatDeleteDmBody =>
      'Ini hanya menghapusnya dari daftarmu. Pesan baru dapat memunculkannya kembali nanti.';

  @override
  String get chatMicrophoneRequiredTitle => 'Perlu mikrofon';

  @override
  String get chatMicrophoneRequiredSettings =>
      'Bantera memerlukan akses mikrofon untuk merekam audio chat. Aktifkan di Pengaturan.';

  @override
  String get chatMicrophoneRequiredBody =>
      'Bantera memerlukan akses mikrofon untuk merekam audio chat.';

  @override
  String get chatGroupNotReady => 'Grup ini belum siap.';

  @override
  String get chatMessageAction => 'Kirim Pesan';

  @override
  String get chatRetranscribe => 'Transkripsi Ulang';

  @override
  String get chatTranscribe => 'Transkripsikan';

  @override
  String get chatTranscribingOnDevice => 'Mentranskripsi di iPhone ini...';

  @override
  String get chatTranscriptionFailed => 'Transkripsi gagal. Coba lagi.';

  @override
  String get chatTranslate => 'Terjemahkan';

  @override
  String get chatRetranslate => 'Terjemahkan Ulang';

  @override
  String get chatTranslating => 'Menerjemahkan di iPhone ini...';

  @override
  String get chatTranslationFailed => 'Terjemahan gagal. Coba lagi.';

  @override
  String get chatGroupSettingsTitle => 'Pengaturan grup';

  @override
  String get chatNotifications => 'Notifikasi';

  @override
  String get chatBlockedUsersMenu => 'Pengguna yang Diblokir';

  @override
  String get chatBlockedUsersTitle => 'Pengguna yang Diblokir';

  @override
  String get chatBlockedPeople => 'Orang yang diblokir';

  @override
  String get chatNoBlockedUsers => 'Belum ada pengguna yang diblokir.';

  @override
  String get chatNoBlockedPeople => 'Belum ada orang yang diblokir.';

  @override
  String get chatUnblock => 'Buka Blokir';

  @override
  String chatUnblockUserTitle(String user) {
    return 'Buka blokir $user?';
  }

  @override
  String get chatUnblockUserBody =>
      'Kalian mungkin akan saling melihat lagi di DM dan pesan grup bersama.';

  @override
  String get chatUnblockFailed =>
      'Tidak dapat membuka blokir pengguna ini. Coba lagi.';

  @override
  String get chatNotificationsTitle => 'Notifikasi chat';

  @override
  String get chatNotificationsSubtitle =>
      'Satu pengaturan untuk seluruh akun di semua perangkatmu.';

  @override
  String get chatDisableAllNotificationsTitle => 'Bisukan notifikasi chat?';

  @override
  String get chatDisableAllNotificationsBody =>
      'Ini menonaktifkan peringatan chat, panggilan masuk, dan pengingat AI di semua perangkat Anda. Anda dapat mengaktifkannya lagi dari menu ini atau Pengaturan.';

  @override
  String get chatNotificationsDisabledTitle => 'Notifikasi nonaktif';

  @override
  String get chatNotificationsDisabledSettings =>
      'Aktifkan notifikasi di Pengaturan untuk menerima pemberitahuan chat Bantera.';

  @override
  String get chatNotificationsDisabledBody =>
      'Bantera memerlukan izin notifikasi sebelum pemberitahuan chat dapat diaktifkan.';

  @override
  String get chatNotificationUpdateFailed =>
      'Tidak dapat memperbarui notifikasi chat. Coba lagi.';

  @override
  String get savedTitle => 'Media Tersimpan';

  @override
  String get generateWithAiTitle => 'Buat dengan AI';

  @override
  String get practiceWithVideo => 'Berlatih dengan video';

  @override
  String get practiceLocalVideoTitle => 'Latihan Video Lokal';

  @override
  String get uploadVideoTitle => 'Unggah Video';

  @override
  String get lessonDetailsTitle => 'Detail Pelajaran';

  @override
  String get accountMoreTitle => 'Lainnya';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountSubtitle =>
      'Hapus akun dan data server kamu secara permanen';

  @override
  String get confirmDeletionTitle => 'Konfirmasi penghapusan';

  @override
  String get deleteAccountImmediateBody =>
      'Akunmu akan segera dihapus. Kamu harus membuat akun baru untuk menggunakan Bantera lagi.';

  @override
  String get deleteAccountConfirm => 'Hapus akun';

  @override
  String get couldNotDeleteAccount => 'Tidak dapat menghapus akun. Coba lagi.';

  @override
  String get deleteAccountQuestionTitle => 'Hapus akun?';

  @override
  String get deleteAccountQuestionBody =>
      'Semua informasi dan data pribadimu akan dihapus secara permanen dari server kami dan tidak dapat dipulihkan.';

  @override
  String get typeDeleteLabel => 'Ketik \"DELETE\" untuk melanjutkan';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get confirmLabel => 'Konfirmasi';

  @override
  String get deleteLabel => 'Hapus';

  @override
  String get removeFromListLabel => 'Hapus dari daftar';

  @override
  String get startLabel => 'Mulai';

  @override
  String get doneLabel => 'Selesai';

  @override
  String get discoverSearchHint => 'Cari judul atau transkrip…';

  @override
  String get discoverNoMoreResults => 'Tidak ada hasil lagi';

  @override
  String get discoverSetLearningLanguagePrompt =>
      'Atur bahasa yang kamu pelajari untuk melihat konten di sini';

  @override
  String discoverNoPublicContentInLanguage(String language) {
    return 'Belum ada konten publik dalam bahasa $language';
  }

  @override
  String discoverNoPublicContentInLanguageAtLevel(
    String language,
    String level,
  ) {
    return 'Belum ada konten publik dalam bahasa $language untuk tingkat $level';
  }

  @override
  String get discoverSetLanguageToDiscover =>
      'Atur bahasa yang dipelajari untuk menjelajahi konten';

  @override
  String get mediaStartPractice => 'Mulai Latihan';

  @override
  String get mediaTranscript => 'Transkrip';

  @override
  String mediaTranscriptLineCount(int count) {
    return '($count baris)';
  }

  @override
  String get mediaShow => 'Tampilkan';

  @override
  String get mediaHide => 'Sembunyikan';

  @override
  String get mediaNoTranscriptAvailable => 'Transkrip tidak tersedia.';

  @override
  String get lessonSaveTooltip => 'Simpan';

  @override
  String get lessonUnsaveTooltip => 'Batal Simpan';

  @override
  String get mediaKindAudio => 'Audio';

  @override
  String get mediaKindVideo => 'Video';

  @override
  String get practiceNoCues => 'Tidak ada kalimat';

  @override
  String get practiceTranslating => 'Menerjemahkan…';

  @override
  String get practiceShowTranscript => 'Tampilkan Transkrip';

  @override
  String get practiceTranslate => 'Terjemahkan';

  @override
  String get practiceHideText => 'Sembunyikan Teks';

  @override
  String get practiceTextLabel => 'Teks';

  @override
  String get practiceStop => 'Berhenti';

  @override
  String get practicePlayAll => 'Shadowing';

  @override
  String get practiceCompare => 'Bandingkan';

  @override
  String get practiceRecord => 'Rekam';

  @override
  String get practiceStopRecording => 'Berhenti';

  @override
  String get practiceRecords => 'Rekaman';

  @override
  String get practiceRecordsLocalOnlyFooter =>
      'Percobaan hanya disimpan di perangkat ini dan tidak diunggah.';

  @override
  String get practiceRecordsEmpty =>
      'Belum ada percobaan tersimpan untuk kalimat ini.';

  @override
  String get practiceRecordingProcessError =>
      'Terjadi kesalahan saat memproses rekamanmu.';

  @override
  String get practiceStartOver => 'Mulai Ulang';

  @override
  String get practiceTranscriptHidden => 'Transkrip disembunyikan';

  @override
  String get practiceListenCarefully => 'Dengarkan baik-baik…';

  @override
  String get practiceTranslationUnavailableForCue =>
      'Terjemahan untuk kalimat ini belum tersedia saat ini.';

  @override
  String get practiceChooseTranslationLanguageTitle =>
      'Pilih Bahasa Terjemahan';

  @override
  String get practiceChooseTranslationLanguageDescription =>
      'Bantera akan menerjemahkan latihan mendengar ke bahasa ini dan menyimpannya ke profilmu untuk sesi berikutnya.';

  @override
  String get practiceChangeTranslationLanguageTitle => 'Ubah Bahasa Terjemahan';

  @override
  String get practiceChangeTranslationLanguageDescription =>
      'Pilih bahasa tujuan terjemahan Bantera. Pilihan baru akan disimpan ke profilmu.';

  @override
  String get practiceConfirmTranslationLanguageTitle =>
      'Konfirmasi Bahasa Terjemahan';

  @override
  String get practiceConfirmTranslationLanguageBody =>
      'Bantera akan menyimpan bahasa ini ke profilmu dan menggunakannya sebagai bahasa terjemahan default di latihan mendengar berikutnya.';

  @override
  String get practiceCouldNotSaveTranslationLanguage =>
      'Bantera tidak dapat menyimpan bahasa terjemahanmu.';

  @override
  String get practiceNoTranslationLanguagesFound =>
      'Bantera tidak menemukan bahasa terjemahan apa pun untuk transkrip ini.';

  @override
  String get practicePlayAllTitle => 'Shadowing';

  @override
  String get practicePlayAllDescription => 'Jeda antarkalimat untuk shadowing:';

  @override
  String get practicePlayAllPauseZeroSeconds => '0 dtk';

  @override
  String get practicePlayAllPauseOneSecondLabel => '1 dtk';

  @override
  String get practicePlayAllPauseOneCuePlusOneSecond => '1 kalimat + 1 dtk';

  @override
  String get practicePlayAllPauseOneCuePlusTwoSeconds => '1 kalimat + 2 dtk';

  @override
  String get practicePlayAllTimesPerCueTitle => 'Pengulangan per kalimat';

  @override
  String get practicePlayAllTimesOnce => '1×';

  @override
  String get practicePlayAllTimesTwice => '2×';

  @override
  String get practicePlayAllTimesThrice => '3×';

  @override
  String get practiceSearchLanguagesHint => 'Cari bahasa';

  @override
  String get practiceTranslationInstalled => 'Terpasang';

  @override
  String get practiceTranslationDownload => 'Unduh';

  @override
  String get practiceStartOverTitle => 'Mulai ulang?';

  @override
  String get practiceStartOverBody => 'Kembali ke kalimat pertama?';

  @override
  String get practiceNextFromLastTitle => 'Ke kalimat pertama?';

  @override
  String get practiceNextFromLastBody =>
      'Kamu berada di kalimat terakhir. Kembali ke kalimat pertama?';

  @override
  String get practiceGoToFirstCue => 'Ke kalimat pertama';

  @override
  String get practiceVideoOpenError =>
      'Video yang dipilih tidak dapat dibuka untuk latihan.';

  @override
  String get practiceAudioLoading => 'Memuat audio…';

  @override
  String practiceAudioLoadingPercent(int percent) {
    return 'Memuat audio $percent%';
  }

  @override
  String get practiceAudioError => 'Tidak dapat memuat audio. Coba lagi.';

  @override
  String get compareRecordYourVersion => 'Rekam versimu';

  @override
  String compareTranscriptionLanguage(String locale) {
    return 'Bahasa transkripsi: $locale';
  }

  @override
  String get compareOpenIphoneSettings => 'Buka Pengaturan iPhone';

  @override
  String get comparePauseAttempt => 'Jeda Percobaan';

  @override
  String get comparePlayAttempt => 'Putar Percobaan';

  @override
  String get compareYourTranscribedAttempt => 'Transkrip percobaanmu';

  @override
  String get compareHighlightHint =>
      'Kata yang dikenali berbeda oleh Bantera ditandai.';

  @override
  String get compareUncertainHint =>
      'Kata bergaris titik dikenali, tapi Bantera kurang yakin — periksa pelafalanmu.';

  @override
  String get compareTryAgain => 'Coba Lagi';

  @override
  String get compareDone => 'Selesai';

  @override
  String get compareStatusTranscribing =>
      'Mentranskripsi percobaanmu di iPhone…';

  @override
  String get compareStatusRecording => 'Merekam… Ketuk lagi untuk berhenti.';

  @override
  String get compareStatusSavedAttempt =>
      'Menampilkan percobaan tersimpan untuk kalimat ini. Kamu bisa memutarnya ulang atau mencoba lagi.';

  @override
  String get compareStatusReplayOrRetry =>
      'Kamu bisa memutar ulang percobaan ini atau mencoba kalimat ini lagi.';

  @override
  String get compareStatusTapToRecord =>
      'Ketuk untuk mulai merekam versimu dari kalimat ini.';

  @override
  String get compareCouldNotStartRecording =>
      'Bantera tidak dapat mulai merekam saat ini.';

  @override
  String get compareCouldNotAccessRecording =>
      'Bantera tidak dapat mengakses audio yang direkam.';

  @override
  String get compareNoTranscriptGenerated =>
      'Transkrip tidak dapat dibuat untuk percobaan ini. Coba lagi lebih dekat ke mikrofon.';

  @override
  String get compareRecentAttempts => 'Percobaan terbaru';

  @override
  String get compareAttemptsFooterNote =>
      'Bantera menyimpan percobaanmu di iPhone ini agar kamu bisa meninjau kemajuan pada kalimat yang sama.';

  @override
  String compareMatchedCount(int count) {
    return '$count cocok';
  }

  @override
  String compareDifferentCount(int count) {
    return '$count berbeda';
  }

  @override
  String compareMissingCount(int count) {
    return '$count terlewat';
  }

  @override
  String compareUncertainCount(int count) {
    return '$count kurang jelas';
  }

  @override
  String get compareMicrophoneDeniedPermanent =>
      'Akses mikrofon untuk Bantera nonaktif. Buka Pengaturan iPhone > Bantera > Mikrofon dan aktifkan untuk merekam versimu sendiri.';

  @override
  String get compareMicrophoneDeniedRestricted =>
      'iPhone ini sedang membatasi akses mikrofon untuk Bantera. Periksa Durasi Layar, manajemen perangkat, atau pengaturan sistem untuk mengaktifkannya.';

  @override
  String get compareMicrophoneDeniedDefault =>
      'Izin mikrofon diperlukan untuk merekam versimu sendiri. Jika sebelumnya kamu menutup permintaan izin, buka Pengaturan iPhone > Bantera > Mikrofon dan aktifkan.';

  @override
  String get compareSpeechRecognitionDeniedPermanent =>
      'Akses Pengenalan Ucapan untuk Bantera nonaktif. Buka Pengaturan iPhone > Bantera > Pengenalan Ucapan dan aktifkan untuk membandingkan rekamanmu.';

  @override
  String get compareSpeechRecognitionDeniedRestricted =>
      'iPhone ini sedang membatasi Pengenalan Ucapan untuk Bantera. Periksa Durasi Layar, manajemen perangkat, atau pengaturan sistem untuk mengaktifkannya.';

  @override
  String get compareSpeechRecognitionUnavailable =>
      'Pengenalan Ucapan tidak tersedia di iPhone ini saat ini.';

  @override
  String get compareSpeechRecognitionUnsupportedLocale =>
      'Pengenalan Ucapan tidak tersedia untuk bahasa latihan ini di iPhone ini.';

  @override
  String get comparePlayAttemptTooltip => 'Putar percobaan';

  @override
  String get comparePauseAttemptTooltip => 'Jeda percobaan';

  @override
  String get createWhatToday => 'Mau melakukan apa hari ini?';

  @override
  String get createPracticeVideo => 'Latihan Video';

  @override
  String get createYourMedia => 'Media Kamu';

  @override
  String get createTryAgain => 'Coba Lagi';

  @override
  String get createUploadedVideosEmptyHint =>
      'Video yang kamu unggah akan muncul di sini agar kamu bisa membukanya lagi dan berlatih kalimat demi kalimat.';

  @override
  String get createUploadingTips => 'Tips Mengunggah';

  @override
  String get createUploadingTipsBody =>
      'Buat audiomu di bawah 3 menit agar hasilnya maksimal. Subtitle yang jelas dibuat secara otomatis!';

  @override
  String get createOnThisIphone => 'Di iPhone Ini';

  @override
  String get createLocalVideosEmptyHint =>
      'Video yang kamu latih secara lokal akan disimpan di iPhone ini agar bisa dibuka lagi nanti tanpa transkripsi ulang.';

  @override
  String get createOnDeviceBadge => 'Di Perangkat';

  @override
  String get createSignInToLoadVideos =>
      'Masuk lagi untuk memuat video yang kamu unggah.';

  @override
  String createVideoMetaCues(int count) {
    return '$count kalimat';
  }

  @override
  String get createPublicBadge => 'Publik';

  @override
  String get createPrivateBadge => 'Pribadi';

  @override
  String get createAiBadge => 'AI';

  @override
  String get createDeleteSavedVideoTitle => 'Hapus Video Tersimpan?';

  @override
  String createDeleteSavedVideoBody(String title) {
    return 'Bantera akan menghapus \"$title\" dari iPhone ini beserta kalimat transkrip yang tersimpan.';
  }

  @override
  String get createDeleteMediaTitle => 'Hapus media?';

  @override
  String createDeleteMediaBody(String title) {
    return '\"$title\" dan transkripnya akan dihapus secara permanen. Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get removeFromListTitle => 'Hapus dari daftar?';

  @override
  String get removeFromListBody =>
      'Item ini akan dihapus dari daftar dan tidak dapat dibatalkan.';

  @override
  String get editProfileChangeImage => 'Ganti Foto Profil';

  @override
  String get editProfileUploading => 'Mengunggah…';

  @override
  String get editProfileNameLabel => 'Nama';

  @override
  String get editProfileNameHint => 'Bagaimana Bantera menampilkan namamu?';

  @override
  String get editProfileSaveNameButton => 'Simpan Nama';

  @override
  String get editProfileSaving => 'Menyimpan…';

  @override
  String get editProfileLanguagesSection => 'Bahasa';

  @override
  String get editProfileMyNativeLanguage => 'Bahasa Ibu Saya';

  @override
  String get editProfileMyNativeLanguageSubtitle =>
      'Bahasa ibu atau bahasa pertamamu';

  @override
  String get editProfileLearningLanguage => 'Bahasa yang Dipelajari';

  @override
  String get editProfileLearningLanguageSubtitle =>
      'Bahasa yang ingin kamu latih';

  @override
  String get editProfileImageUpdated => 'Foto profil diperbarui.';

  @override
  String get editProfileNameUpdated => 'Nama diperbarui.';

  @override
  String get editProfileEnterName => 'Masukkan nama.';

  @override
  String get editProfileNameMaxLength => 'Gunakan maksimal 80 karakter.';

  @override
  String get editProfileCouldNotLoadLanguages =>
      'Tidak dapat memuat daftar bahasa.';

  @override
  String get languagePickerNone => 'Tidak ada';

  @override
  String get languagePickerClearSelection => 'Hapus pilihan';

  @override
  String get languagePickerNoMatchingLanguages => 'Bahasa tidak ditemukan.';

  @override
  String languagePickerTotals(int languages, int accents) {
    return '$languages bahasa · $accents aksen';
  }

  @override
  String get editProfileNativeLanguageCleared => 'Bahasa ibu dihapus.';

  @override
  String get editProfileLearningLanguageCleared =>
      'Bahasa yang dipelajari dihapus.';

  @override
  String editProfileNativeLanguageSetTo(String language) {
    return 'Bahasa ibu diatur ke $language.';
  }

  @override
  String editProfileLearningLanguageSetTo(String language) {
    return 'Bahasa yang dipelajari diatur ke $language.';
  }

  @override
  String get profileLanguageSettings => 'Pengaturan Bahasa';

  @override
  String get profileLearningLabel => 'Mempelajari';

  @override
  String get profileNotSet => 'Belum diatur';

  @override
  String get uploadedDetailYourAudio => 'Audio Kamu';

  @override
  String get uploadedDetailYourVideo => 'Video Kamu';

  @override
  String get uploadedDetailDeleteAudioTitle => 'Hapus audio?';

  @override
  String get uploadedDetailDeleteAudioBody =>
      'Audio dan transkripnya akan dihapus secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get uploadedDetailDeleteVideoTitle => 'Hapus video?';

  @override
  String get uploadedDetailDeleteVideoBody =>
      'Video dan transkripnya akan dihapus secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get uploadedDetailAiGenerated => 'Dibuat dengan AI';

  @override
  String get uploadedDetailFileSize => 'Ukuran file';

  @override
  String get uploadedDetailResolution => 'Resolusi';

  @override
  String get uploadedDetailResolutionUnknown => 'Tidak diketahui';

  @override
  String get uploadedDetailTranscribing => 'Mentranskripsi…';

  @override
  String get uploadedDetailNoTranscriptCuesYet =>
      'Belum ada kalimat transkrip.';

  @override
  String uploadedDetailMediaDescription(int count) {
    return 'Klip latihan unggahanmu dengan $count kalimat transkrip.';
  }

  @override
  String get uploadedDetailTranscriptionFailedFallback =>
      'Transkripsi gagal. Menggunakan kalimat perkiraan.';

  @override
  String get uploadedDetailTranscriptionNoCues =>
      'Transkripsi tidak menghasilkan kalimat apa pun.';

  @override
  String get uploadedDetailTranscriptionSourceYourUpload => 'Unggahanmu';

  @override
  String get aiGenLeaveTitle => 'Tinggalkan halaman ini?';

  @override
  String get aiGenLeaveBody =>
      'Audio masih dibuat. Jika keluar sekarang, prosesnya akan dibatalkan.';

  @override
  String get aiGenStay => 'Tetap di Sini';

  @override
  String get aiGenLeave => 'Tinggalkan';

  @override
  String get aiGenLoadingTitle => 'Membuat audiomu…';

  @override
  String get aiGenLoadingSubtitle =>
      'Ini bisa memakan waktu hingga satu menit.';

  @override
  String get aiGenStepPreparingSpeechModel =>
      'Menyiapkan model ucapan di perangkat';

  @override
  String get aiGenStepWritingDialogue => 'Menulis dialog';

  @override
  String get aiGenStepGeneratingAudio => 'Membuat audio';

  @override
  String get aiGenStepAligningAudio => 'Menyelaraskan audio';

  @override
  String get aiGenStepTranscribing => 'Mentranskripsi';

  @override
  String get aiGenStepCorrectingTranscript => 'Mengoreksi transkrip';

  @override
  String get aiGenLanguageSection => 'Bahasa';

  @override
  String get aiGenSetLearningLanguagePrompt =>
      'Atur bahasa yang kamu pelajari untuk mengaktifkan pembuatan';

  @override
  String get aiGenLoadingLanguage => 'Memuat bahasa…';

  @override
  String aiGenLanguageUnsupported(String language) {
    return 'Bahasa \"$language\" tidak didukung untuk pembuatan.';
  }

  @override
  String get aiGenScenarioSection => 'Skenario';

  @override
  String get aiGenScenarioOptionalHint =>
      'Opsional — biarkan kosong untuk skenario acak.';

  @override
  String get aiGenCustomScenarioHint => 'Jelaskan skenariomu…';

  @override
  String get aiGenDurationSection => 'Durasi';

  @override
  String aiGenDurationMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get aiGenGenerateButton => 'Buat';

  @override
  String get aiGenOwnershipNotice =>
      'Audio yang kamu buat di sini menjadi konten komunitas Bantera — dibagikan secara publik sebagai materi latihan untuk semua pelajar.';

  @override
  String get aiGenOwnershipCheckbox =>
      'Bagikan audio ini sebagai konten komunitas Bantera';

  @override
  String get aiGenOwnershipConfirmTitle => 'Bagikan sebagai konten komunitas?';

  @override
  String get aiGenOwnershipConfirmCancel => 'Batal';

  @override
  String get aiGenOwnershipConfirmGenerate => 'Buat';

  @override
  String get aiGenFooterNotice =>
      'AI akan menulis dialog dua pembicara dan mengubahnya menjadi audio. Hasilnya akan disimpan sebagai audio latihan publik.';

  @override
  String get aiScenarioCoffeeShop => 'Kedai kopi';

  @override
  String get aiScenarioLatestNews => 'Berita Terkini';

  @override
  String get aiScenarioAirportReunion => 'Bertemu lagi di bandara';

  @override
  String get aiScenarioGroceryStore => 'Toko kelontong';

  @override
  String get aiScenarioDoctorVisit => 'Periksa ke dokter';

  @override
  String get aiScenarioJobInterview => 'Wawancara kerja';

  @override
  String get aiScenarioNewNeighbour => 'Tetangga baru';

  @override
  String get aiScenarioTechSupport => 'Dukungan teknis';

  @override
  String get aiScenarioBirthdaySurprise => 'Kejutan ulang tahun';

  @override
  String get aiScenarioGymTips => 'Tips gym';

  @override
  String get aiScenarioWeatherSmalltalk => 'Obrolan soal cuaca';

  @override
  String get aiScenarioRestaurantOrder => 'Memesan di restoran';

  @override
  String get aiScenarioBookRecommendation => 'Rekomendasi buku';

  @override
  String get aiScenarioBusDelay => 'Bus terlambat';

  @override
  String get aiScenarioMovieDebate => 'Debat film';

  @override
  String get aiScenarioCustom => 'Kustom…';

  @override
  String get errorNetworkUnreachable =>
      'Tidak dapat terhubung ke Bantera. Periksa koneksi internetmu.';

  @override
  String get errorNetworkCellularBlocked =>
      'Data seluler untuk Bantera nonaktif. Di Pengaturan, buka Bantera dan aktifkan Data Seluler, atau sambungkan ke Wi-Fi.';

  @override
  String get errorTlsConnection => 'Tidak dapat membuat koneksi aman.';

  @override
  String get settingsRateAppPrompt =>
      'Suka dengan Bantera? Beri kami nilai di App Store, itu sangat berarti bagi kami.';

  @override
  String get settingsRateAppButton => 'Beri Nilai di App Store';

  @override
  String get settingsSharePrompt =>
      'Kenal seseorang yang sedang belajar bahasa? Bagikan Bantera kepada mereka.';

  @override
  String get settingsShareButton => 'Bagikan Bantera';

  @override
  String get settingsContactButton => 'Hubungi kami';

  @override
  String get localVideoDescription =>
      'Pilih video dari Foto, pilih bahasa yang diucapkan, lalu biarkan iPhone mentranskripsinya di latar belakang sebelum latihan kalimat demi kalimat.';

  @override
  String get localVideoStep1Title => '1. Pilih video';

  @override
  String get localVideoChooseFromPhotos => 'Pilih dari Foto';

  @override
  String get localVideoChooseDifferent => 'Pilih Video Lain';

  @override
  String get localVideoSelectedFileLabel => 'File yang dipilih';

  @override
  String get localVideoSizeLabel => 'Ukuran';

  @override
  String get localVideoDurationLabel => 'Durasi';

  @override
  String get localVideoLongVideoWarning =>
      'Video ini lebih dari 3 menit, jadi Bantera mungkin perlu waktu lebih lama untuk menyiapkan transkrip dan terjemahan.';

  @override
  String get localVideoStep2Title => '2. Bahasa transkripsi';

  @override
  String get localVideoChooseLanguagePlaceholder =>
      'Pilih bahasa yang diucapkan';

  @override
  String get localVideoLanguageHint =>
      'Bantera mengingat pilihan bahasa terakhirmu dan menyembunyikan transkripsi secara default saat latihan dimulai.';

  @override
  String get localVideoStep3Title => '3. Latihan';

  @override
  String get localVideoPreparing => 'Menyiapkan...';

  @override
  String get localVideoPracticeHint =>
      'Bantera mentranskripsi di perangkat terlebih dahulu, lalu membuka halaman latihan mendengar kalimat demi kalimat tanpa mengunggah apa pun.';

  @override
  String get localVideoStatusLongVideo =>
      'Video ini cukup panjang, jadi Bantera mungkin perlu waktu tambahan untuk mentranskripsi dan menyiapkannya.';

  @override
  String get localVideoStatusTranscribing =>
      'Mentranskripsi di perangkat dan menyiapkan kalimat latihan...';

  @override
  String get localVideoStatusSaving =>
      'Menyimpan video ini ke pustaka latihan di perangkatmu...';

  @override
  String get localVideoStatusTranslationLong =>
      'Transkripsi selesai. Bantera juga sedang menyiapkan terjemahan ke bahasa tersimpanmu, jadi video yang lebih panjang ini mungkin perlu sedikit waktu tambahan.';

  @override
  String get localVideoStatusTranslation =>
      'Transkripsi selesai. Menyiapkan terjemahan ke bahasa tersimpanmu...';

  @override
  String get localVideoPickerTitle => 'Pilih Bahasa Audio';

  @override
  String get savedCuesTitle => 'Kalimat Tersimpan';

  @override
  String get savedCuesEmpty =>
      'Belum ada kalimat tersimpan. Ketuk ikon penanda saat berlatih untuk menyimpan kalimat.';

  @override
  String get savedCuesDeleteTooltip => 'Hapus kalimat tersimpan';

  @override
  String get savedCuesDeleteConfirmTitle => 'Hapus kalimat ini?';

  @override
  String get savedCuesDeleteConfirmBody =>
      'Kalimat ini akan dihapus dari daftar tersimpanmu.';

  @override
  String get savedCuesDeleteAllTooltip => 'Hapus semua kalimat tersimpan';

  @override
  String get savedCuesDeleteAllConfirmTitle => 'Hapus semua kalimat tersimpan?';

  @override
  String get savedCuesDeleteAllConfirmBody =>
      'Semua kalimat tersimpan akan dihapus secara permanen.';

  @override
  String get updateAlertTitle => 'Pembaruan Tersedia';

  @override
  String get updateAlertMessage =>
      'Versi baru Bantera telah tersedia. Perbarui sekarang untuk mendapatkan fitur dan penyempurnaan terbaru.';

  @override
  String get updateCurrentVersionLabel => 'Versi saat ini';

  @override
  String get updateAppStoreVersionLabel => 'Versi App Store';

  @override
  String get updateAlertUpdate => 'Perbarui';

  @override
  String get updateAlertLater => 'Nanti';

  @override
  String get checkForUpdateButton => 'Periksa Pembaruan';

  @override
  String get upToDateAlertTitle => 'Sudah Terbaru';

  @override
  String upToDateAlertMessage(Object version) {
    return 'Bantera $version adalah versi terbaru.';
  }

  @override
  String get sectionSupport => 'Dukungan';

  @override
  String get permissionActionAllow => 'Izinkan';

  @override
  String get audioLevelBeginner => 'Pemula';

  @override
  String get audioLevelIntermediate => 'Menengah';

  @override
  String get audioLevelAdvanced => 'Lanjutan';

  @override
  String get audioLevelAll => 'Semua tingkat';

  @override
  String get audioLevelSelect => 'Pilih tingkat';

  @override
  String get audioLevelSection => 'Tingkat';

  @override
  String get audioLevelRequired => 'Pilih tingkat sebelum membuat audio.';

  @override
  String get wordActivityTitle => 'Pencapaianku';

  @override
  String get wordActivityToday => 'Hari ini';

  @override
  String get wordActivityThisWeek => 'Minggu ini';

  @override
  String get wordActivityTotal => 'Total';

  @override
  String get wordActivityListened => 'Kata yang didengar';

  @override
  String get wordActivitySpoken => 'Kata yang diucapkan';

  @override
  String get wordActivityHint =>
      'Perkiraan berdasarkan transkrip. Pemutaran ulang dihitung lagi.';

  @override
  String get dailyGoalTitle => 'Target harian';

  @override
  String get dailyGoalSet => 'Atur target harian';

  @override
  String get dailyGoalEdit => 'Edit target';

  @override
  String get dailyGoalChoose => 'Pilih target harianmu';

  @override
  String dailyGoalPreset(String minutes) {
    return '$minutes menit per hari';
  }

  @override
  String get dailyGoalHourPreset => '1 jam / hari';

  @override
  String get dailyGoalCustom => 'Kustom';

  @override
  String get dailyGoalListeningTarget => 'Kata didengar per hari';

  @override
  String get dailyGoalSpeakingTarget => 'Kata diucapkan per hari';

  @override
  String dailyGoalEstimate(String minutes) {
    return 'Sekitar $minutes menit';
  }

  @override
  String dailyGoalTimeTotal(String minutes) {
    return 'Total sekitar $minutes menit';
  }

  @override
  String get dailyGoalTimeHint =>
      'Perkiraan: 120 kata didengar dan 60 kata diucapkan per menit. Jeda dan kecepatanmu bisa menambah waktu. Target disimpan di perangkat ini untuk akunmu.';

  @override
  String get dailyGoalValidation =>
      'Masukkan bilangan bulat 0 hingga 100.000. Isi 0 untuk tanpa target.';

  @override
  String get dailyGoalRemove => 'Hapus target';

  @override
  String get dailyGoalRemoveConfirmation =>
      'Hapus target harian dan pengingatnya? Jumlah kata Anda akan tetap tersimpan.';

  @override
  String get dailyGoalReached => 'Target hari ini tercapai';

  @override
  String dailyGoalProgress(String count, String target) {
    return '$count/$target kata';
  }

  @override
  String get dailyGoalSaveFailed => 'Target tidak dapat disimpan. Coba lagi.';

  @override
  String get wordActivityShare => 'Bagikan';

  @override
  String get wordActivityPreview => 'Pratinjau';

  @override
  String wordActivityShareHeading(String language) {
    return 'Ucapkan.\nDengan suaramu.';
  }

  @override
  String get wordActivitySavePhotos => 'Simpan ke Foto';

  @override
  String get wordActivitySaved => 'Disimpan ke Foto';

  @override
  String get wordActivitySaveFailed =>
      'Gambar tidak dapat disimpan. Coba lagi.';

  @override
  String get wordActivityShareFailed =>
      'Gambar tidak dapat dibagikan. Coba lagi.';

  @override
  String get wordActivityPhotoPermission =>
      'Izinkan Bantera menambahkan foto di Pengaturan, lalu coba lagi.';

  @override
  String get wordActivityScanToJoin => 'Pindai untuk berlatih';

  @override
  String get dailyGoalNoRequirement => 'Tanpa target wajib';

  @override
  String wordActivityLearningLanguage(String language) {
    return 'Belajar $language';
  }

  @override
  String get wordActivityLegacyLabel =>
      'Aktivitas sebelumnya (bahasa tidak diketahui)';

  @override
  String get saveLabel => 'Simpan';

  @override
  String get wordActivityShareToNativeGroup => 'Bagikan ke grup bahasa ibu';

  @override
  String get wordActivitySentToGroup => 'Dibagikan ke grup';

  @override
  String get dailyGoalNotificationLabel => 'Pengingat target harian';

  @override
  String get dailyGoalNotificationHint =>
      'Ingatkan jika target harian saya belum selesai. Menggunakan zona waktu saya.';

  @override
  String get dailyGoalReminderTitle => 'Berlatih sedikit lagi hari ini';

  @override
  String get dailyGoalReminderBody =>
      'Target harianmu belum selesai. Terus berlatih mendengarkan dan berbicara.';

  @override
  String get dailyGoalNotificationTime => 'Waktu pengingat';

  @override
  String get dailyGoalRepeatLabel => 'Ulangi';

  @override
  String get dailyGoalRepeatNever => 'Tidak pernah';

  @override
  String get dailyGoalRepeatEveryDay => 'Setiap hari';

  @override
  String get dailyGoalRepeatWeekdays => 'Hari kerja';

  @override
  String get dailyGoalRepeatWeekends => 'Akhir pekan';

  @override
  String get dailyGoalRepeatOnceHint =>
      'Satu pengingat pada waktu pilihan berikutnya, tanpa pengulangan.';

  @override
  String get discoverAllAccents => 'Semua aksen';

  @override
  String get wordActivityShareToday => 'Latihan hari ini';

  @override
  String get wordActivityShareSpokenToday => 'Hari ini mengucapkan';

  @override
  String wordActivityShareWordUnit(int count) {
    return 'kata';
  }

  @override
  String wordActivityShareListened(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Juga mendengarkan $countString kata';
  }

  @override
  String get wordActivityShareEncouragement =>
      'Setiap kata yang diucapkan berarti.';

  @override
  String get wordActivityShareInvitation => 'Latihan bersama. Berani bicara.';

  @override
  String wordActivityListeningSummary(
    String period,
    String progress,
    int count,
  ) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'today': 'Hari ini mendengarkan $progress kata',
      'week': 'Minggu ini mendengarkan $progress kata',
      'other': 'Total sudah mendengarkan $progress kata',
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
      'today': 'Hari ini mengucapkan $progress kata',
      'week': 'Minggu ini mengucapkan $progress kata',
      'other': 'Total sudah mengucapkan $progress kata',
    });
    return '$_temp0';
  }

  @override
  String get wordActivityListening => 'Mendengarkan';

  @override
  String get wordActivitySpeaking => 'Berbicara';

  @override
  String get wordActivityTrend => 'Perkembangan latihan';

  @override
  String get wordActivitySevenDays => '7 hari';

  @override
  String get wordActivityThirtyDays => '30 hari';

  @override
  String get wordActivityWords => 'Kata';

  @override
  String get wordActivityTrendEmpty =>
      'Belum ada latihan tercatat dalam periode ini.';

  @override
  String get wordActivityAllTime => 'Semua';

  @override
  String get profileLibraryTitle => 'Koleksi latihan Anda';

  @override
  String get practiceHistoryTitle => 'Riwayat Latihan';

  @override
  String get practiceHistorySubtitle => 'Lihat progres dan lanjutkan latihan';

  @override
  String get profileSavedMediaSubtitle => 'Audio dan video yang Anda simpan';

  @override
  String get profileSavedCuesSubtitle => 'Ulangi frasa yang ingin dilatih';

  @override
  String practiceHistoryProgress(String completed, String total) {
    return '$completed/$total bagian didengarkan';
  }

  @override
  String get practiceHistoryEmpty => 'Latihan berikutnya dimulai di sini';

  @override
  String get practiceHistoryDeviceNote =>
      'Latih sebuah pelajaran untuk melihat progres di sini. Riwayat disimpan di perangkat ini.';

  @override
  String get practiceHistoryRemoveBody =>
      'Hapus pelajaran ini dari riwayat dan atur ulang progres serta posisi lanjutannya? Media, frasa tersimpan, dan total kata Anda akan tetap ada.';

  @override
  String get practiceHistoryUnavailable =>
      'Media ini sudah tidak ada di perangkat ini. Anda dapat menghapusnya dari riwayat.';

  @override
  String get aiSavedDialogues => 'Dialog tersimpan';

  @override
  String get aiSaveDialogue => 'Simpan dialog';

  @override
  String get aiSaveDialogueConfirmTitle => 'Simpan dialog ini?';

  @override
  String get aiSaveDialogueConfirmBody =>
      'Anda dapat kembali ke pesan ini dari Dialog tersimpan.';

  @override
  String get aiUnsaveDialogue => 'Hapus dari dialog tersimpan';

  @override
  String get aiSavedDialoguesEmpty => 'Belum ada dialog tersimpan';

  @override
  String get aiDialogueYou => 'Anda';

  @override
  String get aiClearHistory => 'Hapus percakapan';

  @override
  String get aiClearHistoryBody =>
      'Hapus pesan AI, audio, dan ingatan percakapan di perangkat ini? Panggilan akan berakhir. Materi belajar, profil, dan jadwal panggilan tetap tersimpan.';

  @override
  String get aiLocalHistory =>
      'Riwayat AI yang diterima tetap di perangkat ini. Konteks terkait dikirim ke AI untuk menjawab. Jadwal dan catatan pengingat disimpan di server. Audio pengingat disimpan sementara hingga diterima atau dibatalkan, maksimal tujuh hari.';

  @override
  String get aiSayingGoodbye => 'Mengucapkan salam perpisahan';

  @override
  String get aiSend => 'Kirim';

  @override
  String get aiPlayAudio => 'Putar audio';

  @override
  String get aiWelcome =>
      'Teman latihan bahasa Anda. Kirim pesan suara atau mulai panggilan audio sembilan menit.';

  @override
  String get aiChatSubtitle => 'Pesan suara dan panggilan audio';

  @override
  String get aiRecordVoiceMessage => 'Rekam pesan suara';

  @override
  String get aiPrivacyNotice => 'Pemberitahuan privasi';

  @override
  String get aiUsageTitle => 'Cara menggunakan';

  @override
  String get aiUsageBody =>
      'Tahan tombol suara lalu lepas untuk mengirim, atau ketuk mikrofon untuk merekam. Rekaman terkirim otomatis setelah 3 menit. Latih berbicara dan menyimak dengan Bantera AI dalam bahasa dan aksen yang Anda pelajari.\n\nKetuk telepon untuk panggilan suara 9 menit. AI akan menyapa terlebih dahulu. Ketuk Terjemahkan pada pesan bila perlu.\n\nKatakan “Telepon saya 10 menit lagi untuk mengingatkan saya berlatih bahasa Inggris”, atau sebutkan jam tertentu. Sertakan hal yang perlu diingatkan. Jika hanya menyebut waktu, AI akan menanyakan tujuannya sebelum menjadwalkan.\n\nAktifkan notifikasi panggilan di iPhone dan tetap terhubung ke internet. Jawab panggilan untuk mendengar pengingat. Panggilan dapat terlambat.\n\nMinta diingatkan berlatih sepuluh menit lagi untuk menerima pesan suara. Katakan “Telepon saya” hanya jika ingin panggilan. Waktu mengikuti zona waktu Anda saat ini. Pengingat disimpan tujuh hari.\n\nRiwayat AI yang diterima tetap di perangkat ini. Konteks terkait dikirim ke AI untuk menjawab. Jadwal dan catatan pengingat disimpan di server. Audio pengingat disimpan sementara hingga diterima atau dibatalkan, maksimal tujuh hari.';

  @override
  String get aiCallConfirmTitle => 'Mulai panggilan suara?';

  @override
  String get aiCallConfirmBody =>
      'Bicara dengan Bantera AI hingga 9 menit. AI akan menyapa terlebih dahulu.';

  @override
  String get aiCallConfirmStart => 'Mulai panggilan';

  @override
  String get aiReplying => 'Bantera AI sedang membalas…';

  @override
  String get aiRemindersTitle => 'Pengingat';

  @override
  String get aiReminderMessage => 'Pesan suara';

  @override
  String get aiReminderCall => 'Panggilan suara';

  @override
  String get aiReminderEmpty => 'Belum ada pengingat';

  @override
  String get aiReminderCancelTitle => 'Batalkan pengingat ini?';

  @override
  String get aiReminderPending => 'Terjadwal';

  @override
  String get aiReminderPreparing => 'Sedang diproses';

  @override
  String get aiReminderReady => 'Siap';

  @override
  String get aiReminderDelivered => 'Terkirim';

  @override
  String get aiReminderCancelled => 'Dibatalkan';

  @override
  String get aiReminderMissedCall => 'Panggilan tak terjawab';

  @override
  String get aiReminderNoAnswerRecorded => 'Tidak ada jawaban tercatat';

  @override
  String get aiReminderFailed => 'Tidak terkirim';

  @override
  String get aiReminderScheduleHelp =>
      'Minta diingatkan berlatih sepuluh menit lagi untuk menerima pesan suara. Katakan “Telepon saya” hanya jika ingin panggilan. Waktu mengikuti zona waktu Anda saat ini. Pengingat disimpan tujuh hari.';

  @override
  String get aiReplyInterrupted => 'Balasan terputus.';

  @override
  String get aiWebSearching => 'Mencari di web…';

  @override
  String get aiWebUnavailable => 'Pencarian tidak tersedia';

  @override
  String get aiWebSources => 'Sumber';

  @override
  String get aiWebSearchHelp =>
      'Minta Bantera AI mencari di web. Perangkat ini mengirim kueri ke DuckDuckGo dan cuplikan hasil ke AI. Ketuk sumber untuk membukanya. Pencarian terkadang tidak tersedia.';

  @override
  String get aiImages => 'Gambar';

  @override
  String get aiImagesSearching => 'Mencari gambar…';

  @override
  String get aiImagesUnavailable => 'Gambar tidak tersedia. Coba lagi nanti.';

  @override
  String get aiImageShare => 'Simpan atau bagikan gambar';

  @override
  String get aiImagesHelp =>
      'Pencarian gambar berjalan di perangkat ini. Anda juga dapat melampirkan hingga 4 gambar dari Kamera, Foto, atau File ke pesan suara. Gambar dan suara dikirim melalui Bantera ke AI untuk diproses; Bantera tidak menyimpan gambar ini di servernya. Salinan tetap ada dalam riwayat chat perangkat ini. Ketuk gambar untuk memperbesar. Gambar web menyertakan tautan sumber untuk hak penggunaan.';

  @override
  String get aiImagesRights => 'Periksa hak penggunaan di sumber';

  @override
  String get vocabTitle => 'Kosakata';

  @override
  String get vocabAdd => 'Tambah kata';

  @override
  String get vocabEdit => 'Edit kata';

  @override
  String get vocabRemove => 'Hapus kata ini?';

  @override
  String get vocabWord => 'Kata atau frasa';

  @override
  String get vocabMeaning => 'Arti singkat';

  @override
  String get vocabExample => 'Contoh (opsional)';

  @override
  String get vocabRequired => 'Isi kolom ini.';

  @override
  String get vocabSaved => 'kata tersimpan';

  @override
  String get vocabDue => 'Perlu diulang';

  @override
  String get vocabAll => 'Semua kata';

  @override
  String get vocabNewest => 'Terbaru';

  @override
  String get vocabOldest => 'Terlama';

  @override
  String get vocabLearned => 'Ditambahkan';

  @override
  String get vocabReviewed => 'Diulang';

  @override
  String get vocabMarkReviewed => 'Tandai sudah diulang';

  @override
  String get vocabSearch => 'Cari kata atau arti';

  @override
  String get vocabEmpty => 'Mulai kumpulkan kata baru di sini';

  @override
  String get vocabNoMatches => 'Tidak ada kata yang cocok';

  @override
  String get vocabDuplicate => 'Kata ini sudah tersimpan.';

  @override
  String get vocabHelp =>
      'Minta Bantera AI menyimpan kata, menjelaskan kata terbaru, atau mengulang kosakata. Anda juga dapat menambah dan mengedit kata di sini.';

  @override
  String get vocabPrivacy =>
      'Hanya disimpan di perangkat ini. Kosakata yang diminta dibagikan ke AI untuk membalas. Menghapus riwayat chat tidak menghapus kosakata.';

  @override
  String get aiKeysTitle => 'Preferensi kunci AI';

  @override
  String get aiKeysDescription =>
      'Berlaku untuk pelajaran dan obrolan suara Google. Perubahan berlaku untuk permintaan baru. Administrator mengelola akses dan kunci.';

  @override
  String get aiKeysRegular => 'Hanya kunci reguler';

  @override
  String get aiKeysFallback => 'Kunci berbayar sebagai cadangan';

  @override
  String get aiKeysPaidOnly => 'Hanya kunci berbayar';

  @override
  String get aiAttachImages => 'Lampirkan gambar';

  @override
  String get aiAttachmentHint =>
      'Tambahkan hingga 4 gambar, lalu rekam pesan suara.';

  @override
  String get aiAttachmentLocked =>
      'Gambar dikunci saat merekam. Batalkan untuk mengubahnya.';

  @override
  String get aiAttachmentError =>
      'Gambar tidak dapat ditambahkan. Coba foto yang lebih kecil atau gambar lain.';

  @override
  String get aiCamera => 'Kamera';

  @override
  String get aiPhotos => 'Foto';

  @override
  String get aiFiles => 'File';

  @override
  String get aiRemoveImage => 'Hapus gambar';

  @override
  String get aiConsentTitle => 'Izinkan berbagi data AI?';

  @override
  String get aiConsentIntro =>
      'Dengan izin Anda, Bantera mengirim data berikut melalui servernya ke penyedia AI untuk fitur yang digunakan.';

  @override
  String get aiConsentGoogle =>
      'Percakapan, pelajaran, dan pengingat: suara, transkrip, gambar terlampir, perintah, riwayat dan ringkasan chat terkait, nama, bahasa dan tingkat, aktivitas latihan, pelajaran dan frasa tersimpan, kosakata yang diminta, zona waktu, dan detail pengingat. Google menggunakannya untuk memahami masukan dan menghasilkan balasan personal, teks pelajaran, dan suara. Google juga dapat menggunakan data dari pemrosesan gratis untuk peningkatan produk dan peninjauan manusia. Jangan bagikan informasi sensitif atau rahasia.';

  @override
  String get aiConsentCloudflare =>
      'Avatar: nama, gender pilihan, dan bahasa. Sampul pelajaran: judul dan bahasa. Cloudflare menggunakan data ini untuk membuat gambar.';

  @override
  String get aiConsentChoice =>
      'Hanya data yang diperlukan yang dikirim. “Nanti saja” tetap memungkinkan fitur tanpa AI. Matikan berbagi berikutnya pada perangkat ini di Pengaturan > Berbagi data AI.';

  @override
  String get aiConsentPolicy => 'Kebijakan Privasi';

  @override
  String get aiConsentDecline => 'Nanti saja';

  @override
  String get aiConsentAgree => 'Setuju dan lanjutkan';

  @override
  String get aiConsentSettings => 'Berbagi data AI';

  @override
  String get aiConsentEnabled =>
      'Berbagi data AI diizinkan pada perangkat ini.';

  @override
  String get aiConsentDisabled =>
      'Berbagi data AI nonaktif pada perangkat ini.';

  @override
  String get aiConsentRevoke => 'Matikan berbagi AI';

  @override
  String get aiConsentExistingRequests =>
      'Permintaan yang sudah dikirim mungkin tetap selesai. Pengingat terjadwal mungkin tetap berjalan; kelola dan batalkan di bawah. Menonaktifkan berbagi tidak menghapus data yang sudah dikirim.';

  @override
  String get aiConsentSaveFailed => 'Pilihan tidak dapat disimpan. Coba lagi.';

  @override
  String get aiConsentSearch =>
      'Jika menggunakan pencarian web atau gambar AI, kueri juga dikirim ke Microsoft Bing, DuckDuckGo atau Wikimedia Commons, dan hasil dapat dibagikan ke Google.';

  @override
  String get navPractice => 'Latihan';

  @override
  String get quickInstruction => 'Dengarkan, lalu ucapkan jawabanmu.';

  @override
  String get quickPreparing => 'Menyiapkan latihan…';

  @override
  String get quickPreparingHint =>
      'Percakapan singkat segera siap. Kami menyiapkan yang berikutnya saat kamu berlatih.';

  @override
  String get quickCue1 => 'Ucapan 1 · Dengarkan';

  @override
  String get quickCue2 => 'Ucapan 2 · Jawabanmu';

  @override
  String get quickSpeakHint =>
      'Ketuk untuk mulai dan ketuk lagi untuk memeriksa, atau tahan saat berbicara dan lepaskan untuk memeriksa.';

  @override
  String get quickSpeak => 'Ketuk atau tahan untuk menjawab';

  @override
  String get quickChecking => 'Memeriksa jawabanmu…';

  @override
  String get quickCorrect => 'Jawaban itu cocok. Bagus.';

  @override
  String get quickIncorrect => 'Coba jawaban lainnya.';

  @override
  String get quickUnclear => 'Kurang terdengar jelas. Silakan coba lagi.';

  @override
  String get quickNext => 'Latihan berikutnya';

  @override
  String get quickAgain => 'Ucapkan lagi';

  @override
  String get quickUnavailable =>
      'Persiapan memerlukan waktu lebih lama. Silakan coba lagi.';

  @override
  String get quickStart => 'Mulai berlatih';

  @override
  String get quickChooseLanguage =>
      'Pilih bahasa yang dipelajari di Edit Profil.';

  @override
  String get quickCallActive => 'Akhiri panggilan sebelum berlatih.';

  @override
  String get goalCelebrationMessage =>
      'Hari ini kamu meluangkan waktu untuk belajar bahasa. Setiap kata berarti.';

  @override
  String get goalCelebrationContinue => 'Terus berlatih';

  @override
  String get quickHeard => 'Yang kami dengar';

  @override
  String get quickCompareReply => 'Bandingkan dengan jawaban ini';

  @override
  String get quickDifferenceHint =>
      'Sorotan menunjukkan perbedaan atau kata yang kurang jelas dikenali, bukan kesalahan pengucapan yang pasti.';

  @override
  String get quickRecognitionNote => 'Pengenalan suara bisa keliru.';

  @override
  String get quickLevelsLink => 'Cara kerja level?';

  @override
  String get quickLevelsIntro =>
      'Setiap bahasa dimulai dari A0. Levelmu menyesuaikan secara otomatis saat berlatih.';

  @override
  String get quickLevelsWindow =>
      'Setelah 12 latihan yang dinilai pada level saat ini, kami meninjau 12 hasil terakhirmu.';

  @override
  String get quickLevelsUp => '10–12 benar: lulus level ini.';

  @override
  String get quickLevelsStay => '5–9 benar: tetap di level ini.';

  @override
  String get quickLevelsDown => '0–4 benar: turun satu level.';

  @override
  String get quickLevelsScoring =>
      'Hanya jawaban pertama yang dikenali dengan jelas pada setiap latihan yang dihitung. Rekaman yang tidak jelas dan latihan yang dilewati tidak dihitung.\n\nA1–C2: Latihan dengan terjemahan tidak dihitung untuk perubahan level. Hasil tanpa terjemahan dihitung saat beralih ke latihan berikutnya.';

  @override
  String get quickLevelsReset =>
      'Setelah level berubah, hitungan 12 latihan dimulai lagi. A0 adalah level terendah dan C2 yang tertinggi.';

  @override
  String get quickSkipTitle => 'Lewati latihan ini?';

  @override
  String get quickSkipMessage =>
      'Kamu belum menyelesaikan latihan ini dengan benar. Lanjut ke latihan berikutnya?';

  @override
  String get quickSkipAction => 'Lewati latihan';

  @override
  String get quickSetGoal => 'Atur target';

  @override
  String get quickShowTranslation => 'Tampilkan terjemahan';

  @override
  String get quickTranslationHint =>
      'Jika terjemahan dibuka, latihan ini tidak dihitung untuk perubahan level.';

  @override
  String get quickTranslationExcluded =>
      'Terjemahan digunakan · Latihan ini tidak mengubah levelmu.';

  @override
  String get quickCompletedToday => 'Selesai hari ini';

  @override
  String get quickChooseLevel => 'Pilih tingkat latihan';

  @override
  String quickCurrentLevel(String level) {
    return 'Tingkat saat ini: $level';
  }

  @override
  String get quickLevelLocked => 'Tingkat belum tercapai';

  @override
  String quickSwitchLevel(String level) {
    return 'Berlatih di $level?';
  }

  @override
  String quickLevelLockedBody(String level, String current) {
    return 'Capai $level melalui latihan untuk membukanya. Tingkatmu saat ini adalah $current.';
  }

  @override
  String quickReviewLevelBody(String current) {
    return 'Tingkat $current dan progresmu tetap tersimpan. Latihan yang lebih mudah tidak memengaruhi perubahan tingkat. Kamu bisa kembali ke $current kapan saja.';
  }

  @override
  String get quickReturnLevelBody =>
      'Lanjutkan di tingkat saat ini. Jawaban tanpa terjemahan akan kembali dihitung untuk perubahan tingkat.';

  @override
  String quickReviewMode(String level) {
    return 'Ulasan · Tingkat saat ini: $level';
  }

  @override
  String get quickA0Label => 'Mulai dari nol';

  @override
  String get quickA0Description =>
      'A0 adalah tahap awal Bantera sebelum A1, terinspirasi oleh Pre-A1. Ini bukan tingkat resmi CEFR. Mulailah dengan kata tunggal dan ungkapan sehari-hari yang pendek.';

  @override
  String get quickA0Hint =>
      'Dengarkan contoh dan pelajari artinya, lalu coba menjawab. A0 menyediakan bantuan belajar; jawaban pertama yang dikenali dengan jelas akan dihitung.';

  @override
  String get quickSave => 'Simpan latihan';

  @override
  String get quickUnsave => 'Hapus dari tersimpan';

  @override
  String get quickSaved => 'Latihan tersimpan';

  @override
  String get quickSavedEmpty =>
      'Belum ada latihan tersimpan. Pilih “Simpan latihan” dari menu … saat berlatih.';

  @override
  String get quickSavedDeviceNote =>
      'Disimpan di perangkat ini untuk akunmu. Dengarkan kembali pertanyaan dan jawabannya. Audio memerlukan koneksi internet.';

  @override
  String get quickSavedError =>
      'Tidak dapat memperbarui latihan tersimpan. Silakan coba lagi.';

  @override
  String get leaderboardTitle => 'Peringkat berbicara';

  @override
  String get leaderboardScope => '30 hari terakhir';

  @override
  String get leaderboardYourPosition => 'Posisimu';

  @override
  String get leaderboardSpokenWords => 'kata diucapkan';

  @override
  String get leaderboardOpen => 'Lihat peringkat';

  @override
  String get leaderboardError => 'Tidak dapat memperbarui. Coba lagi.';

  @override
  String get leaderboardLearner => 'Pelajar';

  @override
  String get leaderboardYou => 'Kamu';

  @override
  String get leaderboardRefresh => 'Perbarui';

  @override
  String get leaderboardLoading => 'Memuat peringkat';

  @override
  String get leaderboardEncouragement =>
      'Setiap percakapan berarti. Berkembanglah dengan ritmemu.';

  @override
  String get leaderboardUpdate =>
      'Peringkat baru tersedia. Perbarui saat kamu siap.';

  @override
  String get leaderboardEmpty =>
      'Belum ada aktivitas berbicara. Mulailah percakapan.';

  @override
  String get leaderboardNoActivity =>
      'Bicaralah di Latihan atau Chat untuk mendapatkan posisi.';

  @override
  String get leaderboardFootnote =>
      'Jumlah sama berbagi peringkat. Hari ini dan 29 hari sebelumnya dalam UTC. Kata offline muncul setelah sinkronisasi.';

  @override
  String get leaderboardLegacy =>
      'Aktivitas lama mempertahankan tanggal aslinya. Aktivitas baru memakai UTC.';

  @override
  String get leaderboardLoadMore => 'Muat lagi';

  @override
  String quickLevelUpTitle(String level) {
    return 'Kamu mencapai $level';
  }

  @override
  String get quickLevelUpBody =>
      'Latihan mendengarkan dan berbicaramu membuahkan hasil. Terus bangun kepercayaan diri melalui setiap percakapan.';

  @override
  String get quickTranslationLanguageLabel => 'Bahasa terjemahan';

  @override
  String get quickTranslationLanguageBody =>
      'Pilih bahasa terjemahan untuk bahasa yang dipelajari ini. Pilihan Anda akan disimpan di perangkat ini.';

  @override
  String get quickTranslationFallbackBody =>
      'Terjemahan dari bahasa yang dipelajari ini ke bahasa ibu Anda tidak tersedia. Pilih bahasa lain. Pilihan Anda akan disimpan untuk bahasa yang dipelajari ini di perangkat ini.';

  @override
  String get quickTranslationDownloadTitle => 'Unduh bahasa terjemahan?';

  @override
  String get quickTranslationDownloadBody =>
      'Ponsel Anda memerlukan berkas bahasa untuk menerjemahkan. Koneksi internet diperlukan untuk mengunduhnya.';

  @override
  String get quickTranslationPreparing => 'Menyiapkan bahasa terjemahan…';

  @override
  String get quickTranslationChoosePrompt =>
      'Pilih bahasa terjemahan untuk melanjutkan.';

  @override
  String get quickTranslationDownloadNeeded =>
      'Unduh bahasa terjemahan untuk melanjutkan.';

  @override
  String practiceExplainTitle(String word) {
    return 'Jelaskan “$word” dengan Bantera AI?';
  }

  @override
  String get practiceExplainAction => 'Tanya AI';

  @override
  String practiceExplainMessage(String word, String sentence) {
    return 'Jelaskan “$word” dalam kalimat ini: $sentence';
  }

  @override
  String get aiVideosSearching => 'Mencari video…';

  @override
  String get aiVideosUnavailable => 'Video tidak ditemukan. Coba lagi nanti.';

  @override
  String get aiPlayVideo => 'Putar video';

  @override
  String get aiVideoEmbedUnavailable =>
      'Video ini tidak dapat diputar di sini. Buka di browser.';

  @override
  String get aiOpenVideoBrowser => 'Buka di browser';

  @override
  String quickPlaybackSpeed(String speed) {
    return 'Kecepatan pemutaran: $speed×. Ketuk untuk mengubah.';
  }

  @override
  String get quickPauseAudio => 'Jeda audio';

  @override
  String get quickResumeAudio => 'Lanjutkan audio';

  @override
  String get quickClearSavedTitle => 'Hapus semua latihan tersimpan?';

  @override
  String get quickClearSavedBody =>
      'Hapus semua latihan yang disimpan untuk akun ini dari perangkat ini?';

  @override
  String get practicePronunciation => 'Pelafalan';

  @override
  String get practicePronunciationPreparing => 'Menyiapkan pelafalan…';

  @override
  String get practicePronunciationUnavailable =>
      'Pelafalan belum tersedia saat ini.';

  @override
  String get practicePronunciationSaveFailed =>
      'Pengaturan pelafalan tidak dapat disimpan.';

  @override
  String get practiceReleaseToCheck => 'Lepaskan untuk memeriksa';

  @override
  String get practiceTapToCheck => 'Ketuk untuk memeriksa';

  @override
  String get practiceMicStarting => 'Menyalakan mikrofon…';

  @override
  String get quickLevelStateLocked => 'Terkunci';

  @override
  String get quickLevelPracticing => 'Sedang berlatih';

  @override
  String get quickLevelPassed => 'Lulus';

  @override
  String get quickLevelStatesExplanation =>
      'Mulai dari A0. Jawab benar minimal 10 dari 12 latihan terakhir yang dinilai untuk lulus dan membuka level berikutnya. Mencapai C2 hanya membukanya; Anda tetap perlu menjawab benar 10 dari 12 untuk menyelesaikannya. Level yang lulus tetap lulus meskipun level lebih mudah disarankan untuk mengulang.';

  @override
  String get storageTitle => 'Penyimpanan & Cache';

  @override
  String get storageMeasured => 'Tersimpan di perangkat ini';

  @override
  String get storageClearable => 'Aman untuk dihapus';

  @override
  String get storageClear => 'Hapus cache';

  @override
  String get storageKeep => 'Tetap di perangkat';

  @override
  String get storageImages => 'Foto & gambar';

  @override
  String get storageSnapshots => 'Papan peringkat & latihan terakhir';

  @override
  String get storageTemporaryAudio => 'Audio latihan sementara';

  @override
  String get storageAiChats => 'Chat AI & rekaman';

  @override
  String get storageDm => 'Pesan langsung & rekaman';

  @override
  String get storagePractice => 'Latihan tersimpan & unduhan';

  @override
  String get storageOther => 'Pengaturan & file lokal lainnya';

  @override
  String get storageScope =>
      'Hanya file aplikasi yang dapat diakses. Instalasi aplikasi dan model bahasa yang dikelola sistem tidak termasuk. File yang sedang digunakan dapat tetap tersimpan dalam cache.';

  @override
  String get storageClearExplanation =>
      'Hapus file cache yang bisa diunduh ulang? Gambar dan latihan dapat diunduh kembali. Rekaman, percakapan, latihan tersimpan, unduhan, dan pengaturan akan tetap ada.';

  @override
  String get storagePrivacy =>
      'Kami menyimpan data di perangkat jika memungkinkan. Permintaan AI, pesan, unggahan, dan sinkronisasi kemajuan tetap mengirim data yang diperlukan fitur tersebut. Menghapus cache tidak menghapus akun atau data server.';

  @override
  String get storageError =>
      'Sebagian data tidak dapat dibaca atau dihapus. Silakan coba lagi.';

  @override
  String storageManageAi(String action) {
    return 'Untuk menghapusnya, buka menu chat AI dan pilih “$action”.';
  }

  @override
  String storageManageDm(String action) {
    return 'Untuk menghapusnya, buka menu percakapan dan pilih “$action”.';
  }

  @override
  String get storageManagePractice =>
      'Untuk menghapus latihan tersimpan atau unduhan, hapus item tersimpan yang terkait.';

  @override
  String get aiClearAudioTitle => 'Hanya audio';

  @override
  String get aiClearAudioBody =>
      'Hapus rekaman Anda dan audio AI. Pesan, transkrip, dan gambar tetap ada.';

  @override
  String get aiClearAllTitle => 'Semua pesan dan audio';

  @override
  String get aiClearAllBody =>
      'Hapus pesan, transkrip, rekaman, dan lampiran percakapan ini.';

  @override
  String get aiKeepSummary => 'Simpan ringkasan terakhir';

  @override
  String get aiKeepSummaryBody =>
      'Simpan ringkasan terbaru sebagai ingatan AI. Pesan terbaru mungkin belum tercakup.';

  @override
  String get aiNoSummary => 'Belum ada ringkasan tersimpan.';

  @override
  String aiClearFreed(String size) {
    return 'Perkiraan ruang yang dibebaskan: $size';
  }

  @override
  String get aiClearNotice =>
      'Panggilan AI yang sedang berlangsung akan berakhir. Kosakata dan pengingat terjadwal tidak berubah.';

  @override
  String get clearAllLabel => 'Hapus semua';

  @override
  String get aiRemindersClearBody =>
      'Hapus semua pengingat, termasuk yang terjadwal? Pengingat tertunda akan dibatalkan di server.';

  @override
  String get aiRemindersRetained =>
      'Beberapa pengingat gagal dihapus dan tetap ditampilkan. Panggilan yang sudah berdering tidak dapat dibatalkan di sini.';

  @override
  String get vocabClearBody =>
      'Hapus semua kosakata tersimpan dan kemajuan ulasannya, termasuk kata yang tersembunyi oleh filter? Ini tidak dapat dibatalkan.';

  @override
  String get vocabReviewHelpTitle => 'Mengapa mengulang kata?';

  @override
  String get vocabReviewHelpBody =>
      'Ingatan memudar seiring waktu. Mengulang kata dengan jeda dapat membantu Anda mengingatnya lebih lama. Ini disebut pengulangan berjarak.';

  @override
  String get leaderboardRollingFootnote =>
      'Periode berakhir saat pembaruan terakhir. Waktu ditampilkan secara lokal. Kata offline muncul setelah sinkronisasi. Versi aplikasi lama mungkin tidak menyertakan aktivitas di awal dan akhir periode karena waktu tepatnya tidak dicatat.';

  @override
  String get leaderboardPeriodFootnote =>
      'Jumlah yang sama berbagi peringkat. Tanggal menggunakan UTC. Kata saat offline muncul setelah sinkronisasi.';

  @override
  String leaderboardOpenChat(String name) {
    return 'Buka chat langsung dengan $name?';
  }

  @override
  String get chatDeleteReceivedBody =>
      'Pesan ini hanya akan dihapus dari perangkat ini. Salinan orang lain tetap ada.';

  @override
  String get adminDeletePractice => 'Hapus latihan';

  @override
  String get adminDeleteDialogue => 'Hapus dialog';

  @override
  String get adminDeleteContentBody =>
      'Hapus konten ini dari server untuk semua orang? Tindakan ini tidak dapat dibatalkan. Salinan yang sudah diunduh mungkin tetap ada di perangkat.';

  @override
  String get widgetAdd => 'Tambahkan widget';

  @override
  String get widgetSuggestionTitle => 'Pantau kemajuan Anda';

  @override
  String get widgetSuggestionBody =>
      'Lihat target harian dan posisi papan peringkat di Layar Utama.';

  @override
  String get widgetHowTo => 'Cara menambahkan widget';

  @override
  String get widgetNotNow => 'Jangan sekarang';

  @override
  String get widgetHideTitle => 'Sembunyikan saran widget?';

  @override
  String get widgetHideBody => 'Petunjuk widget tetap tersedia di Pengaturan.';

  @override
  String get widgetDontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get widgetSaveFailed => 'Pilihan tidak dapat disimpan. Coba lagi.';

  @override
  String get widgetSmall => 'Kecil';

  @override
  String get widgetMedium => 'Sedang';

  @override
  String get widgetLarge => 'Besar';

  @override
  String get widgetExtraLarge => 'Sangat besar';

  @override
  String get widgetStepHold =>
      'Di Layar Utama, sentuh dan tahan area kosong hingga app bergoyang.';

  @override
  String get widgetStepEdit =>
      'Pilih Edit → Tambah Widget. Pada iOS atau iPadOS versi lama, ketuk tombol +.';

  @override
  String get widgetStepSearch =>
      'Cari Bantera dan pilih widget latihan harian.';

  @override
  String get widgetStepAdd =>
      'Geser untuk memilih ukuran, ketuk Tambah Widget, lalu Selesai.';

  @override
  String get widgetPreviewDescription =>
      'Pratinjau widget asli dengan contoh kemajuan.';

  @override
  String get widgetPreviewRetry => 'Muat ulang pratinjau';

  @override
  String get widgetLocalNote =>
      'Tambahkan widget dari Layar Utama. Bantera memeriksa konfigurasinya saat Anda kembali, bukan seberapa sering Anda melihatnya.';

  @override
  String leaderboardPeriodScope(int days) {
    return '$days hari terakhir';
  }

  @override
  String get leaderboardNativeLanguage => 'Bahasa ibu';

  @override
  String get leaderboardLearningLanguage => 'Bahasa yang dipelajari';

  @override
  String get leaderboardIpCountry => 'Negara IP';

  @override
  String get practiceSpeakCorrectReply =>
      'Bagian 2 · Ucapkan jawaban yang benar';

  @override
  String get practiceFirstAnswerHint =>
      'Ucapkan jawaban yang benar dengan lantang.';

  @override
  String get aiClearSavedDialoguesTitle => 'Hapus semua dialog tersimpan?';

  @override
  String get aiClearSavedDialoguesBody =>
      'Hapus semua penanda? Pesan dan audio asli akan tetap ada dalam percakapan.';

  @override
  String get aiUnsaveDialogueBody =>
      'Hapus penanda ini? Pesan dan audio asli akan tetap ada dalam percakapan.';

  @override
  String get vocabReviewScheduleTitle => 'Jadwal pengulangan Anda';

  @override
  String get vocabReviewScheduleBody =>
      'Pengulangan pertama: 1 hari setelah disimpan.\nLalu tunggu 3 → 7 → 14 → 30 hari di antara pengulangan. Setelah itu, ulangi setiap 30 hari.';

  @override
  String get vocabReviewDueNote =>
      '“Jatuh tempo” berarti sudah waktunya mengulang sesuai jadwal, bukan berarti Anda telah melupakan kata tersebut.';

  @override
  String get vocabReviewIllustration =>
      'Ilustrasi, bukan pengukuran ingatan Anda.';

  @override
  String get vocabReviewMemory => 'Ingatan';

  @override
  String get vocabReviewTime => 'Waktu';

  @override
  String get vocabReviewWith => 'Dengan pengulangan';

  @override
  String get vocabReviewWithout => 'Tanpa pengulangan';

  @override
  String get vocabReviewGotIt => 'Mengerti';

  @override
  String get aiClearConfirmKeepSummary =>
      'Hapus permanen semua pesan, transkrip, rekaman, dan lampiran dalam percakapan ini? Ringkasan terakhir akan disimpan. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get aiClearConfirmRemoveSummary =>
      'Hapus permanen semua pesan, transkrip, rekaman, lampiran, dan ringkasan terakhir dalam percakapan ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get aiClearConfirmAudioOnly =>
      'Hapus semua rekaman Anda dan audio AI dalam percakapan ini? Pesan, transkrip, gambar, dan ringkasan tetap tersimpan. Audio yang dihapus tidak dapat dipulihkan.';

  @override
  String get aiWaitingForReply => 'Menunggu AI…';

  @override
  String get aiCheckingVocabulary => 'Memeriksa kosakatamu…';

  @override
  String get rolePlayPause => 'Jeda';

  @override
  String get rolePlayAdjust => 'Atur giliran bicara';

  @override
  String get rolePlayAdjustHint =>
      'Centang setiap baris saat pembicara berganti.';

  @override
  String get rolePlayTitle => 'Bermain peran';

  @override
  String get rolePlayChooseRole => 'Pilih peranmu';

  @override
  String get rolePlayChooseRoleDescription =>
      'Bacakan kalimat panjang secara bergantian. Bantera memutar kalimat lain dari dialog.';

  @override
  String get rolePlayFirstRole => 'Bicara duluan';

  @override
  String get rolePlaySecondRole => 'Bicara kedua';

  @override
  String get rolePlaySave => 'Simpan rekaman ini di perangkat ini';

  @override
  String get rolePlayHistory => 'Riwayat bermain peran';

  @override
  String get rolePlayEmptyHistory =>
      'Belum ada rekaman tersimpan untuk pelajaran ini.';

  @override
  String get rolePlaySaving => 'Menyimpan rekaman…';

  @override
  String get rolePlaySaveError => 'Rekaman tidak dapat disimpan.';

  @override
  String get rolePlayReview => 'Putar rekaman';

  @override
  String get rolePlayDeleteRecording => 'Hapus rekaman ini?';

  @override
  String get rolePlayStart => 'Mulai bermain peran';

  @override
  String get rolePlayYourTurn => 'Giliranmu';

  @override
  String get rolePlayPartnerTurn => 'Giliran Bantera';

  @override
  String rolePlayProgress(int cue, int total) {
    return 'Kalimat $cue dari $total';
  }

  @override
  String rolePlayMatch(int percent) {
    return '$percent% cocok';
  }

  @override
  String rolePlayMatchGoal(int percent) {
    return 'Baca seluruh kalimat dengan kecocokan minimal $percent%.';
  }

  @override
  String get rolePlaySkip => 'Lewati';

  @override
  String get rolePlaySkipped => 'Dilewati';

  @override
  String get rolePlayListening => 'Mikrofon aktif · Silakan bicara';

  @override
  String get rolePlayGettingReady => 'Bersiap…';

  @override
  String get rolePlayTryAgain => 'Coba lagi';

  @override
  String get rolePlayRetryLine => 'Ucapkan kalimat ini sekali lagi.';

  @override
  String get rolePlayCongratulations => 'Selamat!';

  @override
  String get rolePlayComplete => 'Dialog selesai';

  @override
  String get rolePlayPlaybackError => 'Kalimat ini tidak dapat diputar.';

  @override
  String get rolePlayRecognitionError =>
      'Ucapan tidak dapat dikenali. Periksa akses mikrofon dan coba lagi.';

  @override
  String get rolePlayReplay => 'Main lagi';

  @override
  String get rolePlayFinish => 'Selesai';

  @override
  String get rolePlayHeard => 'Ucapan yang dikenali';
}
