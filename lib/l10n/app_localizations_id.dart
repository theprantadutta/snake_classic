// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get settingsSectionLanguage => 'BAHASA';

  @override
  String get languageSystemDefault => 'Default sistem';

  @override
  String get languageSystemDefaultSubtitle => 'Ikuti bahasa perangkatmu';

  @override
  String get commonCancel => 'Batal';

  @override
  String get mpOpponent => 'Lawan';

  @override
  String get mpTimeUpDraw => 'Waktu habis — skornya seri!';

  @override
  String get mpTimeUpYouWon => 'Waktu habis — skormu lebih tinggi.';

  @override
  String get mpTimeUpYouLost => 'Waktu habis — skor lawanmu lebih tinggi.';

  @override
  String get mpMutualCrashDraw => 'Kedua ular menabrak — hasilnya seri!';

  @override
  String get mpMutualCrashYouWon => 'Kedua ular menabrak — kamu menang skor.';

  @override
  String get mpMutualCrashYouLost => 'Kedua ular menabrak — lawan menang skor.';

  @override
  String get mpMatchCancelled => 'Laga dibatalkan.';

  @override
  String get mpLastSnakeStanding =>
      'Lawanmu menabrak. Kamu ular terakhir yang bertahan!';

  @override
  String get mpDeathWall => 'Kamu menabrak dinding.';

  @override
  String get mpDeathSelf => 'Kamu menabrak tubuhmu sendiri.';

  @override
  String get mpDeathOpponent => 'Kamu menabrak lawanmu.';

  @override
  String get mpDeathHeadOn => 'Tabrakan adu kepala!';

  @override
  String get mpDeathForfeit => 'Terlalu lama terputus — kamu dianggap kalah.';

  @override
  String get mpBetterLuck => 'Semoga lain kali lebih beruntung!';

  @override
  String get mpRewardProcessing => 'Memproses hadiah…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count koin',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Keluar dari Laga?';

  @override
  String get mpLeaveGameBody =>
      'Laga tetap berjalan di server — kalau keluar, kamu dianggap kalah.';

  @override
  String get mpLeave => 'Keluar';

  @override
  String get mpReconnecting => 'MENYAMBUNG LAGI…';

  @override
  String get mpReconnectingBody => 'Laga masih berjalan di server.';

  @override
  String get mpGetReady => 'BERSIAPLAH';

  @override
  String get mpDroppingIntoArena => 'Memasuki arena…';

  @override
  String get mpWaitingPlayer => 'Menunggu…';

  @override
  String get mpOut => 'GUGUR';

  @override
  String get mpLength => 'PANJANG';

  @override
  String get mpReconnectingInline => 'menyambung lagi…';

  @override
  String get puSpeedBoost => 'Turbo';

  @override
  String get puInvincibility => 'Kebal';

  @override
  String get puScoreMultiplier => 'Pengganda Skor';

  @override
  String get puSlowMotion => 'Gerak Lambat';

  @override
  String get homeNoAdReady =>
      'Iklan belum siap — coba lagi beberapa detik lagi.';

  @override
  String get homeFreeSpeedBoostTitle => 'Turbo Gratis';

  @override
  String get homeFreeSpeedBoostBody =>
      'Tonton iklan singkat untuk menambah power-up Turbo gratis ke perlengkapanmu. Aktif 5 detik setelah game berikutnya dimulai.';

  @override
  String get homeNotNow => 'Nanti';

  @override
  String get homeWatchAd => 'Tonton iklan';

  @override
  String get homeFreeSpeedBoostAdded => 'Turbo gratis masuk ke perlengkapanmu!';

  @override
  String get homeAdNotFinished =>
      'Iklan belum selesai — tonton sampai habis untuk dapat hadiahnya.';

  @override
  String get homeStartPlaying => 'MULAI MAIN';

  @override
  String get settingsSectionVisual => 'TAMPILAN';

  @override
  String get settingsSectionNotifications => 'NOTIFIKASI';

  @override
  String get settingsSectionUserProfile => 'PROFIL PENGGUNA';

  @override
  String get settingsSectionHelp => 'BANTUAN & TUTORIAL';

  @override
  String get settingsSectionLegal => 'LEGAL';

  @override
  String get settingsSectionPremium => 'FITUR PREMIUM';

  @override
  String get settingsSnapMovement => 'Gerak Snap';

  @override
  String get settingsSnapMovementSubtitle =>
      'Bergerak kotak demi kotak seperti aslinya. Ular langsung belok saat ditekan.';

  @override
  String get gameTurnLeft => 'Belok kiri';

  @override
  String get gameTurnRight => 'Belok kanan';

  @override
  String get gameTurnControls => 'Tombol belok';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Dorong untuk belok';

  @override
  String get wtControlOptionsTitle => 'Kurang suka geser?';

  @override
  String get wtControlOptionsMsg =>
      'Lebih suka tombol? Jeda game dan pilih D-pad, dua tombol Belok besar, atau Joystick mengambang. Nyalakan Gerak Snap kalau mau ular langsung belok saat ditekan. Semuanya juga ada di Pengaturan → Kontrol.';

  @override
  String get insTurnButtons => 'Tombol Belok';

  @override
  String get insTurnButtonsDesc =>
      'Dua tombol besar di tiap sudut: belok kiri, belok kanan. Tidak pernah berbalik arah';

  @override
  String get insJoystick => 'Stik';

  @override
  String get insJoystickDesc =>
      'Sentuh di mana saja di area kontrol, lalu geser ke atas, bawah, kiri, atau kanan';

  @override
  String get insSnap => 'Gerak Snap';

  @override
  String get insSnapDesc =>
      'Bergerak kotak demi kotak seperti aslinya, jadi ular langsung belok saat ditekan';

  @override
  String get settingsOnScreenControls => 'Kontrol di Layar';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-pad, tombol Belok, atau Joystick — pilih di Tata Letak Tombol';

  @override
  String get settingsDPadPosition => 'Posisi D-pad';

  @override
  String get settingsDesktopControls => 'Kontrol Desktop/Web';

  @override
  String get settingsArrowKeys => 'Tombol Panah';

  @override
  String get settingsWasdKeys => 'Tombol WASD';

  @override
  String get settingsSpacebar => 'Spasi';

  @override
  String get settingsMouseClick => 'Klik Mouse';

  @override
  String get settingsChangeDirection => 'Ubah arah';

  @override
  String get settingsPauseResume => 'Jeda/lanjutkan game';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Kontrol Sentuh (jika tersedia)';

  @override
  String get settingsTouchControls => 'Kontrol Sentuh';

  @override
  String get settingsSwipeGestures => 'Gerakan Geser';

  @override
  String get settingsTapScreen => 'Ketuk Layar';

  @override
  String get settingsSwipeUp => 'Geser ke Atas ↑';

  @override
  String get settingsSwipeDown => 'Geser ke Bawah ↓';

  @override
  String get settingsSwipeLeft => 'Geser ke Kiri ←';

  @override
  String get settingsSwipeRight => 'Geser ke Kanan →';

  @override
  String get settingsMoveSnakeUp => 'Gerakkan ular ke atas';

  @override
  String get settingsMoveSnakeDown => 'Gerakkan ular ke bawah';

  @override
  String get settingsMoveSnakeLeft => 'Gerakkan ular ke kiri';

  @override
  String get settingsMoveSnakeRight => 'Gerakkan ular ke kanan';

  @override
  String get settingsGameModeLocked =>
      'Selesaikan game ini dulu untuk ganti mode';

  @override
  String get settingsEasyNote =>
      'Koin, XP, dan pencapaian tetap dihitung di Mudah — hanya skor tertinggi dan papan peringkat yang dijeda.';

  @override
  String get settingsDifficultyLocked =>
      'Selesaikan game ini dulu untuk ganti tingkat kesulitan.';

  @override
  String get settingsBoardSizeLocked =>
      'Selesaikan game ini dulu untuk ganti ukuran papan';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Berapa lama penjelasan tabrakan tampil';

  @override
  String get settingsScreenShake => 'Getaran Layar';

  @override
  String get settingsScreenShakeSubtitle =>
      'Layar berguncang saat tabrakan dan momen seru';

  @override
  String get settingsBrowseThemes => 'LIHAT TEMA';

  @override
  String get settingsSnakeTrail => 'Efek Jejak Ular';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Tampilkan jejak partikel di belakang ular';

  @override
  String get settingsSectionDisplay => 'LAYAR';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'maks. $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Membaca layarmu…';

  @override
  String get settingsDisplayCurrentCaption => 'Refresh rate layarmu saat ini.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Ponselmu menahan Snake Classic di $rate Hz. Untuk menaikkannya, setel refresh rate layar ke Tinggi di pengaturan layar ponselmu.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Penghemat baterai aktif, jadi layarmu mungkin tetap di refresh rate standar sampai kamu mematikannya.';

  @override
  String get settingsDisplayThermalNote =>
      'Perangkatmu sedang hangat. Refresh rate mungkin turun sebentar untuk mendinginkannya, itu normal.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Layar ini hanya punya satu refresh rate, jadi tidak ada yang perlu dibuka. Game sudah semulus mungkin di perangkat ini.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic berjalan di 60 Hz kecuali kamu menyalakan refresh rate lebih tinggi di Suara & Getaran. Refresh rate tinggi terlihat lebih mulus tetapi lebih boros baterai, dan mode hemat daya perangkatmu selalu diutamakan.';

  @override
  String get settingsDisplaySupportedTitle => 'LAYAR INI';

  @override
  String get settingsNotifDailyReminder => 'Pengingat Harian';

  @override
  String get settingsNotifTournament => 'Info Turnamen';

  @override
  String get settingsNotifAchievement => 'Pencapaian Terbuka';

  @override
  String get settingsNotifSocial => 'Kabar Teman';

  @override
  String get settingsNotifSpecialEvents => 'Event Spesial';

  @override
  String get settingsNotSet => 'Belum diatur';

  @override
  String get settingsUsername => 'Nama pengguna';

  @override
  String get settingsGuestAccount => 'Akun Tamu';

  @override
  String get accountSwitchTitle => 'Masuk ke akun yang sudah ada?';

  @override
  String get accountSwitchBody =>
      'Jika akun ini sudah pernah dipakai main Snake Classic, progresnya akan dipulihkan dan menjadi progres yang kamu simpan. Koin, skor, dan statistik dari perangkat ini tidak ikut dipindahkan.\n\nUntuk menyimpan progres perangkat ini, pakai akun yang belum pernah dipakai main.';

  @override
  String get accountSwitchConfirm => 'Tetap masuk';

  @override
  String get settingsAuthenticatedAccount => 'Akun Terverifikasi';

  @override
  String get accountNotBackedUpTitle => 'Belum dicadangkan';

  @override
  String get accountNotBackedUpBody =>
      'Progres ini hanya tersimpan di instalasi ini. Masuk agar bisa dipulihkan setelah instal ulang atau di ponsel baru.';

  @override
  String get settingsChangeUsername => 'GANTI NAMA PENGGUNA';

  @override
  String get settingsGuestSignInHint =>
      'Masuk untuk menyimpan progres dan main bareng teman';

  @override
  String get settingsUsernameVisibleHint =>
      'Nama penggunamu terlihat oleh teman dan di papan peringkat';

  @override
  String get settingsReplayTutorial => 'ULANGI TUTORIAL';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Lihat lagi tur beranda atau tutorial game';

  @override
  String get settingsAboutCredits => 'TENTANG & KREDIT';

  @override
  String get settingsAboutCreditsSubtitle =>
      'Versi aplikasi, kredit, dan tautan';

  @override
  String get settingsRateApp => 'NILAI SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Suka game ini? Tulis ulasan di App Store';

  @override
  String get settingsRateAppSubtitle => 'Suka game ini? Beri kami ulasan!';

  @override
  String get settingsAdPrivacy => 'PRIVASI & PILIHAN IKLAN';

  @override
  String get settingsAdPrivacySubtitle =>
      'Kelola izin iklan yang dipersonalisasi';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Opsi privasi iklan sedang tidak tersedia.';

  @override
  String get settingsReplayDialogTitle => 'Ulangi Tutorial';

  @override
  String get settingsReplayDialogBody => 'Tutorial mana yang mau kamu ulangi?';

  @override
  String get settingsHomeTour => 'Tur Beranda';

  @override
  String get settingsGameTutorial => 'Tutorial Game';

  @override
  String get settingsPrivacyPolicyTitle => 'Kebijakan Privasi';

  @override
  String get settingsPrivacyPolicyButton => 'KEBIJAKAN PRIVASI';

  @override
  String get settingsTermsTitle => 'Ketentuan Penggunaan';

  @override
  String get settingsTermsButton => 'KETENTUAN PENGGUNAAN';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Pembayaran ditagihkan ke akun App Store kamu saat pembelian dikonfirmasi. Langganan diperpanjang otomatis dengan harga dan durasi yang sama kecuali dibatalkan paling lambat 24 jam sebelum periode berjalan berakhir. Kelola atau batalkan kapan saja di pengaturan akunmu setelah pembelian.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Pembayaran ditagihkan ke akun Google Play kamu saat pembelian dikonfirmasi. Langganan diperpanjang otomatis dengan harga dan durasi yang sama kecuali dibatalkan paling lambat 24 jam sebelum periode berjalan berakhir. Kelola atau batalkan kapan saja di pengaturan langganan Google Play kamu setelah pembelian.';

  @override
  String get legalTermsEulaLink => 'Ketentuan Penggunaan (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Ganti Nama Pengguna';

  @override
  String get settingsCurrentLabel => 'Kini:';

  @override
  String get settingsUsernameDialogBody =>
      'Pilih nama pengguna unik yang mewakilimu di dalam game.';

  @override
  String get settingsEnterNewUsername => 'Masukkan nama pengguna baru';

  @override
  String get settingsUsernameRules =>
      '• 3-20 karakter\n• Harus diawali huruf\n• Hanya huruf, angka, dan garis bawah';

  @override
  String get settingsUsernameUpdateFailed => 'Gagal mengganti nama pengguna';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nama pengguna diganti jadi \"$name\"';
  }

  @override
  String get settingsUpdate => 'Perbarui';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Status Premium';

  @override
  String get settingsActiveSubscription => 'Langganan aktif';

  @override
  String get settingsUnlockPremium => 'Buka fitur premium';

  @override
  String settingsRenews(String date) {
    return 'Diperpanjang $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Upgrade ke Pro';

  @override
  String get settingsRestorePurchases => 'Pulihkan Pembelian';

  @override
  String get settingsPurchaseHistory => 'Riwayat Pembelian';

  @override
  String get settingsSnakeCosmetics => 'Kosmetik Ular';

  @override
  String get settingsBattlePass => 'Battle Pass';

  @override
  String settingsTier(int tier) {
    return 'Tier $tier';
  }

  @override
  String get settingsRestoring => 'Memulihkan pembelian...';

  @override
  String get settingsRestored => 'Pembelian berhasil dipulihkan!';

  @override
  String get settingsRestoreFailed => 'Gagal memulihkan pembelian. Coba lagi.';

  @override
  String get settingsNoPurchases => 'Tidak ada pembelian';

  @override
  String get settingsUnknown => 'Tak dikenal';

  @override
  String settingsStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Tgl: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Pembelian #$number';
  }

  @override
  String get settingsDataParseError => 'Gagal membaca data';

  @override
  String get settingsClose => 'Tutup';

  @override
  String get settingsHistoryLoadFailed => 'Gagal memuat riwayat pembelian';

  @override
  String get settingsUnknownDate => 'Tanggal tak ada';

  @override
  String get mpLobbyNoFriends => 'Belum ada teman — tambahkan di layar Teman!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Undang teman ke ruang $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Undangan dikirim ke $name!';
  }

  @override
  String get mpLobbyInviteFailed => 'Undangan gagal dikirim — coba lagi';

  @override
  String get mpLobbyOffline =>
      'Kamu sedang offline. Multiplayer butuh koneksi internet.';

  @override
  String get mpLobbyGo => 'MULAI!';

  @override
  String get mpLobbyGetReady => 'Bersiaplah!';

  @override
  String get mpLobbyRoomCodeCopied => 'Kode ruang disalin!';

  @override
  String get mpLobbyFinding => 'MENCARI...';

  @override
  String get mpLobbySearching => 'MENCARI PEMAIN...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pemain',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Posisi Antrean: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'KONEKSI TERPUTUS';

  @override
  String get mpLobbyConnectionLostBody =>
      'Koneksimu terputus saat kami mencari lawan.\nCek Wi-Fi atau data seluler, lalu coba lagi.';

  @override
  String get mpLobbyTimedOutTitle => 'BELUM ADA LAWAN';

  @override
  String get mpLobbyTimedOutBody =>
      'Pencarian ini lebih lama dari seharusnya.\nCoba lagi — biasanya tidak sampai satu menit.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Koneksi terputus — menunggu tersambung lagi…';

  @override
  String get mpLobbyUnreachableTitle => 'SERVER TAK TERJANGKAU';

  @override
  String get mpLobbyUnreachableBody =>
      'Kami tidak bisa menghubungi server.\nCek koneksimu, lalu coba lagi.';

  @override
  String get mpLobbyGoBack => 'KEMBALI';

  @override
  String get mpLobbyTryAgain => 'COBA LAGI';

  @override
  String get mpLobbyJoinRoom => 'MASUK RUANG';

  @override
  String get mpLobbyEnterRoomCode => 'Masukkan kode ruang';

  @override
  String get mpLobbyWaitingForPlayer => 'Menunggu pemain...';

  @override
  String get mpLobbyStartGame => 'MULAI GAME';

  @override
  String get mpLobbyWaitingForHost => 'Menunggu tuan rumah memulai...';

  @override
  String get mpLobbyReadyDone => 'SIAP!';

  @override
  String get mpModeClassicDesc => 'Duel ular tradisional';

  @override
  String get mpModeSpeedDesc => 'Makin lama makin cepat';

  @override
  String get mpModeSurvivalDesc => 'Ular terakhir yang bertahan menang';

  @override
  String get mpModePowerUpDesc => 'Power-up di mana-mana!';

  @override
  String get mpStatusWaiting => 'Menunggu';

  @override
  String get mpStatusReady => 'Siap';

  @override
  String get mpStatusPlaying => 'Bermain';

  @override
  String get mpStatusCrashed => 'Menabrak';

  @override
  String get mpStatusDisconnected => 'Terputus';

  @override
  String get goNoAdAvailable =>
      'Belum ada iklan saat ini, coba lagi sebentar lagi';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Koin digandakan — bonus +$count koin!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 Bonus +$count koin karena menonton!';
  }

  @override
  String goClaimedTotal(Object count) {
    return '$count koin dari tantangan harian diklaim!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'SKOR TURNAMEN TERKIRIM!';

  @override
  String get goRibbonTournamentFailed => 'SKOR BELUM TERKIRIM — CEK KONEKSI';

  @override
  String get goRibbonTournamentSubmitting => 'MENGIRIM SKOR TURNAMEN…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Iklan singkat sebelum game berikutnya · +$count koin';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Ada iklan singkat sebelum game berikutnya';

  @override
  String get adBreakStarting => 'Iklan dimulai…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Koin';

  @override
  String get storeTabThemes => 'Tema';

  @override
  String get storeTabSkins => 'Skin';

  @override
  String get storeTabTrails => 'Jejak';

  @override
  String get storeTabPowerUps => 'Power-Up';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'BONUS ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Berlangganan sebelum Pro gratismu berakhir';

  @override
  String get storeMonthly => 'Bulanan';

  @override
  String get storeYearly => 'Tahunan';

  @override
  String get storePerMonth => '/bln';

  @override
  String get storePerYear => '/thn';

  @override
  String storeFreeTrialBadge(Object days) {
    return 'Uji coba gratis $days hari';
  }

  @override
  String get storeStartFreeTrial => 'Mulai uji coba gratis';

  @override
  String storePlanDisplayName(Object title) {
    return 'Paket $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Memeriksa…';

  @override
  String get storeYoureOnFreePro => 'Kamu pakai Pro gratis!';

  @override
  String get storeFreePro => 'Pro Gratis';

  @override
  String get storeProMonthly => 'Pro Bulanan';

  @override
  String get storeKeepPro => 'Tetap Pro — Langganan';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Segera berakhir';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Berakhir ${days}hr ${hours}j lagi';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Berakhir ${hours}j ${minutes}m lagi';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Berakhir ${minutes}m lagi';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Memulai pembelian $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Langganan tidak tersedia. Coba lagi nanti.';

  @override
  String get storePurchaseFailed => 'Pembelian gagal. Coba lagi.';

  @override
  String get storePurchasePending =>
      'Pembayaran tertunda. Pembelianmu terbuka setelah dikonfirmasi oleh toko.';

  @override
  String get storeBuyCoins => 'Beli Koin Ular';

  @override
  String get storeEarnFreeCoins => 'Dapatkan Koin Gratis';

  @override
  String get storeEarnPlay => 'Mainkan Game';

  @override
  String get storeEarnPlayReward => '5 koin per game';

  @override
  String get storeEarnDaily => 'Login Harian';

  @override
  String get storeEarnDailyReward => '10-50 koin per hari';

  @override
  String get storeEarnAchievements => 'Pencapaian';

  @override
  String get storeEarnAchievementsReward => '25-100 koin';

  @override
  String get storeEarnTournaments => 'Turnamen';

  @override
  String get storeEarnTournamentsReward => '100+ koin';

  @override
  String get storePopularBadge => 'POPULER';

  @override
  String storeBuyItem(Object name) {
    return 'Beli $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Beli $coins seharga $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Beli - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Memulai pembelian $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Produk tidak tersedia. Coba lagi nanti.';

  @override
  String get storeUnlockedWithPro => 'Terbuka dengan Pro';

  @override
  String get storeIncludedWithPro => 'Termasuk di Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Semua tema di sini milikmu berkat langganan.';

  @override
  String get storeProBannerThemesUpsell =>
      'Langganan Pro untuk membuka semua tema di sini — tanpa pembelian terpisah.';

  @override
  String get storeProBannerSkinsOwned =>
      'Semua skin di sini milikmu berkat langganan.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Langganan Pro untuk membuka semua skin di sini — tanpa pembelian terpisah.';

  @override
  String get storeProBannerTrailsOwned =>
      'Semua jejak di sini milikmu berkat langganan.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Langganan Pro untuk membuka semua jejak di sini — tanpa pembelian terpisah.';

  @override
  String get storePremiumThemes => 'Tema premium';

  @override
  String get storeFreeThemes => 'Tema gratis';

  @override
  String get storeFreeThemesSubtitle =>
      'Selalu tersedia — ganti kembali kapan saja.';

  @override
  String get storeAllThemesBundle => 'Paket Semua Tema';

  @override
  String get storeAllThemesBundleSubtitle => 'Semua 6 tema premium · hemat 33%';

  @override
  String get storeRemoveAdsTitle => 'Hapus Iklan';

  @override
  String get storeRemoveAdsSubtitle =>
      'Sekali bayar · tanpa banner atau iklan pop-up. Iklan bonus tetap opsional.';

  @override
  String get storeRemoveAdsOwned => 'IKLAN DIHAPUS';

  @override
  String get storePillVerifying => 'MEMERIKSA';

  @override
  String get storePillOwned => 'DIMILIKI';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRATIS';

  @override
  String get storePillActive => 'AKTIF';

  @override
  String get storePillApply => 'PAKAI';

  @override
  String get storeThemeDescClassic => 'Tampilan aslinya';

  @override
  String get storeThemeDescModern => 'Bersih dan minimalis';

  @override
  String get storeThemeDescNeon => 'Malam neon menyala';

  @override
  String get storeThemeDescRetro => 'Arcade neon era 80-an';

  @override
  String get storeThemeDescSpace => 'Hamparan bintang kosmik';

  @override
  String get storeThemeDescOcean => 'Birunya laut dalam';

  @override
  String get storeThemeDescCyberpunk => 'Sian & pink elektrik';

  @override
  String get storeThemeDescForest => 'Rimba hijau zamrud';

  @override
  String get storeThemeDescDesert => 'Ngarai + hijau kaktus';

  @override
  String get storeThemeDescCrystal => 'Biru kristal sedingin es';

  @override
  String get storeThemeDescMiamiNights =>
      'Neon senja dan malam berhias pohon palem';

  @override
  String get promoMiamiTitle => 'TEMA BARU';

  @override
  String promoMiamiBody(String date) {
    return 'Peluncuran game terbesar tahun ini pantas dirayakan dengan senja. Miami Nights hadir: neon, pohon palem, dan ular pink. Gratis untuk semua sampai $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Yakin? Sekarang gratis, dan bisa kamu mainkan sampai $date. Setelah itu mulai dijual.';
  }

  @override
  String get promoMiamiSureYes => 'Oke, coba';

  @override
  String get promoMiamiSureNo => 'Tidak, makasih';

  @override
  String get promoMiamiTry => 'Coba gratis';

  @override
  String promoSleightherBody(String date) {
    return 'Salju, pohon pinus, dan lampu hias di papan. Sleighther gratis untuk semua sampai $date, lalu menghilang.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Gratis untuk semua s.d. $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Buka $name seharga $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Memeriksa pembelian $name…';
  }

  @override
  String get storeThemeNotAvailable => 'Tema tidak tersedia. Coba lagi nanti.';

  @override
  String get storeItemNotAvailable => 'Item tidak tersedia. Coba lagi nanti.';

  @override
  String storeEquippedToast(Object name) {
    return '$name dipakai';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Buka $name selamanya seharga $coins koin?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name milikmu! Dipakai.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Kamu butuh $coins koin lagi.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Koin terbarumu masih disinkronkan. Coba lagi sebentar lagi.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Harganya baru saja berubah. Cek harga baru dan coba lagi.';

  @override
  String get storeWeeklyPicks => 'Pilihan minggu ini';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Pilihan dan harga sama untuk semua. Pilihan baru $date.';
  }

  @override
  String get storeWeeklySale => 'DISKON';

  @override
  String get storeCoinLadder => 'Lainnya dengan koin';

  @override
  String coinGoalAffordable(String item) {
    return 'Koinmu cukup: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ ke $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Membeli dengan koin butuh koneksi internet.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Kamu sedang offline. Pembelian butuh koneksi internet.';

  @override
  String get storeOfflineUsdNotice =>
      'Kamu sedang offline, jadi harga ditampilkan dalam dolar AS dan bisa berbeda dari harga lokalmu. Pembelian butuh koneksi internet.';

  @override
  String get storeUsdPricesNotice =>
      'Harga toko tidak termuat, jadi harga ditampilkan dalam dolar AS dan bisa berbeda dari harga lokalmu.';

  @override
  String get storePurchaseNeedsConnection =>
      'Toko sedang tidak bisa dihubungi. Cek koneksi internetmu dan coba lagi.';

  @override
  String get storeCoinCosmeticBusy =>
      'Toko sedang sibuk. Tidak ada koin yang dipotong, coba lagi.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Item ini sedang tidak bisa dibeli dengan koin.';

  @override
  String get dbItemSpeedBoost => 'Turbo';

  @override
  String get dbItemXpBoost => 'XP Season 2× · 24 jam';

  @override
  String get dbItemThemeDay => 'Tema premium · 1 hari';

  @override
  String get storeTrialStart => 'Coba 1 hari · 2 iklan';

  @override
  String get storeTrialOneLeft => 'Coba 1 hari · 1 iklan lagi';

  @override
  String get storeTrialHalfToast => 'Satu iklan lagi dan ini milikmu seharian.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name milikmu selama 24 jam!';
  }

  @override
  String get storePreview => 'Pratinjau';

  @override
  String get storePreviewTitle => 'Pratinjau';

  @override
  String get storePreviewInGame => 'Di game';

  @override
  String get storePreviewHome => 'Beranda';

  @override
  String get storePreviewNote =>
      'Cuma lihat-lihat. Tidak ada yang berubah sampai kamu membeli atau memakainya.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Coba lagi $days hari lagi';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Milikmu $hours jam lagi · beli untuk menyimpannya';
  }

  @override
  String bpXpBoostActive(int hours) {
    return 'XP 2× · sisa $hours jam';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Turbo gratis masuk ke inventarismu!';

  @override
  String get storeWatchAdTitle => 'Tonton iklan — Turbo gratis';

  @override
  String get storeWatchAdReady => 'Menambah 1 Turbo ke perlengkapanmu';

  @override
  String get storeWatchAdNotReady => 'Belum ada iklan saat ini';

  @override
  String get puSpeedBoostDesc =>
      'Ular lebih cepat dan poin 2× selama 9 detik (tanpa bonus poin di turnamen).';

  @override
  String get puInvincibilityDesc =>
      'Tembus dinding dan tubuhmu sendiri selama 8 detik.';

  @override
  String get puScoreMultiplierDesc => 'Poin ganda selama 13 detik.';

  @override
  String get puSlowMotionDesc =>
      'Memperlambat game biar lebih presisi (10 detik).';

  @override
  String get puMagnet => 'Magnet';

  @override
  String get puMagnetDesc => 'Menarik makanan terdekat ke mulutmu (10 detik).';

  @override
  String get puRewind => 'Mundur Waktu';

  @override
  String get puRewindDesc =>
      'Disimpan sampai kamu menabrak, lalu membawamu mundur 2 detik. Sekali per ronde.';

  @override
  String get storePowerUpsInfo =>
      'Beli dengan koin, lalu pasang satu di PERLENGKAPAN pada layar Persiapan sebelum ronde — aktif 5 detik setelah game dimulai.';

  @override
  String get storePowerUps => 'Power-Up';

  @override
  String get storePowerUpBundles => 'Paket Power-Up';

  @override
  String get storeBundlesSubtitle =>
      'Buka beberapa jenis power-up dengan harga diskon.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Koin tidak cukup!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Beli 1 $name seharga $cost koin?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Beli - $cost koin';
  }

  @override
  String get storePurchaseFailedRetry => 'Pembelian gagal. Coba lagi.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name masuk ke perlengkapanmu!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count koin';
  }

  @override
  String get storeBuyUpper => 'BELI';

  @override
  String get storeNeedCoins => 'KOIN KURANG';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name terbuka!';
  }

  @override
  String get modeClassic => 'Klasik';

  @override
  String get modeZen => 'Mode Zen';

  @override
  String get modeSpeedChallenge => 'Tantangan Kecepatan';

  @override
  String get modeMultiFood => 'Multi-Makanan';

  @override
  String get modeSurvival => 'Bertahan Hidup';

  @override
  String get modeTimeAttack => 'Kejar Waktu';

  @override
  String get modePowerUpMadness => 'Pesta Power-Up';

  @override
  String get modePerfectGame => 'Game Sempurna';

  @override
  String get modeClassicDesc => 'Game ular klasik dengan dinding';

  @override
  String get modeZenDesc => 'Tanpa dinding - ular menembus tepi layar';

  @override
  String get modeSpeedChallengeDesc =>
      'Kecepatan naik drastis untuk tantangan maksimal';

  @override
  String get modeMultiFoodDesc => 'Beberapa makanan muncul sekaligus';

  @override
  String get modeSurvivalDesc =>
      'Bertahan selama mungkin dengan nyawa terbatas';

  @override
  String get modeTimeAttackDesc =>
      'Cetak skor setinggi mungkin dalam waktu terbatas';

  @override
  String get modePowerUpMadnessDesc =>
      'Power-up muncul jauh lebih sering — nikmati kekacauannya';

  @override
  String get modePerfectGameDesc =>
      'Jangan pernah melintasi jejakmu sendiri. Injak kotak yang sama, ronde berakhir.';

  @override
  String get diffEasy => 'Mudah';

  @override
  String get diffNormal => 'Normal';

  @override
  String get diffHard => 'Sulit';

  @override
  String get diffEasyDesc =>
      'Ular mulai lebih lambat. Skor tidak masuk papan peringkat.';

  @override
  String get diffNormalDesc => 'Kecepatan asli Snake Classic.';

  @override
  String get diffHardDesc => 'Mulai cepat dan terus makin cepat.';

  @override
  String get themeClassic => 'Klasik';

  @override
  String get themeModern => 'Modern';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Angkasa';

  @override
  String get themeOcean => 'Laut';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Hutan';

  @override
  String get themeDesert => 'Gurun';

  @override
  String get themeCrystal => 'Kristal';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Tema musim dingin terbatas: salju turun dan lampu hias';

  @override
  String get sleightherNotifTitle => 'Sleighther sudah hadir ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Tema musim dingin gratis, hanya sampai $date. Ketuk untuk mencobanya.';
  }

  @override
  String get dpadLeft => 'Kiri';

  @override
  String get dpadCenter => 'Tengah';

  @override
  String get dpadRight => 'Kanan';

  @override
  String get mpModeClassicBattle => 'Duel Klasik';

  @override
  String get mpModeSpeedRun => 'Adu Cepat';

  @override
  String get mpModeSurvivalMode => 'Mode Bertahan Hidup';

  @override
  String get mpModePowerUpMadnessName => 'Pesta Power-Up';

  @override
  String get commonClose => 'Tutup';

  @override
  String get commonRetry => 'Coba lagi';

  @override
  String get pfSigningOut => 'Sedang keluar...';

  @override
  String get pfStatistics => 'Statistik';

  @override
  String get pfReplays => 'Replay';

  @override
  String get pfLoadingStats => 'Memuat statistik...';

  @override
  String get pfPowerUps => 'Power-up';

  @override
  String get pfUpgradeTitle => 'Upgrade ke Akun Google';

  @override
  String get pfUpgradeSubtitle =>
      'Simpan progresmu dan sinkronkan antarperangkat';

  @override
  String get pfBenefitSync => 'Sinkronkan Progres';

  @override
  String get pfBenefitSyncSub => 'di semua perangkat';

  @override
  String get pfBenefitLeaderboards => 'Peringkat Global';

  @override
  String get pfBenefitLeaderboardsSub => 'bersaing sedunia';

  @override
  String get pfBenefitSocial => 'Teman & Sosial';

  @override
  String get pfBenefitSocialSub => 'terhubung dengan pemain';

  @override
  String get pfSignInGoogle => 'Masuk dengan Google';

  @override
  String get pfSignInApple => 'Masuk dengan Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replay tersimpan',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Kelola Akun';

  @override
  String get pfSignOut => 'Keluar';

  @override
  String get pfDeleteAccount => 'Hapus Akun';

  @override
  String get pfDangerZone => 'ZONA BAHAYA';

  @override
  String get pfDangerZoneNote =>
      'Menghapus akun dan progresmu secara permanen. Tidak bisa dibatalkan.';

  @override
  String get pfAppleUpgradeSuccess => 'Berhasil upgrade ke akun Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Apple ID itu sudah punya akun. Keluar dulu, lalu masuk dengan Apple.';

  @override
  String get pfUpgradeFailed => 'Gagal upgrade akun. Coba lagi.';

  @override
  String get pfUpgradeError => 'Terjadi kesalahan saat upgrade akun.';

  @override
  String get pfGoogleUpgradeSuccess => 'Berhasil upgrade ke akun Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Hapus Akun?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Ini akan menghapus permanen akunmu dan semua yang terkait dengannya:\n\n• Skor tertinggi dan statistik\n• Koin dan item yang dibeli\n• Tema, skin, jejak, dan power-up\n• Progres Battle Pass dan tantangan\n• Data papan peringkat dan teman\n\nTindakan ini tidak bisa dibatalkan. Langganan aktif harus dibatalkan terpisah di pengaturan $storeName kamu.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'toko aplikasi perangkat';

  @override
  String get pfAccountDeleted => 'Akunmu sudah dihapus secara permanen.';

  @override
  String get pfDeleteFailed =>
      'Akunmu gagal dihapus. Cek koneksimu dan coba lagi.';

  @override
  String get pfDeleteForever => 'Hapus Selamanya';

  @override
  String get pfSignOutBody =>
      'Yakin mau keluar?\n\nProgresmu akan tersimpan jika kamu masuk dengan Google.';

  @override
  String get pfSignedOut => 'Berhasil keluar 👋';

  @override
  String get stLoading => 'Memuat Statistik...';

  @override
  String get stPerformanceOverview => 'Ringkasan Performa';

  @override
  String get stTotalGames => 'Total Game';

  @override
  String get stWinStreak => 'Streak Menang';

  @override
  String get stGameActivity => 'Aktivitas Game';

  @override
  String get stLongestGame => 'Game Terlama';

  @override
  String get stHighestLevel => 'Level Tertinggi';

  @override
  String get stPerfectGames => 'Game Sempurna';

  @override
  String get stFoodPowerUps => 'Makanan & Power-up';

  @override
  String get stPowerUpsUsed => 'Power-up Terpakai';

  @override
  String get stFavoriteFood => 'Makanan Favorit';

  @override
  String get stFavoritePowerUp => 'Power-up Favorit';

  @override
  String get stPerformanceTrends => 'Tren Performa';

  @override
  String get stOverallTrend => 'Tren Umum';

  @override
  String get stRecentAverage => 'Rata-rata Terkini';

  @override
  String get stBestRecent => 'Terbaik Terkini';

  @override
  String get stConsistency => 'Konsistensi';

  @override
  String get stPlayPatterns => 'Pola Main (7 Hari Terakhir)';

  @override
  String get stWeeklyTime => 'Waktu Mingguan';

  @override
  String get stMostActiveDay => 'Hari Paling Aktif';

  @override
  String get stDailyActivity => 'Aktivitas Harian';

  @override
  String get stAchievementProgress => 'Progres Pencapaian';

  @override
  String get stResetStatistics => 'RESET STATISTIK';

  @override
  String get stResetTitle => 'Reset Statistik?';

  @override
  String get stResetBody =>
      'Ini akan menghapus permanen semua statistik game kamu. Tindakan ini tidak bisa dibatalkan.';

  @override
  String get stReset => 'Reset';

  @override
  String get stNA => 'N/A';

  @override
  String get stExcellent => 'Hebat';

  @override
  String get stGood => 'Bagus';

  @override
  String get stFair => 'Lumayan';

  @override
  String get stPoor => 'Kurang';

  @override
  String get stNone => 'Nihil';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Game Terakhir',
    );
    return 'Progres ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent Selesai';
  }

  @override
  String get stInsights => 'Analisis Performa';

  @override
  String get stInsightPlayMore =>
      'Mainkan lebih banyak game untuk melihat analisis performa!';

  @override
  String get stInsightImproving => 'Mantap! Performamu sedang menanjak.';

  @override
  String get stInsightAboveAverage =>
      'Game terakhirmu jauh di atas rata-ratamu.';

  @override
  String get stInsightDeclined =>
      'Performamu menurun belakangan ini. Coba latihan lebih sering.';

  @override
  String get stInsightPractice =>
      'Fokus menghindari tabrakan dan rencanakan gerakanmu lebih awal.';

  @override
  String get stInsightStable =>
      'Performamu stabil. Tantang dirimu untuk naik level!';

  @override
  String get stInsightPotential =>
      'Kamu berpotensi mencetak skor tinggi - latih konsistensimu.';

  @override
  String get stInsightSolid => 'Performamu tetap solid di game-game terakhir.';

  @override
  String get frTitle => 'Teman';

  @override
  String get frBlockedUsers => 'Pengguna diblokir';

  @override
  String get frSearchHint => 'Cari nama atau email...';

  @override
  String get frSearching => 'Mencari...';

  @override
  String get frSearchTitle => 'Cari Teman';

  @override
  String get frSearchSubtitle => 'Masukkan nama atau email untuk mencari teman';

  @override
  String get frNoUsersFound => 'Pengguna Tidak Ditemukan';

  @override
  String get frNoUsersFoundSub => 'Coba cari dengan nama atau email lain';

  @override
  String get frRequests => 'Permintaan';

  @override
  String get frSearch => 'Cari';

  @override
  String get frNoCacheYet => 'Belum ada cache';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Diperbarui $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · gagal memuat ulang, ketuk untuk coba lagi';
  }

  @override
  String get frJustNow => 'baru saja';

  @override
  String frSecondsAgo(Object count) {
    return '${count}dtk lalu';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count mnt lalu';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count jam lalu';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count hr lalu';
  }

  @override
  String get frLoadingFriends => 'Memuat teman...';

  @override
  String get frNoFriendsYet => 'Belum Ada Teman';

  @override
  String get frNoFriendsSub => 'Cari pengguna untuk dijadikan teman!';

  @override
  String get frNoRequests => 'Tidak Ada Permintaan';

  @override
  String get frNoRequestsSub => 'Permintaan pertemanan akan muncul di sini';

  @override
  String get frChallengeMenu => 'Tantang Bertanding';

  @override
  String get frViewProfile => 'Lihat Profil';

  @override
  String get frRemoveFriend => 'Hapus Teman';

  @override
  String get frBlockUser => 'Blokir Pengguna';

  @override
  String frReceivedHeader(Object count) {
    return 'Diterima ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Terkirim ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count game',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Dikirim $date';
  }

  @override
  String get frPending => 'Tertunda';

  @override
  String get frCancelRequest => 'Batalkan';

  @override
  String get frReject => 'Tolak';

  @override
  String get frAccept => 'Terima';

  @override
  String get frAlreadyFriends => '✓ Teman';

  @override
  String get frAddFriend => 'Tambah';

  @override
  String get frSendRequestFailed =>
      'Permintaan pertemanan gagal dikirim — cek koneksimu dan coba lagi';

  @override
  String get frAcceptFailed =>
      'Permintaan gagal diterima — cek koneksimu dan coba lagi';

  @override
  String get frRejectFailed =>
      'Permintaan gagal ditolak — cek koneksimu dan coba lagi';

  @override
  String get frCancelFailed =>
      'Permintaan gagal dibatalkan — cek koneksimu dan coba lagi';

  @override
  String get frBlockFailed =>
      'Pengguna ini gagal diblokir — cek koneksimu dan coba lagi';

  @override
  String get frSignInSocial =>
      'Masuk untuk menambah teman dan memakai fitur sosial';

  @override
  String get frRequestSent => 'Permintaan terkirim!';

  @override
  String get frRequestAccepted => 'Permintaan pertemanan diterima!';

  @override
  String get frRequestRejected => 'Permintaan pertemanan ditolak';

  @override
  String get frRequestCancelled => 'Permintaan pertemanan dibatalkan';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Tantangan ke $name dikirim!';
  }

  @override
  String get frChallengeFailed => 'Tantangan gagal dikirim — coba lagi';

  @override
  String frBlocked(Object name) {
    return '$name diblokir';
  }

  @override
  String frUnblocked(Object name) {
    return 'Blokir $name dibuka';
  }

  @override
  String get frUnblockFailed => 'Blokir gagal dibuka — coba lagi';

  @override
  String frRemoved(Object name) {
    return '$name dihapus dari teman';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Blokir $name?';
  }

  @override
  String get frBlockBody =>
      'Pengguna ini akan dihapus dari temanmu dan tidak bisa mengirim permintaan pertemanan atau tantangan laga. Tidak ada pemberitahuan untuknya.';

  @override
  String get frBlock => 'Blokir';

  @override
  String get frNoBlocked => 'Belum ada yang kamu blokir.';

  @override
  String get frUnblock => 'Buka blokir';

  @override
  String frHighScoreLine(Object score) {
    return 'Skor Terbaik: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Total Game: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Level: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Status: \"$status\"';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Hapus $name dari daftar temanmu?';
  }

  @override
  String get frRemove => 'Hapus';

  @override
  String get frLeaderboardSubtitle => 'Bersaing dengan temanmu';

  @override
  String get frLoadingLeaderboard => 'Memuat papan peringkat...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Tambah teman untuk melihat papan peringkat pribadimu!';

  @override
  String get frAddFriends => 'Tambah Teman';

  @override
  String get tnTitle => 'Turnamen';

  @override
  String get tnActive => 'Aktif';

  @override
  String get tnHistory => 'Riwayat';

  @override
  String get tnMyStats => 'Statistikku';

  @override
  String get tnLoading => 'Memuat turnamen...';

  @override
  String get tnNoActive => 'Tidak Ada Turnamen Aktif';

  @override
  String get tnNoActiveSub => 'Cek lagi nanti untuk turnamen baru!';

  @override
  String get tnNoHistory => 'Belum Ada Riwayat Turnamen';

  @override
  String get tnNoHistorySub => 'Ikuti turnamen untuk melihat riwayatmu!';

  @override
  String get tnNoStats => 'Belum Ada Statistik Turnamen';

  @override
  String get tnNoStatsSub => 'Ikuti turnamen untuk memantau progresmu!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max pemain';
  }

  @override
  String get tnJoined => 'Sudah ikut';

  @override
  String tnBestScoreChip(Object score) {
    return 'Terbaik: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Peringkat #$rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hadiah tersedia',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Lihat Detail →';

  @override
  String get tnOverviewCard => 'Ringkasan Turnamen';

  @override
  String get tnWins => 'Menang';

  @override
  String get tnTopThree => 'Finis 3 Besar';

  @override
  String get tnBestScore => 'Skor Terbaik';

  @override
  String get tnDetailedStats => 'Statistik Lengkap';

  @override
  String get tnTotalAttempts => 'Total Percobaan';

  @override
  String get tnWinRate => 'Persentase Menang';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Rata-rata Performa';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Turnamen tidak ditemukan';

  @override
  String get tnLoadFailed => 'Gagal memuat turnamen';

  @override
  String get tnLoadingTournament => 'Memuat turnamen...';

  @override
  String get tnGoBack => 'Kembali';

  @override
  String get tnParticipating => 'Kamu ikut serta!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Terbaik: $score • Percobaan: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Peringkat #$rank';
  }

  @override
  String get tnOverview => 'Ringkasan';

  @override
  String get tnLeaderboard => 'Peringkat';

  @override
  String get tnRules => 'Aturan';

  @override
  String get tnLeaderboardFailed => 'Papan peringkat gagal dimuat';

  @override
  String get tnCheckConnection => 'Cek koneksimu dan coba lagi.';

  @override
  String get tnNoParticipants => 'Belum ada peserta';

  @override
  String get tnBeFirst => 'Jadilah yang pertama ikut!';

  @override
  String get tnDescription => 'Deskripsi';

  @override
  String get tnRewards => 'Hadiah';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count percobaan',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Aturan Turnamen';

  @override
  String get tnScoringSystem => 'Sistem Skor';

  @override
  String get tnScoringBody =>
      'Skor tertinggimu selama periode turnamen dihitung untuk peringkat akhir. Kamu boleh main berkali-kali untuk memperbaiki skormu.';

  @override
  String get tnJoining => 'BERGABUNG…';

  @override
  String get tnJoin => 'IKUT TURNAMEN';

  @override
  String get tnPlayNow => 'MAIN SEKARANG';

  @override
  String get tnProUnlimited => 'Pro · Tiket tanpa batas';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Sisa tiket: $count';
  }

  @override
  String get tnNoEntries => 'Tiket habis — ketuk IKUT TURNAMEN untuk beli';

  @override
  String tnStarts(Object time) {
    return 'Mulai $time';
  }

  @override
  String get tnRule1 => 'Main selama periode turnamen agar skormu dihitung';

  @override
  String get tnRule2 =>
      'Boleh main berkali-kali - hanya skor tertinggimu yang dihitung';

  @override
  String get tnRule3 => 'Harus masuk akun untuk ikut serta';

  @override
  String get tnRule4 => 'Peringkat akhir ditentukan saat turnamen selesai';

  @override
  String get tnRuleSpeed => 'Kecepatan game naik drastis tiap 10 poin';

  @override
  String get tnRuleSurvival =>
      'Skor berdasarkan lama bertahan, bukan makanan yang disantap';

  @override
  String get tnRuleNoWalls =>
      'Ular menembus tepi layar, bukan menabrak dinding';

  @override
  String get tnRulePowerUps => 'Power-up muncul setiap 5 detik';

  @override
  String get tnRulePerfect => 'Sekali menabrak, game langsung berakhir';

  @override
  String get tnRuleClassic => 'Berlaku aturan ular standar';

  @override
  String get tnJoinSuccess => 'Berhasil ikut turnamen!';

  @override
  String get tnJoinFailed => 'Gagal ikut turnamen';

  @override
  String get tnJoinError => 'Terjadi kesalahan saat ikut turnamen';

  @override
  String get tnTierBronze => 'Perunggu';

  @override
  String get tnTierSilver => 'Perak';

  @override
  String get tnTierGold => 'Emas';

  @override
  String get tnEntryRequired => 'Butuh Tiket';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Kamu butuh tiket turnamen $tier untuk ikut turnamen ini.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Tiket $tier saat ini: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Pelanggan Pro bebas ikut turnamen tanpa batas.';

  @override
  String get tnFreeBronzeAdded => '🎉 Tiket turnamen Perunggu gratis masuk!';

  @override
  String get tnFreeEntryAd => 'Tiket gratis (iklan)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Beli Tiket $tier - $price';
  }

  @override
  String get acLocked => 'Terkunci';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% selesai';
  }

  @override
  String get acEmpty => 'Tidak ada pencapaian';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Terbaru';

  @override
  String get rpBest => 'Terbaik';

  @override
  String get rpCrashes => 'Tabrakan';

  @override
  String get rpLoading => 'Memuat replay...';

  @override
  String get rpNoRecent => 'Belum ada replay terbaru';

  @override
  String get rpNoBest => 'Belum ada replay terbaik';

  @override
  String get rpNoCrashes => 'Belum ada replay tabrakan';

  @override
  String get rpEmptySub => 'Mainkan beberapa game untuk membuat replay!';

  @override
  String get rpScore => 'Skor';

  @override
  String get rpDuration => 'Durasi';

  @override
  String get rpFood => 'Makanan';

  @override
  String get rpFrames => 'Frame';

  @override
  String get rpMaxLength => 'Panjang Maks.';

  @override
  String get rpWatch => 'Tonton';

  @override
  String get rpYesterday => 'Kemarin';

  @override
  String get rpDeleteTitle => 'Hapus Replay';

  @override
  String rpDeleteBody(Object date) {
    return 'Hapus replay dari $date?';
  }

  @override
  String get rpDelete => 'Hapus';

  @override
  String get rpDeleted => 'Replay dihapus';

  @override
  String get rpDeleteFailed => 'Gagal menghapus replay';

  @override
  String get lbWeeklySub =>
      'Berdasarkan skor terbaikmu dalam satu game minggu ini (reset hari Minggu)';

  @override
  String get lbLoadingGlobal => 'Memuat papan peringkat global...';

  @override
  String get lbLoadingWeekly => 'Memuat papan peringkat mingguan...';

  @override
  String get lbNoScores => 'Belum ada skor';

  @override
  String get lbNoWeekly => 'Belum ada skor minggu ini';

  @override
  String get lbPlayThisWeek => 'Main minggu ini supaya kamu muncul di sini!';

  @override
  String get lbAnonymous => 'Anonim';

  @override
  String get lbPts => 'poin';

  @override
  String bpClaimedToast(Object name) {
    return '$name diklaim!';
  }

  @override
  String get bpLoading => 'Memuat Battle Pass...';

  @override
  String get bpXpEarned => '+50 XP Battle Pass didapat!';

  @override
  String bpHoursLeft(Object hours) {
    return 'sisa $hours jam';
  }

  @override
  String get bpSeasonCompleteUpper => 'SEASON TUNTAS';

  @override
  String get bpSeasonCosmicSerpent => 'Season Ular Kosmik';

  @override
  String get bpUnlockedEverything =>
      'Kamu sudah membuka semua tier di season ini.';

  @override
  String bpTierN(Object tier) {
    return 'Tier $tier';
  }

  @override
  String get bpUnlockWithPro => 'BUKA DENGAN PRO';

  @override
  String get bpAvailableNow => 'TERSEDIA SEKARANG';

  @override
  String bpTierAbbrev(Object tier) {
    return 'T$tier';
  }

  @override
  String get bpClaim => 'KLAIM';

  @override
  String get bpPremiumWaiting => 'Hadiah premium menunggu';

  @override
  String get bpSubscribeToClaim => 'Langganan Pro untuk mengklaimnya.';

  @override
  String get bpHideTiers => 'Sembunyikan tier';

  @override
  String bpViewAllTiers(Object count) {
    return 'Lihat semua $count tier';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'TIER $tier';
  }

  @override
  String get bpUnlocked => 'Terbuka';

  @override
  String bpReachTier(Object tier) {
    return 'Capai Tier $tier untuk membuka';
  }

  @override
  String get bpBetweenSeasons => 'Jeda Antar-Season';

  @override
  String get bpNoSeasonBody =>
      'Sedang tidak ada Battle Pass — season berikutnya akan dimulai otomatis. Cek lagi sebentar lagi.';

  @override
  String get bpCheckNewSeason => 'Cek season baru';

  @override
  String get pbActiveSub => 'Kamu punya akses ke semua fitur premium';

  @override
  String get pbYourPlan => 'Paketmu';

  @override
  String get pbPlanMonthly => 'Bulanan';

  @override
  String get pbPlanYearly => 'Tahunan';

  @override
  String pbRenewsOn(Object date) {
    return 'Diperpanjang $date';
  }

  @override
  String get pbSwitchToYearly => 'Ganti ke tahunan';

  @override
  String get pbSwitchToMonthly => 'Ganti ke bulanan';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Mulai hari ini. Sisa bulan ini dikreditkan, dan setahun lebih murah daripada 12 bulan.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Mulai saat tahun yang sudah dibayar berakhir. Tidak ada tagihan hari ini.';

  @override
  String get pbManageSubscription => 'Kelola langganan';

  @override
  String get pbManageBlurb => 'Batalkan atau ubah pembayaran di toko';

  @override
  String get pbSwitchedToYearly => 'Diganti ke tahunan';

  @override
  String get pbSwitchedToMonthly => 'Bulanan dimulai saat periode ini berakhir';

  @override
  String get pbAllUnlocked => 'Semua di bawah ini milikmu';

  @override
  String get pbFeatLucky => 'Pencari Beruntung — Makanan Spesial Ekstra';

  @override
  String get pbFeatLuckyDesc =>
      'Peluang +50% munculnya makanan spesial langka 50 poin di setiap game';

  @override
  String get pbFeatPowerUps => 'Lebih Banyak Power-up di Game';

  @override
  String get pbFeatPowerUpsDesc =>
      'Peluang +30% power-up muncul di papan selama bermain';

  @override
  String get pbFeatTournament => 'Turnamen';

  @override
  String get pbFeatTournamentDesc =>
      'Ikut semua turnamen gratis selama kamu Pro, plus tiket Perunggu, Perak & Emas tiap periode tagihan — tetap jadi milikmu';

  @override
  String get pbNotAvailable => 'Langganan premium tidak tersedia';

  @override
  String get eaTitleSignIn => 'Masuk dengan Email';

  @override
  String get eaExplainer =>
      'Tambahkan email dan kata sandi ke akunmu agar bisa membeli item, memulihkan saat instal ulang, dan masuk dari perangkat apa pun.';

  @override
  String get eaLinkExisting => 'Tautkan yang Ada';

  @override
  String get eaSignIn => 'Masuk';

  @override
  String get eaCreateAccount => 'Buat Akun';

  @override
  String get eaForgotPassword => 'Lupa kata sandi?';

  @override
  String get eaLinkToExisting => 'Tautkan ke Akun yang Ada';

  @override
  String get eaMinChars => 'Minimal 8 karakter';

  @override
  String eaMinCharsN(Object count) {
    return 'Minimal $count karakter';
  }

  @override
  String get eaCreateAndLink => 'Buat & Tautkan Akun';

  @override
  String get eaEmail => 'Email';

  @override
  String get eaEmailRequired => 'Email wajib diisi';

  @override
  String get eaEmailInvalid => 'Masukkan email yang valid';

  @override
  String get eaPassword => 'Kata sandi';

  @override
  String get eaPasswordRequired => 'Kata sandi wajib diisi';

  @override
  String get eaForgotFirst =>
      'Isi emailmu di atas dulu, lalu ketuk Lupa kata sandi.';

  @override
  String eaResetSent(Object email) {
    return 'Email reset kata sandi dikirim ke $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Alamat email itu tidak valid.';

  @override
  String get eaErrDisabled => 'Akun ini telah dinonaktifkan.';

  @override
  String get eaErrNoAccount => 'Tidak ada akun dengan email itu.';

  @override
  String get eaErrWrongCreds => 'Email atau kata sandi salah.';

  @override
  String get eaErrEmailInUse =>
      'Sudah ada akun dengan email itu. Coba masuk saja.';

  @override
  String get eaErrWeakPassword =>
      'Kata sandi terlalu lemah. Pakai minimal 8 karakter.';

  @override
  String get eaErrNotEnabled =>
      'Masuk dengan email/kata sandi belum diaktifkan. Hubungi dukungan.';

  @override
  String get eaErrTooMany =>
      'Terlalu banyak percobaan. Tunggu beberapa menit dan coba lagi.';

  @override
  String get eaErrNetwork => 'Jaringan bermasalah. Cek koneksimu.';

  @override
  String get eaErrAlreadyLinked =>
      'Akun ini sudah tertaut ke email/kata sandi.';

  @override
  String get eaErrRecentLogin =>
      'Demi keamanan, masuk lagi sebelum menautkan akun.';

  @override
  String get eaErrGeneric => 'Ada yang salah. Coba lagi.';

  @override
  String get faChooseHow => 'Pilih cara kamu mau main:';

  @override
  String get faSigningIn => 'Sedang masuk...';

  @override
  String get faSignInEmail => 'Masuk dengan Email';

  @override
  String get faContinueGuest => 'Lanjut sebagai Tamu';

  @override
  String get faReviewNote =>
      'Baca Kebijakan Privasi dan Ketentuan Penggunaan kami sebelum melanjutkan';

  @override
  String get faAgreeCheckbox =>
      'Aku sudah membaca dan menyetujui Kebijakan Privasi dan Ketentuan Penggunaan';

  @override
  String get faContinueToSignIn => 'Lanjut untuk Masuk';

  @override
  String get faAppleFailed => 'Gagal masuk dengan Apple. Coba lagi.';

  @override
  String get faGoogleFailed => 'Gagal masuk dengan Google. Coba lagi.';

  @override
  String get faUnexpected => 'Terjadi kesalahan tak terduga. Coba lagi.';

  @override
  String get faGuestFailed => 'Gagal lanjut sebagai tamu. Coba lagi.';

  @override
  String get ldInitializing => 'Menyiapkan Snake Classic...';

  @override
  String get ldStepCore => 'Menyiapkan sistem utama...';

  @override
  String get ldStepProfile => 'Membuat profil pemainmu...';

  @override
  String get ldStepPrefs => 'Memuat preferensimu...';

  @override
  String get ldStepCloud => 'Menyinkronkan dengan cloud...';

  @override
  String get ldStepGameData => 'Memuat data game...';

  @override
  String get ldStepAudio => 'Menyiapkan audio...';

  @override
  String get ldStepAds => 'Menyiapkan hadiah...';

  @override
  String get ldStepSetup => 'Memeriksa status persiapan...';

  @override
  String get ldWelcome => 'Selamat datang!';

  @override
  String get ldReady => 'Siap main!';

  @override
  String ldInitFailed(Object error) {
    return 'Gagal memulai: $error';
  }

  @override
  String get ldRetrying => 'Mencoba memulai lagi...';

  @override
  String get ldInitFailedUpper => 'GAGAL MEMULAI';

  @override
  String get ldRetryUpper => 'COBA LAGI';

  @override
  String get pgPreparing => 'MENYIAPKAN ARENA';

  @override
  String get pgTournamentMode => 'MODE TURNAMEN';

  @override
  String get pgDPadControls => 'Kontrol D-pad';

  @override
  String get pgSwipeControls => 'Kontrol Geser';

  @override
  String get pgLevel => 'LEVEL';

  @override
  String get pgBest => 'TERBAIK';

  @override
  String get pgGames => 'GAME';

  @override
  String get pgTapToStart => 'KETUK DI MANA SAJA UNTUK MULAI';

  @override
  String get wtWelcomeTitle => 'Selamat Datang di Game!';

  @override
  String get wtWelcomeMsg =>
      'Yuk belajar main Snake Classic. Tutorial singkat ini akan menunjukkan dasar-dasarnya.';

  @override
  String get wtHudTitle => 'Info Game';

  @override
  String get wtHudMsg =>
      'Bar atas menampilkan skor, level, dan skor tertinggimu. Pantau progresmu sambil bermain!';

  @override
  String get wtControlsTitle => 'Kemudi';

  @override
  String get wtControlsMsg =>
      'Ubah arah dengan menggeser di papan, lewat D-pad, tombol Belok, atau Joystick di layar, atau dengan tombol panah. Pilih gayamu di Pengaturan → Kontrol atau dari menu jeda.';

  @override
  String get wtPracticeRightTitle => 'Coba — belok ke KANAN';

  @override
  String get wtPracticeRightMsg =>
      'Belok kanan untuk lanjut. Geser, D-pad, atau tombol panah, semuanya bisa.';

  @override
  String get wtPracticeUpTitle => 'Bagus — sekarang ke ATAS';

  @override
  String get wtPracticeUpMsg => 'Belok ke atas untuk lanjut.';

  @override
  String get wtFoodTitle => 'Makan dan Tumbuh';

  @override
  String get wtFoodMsg =>
      'Arahkan ularmu untuk menyantap makanan yang muncul di papan. Setiap makanan membuat ularmu makin panjang!';

  @override
  String get wtComboTitle => 'Bangun Kombo';

  @override
  String get wtComboMsg =>
      'Terus makan tanpa mati untuk membangun kombo. 5 gigitan dapat 1,5×, 10 dapat 2×, 20 dapat 3×. Ikon api di dekat skormu makin panas dan berdenyut saat kombomu naik.';

  @override
  String get wtPowerUpsTitle => 'Power-up';

  @override
  String get wtPowerUpsMsg =>
      'Ikon berkilau kadang muncul — santap untuk mengaktifkannya. Lingkaran di ikonnya menyusut saat efeknya hampir habis, dan waktunya berhenti kalau kamu menjeda game.';

  @override
  String get wtWallsTitle => 'Hindari Dinding!';

  @override
  String get wtWallsMsg =>
      'Jangan menabrak tepi papan - kena dinding, game berakhir!';

  @override
  String get wtSelfTitle => 'Awas Tubuh Sendiri!';

  @override
  String get wtSelfMsg =>
      'Makin panjang ularmu, makin hati-hati jangan sampai menabrak tubuh sendiri!';

  @override
  String get wtPauseTitle => 'Jeda Kapan Saja';

  @override
  String get wtPauseMsg =>
      'Ketuk ikon jeda untuk menghentikan ronde. Dari sana kamu bisa lanjut, mengulang, membuka Panduan Game, mengulangi tutorial ini, mengganti kontrol, atau menyalakan Gerak Snap.';

  @override
  String get wtReadyTitle => 'Kamu Siap!';

  @override
  String get wtReadyMsg =>
      'Semoga sukses! Buka Panduan Game di menu jeda kapan saja untuk membaca soal kombo, power-up, mode, dan info tabrakan. Cek Profil untuk melihat pencapaian terbuka saat kamu meraih target.';

  @override
  String get wtStartPlaying => 'Mulai Main!';

  @override
  String get wtSkipTutorial => 'Lewati Tutorial';

  @override
  String get wtSwipeRightUpper => 'BELOK KANAN';

  @override
  String get wtSwipeLeftUpper => 'BELOK KIRI';

  @override
  String get wtSwipeUpUpper => 'BELOK KE ATAS';

  @override
  String get wtSwipeDownUpper => 'BELOK KE BAWAH';

  @override
  String get wtSwipeAnywhereScreen => 'Geser, D-pad, atau tombol panah';

  @override
  String get wtSwipeAnywhere => 'Giliranmu!';

  @override
  String get wtGotIt => 'Oke, paham!';

  @override
  String get wtNext => 'Lanjut';

  @override
  String get wtSkip => 'Lewati';

  @override
  String get wtWaiting => 'Menunggu...';

  @override
  String get hwDailyTitle => 'Tantangan Harian';

  @override
  String get hwDailyMsg =>
      'Selesaikan tantangan harian untuk bonus koin dan hadiah. Tantangan baru setiap hari!';

  @override
  String get hudTournamentBadge => 'TURNAMEN';

  @override
  String get poStore => 'Toko';

  @override
  String get poSnapOn => 'SNAP: AKTIF';

  @override
  String get poSnapOff => 'SNAP: MATI';

  @override
  String get updateReadyTitle => 'Pembaruan siap';

  @override
  String get updateReadyRestart => 'Mulai ulang';

  @override
  String get poUpdateReady => 'MULAI ULANG UNTUK MEMPERBARUI';

  @override
  String get poHowToPlay => 'CARA MAIN';

  @override
  String get poGameGuide => 'PANDUAN GAME';

  @override
  String get dcTitle => 'Tantangan Harian';

  @override
  String get dcNoChallenges => 'Tidak ada tantangan';

  @override
  String get dcAllComplete => 'Semua Selesai!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count Bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'Game ular klasik, dengan wajah baru.';

  @override
  String get crChipModes => 'Mode';

  @override
  String get crChipAchievements => 'Pencapaian';

  @override
  String get crChipDaily => 'Harian';

  @override
  String get crChipLeaderboards => 'Peringkat';

  @override
  String get crChipCosmetics => 'Kosmetik';

  @override
  String get crCraftedBy => 'Dibuat oleh';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Hak cipta dilindungi';
  }

  @override
  String get gbSpeedNormal => 'Normal';

  @override
  String get gbSpeedFast => 'Cepat';

  @override
  String get gbSpeedFaster => 'Ngebut';

  @override
  String get gbSpeedBlazing => 'Kilat';

  @override
  String get gbSpeedInsane => 'Gila';

  @override
  String get gbSpeedMax => 'MAKS';

  @override
  String get gbLength => 'Panjang';

  @override
  String get gbSpeed => 'Kecepatan';

  @override
  String get rarityCommon => 'Biasa';

  @override
  String get rarityRare => 'Langka';

  @override
  String get rarityEpic => 'Epik';

  @override
  String get rarityLegendary => 'Legendaris';

  @override
  String get rarityDiamond => 'Berlian';

  @override
  String get achTitleFirstBite => 'Gigitan Pertama';

  @override
  String get achDescFirstBite => 'Cetak poin pertamamu';

  @override
  String get achTitleGettingStarted => 'Langkah Awal';

  @override
  String get achDescGettingStarted => 'Cetak 100 poin';

  @override
  String get achTitleHighScorer => 'Pencetak Skor';

  @override
  String get achDescHighScorer => 'Cetak 500 poin dalam satu game';

  @override
  String get achTitleMasterScorer => 'Master Skor';

  @override
  String get achDescMasterScorer => 'Cetak 1.000 poin dalam satu game';

  @override
  String get achTitleLegendaryScorer => 'Legenda Skor';

  @override
  String get achDescLegendaryScorer => 'Cetak 2.000 poin dalam satu game';

  @override
  String get achTitleFirstGame => 'Game Pertama';

  @override
  String get achDescFirstGame => 'Mainkan game pertamamu';

  @override
  String get achTitleRegularPlayer => 'Pemain Tetap';

  @override
  String get achDescRegularPlayer => 'Mainkan 10 game';

  @override
  String get achTitleDedicatedPlayer => 'Pemain Setia';

  @override
  String get achDescDedicatedPlayer => 'Mainkan 50 game';

  @override
  String get achTitleSnakeEnthusiast => 'Penggemar Ular';

  @override
  String get achDescSnakeEnthusiast => 'Mainkan 100 game';

  @override
  String get achTitleSnakeAddict => 'Pencandu Ular';

  @override
  String get achDescSnakeAddict => 'Mainkan 500 game';

  @override
  String get achTitleSurvivor => 'Penyintas';

  @override
  String get achDescSurvivor => 'Bertahan selama 60 detik';

  @override
  String get achTitleEndurance => 'Tahan Uji';

  @override
  String get achDescEndurance => 'Bertahan selama 2 menit';

  @override
  String get achTitleMarathon => 'Maraton';

  @override
  String get achDescMarathon => 'Bertahan selama 5 menit';

  @override
  String get achTitleNoWalls => 'Anti Dinding';

  @override
  String get achDescNoWalls => 'Mainkan 5 game tanpa menabrak dinding';

  @override
  String get achTitleSpeedster => 'Si Kilat';

  @override
  String get achDescSpeedster => 'Capai level 10 (kecepatan maks.)';

  @override
  String get achTitlePerfectionist => 'Perfeksionis';

  @override
  String get achDescPerfectionist =>
      'Selesaikan game tanpa menabrak dirimu sendiri';

  @override
  String get achTitleAllFoodTypes => 'Gourmet';

  @override
  String get achDescAllFoodTypes =>
      'Santap ketiga jenis makanan dalam satu game';

  @override
  String get achTitleHalfGrand => 'Goceng';

  @override
  String get achDescHalfGrand => 'Cetak skor 5.000 dalam satu game';

  @override
  String get achTitleScoreSniper => 'Penembak Jitu Skor';

  @override
  String get achDescScoreSniper => 'Cetak skor 10.000 dalam satu game';

  @override
  String get achTitleFiveDigitClub => 'Klub Lima Digit';

  @override
  String get achDescFiveDigitClub => 'Cetak skor 25.000 dalam satu game';

  @override
  String get achTitleScoreTycoon => 'Juragan Skor';

  @override
  String get achDescScoreTycoon => 'Cetak skor 50.000 dalam satu game';

  @override
  String get achTitleScoreGod => 'Dewa Skor';

  @override
  String get achDescScoreGod => 'Cetak skor 100.000 dalam satu game';

  @override
  String get achTitlePointCollector => 'Kolektor Poin';

  @override
  String get achDescPointCollector => 'Kumpulkan total 10.000 poin';

  @override
  String get achTitlePointHoarder => 'Penimbun Poin';

  @override
  String get achDescPointHoarder => 'Kumpulkan total 100.000 poin';

  @override
  String get achTitleHalfMillionClub => 'Klub Setengah Juta';

  @override
  String get achDescHalfMillionClub => 'Kumpulkan total 500.000 poin';

  @override
  String get achTitlePointMillionaire => 'Jutawan Poin';

  @override
  String get achDescPointMillionaire => 'Kumpulkan total 1.000.000 poin';

  @override
  String get achTitleDecamillionaire => 'Sultan Poin';

  @override
  String get achDescDecamillionaire => 'Kumpulkan total 10.000.000 poin';

  @override
  String get achTitleSnakeVeteran => 'Veteran Ular';

  @override
  String get achDescSnakeVeteran => 'Mainkan 1.000 game';

  @override
  String get achTitleSnakeLegend => 'Legenda Ular';

  @override
  String get achDescSnakeLegend => 'Mainkan 5.000 game';

  @override
  String get achTitleIronWill => 'Tekad Baja';

  @override
  String get achDescIronWill => 'Bertahan 10 menit dalam satu game';

  @override
  String get achTitleEternalSnake => 'Ular Abadi';

  @override
  String get achDescEternalSnake => 'Bertahan 20 menit dalam satu game';

  @override
  String get achTitleTimeLord => 'Penguasa Waktu';

  @override
  String get achDescTimeLord => 'Bertahan 30 menit dalam satu game';

  @override
  String get achTitleFirstBiteSnack => 'Camilan Pembuka';

  @override
  String get achDescFirstBiteSnack => 'Santap 5 makanan dalam satu game';

  @override
  String get achTitleHungrySnake => 'Ular Lapar';

  @override
  String get achDescHungrySnake => 'Santap 20 makanan dalam satu game';

  @override
  String get achTitleFamished => 'Kelaparan';

  @override
  String get achDescFamished => 'Santap 50 makanan dalam satu game';

  @override
  String get achTitleRavenous => 'Rakus';

  @override
  String get achDescRavenous => 'Santap 100 makanan dalam satu game';

  @override
  String get achTitleInsatiable => 'Tak Kenyang';

  @override
  String get achDescInsatiable => 'Santap 200 makanan dalam satu game';

  @override
  String get achTitleBlackHoleStomach => 'Perut Lubang Hitam';

  @override
  String get achDescBlackHoleStomach => 'Santap 500 makanan dalam satu game';

  @override
  String get achTitleFoodieApprentice => 'Pencinta Kuliner Pemula';

  @override
  String get achDescFoodieApprentice => 'Santap total 100 makanan';

  @override
  String get achTitleFoodiePro => 'Pencinta Kuliner Andal';

  @override
  String get achDescFoodiePro => 'Santap total 1.000 makanan';

  @override
  String get achTitleFoodieMaster => 'Master Kuliner';

  @override
  String get achDescFoodieMaster => 'Santap total 10.000 makanan';

  @override
  String get achTitleFoodieGod => 'Dewa Kuliner';

  @override
  String get achDescFoodieGod => 'Santap total 50.000 makanan';

  @override
  String get achTitleQuickPlayer => 'Main Sebentar';

  @override
  String get achDescQuickPlayer => 'Main total 1 jam';

  @override
  String get achTitleEngagedPlayer => 'Mulai Ketagihan';

  @override
  String get achDescEngagedPlayer => 'Main total 10 jam';

  @override
  String get achTitleHardcorePlayer => 'Pemain Hardcore';

  @override
  String get achDescHardcorePlayer => 'Main total 50 jam';

  @override
  String get achTitleSnakeObsessed => 'Terobsesi Ular';

  @override
  String get achDescSnakeObsessed => 'Main total 100 jam';

  @override
  String get achTitleTouchGrass => 'Main Keluar Yuk';

  @override
  String get achDescTouchGrass =>
      'Main total 250 jam — mungkin saatnya cari udara segar?';

  @override
  String get achTitleLevel5 => 'Murid';

  @override
  String get achDescLevel5 => 'Capai Level 5';

  @override
  String get achTitleLevel10 => 'Terampil';

  @override
  String get achDescLevel10 => 'Capai Level 10';

  @override
  String get achTitleLevel25 => 'Ahli';

  @override
  String get achDescLevel25 => 'Capai Level 25';

  @override
  String get achTitleLevel50 => 'Master';

  @override
  String get achDescLevel50 => 'Capai Level 50';

  @override
  String get achTitleLevel100 => 'Grandmaster';

  @override
  String get achDescLevel100 => 'Capai Level 100';

  @override
  String get achTitleClassicInitiate => 'Pemula Klasik';

  @override
  String get achDescClassicInitiate => 'Selesaikan 10 game mode Klasik';

  @override
  String get achTitleClassicVeteran => 'Veteran Klasik';

  @override
  String get achDescClassicVeteran => 'Selesaikan 100 game mode Klasik';

  @override
  String get achTitleClassic1000 => 'Penikmat Klasik';

  @override
  String get achDescClassic1000 => 'Cetak skor 1.000 di mode Klasik';

  @override
  String get achTitleClassic5000 => 'Maestro Klasik';

  @override
  String get achDescClassic5000 => 'Cetak skor 5.000 di mode Klasik';

  @override
  String get achTitleZenInitiate => 'Pemula Zen';

  @override
  String get achDescZenInitiate => 'Selesaikan 10 game Zen';

  @override
  String get achTitleZenGarden => 'Taman Zen';

  @override
  String get achDescZenGarden => 'Cetak skor 500 di Mode Zen';

  @override
  String get achTitleZenMaster => 'Master Zen';

  @override
  String get achDescZenMaster => 'Cetak skor 5.000 di Mode Zen';

  @override
  String get achTitleSpeedInitiate => 'Haus Kecepatan';

  @override
  String get achDescSpeedInitiate => 'Selesaikan 10 game Tantangan Kecepatan';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Skor 500 di Tantangan Kecepatan';

  @override
  String get achTitleLightning => 'Petir';

  @override
  String get achDescLightning => 'Skor 2.000 di Tantangan Kecepatan';

  @override
  String get achTitleMultifoodInitiate => 'Wisata Kuliner';

  @override
  String get achDescMultifoodInitiate => 'Selesaikan 10 game Multi-Makanan';

  @override
  String get achTitleBuffet => 'Buffet';

  @override
  String get achDescBuffet => 'Cetak skor 1.000 di Multi-Makanan';

  @override
  String get achTitleSmorgasbord => 'Pesta Makan';

  @override
  String get achDescSmorgasbord => 'Cetak skor 5.000 di Multi-Makanan';

  @override
  String get achTitleSurvivalInitiate => 'Pemula Bertahan Hidup';

  @override
  String get achDescSurvivalInitiate => 'Selesaikan 10 game Bertahan Hidup';

  @override
  String get achTitleSurvivalPro => 'Jago Bertahan Hidup';

  @override
  String get achDescSurvivalPro => 'Bertahan 5 menit di mode Bertahan Hidup';

  @override
  String get achTitleLastSnakeStanding => 'Ular Terakhir';

  @override
  String get achDescLastSnakeStanding => 'Skor 2.500 di Bertahan Hidup';

  @override
  String get achTitleTimeattackInitiate => 'Pengejar Waktu';

  @override
  String get achDescTimeattackInitiate => 'Selesaikan 10 game Kejar Waktu';

  @override
  String get achTitleBeatTheClock => 'Kalahkan Waktu';

  @override
  String get achDescBeatTheClock => 'Bertahan penuh 3 menit di Kejar Waktu';

  @override
  String get achTitleTimeattackMaster => 'Master Kejar Waktu';

  @override
  String get achDescTimeattackMaster => 'Cetak skor 3.000 di Kejar Waktu';

  @override
  String get achTitleComboStarter => 'Kombo Perdana';

  @override
  String get achDescComboStarter => 'Raih kombo 5x dalam satu game';

  @override
  String get achTitleComboMaster => 'Master Kombo';

  @override
  String get achDescComboMaster => 'Raih kombo 10x dalam satu game';

  @override
  String get achTitleComboPro => 'Jago Kombo';

  @override
  String get achDescComboPro => 'Raih kombo 20x dalam satu game';

  @override
  String get achTitleComboGod => 'Dewa Kombo';

  @override
  String get achDescComboGod => 'Raih kombo 50x dalam satu game';

  @override
  String get achTitleComboLegend => 'Legenda Kombo';

  @override
  String get achDescComboLegend => 'Raih kombo 100x dalam satu game';

  @override
  String get achTitleGrowingSnake => 'Ular Bertumbuh';

  @override
  String get achDescGrowingSnake => 'Tumbuhkan ular sampai panjang 20';

  @override
  String get achTitleBigSnake => 'Ular Besar';

  @override
  String get achDescBigSnake => 'Tumbuhkan ular sampai panjang 50';

  @override
  String get achTitleHugeSnake => 'Ular Jumbo';

  @override
  String get achDescHugeSnake => 'Tumbuhkan ular sampai panjang 100';

  @override
  String get achTitleMassiveSnake => 'Ular Raksasa';

  @override
  String get achDescMassiveSnake => 'Tumbuhkan ular sampai panjang 200';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Tumbuhkan ular sampai panjang 500';

  @override
  String get achTitleFirstPowerUp => 'Power-Up!';

  @override
  String get achDescFirstPowerUp => 'Ambil power-up pertamamu';

  @override
  String get achTitlePowerPlayer => 'Pemburu Power';

  @override
  String get achDescPowerPlayer => 'Ambil total 10 power-up';

  @override
  String get achTitlePowerHungry => 'Haus Power';

  @override
  String get achDescPowerHungry => 'Ambil total 50 power-up';

  @override
  String get achTitlePowerAddict => 'Pencandu Power';

  @override
  String get achDescPowerAddict => 'Ambil total 200 power-up';

  @override
  String get achTitlePowerMaster => 'Master Power';

  @override
  String get achDescPowerMaster => 'Ambil total 1.000 power-up';

  @override
  String get achTitleVarietyPack => 'Paket Komplet';

  @override
  String get achDescVarietyPack =>
      'Ambil masing-masing dari 4 jenis power-up minimal sekali';

  @override
  String get achTitleSpeedDemon => 'Setan Kecepatan';

  @override
  String get achDescSpeedDemon => 'Ambil 25 power-up Turbo';

  @override
  String get achTitleImmortalStreak => 'Streak Abadi';

  @override
  String get achDescImmortalStreak => 'Ambil 25 power-up Kebal';

  @override
  String get achTitleSpecialDiet => 'Diet Spesial';

  @override
  String get achDescSpecialDiet => 'Santap total 50 makanan spesial';

  @override
  String get achTitleBonusHunter => 'Pemburu Bonus';

  @override
  String get achDescBonusHunter => 'Santap total 100 makanan bonus';

  @override
  String get achTitleUntouchable5 => 'Tak Tersentuh';

  @override
  String get achDescUntouchable5 =>
      'Selesaikan 5 game sempurna (tanpa tabrakan, 30d+)';

  @override
  String get achTitleUntouchable20 => 'Tanpa Cela';

  @override
  String get achDescUntouchable20 => 'Selesaikan 20 game sempurna';

  @override
  String get achTitleUntouchable50 => 'Legenda Tak Tersentuh';

  @override
  String get achDescUntouchable50 => 'Selesaikan 50 game sempurna';

  @override
  String get achTitleHotStreak => 'Streak Panas';

  @override
  String get achDescHotStreak =>
      '5 game beruntun dengan skor >0 dan durasi 30d+';

  @override
  String get achTitleOnFire => 'Membara';

  @override
  String get achDescOnFire => 'Streak 10 game (masing-masing 30d+)';

  @override
  String get achTitleUnstoppable => 'Tak Terbendung';

  @override
  String get achDescUnstoppable => 'Streak 25 game (masing-masing 30d+)';

  @override
  String get achTitleDailyThree => 'Pemain Harian';

  @override
  String get achDescDailyThree => 'Main 3 hari berturut-turut';

  @override
  String get achTitleWeekWarrior => 'Pejuang Sepekan';

  @override
  String get achDescWeekWarrior => 'Main 7 hari berturut-turut';

  @override
  String get achTitleVelocity => 'Melaju';

  @override
  String get achDescVelocity => 'Capai level game 15 dalam satu game';

  @override
  String get achTitleMachSpeed => 'Kecepatan Mach';

  @override
  String get achDescMachSpeed => 'Capai level game 20 dalam satu game';

  @override
  String get achTitleCosmicSnake => 'Ular Kosmik';

  @override
  String get achDescCosmicSnake => 'Capai level game 25 dalam satu game';

  @override
  String get achTitleModeExplorer => 'Penjelajah Mode';

  @override
  String get achDescModeExplorer =>
      'Mainkan minimal satu game di 3 mode berbeda';

  @override
  String get achTitleAllModePlayer => 'Pemain Segala Mode';

  @override
  String get achDescAllModePlayer =>
      'Mainkan minimal satu game di setiap mode (8 mode)';

  @override
  String get achTitleNightOwl => 'Burung Hantu';

  @override
  String get achDescNightOwl =>
      'Selesaikan game antara tengah malam dan jam 5 pagi';

  @override
  String get achTitleEarlyBird => 'Bangun Pagi';

  @override
  String get achDescEarlyBird => 'Selesaikan game antara jam 5 dan 8 pagi';

  @override
  String get achTitleWeekendWarrior => 'Pejuang Akhir Pekan';

  @override
  String get achDescWeekendWarrior => 'Selesaikan 10 game di akhir pekan';

  @override
  String get ppuMegaSpeedBoost => 'Mega Turbo';

  @override
  String get ppuMegaInvincibility => 'Mega Kebal';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Pengganda Skor';

  @override
  String get ppuMegaSlowMotion => 'Mega Gerak Lambat';

  @override
  String get ppuTeleport => 'Teleportasi';

  @override
  String get ppuSizeReducer => 'Penyusut Tubuh';

  @override
  String get ppuScoreShield => 'Perisai Skor';

  @override
  String get ppuComboMultiplier => 'Pengganda Kombo';

  @override
  String get ppuTimeWarp => 'Lompatan Waktu';

  @override
  String get ppuMagneticFood => 'Makanan Magnetis';

  @override
  String get ppuGhostMode => 'Mode Hantu';

  @override
  String get ppuDoubleTrouble => 'Masalah Ganda';

  @override
  String get ppuLuckyCharm => 'Jimat Hoki';

  @override
  String get ppuPowerSurge => 'Lonjakan Daya';

  @override
  String get bundleMegaPack => 'Paket Mega Power';

  @override
  String get bundleMegaPackDesc => 'Versi lebih kuat dari power-up klasik';

  @override
  String get skinClassic => 'Klasik';

  @override
  String get skinGolden => 'Ular Emas';

  @override
  String get skinRainbow => 'Ular Pelangi';

  @override
  String get skinGalaxy => 'Ular Galaksi';

  @override
  String get skinDragon => 'Ular Naga';

  @override
  String get skinElectric => 'Ular Listrik';

  @override
  String get skinFire => 'Ular Api';

  @override
  String get skinIce => 'Ular Es';

  @override
  String get skinShadow => 'Ular Bayangan';

  @override
  String get skinNeon => 'Ular Neon';

  @override
  String get skinCrystal => 'Ular Kristal';

  @override
  String get skinCosmic => 'Ular Kosmik';

  @override
  String get skinClassicDesc => 'Tampilan asli sang ular';

  @override
  String get skinGoldenDesc => 'Ular emas yang berkilau di setiap gerakan';

  @override
  String get skinRainbowDesc => 'Ular warna-warni yang berganti warna pelangi';

  @override
  String get skinGalaxyDesc => 'Ular kosmik bermotif bintang';

  @override
  String get skinDragonDesc =>
      'Ular garang bersisik naga dengan kekuatan mistis';

  @override
  String get skinElectricDesc => 'Berderak penuh energi listrik';

  @override
  String get skinFireDesc => 'Menyala terang dengan motif api';

  @override
  String get skinIceDesc => 'Keindahan beku dengan efek kristal';

  @override
  String get skinShadowDesc => 'Ular bayangan yang gelap dan misterius';

  @override
  String get skinNeonDesc => 'Bersinar dengan lampu neon cyberpunk';

  @override
  String get skinCrystalDesc => 'Ular kristal bening dengan efek prisma';

  @override
  String get skinCosmicDesc => 'Ular dari debu bintang dan materi kosmik';

  @override
  String get trailNone => 'Tanpa Jejak';

  @override
  String get trailParticle => 'Jejak Partikel';

  @override
  String get trailGlow => 'Jejak Cahaya';

  @override
  String get trailRainbow => 'Jejak Pelangi';

  @override
  String get trailFire => 'Jejak Api';

  @override
  String get trailElectric => 'Jejak Listrik';

  @override
  String get trailStar => 'Jejak Bintang';

  @override
  String get trailCosmic => 'Jejak Kosmik';

  @override
  String get trailNeon => 'Jejak Neon';

  @override
  String get trailShadow => 'Jejak Bayangan';

  @override
  String get trailCrystal => 'Jejak Kristal';

  @override
  String get trailDragon => 'Jejak Naga';

  @override
  String get trailNoneDesc => 'Ular polos tanpa efek jejak';

  @override
  String get trailParticleDesc => 'Meninggalkan jejak partikel berkilau';

  @override
  String get trailGlowDesc => 'Jejak bercahaya yang memudar di belakang ular';

  @override
  String get trailRainbowDesc => 'Efek jejak pelangi warna-warni';

  @override
  String get trailFireDesc => 'Jejak api membara dengan percikan bara';

  @override
  String get trailElectricDesc => 'Jejak listrik berderak dengan efek petir';

  @override
  String get trailStarDesc => 'Bintang berkelip mengikuti jalur ular';

  @override
  String get trailCosmicDesc => 'Efek debu kosmik dan nebula';

  @override
  String get trailNeonDesc => 'Cahaya neon terang bergaya cyberpunk';

  @override
  String get trailShadowDesc => 'Jejak bayangan gelap dengan efek asap';

  @override
  String get trailCrystalDesc => 'Serpihan kristal yang memudar';

  @override
  String get trailDragonDesc => 'Jejak napas naga yang mistis';

  @override
  String get coinPackSmall => 'Paket Pemula';

  @override
  String get coinPackMedium => 'Paket Hemat';

  @override
  String get coinPackLarge => 'Paket Premium';

  @override
  String get coinPackMega => 'Paket Ultimate';

  @override
  String coinsAmount(Object coins) {
    return '$coins koin';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + bonus $bonus';
  }

  @override
  String get boardSmall => 'Kecil';

  @override
  String get boardClassic => 'Klasik';

  @override
  String get boardLarge => 'Besar';

  @override
  String get boardHuge => 'Jumbo';

  @override
  String get boardEpic => 'Epik';

  @override
  String get boardMassive => 'Raksasa';

  @override
  String get boardUltimate => 'Ultimate';

  @override
  String get boardSmallDesc => 'Game cepat, ruang sempit';

  @override
  String get boardClassicDesc => 'Pengalaman ular yang asli';

  @override
  String get boardLargeDesc => 'Ruang tumbuh lebih luas';

  @override
  String get boardHugeDesc => 'Tantangan dan ruang maksimal';

  @override
  String get boardEpicDesc => 'Papan besar untuk pemain mahir';

  @override
  String get boardMassiveDesc => 'Papan superluas untuk game epik';

  @override
  String get boardUltimateDesc => 'Papan terbesar yang ada';

  @override
  String get crashLabelSkip => 'Lewati';

  @override
  String get crashLabelUntilTap => 'Sampai Diketuk';

  @override
  String get tgmClassic => 'Klasik';

  @override
  String get tgmSpeedRun => 'Adu Cepat';

  @override
  String get tgmSurvival => 'Bertahan Hidup';

  @override
  String get tgmNoWalls => 'Tembus Tepi';

  @override
  String get tgmPowerUpMadness => 'Pesta Power-Up';

  @override
  String get tgmPerfectGame => 'Game Sempurna';

  @override
  String get tgmClassicDesc => 'Aturan game ular standar';

  @override
  String get tgmSpeedRunDesc => 'Kecepatan game naik drastis';

  @override
  String get tgmSurvivalDesc => 'Bertahan selama mungkin';

  @override
  String get tgmNoWallsDesc => 'Ular menembus tepi layar';

  @override
  String get tgmPowerUpMadnessDesc => 'Power-up sering muncul';

  @override
  String get tgmPerfectGameDesc =>
      'Tidak boleh salah - sekali kena, game berakhir';

  @override
  String get ttDaily => 'Tantangan Harian';

  @override
  String get ttWeekly => 'Turnamen Mingguan';

  @override
  String get ttSpecial => 'Event Spesial';

  @override
  String get tsUpcoming => 'Mendatang';

  @override
  String get tsActive => 'Aktif';

  @override
  String get tsEnded => 'Selesai';

  @override
  String get cdEasy => 'Mudah';

  @override
  String get cdMedium => 'Sedang';

  @override
  String get cdHard => 'Sulit';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Bermain';

  @override
  String get bprXpBoost => 'Bonus XP';

  @override
  String get bprCoins => 'Koin';

  @override
  String get bprTheme => 'Tema';

  @override
  String get bprSkin => 'Skin Ular';

  @override
  String get bprTrail => 'Efek Jejak';

  @override
  String get bprPowerUp => 'Power-Up';

  @override
  String get bprTournamentEntry => 'Tiket Turnamen';

  @override
  String get bprTitle => 'Gelar Pemain';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Hadiah Spesial';

  @override
  String get bprnStarDust => 'Debu Bintang';

  @override
  String get bprnEnergyPack => 'Paket Energi';

  @override
  String get bprnBronzeEntry => 'Tiket Perunggu';

  @override
  String get bprnSilverEntry => 'Tiket Perak';

  @override
  String get bprnStargazer => 'Pengamat Bintang';

  @override
  String get bprnVoyager => 'Penjelajah';

  @override
  String get bprnNebulaTheme => 'Tema Nebula';

  @override
  String get bprnStardustTrail => 'Jejak Debu Bintang';

  @override
  String get bprnLegendaryCrate => 'Peti Legendaris';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Energi Kosmik';

  @override
  String get bprnNovaBurst => 'Ledakan Nova';

  @override
  String get bprnGalaxySkin => 'Skin Galaksi';

  @override
  String get bprnCrystalSerpent => 'Ular Kristal';

  @override
  String get bprnPlasmaWake => 'Jejak Plasma';

  @override
  String get bprnCosmicAura => 'Aura Kosmik';

  @override
  String get bprnCyberpunkTheme => 'Tema Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Tema Kristal';

  @override
  String get bprnSeasonTrophy => 'Trofi Season';

  @override
  String get bprnCosmicCrown => 'Mahkota Kosmik';

  @override
  String get bprnCosmicLegend => 'Legenda Kosmik';

  @override
  String get bprnStarCommander => 'Komandan Bintang';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Koin';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Hadiah $type gratis';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Hadiah $type premium eksklusif';
  }

  @override
  String get insHowToPlay => 'CARA MAIN';

  @override
  String get insObjective => 'TUJUAN';

  @override
  String get insObjectiveBody =>
      'Makan untuk tumbuh. Dinding atau tubuhmu sendiri mengakhiri ronde, dan ular makin cepat makin lama kamu bertahan.';

  @override
  String get insControls => 'KONTROL';

  @override
  String get insSwipeUp => 'Geser ke Atas ↑';

  @override
  String get insSwipeUpDesc => 'Gerakkan ular ke atas';

  @override
  String get insSwipeDown => 'Geser ke Bawah ↓';

  @override
  String get insSwipeDownDesc => 'Gerakkan ular ke bawah';

  @override
  String get insSwipeLeft => 'Geser ke Kiri ←';

  @override
  String get insSwipeLeftDesc => 'Gerakkan ular ke kiri';

  @override
  String get insSwipeRight => 'Geser ke Kanan →';

  @override
  String get insSwipeRightDesc => 'Gerakkan ular ke kanan';

  @override
  String get insArrowKeys => 'Tombol panah';

  @override
  String get insArrowKeysDesc => 'Ubah arah';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Ubah arah';

  @override
  String get insSpacebar => 'Spasi';

  @override
  String get insSpacebarDesc => 'Jeda/lanjutkan game';

  @override
  String get insFoodTypes => 'JENIS MAKANAN';

  @override
  String get insNormalFood => 'Makanan Biasa';

  @override
  String get insBonusFood => 'Makanan Bonus';

  @override
  String get insSpecialFood => 'Makanan Spesial';

  @override
  String get insRules => 'ATURAN';

  @override
  String get insRule1 => 'Santap makanan untuk tumbuh dan dapat skor.';

  @override
  String get insRule2 =>
      'Ular makin cepat saat tumbuh dan saat kamu naik level.';

  @override
  String get insRule3 =>
      'Menabrak dinding atau tubuh sendiri mengakhiri ronde.';

  @override
  String get insRule4 =>
      'Tidak bisa putar balik: ular tak bisa berbalik ke tubuhnya.';

  @override
  String get insRule5 =>
      'Menabrak? BANGKIT di layar game over membawamu kembali: tonton iklan singkat atau bayar koin sebelum waktunya habis.';

  @override
  String get insProTips => 'TIPS JITU';

  @override
  String get insTip1 =>
      'Di awal, susuri tepi dan biarkan bagian tengah kosong.';

  @override
  String get insTip2 => 'Pikirkan dua belokan ke depan, bukan satu.';

  @override
  String get insTip3 => 'Pakai Gerak Lambat untuk lolos dari ruang sempit.';

  @override
  String get insTip4 => 'Makan beruntun: kombo ×3 melipattigakan tiap makanan.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins koin dan $xp XP diklaim!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins koin diklaim!';
  }

  @override
  String get dchWatchTo2x => 'TONTON, JADI 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Digandakan! Bonus +$coins koin!';
  }

  @override
  String get dchAllCompleteTitle => 'Semua Tantangan Selesai!';

  @override
  String get dchBonusClaimed => 'Hadiah bonus sudah diklaim';

  @override
  String get dchBonusPending => 'Hadiah bonus menunggu — klaim satu tantangan';

  @override
  String get dchCheckBack => 'Cek lagi nanti untuk tantangan harian baru!';

  @override
  String get dchAbout => 'Tentang Tantangan Harian';

  @override
  String get dchAbout1 => 'Tantangan baru tiap hari di tengah malam';

  @override
  String get dchAbout2 => 'Selesaikan tantangan untuk dapat koin';

  @override
  String get dchAbout3 => 'Dapatkan XP untuk menaikkan level profil';

  @override
  String get dchAbout4 => 'Selesaikan ketiganya untuk hadiah bonus!';

  @override
  String get dchAllBonusTitle => 'Bonus Semua Tantangan';

  @override
  String get dchAllBonusDesc => 'Semua tantangan harian hari ini selesai.';

  @override
  String get wqNoQuests => 'Belum ada misi mingguan — cek lagi hari Senin';

  @override
  String get wqTitle => 'Misi Mingguan';

  @override
  String get rvNotFound => 'Replay tidak ditemukan';

  @override
  String get rvLoadFailed => 'Gagal memuat replay';

  @override
  String get rvLoadingTitle => 'Memuat Replay...';

  @override
  String get rvLoading => 'Memuat replay...';

  @override
  String get rvGoBack => 'Kembali';

  @override
  String get rvScore => 'Skor';

  @override
  String get rvLevel => 'Level';

  @override
  String get rvFrame => 'Frame';

  @override
  String get rvTime => 'Waktu';

  @override
  String get rvNoFrameData => 'Tidak ada data frame';

  @override
  String get rvSpeedLabel => 'Laju: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Santap makanan $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Ambil power-up $type';
  }

  @override
  String get unEmpty => 'Nama pengguna tidak boleh kosong';

  @override
  String get unSetFailed => 'Gagal menyimpan nama pengguna';

  @override
  String get unPickTitle => 'Pilih nama penggunamu';

  @override
  String get unPickBody =>
      'Nama ini yang muncul di papan peringkat. Kami sudah pilihkan satu — pakai saja atau ganti.';

  @override
  String get unLabel => 'Nama pengguna';

  @override
  String get unSaving => 'MENYIMPAN...';

  @override
  String get unContinue => 'LANJUT';

  @override
  String get unChangeAnytime => 'Bisa kamu ganti kapan saja di Pengaturan.';

  @override
  String unMinLength(Object min) {
    return 'Nama pengguna minimal $min karakter';
  }

  @override
  String unMaxLength(Object max) {
    return 'Nama pengguna maksimal $max karakter';
  }

  @override
  String get unPattern =>
      'Nama pengguna harus diawali huruf dan hanya berisi huruf, angka, dan garis bawah';

  @override
  String get unReserved => 'Nama pengguna ini khusus dan tidak bisa dipakai';

  @override
  String get unTaken => 'Nama pengguna ini sudah dipakai';

  @override
  String get unUpdateFailed => 'Gagal mengganti nama pengguna';

  @override
  String pcVersionLine(Object version) {
    return 'Versi $version · baca dan setujui untuk melanjutkan';
  }

  @override
  String get pcTabPrivacy => 'Kebijakan Privasi';

  @override
  String get pcTabTerms => 'Ketentuan Penggunaan';

  @override
  String get pcAgree =>
      'Aku sudah membaca dan menyetujui Kebijakan Privasi dan Ketentuan Penggunaan yang diperbarui';

  @override
  String get pcContinue => 'Lanjut';

  @override
  String lgAvailableAt(Object url) {
    return 'Dokumen ini tersedia di $url.';
  }

  @override
  String get lgUnavailable =>
      'Dokumen ini sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get auTitle => 'Daftar untuk membeli';

  @override
  String get auBody =>
      'Akun tamu bisa bermain dan menyimpan progres di perangkat, tetapi tidak bisa membeli item atau berlangganan. Tautkan akun untuk membuka pembelian — koin, kosmetik, dan skor tertinggimu tetap aman.';

  @override
  String get auSignInTitle => 'Simpan progresmu';

  @override
  String get auSignInBody =>
      'Tautkan akun agar koin, kosmetik, dan skor tertinggimu aman, dan main di perangkat apa pun. Semua yang kamu punya sekarang tidak akan hilang.';

  @override
  String get auApple => 'Lanjut dengan Apple';

  @override
  String get auAppleSub =>
      'Masuk dengan Apple ID kamu. Emailmu bisa tetap privat.';

  @override
  String get auGoogle => 'Lanjut dengan Google';

  @override
  String get auGoogleSub => 'Pilihan tercepat. Masuk dengan akun Google kamu.';

  @override
  String get auLinked => 'Akun tertaut. Sekarang kamu bisa membeli.';

  @override
  String get auEmail => 'Buat Akun Email';

  @override
  String get auEmailSub =>
      'Pakai email apa pun dan kata sandi pilihanmu. Bisa dipulihkan di perangkat apa pun.';

  @override
  String get auNotNow => 'Nanti saja';

  @override
  String get auErrCredentialInUse =>
      'Kredensial itu sudah tertaut ke akun lain. Coba masuk dengan akun itu.';

  @override
  String get auErrAlreadyLinked => 'Akun ini sudah tertaut.';

  @override
  String get auErrRequiresRecentLogin =>
      'Demi keamanan, masuk lagi sebelum menautkan akun.';

  @override
  String get auErrNetwork => 'Jaringan bermasalah. Cek koneksimu.';

  @override
  String get auErrGeneric => 'Gagal menautkan. Coba lagi.';

  @override
  String get sroSettingUpTitle => 'Menyiapkan akunmu…';

  @override
  String get sroSettingUpBody =>
      'Menyiapkan semuanya untuk sesi pertamamu. Ini hanya terjadi sekali.';

  @override
  String get sroLoadingTitle => 'Memuat data lamamu…';

  @override
  String get sroLoadingBody =>
      'Mengambil statistik, pencapaian, koin, dan item terbukamu dari cloud.';

  @override
  String get sroRestoringTitle => 'Memulihkan progresmu…';

  @override
  String get sroRestoringBody =>
      'Menerapkan semuanya di perangkat ini. Jangan tutup aplikasi.';

  @override
  String get sroDoneTitle => 'Beres!';

  @override
  String get sroDoneBody => 'Progresmu sudah dipulihkan.';

  @override
  String get sroFailedTitle => 'Datamu gagal dipulihkan';

  @override
  String get sroFailedBody =>
      'Kami belum bisa menghubungi cloud. Cek koneksi internetmu dan coba lagi. Kamu juga bisa lanjut tanpa memulihkan — kami akan mencoba lagi saat kamu membuka aplikasi berikutnya.';

  @override
  String get sroTryAgain => 'Coba Lagi';

  @override
  String get sroContinueAnyway => 'Tetap Lanjut';

  @override
  String get ssiOfflinePending =>
      'Offline - Perubahan disinkronkan saat tersambung';

  @override
  String get ssiSyncing => 'Menyinkronkan...';

  @override
  String get ssiAllSynced => 'Semua data tersinkron';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item gagal disinkronkan',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item menunggu sinkronisasi',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Memuat iklan…';

  @override
  String get tbTimesUp => 'WAKTU HABIS!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Lanjut terus · ${seconds}d';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Tonton iklan — +${seconds}d';
  }

  @override
  String get tbEndRun => 'Akhiri ronde';

  @override
  String get dbTitle => 'Bonus Harian';

  @override
  String get dbClaimToday => 'Klaim hadiah harianmu!';

  @override
  String get dbComeBack => 'Kembali lagi besok!';

  @override
  String dbDayChip(Object day) {
    return 'H$day';
  }

  @override
  String get dbTodaysReward => 'Hadiah Hari Ini';

  @override
  String get dbAlreadyClaimed => 'Sudah diklaim hari ini';

  @override
  String get dbClaim => 'KLAIM HADIAH';

  @override
  String get dbClaim2x => 'KLAIM 2× — TONTON IKLAN';

  @override
  String get npPrimerTitle => 'Jangan ketinggalan!';

  @override
  String get npPrimerBody =>
      'Kami hanya mengirim beberapa notifikasi per hari — pengingat tantangan harianmu dan event spesial.\n\nTanpa spam, janji. 🐍';

  @override
  String get npMaybeLater => 'Lain kali';

  @override
  String get npAllSet => '🎉 Semua beres!';

  @override
  String get npTurnOn => 'Nyalakan';

  @override
  String get npSoftTitle => 'Mau tetap dapat info?';

  @override
  String get npSoftBody =>
      'Nyalakan notifikasi dan kami akan mengingatkanmu soal tantangan harian dan streak — plus kabar besar seperti bagi-bagi Premium GRATIS dan event spesial.\n\nCuma beberapa per hari, tanpa spam. 🐍';

  @override
  String get npNotNow => 'Nanti saja';

  @override
  String get npEnable => 'Aktifkan notifikasi';

  @override
  String get aroUnlocked => 'PENCAPAIAN TERBUKA';

  @override
  String get aroTapToContinue => 'Ketuk untuk lanjut';

  @override
  String get aroSkip => 'LEWATI';

  @override
  String aroSkipCount(Object count) {
    return 'LEWATI ($count)';
  }

  @override
  String get luLevelUp => 'NAIK LEVEL!';

  @override
  String luReached(Object level) {
    return 'Kamu mencapai Level $level';
  }

  @override
  String get luNice => 'MANTAP';

  @override
  String get cfTapContinue => 'Ketuk di mana saja untuk lanjut';

  @override
  String get cfTapSkip => 'Ketuk di mana saja untuk melewati';

  @override
  String get xgTitle => 'Keluar dari Game?';

  @override
  String get xgBody => 'Yakin mau keluar? Progres ronde ini akan hilang.';

  @override
  String get xgExit => 'Keluar';

  @override
  String get rgTitle => 'Ulangi Game?';

  @override
  String get rgBody => 'Yakin mau mulai dari awal? Ronde ini akan dibatalkan.';

  @override
  String get rgRestart => 'Ulangi';

  @override
  String get ccTitle => 'Kamu mau main pakai apa?';

  @override
  String get ccBody =>
      'Pilih satu — bisa diganti kapan saja di Pengaturan → Kontrol.';

  @override
  String get ccSwipe => 'Gerakan Geser';

  @override
  String get ccSwipeSub => 'Geser di mana saja di papan untuk belok.';

  @override
  String get ccDpad => 'Kontrol D-pad';

  @override
  String get ccDpadSub => 'Tombol arah di layar.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins koin masuk ke dompetmu!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Tonton iklan — +$coins koin';
  }

  @override
  String get rcNoAd => 'Belum ada iklan saat ini';

  @override
  String get raOptIn => 'Opsional — tonton untuk dapat hadiah';

  @override
  String get compassSemantics => 'Penunjuk arah geser';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Bonus harian digandakan — bonus +$coins koin!';
  }

  @override
  String get nsNewNotification => 'Kamu punya notifikasi baru';

  @override
  String get nsAchievementUnlocked => '🏆 Pencapaian Terbuka!';

  @override
  String get nsDailyReminderTitle => '🐍 Waktunya main Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Selesaikan tantangan harianmu dan naiki papan peringkat!';

  @override
  String get mpErrMatchmaking => 'Gagal mencari lawan. Coba lagi.';

  @override
  String get mpErrCreateFailed => 'Gagal membuat game';

  @override
  String get mpErrJoinFailed =>
      'Gagal bergabung ke game. Mungkin sudah penuh atau tidak ada.';

  @override
  String get mpErrReadyFailed => 'Gagal memperbarui status siap';

  @override
  String get mpErrStartFailed => 'Gagal memulai game';

  @override
  String get mpErrStartTimeout => 'Game terlalu lama dimulai. Coba lagi.';

  @override
  String get mpErrReconnectFailed => 'Gagal menyambung lagi ke laga.';

  @override
  String get mpErrConnectionLost =>
      'Koneksi terputus — laga tidak bisa dilanjutkan.';

  @override
  String get mpErrMatchEndedAway => 'Laga berakhir saat kamu pergi.';

  @override
  String get mpErrWaitingReady => 'Menunggu semua pemain siap';

  @override
  String get mpErrOnlyHost => 'Hanya tuan rumah yang bisa memulai game';

  @override
  String get mpErrSessionExpired => 'Sesi game kedaluwarsa. Buat game baru';

  @override
  String get mpErrAlreadyStarted => 'Game ini sudah dimulai';

  @override
  String get mpErrNeedTwoPlayers => 'Laga butuh tepat 2 pemain';

  @override
  String get mpErrSignIn => 'Masuk dulu untuk main multiplayer';

  @override
  String get mpErrReconnectExpired => 'Waktu menyambung lagi habis';

  @override
  String get mpErrCheckInternet => 'Koneksi terputus. Cek internetmu';

  @override
  String get mpErrUnableJoin => 'Gagal masuk ruang. Coba lagi';

  @override
  String get mpErrGeneric => 'Ada yang salah. Coba lagi';

  @override
  String stDurSeconds(Object s) {
    return '${s}d';
  }

  @override
  String stDurMinutes(Object m) {
    return '${m}m';
  }

  @override
  String stDurHours(Object h) {
    return '${h}j';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '${m}m ${s}d';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '${h}j ${m}m';
  }

  @override
  String wqClaimable(Object count) {
    return '$count siap diklaim';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins koin, +$xp XP BP';
  }

  @override
  String get insPoints10 => '10 poin';

  @override
  String get insPoints25 => '25 poin';

  @override
  String get insPoints50 => '50 poin';

  @override
  String get unRules =>
      '• 3-20 karakter\n• Harus diawali huruf\n• Hanya huruf, angka, dan garis bawah';

  @override
  String get dcTitleScoreEasy => 'Skor Pemula';

  @override
  String get dcTitleScoreMedium => 'Pemain Terampil';

  @override
  String get dcTitleScoreHard => 'Master Skor';

  @override
  String get dcTitleFoodEasy => 'Ular Lapar';

  @override
  String get dcTitleFoodMedium => 'Mode Pesta';

  @override
  String get dcTitleFoodHard => 'Tak Kenyang';

  @override
  String get dcTitleSurvivalEasy => 'Penyintas';

  @override
  String get dcTitleSurvivalMedium => 'Tahan Uji';

  @override
  String get dcTitleSurvivalHard => 'Abadi';

  @override
  String get dcTitleGamesEasy => 'Pemain Santai';

  @override
  String get dcTitleGamesMedium => 'Setia';

  @override
  String get dcTitleGamesHard => 'Pencandu Ular';

  @override
  String get dcTitleModeEasy => 'Pencinta Klasik';

  @override
  String get dcTitleModeMedium => 'Master Zen';

  @override
  String get dcTitleModeHard => 'Setan Kecepatan';

  @override
  String dcDescScore(Object target) {
    return 'Cetak minimal $target poin dalam satu game';
  }

  @override
  String dcDescFood(Object target) {
    return 'Santap $target makanan hari ini';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Bertahan $target detik dalam satu game';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Mainkan $target game hari ini',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'masuk ke koinmu · terus main';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Mainkan $target game di $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Pemanasan Mingguan';

  @override
  String get wqTitleScoreMedium => 'Refleks Lebih Tajam';

  @override
  String get wqTitleScoreHard => 'Juara Skor';

  @override
  String get wqTitleFoodEasy => 'Pengemil Mingguan';

  @override
  String get wqTitleFoodMedium => 'Rakus';

  @override
  String get wqTitleFoodHard => 'Perut Karet';

  @override
  String get wqTitleGamesEasy => 'Lima Seminggu';

  @override
  String get wqTitleGamesMedium => 'Mulai Rutin';

  @override
  String get wqTitleGamesHard => 'Pelari Maraton';

  @override
  String get wqTitleSurvivalEasy => 'Melata Dua Menit';

  @override
  String get wqTitleSurvivalMedium => 'Melata Lima Menit';

  @override
  String get wqTitleSurvivalHard => 'Melata Sepuluh Menit';

  @override
  String get wqTitleTournament => 'Langganan Turnamen';

  @override
  String get wqTitleDailyEasy => 'Rajin Harian';

  @override
  String get wqTitleDailyMedium => 'Jago Harian';

  @override
  String wqDescScore(Object target) {
    return 'Cetak skor $target dalam satu game';
  }

  @override
  String wqDescFood(Object target) {
    return 'Santap $target makanan minggu ini';
  }

  @override
  String wqDescGames(Object target) {
    return 'Mainkan $target game minggu ini';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Bertahan ${target}d dalam satu game';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Mainkan $target game turnamen',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Selesaikan $target tantangan harian minggu ini';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Tantangan Harian - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Kejuaraan Mingguan - Minggu $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Grand Prix Bulanan - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Rebut skor tertinggi di tantangan 24 jam hari ini! Pemain teratas memenangkan koin dan kejayaan.';

  @override
  String get tnDescWeekly =>
      'Duel mingguan paling seru! Lawan para pemain terbaik dan raih hadiah besar.';

  @override
  String get tnDescMonthly =>
      'Turnamen terbesar bulan ini! Buktikan kamu master ular sejati.';

  @override
  String tnRewardRank(Object rank) {
    return 'Peringkat $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Hadiah koin untuk peringkat $rank';
  }

  @override
  String get achTitleScore1500 => 'Momentum';

  @override
  String get achDescScore1500 => 'Cetak 1.500 poin dalam satu game';

  @override
  String get achTitleScore3000 => 'Lagi Panas';

  @override
  String get achDescScore3000 => 'Cetak 3.000 poin dalam satu game';

  @override
  String get achTitleScore7500 => 'Tanpa Ampun';

  @override
  String get achDescScore7500 => 'Cetak 7.500 poin dalam satu game';

  @override
  String get achTitleScore15000 => 'Predator Puncak';

  @override
  String get achDescScore15000 => 'Cetak 15.000 poin dalam satu game';

  @override
  String get achTitleScore35000 => 'Otak Mesin';

  @override
  String get achDescScore35000 => 'Cetak 35.000 poin dalam satu game';

  @override
  String get achTitleScore75000 => 'Bukan Manusia Biasa';

  @override
  String get achDescScore75000 => 'Cetak 75.000 poin dalam satu game';

  @override
  String get achTitleScore250000 => 'Seperempat Juta';

  @override
  String get achDescScore250000 => 'Cetak 250.000 poin dalam satu game';

  @override
  String get achTitleBeyondTime => 'Melampaui Waktu';

  @override
  String get achDescBeyondTime => 'Bertahan 45 menit dalam satu game';

  @override
  String get achTitleHourbound => 'Satu Jam';

  @override
  String get achDescHourbound => 'Bertahan satu jam penuh dalam satu game';

  @override
  String get achTitleSnakeDevotee => 'Pemuja Ular';

  @override
  String get achDescSnakeDevotee => 'Mainkan 2.500 game';

  @override
  String get achTitleTenThousandClub => 'Klub Sepuluh Ribu';

  @override
  String get achDescTenThousandClub => 'Mainkan 10.000 game';

  @override
  String get achTitleZenVeteran => 'Veteran Zen';

  @override
  String get achDescZenVeteran => 'Selesaikan 100 game Zen';

  @override
  String get achTitleSpeedVeteran => 'Veteran Kecepatan';

  @override
  String get achDescSpeedVeteran => 'Selesaikan 100 game Tantangan Kecepatan';

  @override
  String get achTitleMultifoodVeteran => 'Veteran Multi-Makanan';

  @override
  String get achDescMultifoodVeteran => 'Selesaikan 100 game Multi-Makanan';

  @override
  String get achTitleTimeattackVeteran => 'Veteran Kejar Waktu';

  @override
  String get achDescTimeattackVeteran => 'Selesaikan 100 game Kejar Waktu';

  @override
  String get achTitleSurvivalVeteran => 'Veteran Bertahan Hidup';

  @override
  String get achDescSurvivalVeteran => 'Selesaikan 100 game Bertahan Hidup';

  @override
  String get achTitlePumInitiate => 'Tamu Pesta';

  @override
  String get achDescPumInitiate => 'Selesaikan 10 game Pesta Power-Up';

  @override
  String get achTitlePumVeteran => 'Veteran Pesta';

  @override
  String get achDescPumVeteran => 'Selesaikan 100 game Pesta Power-Up';

  @override
  String get achTitlePerfectInitiate => 'Puris';

  @override
  String get achDescPerfectInitiate => 'Selesaikan 10 ronde Game Sempurna';

  @override
  String get achTitlePerfectVeteran => 'Disiplin';

  @override
  String get achDescPerfectVeteran => 'Selesaikan 100 ronde Game Sempurna';

  @override
  String get achTitleZen10000 => 'Zen Meluap';

  @override
  String get achDescZen10000 => 'Cetak skor 10.000 di Mode Zen';

  @override
  String get achTitleSpeed5000 => 'Sekelebat';

  @override
  String get achDescSpeed5000 => 'Skor 5.000 di Tantangan Kecepatan';

  @override
  String get achTitleMultifood10000 => 'Buffet Tanpa Akhir';

  @override
  String get achDescMultifood10000 => 'Cetak skor 10.000 di Multi-Makanan';

  @override
  String get achTitleTimeattack5000 => 'Balapan Lawan Waktu';

  @override
  String get achDescTimeattack5000 => 'Cetak skor 5.000 di Kejar Waktu';

  @override
  String get achTitlePum2000 => 'Penuh Tenaga';

  @override
  String get achDescPum2000 => 'Cetak skor 2.000 di Pesta Power-Up';

  @override
  String get achTitlePerfect1000 => 'Ronde Tanpa Cela';

  @override
  String get achDescPerfect1000 => 'Cetak skor 1.000 di mode Game Sempurna';

  @override
  String get achTitleComboSingularity => 'Singularitas Kombo';

  @override
  String get achDescComboSingularity => 'Raih kombo 200x dalam satu game';

  @override
  String get achTitleWorldSerpent => 'Ular Dunia';

  @override
  String get achDescWorldSerpent => 'Tumbuhkan ular sampai panjang 750';

  @override
  String get achTitleLightspeed => 'Kecepatan Cahaya';

  @override
  String get achDescLightspeed => 'Capai level game 30 dalam satu game';

  @override
  String get achTitlePowerOverwhelming => 'Power Melimpah';

  @override
  String get achDescPowerOverwhelming => 'Ambil total 5.000 power-up';

  @override
  String get achTitleGreedIsGood => 'Serakah Itu Indah';

  @override
  String get achDescGreedIsGood => 'Ambil 25 power-up Pengganda Skor';

  @override
  String get achTitleTimeBender => 'Pembengkok Waktu';

  @override
  String get achDescTimeBender => 'Ambil 25 power-up Gerak Lambat';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Santap total 100.000 makanan';

  @override
  String get achTitleLivingLegend => 'Legenda Hidup';

  @override
  String get achDescLivingLegend => 'Kumpulkan total 50.000.000 poin';

  @override
  String get achTitlePerpetualMotion => 'Tak Pernah Berhenti';

  @override
  String get achDescPerpetualMotion => 'Streak 50 game (masing-masing 30d+)';

  @override
  String get achTitleImmaculate => 'Sempurna';

  @override
  String get achDescImmaculate => 'Selesaikan 100 game sempurna';

  @override
  String get achTitleFortnightFaithful => 'Setia Dua Minggu';

  @override
  String get achDescFortnightFaithful => 'Main 14 hari berturut-turut';

  @override
  String get achTitleSteadySnake => 'Ular Stabil';

  @override
  String get achDescSteadySnake => 'Bertahan 30+ detik di 100 game';

  @override
  String get achTitleMarathonMonth => 'Semangat Maraton';

  @override
  String get achDescMarathonMonth => 'Bertahan 30+ detik di 1.000 game';

  @override
  String get achTitleLunchtimeLegend => 'Legenda Makan Siang';

  @override
  String get achDescLunchtimeLegend =>
      'Selesaikan game antara jam 12 siang dan 2 siang';

  @override
  String get achTitleVersusFirstWin => 'Lawan Gemetar';

  @override
  String get achDescVersusFirstWin => 'Menangkan laga Versus pertamamu';

  @override
  String get achTitleVersusWins10 => 'Langganan Duel';

  @override
  String get achDescVersusWins10 => 'Menangkan 10 laga Versus';

  @override
  String get achTitleVersusWins50 => 'Juara Arena';

  @override
  String get achDescVersusWins50 => 'Menangkan 50 laga Versus';

  @override
  String get achTitleVersusHouse5 => 'Tamu Penunggu';

  @override
  String get achDescVersusHouse5 => 'Kalahkan ular penunggu 5 kali';

  @override
  String get achTitleVersusBeatExpert => 'Penakluk Penunggu';

  @override
  String get achDescVersusBeatExpert =>
      'Kalahkan ular penunggu dengan kekuatan penuhnya';

  @override
  String get achTitleVersusHumanWin => 'Lawan Sepadan';

  @override
  String get achDescVersusHumanWin => 'Kalahkan pemain sungguhan di Versus';

  @override
  String get achTitleVersusBlowout => 'Telak';

  @override
  String get achDescVersusBlowout =>
      'Menangkan laga Versus dengan selisih 50 poin atau lebih';

  @override
  String get achTitleCloseCall => 'Nyaris Saja';

  @override
  String get achDescCloseCall => 'Hindari tabrakan di detik terakhir';

  @override
  String get achTitleCloseCall25 => 'Refleks Kucing';

  @override
  String get achDescCloseCall25 => 'Lolos dari 25 tabrakan di detik terakhir';

  @override
  String get achTitleCloseCall100 => 'Sembilan Nyawa';

  @override
  String get achDescCloseCall100 => 'Lolos dari 100 tabrakan di detik terakhir';

  @override
  String get achTitleDoubleEscape => 'Lolos Ganda';

  @override
  String get achDescDoubleEscape =>
      'Lolos dari 2 tabrakan di detik terakhir dalam satu game';

  @override
  String get achTitleThemeCollector3 => 'Desainer Interior';

  @override
  String get achDescThemeCollector3 => 'Miliki 3 tema premium';

  @override
  String get achTitleThemeCollector6 => 'Pemilik Galeri';

  @override
  String get achDescThemeCollector6 => 'Miliki 6 tema premium';

  @override
  String get achTitleDressedUp => 'Tampil Gaya';

  @override
  String get achDescDressedUp =>
      'Selesaikan game dengan memakai skin dan jejak';

  @override
  String get achTitleSeasonalStyle => 'Gaya Musiman';

  @override
  String get achDescSeasonalStyle =>
      'Selesaikan game dengan tema edisi terbatas';

  @override
  String get achTitleSeasonTier10 => 'Pendaki Season';

  @override
  String get achDescSeasonTier10 => 'Capai tier 10 Season';

  @override
  String get achTitleSeasonTier30 => 'Puncak Season';

  @override
  String get achDescSeasonTier30 => 'Capai tier 30 Season';

  @override
  String get achTitleQuestSweep => 'Sapu Bersih';

  @override
  String get achDescQuestSweep =>
      'Selesaikan semua misi mingguan dalam satu minggu';

  @override
  String get achTitleChristmasRun => 'Hari Bersalju';

  @override
  String get achDescChristmasRun => 'Selesaikan game di Hari Natal';

  @override
  String get achTitleNewYearRun => 'Lembaran Baru';

  @override
  String get achDescNewYearRun => 'Selesaikan game di Hari Tahun Baru';

  @override
  String get legalNoticePrefix => 'Dengan bermain, kamu menyetujui ';

  @override
  String get legalNoticeAnd => ' dan ';

  @override
  String get dayOneReminderTitle => 'Ularmu kangen kamu 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Rekormu $score. Bisa kamu pecahkan?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Satu ronde singkat? Skor terbaik pertamamu menunggu.';

  @override
  String get rvAteFoodUnknown => '🍎 Santap makanan';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Ambil power-up';

  @override
  String get boardTall => 'Tinggi';

  @override
  String get boardTallDesc => 'Memenuhi layar ponsel — ruang gerak lebih luas';

  @override
  String get boardTallPlus => 'Tinggi Plus';

  @override
  String get boardTallPlusDesc => 'Arena seukuran ponsel yang lebih besar';

  @override
  String get mpErrReadyTimeout =>
      'Laga tidak jadi dimulai — ada pemain yang belum siap. Ketuk Cari Lawan untuk coba lagi.';

  @override
  String get mpErrHostDidNotStart =>
      'Tuan rumah tidak memulai laga. Ketuk Cari Lawan untuk coba lagi.';

  @override
  String get mpErrNoResult =>
      'Laga sudah selesai, tetapi hasilnya tidak sampai ke perangkat ini.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Cek kesiapan · ${seconds}d';
  }

  @override
  String get mpLobbyWaitingOpponentReady => 'Menunggu lawanmu siap…';

  @override
  String get gameDirectionalPad => 'Tombol arah';

  @override
  String get gamePauseGame => 'Jeda game';

  @override
  String get gameResumeGame => 'Lanjutkan game';

  @override
  String get gameLeaveMatch => 'Keluar dari laga';

  @override
  String get gameSteerUp => 'Arahkan ke atas';

  @override
  String get gameSteerDown => 'Arahkan ke bawah';

  @override
  String get gameSteerLeft => 'Arahkan ke kiri';

  @override
  String get gameSteerRight => 'Arahkan ke kanan';

  @override
  String get mpTurnBlocked => 'Terhalang';

  @override
  String get insHudPause => 'Tombol Jeda';

  @override
  String get insHudPauseDesc => 'Jeda atau lanjut — kanan atas layar game';

  @override
  String get insDpad => 'D-pad di Layar';

  @override
  String get insDpadDesc => 'Empat tombol panah, satu untuk tiap arah';

  @override
  String get insControlsNote =>
      'Pilih kontrol dan ukurannya di Pengaturan → Kontrol, atau dari menu jeda di tengah ronde.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => '1v1 Online';

  @override
  String get insVersusOnlineDesc =>
      'Aturan klasik, dua ular, satu papan, secara real time';

  @override
  String get insVersusQuick => 'Laga Cepat';

  @override
  String get insVersusQuickDesc => 'Otomatis mencarikanmu lawan';

  @override
  String get insVersusRoom => 'Ruang Pribadi';

  @override
  String get insVersusRoomDesc =>
      'Buat ruang dan bagikan kodenya, atau masuk ke ruang teman';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle => '1v1 Klasik · Laga cepat atau undang teman';

  @override
  String get hwVersusTitle => 'Lawan pemain lain';

  @override
  String get hwVersusMsg =>
      'Versus adalah 1v1 Klasik online. Laga Cepat mencarikanmu lawan, atau buat ruang pribadi dan undang teman.';

  @override
  String get hwHelpTitle => 'Ada lagi?';

  @override
  String get hwHelpMsg =>
      'Pengaturan, plus trofi, replay, turnamen, teman, dan aturan: semuanya di balik ikon roda gigi ini.';

  @override
  String get insOnPhone => 'Di perangkat ini';

  @override
  String get insOnKeyboard => 'Di keyboard';

  @override
  String get insSwipe => 'Geser';

  @override
  String get insSwipeDesc =>
      'Geser di mana saja di layar: atas, bawah, kiri, atau kanan';

  @override
  String get insFoodNote =>
      'Makanan muncul acak. Makin langka, makin besar nilainya.';

  @override
  String get insGoldenApple => 'Apel Emas';

  @override
  String get insGoldenAppleDesc => '100 poin · cepat menghilang';

  @override
  String get insDietBerry => 'Beri Diet';

  @override
  String get insDietBerryDesc => '5 poin · panjangmu berkurang 3';

  @override
  String get rvAteGoldenApple => '✨ Apel emas!';

  @override
  String get rvAteDietBerry => '🫐 Beri diet: 3 lebih pendek';

  @override
  String get insCombos => 'KOMBO';

  @override
  String get insCombosBody =>
      'Terus makan untuk membangun kombo: 5 gigitan beruntun bernilai ×1,5, 10 jadi ×2, 20 jadi ×3. Enam detik tanpa makan, kombo hilang (kecuali di Mode Zen).';

  @override
  String get insPowerUps => 'POWER-UP';

  @override
  String get insPowerUpsBody =>
      'Sesekali muncul satu di papan. Lewati saja dan langsung aktif.';

  @override
  String get insModes => 'MODE GAME';

  @override
  String get insModesNote => 'Semua gratis. Ganti mode dengan ◀ ▶ di beranda.';

  @override
  String get settingsSectionYourGame => 'GAME KAMU';

  @override
  String get settingsStatisticsSubtitle =>
      'Rekap semua ronde yang kamu mainkan';

  @override
  String get settingsReplaysSubtitle => 'Tonton lagi ronde yang tersimpan';

  @override
  String get updateAvailableTitle => 'Pembaruan tersedia';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version sudah ada di App Store. Perbarui untuk fitur dan perbaikan terbaru.';
  }

  @override
  String get updateRequiredTitle => 'Wajib diperbarui';

  @override
  String get updateRequiredBody =>
      'Versi Snake Classic ini tidak lagi didukung. Perbarui dari App Store untuk terus bermain.';

  @override
  String get updateActionUpdate => 'Perbarui';

  @override
  String get updateActionLater => 'Nanti';

  @override
  String get updateOpenStoreFailed => 'Gagal membuka App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Versi Snake Classic ini tidak lagi didukung. Perbarui dari Google Play untuk terus bermain.';

  @override
  String get updateOpenPlayFailed => 'Gagal membuka Google Play';

  @override
  String get lbHomeHint => 'ARAHKAN KE SEBUAH BLOK. ATAU KETUK. BEBAS KOK.';

  @override
  String get lbDailyAllFed => 'SUDAH KENYANG. BESOK LAGI.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MODE $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'REKORMU';

  @override
  String get lbPlay => 'MAIN';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'VERSUS';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · rating $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'HARIAN $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'reset $time lagi · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SEASON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'sisa $days hari',
    );
    return 'Tier $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'PERINGKAT';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · menanjak';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Terbaik: $score';
  }

  @override
  String get lbHomeStore => 'TOKO';

  @override
  String get lbHomeStoreSub => 'Skin, tema, jejak';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'TIPS';

  @override
  String get lbTip1 => 'Dindingnya diam. Yang jalan kamu.';

  @override
  String get lbTip2 => 'Kombo hilang setelah 6 detik. Terus kunyah.';

  @override
  String get lbTip3 => 'Mode Zen tak punya dinding. Tapi tetap ada kamu.';

  @override
  String get lbTip4 => 'Ronde Mudah tidak masuk papan peringkat. Santai saja.';

  @override
  String get lbTip5 =>
      'Makanan bonus bernilai 25. Spesial 50. Serakah itu gratis.';

  @override
  String get lbTip6 => 'Geser lebih awal. Ular tidak suka mendadak.';

  @override
  String get lbTip7 =>
      'Game Sempurna: jangan injak kotak yang sama dua kali. Semoga sukses.';

  @override
  String get lbTip8 => 'Pemain Pro bangkit gratis. Sekadar info.';

  @override
  String lbSplashStatus(String pct) {
    return 'MEMANASKAN APEL… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · TAK ADA ULAR YANG TERSAKITI';
  }

  @override
  String get lbSetupTitle => 'PERSIAPAN';

  @override
  String get lbSetupSubtitle => 'Pilih mainanmu. Semua mode gratis. Selamanya.';

  @override
  String get lbSetupMode => 'MODE';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODE · 0 PUNGUTAN';
  }

  @override
  String get lbSetupBoard => 'PAPAN';

  @override
  String get lbSetupDifficulty => 'KESULITAN';

  @override
  String get lbSetupLoadout => 'PERLENGKAPAN';

  @override
  String get lbSetupGet => 'DAPATKAN';

  @override
  String get lbBoardTall => 'TINGGI';

  @override
  String get lbModeLineClassic => 'Dindingnya menggigit.';

  @override
  String get lbModeLineZen => 'Tanpa dinding. Santai saja.';

  @override
  String get lbModeLineSpeed => 'Cepat. Lalu makin cepat.';

  @override
  String get lbModeLineMultiFood => 'Prasmanan dibuka.';

  @override
  String get lbModeLineSurvival => '3 nyawa. Hemat-hemat ya.';

  @override
  String get lbModeLineTimeAttack => '3 menit. Habiskan semua.';

  @override
  String get lbModeLinePowerUp => 'Power-up. Banyak banget.';

  @override
  String get lbModeLinePerfect => 'Jangan injak dua kali.';

  @override
  String get lbDiffEasyLine => 'latihan · tanpa peringkat';

  @override
  String get lbDiffNormalLine => 'kecepatan klasik';

  @override
  String get lbDiffHardLine => 'buat tukang pamer';

  @override
  String lbComboWarm(String mult) {
    return '×$mult HANGAT';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult PANAS · TERUS MAKAN';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult MEMBARA';
  }

  @override
  String get lbComboDecay => 'MAKAN SESUATU. SEKARANG.';

  @override
  String get lbComboBroken => 'kombo putus. biasa itu.';

  @override
  String lbLevelUp(String level) {
    return 'LV $level · MAKIN CEPAT';
  }

  @override
  String lbLevelShort(String level) {
    return 'LV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'KEBAL · ${secs}d';
  }

  @override
  String get lbPowerInvincibleLine => 'dinding cuma saran';

  @override
  String lbPowerSpeed(String secs) {
    return 'TURBO · ${secs}d';
  }

  @override
  String get lbPowerSpeedLine => 'pegangan';

  @override
  String lbPowerSlow(String secs) {
    return 'GERAK LAMBAT · ${secs}d';
  }

  @override
  String get lbPowerSlowLine => 'nikmati';

  @override
  String lbPowerScore(String secs) {
    return 'SKOR 2× · ${secs}d';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNET · ${secs}d';
  }

  @override
  String get lbRewindReady => 'MUNDUR WAKTU SIAP';

  @override
  String perkLevelReached(int level) {
    return 'Level $level tercapai';
  }

  @override
  String get perkPickTitle => 'PILIH SATU';

  @override
  String get perkShield => 'Napas kedua';

  @override
  String get perkShieldDesc =>
      'Tabrakan berikutnya mundur 2 detik, bukan tamat';

  @override
  String get perkSlow => 'Melambat';

  @override
  String get perkSlowDesc => 'Gerak lambat selama 20 detik';

  @override
  String get perkDouble => 'Poin ganda';

  @override
  String get perkDoubleDesc => 'Poin 2× selama 20 detik';

  @override
  String get perkMagnetDesc =>
      'Menarik makanan terdekat ke mulutmu selama 20 detik';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name MAU HABIS · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 DETIK. PANIK SECUKUPNYA.';

  @override
  String lbLifeLost(String left) {
    return '1 NYAWA HILANG · SISA $left';
  }

  @override
  String lbHudLen(String len) {
    return 'PJG $len';
  }

  @override
  String get lbScoreLabel => 'SKOR';

  @override
  String get lbTurnLeft => 'BELOK KIRI';

  @override
  String get lbTurnRight => 'BELOK KANAN';

  @override
  String get lbSwipeToSteer => 'GESER UNTUK BELOK';

  @override
  String get lbPauseTitle => 'DIJEDA';

  @override
  String get lbPauseLine => 'Apelnya mau menunggu. Mungkin.';

  @override
  String get lbResume => 'LANJUTKAN';

  @override
  String get lbResumeSub => '3 · 2 · 1, LALU JALAN';

  @override
  String get lbRestart => 'ULANGI';

  @override
  String get lbRestartSub => 'mode yang sama';

  @override
  String get lbPauseSettings => 'PENGATURAN';

  @override
  String get lbPauseSettingsSub => 'kontrol · suara';

  @override
  String get lbQuit => 'KELUAR KE MENU';

  @override
  String get lbQuitSub => 'ronde berakhir di sini';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'SEJAUH INI · $score POIN · PJG $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'DUAK!';

  @override
  String lbCrashWall1(String len) {
    return 'Kamu mencium dinding di panjang $len.';
  }

  @override
  String get lbCrashWall2 => 'Dindingnya duluan di situ.';

  @override
  String get lbCrashWall3 => 'Dinding: tak terkalahkan sejak dulu.';

  @override
  String get lbCrashWallScore => 'DINDING: 1 · KAMU: 0';

  @override
  String get lbCrashSelfTitle => 'ADUH.';

  @override
  String get lbCrashSelf1 => 'Kamu gigit diri sendiri. Kenapa?';

  @override
  String get lbCrashSelf2 => 'Ekor: ternyata lezat.';

  @override
  String get lbCrashSelf3 => 'Camilan: diri sendiri.';

  @override
  String get lbCrashTimeTitle => 'WAKTU!';

  @override
  String get lbCrashTime1 => 'Waktu habis. Apelnya lolos.';

  @override
  String lbCrashTime2(String food) {
    return 'Tiga menit, $food apel. Salut.';
  }

  @override
  String get lbCrashStepTitle => 'TERINJAK.';

  @override
  String get lbCrashStep1 =>
      'Kamu menginjak jalurmu sendiri. Game Sempurna tak kenal ampun.';

  @override
  String get lbCrashQuitTitle => 'KABUR.';

  @override
  String get lbCrashQuit1 =>
      'Kamu mengakhiri ronde ini. Kami tidak lihat apa-apa.';

  @override
  String get lbCrashGeneric => 'Game over.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'KESEMPATAN KEDUA?';

  @override
  String lbSeconds(String secs) {
    return '${secs}d';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Panjang $len dan $score poin tetap utuh.';
  }

  @override
  String get lbReviveWatch => 'TONTON IKLAN · GRATIS';

  @override
  String lbRevivePay(String cost) {
    return 'BAYAR $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'saldo $coins';
  }

  @override
  String get lbReviveDecline => 'NGGAK, LIHAT SKORKU';

  @override
  String get lbRevivePro => 'BANGKIT · GRATIS DENGAN PRO';

  @override
  String get lbReviveProHint => 'Pemain Pro bangkit gratis. Sekadar info.';

  @override
  String get lbGoBest => 'TERBAIK';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'hampir. (nggak juga sih.)';

  @override
  String get lbGoNewBest => 'REKOR BARU!';

  @override
  String get lbGoNewBestLine => 'Layak dibingkai.';

  @override
  String lbGoRun(String run) {
    return 'RONDE $run';
  }

  @override
  String get lbGoChartTitle => 'RONDEMU, DIBENTANGKAN';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food MAKANAN · PUNCAK ×$combo';
  }

  @override
  String get lbGoChartCaption =>
      '1 KOLOM = 1 MAKANAN · MAKIN TINGGI, MAKIN LEZAT';

  @override
  String get lbGoNoBites =>
      'Belum makan di ronde ini. Grafik dimulai dari gigitan pertama.';

  @override
  String get lbAgain => 'MAIN LAGI';

  @override
  String get lbGoContinue => 'LANJUT';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ atau iklan · pjg $len tetap';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratis dengan Pro · pjg $len tetap';
  }

  @override
  String get lbGoRevive => 'BANGKIT';

  @override
  String get lbGoReviveWatchAd => 'TONTON IKLAN';

  @override
  String lbGoReviveOrCoins(String cost) {
    return '/ $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'WAKTU HABIS';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ DIDAPAT';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready harian siap · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'belum ada yang bisa diklaim · terus main';

  @override
  String get lbClaim => 'KLAIM';

  @override
  String get lbGoDoubleCoins => 'KOIN 2× · IKLAN';

  @override
  String get lbGoWatchReplay => 'TONTON REPLAY';

  @override
  String get lbHome => 'BERANDA';

  @override
  String get lbDailyTitle => 'HARIAN';

  @override
  String get lbDailySubtitle => 'Tiga camilan sehari. Resep dokter.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done DARI $total SELESAI';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'streak: $days hari',
    );
    return '$_temp0 · reset $time lagi';
  }

  @override
  String lbResetsIn(String time) {
    return 'reset $time lagi';
  }

  @override
  String get lbClaimAll => 'KLAIM SEMUA';

  @override
  String get lbClaimAllDouble => 'KLAIM SEMUA ×2';

  @override
  String get lbClaimAllDoubleLine => 'satu iklan singkat, hadiah ganda';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'MISI MINGGUAN · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'hadiah besar turun hari Minggu';

  @override
  String get lbWeeklyTitle => 'MINGGUAN';

  @override
  String get lbWeeklySubtitle =>
      'Camilan lebih besar. Habiskan dalam tujuh hari.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'MAIN $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFI';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked dari $total. Yang $locked lagi menghakimimu.';
  }

  @override
  String get lbFilterAll => 'SEMUA';

  @override
  String lbFilterUnlocked(String count) {
    return 'TERBUKA $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'TERKUNCI $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% SELESAI · $claimed DIKLAIM · $waiting MENUNGGU';
  }

  @override
  String get lbClaimed => 'DIKLAIM';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'SEASON';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'sisa $days hari',
    );
    return '$season · $_temp0. Manfaatkan.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · season selesai. Yang baru segera hadir.';
  }

  @override
  String get lbTier => 'TIER';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'JALUR PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP KE TIER $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'BERIKUTNYA · TIER $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tier lagi. Makan lebih cepat.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TIER',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · TONTON IKLAN';
  }

  @override
  String get lbYouAreHere => 'KAMU DI SINI';

  @override
  String get lbFree => 'GRATIS';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'PERINGKAT';

  @override
  String get lbRanksSubtitle => 'Berdasarkan ronde terbaikmu. Jangan tegang.';

  @override
  String get lbTabGlobal => 'GLOBAL';

  @override
  String get lbTabWeekly => 'MINGGUAN';

  @override
  String get lbTabFriends => 'TEMAN';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · KAMU · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'KAMU · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$gap di belakang $leader. Ngemil lebih gesit.';
  }

  @override
  String get lbRanksLeader => 'Kamu #1. Semua mengejarmu.';

  @override
  String get lbRanksEasyOnly =>
      'Ronde Mudah tidak masuk peringkat. Normal menunggu.';

  @override
  String get lbRanksOffline => 'Peringkat butuh internet. Ularmu tidak.';

  @override
  String get lbRanksEmpty => 'Belum ada siapa-siapa. Jadilah yang pertama.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ronde',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Ularmu dalam angka.';

  @override
  String get lbFunFact => 'FAKTA SERU';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies pai',
    );
    return '$apples apel disantap. Setara sekitar $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return '$_temp0 melata. Jangan lupa minum.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups power-up',
    );
    return '$_temp0 diambil. Serakah, kami suka.';
  }

  @override
  String get lbSynced => 'PROGRES TERSINKRON';

  @override
  String get lbSyncedLine => 'Offline? Main saja. Kami susul nanti.';

  @override
  String get lbSyncPending => 'MENUNGGU SINKRON';

  @override
  String get lbGuest => 'MAIN SEBAGAI TAMU';

  @override
  String get lbGuestLine =>
      'Tautkan akun agar ular ini jadi milikmu selamanya.';

  @override
  String lbSignedInWith(String provider) {
    return 'AKUN · $provider';
  }

  @override
  String get lbStatBest => 'TERBAIK';

  @override
  String get lbStatGames => 'GAME';

  @override
  String get lbStatPlayTime => 'WAKTU MAIN';

  @override
  String get lbStatAverage => 'RERATA';

  @override
  String get lbStatFood => 'MAKANAN';

  @override
  String get lbStatPowerups => 'POWER-UP';

  @override
  String get lbStats => 'STATISTIK';

  @override
  String get lbReplays => 'REPLAY';

  @override
  String get lbFriends => 'TEMAN';

  @override
  String get lbTrophies => 'TROFI';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'TOKO';

  @override
  String get lbStoreSubPro => 'Tanpa iklan. Gaya maksimal. Terserah kamu.';

  @override
  String get lbStoreSubCoins => 'Koin buat yang tak sabaran.';

  @override
  String get lbStoreSubThemes => 'Papan baru, kebiasaan lama.';

  @override
  String get lbStoreSubSkins => 'Ular yang sama. Jauh lebih kece.';

  @override
  String get lbStoreSubTrails => 'Tinggalkan jejak.';

  @override
  String get lbStoreSubPowerups => 'Curang tipis-tipis. Resmi kok.';

  @override
  String get lbSnakeCoins => 'KOIN ULAR';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRATIS';
  }

  @override
  String get lbFreeCoinsLine => 'tonton iklan singkat';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Tanpa iklan. Satu pun. Selamanya.';

  @override
  String get lbProPerkRevive => 'Bangkit gratis di setiap ronde';

  @override
  String lbProPerkThemes(String count) {
    return 'Main di semua $count dunia penuh warna';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Pakai semua dari $skins skin dan $trails jejak';
  }

  @override
  String get lbProPerkCoins => 'Capai target toko koin dua kali lebih cepat';

  @override
  String get lbMonthly => 'BULANAN';

  @override
  String get lbYearly => 'TAHUNAN';

  @override
  String get lbPerMonth => 'per bulan';

  @override
  String get lbGoPro => 'JADI PRO';

  @override
  String get lbProActive => 'PRO AKTIF';

  @override
  String get lbProActiveLine => 'Makasih sudah dukung si ular.';

  @override
  String get lbStoreFooter =>
      'Harga berasal dari toko aplikasimu. Batalkan kapan saja.';

  @override
  String get lbRestorePurchases => 'PULIHKAN PEMBELIAN';

  @override
  String get lbRestoreAccountHint =>
      'Punya lebih dari satu akun? Pembelian tetap di akun yang dipakai membeli. Masuk dengan akun itu untuk memulihkannya.';

  @override
  String get settingsRestoreSubtitle =>
      'Masuk dengan akun yang dipakai membeli';

  @override
  String get purchaseOtherAccountTitle => 'Dibeli di akun lain';

  @override
  String get purchaseOtherAccountBody =>
      'Pembelian ini dilakukan saat kamu masuk ke akun Snake Classic yang lain, dan tetap terikat ke akun itu. Kalau punya lebih dari satu akun, masuk dengan akun yang kamu pakai membeli.';

  @override
  String lbBuyPrice(String price) {
    return 'BELI · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'BELI · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'atau gratis dgn Pro';

  @override
  String get lbEquipped => 'DIPAKAI';

  @override
  String get lbEquip => 'PAKAI';

  @override
  String get lbSkinTagGolden => 'Kaya. Tenar. Agak sombong.';

  @override
  String get lbSkinTagFire => 'Awas, masih panas.';

  @override
  String get lbSkinTagIce => 'Tetap dingin saat genting.';

  @override
  String get lbSkinTagElectric => 'Cepatnya bikin kesetrum.';

  @override
  String get lbSkinTagRainbow => 'Semua warna. Sekaligus.';

  @override
  String get lbSkinTagNeon => 'Terlihat dari angkasa.';

  @override
  String get lbSkinTagShadow => 'Tadi ada, lho.';

  @override
  String get lbSkinTagGalaxy => 'Isinya semesta.';

  @override
  String get lbSkinTagCrystal => 'Awas pecah.';

  @override
  String get lbSkinTagCosmic => 'Energi sebesar semesta.';

  @override
  String get lbSkinTagDragon => 'Secara hukum, bukan naga.';

  @override
  String get lbSettingsTitle => 'PENGATURAN';

  @override
  String get lbSettingsSubtitle => 'Utak-atik sampai pas.';

  @override
  String get lbControls => 'KONTROL';

  @override
  String get lbCtrlSwipe => 'GESER';

  @override
  String get lbCtrlSwipeSub => 'di mana saja';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 panah';

  @override
  String get lbCtrlTurn => 'BELOK';

  @override
  String get lbCtrlTurnSub => 'kiri · kanan';

  @override
  String get lbCtrlStick => 'STIK';

  @override
  String get lbCtrlStickSub => 'mengambang';

  @override
  String get lbCtrlTagSwipe => 'Klasik';

  @override
  String get lbCtrlTagDpad => 'Presisi';

  @override
  String get lbCtrlTagTurn => 'Santai';

  @override
  String get lbCtrlTagStick => 'Favorit pembuatnya';

  @override
  String get gameJoystickHintDetail => 'Geser ke atas, bawah, kiri, atau kanan';

  @override
  String get lbGameplay => 'PERMAINAN';

  @override
  String get lbMode => 'MODE';

  @override
  String get lbBoard => 'PAPAN';

  @override
  String get lbDifficulty => 'KESULITAN';

  @override
  String get lbCrashReplay => 'REPLAY TABRAKAN';

  @override
  String get lbCrashReplaySub => 'seberapa lama kami meledekmu';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'REFRESH RATE TINGGI';

  @override
  String get settingsHighRefreshUnavailable => 'tidak tersedia di layar ini';

  @override
  String get lbTheme => 'TEMA';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free GRATIS · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'SUARA & GETARAN';

  @override
  String get lbSoundFx => 'EFEK SUARA';

  @override
  String get lbSoundFxSub => 'renyah, memang sengaja';

  @override
  String get lbMusic => 'MUSIK';

  @override
  String get lbHaptics => 'GETARAN';

  @override
  String get lbHapticsSub => 'getar kecil di tiap gigitan';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'mulus banget (kalau ponselmu sanggup)';

  @override
  String get lbReplayTutorial => 'ULANGI TUTORIAL';

  @override
  String get lbPrivacy => 'PRIVASI';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle => 'Orang asli. Ular asli. Panasnya asli.';

  @override
  String get lbWins => 'MENANG';

  @override
  String get lbLosses => 'KALAH';

  @override
  String get lbDraws => 'SERI';

  @override
  String get lbRating => 'RATING';

  @override
  String get lbQuickMatch => 'LAGA CEPAT';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klasik. Kami carikan lawan dalam hitungan detik.';

  @override
  String get lbFindMatch => 'CARI LAWAN';

  @override
  String lbSearching(String secs) {
    return 'MENGENDUS LAWAN… ${secs}d';
  }

  @override
  String get lbCancel => 'BATAL';

  @override
  String get lbGotCode => 'PUNYA KODE?';

  @override
  String get lbGotCodeLine =>
      'Enam huruf. Besar kecilnya bebas. Pertemanannya belum tentu.';

  @override
  String get lbCreateRoom => 'BUAT RUANG';

  @override
  String get lbCreateRoomLine => 'Undang teman. Atau teman rasa musuh.';

  @override
  String get lbHouseSnake =>
      'Tak ada yang berani online? Ular penunggu masuk setelah 15d. Tenang, dia tidak suka mengejek.';

  @override
  String get lbTournamentsLive => 'TURNAMEN · LIVE';

  @override
  String get lbTournamentsLine => 'Perunggu gratis · tiket Perak & Emas';

  @override
  String get lbRoomTitle => 'RUANG';

  @override
  String get lbRoomSubtitle => 'Bagikan kodenya. Tunggu dengan gugup.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'PEMAIN $count/$max';
  }

  @override
  String get lbYou => 'KAMU';

  @override
  String get lbRival => 'LAWAN';

  @override
  String get lbWaitingYou => 'MENUNGGU · ketuk siap, jagoan';

  @override
  String get lbWaiting => 'MENUNGGU';

  @override
  String get lbReadyThem => 'SIAP · pemanasan sambil melotot';

  @override
  String get lbReadyYou => 'SIAP · bermental baja';

  @override
  String get lbReadyCheck => 'CEK KESIAPAN';

  @override
  String get lbReady => 'SIAP';

  @override
  String get lbLeaveRoom => 'KELUAR RUANG';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'LIVE';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival unggul $gap poin. Kurang ajar.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Kamu unggul $gap. Jangan sombong dulu.';
  }

  @override
  String get lbMatchTied => 'Seri. Makan sesuatu.';

  @override
  String get lbVictory => 'MENANG';

  @override
  String lbVictoryLine(String rival) {
    return 'Kamu melibas $rival.';
  }

  @override
  String get lbDefeat => 'KALAH';

  @override
  String lbDefeatLine(String rival) {
    return '$rival menang kali ini.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Kedua ular menabrak. Skor lawanmu lebih tinggi.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival pasti bakal pamer terus.';
  }

  @override
  String get lbDraw => 'SERI';

  @override
  String get lbDrawLine => 'Seimbang sempurna. Tanding ulang?';

  @override
  String get lbVersusFooterVictory =>
      'Tiap kemenangan adalah gelar yang siap dipertahankan.';

  @override
  String get lbVersusFooterDraw =>
      'Tiap hasil seri adalah laga penentu yang tertunda.';

  @override
  String get lbVersusFooterDefeat =>
      'Tiap kekalahan adalah tanding ulang yang tertunda.';

  @override
  String get lbFinal => 'AKHIR';

  @override
  String get lbMatchOver => 'Laga selesai.';

  @override
  String get lbLength => 'PANJANG';

  @override
  String get lbSurvived => 'BERTAHAN';

  @override
  String get lbRematch => 'REMATCH';

  @override
  String get lbBackToLobby => 'KEMBALI KE LOBI';

  @override
  String get lbAdBreak => 'JEDA IKLAN';

  @override
  String lbAdBreakLine(String coins) {
    return 'Berikutnya ada iklan. Tonton sampai habis untuk $coins koin?';
  }

  @override
  String get lbAdBreakLine2 => 'Atau pilih yang singkat, tanpa koin.';

  @override
  String lbAdStartsIn(String secs) {
    return 'MULAI DALAM $secs · ATAU IKLAN SINGKAT';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ SAAT SELESAI';
  }

  @override
  String get lbWatchNow => 'TONTON';

  @override
  String get lbShortAd => 'IKLAN SINGKAT';

  @override
  String get lbAdBackHint => 'Gestur kembali juga memilih iklan singkat.';

  @override
  String get lbAdStarting => 'IKLAN DIMULAI…';

  @override
  String get lbNoAdNow => 'Belum ada iklan. Coba lagi sebentar lagi.';

  @override
  String get lbServerDown =>
      'Server kami kejedot. Progresmu aman di ponsel ini.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · lawan sungguhan';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hadiah siap diklaim',
    );
    return 'Tier $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Dapatkan XP tiap ronde';

  @override
  String get lbMenuHowToPlay => 'CARA MAIN';

  @override
  String get lbMenuTournaments => 'TURNAMEN';

  @override
  String get lbMenuAbout => 'TENTANG';

  @override
  String get lbMenuHowToPlaySub => 'Geser, mode, power-up';

  @override
  String get lbMenuAboutSub => 'versi, kredit, legal';

  @override
  String get lbMenuFriendsSub => 'Tambah lawan, lihat siapa yang online';

  @override
  String get lbMenuTrophiesSub => 'Target untuk dibuka';

  @override
  String get lbLoadFailedTitle => 'Gagal memuat';

  @override
  String get lbLoadFailedLine =>
      'Cek koneksimu, lalu coba lagi. Progresmu aman di ponsel ini.';

  @override
  String get lbSetupLoadoutNone => 'KETUK UNTUK MEMASANG';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name DIPASANG';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'DIPASANG · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Tamu bisa bermain dan menyimpan progres di perangkat, tetapi tidak bisa membeli. Masuk dengan Apple, Google, atau Email saat kamu siap berlangganan atau membeli.';

  @override
  String get lbGuestNoteNoApple =>
      'Tamu bisa bermain dan menyimpan progres di perangkat, tetapi tidak bisa membeli. Masuk dengan Google atau Email saat kamu siap berlangganan atau membeli.';

  @override
  String get lbAuthLegalTitle => 'PRIVASI + KETENTUAN';

  @override
  String get lbConsentTitle => 'KETENTUAN DIPERBARUI';

  @override
  String get lbEmailTitle => 'EMAIL';

  @override
  String get lbEmailLinkTitle => 'SIMPAN PROGRES';

  @override
  String get lbUsernameTitle => 'NAMA PEMAIN';

  @override
  String get lbShowPassword => 'Tampilkan kata sandi';

  @override
  String get lbHidePassword => 'Sembunyikan kata sandi';

  @override
  String get lbSignedIn => 'SUDAH MASUK';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'EMAIL';

  @override
  String get lbStatsSubtitle => 'Semua ronde dihitung. Yang jelek juga.';

  @override
  String get lbTrendUp => 'MENANJAK';

  @override
  String get lbTrendDown => 'MENURUN';

  @override
  String get lbTrendFlat => 'STABIL';

  @override
  String get lbReplaysSubtitle =>
      'Disimpan di perangkat ini. Tak pernah diunggah.';

  @override
  String get lbReplayTitle => 'REPLAY';

  @override
  String get lbReplayEnded => 'SELESAI';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'JEDA';

  @override
  String get lbReplayPrevFrame => 'FRAME SEBELUMNYA';

  @override
  String get lbReplayNextFrame => 'FRAME BERIKUTNYA';

  @override
  String get lbFriendsSubtitle =>
      'Ular yang kamu kenal. Lawan yang akan kamu kalahkan.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}hr ${h}j';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'STREAK $days HARI',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points POIN';
  }

  @override
  String get lbRefresh => 'MUAT ULANG';

  @override
  String get lbRouteErrorTitle => 'JEJAK HILANG';

  @override
  String get lbRouteErrorBody => 'Layar itu tidak ada di versi game ini.';

  @override
  String get lbRouteErrorHome => 'KEMBALI KE BERANDA';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTUR & TOMBOL';

  @override
  String get lbCtrlReferenceSub => 'fungsi tiap geseran dan tombol';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, terkunci';
  }

  @override
  String get lbLanguageRow => 'BAHASA APLIKASI';

  @override
  String get lbPerYearBestValue => 'per tahun · paling hemat';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'per tahun\n$perMonth/bulan';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PROMO PRO: DISKON $percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Berakhir $date. Paketmu diperpanjang dengan harga promo.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro diskon $percent%';
  }

  @override
  String storeSavePercent(int percent) {
    return 'HEMAT $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return 'Gratis $days hari, lalu $price$period. Batalkan sebelum uji coba berakhir dan kamu tidak ditagih.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, diperpanjang otomatis. Batalkan kapan saja.';
  }

  @override
  String get lbProAlsoIncluded => 'JUGA TERMASUK';

  @override
  String get lbFreeTrack => 'JALUR GRATIS';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Manfaatkan.';
  }

  @override
  String get lbEndsIn => 'SISA WAKTU';

  @override
  String get lbStartsIn => 'MULAI DLM';

  @override
  String get dfTitle => 'Gimana rasanya game ini?';

  @override
  String get dfBody => 'Beri nilai 1 sampai 5. Komentar opsional.';

  @override
  String get dfLow => 'Kurang asyik';

  @override
  String get dfHigh => 'Asyik!';

  @override
  String dfRatingOption(int rating) {
    return '$rating dari 5';
  }

  @override
  String get dfFixFirst => 'Apa yang harus kami perbaiki dulu? (opsional)';

  @override
  String get dfTooHard => 'Terlalu sulit';

  @override
  String get dfCommentLabel => 'Komentar (opsional)';

  @override
  String get dfSend => 'Kirim';

  @override
  String get dfNotNow => 'Nanti';

  @override
  String get dfThanks => 'Makasih — ini sangat membantu.';

  @override
  String get lbHomeFreePowerUp => 'POWER-UP';

  @override
  String get lbHomeFreePowerUpSub => 'gratis · iklan singkat';

  @override
  String get lbHomePowerUps => 'POWER-UP';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count siap · pasang satu';
  }

  @override
  String get controlsHintSwipe => 'Geser untuk belok';

  @override
  String get controlsHintButtons => 'Ketuk panah untuk belok';

  @override
  String get controlsHintTurn => 'Ketuk kiri atau kanan untuk belok';

  @override
  String get goNextUp => 'BERIKUTNYA';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Season · tier $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Besok · hari $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Bonus hari ini menunggu di Beranda · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Ingatkan aku besok';

  @override
  String goRemindBody(Object score) {
    return 'Satu colekan untuk kalahkan $score. Itu saja.';
  }

  @override
  String get goRemindSet => 'Pengingat disetel untuk besok';

  @override
  String get settingsSectionMoreGames => 'GAME KAMI LAINNYA';

  @override
  String get moreGamesTitle => 'GAME LAIN';

  @override
  String get moreGamesSubtitle => 'Game lain dari pembuat Snake Classic.';

  @override
  String get moreGamesMenuSub => 'puzzle, lari, tembak-tembakan';

  @override
  String get moreGamesSpaceShooter =>
      'Tembak-tembakan luar angkasa piksel retro, seperti di HP lamamu';

  @override
  String get moreGamesSpaceShooterMore =>
      'Layar hijau, piksel besar, dan bos di akhir setiap level. Kendalikan dengan keypad, joystick, atau cukup jarimu.';

  @override
  String get moreGamesOurPick => 'PILIHAN KAMI';

  @override
  String get moreGamesGet => 'DAPATKAN GRATIS';

  @override
  String get moreGamesOffline => 'Bisa offline';

  @override
  String moreGamesLevels(int count) {
    return '$count level';
  }

  @override
  String moreGamesModes(int count) {
    return '$count mode';
  }

  @override
  String get moreGamesDaily => 'Tantangan baru tiap hari';

  @override
  String get moreGamesNoTimers => 'Tanpa batas waktu';

  @override
  String get moreGamesSolvable => 'Selalu bisa diselesaikan';

  @override
  String get moreGamesWorldRanks => 'Peringkat dunia';

  @override
  String get moreGamesSunstone =>
      'Lari di kuil: geser, lompat, dan kabur dari jaguar';

  @override
  String get moreGamesPourfect =>
      'Puzzle sortir bola yang santai dan bisa offline';

  @override
  String get moreGamesScrewOut =>
      'Puzzle tenang: lepas bautnya, bebaskan tiap pelat';

  @override
  String get moreGamesGridwell =>
      'Puzzle logika nonogram: ungkap gambar pikselnya';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitaire: cocokkan ubin, bersihkan papan';

  @override
  String get moreGamesFeatherwell =>
      'Puzzle sortir burung yang nyaman: tiap kawanan menambah lagunya';

  @override
  String get updatePlayOfferBody =>
      'Versi baru Snake Classic sudah siap. Pembaruan butuh sekitar satu menit, dan game akan mulai ulang sendiri setelah selesai.';

  @override
  String get updateActionUpdateNow => 'Perbarui';

  @override
  String get ctrlButtonSize => 'Ukuran tombol';

  @override
  String get ctrlSizeSmall => 'Kecil';

  @override
  String get ctrlSizeNormal => 'Normal';

  @override
  String get ctrlSizeLarge => 'Besar';

  @override
  String get ctrlSizeExtraLarge => 'Jumbo';

  @override
  String get ctrlSwipeSensitivity => 'Sensitivitas geser';

  @override
  String get ctrlSensitivityLow => 'Rendah';

  @override
  String get ctrlSensitivityNormal => 'Normal';

  @override
  String get ctrlSensitivityHigh => 'Tinggi';

  @override
  String get ctrlIntroTitle => 'Pilih kontrolmu';

  @override
  String get ctrlIntroBody =>
      'Geser, D-pad, tombol belok, atau stik: pakai yang paling nyaman buatmu. Bisa diganti kapan saja.';

  @override
  String get ctrlIntroTune =>
      'Perbesar tombol, pindahkan D-pad, atau ubah jarak geser di Pengaturan → Kontrol, atau dari menu jeda.';

  @override
  String get ctrlIntroPlay => 'Main';

  @override
  String get abTitle => 'Tentang';

  @override
  String get abSubtitle => 'Game ini, dan orang yang membuatnya.';

  @override
  String get abTheGame => 'Game ini';

  @override
  String get abGameStory =>
      'Snake Classic adalah game ular yang menemanimu tumbuh besar, dibangun ulang untuk masa kini. Sekali ketuk langsung main: 8 mode, 11 dunia penuh warna, tantangan harian baru, dan Versus 1v1 live. Tanpa ribet, tanpa buru-buru. Cuma kamu, si ular, dan apel berikutnya.';

  @override
  String get abInside => 'Isi gamenya';

  @override
  String get abYourStory => 'Kisahmu sejauh ini';

  @override
  String get abNoGamesYet =>
      'Kisahmu dimulai dari game pertamamu. Ayo, apelnya sudah menunggu.';

  @override
  String get abStatGames => 'Game';

  @override
  String get abStatBest => 'Terbaik';

  @override
  String get abStatFood => 'Apel disantap';

  @override
  String get abStatTime => 'Waktu main';

  @override
  String abPlayingSince(String date) {
    return 'Main sejak $date';
  }

  @override
  String get abMadeBy => 'Pembuat';

  @override
  String get abDevRole => 'Developer independen';

  @override
  String get abDevNote =>
      'Hai, aku Pranta. Aku membuat Snake Classic sendirian, dan setiap pembaruan berawal dari masukan pemain. Kalau ada yang terasa kurang pas, atau kamu punya ide, aku senang mendengarnya.';

  @override
  String get abWebsite => 'Situs web';

  @override
  String get abFeedback => 'Kirim masukan';

  @override
  String get abFeedbackSub => 'Ide, bug, apa saja';

  @override
  String get abThanks => 'Makasih';

  @override
  String get abThanksBody =>
      'Untuk semua yang bermain, memberi nilai, dan mengirim pesan: terima kasih. Berkat kalian, ular ini terus tumbuh.';

  @override
  String get crChipHowToPlay => 'Cara main';

  @override
  String get tuTitle => 'Tema baru terbuka';

  @override
  String tuBody(String theme) {
    return '$theme milikmu selama 24 jam ke depan. Coba sekarang, atau pilih nanti di Pengaturan atau Toko.';
  }

  @override
  String get tuTry => 'Coba';

  @override
  String get tuLater => 'Nanti';

  @override
  String get storeProOneTime =>
      'Lebih suka sekali bayar? Hapus Iklan adalah pembelian satu kali.';

  @override
  String get storeProDownloads => '50.000+ unduhan. Terima kasih!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ di Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '-$count PANJANG';
  }

  @override
  String get hintBonus => 'Makanan emas: 25 poin';

  @override
  String get hintSpecial => 'Bintang: 50 poin';

  @override
  String get hintGolden => 'Apel emas: 100 poin!';

  @override
  String get hintBerry => 'Beri biru: 3 lebih pendek';

  @override
  String get hintSpeed => 'Turbo: lebih cepat, poin ganda';

  @override
  String get hintShield => 'Kebal: tembus dinding dan tubuhmu';

  @override
  String get hintScore => 'Poin ganda di tiap gigitan';

  @override
  String get hintSlow => 'Gerak lambat: waktunya mengarahkan';

  @override
  String get hintMagnet => 'Magnet: makanan terdekat mendekat';

  @override
  String get hintRewind => 'Mundur Waktu: tabrakan nanti dibatalkan';

  @override
  String lbLevelGift(String level) {
    return 'LV $level · BONUS POWER-UP';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'TURBO · 2× · ${secs}d';
  }

  @override
  String get goTipTap => 'Tips: ketuk papan di sisi arah belokmu.';

  @override
  String get goTipWall => 'Tips: belok beberapa kotak sebelum dinding.';

  @override
  String get goTipTail => 'Tips: beri jarak antara kepala dan ekormu.';

  @override
  String goTryMode(String mode) {
    return 'COBA $mode';
  }

  @override
  String get pfTitle => 'Kasih tahu masalahnya';

  @override
  String get pfRowSubtitle => 'Langsung sampai ke developer';

  @override
  String get pfControls => 'Kontrol';

  @override
  String get pfAds => 'Iklan';

  @override
  String get pfPerformance => 'Lambat atau error';

  @override
  String get pfOther => 'Hal lain';

  @override
  String get pfMessage => 'Apa yang terjadi?';

  @override
  String get pfMessageOptional => 'Apa yang terjadi? (opsional)';

  @override
  String get pfSentWith =>
      'Dikirim dengan versi game, model ponsel, dan pengaturan kontrolmu.';

  @override
  String get pfFailed => 'Gagal menyimpan. Coba lagi.';

  @override
  String get ccQuestion => 'Gimana rasa kontrolnya?';

  @override
  String get ccGood => 'Enak';

  @override
  String get ccNotGreat => 'Kurang pas';

  @override
  String get ccPickTitle => 'Cari yang lebih pas';

  @override
  String get ccPickBody => 'Ketuk kontrol untuk mengganti. Langsung tersimpan.';

  @override
  String get ccPickDone => 'Selesai';

  @override
  String get raceTitle => 'Balapan Lawan Rekormu';

  @override
  String get raceLine =>
      'Kejar ular transparan dari ronde terbaikmu. Makanan sama, tanpa power-up.';

  @override
  String get raceSetPace => 'ATUR TEMPO';

  @override
  String raceAhead(String gap) {
    return 'UNGGUL $gap';
  }

  @override
  String raceBehind(String gap) {
    return 'TERTINGGAL $gap';
  }

  @override
  String get raceEven => 'SALING KEJAR';

  @override
  String get raceAgain => 'Balapan lagi';

  @override
  String get raceCourse => 'Lintasan';

  @override
  String get raceRival => 'Lawan siapa';

  @override
  String get raceRivalBest => 'Rekormu';

  @override
  String get raceRivalLast => 'Balapan lalu';

  @override
  String get raceNoRun => 'belum ada';

  @override
  String get raceNewFood => 'Urutan makanan baru untuk lintasan ini';

  @override
  String get raceNewFoodConfirm =>
      'Rekormu di sini akan terhapus. Ketuk lagi untuk lanjut.';

  @override
  String get raceStart => 'Balapan';

  @override
  String get raceTookLead => 'KAMU MEMIMPIN';

  @override
  String get raceRivalDone => 'RONDE LAMAMU TAMAT DI SINI';

  @override
  String get raceNewBest => 'REKOR BARU! TERUSKAN';

  @override
  String raceWonBy(String n) {
    return 'MENANG SELISIH $n';
  }

  @override
  String raceLostBy(String n) {
    return 'KALAH SELISIH $n';
  }

  @override
  String get raceTied => 'SERI';

  @override
  String raceStreak(String n) {
    return 'STREAK MENANG: $n';
  }

  @override
  String get raceYou => 'Kamu';

  @override
  String get shareAppTitle => 'Bagikan Snake Classic';

  @override
  String get shareAppSub => 'Kirim game ini ke teman';

  @override
  String get shareAppText =>
      'Aku lagi main Snake Classic. Ayo kalahkan skorku!';

  @override
  String get shareScoreLabel => 'Bagikan skorku';

  @override
  String shareScoreText(String score) {
    return 'Skorku $score di Snake Classic. Bisa kalahkan?';
  }

  @override
  String get shareRoomLabel => 'Bagikan kode ruang';

  @override
  String shareRoomText(String code) {
    return 'Lawan aku di Snake Classic! Kode ruangku $code';
  }

  @override
  String get updCheckTitle => 'Cek pembaruan';

  @override
  String updCheckVersion(String version) {
    return 'Versi $version';
  }

  @override
  String get updCheckChecking => 'Mengecek…';

  @override
  String get updCheckUpToDate => 'Versimu sudah yang terbaru';

  @override
  String get updCheckFailed => 'Gagal mengecek. Coba lagi nanti.';

  @override
  String get notifBlockedTitle => 'Notifikasi mati';

  @override
  String get notifBlockedSub => 'Diblokir ponselmu. Ketuk untuk menyalakan.';

  @override
  String get updateFailedTitle => 'Pembaruan belum selesai';

  @override
  String get updateFailedBody =>
      'Progresmu aman dan kamu bisa lanjut bermain. Coba lagi, atau perbarui dari Google Play.';

  @override
  String get updateOpenPlay => 'Buka Google Play';

  @override
  String get continueRunTitle => 'Lanjutkan permainanmu?';

  @override
  String continueRunBody(String score, String level) {
    return 'Skor $score, level $level. Ularmu masih di tempat terakhir.';
  }

  @override
  String get continueRunNew => 'GAME BARU';

  @override
  String get mazesTitle => 'Labirin';

  @override
  String get mazesHow =>
      '20 labirin, masing-masing 3 nyawa. Jaga ketiganya untuk 3 bintang.';

  @override
  String mazeName(String n) {
    return 'LABIRIN $n';
  }

  @override
  String mazeGoal(String n) {
    return 'MAKAN $n UNTUK MENANG';
  }

  @override
  String get mazeCleared => 'LABIRIN SELESAI';

  @override
  String get mazeNext => 'LANJUT';

  @override
  String get mazeAll => 'SEMUA LABIRIN';

  @override
  String mazeStars(String n) {
    return '$n dari 3 bintang';
  }

  @override
  String get mazeLocked => 'Selesaikan labirin sebelumnya dulu';

  @override
  String get stepTitle => 'Mode Langkah';

  @override
  String get stepHow =>
      'Ular hanya bergerak saat kamu bergerak. Capai apel sebelum langkahmu habis.';

  @override
  String get stepStart => 'SATU USAPAN ATAU KETUKAN = SATU LANGKAH';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n LANGKAH',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'LANGKAH HABIS';

  @override
  String get stepOutLine => 'Langkah habis. Apelnya menunggu.';

  @override
  String get stepBoxedTitle => 'TERJEBAK';

  @override
  String get stepBoxedLine => 'Ular di semua sisi. Semuanya milikmu.';

  @override
  String get goalsTitle => 'TARGET PERTAMA';

  @override
  String goalEat(int n) {
    return 'Makan $n apel';
  }

  @override
  String goalScore(int n) {
    return 'Raih $n poin dalam satu permainan';
  }

  @override
  String get goalPowerUp => 'Ambil satu power-up';

  @override
  String goalPlay(int n) {
    return 'Main $n kali';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lagi',
      one: 'Yang terakhir',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Target tercapai! $n lagi',
      one: 'Target tercapai! Tinggal satu',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Selesaikan 6 target pertama untuk Ular Tunas';

  @override
  String get goalsAllDone => 'Semua target pertama selesai';

  @override
  String get goalsEarned => 'Ular Tunas jadi milikmu';

  @override
  String get skinSprout => 'Ular Tunas';

  @override
  String get skinSproutDesc => 'Ular hijau muda dengan dua daun di kepalanya';

  @override
  String get streakForgiven => 'Bolong satu hari dimaafkan';

  @override
  String goBestThenMode(String mode) {
    return 'Rekor baru! Sekarang coba $mode';
  }

  @override
  String get practiceTitle => 'COBA LAGI MOMEN ITU';

  @override
  String get practiceHow => 'Latihan. Tidak ada yang dihitung di sini.';

  @override
  String get practiceMadeIt => 'BERHASIL';

  @override
  String get practiceAgain => 'COBA LAGI';

  @override
  String get practiceBack => 'KEMBALI';

  @override
  String get dailyBoardTitle => 'Papan Harian';

  @override
  String get dailyBoardHow =>
      'Papan dan makanan yang sama untuk semua. Permainan terbaikmu yang dihitung.';

  @override
  String get dailyBoardToday => 'Hari ini';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pemain',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'TERBAIK HARI INI: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return 'Peringkat $rank dari $total';
  }

  @override
  String get dailyBoardSee => 'Lihat peringkat';

  @override
  String get dailyBoardNotPlayed => 'Kamu belum bermain di sini';

  @override
  String get dailyBoardWaiting => 'Permainan terbaikmu belum terkirim';

  @override
  String get dailyBoardEmpty => 'Belum ada yang memainkan papan ini';
}
