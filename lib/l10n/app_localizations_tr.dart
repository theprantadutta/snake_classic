// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get settingsSectionLanguage => 'DİL';

  @override
  String get languageSystemDefault => 'Sistem varsayılanı';

  @override
  String get languageSystemDefaultSubtitle => 'Cihazının dilini kullanır';

  @override
  String get commonCancel => 'İptal';

  @override
  String get mpOpponent => 'Rakip';

  @override
  String get mpTimeUpDraw => 'Süre doldu — tam berabere!';

  @override
  String get mpTimeUpYouWon => 'Süre doldu — senin puanın daha yüksekti.';

  @override
  String get mpTimeUpYouLost => 'Süre doldu — rakibinin puanı daha yüksekti.';

  @override
  String get mpMutualCrashDraw => 'İki yılan da çarptı — berabere!';

  @override
  String get mpMutualCrashYouWon =>
      'İki yılan da çarptı — puanın sana kazandırdı.';

  @override
  String get mpMutualCrashYouLost =>
      'İki yılan da çarptı — rakibin puanla kazandı.';

  @override
  String get mpMatchCancelled => 'Maç iptal edildi.';

  @override
  String get mpLastSnakeStanding =>
      'Rakibin çarptı. Ayakta kalan son yılan sensin!';

  @override
  String get mpDeathWall => 'Duvara çarptın.';

  @override
  String get mpDeathSelf => 'Kendine çarptın.';

  @override
  String get mpDeathOpponent => 'Rakibine çarptın.';

  @override
  String get mpDeathHeadOn => 'Kafa kafaya çarpışma!';

  @override
  String get mpDeathForfeit =>
      'Bağlantı çok uzun süre koptu — hükmen yenildin.';

  @override
  String get mpBetterLuck => 'Bir dahaki sefere!';

  @override
  String get mpRewardProcessing => 'Ödüller işleniyor…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count jeton',
      one: '+$count jeton',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Oyundan çıkılsın mı?';

  @override
  String get mpLeaveGameBody =>
      'Maç sunucuda devam ediyor — çıkarsan hükmen yenilirsin.';

  @override
  String get mpLeave => 'Çık';

  @override
  String get mpReconnecting => 'BAĞLANILIYOR…';

  @override
  String get mpReconnectingBody => 'Maç sunucuda hâlâ devam ediyor.';

  @override
  String get mpGetReady => 'HAZIRLAN';

  @override
  String get mpDroppingIntoArena => 'Arenaya iniyorsun…';

  @override
  String get mpWaitingPlayer => 'Bekleniyor…';

  @override
  String get mpOut => 'ELENDİ';

  @override
  String get mpLength => 'UZUNLUK';

  @override
  String get mpReconnectingInline => 'bağlanıyor…';

  @override
  String get puSpeedBoost => 'Hız Artışı';

  @override
  String get puInvincibility => 'Yenilmezlik';

  @override
  String get puScoreMultiplier => 'Puan Çarpanı';

  @override
  String get puSlowMotion => 'Ağır Çekim';

  @override
  String get homeNoAdReady =>
      'Henüz hazır reklam yok — birkaç saniye sonra tekrar dene.';

  @override
  String get homeFreeSpeedBoostTitle => 'Ücretsiz Hız Artışı';

  @override
  String get homeFreeSpeedBoostBody =>
      'Kısa bir reklam izle, ekipmanına ücretsiz bir Hız Artışı eklensin. Bir sonraki oyununun 5. saniyesinde devreye girer.';

  @override
  String get homeNotNow => 'Sonra';

  @override
  String get homeWatchAd => 'Reklam izle';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Ücretsiz Hız Artışı ekipmanına eklendi!';

  @override
  String get homeAdNotFinished =>
      'Reklam bitmedi — ödülü almak için sonuna kadar izle.';

  @override
  String get homeStartPlaying => 'OYNAMAYA BAŞLA';

  @override
  String get settingsSectionVisual => 'GÖRÜNÜM';

  @override
  String get settingsSectionNotifications => 'BİLDİRİMLER';

  @override
  String get settingsSectionUserProfile => 'KULLANICI PROFİLİ';

  @override
  String get settingsSectionHelp => 'YARDIM VE EĞİTİM';

  @override
  String get settingsSectionLegal => 'YASAL';

  @override
  String get settingsSectionPremium => 'PREMIUM ÖZELLİKLER';

  @override
  String get settingsSnapMovement => 'Kare Kare Hareket';

  @override
  String get settingsSnapMovementSubtitle =>
      'Orijinali gibi kare kare ilerle. Dönüşler bastığın anda gerçekleşir.';

  @override
  String get gameTurnLeft => 'Sola dön';

  @override
  String get gameTurnRight => 'Sağa dön';

  @override
  String get gameTurnControls => 'Dönüş düğmeleri';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Kaydırarak yön ver';

  @override
  String get wtControlOptionsTitle => 'Kaydırmak zor mu geldi?';

  @override
  String get wtControlOptionsMsg =>
      'Düğmeleri mi seversin? Oyunu duraklat; yön tuşlarını, iki büyük dönüş düğmesini ya da joystick\'i seç. Her dönüş bastığın anda gerçekleşsin istersen Kare Kare Hareket\'i aç. Hepsi Ayarlar → Kontroller\'de de var.';

  @override
  String get insTurnButtons => 'Dönüş Düğmeleri';

  @override
  String get insTurnButtonsDesc =>
      'Her köşede bir büyük düğme: sola dön, sağa dön. Asla geri dönmez';

  @override
  String get insJoystick => 'Çubuk';

  @override
  String get insJoystickDesc =>
      'Kontrol alanında bir yere dokun; yukarı, aşağı, sola veya sağa kaydır';

  @override
  String get insSnap => 'Kare Kare Hareket';

  @override
  String get insSnapDesc =>
      'Orijinali gibi kare kare ilerle, dönüşler bastığın anda gerçekleşsin';

  @override
  String get settingsOnScreenControls => 'Ekran Kontrolleri';

  @override
  String get settingsOnScreenControlsDesc =>
      'Yön tuşları, dönüş düğmeleri veya joystick — Düğme Düzeni\'nden seç';

  @override
  String get settingsDPadPosition => 'Yön Tuşlarının Yeri';

  @override
  String get settingsDesktopControls => 'Masaüstü/Web Kontrolleri';

  @override
  String get settingsArrowKeys => 'Ok Tuşları';

  @override
  String get settingsWasdKeys => 'WASD Tuşları';

  @override
  String get settingsSpacebar => 'Boşluk Tuşu';

  @override
  String get settingsMouseClick => 'Fare Tıklaması';

  @override
  String get settingsChangeDirection => 'Yön değiştir';

  @override
  String get settingsPauseResume => 'Duraklat/Devam et';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Dokunmatik Kontroller (varsa)';

  @override
  String get settingsTouchControls => 'Dokunmatik Kontrol';

  @override
  String get settingsSwipeGestures => 'Kaydırma Hareketleri';

  @override
  String get settingsTapScreen => 'Ekrana Dokun';

  @override
  String get settingsSwipeUp => 'Yukarı Kaydır ↑';

  @override
  String get settingsSwipeDown => 'Aşağı Kaydır ↓';

  @override
  String get settingsSwipeLeft => 'Sola Kaydır ←';

  @override
  String get settingsSwipeRight => 'Sağa Kaydır →';

  @override
  String get settingsMoveSnakeUp => 'Yılanı yukarı yönlendir';

  @override
  String get settingsMoveSnakeDown => 'Yılanı aşağı yönlendir';

  @override
  String get settingsMoveSnakeLeft => 'Yılanı sola yönlendir';

  @override
  String get settingsMoveSnakeRight => 'Yılanı sağa yönlendir';

  @override
  String get settingsGameModeLocked =>
      'Oyun modunu değiştirmek için bu oyunu bitir';

  @override
  String get settingsEasyNote =>
      'Kolay\'da jeton, XP ve başarımlar yine geçerli — yalnızca rekorlar ve liderlik tabloları kapalı.';

  @override
  String get settingsDifficultyLocked =>
      'Zorluğu değiştirmek için bu oyunu bitir.';

  @override
  String get settingsBoardSizeLocked =>
      'Tahta boyutunu değiştirmek için bu oyunu bitir';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Çarpma açıklaması ne kadar ekranda kalsın';

  @override
  String get settingsScreenShake => 'Ekran Titremesi';

  @override
  String get settingsScreenShakeSubtitle =>
      'Çarpmalarda ve oyun olaylarında ekranı salla';

  @override
  String get settingsBrowseThemes => 'TEMALARA GÖZ AT';

  @override
  String get settingsSnakeTrail => 'Yılan İz Efektleri';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Yılanın ardında parçacık izlerini aç';

  @override
  String get settingsSectionDisplay => 'EKRAN';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'en çok $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Ekranın okunuyor…';

  @override
  String get settingsDisplayCurrentCaption =>
      'Ekranının şu anki yenileme hızı.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Telefonun Snake Classic\'i $rate Hz\'de tutuyor. Daha yükseği için telefonunun ekran ayarlarından yenileme hızını Yüksek yap.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Pil tasarrufu açık; kapatana kadar ekranın standart hızda kalabilir.';

  @override
  String get settingsDisplayThermalNote =>
      'Cihazın ısınmış. Soğumak için bir süre daha düşük hızda çalışabilir, bu normaldir.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Bu ekran tek bir yenileme hızında çalışıyor, yani burada açılacak bir şey yok. Oyun bu cihazda zaten olabildiğince akıcı.';

  @override
  String get settingsDisplayFooter =>
      'Ses ve His bölümünden yüksek hızı açmadıkça Snake Classic 60 Hz\'de çalışır. Yüksek hızlar daha akıcı görünür ve daha çok pil harcar; cihazının güç tasarrufu her zaman önceliklidir.';

  @override
  String get settingsDisplaySupportedTitle => 'BU EKRAN';

  @override
  String get settingsNotifDailyReminder => 'Günlük Hatırlatma';

  @override
  String get settingsNotifTournament => 'Turnuva Bildirimleri';

  @override
  String get settingsNotifAchievement => 'Açılan Başarımlar';

  @override
  String get settingsNotifSocial => 'Arkadaş Bildirimleri';

  @override
  String get settingsNotifSpecialEvents => 'Özel Etkinlikler';

  @override
  String get settingsNotSet => 'Ayarlanmadı';

  @override
  String get settingsUsername => 'Kullanıcı adı';

  @override
  String get settingsGuestAccount => 'Misafir Hesabı';

  @override
  String get accountSwitchTitle => 'Mevcut bir hesaba giriş yapılsın mı?';

  @override
  String get accountSwitchBody =>
      'Bu hesap daha önce Snake Classic oynadıysa onun ilerlemesi geri yüklenir ve kalıcı olan o olur. Bu cihazdaki jetonlar, puanlar ve istatistikler aktarılmaz.\n\nBunun yerine bu cihazdaki ilerlemeyi korumak için daha önce oynamadığın bir hesap kullan.';

  @override
  String get accountSwitchConfirm => 'Yine de giriş yap';

  @override
  String get settingsAuthenticatedAccount => 'Doğrulanmış Hesap';

  @override
  String get accountNotBackedUpTitle => 'Yedeklenmedi';

  @override
  String get accountNotBackedUpBody =>
      'Bu ilerleme yalnızca bu kuruluma bağlı. Yeniden yüklediğinde veya yeni bir telefonda geri alabilmek için giriş yap.';

  @override
  String get settingsChangeUsername => 'KULLANICI ADINI DEĞİŞTİR';

  @override
  String get settingsGuestSignInHint =>
      'İlerlemeni korumak ve arkadaşlarınla oynamak için giriş yap';

  @override
  String get settingsUsernameVisibleHint =>
      'Kullanıcı adın arkadaşlarına ve liderlik tablolarında görünür';

  @override
  String get settingsReplayTutorial => 'EĞİTİMİ TEKRARLA';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Ana ekran turunu veya oyun eğitimini tekrar izle';

  @override
  String get settingsAboutCredits => 'HAKKINDA VE KÜNYE';

  @override
  String get settingsAboutCreditsSubtitle => 'Sürüm, künye ve bağlantılar';

  @override
  String get settingsRateApp => 'SNAKE CLASSIC\'İ PUANLA';

  @override
  String get settingsRateAppSubtitleIos =>
      'Oyunu sevdin mi? App Store\'da yorum bırak';

  @override
  String get settingsRateAppSubtitle =>
      'Oyunu sevdin mi? Bize bir yorum bırak!';

  @override
  String get settingsAdPrivacy => 'GİZLİLİK VE REKLAM TERCİHLERİ';

  @override
  String get settingsAdPrivacySubtitle =>
      'Kişiselleştirilmiş reklam iznini yönet';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Reklam gizliliği seçenekleri şu anda kullanılamıyor.';

  @override
  String get settingsReplayDialogTitle => 'Eğitimi Tekrarla';

  @override
  String get settingsReplayDialogBody =>
      'Hangi eğitimi tekrar izlemek istersin?';

  @override
  String get settingsHomeTour => 'Ana Ekran Turu';

  @override
  String get settingsGameTutorial => 'Oyun Eğitimi';

  @override
  String get settingsPrivacyPolicyTitle => 'Gizlilik Politikası';

  @override
  String get settingsPrivacyPolicyButton => 'GİZLİLİK POLİTİKASI';

  @override
  String get settingsTermsTitle => 'Kullanım Koşulları';

  @override
  String get settingsTermsButton => 'KULLANIM KOŞULLARI';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Ödeme, satın alma onaylandığında App Store hesabından tahsil edilir. Abonelik, mevcut dönemin bitiminden en az 24 saat önce iptal edilmediği sürece aynı fiyat ve süreyle otomatik olarak yenilenir. Satın aldıktan sonra hesap ayarlarından istediğin zaman yönetebilir veya iptal edebilirsin.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Ödeme, satın alma onaylandığında Google Play hesabından tahsil edilir. Abonelik, mevcut dönemin bitiminden en az 24 saat önce iptal edilmediği sürece aynı fiyat ve süreyle otomatik olarak yenilenir. Satın aldıktan sonra Google Play abonelik ayarlarından istediğin zaman yönetebilir veya iptal edebilirsin.';

  @override
  String get legalTermsEulaLink => 'Kullanım Koşulları (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Kullanıcı Adını Değiştir';

  @override
  String get settingsCurrentLabel => 'Şu anki:';

  @override
  String get settingsUsernameDialogBody =>
      'Oyunda seni temsil edecek benzersiz bir kullanıcı adı seç.';

  @override
  String get settingsEnterNewUsername => 'Yeni kullanıcı adını gir';

  @override
  String get settingsUsernameRules =>
      '• 3-20 karakter\n• Harfle başlamalı\n• Yalnızca harf, rakam ve alt çizgi';

  @override
  String get settingsUsernameUpdateFailed => 'Kullanıcı adı güncellenemedi';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Yeni kullanıcı adın: \"$name\"';
  }

  @override
  String get settingsUpdate => 'Güncelle';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Premium Durumu';

  @override
  String get settingsActiveSubscription => 'Aktif abonelik';

  @override
  String get settingsUnlockPremium => 'Premium özelliklerin kilidini aç';

  @override
  String settingsRenews(String date) {
    return 'Yenilenme: $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Pro\'ya yükselt';

  @override
  String get settingsRestorePurchases => 'Alımları Geri Yükle';

  @override
  String get settingsPurchaseHistory => 'Satın Alma Geçmişi';

  @override
  String get settingsSnakeCosmetics => 'Yılan Kozmetikleri';

  @override
  String get settingsBattlePass => 'Savaş Bileti';

  @override
  String settingsTier(int tier) {
    return 'Kademe $tier';
  }

  @override
  String get settingsRestoring => 'Alımlar geri yükleniyor...';

  @override
  String get settingsRestored => 'Satın alımların geri yüklendi!';

  @override
  String get settingsRestoreFailed =>
      'Satın alımlar geri yüklenemedi. Lütfen tekrar dene.';

  @override
  String get settingsNoPurchases => 'Satın alma bulunamadı';

  @override
  String get settingsUnknown => 'Bilinmiyor';

  @override
  String settingsStatusLine(String status) {
    return 'Durum: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Tarih: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Alım No. $number';
  }

  @override
  String get settingsDataParseError => 'Veri okuma hatası';

  @override
  String get settingsClose => 'Kapat';

  @override
  String get settingsHistoryLoadFailed => 'Satın alma geçmişi yüklenemedi';

  @override
  String get settingsUnknownDate => 'Bilinmeyen tarih';

  @override
  String get mpLobbyNoFriends =>
      'Henüz arkadaşın yok — Arkadaşlar ekranından ekle!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Arkadaş davet et · oda $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Davet gönderildi: $name';
  }

  @override
  String get mpLobbyInviteFailed => 'Davet gönderilemedi — tekrar dene';

  @override
  String get mpLobbyOffline =>
      'Çevrimdışısın. Çok oyunculu mod için internet gerekir.';

  @override
  String get mpLobbyGo => 'BAŞLA!';

  @override
  String get mpLobbyGetReady => 'Hazırlan!';

  @override
  String get mpLobbyRoomCodeCopied => 'Oda kodu kopyalandı!';

  @override
  String get mpLobbyFinding => 'ARANIYOR...';

  @override
  String get mpLobbySearching => 'OYUNCU ARANIYOR...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Oyuncu',
      one: '$count Oyuncu',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Sıradaki yerin: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'BAĞLANTI KOPTU';

  @override
  String get mpLobbyConnectionLostBody =>
      'Rakip ararken bağlantın koptu.\nWi-Fi\'ı veya mobil veriyi kontrol edip tekrar dene.';

  @override
  String get mpLobbyTimedOutTitle => 'HENÜZ MAÇ YOK';

  @override
  String get mpLobbyTimedOutBody =>
      'Bu arama gereğinden uzun sürdü.\nTekrar dene — maç bulmak genelde bir dakikadan az sürer.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Bağlantı koptu — yeniden bağlanması bekleniyor…';

  @override
  String get mpLobbyUnreachableTitle => 'EŞLEŞTİRMEYE ULAŞILAMIYOR';

  @override
  String get mpLobbyUnreachableBody =>
      'Sunucuya ulaşamadık.\nBağlantını kontrol edip tekrar dene.';

  @override
  String get mpLobbyGoBack => 'GERİ DÖN';

  @override
  String get mpLobbyTryAgain => 'TEKRAR DENE';

  @override
  String get mpLobbyJoinRoom => 'ODAYA KATIL';

  @override
  String get mpLobbyEnterRoomCode => 'Oda kodunu gir';

  @override
  String get mpLobbyWaitingForPlayer => 'Oyuncu bekleniyor...';

  @override
  String get mpLobbyStartGame => 'OYUNU BAŞLAT';

  @override
  String get mpLobbyWaitingForHost => 'Oda sahibinin başlatması bekleniyor...';

  @override
  String get mpLobbyReadyDone => 'HAZIR!';

  @override
  String get mpModeClassicDesc => 'Klasik yılan kapışması';

  @override
  String get mpModeSpeedDesc => 'Hız zamanla artar';

  @override
  String get mpModeSurvivalDesc => 'Ayakta kalan son yılan kazanır';

  @override
  String get mpModePowerUpDesc => 'Her yer güçlendirme!';

  @override
  String get mpStatusWaiting => 'Bekliyor';

  @override
  String get mpStatusReady => 'Hazır';

  @override
  String get mpStatusPlaying => 'Oyunda';

  @override
  String get mpStatusCrashed => 'Çarptı';

  @override
  String get mpStatusDisconnected => 'Koptu';

  @override
  String get goNoAdAvailable => 'Şu anda reklam yok, birazdan tekrar dene';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Jetonlar ikiye katlandı — +$count jeton!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 İzlediğin için +$count bonus jeton!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Günlük görevlerden $count jeton aldın!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'TURNUVA PUANI GÖNDERİLDİ!';

  @override
  String get goRibbonTournamentFailed =>
      'PUAN GÖNDERİLEMEDİ — BAĞLANTINI KONTROL ET';

  @override
  String get goRibbonTournamentSubmitting => 'TURNUVA PUANI GÖNDERİLİYOR…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Sonraki oyundan önce kısa reklam · +$count jeton';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Sonraki oyundan önce kısa bir reklam var';

  @override
  String get adBreakStarting => 'Reklam başlıyor…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Jeton';

  @override
  String get storeTabThemes => 'Tema';

  @override
  String get storeTabSkins => 'Kostüm';

  @override
  String get storeTabTrails => 'İzler';

  @override
  String get storeTabPowerUps => 'Güçlendirme';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '${multiplier}x BONUS';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Ücretsiz Pro\'n bitmeden abone ol';

  @override
  String get storeMonthly => 'Aylık';

  @override
  String get storeYearly => 'Yıllık';

  @override
  String get storePerMonth => '/ay';

  @override
  String get storePerYear => '/yıl';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days gün ücretsiz deneme';
  }

  @override
  String get storeStartFreeTrial => 'Ücretsiz denemeyi başlat';

  @override
  String storePlanDisplayName(Object title) {
    return '$title planı';
  }

  @override
  String get storeVerifyingEllipsis => 'Doğrulanıyor…';

  @override
  String get storeYoureOnFreePro => 'Ücretsiz Pro kullanıyorsun!';

  @override
  String get storeFreePro => 'Ücretsiz Pro';

  @override
  String get storeProMonthly => 'Aylık Pro';

  @override
  String get storeKeepPro => 'Pro\'da kal — Abone ol';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Yakında bitiyor';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return '$days gün $hours sa kaldı';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return '$hours sa $minutes dk kaldı';
  }

  @override
  String storeEndsInM(Object minutes) {
    return '$minutes dk kaldı';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Satın alma başlıyor: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Abonelik şu anda alınamıyor. Lütfen sonra tekrar dene.';

  @override
  String get storePurchaseFailed => 'Satın alma başarısız. Lütfen tekrar dene.';

  @override
  String get storePurchasePending =>
      'Ödeme bekleniyor. Mağaza onayladığında satın aldığın içerik açılacak.';

  @override
  String get storeBuyCoins => 'Yılan Jetonu Al';

  @override
  String get storeEarnFreeCoins => 'Ücretsiz Jeton Kazan';

  @override
  String get storeEarnPlay => 'Oyun Oyna';

  @override
  String get storeEarnPlayReward => 'Oyun başına 5 jeton';

  @override
  String get storeEarnDaily => 'Günlük Giriş';

  @override
  String get storeEarnDailyReward => 'Her gün 10-50 jeton';

  @override
  String get storeEarnAchievements => 'Başarımlar';

  @override
  String get storeEarnAchievementsReward => '25-100 jeton';

  @override
  String get storeEarnTournaments => 'Turnuvalar';

  @override
  String get storeEarnTournamentsReward => '100+ jeton';

  @override
  String get storePopularBadge => 'POPÜLER';

  @override
  String storeBuyItem(Object name) {
    return '$name al';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '$coins ($price) alınsın mı?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Al - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Satın alma başlıyor: $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Ürün şu anda alınamıyor. Lütfen sonra tekrar dene.';

  @override
  String get storeUnlockedWithPro => 'Pro ile açıldı';

  @override
  String get storeIncludedWithPro => 'Snake Classic Pro\'ya dahil';

  @override
  String get storeProBannerThemesOwned =>
      'Aboneliğin sayesinde buradaki tüm temalar senin.';

  @override
  String get storeProBannerThemesUpsell =>
      'Pro\'ya abone ol, buradaki tüm temalar açılsın — ayrıca satın alman gerekmez.';

  @override
  String get storeProBannerSkinsOwned =>
      'Aboneliğin sayesinde buradaki tüm kostümler senin.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Pro\'ya abone ol, buradaki tüm kostümler açılsın — ayrıca satın alman gerekmez.';

  @override
  String get storeProBannerTrailsOwned =>
      'Aboneliğin sayesinde buradaki tüm izler senin.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Pro\'ya abone ol, buradaki tüm izler açılsın — ayrıca satın alman gerekmez.';

  @override
  String get storePremiumThemes => 'Premium temalar';

  @override
  String get storeFreeThemes => 'Ücretsiz temalar';

  @override
  String get storeFreeThemesSubtitle =>
      'Her zaman açık — istediğin an geri dön.';

  @override
  String get storeAllThemesBundle => 'Tüm Temalar Paketi';

  @override
  String get storeAllThemesBundleSubtitle =>
      '6 premium temanın hepsi · %33 tasarruf';

  @override
  String get storeRemoveAdsTitle => 'Reklamları Kaldır';

  @override
  String get storeRemoveAdsSubtitle =>
      'Tek seferlik · banner ve tam ekran reklam yok. Bonus reklamlar isteğe bağlı kalır.';

  @override
  String get storeRemoveAdsOwned => 'REKLAMLAR KALKTI';

  @override
  String get storePillVerifying => 'KONTROL';

  @override
  String get storePillOwned => 'SENDE';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'ÜCRETSİZ';

  @override
  String get storePillActive => 'AKTİF';

  @override
  String get storePillApply => 'UYGULA';

  @override
  String get storeThemeDescClassic => 'Orijinal görünüm';

  @override
  String get storeThemeDescModern => 'Temiz ve sade';

  @override
  String get storeThemeDescNeon => 'Işıl ışıl neon geceler';

  @override
  String get storeThemeDescRetro => '80\'ler neon arcade';

  @override
  String get storeThemeDescSpace => 'Yıldızlarla dolu uzay';

  @override
  String get storeThemeDescOcean => 'Derin deniz mavileri';

  @override
  String get storeThemeDescCyberpunk => 'Elektrik mavisi ve pembe';

  @override
  String get storeThemeDescForest => 'Capcanlı zümrüt orman';

  @override
  String get storeThemeDescDesert => 'Kanyon ve kaktüs yeşili';

  @override
  String get storeThemeDescCrystal => 'Buz gibi kristal mavi';

  @override
  String get storeThemeDescMiamiNights =>
      'Gün batımı neonu ve palmiyeli geceler';

  @override
  String get promoMiamiTitle => 'YENİ TEMA';

  @override
  String promoMiamiBody(String date) {
    return 'Yılın en büyük oyun çıkışı bir gün batımını hak ediyor. Miami Nights geldi: neon ışıklar, palmiyeler ve pembe bir yılan. $date tarihine kadar herkese ücretsiz.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Emin misin? Şu an tamamen ücretsiz ve $date tarihine kadar senin. Sonra satışa çıkıyor.';
  }

  @override
  String get promoMiamiSureYes => 'Tamam, deneyeyim';

  @override
  String get promoMiamiSureNo => 'Hayır, sağ ol';

  @override
  String get promoMiamiTry => 'Ücretsiz dene';

  @override
  String promoSleightherBody(String date) {
    return 'Tahtada kar, çam ağaçları ve ışık zincirleri. Sleighther $date tarihine kadar herkese ücretsiz, sonra gidiyor.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Herkese ücretsiz · son gün $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return '$name: $price ile açılsın mı?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Satın alma doğrulanıyor: $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Tema şu anda alınamıyor. Sonra tekrar dene.';

  @override
  String get storeItemNotAvailable =>
      'Ürün şu anda alınamıyor. Sonra tekrar dene.';

  @override
  String storeEquippedToast(Object name) {
    return '$name takıldı';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return '$name $coins jetona kalıcı olarak açılsın mı?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name senin ve takılı!';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return '$coins jeton daha gerekiyor.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Son jetonların hâlâ eşitleniyor. Birazdan tekrar dene.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Fiyat az önce değişti. Yeni fiyata bakıp tekrar dene.';

  @override
  String get storeWeeklyPicks => 'Haftanın seçimleri';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Seçimler ve fiyatlar herkeste aynı. Yenileri: $date.';
  }

  @override
  String get storeWeeklySale => 'İNDİRİM';

  @override
  String get storeCoinLadder => 'Jetonla alınanlar';

  @override
  String coinGoalAffordable(String item) {
    return 'Şimdi alabilirsin: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$item: $coins¢ daha';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Jetonla satın almak için internet bağlantısı gerekir.';

  @override
  String get storePriceNoticeOfflineChip => 'ÇEVRİMDIŞI';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Çevrimdışısın. Satın almak için internet bağlantısı gerekir.';

  @override
  String get storeOfflineUsdNotice =>
      'Çevrimdışısın; fiyatlar ABD doları olarak gösteriliyor ve yerel fiyatından farklı olabilir. Satın almak için internet bağlantısı gerekir.';

  @override
  String get storeUsdPricesNotice =>
      'Mağaza fiyatları yüklenemedi; fiyatlar ABD doları olarak gösteriliyor ve yerel fiyatından farklı olabilir.';

  @override
  String get storePurchaseNeedsConnection =>
      'Mağazaya şu anda ulaşılamıyor. İnternet bağlantını kontrol edip tekrar dene.';

  @override
  String get storeCoinCosmeticBusy =>
      'Mağaza yoğun. Senden bir şey kesilmedi, lütfen tekrar dene.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Bu ürün şu anda jetonla alınamıyor.';

  @override
  String get dbItemSpeedBoost => 'Hız Artışı';

  @override
  String get dbItemXpBoost => '2× Sezon XP · 24 sa';

  @override
  String get dbItemThemeDay => 'Premium tema · 1 gün';

  @override
  String get storeTrialStart => '1 gün dene · 2 reklam';

  @override
  String get storeTrialOneLeft => '1 gün dene · 1 reklam kaldı';

  @override
  String get storeTrialHalfToast =>
      'Bir reklam daha izle, bir günlüğüne senin olsun.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name 24 saatliğine senin!';
  }

  @override
  String get storePreview => 'Önizle';

  @override
  String get storePreviewTitle => 'Önizleme';

  @override
  String get storePreviewInGame => 'Oyunda';

  @override
  String get storePreviewHome => 'Menü';

  @override
  String get storePreviewNote =>
      'Sadece bir bakış. Satın alana veya uygulayana kadar hiçbir şey değişmez.';

  @override
  String storeTrialAgainIn(int days) {
    return '$days gün sonra tekrar dene';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return '$hours sa daha senin · kalıcı olması için satın al';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · $hours sa kaldı';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Ücretsiz Hız Artışı envanterine eklendi!';

  @override
  String get storeWatchAdTitle => 'Reklam izle — ücretsiz Hız Artışı';

  @override
  String get storeWatchAdReady => 'Ekipmanına 1 Hız Artışı ekler';

  @override
  String get storeWatchAdNotReady => 'Şu anda reklam yok';

  @override
  String get puSpeedBoostDesc =>
      '9 saniye daha hızlı yılan ve 2× puan (turnuvalarda bonus puan yok).';

  @override
  String get puInvincibilityDesc =>
      '8 saniye duvarlardan ve kendi içinden geç.';

  @override
  String get puScoreMultiplierDesc => '13 saniye çift puan.';

  @override
  String get puSlowMotionDesc =>
      'Daha hassas oynaman için oyunu yavaşlatır (10 saniye).';

  @override
  String get puMagnet => 'Mıknatıs';

  @override
  String get puMagnetDesc => 'Yakındaki yemleri ağzına çeker (10 saniye).';

  @override
  String get puRewind => 'Geri Sarma';

  @override
  String get puRewindDesc =>
      'Çarpana kadar sende durur, sonra seni 2 saniye geri alır. Her turda bir kez.';

  @override
  String get storePowerUpsInfo =>
      'Jetonla al, sonra turdan önce Hazırlık ekranındaki EKİPMAN bölümünden birini seç — oyunun 5. saniyesinde devreye girer.';

  @override
  String get storePowerUps => 'Güçlendirme';

  @override
  String get storePowerUpBundles => 'Güçlendirme Paketleri';

  @override
  String get storeBundlesSubtitle => 'Birden fazla güçlendirmeyi indirimli aç.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Yetersiz jeton!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return '$cost jetona 1 $name alınsın mı?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Al - $cost jeton';
  }

  @override
  String get storePurchaseFailedRetry => 'Satın alma başarısız. Tekrar dene.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name ekipmanına eklendi!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count jeton';
  }

  @override
  String get storeBuyUpper => 'AL';

  @override
  String get storeNeedCoins => 'JETON YETMİYOR';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name açıldı!';
  }

  @override
  String get modeClassic => 'Klasik';

  @override
  String get modeZen => 'Zen Modu';

  @override
  String get modeSpeedChallenge => 'Hız Mücadelesi';

  @override
  String get modeMultiFood => 'Çoklu Yem';

  @override
  String get modeSurvival => 'Hayatta Kalma';

  @override
  String get modeTimeAttack => 'Zamana Karşı';

  @override
  String get modePowerUpMadness => 'Güçlendirme Çılgınlığı';

  @override
  String get modePerfectGame => 'Kusursuz Oyun';

  @override
  String get modeClassicDesc => 'Duvarlı klasik yılan oyunu';

  @override
  String get modeZenDesc => 'Duvar yok - yılan ekranın kenarlarından geçer';

  @override
  String get modeSpeedChallengeDesc =>
      'Hız çabucak artar, tam bir meydan okuma';

  @override
  String get modeMultiFoodDesc => 'Aynı anda birden fazla yem çıkar';

  @override
  String get modeSurvivalDesc => 'Sınırlı canla olabildiğince uzun dayan';

  @override
  String get modeTimeAttackDesc => 'Sınırlı sürede en yüksek puanı topla';

  @override
  String get modePowerUpMadnessDesc =>
      'Güçlendirmeler çok daha sık çıkar — kaosun tadını çıkar';

  @override
  String get modePerfectGameDesc =>
      'Kendi izini asla kesme. Geçtiğin bir kareye tek adım, turu bitirir.';

  @override
  String get diffEasy => 'Kolay';

  @override
  String get diffNormal => 'Normal';

  @override
  String get diffHard => 'Zor';

  @override
  String get diffEasyDesc =>
      'Başlangıç için daha yavaş bir yılan. Puanlar liderlik tablolarına girmez.';

  @override
  String get diffNormalDesc => 'Orijinal Snake Classic temposu.';

  @override
  String get diffHardDesc => 'Hızlı başlar, gittikçe hızlanır.';

  @override
  String get themeClassic => 'Klasik';

  @override
  String get themeModern => 'Modern';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Uzay';

  @override
  String get themeOcean => 'Deniz';

  @override
  String get themeCyberpunk => 'Siberpunk';

  @override
  String get themeForest => 'Orman';

  @override
  String get themeDesert => 'Çöl';

  @override
  String get themeCrystal => 'Kristal';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Sınırlı süreli kış teması: yağan kar ve ışık zincirleri';

  @override
  String get sleightherNotifTitle => 'Sleighther geldi ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Ücretsiz bir kış teması, son gün $date. Denemek için dokun.';
  }

  @override
  String get dpadLeft => 'Sol';

  @override
  String get dpadCenter => 'Orta';

  @override
  String get dpadRight => 'Sağ';

  @override
  String get mpModeClassicBattle => 'Klasik Kapışma';

  @override
  String get mpModeSpeedRun => 'Hız Koşusu';

  @override
  String get mpModeSurvivalMode => 'Hayatta Kalma Modu';

  @override
  String get mpModePowerUpMadnessName => 'Güçlendirme Çılgınlığı';

  @override
  String get commonClose => 'Kapat';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get pfSigningOut => 'Çıkış yapılıyor...';

  @override
  String get pfStatistics => 'İstatistik';

  @override
  String get pfReplays => 'Tekrarlar';

  @override
  String get pfLoadingStats => 'Yükleniyor...';

  @override
  String get pfPowerUps => 'Güçlendirme';

  @override
  String get pfUpgradeTitle => 'Google Hesabına Yükselt';

  @override
  String get pfUpgradeSubtitle =>
      'İlerlemeni kaydet ve cihazların arasında eşitle';

  @override
  String get pfBenefitSync => 'İlerlemeni Eşitle';

  @override
  String get pfBenefitSyncSub => 'tüm cihazlarında';

  @override
  String get pfBenefitLeaderboards => 'Küresel Sıralama';

  @override
  String get pfBenefitLeaderboardsSub => 'tüm dünyayla yarış';

  @override
  String get pfBenefitSocial => 'Arkadaşlar';

  @override
  String get pfBenefitSocialSub => 'diğer oyuncularla buluş';

  @override
  String get pfSignInGoogle => 'Google ile giriş yap';

  @override
  String get pfSignInApple => 'Apple ile giriş yap';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tekrar kayıtlı',
      one: '$count tekrar kayıtlı',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Hesap Yönetimi';

  @override
  String get pfSignOut => 'Çıkış Yap';

  @override
  String get pfDeleteAccount => 'Hesabı Sil';

  @override
  String get pfDangerZone => 'TEHLİKELİ BÖLGE';

  @override
  String get pfDangerZoneNote =>
      'Hesabını ve ilerlemeni kalıcı olarak siler. Bu işlem geri alınamaz.';

  @override
  String get pfAppleUpgradeSuccess => 'Apple hesabına yükseltildi! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Bu Apple hesabı zaten kayıtlı. Çıkış yap, sonra Apple ile giriş yap.';

  @override
  String get pfUpgradeFailed => 'Hesap yükseltilemedi. Lütfen tekrar dene.';

  @override
  String get pfUpgradeError => 'Hesap yükseltilirken bir hata oluştu.';

  @override
  String get pfGoogleUpgradeSuccess => 'Google hesabına yükseltildi! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Hesap silinsin mi?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Bu işlem hesabını ve ona bağlı her şeyi kalıcı olarak siler:\n\n• Rekorlar ve istatistikler\n• Jetonlar ve satın alınan ürünler\n• Temalar, kostümler, izler ve güçlendirmeler\n• Savaş Bileti ve görev ilerlemesi\n• Liderlik tablosu kayıtları ve arkadaşlar\n\nBu işlem geri alınamaz. Aktif abonelikler $storeName ayarlarından ayrıca iptal edilmelidir.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'cihazındaki uygulama mağazası';

  @override
  String get pfAccountDeleted => 'Hesabın kalıcı olarak silindi.';

  @override
  String get pfDeleteFailed =>
      'Hesabın silinemedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get pfDeleteForever => 'Kalıcı Olarak Sil';

  @override
  String get pfSignOutBody =>
      'Çıkış yapmak istediğinden emin misin?\n\nGoogle ile giriş yaptıysan ilerlemen kaydedilir.';

  @override
  String get pfSignedOut => 'Çıkış yapıldı 👋';

  @override
  String get stLoading => 'İstatistikler Yükleniyor...';

  @override
  String get stPerformanceOverview => 'Performans Özeti';

  @override
  String get stTotalGames => 'Toplam Oyun';

  @override
  String get stWinStreak => 'Galibiyet Serisi';

  @override
  String get stGameActivity => 'Oyun Etkinliği';

  @override
  String get stLongestGame => 'En Uzun Oyun';

  @override
  String get stHighestLevel => 'En Yüksek Seviye';

  @override
  String get stPerfectGames => 'Kusursuz Oyunlar';

  @override
  String get stFoodPowerUps => 'Yem ve Güçlendirmeler';

  @override
  String get stPowerUpsUsed => 'Güçlendirme Kullanımı';

  @override
  String get stFavoriteFood => 'Favori Yem';

  @override
  String get stFavoritePowerUp => 'Favori Güçlendirme';

  @override
  String get stPerformanceTrends => 'Performans Eğilimleri';

  @override
  String get stOverallTrend => 'Genel Eğilim';

  @override
  String get stRecentAverage => 'Son Ortalama';

  @override
  String get stBestRecent => 'Son Oyunların En İyisi';

  @override
  String get stConsistency => 'İstikrar';

  @override
  String get stPlayPatterns => 'Oyun Alışkanlığın (Son 7 Gün)';

  @override
  String get stWeeklyTime => 'Haftalık Süre';

  @override
  String get stMostActiveDay => 'En Aktif Gün';

  @override
  String get stDailyActivity => 'Günlük Etkinlik';

  @override
  String get stAchievementProgress => 'Başarım İlerlemesi';

  @override
  String get stResetStatistics => 'İSTATİSTİKLERİ SIFIRLA';

  @override
  String get stResetTitle => 'İstatistikler sıfırlansın mı?';

  @override
  String get stResetBody =>
      'Tüm oyun istatistiklerin kalıcı olarak silinir. Bu işlem geri alınamaz.';

  @override
  String get stReset => 'Sıfırla';

  @override
  String get stNA => 'Yok';

  @override
  String get stExcellent => 'Harika';

  @override
  String get stGood => 'İyi';

  @override
  String get stFair => 'Orta';

  @override
  String get stPoor => 'Zayıf';

  @override
  String get stNone => 'Yok';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Oyun',
      one: '$count Oyun',
    );
    return 'İlerleme (Son $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent tamam';
  }

  @override
  String get stInsights => 'Performans Yorumu';

  @override
  String get stInsightPlayMore =>
      'Performans yorumu görmek için biraz daha oyna!';

  @override
  String get stInsightImproving =>
      'Harika gidiyorsun! Performansın yükselişte.';

  @override
  String get stInsightAboveAverage =>
      'Son oyunların ortalamanın epey üzerinde.';

  @override
  String get stInsightDeclined =>
      'Performansın son zamanlarda düştü. Biraz daha pratik iyi gelir.';

  @override
  String get stInsightPractice =>
      'Çarpışmalardan kaçınmaya ve hamlelerini önceden planlamaya odaklan.';

  @override
  String get stInsightStable =>
      'Performansın istikrarlı. Kendini biraz daha zorla!';

  @override
  String get stInsightPotential =>
      'Yüksek puan potansiyelin var - istikrar üzerinde çalış.';

  @override
  String get stInsightSolid =>
      'Son oyunlarında sağlam bir performans sürdürüyorsun.';

  @override
  String get frTitle => 'Arkadaş';

  @override
  String get frBlockedUsers => 'Engellenenler';

  @override
  String get frSearchHint => 'İsim veya e-posta ile ara...';

  @override
  String get frSearching => 'Aranıyor...';

  @override
  String get frSearchTitle => 'Arkadaş Ara';

  @override
  String get frSearchSubtitle => 'Arkadaş bulmak için isim veya e-posta gir';

  @override
  String get frNoUsersFound => 'Kullanıcı Bulunamadı';

  @override
  String get frNoUsersFoundSub => 'Başka bir isim veya e-posta ile dene';

  @override
  String get frRequests => 'İstekler';

  @override
  String get frSearch => 'Ara';

  @override
  String get frNoCacheYet => 'Henüz kayıtlı veri yok';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Güncel: $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · yenilenemedi, tekrar için dokun';
  }

  @override
  String get frJustNow => 'az önce';

  @override
  String frSecondsAgo(Object count) {
    return '$count sn önce';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count dk önce';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count sa önce';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count g önce';
  }

  @override
  String get frLoadingFriends => 'Yükleniyor...';

  @override
  String get frNoFriendsYet => 'Henüz Arkadaş Yok';

  @override
  String get frNoFriendsSub => 'Kullanıcı ara ve arkadaş olarak ekle!';

  @override
  String get frNoRequests => 'Arkadaşlık İsteği Yok';

  @override
  String get frNoRequestsSub => 'Arkadaşlık istekleri burada görünür';

  @override
  String get frChallengeMenu => 'Maça Davet Et';

  @override
  String get frViewProfile => 'Profili Gör';

  @override
  String get frRemoveFriend => 'Arkadaşı Çıkar';

  @override
  String get frBlockUser => 'Kullanıcıyı Engelle';

  @override
  String frReceivedHeader(Object count) {
    return 'Gelen ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Gönderilen ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oyun',
      one: '$count oyun',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Tarih: $date';
  }

  @override
  String get frPending => 'Bekliyor';

  @override
  String get frCancelRequest => 'İsteği iptal et';

  @override
  String get frReject => 'Reddet';

  @override
  String get frAccept => 'Kabul et';

  @override
  String get frAlreadyFriends => '✓ Arkadaş';

  @override
  String get frAddFriend => 'Ekle';

  @override
  String get frSendRequestFailed =>
      'Arkadaşlık isteği gönderilemedi — bağlantını kontrol edip tekrar dene';

  @override
  String get frAcceptFailed =>
      'İstek kabul edilemedi — bağlantını kontrol edip tekrar dene';

  @override
  String get frRejectFailed =>
      'İstek reddedilemedi — bağlantını kontrol edip tekrar dene';

  @override
  String get frCancelFailed =>
      'İstek iptal edilemedi — bağlantını kontrol edip tekrar dene';

  @override
  String get frBlockFailed =>
      'Kullanıcı engellenemedi — bağlantını kontrol edip tekrar dene';

  @override
  String get frSignInSocial =>
      'Arkadaş eklemek ve sosyal özellikleri kullanmak için giriş yap';

  @override
  String get frRequestSent => 'Arkadaşlık isteği gönderildi!';

  @override
  String get frRequestAccepted => 'Arkadaşlık isteği kabul edildi!';

  @override
  String get frRequestRejected => 'Arkadaşlık isteği reddedildi';

  @override
  String get frRequestCancelled => 'Arkadaşlık isteği iptal edildi';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Maç daveti gitti: $name';
  }

  @override
  String get frChallengeFailed => 'Maç daveti gönderilemedi — tekrar dene';

  @override
  String frBlocked(Object name) {
    return '$name engellendi';
  }

  @override
  String frUnblocked(Object name) {
    return 'Engel kalktı: $name';
  }

  @override
  String get frUnblockFailed => 'Engel kaldırılamadı — tekrar dene';

  @override
  String frRemoved(Object name) {
    return '$name arkadaşlarından çıkarıldı';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Engelle: $name?';
  }

  @override
  String get frBlockBody =>
      'Arkadaşlarından çıkarılır ve sana arkadaşlık isteği ya da maç daveti gönderemez. Bundan haberi olmaz.';

  @override
  String get frBlock => 'Engelle';

  @override
  String get frNoBlocked => 'Kimseyi engellemedin.';

  @override
  String get frUnblock => 'Engeli kaldır';

  @override
  String frHighScoreLine(Object score) {
    return 'Rekor: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Toplam Oyun: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Seviye: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Durum: \"$status\"';
  }

  @override
  String frRemoveBody(Object name) {
    return '$name arkadaş listenden çıkarılsın mı?';
  }

  @override
  String get frRemove => 'Çıkar';

  @override
  String get frLeaderboardSubtitle => 'Arkadaşlarınla yarış';

  @override
  String get frLoadingLeaderboard => 'Sıralama yükleniyor...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Arkadaş ekle, aranızdaki özel sıralamayı gör!';

  @override
  String get frAddFriends => 'Arkadaş Ekle';

  @override
  String get tnTitle => 'Turnuvalar';

  @override
  String get tnActive => 'Aktif';

  @override
  String get tnHistory => 'Geçmiş';

  @override
  String get tnMyStats => 'İstatistiklerim';

  @override
  String get tnLoading => 'Turnuvalar yükleniyor...';

  @override
  String get tnNoActive => 'Aktif Turnuva Yok';

  @override
  String get tnNoActiveSub => 'Yeni turnuvalar için sonra tekrar bak!';

  @override
  String get tnNoHistory => 'Turnuva Geçmişi Yok';

  @override
  String get tnNoHistorySub => 'Geçmişini görmek için turnuvalara katıl!';

  @override
  String get tnNoStats => 'Turnuva İstatistiği Yok';

  @override
  String get tnNoStatsSub => 'İlerlemeni takip etmek için turnuvalara katıl!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max oyuncu';
  }

  @override
  String get tnJoined => 'Katıldın';

  @override
  String tnBestScoreChip(Object score) {
    return 'En iyi: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return '$rank. sıra - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ödül seni bekliyor',
      one: '$count ödül seni bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Ayrıntıları Gör →';

  @override
  String get tnOverviewCard => 'Turnuva Özeti';

  @override
  String get tnWins => 'Galibiyet';

  @override
  String get tnTopThree => 'İlk 3 Derecesi';

  @override
  String get tnBestScore => 'En İyi Puan';

  @override
  String get tnDetailedStats => 'Ayrıntılı İstatistikler';

  @override
  String get tnTotalAttempts => 'Toplam Deneme';

  @override
  String get tnWinRate => 'Galibiyet Oranı';

  @override
  String tnPercentValue(Object value) {
    return '%$value';
  }

  @override
  String get tnAvgPerformance => 'Ortalama Performans';

  @override
  String tnTopPercent(Object percent) {
    return 'İlk %$percent';
  }

  @override
  String get tnNotFound => 'Turnuva bulunamadı';

  @override
  String get tnLoadFailed => 'Turnuva yüklenemedi';

  @override
  String get tnLoadingTournament => 'Turnuva yükleniyor...';

  @override
  String get tnGoBack => 'Geri Dön';

  @override
  String get tnParticipating => 'Turnuvadasın!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'En İyi Puan: $score • Deneme: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return '$rank. sıra';
  }

  @override
  String get tnOverview => 'Özet';

  @override
  String get tnLeaderboard => 'Sıralama';

  @override
  String get tnRules => 'Kural';

  @override
  String get tnLeaderboardFailed => 'Sıralama yüklenemedi';

  @override
  String get tnCheckConnection => 'Bağlantını kontrol edip tekrar dene.';

  @override
  String get tnNoParticipants => 'Henüz katılımcı yok';

  @override
  String get tnBeFirst => 'İlk katılan sen ol!';

  @override
  String get tnDescription => 'Açıklama';

  @override
  String get tnRewards => 'Ödüller';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deneme',
      one: '$count deneme',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Turnuva Kuralları';

  @override
  String get tnScoringSystem => 'Puanlama Sistemi';

  @override
  String get tnScoringBody =>
      'Turnuva boyunca aldığın en yüksek puan son sıralamada geçerli olur. Puanını yükseltmek için birden fazla kez oynayabilirsin.';

  @override
  String get tnJoining => 'KATILIYOR…';

  @override
  String get tnJoin => 'TURNUVAYA KATIL';

  @override
  String get tnPlayNow => 'ŞİMDİ OYNA';

  @override
  String get tnProUnlimited => 'Pro · Sınırsız giriş';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Kalan giriş: $count';
  }

  @override
  String get tnNoEntries => 'Giriş hakkın yok — almak için KATIL\'a dokun';

  @override
  String tnStarts(Object time) {
    return 'Başlar: $time';
  }

  @override
  String get tnRule1 => 'Puanların sayılması için turnuva süresi içinde oyna';

  @override
  String get tnRule2 =>
      'Birden fazla kez oynayabilirsin - yalnızca en yüksek puanın sayılır';

  @override
  String get tnRule3 => 'Katılmak için giriş yapmış olmalısın';

  @override
  String get tnRule4 => 'Son sıralama turnuva bitince belli olur';

  @override
  String get tnRuleSpeed => 'Oyun hızı her 10 puanda hızla artar';

  @override
  String get tnRuleSurvival =>
      'Puan yediğin yeme değil, hayatta kaldığın süreye göre verilir';

  @override
  String get tnRuleNoWalls =>
      'Yılan duvara çarpmaz, ekranın kenarlarından geçer';

  @override
  String get tnRulePowerUps => 'Her 5 saniyede bir güçlendirme çıkar';

  @override
  String get tnRulePerfect => 'Herhangi bir çarpışma oyunu hemen bitirir';

  @override
  String get tnRuleClassic => 'Standart yılan kuralları geçerlidir';

  @override
  String get tnJoinSuccess => 'Turnuvaya katıldın!';

  @override
  String get tnJoinFailed => 'Turnuvaya katılınamadı';

  @override
  String get tnJoinError => 'Turnuvaya katılırken hata oluştu';

  @override
  String get tnTierBronze => 'Bronz';

  @override
  String get tnTierSilver => 'Gümüş';

  @override
  String get tnTierGold => 'Altın';

  @override
  String get tnEntryRequired => 'Giriş Hakkı Gerekli';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Bu turnuvaya katılmak için $tier turnuva girişi gerekir.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return '$tier giriş hakkın: $count';
  }

  @override
  String get tnProUnlimitedNote => 'Pro aboneleri turnuvalara sınırsız girer.';

  @override
  String get tnFreeBronzeAdded => '🎉 Ücretsiz Bronz turnuva girişi eklendi!';

  @override
  String get tnFreeEntryAd => 'Ücretsiz giriş (reklam)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return '$tier Giriş Al - $price';
  }

  @override
  String get acLocked => 'Kilitli';

  @override
  String acPercentComplete(Object percent) {
    return '$percent tamam';
  }

  @override
  String get acEmpty => 'Burada başarım yok';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Son';

  @override
  String get rpBest => 'En İyi';

  @override
  String get rpCrashes => 'Çarpmalar';

  @override
  String get rpLoading => 'Tekrarlar yükleniyor...';

  @override
  String get rpNoRecent => 'Yakın tarihli tekrar yok';

  @override
  String get rpNoBest => 'Yüksek puanlı tekrar yok';

  @override
  String get rpNoCrashes => 'Çarpma tekrarı yok';

  @override
  String get rpEmptySub => 'Tekrar oluşturmak için birkaç oyun oyna!';

  @override
  String get rpScore => 'Puan';

  @override
  String get rpDuration => 'Süre';

  @override
  String get rpFood => 'Yem';

  @override
  String get rpFrames => 'Kare';

  @override
  String get rpMaxLength => 'En Uzun Boy';

  @override
  String get rpWatch => 'İzle';

  @override
  String get rpYesterday => 'Dün';

  @override
  String get rpDeleteTitle => 'Tekrarı Sil';

  @override
  String rpDeleteBody(Object date) {
    return '$date tarihli tekrar silinsin mi?';
  }

  @override
  String get rpDelete => 'Sil';

  @override
  String get rpDeleted => 'Tekrar silindi';

  @override
  String get rpDeleteFailed => 'Tekrar silinemedi';

  @override
  String get lbWeeklySub =>
      'Bu haftaki en iyi tek oyun puanına göre (pazar günü sıfırlanır)';

  @override
  String get lbLoadingGlobal => 'Küresel sıralama yükleniyor...';

  @override
  String get lbLoadingWeekly => 'Haftalık sıralama yükleniyor...';

  @override
  String get lbNoScores => 'Henüz puan yok';

  @override
  String get lbNoWeekly => 'Bu hafta henüz puan yok';

  @override
  String get lbPlayThisWeek => 'Burada yer almak için bu hafta oyna!';

  @override
  String get lbAnonymous => 'Anonim';

  @override
  String get lbPts => 'puan';

  @override
  String bpClaimedToast(Object name) {
    return '$name alındı!';
  }

  @override
  String get bpLoading => 'Savaş Bileti yükleniyor...';

  @override
  String get bpXpEarned => '+50 Savaş Bileti XP kazandın!';

  @override
  String bpHoursLeft(Object hours) {
    return '$hours sa kaldı';
  }

  @override
  String get bpSeasonCompleteUpper => 'SEZON TAMAMLANDI';

  @override
  String get bpSeasonCosmicSerpent => 'Kozmik Yılan Sezonu';

  @override
  String get bpUnlockedEverything => 'Bu sezonun tüm kademelerini açtın.';

  @override
  String bpTierN(Object tier) {
    return 'Kademe $tier';
  }

  @override
  String get bpUnlockWithPro => 'PRO İLE AÇ';

  @override
  String get bpAvailableNow => 'ŞİMDİ ALABİLİRSİN';

  @override
  String bpTierAbbrev(Object tier) {
    return 'K$tier';
  }

  @override
  String get bpClaim => 'AL';

  @override
  String get bpPremiumWaiting => 'Premium ödüller bekliyor';

  @override
  String get bpSubscribeToClaim => 'Almak için Pro\'ya abone ol.';

  @override
  String get bpHideTiers => 'Kademeleri gizle';

  @override
  String bpViewAllTiers(Object count) {
    return '$count kademenin hepsini gör';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'KADEME $tier';
  }

  @override
  String get bpUnlocked => 'Açıldı';

  @override
  String bpReachTier(Object tier) {
    return 'Açmak için kademe $tier gerekir';
  }

  @override
  String get bpBetweenSeasons => 'Sezon Arası';

  @override
  String get bpNoSeasonBody =>
      'Şu anda aktif bir Savaş Bileti yok — sonraki sezon kendiliğinden başlayacak. Yakında tekrar bak.';

  @override
  String get bpCheckNewSeason => 'Yeni sezona bak';

  @override
  String get pbActiveSub => 'Tüm premium özelliklere erişimin var';

  @override
  String get pbYourPlan => 'Planın';

  @override
  String get pbPlanMonthly => 'Aylık';

  @override
  String get pbPlanYearly => 'Yıllık';

  @override
  String pbRenewsOn(Object date) {
    return 'Yenilenme: $date';
  }

  @override
  String get pbSwitchToYearly => 'Yıllığa geç';

  @override
  String get pbSwitchToMonthly => 'Aylığa geç';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Bugün başlar. Bu ayın kalanı mahsup edilir ve bir yıl, 12 aydan daha ucuza gelir.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Ödediğin yıl bitince başlar. Bugün ücret alınmaz.';

  @override
  String get pbManageSubscription => 'Aboneliği yönet';

  @override
  String get pbManageBlurb => 'Mağazadan iptal et veya ödemeyi güncelle';

  @override
  String get pbSwitchedToYearly => 'Yıllık plana geçildi';

  @override
  String get pbSwitchedToMonthly => 'Aylık plan bu dönem bitince başlar';

  @override
  String get pbAllUnlocked => 'Aşağıdaki her şey senin';

  @override
  String get pbFeatLucky => 'Şanslı Avcı — Daha Çok Özel Yem';

  @override
  String get pbFeatLuckyDesc =>
      'Her oyunda 50 puanlık nadir özel yemin çıkma şansı +%50';

  @override
  String get pbFeatPowerUps => 'Oyunda Daha Çok Güçlendirme';

  @override
  String get pbFeatPowerUpsDesc =>
      'Oyun sırasında tahtada güçlendirme çıkma oranı +%30';

  @override
  String get pbFeatTournament => 'Turnuvalar';

  @override
  String get pbFeatTournamentDesc =>
      'Pro olduğun sürece her turnuvaya ücretsiz gir; ayrıca her fatura döneminde bir Bronz, bir Gümüş ve bir Altın giriş kalıcı olarak senin';

  @override
  String get pbNotAvailable => 'Premium abonelik şu anda alınamıyor';

  @override
  String get eaTitleSignIn => 'E-posta ile Giriş';

  @override
  String get eaExplainer =>
      'Hesabına e-posta ve şifre ekle; böylece ürün satın alabilir, yeniden yüklediğinde geri getirebilir ve her cihazdan giriş yapabilirsin.';

  @override
  String get eaLinkExisting => 'Mevcut Hesabı Bağla';

  @override
  String get eaSignIn => 'Giriş Yap';

  @override
  String get eaCreateAccount => 'Hesap Oluştur';

  @override
  String get eaForgotPassword => 'Şifreni mi unuttun?';

  @override
  String get eaLinkToExisting => 'Mevcut Hesaba Bağla';

  @override
  String get eaMinChars => 'En az 8 karakter';

  @override
  String eaMinCharsN(Object count) {
    return 'En az $count karakter';
  }

  @override
  String get eaCreateAndLink => 'Hesap Oluştur ve Bağla';

  @override
  String get eaEmail => 'E-posta';

  @override
  String get eaEmailRequired => 'E-posta gerekli';

  @override
  String get eaEmailInvalid => 'Geçerli bir e-posta gir';

  @override
  String get eaPassword => 'Şifre';

  @override
  String get eaPasswordRequired => 'Şifre gerekli';

  @override
  String get eaForgotFirst =>
      'Önce yukarıya e-postanı gir, sonra Şifreni mi unuttun? yazısına dokun.';

  @override
  String eaResetSent(Object email) {
    return 'Şifre sıfırlama e-postası gönderildi: $email';
  }

  @override
  String get eaErrInvalidEmail => 'Bu e-posta adresi geçerli değil.';

  @override
  String get eaErrDisabled => 'Bu hesap devre dışı bırakılmış.';

  @override
  String get eaErrNoAccount => 'Bu e-postaya ait bir hesap bulunamadı.';

  @override
  String get eaErrWrongCreds => 'E-posta veya şifre yanlış.';

  @override
  String get eaErrEmailInUse =>
      'Bu e-postayla zaten bir hesap var. Bunun yerine giriş yapmayı dene.';

  @override
  String get eaErrWeakPassword => 'Şifre çok zayıf. En az 8 karakter kullan.';

  @override
  String get eaErrNotEnabled =>
      'E-posta/şifre ile giriş açık değil. Destek ekibine ulaş.';

  @override
  String get eaErrTooMany =>
      'Çok fazla deneme yapıldı. Birkaç dakika bekleyip tekrar dene.';

  @override
  String get eaErrNetwork => 'Ağ hatası. Bağlantını kontrol et.';

  @override
  String get eaErrAlreadyLinked => 'Bu hesap zaten e-posta/şifreye bağlı.';

  @override
  String get eaErrRecentLogin =>
      'Güvenlik için bağlamadan önce lütfen tekrar giriş yap.';

  @override
  String get eaErrGeneric => 'Bir şeyler ters gitti. Lütfen tekrar dene.';

  @override
  String get faChooseHow => 'Nasıl oynamak istediğini seç:';

  @override
  String get faSigningIn => 'Giriş yapılıyor...';

  @override
  String get faSignInEmail => 'E-posta ile giriş yap';

  @override
  String get faContinueGuest => 'Misafir olarak devam et';

  @override
  String get faReviewNote =>
      'Devam etmeden önce lütfen Gizlilik Politikamızı ve Kullanım Koşullarımızı incele';

  @override
  String get faAgreeCheckbox =>
      'Gizlilik Politikası\'nı ve Kullanım Koşulları\'nı okudum, kabul ediyorum';

  @override
  String get faContinueToSignIn => 'Girişe devam et';

  @override
  String get faAppleFailed => 'Apple ile giriş yapılamadı. Lütfen tekrar dene.';

  @override
  String get faGoogleFailed =>
      'Google ile giriş yapılamadı. Lütfen tekrar dene.';

  @override
  String get faUnexpected => 'Beklenmeyen bir hata oluştu. Lütfen tekrar dene.';

  @override
  String get faGuestFailed =>
      'Misafir olarak devam edilemedi. Lütfen tekrar dene.';

  @override
  String get ldInitializing => 'Snake Classic başlatılıyor...';

  @override
  String get ldStepCore => 'Temel sistemler başlatılıyor...';

  @override
  String get ldStepProfile => 'Oyuncu profilin oluşturuluyor...';

  @override
  String get ldStepPrefs => 'Tercihlerin yükleniyor...';

  @override
  String get ldStepCloud => 'Bulutla eşitleniyor...';

  @override
  String get ldStepGameData => 'Oyun verileri yükleniyor...';

  @override
  String get ldStepAudio => 'Ses sistemi ayarlanıyor...';

  @override
  String get ldStepAds => 'Ödüller ısınıyor...';

  @override
  String get ldStepSetup => 'Kurulum durumu kontrol ediliyor...';

  @override
  String get ldWelcome => 'Hoş geldin!';

  @override
  String get ldReady => 'Oynamaya hazır!';

  @override
  String ldInitFailed(Object error) {
    return 'Başlatma başarısız: $error';
  }

  @override
  String get ldRetrying => 'Yeniden başlatılıyor...';

  @override
  String get ldInitFailedUpper => 'BAŞLATMA BAŞARISIZ';

  @override
  String get ldRetryUpper => 'TEKRAR DENE';

  @override
  String get pgPreparing => 'ARENA HAZIRLANIYOR';

  @override
  String get pgTournamentMode => 'TURNUVA MODU';

  @override
  String get pgDPadControls => 'Yön Tuşları';

  @override
  String get pgSwipeControls => 'Kaydırma Kontrolleri';

  @override
  String get pgLevel => 'SEVİYE';

  @override
  String get pgBest => 'EN İYİ';

  @override
  String get pgGames => 'OYUN';

  @override
  String get pgTapToStart => 'BAŞLAMAK İÇİN EKRANA DOKUN';

  @override
  String get wtWelcomeTitle => 'Oyuna Hoş Geldin!';

  @override
  String get wtWelcomeMsg =>
      'Snake Classic nasıl oynanır, birlikte bakalım. Bu kısa eğitim sana temelleri gösterecek.';

  @override
  String get wtHudTitle => 'Oyun Bilgisi';

  @override
  String get wtHudMsg =>
      'Üst çubukta puanın, seviyen ve rekorun yer alır. Oynarken ilerlemeni oradan izle!';

  @override
  String get wtControlsTitle => 'Yön verme';

  @override
  String get wtControlsMsg =>
      'Tahtada kaydırarak, ekrandaki yön tuşları, dönüş düğmeleri veya joystick ile ya da ok tuşlarıyla yön değiştir. Tarzını Ayarlar → Kontroller\'den veya duraklatma menüsünden seç.';

  @override
  String get wtPracticeRightTitle => 'Dene — SAĞA dön';

  @override
  String get wtPracticeRightMsg =>
      'Devam etmek için sağa dön. Kaydırma, yön tuşları veya ok tuşları, hepsi olur.';

  @override
  String get wtPracticeUpTitle => 'Güzel — şimdi YUKARI dön';

  @override
  String get wtPracticeUpMsg => 'Devam etmek için yukarı dön.';

  @override
  String get wtFoodTitle => 'Ye ve Büyü';

  @override
  String get wtFoodMsg =>
      'Yılanını tahtada çıkan yemlere götür. Her yem yılanını biraz daha uzatır!';

  @override
  String get wtComboTitle => 'Kombo Yap';

  @override
  String get wtComboMsg =>
      'Ölmeden yem yiyerek kombo yap. 5 lokmada 1,5×, 10 lokmada 2×, 20 lokmada 3× kazanırsın. Puanının yanındaki alev simgesi sen yükseldikçe kızışır.';

  @override
  String get wtPowerUpsTitle => 'Güçlendirme';

  @override
  String get wtPowerUpsMsg =>
      'Arada bir parıltılı simgeler çıkar — etkinleştirmek için ye. Etki azaldıkça simgenin çevresindeki halka boşalır; oyunu duraklatırsan süre de durur.';

  @override
  String get wtWallsTitle => 'Duvarlara Dikkat!';

  @override
  String get wtWallsMsg =>
      'Tahtanın kenarlarına çarpma - duvara çarparsan oyun biter!';

  @override
  String get wtSelfTitle => 'Kendine Çarpma!';

  @override
  String get wtSelfMsg =>
      'Yılanın uzadıkça kendi gövdene çarpmamaya dikkat et!';

  @override
  String get wtPauseTitle => 'İstediğin An Duraklat';

  @override
  String get wtPauseMsg =>
      'Turu dondurmak için duraklat simgesine dokun. Oradan devam edebilir, yeniden başlayabilir, Oyun Rehberi\'ni açabilir, bu eğitimi tekrarlayabilir, kontrolleri değiştirebilir veya Kare Kare Hareket\'i açabilirsin.';

  @override
  String get wtReadyTitle => 'Hazırsın!';

  @override
  String get wtReadyMsg =>
      'Bol şans! Kombolar, güçlendirmeler, modlar ve çarpma bildirimleri için duraklatma menüsündeki Oyun Rehberi\'ne istediğin zaman bak. Hedeflere ulaştıkça açılan başarımları Profilinde görebilirsin.';

  @override
  String get wtStartPlaying => 'Oynamaya Başla!';

  @override
  String get wtSkipTutorial => 'Eğitimi Geç';

  @override
  String get wtSwipeRightUpper => 'SAĞA DÖN';

  @override
  String get wtSwipeLeftUpper => 'SOLA DÖN';

  @override
  String get wtSwipeUpUpper => 'YUKARI DÖN';

  @override
  String get wtSwipeDownUpper => 'AŞAĞI DÖN';

  @override
  String get wtSwipeAnywhereScreen => 'Kaydırma, yön tuşları veya ok tuşları';

  @override
  String get wtSwipeAnywhere => 'Sıra sende!';

  @override
  String get wtGotIt => 'Anladım!';

  @override
  String get wtNext => 'İleri';

  @override
  String get wtSkip => 'Geç';

  @override
  String get wtWaiting => 'Bekleniyor...';

  @override
  String get hwDailyTitle => 'Günlük Görevler';

  @override
  String get hwDailyMsg =>
      'Bonus jeton ve ödüller için günlük görevleri tamamla. Her gün yeni görevler var!';

  @override
  String get hudTournamentBadge => 'TURNUVA';

  @override
  String get poStore => 'Mağaza';

  @override
  String get poSnapOn => 'KARE: AÇIK';

  @override
  String get poSnapOff => 'KARE: KAPALI';

  @override
  String get updateReadyTitle => 'Güncelleme hazır';

  @override
  String get updateReadyRestart => 'Yeniden başlat';

  @override
  String get poUpdateReady => 'GÜNCELLEMEK İÇİN YENİDEN BAŞLAT';

  @override
  String get poHowToPlay => 'NASIL OYNANIR';

  @override
  String get poGameGuide => 'OYUN REHBERİ';

  @override
  String get dcTitle => 'Günlük Görevler';

  @override
  String get dcNoChallenges => 'Şu anda görev yok';

  @override
  String get dcAllComplete => 'Hepsi Tamamlandı!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count Bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · derleme $build';
  }

  @override
  String get crTagline => 'Klasik yılan oyunu, yeniden hayal edildi.';

  @override
  String get crChipModes => 'Modlar';

  @override
  String get crChipAchievements => 'Başarımlar';

  @override
  String get crChipDaily => 'Günlük';

  @override
  String get crChipLeaderboards => 'Sıralamalar';

  @override
  String get crChipCosmetics => 'Kozmetik';

  @override
  String get crCraftedBy => 'Geliştiren';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Tüm hakları saklıdır';
  }

  @override
  String get gbSpeedNormal => 'Normal';

  @override
  String get gbSpeedFast => 'Hızlı';

  @override
  String get gbSpeedFaster => 'Daha Hızlı';

  @override
  String get gbSpeedBlazing => 'Alev Gibi';

  @override
  String get gbSpeedInsane => 'Çılgın';

  @override
  String get gbSpeedMax => 'MAKS';

  @override
  String get gbLength => 'Uzunluk';

  @override
  String get gbSpeed => 'Hız';

  @override
  String get rarityCommon => 'Yaygın';

  @override
  String get rarityRare => 'Nadir';

  @override
  String get rarityEpic => 'Epik';

  @override
  String get rarityLegendary => 'Efsanevi';

  @override
  String get rarityDiamond => 'Elmas';

  @override
  String get achTitleFirstBite => 'İlk Lokma';

  @override
  String get achDescFirstBite => 'İlk puanını al';

  @override
  String get achTitleGettingStarted => 'Isınma Turu';

  @override
  String get achDescGettingStarted => '100 puan al';

  @override
  String get achTitleHighScorer => 'Yüksek Puancı';

  @override
  String get achDescHighScorer => 'Tek oyunda 500 puan al';

  @override
  String get achTitleMasterScorer => 'Puan Ustası';

  @override
  String get achDescMasterScorer => 'Tek oyunda 1.000 puan al';

  @override
  String get achTitleLegendaryScorer => 'Puan Efsanesi';

  @override
  String get achDescLegendaryScorer => 'Tek oyunda 2.000 puan al';

  @override
  String get achTitleFirstGame => 'İlk Oyun';

  @override
  String get achDescFirstGame => 'İlk oyununu oyna';

  @override
  String get achTitleRegularPlayer => 'Müdavim';

  @override
  String get achDescRegularPlayer => '10 oyun oyna';

  @override
  String get achTitleDedicatedPlayer => 'Azimli Oyuncu';

  @override
  String get achDescDedicatedPlayer => '50 oyun oyna';

  @override
  String get achTitleSnakeEnthusiast => 'Yılan Meraklısı';

  @override
  String get achDescSnakeEnthusiast => '100 oyun oyna';

  @override
  String get achTitleSnakeAddict => 'Yılan Bağımlısı';

  @override
  String get achDescSnakeAddict => '500 oyun oyna';

  @override
  String get achTitleSurvivor => 'Hayatta Kalan';

  @override
  String get achDescSurvivor => '60 saniye hayatta kal';

  @override
  String get achTitleEndurance => 'Dayanıklılık';

  @override
  String get achDescEndurance => '2 dakika hayatta kal';

  @override
  String get achTitleMarathon => 'Maraton';

  @override
  String get achDescMarathon => '5 dakika hayatta kal';

  @override
  String get achTitleNoWalls => 'Duvardan Kaçan';

  @override
  String get achDescNoWalls => 'Duvara çarpmadan 5 oyun oyna';

  @override
  String get achTitleSpeedster => 'Hız Tutkunu';

  @override
  String get achDescSpeedster => '10. seviyeye ulaş (en yüksek hız)';

  @override
  String get achTitlePerfectionist => 'Mükemmeliyetçi';

  @override
  String get achDescPerfectionist => 'Kendine çarpmadan bir oyun bitir';

  @override
  String get achTitleAllFoodTypes => 'Gurme';

  @override
  String get achDescAllFoodTypes => 'Tek oyunda 3 yem türünün hepsini ye';

  @override
  String get achTitleHalfGrand => 'Beş Binlik';

  @override
  String get achDescHalfGrand => 'Tek oyunda 5.000 puan al';

  @override
  String get achTitleScoreSniper => 'Puan Nişancısı';

  @override
  String get achDescScoreSniper => 'Tek oyunda 10.000 puan al';

  @override
  String get achTitleFiveDigitClub => 'Beş Haneliler Kulübü';

  @override
  String get achDescFiveDigitClub => 'Tek oyunda 25.000 puan al';

  @override
  String get achTitleScoreTycoon => 'Puan Kralı';

  @override
  String get achDescScoreTycoon => 'Tek oyunda 50.000 puan al';

  @override
  String get achTitleScoreGod => 'Puan Tanrısı';

  @override
  String get achDescScoreGod => 'Tek oyunda 100.000 puan al';

  @override
  String get achTitlePointCollector => 'Puan Toplayıcı';

  @override
  String get achDescPointCollector => 'Toplamda 10.000 puan biriktir';

  @override
  String get achTitlePointHoarder => 'Puan İstifçisi';

  @override
  String get achDescPointHoarder => 'Toplamda 100.000 puan biriktir';

  @override
  String get achTitleHalfMillionClub => 'Yarım Milyon Kulübü';

  @override
  String get achDescHalfMillionClub => 'Toplamda 500.000 puan biriktir';

  @override
  String get achTitlePointMillionaire => 'Puan Milyoneri';

  @override
  String get achDescPointMillionaire => 'Toplamda 1.000.000 puan biriktir';

  @override
  String get achTitleDecamillionaire => 'On Milyonluk';

  @override
  String get achDescDecamillionaire => 'Toplamda 10.000.000 puan biriktir';

  @override
  String get achTitleSnakeVeteran => 'Yılan Emektarı';

  @override
  String get achDescSnakeVeteran => '1.000 oyun oyna';

  @override
  String get achTitleSnakeLegend => 'Yılan Efsanesi';

  @override
  String get achDescSnakeLegend => '5.000 oyun oyna';

  @override
  String get achTitleIronWill => 'Demir İrade';

  @override
  String get achDescIronWill => 'Tek oyunda 10 dakika hayatta kal';

  @override
  String get achTitleEternalSnake => 'Ebedi Yılan';

  @override
  String get achDescEternalSnake => 'Tek oyunda 20 dakika hayatta kal';

  @override
  String get achTitleTimeLord => 'Zamanın Efendisi';

  @override
  String get achDescTimeLord => 'Tek oyunda 30 dakika hayatta kal';

  @override
  String get achTitleFirstBiteSnack => 'Küçük Atıştırmalık';

  @override
  String get achDescFirstBiteSnack => 'Tek oyunda 5 yem ye';

  @override
  String get achTitleHungrySnake => 'Aç Yılan';

  @override
  String get achDescHungrySnake => 'Tek oyunda 20 yem ye';

  @override
  String get achTitleFamished => 'Kurt Gibi Aç';

  @override
  String get achDescFamished => 'Tek oyunda 50 yem ye';

  @override
  String get achTitleRavenous => 'Obur';

  @override
  String get achDescRavenous => 'Tek oyunda 100 yem ye';

  @override
  String get achTitleInsatiable => 'Doymak Yok';

  @override
  String get achDescInsatiable => 'Tek oyunda 200 yem ye';

  @override
  String get achTitleBlackHoleStomach => 'Kara Delik Mide';

  @override
  String get achDescBlackHoleStomach => 'Tek oyunda 500 yem ye';

  @override
  String get achTitleFoodieApprentice => 'Çırak Gurme';

  @override
  String get achDescFoodieApprentice => 'Toplamda 100 yem ye';

  @override
  String get achTitleFoodiePro => 'Profesyonel Gurme';

  @override
  String get achDescFoodiePro => 'Toplamda 1.000 yem ye';

  @override
  String get achTitleFoodieMaster => 'Usta Gurme';

  @override
  String get achDescFoodieMaster => 'Toplamda 10.000 yem ye';

  @override
  String get achTitleFoodieGod => 'Gurme Tanrısı';

  @override
  String get achDescFoodieGod => 'Toplamda 50.000 yem ye';

  @override
  String get achTitleQuickPlayer => 'Hızlı Oyuncu';

  @override
  String get achDescQuickPlayer => 'Toplamda 1 saat oyna';

  @override
  String get achTitleEngagedPlayer => 'Kendini Kaptıran';

  @override
  String get achDescEngagedPlayer => 'Toplamda 10 saat oyna';

  @override
  String get achTitleHardcorePlayer => 'Hardcore Oyuncu';

  @override
  String get achDescHardcorePlayer => 'Toplamda 50 saat oyna';

  @override
  String get achTitleSnakeObsessed => 'Yılan Takıntılısı';

  @override
  String get achDescSnakeObsessed => 'Toplamda 100 saat oyna';

  @override
  String get achTitleTouchGrass => 'Çimlere Dokun';

  @override
  String get achDescTouchGrass =>
      'Toplamda 250 saat oyna — biraz dışarı mı çıksan?';

  @override
  String get achTitleLevel5 => 'Çırak';

  @override
  String get achDescLevel5 => '5. seviyeye ulaş';

  @override
  String get achTitleLevel10 => 'Kalfa';

  @override
  String get achDescLevel10 => '10. seviyeye ulaş';

  @override
  String get achTitleLevel25 => 'Uzman';

  @override
  String get achDescLevel25 => '25. seviyeye ulaş';

  @override
  String get achTitleLevel50 => 'Usta';

  @override
  String get achDescLevel50 => '50. seviyeye ulaş';

  @override
  String get achTitleLevel100 => 'Büyükusta';

  @override
  String get achDescLevel100 => '100. seviyeye ulaş';

  @override
  String get achTitleClassicInitiate => 'Klasik Çaylağı';

  @override
  String get achDescClassicInitiate => 'Klasik modda 10 oyun bitir';

  @override
  String get achTitleClassicVeteran => 'Klasik Emektarı';

  @override
  String get achDescClassicVeteran => 'Klasik modda 100 oyun bitir';

  @override
  String get achTitleClassic1000 => 'Klasik Erbabı';

  @override
  String get achDescClassic1000 => 'Klasik modda 1.000 puan al';

  @override
  String get achTitleClassic5000 => 'Klasik Maestrosu';

  @override
  String get achDescClassic5000 => 'Klasik modda 5.000 puan al';

  @override
  String get achTitleZenInitiate => 'Zen Çaylağı';

  @override
  String get achDescZenInitiate => 'Zen modunda 10 oyun bitir';

  @override
  String get achTitleZenGarden => 'Zen Bahçesi';

  @override
  String get achDescZenGarden => 'Zen modunda 500 puan al';

  @override
  String get achTitleZenMaster => 'Zen Ustası';

  @override
  String get achDescZenMaster => 'Zen modunda 5.000 puan al';

  @override
  String get achTitleSpeedInitiate => 'Hız İhtiyacı';

  @override
  String get achDescSpeedInitiate => 'Hız Mücadelesi\'nde 10 oyun bitir';

  @override
  String get achTitleSpeedrunner => 'Hız Ustası';

  @override
  String get achDescSpeedrunner => 'Hız Mücadelesi\'nde 500 puan al';

  @override
  String get achTitleLightning => 'Şimşek';

  @override
  String get achDescLightning => 'Hız Mücadelesi\'nde 2.000 puan al';

  @override
  String get achTitleMultifoodInitiate => 'Yem Diyarı';

  @override
  String get achDescMultifoodInitiate => 'Çoklu Yem\'de 10 oyun bitir';

  @override
  String get achTitleBuffet => 'Büfe';

  @override
  String get achDescBuffet => 'Çoklu Yem\'de 1.000 puan al';

  @override
  String get achTitleSmorgasbord => 'Ziyafet';

  @override
  String get achDescSmorgasbord => 'Çoklu Yem\'de 5.000 puan al';

  @override
  String get achTitleSurvivalInitiate => 'Hayatta Kalma Çaylağı';

  @override
  String get achDescSurvivalInitiate => 'Hayatta Kalma\'da 10 oyun bitir';

  @override
  String get achTitleSurvivalPro => 'Hayatta Kalma Profesyoneli';

  @override
  String get achDescSurvivalPro => 'Hayatta Kalma modunda 5 dakika dayan';

  @override
  String get achTitleLastSnakeStanding => 'Ayakta Kalan Son Yılan';

  @override
  String get achDescLastSnakeStanding => 'Hayatta Kalma\'da 2.500 puan al';

  @override
  String get achTitleTimeattackInitiate => 'Zaman Avcısı';

  @override
  String get achDescTimeattackInitiate => 'Zamana Karşı\'da 10 oyun bitir';

  @override
  String get achTitleBeatTheClock => 'Saati Yen';

  @override
  String get achDescBeatTheClock =>
      'Zamana Karşı\'da 3 dakikanın tamamını çıkar';

  @override
  String get achTitleTimeattackMaster => 'Zamana Karşı Ustası';

  @override
  String get achDescTimeattackMaster => 'Zamana Karşı\'da 3.000 puan al';

  @override
  String get achTitleComboStarter => 'Kombo Çaylağı';

  @override
  String get achDescComboStarter => 'Tek oyunda 5x kombo yap';

  @override
  String get achTitleComboMaster => 'Kombo Ustası';

  @override
  String get achDescComboMaster => 'Tek oyunda 10x kombo yap';

  @override
  String get achTitleComboPro => 'Kombo Profesyoneli';

  @override
  String get achDescComboPro => 'Tek oyunda 20x kombo yap';

  @override
  String get achTitleComboGod => 'Kombo Tanrısı';

  @override
  String get achDescComboGod => 'Tek oyunda 50x kombo yap';

  @override
  String get achTitleComboLegend => 'Kombo Efsanesi';

  @override
  String get achDescComboLegend => 'Tek oyunda 100x kombo yap';

  @override
  String get achTitleGrowingSnake => 'Büyüyen Yılan';

  @override
  String get achDescGrowingSnake => 'Yılanını 20 uzunluğa ulaştır';

  @override
  String get achTitleBigSnake => 'Büyük Yılan';

  @override
  String get achDescBigSnake => 'Yılanını 50 uzunluğa ulaştır';

  @override
  String get achTitleHugeSnake => 'Kocaman Yılan';

  @override
  String get achDescHugeSnake => 'Yılanını 100 uzunluğa ulaştır';

  @override
  String get achTitleMassiveSnake => 'Devasa Yılan';

  @override
  String get achDescMassiveSnake => 'Yılanını 200 uzunluğa ulaştır';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Yılanını 500 uzunluğa ulaştır';

  @override
  String get achTitleFirstPowerUp => 'Güçlendin!';

  @override
  String get achDescFirstPowerUp => 'İlk güçlendirmeni topla';

  @override
  String get achTitlePowerPlayer => 'Güçlü Oyuncu';

  @override
  String get achDescPowerPlayer => 'Toplamda 10 güçlendirme topla';

  @override
  String get achTitlePowerHungry => 'Güce Aç';

  @override
  String get achDescPowerHungry => 'Toplamda 50 güçlendirme topla';

  @override
  String get achTitlePowerAddict => 'Güç Bağımlısı';

  @override
  String get achDescPowerAddict => 'Toplamda 200 güçlendirme topla';

  @override
  String get achTitlePowerMaster => 'Güç Ustası';

  @override
  String get achDescPowerMaster => 'Toplamda 1.000 güçlendirme topla';

  @override
  String get achTitleVarietyPack => 'Her Telden';

  @override
  String get achDescVarietyPack =>
      '4 güçlendirme türünün her birini en az bir kez topla';

  @override
  String get achTitleSpeedDemon => 'Hız Canavarı';

  @override
  String get achDescSpeedDemon => '25 Hız Artışı güçlendirmesi topla';

  @override
  String get achTitleImmortalStreak => 'Ölümsüzlük Serisi';

  @override
  String get achDescImmortalStreak => '25 Yenilmezlik güçlendirmesi topla';

  @override
  String get achTitleSpecialDiet => 'Özel Diyet';

  @override
  String get achDescSpecialDiet => 'Toplamda 50 özel yem ye';

  @override
  String get achTitleBonusHunter => 'Bonus Avcısı';

  @override
  String get achDescBonusHunter => 'Toplamda 100 bonus yem ye';

  @override
  String get achTitleUntouchable5 => 'Dokunulmaz';

  @override
  String get achDescUntouchable5 =>
      '5 kusursuz oyun tamamla (çarpmadan, 30 sn+)';

  @override
  String get achTitleUntouchable20 => 'Kusursuz';

  @override
  String get achDescUntouchable20 => '20 kusursuz oyun tamamla';

  @override
  String get achTitleUntouchable50 => 'Dokunulmaz Efsane';

  @override
  String get achDescUntouchable50 => '50 kusursuz oyun tamamla';

  @override
  String get achTitleHotStreak => 'Sıcak Seri';

  @override
  String get achDescHotStreak => 'Üst üste 5 oyunda puan al ve 30 sn+ dayan';

  @override
  String get achTitleOnFire => 'Alev Alev';

  @override
  String get achDescOnFire => '10 oyunluk seri (her biri 30 sn+)';

  @override
  String get achTitleUnstoppable => 'Durdurulamaz';

  @override
  String get achDescUnstoppable => '25 oyunluk seri (her biri 30 sn+)';

  @override
  String get achTitleDailyThree => 'Her Gün Oyuncu';

  @override
  String get achDescDailyThree => 'Üst üste 3 gün oyna';

  @override
  String get achTitleWeekWarrior => 'Hafta Savaşçısı';

  @override
  String get achDescWeekWarrior => 'Üst üste 7 gün oyna';

  @override
  String get achTitleVelocity => 'Tam Sürat';

  @override
  String get achDescVelocity => 'Tek oyunda 15. oyun seviyesine ulaş';

  @override
  String get achTitleMachSpeed => 'Mach Hızı';

  @override
  String get achDescMachSpeed => 'Tek oyunda 20. oyun seviyesine ulaş';

  @override
  String get achTitleCosmicSnake => 'Kozmik Yılan';

  @override
  String get achDescCosmicSnake => 'Tek oyunda 25. oyun seviyesine ulaş';

  @override
  String get achTitleModeExplorer => 'Mod Kâşifi';

  @override
  String get achDescModeExplorer => '3 farklı modda en az birer oyun oyna';

  @override
  String get achTitleAllModePlayer => 'Her Modun Oyuncusu';

  @override
  String get achDescAllModePlayer => 'Her modda en az bir oyun oyna (8 mod)';

  @override
  String get achTitleNightOwl => 'Gece Kuşu';

  @override
  String get achDescNightOwl => 'Gece yarısı ile 05.00 arasında bir oyun bitir';

  @override
  String get achTitleEarlyBird => 'Erkenci Kuş';

  @override
  String get achDescEarlyBird => '05.00 ile 08.00 arasında bir oyun bitir';

  @override
  String get achTitleWeekendWarrior => 'Hafta Sonu Savaşçısı';

  @override
  String get achDescWeekendWarrior => 'Hafta sonlarında 10 oyun bitir';

  @override
  String get ppuMegaSpeedBoost => 'Mega Hız Artışı';

  @override
  String get ppuMegaInvincibility => 'Mega Yenilmezlik';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Puan Çarpanı';

  @override
  String get ppuMegaSlowMotion => 'Mega Ağır Çekim';

  @override
  String get ppuTeleport => 'Işınlanma';

  @override
  String get ppuSizeReducer => 'Boy Küçültücü';

  @override
  String get ppuScoreShield => 'Puan Kalkanı';

  @override
  String get ppuComboMultiplier => 'Kombo Çarpanı';

  @override
  String get ppuTimeWarp => 'Zaman Bükülmesi';

  @override
  String get ppuMagneticFood => 'Manyetik Yem';

  @override
  String get ppuGhostMode => 'Hayalet Modu';

  @override
  String get ppuDoubleTrouble => 'Çifte Bela';

  @override
  String get ppuLuckyCharm => 'Şans Tılsımı';

  @override
  String get ppuPowerSurge => 'Güç Dalgası';

  @override
  String get bundleMegaPack => 'Mega Güç Paketi';

  @override
  String get bundleMegaPackDesc => 'Klasik güçlendirmelerin gelişmiş sürümleri';

  @override
  String get skinClassic => 'Klasik';

  @override
  String get skinGolden => 'Altın Yılan';

  @override
  String get skinRainbow => 'Gökkuşağı Yılanı';

  @override
  String get skinGalaxy => 'Galaksi Yılanı';

  @override
  String get skinDragon => 'Ejderha Yılan';

  @override
  String get skinElectric => 'Elektrik Yılanı';

  @override
  String get skinFire => 'Ateş Yılanı';

  @override
  String get skinIce => 'Buz Yılanı';

  @override
  String get skinShadow => 'Gölge Yılan';

  @override
  String get skinNeon => 'Neon Yılan';

  @override
  String get skinCrystal => 'Kristal Yılan';

  @override
  String get skinCosmic => 'Kozmik Yılan';

  @override
  String get skinClassicDesc => 'Yılanın orijinal görünümü';

  @override
  String get skinGoldenDesc => 'Her hareketinde parlayan ışıl ışıl altın yılan';

  @override
  String get skinRainbowDesc =>
      'Gökkuşağının renkleri arasında geçiş yapan rengârenk yılan';

  @override
  String get skinGalaxyDesc => 'Yıldız desenli kozmik yılan';

  @override
  String get skinDragonDesc =>
      'Gizemli güçleri olan, ejderha pullu yırtıcı yılan';

  @override
  String get skinElectricDesc => 'Elektrik enerjisiyle çatırdar';

  @override
  String get skinFireDesc => 'Alev desenleriyle harlı harlı yanar';

  @override
  String get skinIceDesc => 'Kristal efektli buzdan güzellik';

  @override
  String get skinShadowDesc => 'Karanlık ve gizemli gölge yılan';

  @override
  String get skinNeonDesc => 'Siberpunk neon ışıklarıyla parlar';

  @override
  String get skinCrystalDesc =>
      'Işığı renklere ayıran yarı saydam kristal yılan';

  @override
  String get skinCosmicDesc => 'Yıldız tozu ve kozmik maddeden yapılmış yılan';

  @override
  String get trailNone => 'İz Yok';

  @override
  String get trailParticle => 'Parçacık İzi';

  @override
  String get trailGlow => 'Işıltı İzi';

  @override
  String get trailRainbow => 'Gökkuşağı İzi';

  @override
  String get trailFire => 'Ateş İzi';

  @override
  String get trailElectric => 'Elektrik İzi';

  @override
  String get trailStar => 'Yıldız İzi';

  @override
  String get trailCosmic => 'Kozmik İz';

  @override
  String get trailNeon => 'Neon İz';

  @override
  String get trailShadow => 'Gölge İzi';

  @override
  String get trailCrystal => 'Kristal İz';

  @override
  String get trailDragon => 'Ejderha İzi';

  @override
  String get trailNoneDesc => 'İz efekti olmayan sade yılan';

  @override
  String get trailParticleDesc => 'Ardında pırıl pırıl parçacıklar bırakır';

  @override
  String get trailGlowDesc => 'Yılanın ardında yavaşça sönen ışıltılı iz';

  @override
  String get trailRainbowDesc => 'Rengârenk gökkuşağı izi';

  @override
  String get trailFireDesc => 'Kor parçacıklarıyla alev alev bir iz';

  @override
  String get trailElectricDesc => 'Şimşek efektleriyle çatırdayan elektrik izi';

  @override
  String get trailStarDesc => 'Yılanın yolunu göz kırpan yıldızlar izler';

  @override
  String get trailCosmicDesc => 'Kozmik toz ve bulutsu efektleri';

  @override
  String get trailNeonDesc => 'Siberpunk tarzı parlak neon ışıltısı';

  @override
  String get trailShadowDesc => 'Dumanlı efektleriyle karanlık gölge izi';

  @override
  String get trailCrystalDesc => 'Yavaşça kaybolan kristal kırıkları';

  @override
  String get trailDragonDesc => 'Gizemli ejderha nefesi izi';

  @override
  String get coinPackSmall => 'Başlangıç Paketi';

  @override
  String get coinPackMedium => 'Avantajlı Paket';

  @override
  String get coinPackLarge => 'Premium Paket';

  @override
  String get coinPackMega => 'En Büyük Paket';

  @override
  String coinsAmount(Object coins) {
    return '$coins jeton';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonus';
  }

  @override
  String get boardSmall => 'Küçük';

  @override
  String get boardClassic => 'Klasik';

  @override
  String get boardLarge => 'Büyük';

  @override
  String get boardHuge => 'Kocaman';

  @override
  String get boardEpic => 'Epik';

  @override
  String get boardMassive => 'Devasa';

  @override
  String get boardUltimate => 'En Büyük';

  @override
  String get boardSmallDesc => 'Hızlı oyunlar, dar alanlar';

  @override
  String get boardClassicDesc => 'Orijinal yılan deneyimi';

  @override
  String get boardLargeDesc => 'Büyümek için daha çok yer';

  @override
  String get boardHugeDesc => 'Bol alan, bol meydan okuma';

  @override
  String get boardEpicDesc => 'Tecrübeli oyuncular için büyük bir tahta';

  @override
  String get boardMassiveDesc => 'Epik oyunlar için devasa tahta';

  @override
  String get boardUltimateDesc => 'Mümkün olan en büyük tahta';

  @override
  String get crashLabelSkip => 'Geç';

  @override
  String get crashLabelUntilTap => 'Dokunana Kadar';

  @override
  String get tgmClassic => 'Klasik';

  @override
  String get tgmSpeedRun => 'Hız Koşusu';

  @override
  String get tgmSurvival => 'Hayatta Kalma';

  @override
  String get tgmNoWalls => 'Duvarsız';

  @override
  String get tgmPowerUpMadness => 'Güçlendirme Çılgınlığı';

  @override
  String get tgmPerfectGame => 'Kusursuz Oyun';

  @override
  String get tgmClassicDesc => 'Standart yılan oyunu kuralları';

  @override
  String get tgmSpeedRunDesc => 'Oyun hızı çabucak artar';

  @override
  String get tgmSurvivalDesc => 'Olabildiğince uzun hayatta kal';

  @override
  String get tgmNoWallsDesc => 'Yılan ekranın kenarlarından geçer';

  @override
  String get tgmPowerUpMadnessDesc => 'Sık sık güçlendirme çıkar';

  @override
  String get tgmPerfectGameDesc => 'Hataya yer yok - tek çarpma oyunu bitirir';

  @override
  String get ttDaily => 'Günlük Mücadele';

  @override
  String get ttWeekly => 'Haftalık Turnuva';

  @override
  String get ttSpecial => 'Özel Etkinlik';

  @override
  String get tsUpcoming => 'Yakında';

  @override
  String get tsActive => 'Aktif';

  @override
  String get tsEnded => 'Bitti';

  @override
  String get cdEasy => 'Kolay';

  @override
  String get cdMedium => 'Orta';

  @override
  String get cdHard => 'Zor';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Çevrimdışı';

  @override
  String get usPlaying => 'Oyunda';

  @override
  String get bprXpBoost => 'XP Artışı';

  @override
  String get bprCoins => 'Jeton';

  @override
  String get bprTheme => 'Tema';

  @override
  String get bprSkin => 'Yılan Kostümü';

  @override
  String get bprTrail => 'İz Efekti';

  @override
  String get bprPowerUp => 'Güçlendirme';

  @override
  String get bprTournamentEntry => 'Turnuva Girişi';

  @override
  String get bprTitle => 'Oyuncu Unvanı';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Özel Ödül';

  @override
  String get bprnStarDust => 'Yıldız Tozu';

  @override
  String get bprnEnergyPack => 'Enerji Paketi';

  @override
  String get bprnBronzeEntry => 'Bronz Giriş';

  @override
  String get bprnSilverEntry => 'Gümüş Giriş';

  @override
  String get bprnStargazer => 'Yıldız Gözcüsü';

  @override
  String get bprnVoyager => 'Gezgin';

  @override
  String get bprnNebulaTheme => 'Nebula Teması';

  @override
  String get bprnStardustTrail => 'Yıldız Tozu İzi';

  @override
  String get bprnLegendaryCrate => 'Efsanevi Sandık';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Kozmik Enerji';

  @override
  String get bprnNovaBurst => 'Nova Patlaması';

  @override
  String get bprnGalaxySkin => 'Galaksi Kostümü';

  @override
  String get bprnCrystalSerpent => 'Kristal Yılan';

  @override
  String get bprnPlasmaWake => 'Plazma İzi';

  @override
  String get bprnCosmicAura => 'Kozmik Aura';

  @override
  String get bprnCyberpunkTheme => 'Siberpunk Teması';

  @override
  String get bprnCrystalTheme => 'Kristal Teması';

  @override
  String get bprnSeasonTrophy => 'Sezon Kupası';

  @override
  String get bprnCosmicCrown => 'Kozmik Taç';

  @override
  String get bprnCosmicLegend => 'Kozmik Efsane';

  @override
  String get bprnStarCommander => 'Yıldız Komutanı';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Jeton';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Ücretsiz ödül: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Premium\'a özel ödül: $type';
  }

  @override
  String get insHowToPlay => 'NASIL OYNANIR';

  @override
  String get insObjective => 'AMAÇ';

  @override
  String get insObjectiveBody =>
      'Büyümek için ye. Duvar veya kendi gövden turu bitirir; ne kadar dayanırsan yılan o kadar hızlanır.';

  @override
  String get insControls => 'KONTROLLER';

  @override
  String get insSwipeUp => 'Yukarı Kaydır ↑';

  @override
  String get insSwipeUpDesc => 'Yılanı yukarı yönlendir';

  @override
  String get insSwipeDown => 'Aşağı Kaydır ↓';

  @override
  String get insSwipeDownDesc => 'Yılanı aşağı yönlendir';

  @override
  String get insSwipeLeft => 'Sola Kaydır ←';

  @override
  String get insSwipeLeftDesc => 'Yılanı sola yönlendir';

  @override
  String get insSwipeRight => 'Sağa Kaydır →';

  @override
  String get insSwipeRightDesc => 'Yılanı sağa yönlendir';

  @override
  String get insArrowKeys => 'Ok tuşları';

  @override
  String get insArrowKeysDesc => 'Yön değiştir';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Yön değiştir';

  @override
  String get insSpacebar => 'Boşluk tuşu';

  @override
  String get insSpacebarDesc => 'Duraklat/Devam et';

  @override
  String get insFoodTypes => 'YEM TÜRLERİ';

  @override
  String get insNormalFood => 'Normal Yem';

  @override
  String get insBonusFood => 'Bonus Yem';

  @override
  String get insSpecialFood => 'Özel Yem';

  @override
  String get insRules => 'KURAL';

  @override
  String get insRule1 => 'Büyümek ve puan almak için yem ye.';

  @override
  String get insRule2 => 'Yılan büyüdükçe ve seviye atladıkça hızlanır.';

  @override
  String get insRule3 => 'Duvara veya kendi gövdene çarparsan tur biter.';

  @override
  String get insRule4 => 'Geri dönüş yok: yılan kendi içine doğru dönemez.';

  @override
  String get insRule5 =>
      'Çarptın mı? Oyun sonu ekranındaki CANLAN seni geri getirir: süre dolmadan kısa bir reklam izle veya jeton öde.';

  @override
  String get insProTips => 'İPUÇLARI';

  @override
  String get insTip1 => 'Başlarda kenarlardan git, ortayı boş tut.';

  @override
  String get insTip2 => 'Bir değil, iki dönüş sonrasını düşün.';

  @override
  String get insTip3 => 'Dar yerlerden çıkmak için Ağır Çekim\'i kullan.';

  @override
  String get insTip4 => 'Lokmaları art arda ye: ×3 kombo her yemi üçe katlar.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins jeton ve $xp XP aldın!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins jeton aldın!';
  }

  @override
  String get dchWatchTo2x => 'İZLE, 2× KAZAN';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 İkiye katlandı! +$coins bonus jeton!';
  }

  @override
  String get dchAllCompleteTitle => 'Tüm Görevler Tamamlandı!';

  @override
  String get dchBonusClaimed => 'Bonus ödül alındı';

  @override
  String get dchBonusPending => 'Bonus ödül bekliyor — bir görevin ödülünü al';

  @override
  String get dchCheckBack => 'Yeni günlük görevler için sonra tekrar bak!';

  @override
  String get dchAbout => 'Günlük Görevler Hakkında';

  @override
  String get dchAbout1 => 'Her gece yarısı yeni görevler gelir';

  @override
  String get dchAbout2 => 'Jeton kazanmak için görevleri tamamla';

  @override
  String get dchAbout3 => 'XP kazan, profil seviyeni yükselt';

  @override
  String get dchAbout4 => 'Bonus ödül için 3 görevi de tamamla!';

  @override
  String get dchAllBonusTitle => 'Tüm Görevler Bonusu';

  @override
  String get dchAllBonusDesc => 'Bugünün tüm günlük görevlerini tamamladın.';

  @override
  String get wqNoQuests => 'Henüz haftalık görev yok — pazartesi tekrar bak';

  @override
  String get wqTitle => 'Haftalık Görevler';

  @override
  String get rvNotFound => 'Tekrar bulunamadı';

  @override
  String get rvLoadFailed => 'Tekrar yüklenemedi';

  @override
  String get rvLoadingTitle => 'Tekrar Yükleniyor...';

  @override
  String get rvLoading => 'Tekrar yükleniyor...';

  @override
  String get rvGoBack => 'Geri Dön';

  @override
  String get rvScore => 'Puan';

  @override
  String get rvLevel => 'Seviye';

  @override
  String get rvFrame => 'Kare';

  @override
  String get rvTime => 'Süre';

  @override
  String get rvNoFrameData => 'Kare verisi yok';

  @override
  String get rvSpeedLabel => 'Hız: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Yem yendi: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Güçlendirme: $type';
  }

  @override
  String get unEmpty => 'Kullanıcı adı boş olamaz';

  @override
  String get unSetFailed => 'Kullanıcı adı ayarlanamadı';

  @override
  String get unPickTitle => 'Kullanıcı adını seç';

  @override
  String get unPickBody =>
      'Liderlik tablosunda bu adla görüneceksin. Senin için bir tane seçtik — kalsın veya değiştir.';

  @override
  String get unLabel => 'Kullanıcı adı';

  @override
  String get unSaving => 'KAYDEDİLİYOR...';

  @override
  String get unContinue => 'DEVAM ET';

  @override
  String get unChangeAnytime =>
      'Bunu istediğin zaman Ayarlar\'dan değiştirebilirsin.';

  @override
  String unMinLength(Object min) {
    return 'Kullanıcı adı en az $min karakter olmalı';
  }

  @override
  String unMaxLength(Object max) {
    return 'Kullanıcı adı en fazla $max karakter olabilir';
  }

  @override
  String get unPattern =>
      'Kullanıcı adı harfle başlamalı; yalnızca harf, rakam ve alt çizgi içermeli';

  @override
  String get unReserved => 'Bu kullanıcı adı ayrılmış, kullanılamaz';

  @override
  String get unTaken => 'Bu kullanıcı adı zaten alınmış';

  @override
  String get unUpdateFailed => 'Kullanıcı adı güncellenemedi';

  @override
  String pcVersionLine(Object version) {
    return 'Sürüm $version · devam etmek için incele ve kabul et';
  }

  @override
  String get pcTabPrivacy => 'Gizlilik Politikası';

  @override
  String get pcTabTerms => 'Kullanım Koşulları';

  @override
  String get pcAgree =>
      'Güncellenen Gizlilik Politikası\'nı ve Kullanım Koşulları\'nı okudum, kabul ediyorum';

  @override
  String get pcContinue => 'Devam et';

  @override
  String lgAvailableAt(Object url) {
    return 'Bu belgenin adresi: $url';
  }

  @override
  String get lgUnavailable =>
      'Bu belgeye şu anda ulaşılamıyor. Lütfen sonra tekrar dene.';

  @override
  String get auTitle => 'Satın almak için kaydol';

  @override
  String get auBody =>
      'Misafir hesaplar oynayabilir ve ilerlemeyi cihazda saklayabilir, ama ürün satın alamaz veya abone olamaz. Satın alma için bir hesap bağla — mevcut jetonların, kozmetiklerin ve rekorların seninle kalır.';

  @override
  String get auSignInTitle => 'İlerlemeni kaydet';

  @override
  String get auSignInBody =>
      'Jetonlarını, kozmetiklerini ve rekorlarını güvende tutmak ve her cihazda oynamak için bir hesap bağla. Şu an sahip olduğun hiçbir şey kaybolmaz.';

  @override
  String get auApple => 'Apple ile devam et';

  @override
  String get auAppleSub =>
      'Apple hesabınla giriş yap. E-postan gizli kalabilir.';

  @override
  String get auGoogle => 'Google ile devam et';

  @override
  String get auGoogleSub => 'En hızlı seçenek. Google hesabınla giriş yap.';

  @override
  String get auLinked => 'Hesap bağlandı. Artık satın alma yapabilirsin.';

  @override
  String get auEmail => 'E-posta Hesabı Oluştur';

  @override
  String get auEmailSub =>
      'Herhangi bir e-posta ve seçeceğin bir şifre yeter. Her cihazda geri yükle.';

  @override
  String get auNotNow => 'Şimdi değil';

  @override
  String get auErrCredentialInUse =>
      'Bu giriş bilgisi zaten başka bir hesaba bağlı. Bunun yerine onunla giriş yapmayı dene.';

  @override
  String get auErrAlreadyLinked => 'Bu hesap zaten bağlı.';

  @override
  String get auErrRequiresRecentLogin =>
      'Güvenlik için bağlamadan önce tekrar giriş yap.';

  @override
  String get auErrNetwork => 'Ağ hatası. Bağlantını kontrol et.';

  @override
  String get auErrGeneric => 'Bağlanamadı. Lütfen tekrar dene.';

  @override
  String get sroSettingUpTitle => 'Hesabın hazırlanıyor…';

  @override
  String get sroSettingUpBody =>
      'İlk oyunun için her şeyi hazırlıyoruz. Bu yalnızca bir kez olur.';

  @override
  String get sroLoadingTitle => 'Önceki verilerin yükleniyor…';

  @override
  String get sroLoadingBody =>
      'İstatistiklerin, başarımların, jetonların ve açtıkların buluttan alınıyor.';

  @override
  String get sroRestoringTitle => 'İlerlemen geri yükleniyor…';

  @override
  String get sroRestoringBody =>
      'Her şey bu cihaza aktarılıyor. Uygulamayı kapatma.';

  @override
  String get sroDoneTitle => 'Her şey hazır!';

  @override
  String get sroDoneBody => 'İlerlemen geri yüklendi.';

  @override
  String get sroFailedTitle => 'Verilerin geri yüklenemedi';

  @override
  String get sroFailedBody =>
      'Şu anda buluta ulaşamadık. İnternet bağlantını kontrol edip tekrar dene. Geri yüklemeden de devam edebilirsin — uygulamayı bir sonraki açışında yeniden deneriz.';

  @override
  String get sroTryAgain => 'Tekrar Dene';

  @override
  String get sroContinueAnyway => 'Yine de Devam Et';

  @override
  String get ssiOfflinePending =>
      'Çevrimdışı - Değişiklikler bağlanınca eşitlenecek';

  @override
  String get ssiSyncing => 'Eşitleniyor...';

  @override
  String get ssiAllSynced => 'Tüm veriler eşitlendi';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe eşitlenemedi',
      one: '$count öğe eşitlenemedi',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe eşitlenmeyi bekliyor',
      one: '$count öğe eşitlenmeyi bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Çevrimdışı';

  @override
  String get rvoLoadingAd => 'Reklam yükleniyor…';

  @override
  String get tbTimesUp => 'SÜRE DOLDU!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Devam et · $seconds sn';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Reklam izle — +$seconds sn';
  }

  @override
  String get tbEndRun => 'Turu bitir';

  @override
  String get dbTitle => 'Günlük Bonus';

  @override
  String get dbClaimToday => 'Günlük ödülünü al!';

  @override
  String get dbComeBack => 'Yarın yine gel!';

  @override
  String dbDayChip(Object day) {
    return 'G$day';
  }

  @override
  String get dbTodaysReward => 'Bugünün Ödülü';

  @override
  String get dbAlreadyClaimed => 'Bugün zaten aldın';

  @override
  String get dbClaim => 'ÖDÜLÜ AL';

  @override
  String get dbClaim2x => '2× AL — REKLAM İZLE';

  @override
  String get npPrimerTitle => 'Hiçbir şey kaçırma!';

  @override
  String get npPrimerBody =>
      'Günde yalnızca birkaç bildirim göndeririz — günlük görev hatırlatman ve özel etkinlikler.\n\nSpam yok, söz. 🐍';

  @override
  String get npMaybeLater => 'Belki sonra';

  @override
  String get npAllSet => '🎉 Her şey hazır!';

  @override
  String get npTurnOn => 'Aç';

  @override
  String get npSoftTitle => 'Haberin olsun mu?';

  @override
  String get npSoftBody =>
      'Bildirimleri aç; günlük görevlerini ve serilerini hatırlatalım — ayrıca ÜCRETSİZ Premium hediyeleri ve özel etkinlikler gibi büyük haberleri de.\n\nGünde sadece birkaç tane, spam yok. 🐍';

  @override
  String get npNotNow => 'Şimdi değil';

  @override
  String get npEnable => 'Bildirimleri aç';

  @override
  String get aroUnlocked => 'BAŞARIM AÇILDI';

  @override
  String get aroTapToContinue => 'Devam etmek için dokun';

  @override
  String get aroSkip => 'GEÇ';

  @override
  String aroSkipCount(Object count) {
    return 'GEÇ ($count)';
  }

  @override
  String get luLevelUp => 'SEVİYE ATLADIN!';

  @override
  String luReached(Object level) {
    return 'Yeni seviyen: $level';
  }

  @override
  String get luNice => 'SÜPER';

  @override
  String get cfTapContinue => 'Devam etmek için ekrana dokun';

  @override
  String get cfTapSkip => 'Geçmek için ekrana dokun';

  @override
  String get xgTitle => 'Oyundan çıkılsın mı?';

  @override
  String get xgBody =>
      'Çıkmak istediğinden emin misin? Bu turdaki ilerlemen kaybolacak.';

  @override
  String get xgExit => 'Çık';

  @override
  String get rgTitle => 'Yeniden başlansın mı?';

  @override
  String get rgBody =>
      'Baştan başlamak istediğinden emin misin? Bu tur silinecek.';

  @override
  String get rgRestart => 'Baştan al';

  @override
  String get ccTitle => 'Nasıl oynamak istersin?';

  @override
  String get ccBody =>
      'Birini seç — istediğin zaman Ayarlar → Kontroller\'den değiştirebilirsin.';

  @override
  String get ccSwipe => 'Kaydırma Hareketleri';

  @override
  String get ccSwipeSub => 'Dönmek için tahtada istediğin yerde kaydır.';

  @override
  String get ccDpad => 'Yön Tuşları';

  @override
  String get ccDpadSub => 'Ekranda dört yön düğmesi.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins jeton cüzdanına eklendi!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Reklam izle — +$coins jeton';
  }

  @override
  String get rcNoAd => 'Şu anda reklam yok';

  @override
  String get raOptIn => 'İsteğe bağlı — izle, kazan';

  @override
  String get compassSemantics => 'Kaydırma yönü göstergesi';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Günlük bonus ikiye katlandı — +$coins jeton!';
  }

  @override
  String get nsNewNotification => 'Yeni bir bildirimin var';

  @override
  String get nsAchievementUnlocked => '🏆 Başarım Açıldı!';

  @override
  String get nsDailyReminderTitle => '🐍 Snake Classic zamanı!';

  @override
  String get nsDailyReminderBody =>
      'Günlük görevini tamamla ve sıralamada yüksel!';

  @override
  String get mpErrMatchmaking => 'Eşleştirme başarısız. Lütfen tekrar dene.';

  @override
  String get mpErrCreateFailed => 'Oyun oluşturulamadı';

  @override
  String get mpErrJoinFailed =>
      'Oyuna katılınamadı. Oyun dolu olabilir ya da artık yok.';

  @override
  String get mpErrReadyFailed => 'Hazır durumu güncellenemedi';

  @override
  String get mpErrStartFailed => 'Oyun başlatılamadı';

  @override
  String get mpErrStartTimeout =>
      'Oyun zamanında başlamadı. Lütfen tekrar dene.';

  @override
  String get mpErrReconnectFailed => 'Maça yeniden bağlanılamadı.';

  @override
  String get mpErrConnectionLost => 'Bağlantı koptu — maça devam edilemedi.';

  @override
  String get mpErrMatchEndedAway => 'Sen yokken maç bitti.';

  @override
  String get mpErrWaitingReady => 'Tüm oyuncuların hazır olması bekleniyor';

  @override
  String get mpErrOnlyHost => 'Oyunu yalnızca oda sahibi başlatabilir';

  @override
  String get mpErrSessionExpired =>
      'Oyun oturumunun süresi doldu. Lütfen yeni oyun oluştur';

  @override
  String get mpErrAlreadyStarted => 'Bu oyun çoktan başladı';

  @override
  String get mpErrNeedTwoPlayers => 'Maç için tam 2 oyuncu gerekir';

  @override
  String get mpErrSignIn => 'Çok oyunculu mod için giriş yap';

  @override
  String get mpErrReconnectExpired => 'Yeniden bağlanma süresi doldu';

  @override
  String get mpErrCheckInternet => 'Bağlantı koptu. İnternetini kontrol et';

  @override
  String get mpErrUnableJoin => 'Odaya katılınamadı. Lütfen tekrar dene';

  @override
  String get mpErrGeneric => 'Bir şeyler ters gitti. Lütfen tekrar dene';

  @override
  String stDurSeconds(Object s) {
    return '${s}sn';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m dk';
  }

  @override
  String stDurHours(Object h) {
    return '$h sa';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m dk $s sn';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h sa $m dk';
  }

  @override
  String wqClaimable(Object count) {
    return '$count ödül hazır';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins jeton, +$xp Bilet XP';
  }

  @override
  String get insPoints10 => '10 puan';

  @override
  String get insPoints25 => '25 puan';

  @override
  String get insPoints50 => '50 puan';

  @override
  String get unRules =>
      '• 3-20 karakter\n• Harfle başlamalı\n• Yalnızca harf, rakam ve alt çizgi';

  @override
  String get dcTitleScoreEasy => 'Başlangıç Puanı';

  @override
  String get dcTitleScoreMedium => 'Yetenekli Oyuncu';

  @override
  String get dcTitleScoreHard => 'Puan Ustası';

  @override
  String get dcTitleFoodEasy => 'Aç Yılan';

  @override
  String get dcTitleFoodMedium => 'Ziyafet Modu';

  @override
  String get dcTitleFoodHard => 'Doymak Yok';

  @override
  String get dcTitleSurvivalEasy => 'Hayatta Kalan';

  @override
  String get dcTitleSurvivalMedium => 'Dayanıklılık';

  @override
  String get dcTitleSurvivalHard => 'Ölümsüz';

  @override
  String get dcTitleGamesEasy => 'Keyfine Oynayan';

  @override
  String get dcTitleGamesMedium => 'Azimli';

  @override
  String get dcTitleGamesHard => 'Yılan Bağımlısı';

  @override
  String get dcTitleModeEasy => 'Klasik Sevdalısı';

  @override
  String get dcTitleModeMedium => 'Zen Ustası';

  @override
  String get dcTitleModeHard => 'Hız Canavarı';

  @override
  String dcDescScore(Object target) {
    return 'Tek oyunda en az $target puan al';
  }

  @override
  String dcDescFood(Object target) {
    return 'Bugün $target yem ye';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Tek oyunda $target saniye hayatta kal';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Bugün $target oyun oyna',
      one: 'Bugün $target oyun oyna',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'jetonlarına eklendi · oynamaya devam';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$mode: $target oyun oyna',
      one: '$mode: $target oyun oyna',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Haftalık Isınma';

  @override
  String get wqTitleScoreMedium => 'Keskin Refleksler';

  @override
  String get wqTitleScoreHard => 'Puan Şampiyonu';

  @override
  String get wqTitleFoodEasy => 'Haftalık Atıştıran';

  @override
  String get wqTitleFoodMedium => 'Açgözlü';

  @override
  String get wqTitleFoodHard => 'Dipsiz Kuyu';

  @override
  String get wqTitleGamesEasy => 'Haftada Beş';

  @override
  String get wqTitleGamesMedium => 'Alışkanlık Oldu';

  @override
  String get wqTitleGamesHard => 'Maratoncu Yılan';

  @override
  String get wqTitleSurvivalEasy => 'İki Dakikalık Sürünüş';

  @override
  String get wqTitleSurvivalMedium => 'Beş Dakikalık Sürünüş';

  @override
  String get wqTitleSurvivalHard => 'On Dakikalık Sürünüş';

  @override
  String get wqTitleTournament => 'Turnuva Müdavimi';

  @override
  String get wqTitleDailyEasy => 'Günlük Görevci';

  @override
  String get wqTitleDailyMedium => 'Günlük Görev Ustası';

  @override
  String wqDescScore(Object target) {
    return 'Tek oyunda $target puan al';
  }

  @override
  String wqDescFood(Object target) {
    return 'Bu hafta $target yem ye';
  }

  @override
  String wqDescGames(Object target) {
    return 'Bu hafta $target oyun oyna';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Tek oyunda $target sn hayatta kal';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target turnuva oyunu oyna',
      one: '$target turnuva oyunu oyna',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Bu hafta $target günlük görev tamamla';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Günlük Mücadele - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Haftalık Şampiyona - $week. Hafta';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Aylık Grand Prix - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Bugünün 24 saatlik mücadelesinde en yüksek puan için yarış! En iyi oyuncular jeton ve şan kazanır.';

  @override
  String get tnDescWeekly =>
      'Haftanın büyük kapışması! Dev ödüller için en iyi oyuncularla yarış.';

  @override
  String get tnDescMonthly =>
      'Ayın en büyük turnuvası! Gerçek yılan ustasının sen olduğunu kanıtla.';

  @override
  String tnRewardRank(Object rank) {
    return '$rank. sıra';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return '$rank. sıra için jeton ödülü';
  }

  @override
  String get achTitleScore1500 => 'İvme';

  @override
  String get achDescScore1500 => 'Tek oyunda 1.500 puan al';

  @override
  String get achTitleScore3000 => 'Durmak Yok';

  @override
  String get achDescScore3000 => 'Tek oyunda 3.000 puan al';

  @override
  String get achTitleScore7500 => 'Amansız';

  @override
  String get achDescScore7500 => 'Tek oyunda 7.500 puan al';

  @override
  String get achTitleScore15000 => 'Zirve Avcısı';

  @override
  String get achDescScore15000 => 'Tek oyunda 15.000 puan al';

  @override
  String get achTitleScore35000 => 'Makine Beyin';

  @override
  String get achDescScore35000 => 'Tek oyunda 35.000 puan al';

  @override
  String get achTitleScore75000 => 'Ölümlülerin Ötesi';

  @override
  String get achDescScore75000 => 'Tek oyunda 75.000 puan al';

  @override
  String get achTitleScore250000 => 'Çeyrek Milyon';

  @override
  String get achDescScore250000 => 'Tek oyunda 250.000 puan al';

  @override
  String get achTitleBeyondTime => 'Zamanın Ötesinde';

  @override
  String get achDescBeyondTime => 'Tek oyunda 45 dakika hayatta kal';

  @override
  String get achTitleHourbound => 'Koca Bir Saat';

  @override
  String get achDescHourbound => 'Tek oyunda tam bir saat hayatta kal';

  @override
  String get achTitleSnakeDevotee => 'Yılana Adanmış';

  @override
  String get achDescSnakeDevotee => '2.500 oyun oyna';

  @override
  String get achTitleTenThousandClub => 'On Binler Kulübü';

  @override
  String get achDescTenThousandClub => '10.000 oyun oyna';

  @override
  String get achTitleZenVeteran => 'Zen Emektarı';

  @override
  String get achDescZenVeteran => 'Zen modunda 100 oyun bitir';

  @override
  String get achTitleSpeedVeteran => 'Hız Emektarı';

  @override
  String get achDescSpeedVeteran => 'Hız Mücadelesi\'nde 100 oyun bitir';

  @override
  String get achTitleMultifoodVeteran => 'Çoklu Yem Emektarı';

  @override
  String get achDescMultifoodVeteran => 'Çoklu Yem\'de 100 oyun bitir';

  @override
  String get achTitleTimeattackVeteran => 'Zamana Karşı Emektarı';

  @override
  String get achDescTimeattackVeteran => 'Zamana Karşı\'da 100 oyun bitir';

  @override
  String get achTitleSurvivalVeteran => 'Hayatta Kalma Emektarı';

  @override
  String get achDescSurvivalVeteran => 'Hayatta Kalma\'da 100 oyun bitir';

  @override
  String get achTitlePumInitiate => 'Çılgınlık Çaylağı';

  @override
  String get achDescPumInitiate => 'Güçlendirme Çılgınlığı\'nda 10 oyun bitir';

  @override
  String get achTitlePumVeteran => 'Çılgınlık Emektarı';

  @override
  String get achDescPumVeteran => 'Güçlendirme Çılgınlığı\'nda 100 oyun bitir';

  @override
  String get achTitlePerfectInitiate => 'Titiz';

  @override
  String get achDescPerfectInitiate => 'Kusursuz Oyun\'da 10 tur bitir';

  @override
  String get achTitlePerfectVeteran => 'Disiplin';

  @override
  String get achDescPerfectVeteran => 'Kusursuz Oyun\'da 100 tur bitir';

  @override
  String get achTitleZen10000 => 'Zen Taşması';

  @override
  String get achDescZen10000 => 'Zen modunda 10.000 puan al';

  @override
  String get achTitleSpeed5000 => 'Göz Açtırmaz';

  @override
  String get achDescSpeed5000 => 'Hız Mücadelesi\'nde 5.000 puan al';

  @override
  String get achTitleMultifood10000 => 'Sonsuz Büfe';

  @override
  String get achDescMultifood10000 => 'Çoklu Yem\'de 10.000 puan al';

  @override
  String get achTitleTimeattack5000 => 'Saatle Yarış';

  @override
  String get achDescTimeattack5000 => 'Zamana Karşı\'da 5.000 puan al';

  @override
  String get achTitlePum2000 => 'Tam Şarj';

  @override
  String get achDescPum2000 => 'Güçlendirme Çılgınlığı\'nda 2.000 puan al';

  @override
  String get achTitlePerfect1000 => 'Kusursuz Tur';

  @override
  String get achDescPerfect1000 => 'Kusursuz Oyun modunda 1.000 puan al';

  @override
  String get achTitleComboSingularity => 'Kombo Tekilliği';

  @override
  String get achDescComboSingularity => 'Tek oyunda 200x kombo yap';

  @override
  String get achTitleWorldSerpent => 'Dünya Yılanı';

  @override
  String get achDescWorldSerpent => 'Yılanını 750 uzunluğa ulaştır';

  @override
  String get achTitleLightspeed => 'Işık Hızı';

  @override
  String get achDescLightspeed => 'Tek oyunda 30. oyun seviyesine ulaş';

  @override
  String get achTitlePowerOverwhelming => 'Durdurulamaz Güç';

  @override
  String get achDescPowerOverwhelming => 'Toplamda 5.000 güçlendirme topla';

  @override
  String get achTitleGreedIsGood => 'Açgözlülük İyidir';

  @override
  String get achDescGreedIsGood => '25 Puan Çarpanı güçlendirmesi topla';

  @override
  String get achTitleTimeBender => 'Zamanı Büken';

  @override
  String get achDescTimeBender => '25 Ağır Çekim güçlendirmesi topla';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Toplamda 100.000 yem ye';

  @override
  String get achTitleLivingLegend => 'Yaşayan Efsane';

  @override
  String get achDescLivingLegend => 'Toplamda 50.000.000 puan biriktir';

  @override
  String get achTitlePerpetualMotion => 'Devridaim';

  @override
  String get achDescPerpetualMotion => '50 oyunluk seri (her biri 30 sn+)';

  @override
  String get achTitleImmaculate => 'Tertemiz';

  @override
  String get achDescImmaculate => '100 kusursuz oyun tamamla';

  @override
  String get achTitleFortnightFaithful => 'İki Haftanın Sadığı';

  @override
  String get achDescFortnightFaithful => 'Üst üste 14 gün oyna';

  @override
  String get achTitleSteadySnake => 'İstikrarlı Yılan';

  @override
  String get achDescSteadySnake => '100 oyunda 30 saniyeden uzun dayan';

  @override
  String get achTitleMarathonMonth => 'Maraton Ruhu';

  @override
  String get achDescMarathonMonth => '1.000 oyunda 30 saniyeden uzun dayan';

  @override
  String get achTitleLunchtimeLegend => 'Öğle Arası Efsanesi';

  @override
  String get achDescLunchtimeLegend =>
      '12.00 ile 14.00 arasında bir oyun bitir';

  @override
  String get achTitleVersusFirstWin => 'Rakip Sarsıldı';

  @override
  String get achDescVersusFirstWin => 'İlk Düello maçını kazan';

  @override
  String get achTitleVersusWins10 => 'Düello Müdavimi';

  @override
  String get achDescVersusWins10 => '10 Düello maçı kazan';

  @override
  String get achTitleVersusWins50 => 'Arena Şampiyonu';

  @override
  String get achDescVersusWins50 => '50 Düello maçı kazan';

  @override
  String get achTitleVersusHouse5 => 'Evin Misafiri';

  @override
  String get achDescVersusHouse5 => 'Ev sahibi yılanı 5 kez yen';

  @override
  String get achTitleVersusBeatExpert => 'Ev Kuralları';

  @override
  String get achDescVersusBeatExpert => 'Ev sahibi yılanı tam gücündeyken yen';

  @override
  String get achTitleVersusHumanWin => 'Dişli Rakip';

  @override
  String get achDescVersusHumanWin => 'Düelloda gerçek bir oyuncuyu yen';

  @override
  String get achTitleVersusBlowout => 'Hezimet';

  @override
  String get achDescVersusBlowout =>
      'Bir Düello maçını 50 puan veya daha fazla farkla kazan';

  @override
  String get achTitleCloseCall => 'Kıl Payı';

  @override
  String get achDescCloseCall => 'Son anda dönüp çarpmaktan kurtul';

  @override
  String get achTitleCloseCall25 => 'Kedi Refleksi';

  @override
  String get achDescCloseCall25 => 'Son anda 25 çarpmadan kurtul';

  @override
  String get achTitleCloseCall100 => 'Dokuz Canlı';

  @override
  String get achDescCloseCall100 => 'Son anda 100 çarpmadan kurtul';

  @override
  String get achTitleDoubleEscape => 'Çifte Kurtuluş';

  @override
  String get achDescDoubleEscape => 'Tek oyunda son anda 2 çarpmadan kurtul';

  @override
  String get achTitleThemeCollector3 => 'İç Mimar';

  @override
  String get achDescThemeCollector3 => '3 premium temaya sahip ol';

  @override
  String get achTitleThemeCollector6 => 'Galeri Sahibi';

  @override
  String get achDescThemeCollector6 => '6 premium temaya sahip ol';

  @override
  String get achTitleDressedUp => 'Jilet Gibi';

  @override
  String get achDescDressedUp => 'Kostüm ve iz takılıyken bir oyun bitir';

  @override
  String get achTitleSeasonalStyle => 'Mevsimlik Stil';

  @override
  String get achDescSeasonalStyle => 'Sınırlı süreli bir temayla oyun bitir';

  @override
  String get achTitleSeasonTier10 => 'Sezon Tırmanıcısı';

  @override
  String get achDescSeasonTier10 => 'Sezonda 10. kademeye ulaş';

  @override
  String get achTitleSeasonTier30 => 'Sezonun Zirvesi';

  @override
  String get achDescSeasonTier30 => 'Sezonda 30. kademeye ulaş';

  @override
  String get achTitleQuestSweep => 'Tam Tur';

  @override
  String get achDescQuestSweep =>
      'Bir haftadaki tüm haftalık görevleri tamamla';

  @override
  String get achTitleChristmasRun => 'Kar Tatili';

  @override
  String get achDescChristmasRun => 'Noel Günü bir oyun bitir';

  @override
  String get achTitleNewYearRun => 'Yeni Başlangıç';

  @override
  String get achDescNewYearRun => 'Yılın ilk günü bir oyun bitir';

  @override
  String get legalNoticePrefix => 'Oynayarak şunları kabul edersin: ';

  @override
  String get legalNoticeAnd => ' ve ';

  @override
  String get dayOneReminderTitle => 'Yılanın seni özledi 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Rekorun $score. Geçebilir misin?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Kısa bir tur? İlk rekorun seni bekliyor.';

  @override
  String get rvAteFoodUnknown => '🍎 Yem yendi';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Güçlendirme toplandı';

  @override
  String get boardTall => 'Uzun';

  @override
  String get boardTallDesc =>
      'Telefon ekranını doldurur — koşacak daha çok yer';

  @override
  String get boardTallPlus => 'Ekstra Uzun';

  @override
  String get boardTallPlusDesc => 'Telefon biçiminde daha büyük bir arena';

  @override
  String get mpErrReadyTimeout =>
      'Maç başlamadı — herkes hazır değildi. Tekrar denemek için Maç bul\'a dokun.';

  @override
  String get mpErrHostDidNotStart =>
      'Oda sahibi maçı başlatmadı. Tekrar denemek için Maç bul\'a dokun.';

  @override
  String get mpErrNoResult => 'Maç bitti ama sonucu bu cihaza ulaşmadı.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Hazır mısın? · ${seconds}sn';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Rakibinin hazır olması bekleniyor…';

  @override
  String get gameDirectionalPad => 'Yön tuşları';

  @override
  String get gamePauseGame => 'Duraklat';

  @override
  String get gameResumeGame => 'Devam et';

  @override
  String get gameLeaveMatch => 'Maçtan çık';

  @override
  String get gameSteerUp => 'Yukarı dön';

  @override
  String get gameSteerDown => 'Aşağı dön';

  @override
  String get gameSteerLeft => 'Sola dön';

  @override
  String get gameSteerRight => 'Sağa dön';

  @override
  String get mpTurnBlocked => 'Engellendi';

  @override
  String get insHudPause => 'Duraklat';

  @override
  String get insHudPauseDesc =>
      'Duraklat veya devam et — oyun ekranının sağ üstünde';

  @override
  String get insDpad => 'Ekrandaki Yön Tuşları';

  @override
  String get insDpadDesc => 'Dört ok düğmesi, her yön için bir tane';

  @override
  String get insControlsNote =>
      'Kontrollerini ve boyutunu Ayarlar → Kontroller\'den ya da tur sırasında duraklatma menüsünden seç.';

  @override
  String get insVersus => 'Düello';

  @override
  String get insVersusOnline => 'Online 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Klasik kurallar, iki yılan, tek tahta, gerçek zamanlı';

  @override
  String get insVersusQuick => 'Hızlı Maç';

  @override
  String get insVersusQuickDesc => 'Sana otomatik olarak rakip bulur';

  @override
  String get insVersusRoom => 'Özel Oda';

  @override
  String get insVersusRoomDesc =>
      'Oda oluşturup kodu paylaş ya da arkadaşının odasına katıl';

  @override
  String get homeVersusCta => 'DÜELLO';

  @override
  String get homeVersusSubtitle =>
      '1v1 Klasik · Hızlı maç ya da arkadaş daveti';

  @override
  String get hwVersusTitle => 'Başkasıyla oyna';

  @override
  String get hwVersusMsg =>
      'Düello, online 1v1 Klasik maçtır. Hızlı Maç sana rakip bulur; istersen özel oda oluşturup arkadaşını davet et.';

  @override
  String get hwHelpTitle => 'Başka bir şey mi?';

  @override
  String get hwHelpMsg =>
      'Ayarlar, kupalar, tekrarlar, turnuvalar, arkadaşlar ve kurallar: hepsi bu çarkın arkasında.';

  @override
  String get insOnPhone => 'Bu cihazda';

  @override
  String get insOnKeyboard => 'Klavyede';

  @override
  String get insSwipe => 'Kaydır';

  @override
  String get insSwipeDesc =>
      'Ekranın herhangi bir yerinde yukarı, aşağı, sola veya sağa kaydır';

  @override
  String get insFoodNote =>
      'Yemler rastgele çıkar. Ne kadar nadirse o kadar değerlidir.';

  @override
  String get insGoldenApple => 'Altın Elma';

  @override
  String get insGoldenAppleDesc => '100 puan · saniyeler içinde kaybolur';

  @override
  String get insDietBerry => 'Diyet Meyve';

  @override
  String get insDietBerryDesc => '5 puan · seni 3 kısaltır';

  @override
  String get rvAteGoldenApple => '✨ Altın elma!';

  @override
  String get rvAteDietBerry => '🫐 Diyet meyve: 3 kısaldı';

  @override
  String get insCombos => 'KOMBO';

  @override
  String get insCombosBody =>
      'Kombo yapmak için yemeye devam et: art arda 5 lokma ×1,5, 10 lokma ×2, 20 lokma ×3 puan verir. Altı saniye yemezsen sıfırlanır (Zen Modu\'nda asla).';

  @override
  String get insPowerUps => 'GÜÇLENDİRME';

  @override
  String get insPowerUpsBody =>
      'Arada bir tahtada belirir. Üzerinden geç, hemen etki eder.';

  @override
  String get insModes => 'OYUN MODLARI';

  @override
  String get insModesNote =>
      'Hepsi ücretsiz. Ana ekranda ◀ ▶ ile mod değiştir.';

  @override
  String get settingsSectionYourGame => 'OYUNUN';

  @override
  String get settingsStatisticsSubtitle => 'Oynadığın her tur, tek tek sayıldı';

  @override
  String get settingsReplaysSubtitle => 'Kayıtlı turlarını yeniden izle';

  @override
  String get updateAvailableTitle => 'Güncelleme var';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version App Store\'da. En yeni özellikler ve düzeltmeler için güncelle.';
  }

  @override
  String get updateRequiredTitle => 'Güncelleme gerekli';

  @override
  String get updateRequiredBody =>
      'Snake Classic\'in bu sürümü artık desteklenmiyor. Oynamaya devam etmek için lütfen App Store\'dan güncelle.';

  @override
  String get updateActionUpdate => 'Güncelle';

  @override
  String get updateActionLater => 'Sonra';

  @override
  String get updateOpenStoreFailed => 'App Store açılamadı';

  @override
  String get updateRequiredBodyPlay =>
      'Snake Classic\'in bu sürümü artık desteklenmiyor. Oynamaya devam etmek için lütfen Google Play\'den güncelle.';

  @override
  String get updateOpenPlayFailed => 'Google Play açılamadı';

  @override
  String get lbHomeHint => 'YILANI BİR BLOĞA SÜR. YA DA DOKUN. YARGILAMAYIZ.';

  @override
  String get lbDailyAllFed => 'HEPSİ DOYDU. YARIN YİNE GEL.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MOD $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'REKORUN';

  @override
  String get lbPlay => 'OYNA';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'DÜELLO';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · reyting $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'GÜNLÜK $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return '$time sonra yenilenir · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SEZON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün kaldı',
      one: '$days gün kaldı',
    );
    return 'Kademe $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'SIRALAMA';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · yükselişte';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'En iyi tur: $score';
  }

  @override
  String get lbHomeStore => 'MAĞAZA';

  @override
  String get lbHomeStoreSub => 'Kostümler, temalar, izler';

  @override
  String get lbHomeProfile => 'PROFİL';

  @override
  String get lbHomeMenu => 'MENÜ';

  @override
  String get lbTipLabel => 'İPUCU';

  @override
  String get lbTip1 => 'Duvar yerinden oynamaz. Sen oynarsın.';

  @override
  String get lbTip2 => 'Kombolar 6 saniye sonra söner. Yemeye devam et.';

  @override
  String get lbTip3 => 'Zen modunda duvar yok. Ama yine sen varsın.';

  @override
  String get lbTip4 => 'Kolay turlar liderlik tablosuna girmez. Ayıp değil.';

  @override
  String get lbTip5 => 'Bonus yem 25, özel yem 50 puan. Açgözlülük bedava.';

  @override
  String get lbTip6 => 'Erken kaydır. Yılan ani hareketleri sevmez.';

  @override
  String get lbTip7 => 'Kusursuz Oyun: aynı kareye iki kez basma. Bol şans.';

  @override
  String get lbTip8 => 'Pro oyuncular ücretsiz canlanır. Bizden söylemesi.';

  @override
  String lbSplashStatus(String pct) {
    return 'ELMALAR ISINIYOR… %$pct';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · HİÇBİR YILAN ZARAR GÖRMEDİ';
  }

  @override
  String get lbSetupTitle => 'HAZIRLIK';

  @override
  String get lbSetupSubtitle =>
      'Zehrini seç. Tüm modlar ücretsiz. Sonsuza dek.';

  @override
  String get lbSetupMode => 'MOD';

  @override
  String lbSetupModesAside(String count) {
    return '$count MOD · 0 ÖDEME DUVARI';
  }

  @override
  String get lbSetupBoard => 'TAHTA';

  @override
  String get lbSetupDifficulty => 'ZORLUK';

  @override
  String get lbSetupLoadout => 'EKİPMAN';

  @override
  String get lbSetupGet => 'AL';

  @override
  String get lbBoardTall => 'UZUN';

  @override
  String get lbModeLineClassic => 'Duvarlar ısırır.';

  @override
  String get lbModeLineZen => 'Duvar yok. Sadece huzur.';

  @override
  String get lbModeLineSpeed => 'Hızlı. Sonra daha hızlı.';

  @override
  String get lbModeLineMultiFood => 'Büfe açıldı.';

  @override
  String get lbModeLineSurvival => '3 can. Dikkatli harca.';

  @override
  String get lbModeLineTimeAttack => '3 dakika. Hepsini ye.';

  @override
  String get lbModeLinePowerUp => 'Güçlendirme. Hem de bolca.';

  @override
  String get lbModeLinePerfect => 'Aynı yere iki kez basma.';

  @override
  String get lbDiffEasyLine => 'antrenman · sıralama dışı';

  @override
  String get lbDiffNormalLine => 'klasik tempo';

  @override
  String get lbDiffHardLine => 'gösterişçilere';

  @override
  String lbComboWarm(String mult) {
    return '×$mult ISINDI';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult SICAK · YEMEYE DEVAM';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult ALEV ALDI';
  }

  @override
  String get lbComboDecay => 'BİR ŞEY YE. HEMEN.';

  @override
  String get lbComboBroken => 'kombo bitti. olur böyle.';

  @override
  String lbLevelUp(String level) {
    return 'SV $level · DAHA HIZLI';
  }

  @override
  String lbLevelShort(String level) {
    return 'SV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'YENİLMEZ · $secs sn';
  }

  @override
  String get lbPowerInvincibleLine => 'duvarlar artık sadece bir öneri';

  @override
  String lbPowerSpeed(String secs) {
    return 'HIZ · $secs sn';
  }

  @override
  String get lbPowerSpeedLine => 'sıkı tutun';

  @override
  String lbPowerSlow(String secs) {
    return 'AĞIR ÇEKİM · $secs sn';
  }

  @override
  String get lbPowerSlowLine => 'tadını çıkar';

  @override
  String lbPowerScore(String secs) {
    return '2× PUAN · $secs sn';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MIKNATIS $secs sn';
  }

  @override
  String get lbRewindReady => 'GERİ SARMA HAZIR';

  @override
  String perkLevelReached(int level) {
    return '$level. seviyedesin';
  }

  @override
  String get perkPickTitle => 'BİRİNİ SEÇ';

  @override
  String get perkShield => 'İkinci nefes';

  @override
  String get perkShieldDesc => 'Bir sonraki çarpmanda oyun 2 saniye geri sarar';

  @override
  String get perkSlow => 'Yavaşla';

  @override
  String get perkSlowDesc => '20 saniye ağır çekim';

  @override
  String get perkDouble => 'Çift puan';

  @override
  String get perkDoubleDesc => '20 saniye 2× puan';

  @override
  String get perkMagnetDesc =>
      '20 saniye boyunca yakındaki yemleri ağzına çeker';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name BİTİYOR · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SANİYE. SORUMLU ŞEKİLDE PANİKLE.';

  @override
  String lbLifeLost(String left) {
    return '1 CAN GİTTİ · $left KALDI';
  }

  @override
  String lbHudLen(String len) {
    return 'BOY $len';
  }

  @override
  String get lbScoreLabel => 'PUAN';

  @override
  String get lbTurnLeft => 'SOLA DÖN';

  @override
  String get lbTurnRight => 'SAĞA DÖN';

  @override
  String get lbSwipeToSteer => 'YÖN İÇİN KAYDIR';

  @override
  String get lbPauseTitle => 'MOLA';

  @override
  String get lbPauseLine => 'Elma bekler. Herhalde.';

  @override
  String get lbResume => 'DEVAM ET';

  @override
  String get lbResumeSub => '3 · 2 · 1, SONRA BAŞLA';

  @override
  String get lbRestart => 'BAŞTAN AL';

  @override
  String get lbRestartSub => 'aynı mod';

  @override
  String get lbPauseSettings => 'AYARLAR';

  @override
  String get lbPauseSettingsSub => 'kontroller · ses';

  @override
  String get lbQuit => 'MENÜYE DÖN';

  @override
  String get lbQuitSub => 'tur burada biter';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'ŞU ANA DEK · $score PUAN · BOY $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'GÜM!';

  @override
  String lbCrashWall1(String len) {
    return '$len uzunluktayken duvarı öptün.';
  }

  @override
  String get lbCrashWall2 => 'Önce duvar oradaydı.';

  @override
  String get lbCrashWall3 => 'Duvarlar: ezelden beri yenilgisiz.';

  @override
  String get lbCrashWallScore => 'DUVAR: 1 · SEN: 0';

  @override
  String get lbCrashSelfTitle => 'AH!';

  @override
  String get lbCrashSelf1 => 'Kendini ısırdın. Neden?';

  @override
  String get lbCrashSelf2 => 'Kuyruk: belli ki lezzetli.';

  @override
  String get lbCrashSelf3 => 'Kendini yeme vakası.';

  @override
  String get lbCrashTimeTitle => 'SÜRE!';

  @override
  String get lbCrashTime1 => 'Süre bitti. Elmalar kaçtı.';

  @override
  String lbCrashTime2(String food) {
    return 'Üç dakika, $food elma. Saygılar.';
  }

  @override
  String get lbCrashStepTitle => 'BASTIN.';

  @override
  String get lbCrashStep1 => 'Kendi yoluna bastın. Kusursuz Oyun affetmez.';

  @override
  String get lbCrashQuitTitle => 'KAÇTIN.';

  @override
  String get lbCrashQuit1 => 'Turu sen bitirdin. Biz bir şey görmedik.';

  @override
  String get lbCrashGeneric => 'Oyun bitti.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'İKİNCİ BİR ŞANS?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Uzunluğun ($len) ve $score puanın kalsın.';
  }

  @override
  String get lbReviveWatch => 'REKLAM İZLE · ÜCRETSİZ';

  @override
  String lbRevivePay(String cost) {
    return '$cost¢ ÖDE';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'sende $coins';
  }

  @override
  String get lbReviveDecline => 'YOK, PUANIMI GÖSTER';

  @override
  String get lbRevivePro => 'CANLAN · PRO İLE ÜCRETSİZ';

  @override
  String get lbReviveProHint =>
      'Pro oyuncular ücretsiz canlanır. Bizden söylemesi.';

  @override
  String get lbGoBest => 'EN İYİ';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'çok yakındı. (pek değil.)';

  @override
  String get lbGoNewBest => 'YENİ REKOR!';

  @override
  String get lbGoNewBestLine => 'Bunu çerçevelet.';

  @override
  String lbGoRun(String run) {
    return '$run. TUR';
  }

  @override
  String get lbGoChartTitle => 'TURUN, BOYDAN BOYA';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food YEM · ZİRVE ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 SÜTUN = 1 YEM · UZUNU DAHA LEZZETLİ';

  @override
  String get lbGoNoBites => 'Bu turda yem yok. Grafik ilk lokmayla başlar.';

  @override
  String get lbAgain => 'BİR DAHA';

  @override
  String get lbGoContinue => 'DEVAM ET';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ veya reklam · boy $len kalır';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'Pro ile ücretsiz · boy $len kalır';
  }

  @override
  String get lbGoRevive => 'CANLAN';

  @override
  String get lbGoReviveWatchAd => 'REKLAM İZLE';

  @override
  String lbGoReviveOrCoins(String cost) {
    return '$cost¢ ile';
  }

  @override
  String get lbGoReviveFreePro => 'ÜCRETSİZ · PRO';

  @override
  String get lbGoReviveTimedOut => 'SÜRE DOLDU';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ KAZANDIN';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready görev hazır · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'henüz alınacak ödül yok · oynamaya devam';

  @override
  String get lbClaim => 'AL';

  @override
  String get lbGoDoubleCoins => '2× JETON · REKLAM';

  @override
  String get lbGoWatchReplay => 'TEKRARI İZLE';

  @override
  String get lbHome => 'MENÜ';

  @override
  String get lbDailyTitle => 'GÜNLÜK';

  @override
  String get lbDailySubtitle => 'Günde üç atıştırmalık. Doktor tavsiyesi.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done/$total TAMAM';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'seri: $days gün',
      one: 'seri: $days gün',
    );
    return '$_temp0 · $time sonra yenilenir';
  }

  @override
  String lbResetsIn(String time) {
    return '$time sonra yenilenir';
  }

  @override
  String get lbClaimAll => 'HEPSİNİ AL';

  @override
  String get lbClaimAllDouble => 'HEPSİNİ AL ×2';

  @override
  String get lbClaimAllDoubleLine => 'bir kısa reklam, iki kat ganimet';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'HAFTALIK GÖREVLER · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'büyük ganimet pazar günü geliyor';

  @override
  String get lbWeeklyTitle => 'HAFTALIK';

  @override
  String get lbWeeklySubtitle => 'Daha büyük lokmalar. Bitirmek için yedi gün.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'OYNA: $mode';
  }

  @override
  String get lbTrophiesTitle => 'KUPALAR';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked/$total. Kalan $locked kupa seni yargılıyor.';
  }

  @override
  String get lbFilterAll => 'HEPSİ';

  @override
  String lbFilterUnlocked(String count) {
    return 'AÇILAN $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'KİLİTLİ $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '%$pct TAMAM · $claimed ALINDI · $waiting BEKLİYOR';
  }

  @override
  String get lbClaimed => 'ALINDI';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'SEZON';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün kaldı',
      one: '$days gün kaldı',
    );
    return '$season · $_temp0. İyi değerlendir.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · sezon bitti. Yenisi geliyor.';
  }

  @override
  String get lbTier => 'KADEME';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PRO YOLU';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP · KADEME $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'SIRADAKİ · KADEME $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kademe kaldı. Daha hızlı ye.',
      one: '$n kademe kaldı. Daha hızlı ye.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n KADEME',
      one: '$n KADEME',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · REKLAM İZLE';
  }

  @override
  String get lbYouAreHere => 'BURADASIN';

  @override
  String get lbFree => 'ÜCRETSİZ';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'SIRALAMA';

  @override
  String get lbRanksSubtitle =>
      'En iyi tek turuna göre sıralanırsın. Baskı yok.';

  @override
  String get lbTabGlobal => 'KÜRESEL';

  @override
  String get lbTabWeekly => 'HAFTALIK';

  @override
  String get lbTabFriends => 'ARKADAŞ';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · SEN · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'SEN · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$leader $gap puan önde. Daha çok atıştır.';
  }

  @override
  String get lbRanksLeader => 'Bir numarasın. Herkes senin peşinde.';

  @override
  String get lbRanksEasyOnly =>
      'Kolay turlar sıralamaya girmez. Normal seni bekliyor.';

  @override
  String get lbRanksOffline =>
      'Sıralama için internet lazım. Yılanın için değil.';

  @override
  String get lbRanksEmpty => 'Henüz kimse yok. İlk sen ol.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tur',
      one: '$n tur',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFİL';

  @override
  String get lbProfileSubtitle => 'Rakamlarla yılanın.';

  @override
  String get lbFunFact => 'İLGİNÇ BİLGİ';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies turta',
      one: '$pies turta',
    );
    return '$apples elma yendi. Yaklaşık $_temp0 eder.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0 süründün. Su içmeyi unutma.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups güçlendirme',
      one: '$powerups güçlendirme',
    );
    return '$_temp0 kaptın. Açgözlüsün, bayıldık.';
  }

  @override
  String get lbSynced => 'İLERLEME EŞİTLENDİ';

  @override
  String get lbSyncedLine => 'Çevrimdışı mısın? Yine de oyna. Sonra eşitleriz.';

  @override
  String get lbSyncPending => 'EŞİTLEME BEKLİYOR';

  @override
  String get lbGuest => 'MİSAFİR OYNUYORSUN';

  @override
  String get lbGuestLine => 'Bu yılan hep seninle kalsın diye bir hesap bağla.';

  @override
  String lbSignedInWith(String provider) {
    return 'BAĞLI · $provider';
  }

  @override
  String get lbStatBest => 'EN İYİ';

  @override
  String get lbStatGames => 'OYUN';

  @override
  String get lbStatPlayTime => 'OYUN SÜRESİ';

  @override
  String get lbStatAverage => 'ORT.';

  @override
  String get lbStatFood => 'YENEN YEM';

  @override
  String get lbStatPowerups => 'GÜÇLENDİRME';

  @override
  String get lbStats => 'İSTATİSTİK';

  @override
  String get lbReplays => 'TEKRARLAR';

  @override
  String get lbFriends => 'ARKADAŞ';

  @override
  String get lbTrophies => 'KUPALAR';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'MAĞAZA';

  @override
  String get lbStoreSubPro => 'Reklam yok. Tarz bol. Karar senin.';

  @override
  String get lbStoreSubCoins => 'Sabırsızlar için jeton.';

  @override
  String get lbStoreSubThemes => 'Yeni tahta, aynı kötü alışkanlıklar.';

  @override
  String get lbStoreSubSkins => 'Aynı yılan. Çok daha havalı.';

  @override
  String get lbStoreSubTrails => 'Ardında iz bırak.';

  @override
  String get lbStoreSubPowerups => 'Minik hileler. Tamamen yasal.';

  @override
  String get lbSnakeCoins => 'YILAN JETONU';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ ÜCRETSİZ';
  }

  @override
  String get lbFreeCoinsLine => 'kısa bir reklam izle';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Reklam yok. Tek bir tane bile. Asla.';

  @override
  String get lbProPerkRevive => 'Her turda bir ücretsiz canlanma';

  @override
  String lbProPerkThemes(String count) {
    return 'Resim gibi $count dünyanın hepsinde oyna';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return '$skins kostüm ve $trails izden istediğini tak';
  }

  @override
  String get lbProPerkCoins => 'Jeton mağazası hedeflerine iki kat hızlı ulaş';

  @override
  String get lbMonthly => 'AYLIK';

  @override
  String get lbYearly => 'YILLIK';

  @override
  String get lbPerMonth => 'aylık';

  @override
  String get lbGoPro => 'PRO\'YA GEÇ';

  @override
  String get lbProActive => 'PRO AKTİF';

  @override
  String get lbProActiveLine => 'Yılana destek olduğun için sağ ol.';

  @override
  String get lbStoreFooter =>
      'Fiyatlar uygulama mağazandan gelir. İstediğin zaman iptal et.';

  @override
  String get lbRestorePurchases => 'ALIMLARI GERİ YÜKLE';

  @override
  String get lbRestoreAccountHint =>
      'Birden fazla hesabın mı var? Satın alımlar, yapıldıkları hesapta kalır. Geri yüklemek için o hesapla giriş yap.';

  @override
  String get settingsRestoreSubtitle => 'Satın aldığın hesapla giriş yap';

  @override
  String get purchaseOtherAccountTitle => 'Başka bir hesapta alınmış';

  @override
  String get purchaseOtherAccountBody =>
      'Bu satın alma, farklı bir Snake Classic hesabına giriş yapmışken yapılmış ve o hesapta kalıyor. Birden fazla hesabın varsa satın alırken kullandığın hesapla giriş yap.';

  @override
  String lbBuyPrice(String price) {
    return 'SATIN AL · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'SATIN AL · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'Pro ile ücretsiz';

  @override
  String get lbEquipped => 'TAKILI';

  @override
  String get lbEquip => 'TAK';

  @override
  String get lbSkinTagGolden => 'Zengin. Ünlü. Biraz da kibirli.';

  @override
  String get lbSkinTagFire => 'Dokunma, yanarsın.';

  @override
  String get lbSkinTagIce => 'Baskı altında bile buz gibi.';

  @override
  String get lbSkinTagElectric => 'Çarpıcı derecede hızlı.';

  @override
  String get lbSkinTagRainbow => 'Hepsi. Aynı anda.';

  @override
  String get lbSkinTagNeon => 'Uzaydan bile görünür.';

  @override
  String get lbSkinTagShadow => 'Bir var, bir yok.';

  @override
  String get lbSkinTagGalaxy => 'İçinde âlemler var.';

  @override
  String get lbSkinTagCrystal => 'Dikkat, kırılır.';

  @override
  String get lbSkinTagCosmic => 'Koca evrenin enerjisi.';

  @override
  String get lbSkinTagDragon => 'Resmî olarak ejderha değil.';

  @override
  String get lbSettingsTitle => 'AYARLAR';

  @override
  String get lbSettingsSubtitle => 'İçine sinene kadar ayarla.';

  @override
  String get lbControls => 'KONTROLLER';

  @override
  String get lbCtrlSwipe => 'KAYDIR';

  @override
  String get lbCtrlSwipeSub => 'her yerde';

  @override
  String get lbCtrlDpad => 'TUŞLAR';

  @override
  String get lbCtrlDpadSub => '4 ok';

  @override
  String get lbCtrlTurn => 'DÖNÜŞ';

  @override
  String get lbCtrlTurnSub => 'sol · sağ';

  @override
  String get lbCtrlStick => 'JOYSTICK';

  @override
  String get lbCtrlStickSub => 'serbest';

  @override
  String get lbCtrlTagSwipe => 'Klasik';

  @override
  String get lbCtrlTagDpad => 'Hassas';

  @override
  String get lbCtrlTagTurn => 'Rahat';

  @override
  String get lbCtrlTagStick => 'Geliştiricinin favorisi';

  @override
  String get gameJoystickHintDetail => 'Yukarı, aşağı, sola veya sağa kaydır';

  @override
  String get lbGameplay => 'OYNANIŞ';

  @override
  String get lbMode => 'MOD';

  @override
  String get lbBoard => 'TAHTA';

  @override
  String get lbDifficulty => 'ZORLUK';

  @override
  String get lbCrashReplay => 'ÇARPMA TEKRARI';

  @override
  String get lbCrashReplaySub => 'ne kadar yüzüne vuralım';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'YÜKSEK YENİLEME HIZI';

  @override
  String get settingsHighRefreshUnavailable => 'bu ekranda kullanılamıyor';

  @override
  String get lbTheme => 'TEMA';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free ÜCRETSİZ · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'SES VE HİS';

  @override
  String get lbSoundFx => 'SES EFEKTLERİ';

  @override
  String get lbSoundFxSub => 'çıtır çıtır, tam kıvamında';

  @override
  String get lbMusic => 'MÜZİK';

  @override
  String get lbHaptics => 'TİTREŞİM';

  @override
  String get lbHapticsSub => 'her lokmada minik bir titreşim';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'yağ gibi akıcı (telefonun öyleyse)';

  @override
  String get lbReplayTutorial => 'EĞİTİMİ TEKRARLA';

  @override
  String get lbPrivacy => 'GİZLİLİK';

  @override
  String get lbVersusTitle => 'DÜELLO';

  @override
  String get lbVersusSubtitle =>
      'Gerçek insanlar. Gerçek yılanlar. Gerçek hesaplaşma.';

  @override
  String get lbWins => 'GALİBİYET';

  @override
  String get lbLosses => 'YENİLGİ';

  @override
  String get lbDraws => 'EŞİTLİK';

  @override
  String get lbRating => 'REYTİNG';

  @override
  String get lbQuickMatch => 'HIZLI MAÇ';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klasik. Sana saniyeler içinde rakip buluruz.';

  @override
  String get lbFindMatch => 'MAÇ BUL';

  @override
  String lbSearching(String secs) {
    return 'RAKİP KOKUSU ALINIYOR… ${secs}s';
  }

  @override
  String get lbCancel => 'İPTAL';

  @override
  String get lbGotCode => 'KODUN VAR MI?';

  @override
  String get lbGotCodeLine =>
      'Altı harf. Büyük küçük fark etmez. Dostluk edebilir.';

  @override
  String get lbCreateRoom => 'ODA OLUŞTUR';

  @override
  String get lbCreateRoomLine => 'Arkadaşını davet et. Ya da dost düşmanını.';

  @override
  String get lbHouseSnake =>
      'Online cesur kimse yok mu? 15 sn sonra ev sahibi yılan katılır. Laf atmaz.';

  @override
  String get lbTournamentsLive => 'TURNUVALAR · CANLI';

  @override
  String get lbTournamentsLine => 'Bronz ücretsiz · Gümüş ve Altın girişler';

  @override
  String get lbRoomTitle => 'ODA';

  @override
  String get lbRoomSubtitle => 'Kodu paylaş. Heyecanla bekle.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'OYUNCU $count/$max';
  }

  @override
  String get lbYou => 'SEN';

  @override
  String get lbRival => 'RAKİP';

  @override
  String get lbWaitingYou => 'BEKLİYOR · hazıra dokun, kahraman';

  @override
  String get lbWaiting => 'BEKLİYOR';

  @override
  String get lbReadyThem => 'HAZIR · tehditkâr tehditkâr esniyor';

  @override
  String get lbReadyYou => 'HAZIR · çelik gibi sinir';

  @override
  String get lbReadyCheck => 'HAZIR MISIN?';

  @override
  String get lbReady => 'HAZIR';

  @override
  String get lbLeaveRoom => 'ODADAN ÇIK';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'CANLI';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival $gap puan önde. Ayıp ama.';
  }

  @override
  String lbMatchAhead(String gap) {
    return '$gap puan öndesin. Havalara girme.';
  }

  @override
  String get lbMatchTied => 'Tam berabere. Bir şeyler ye.';

  @override
  String get lbVictory => 'ZAFER';

  @override
  String lbVictoryLine(String rival) {
    return 'Kazandın. $rival geride kaldı.';
  }

  @override
  String get lbDefeat => 'YENİLGİ';

  @override
  String lbDefeatLine(String rival) {
    return 'Bu maç $rival için.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'İki yılan da çarptı. Rakibin puanla kazandı.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival artık hiç çekilmez.';
  }

  @override
  String get lbDraw => 'BERABERE';

  @override
  String get lbDrawLine => 'Kusursuz denge. Rövanş?';

  @override
  String get lbVersusFooterVictory =>
      'Her galibiyet, savunulmayı bekleyen bir unvandır.';

  @override
  String get lbVersusFooterDraw =>
      'Her beraberlik, bozulmayı bekleyen bir eşitliktir.';

  @override
  String get lbVersusFooterDefeat => 'Her yenilgi, bekleyen bir rövanştır.';

  @override
  String get lbFinal => 'BİTTİ';

  @override
  String get lbMatchOver => 'Maç bitti.';

  @override
  String get lbLength => 'UZUNLUK';

  @override
  String get lbSurvived => 'DAYANDIĞIN';

  @override
  String get lbRematch => 'RÖVANŞ';

  @override
  String get lbBackToLobby => 'LOBİYE DÖN';

  @override
  String get lbAdBreak => 'REKLAM ARASI';

  @override
  String lbAdBreakLine(String coins) {
    return 'Şimdi bir reklam var. $coins jeton için hepsini izler misin?';
  }

  @override
  String get lbAdBreakLine2 => 'Ya da jetonsuz kısa bir reklam seç.';

  @override
  String lbAdStartsIn(String secs) {
    return '$secs SN SONRA BAŞLAR · YA DA KISA REKLAM';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return 'BİTİNCE +$coins¢';
  }

  @override
  String get lbWatchNow => 'ŞİMDİ İZLE';

  @override
  String get lbShortAd => 'KISA REKLAM';

  @override
  String get lbAdBackHint => 'Geri hareketi de kısa reklamı seçer.';

  @override
  String get lbAdStarting => 'REKLAM BAŞLIYOR…';

  @override
  String get lbNoAdNow => 'Şu anda reklam yok. Birazdan tekrar dene.';

  @override
  String get lbServerDown =>
      'Sunucularımız duvara tosladı. İlerlemen bu telefonda güvende.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · gerçek rakipler';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ödül seni bekliyor',
      one: '$count ödül seni bekliyor',
    );
    return 'Kademe $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Her turda XP kazan';

  @override
  String get lbMenuHowToPlay => 'NASIL OYNANIR';

  @override
  String get lbMenuTournaments => 'TURNUVALAR';

  @override
  String get lbMenuAbout => 'HAKKINDA';

  @override
  String get lbMenuHowToPlaySub => 'Kontrol, mod, güçlendirme';

  @override
  String get lbMenuAboutSub => 'sürüm, künye, yasal';

  @override
  String get lbMenuFriendsSub => 'Rakip ekle, kim online gör';

  @override
  String get lbMenuTrophiesSub => 'Açılacak başarımlar';

  @override
  String get lbLoadFailedTitle => 'Yüklenemedi';

  @override
  String get lbLoadFailedLine =>
      'Bağlantını kontrol edip tekrar dene. İlerlemen bu telefonda güvende.';

  @override
  String get lbSetupLoadoutNone => 'DOKUNUP BİRİNİ SEÇ';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name HAZIR';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'HAZIR · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Misafirler oynayabilir ve ilerlemeyi cihazda saklayabilir, ama satın alma yapamaz. Abone olmak veya satın almak istediğinde Apple, Google veya e-posta ile giriş yap.';

  @override
  String get lbGuestNoteNoApple =>
      'Misafirler oynayabilir ve ilerlemeyi cihazda saklayabilir, ama satın alma yapamaz. Abone olmak veya satın almak istediğinde Google veya e-posta ile giriş yap.';

  @override
  String get lbAuthLegalTitle => 'GİZLİLİK + KOŞULLAR';

  @override
  String get lbConsentTitle => 'KOŞULLAR GÜNCELLENDİ';

  @override
  String get lbEmailTitle => 'E-POSTA';

  @override
  String get lbEmailLinkTitle => 'İLERLEMENİ KAYDET';

  @override
  String get lbUsernameTitle => 'ADINI SEÇ';

  @override
  String get lbShowPassword => 'Şifreyi göster';

  @override
  String get lbHidePassword => 'Şifreyi gizle';

  @override
  String get lbSignedIn => 'GİRİŞ YAPILDI';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-POSTA';

  @override
  String get lbStatsSubtitle => 'Her tur sayıldı. Kötü olanlar bile.';

  @override
  String get lbTrendUp => 'YÜKSELİŞ';

  @override
  String get lbTrendDown => 'DÜŞÜŞ';

  @override
  String get lbTrendFlat => 'SABİT';

  @override
  String get lbReplaysSubtitle => 'Bu cihazda saklanır. Hiçbir yere yüklenmez.';

  @override
  String get lbReplayTitle => 'TEKRAR';

  @override
  String get lbReplayEnded => 'BİTTİ';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'DURDUR';

  @override
  String get lbReplayPrevFrame => 'ÖNCEKİ KARE';

  @override
  String get lbReplayNextFrame => 'SONRAKİ KARE';

  @override
  String get lbFriendsSubtitle => 'Tanıdığın yılanlar. Yeneceğin rakipler.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}g ${h}sa';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days GÜNLÜK SERİ',
      one: '$days GÜNLÜK SERİ',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PUAN';
  }

  @override
  String get lbRefresh => 'YENİLE';

  @override
  String get lbRouteErrorTitle => 'İZ KAYBOLDU';

  @override
  String get lbRouteErrorBody => 'Bu ekran, oyunun bu sürümünde yok.';

  @override
  String get lbRouteErrorHome => 'ANA EKRANA DÖN';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'HAREKET VE TUŞLAR';

  @override
  String get lbCtrlReferenceSub => 'her kaydırma ve tuş ne işe yarar';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, kilitli';
  }

  @override
  String get lbLanguageRow => 'UYGULAMA DİLİ';

  @override
  String get lbPerYearBestValue => 'yıllık · en avantajlı';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'yıllık\nayda $perMonth';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PRO İNDİRİMİ: %$percent';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Bitiş: $date. Planın indirimli fiyattan yenilenir.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−%$percent';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro\'da %$percent indirim';
  }

  @override
  String storeSavePercent(int percent) {
    return '%$percent TASARRUF';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days gün ücretsiz, sonra $price$period. Deneme bitmeden iptal edersen ücret alınmaz.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, otomatik yenilenir. İstediğin zaman iptal et.';
  }

  @override
  String get lbProAlsoIncluded => 'BUNLAR DA DAHİL';

  @override
  String get lbFreeTrack => 'ÜCRETSİZ YOL';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. İyi değerlendir.';
  }

  @override
  String get lbEndsIn => 'KALAN SÜRE';

  @override
  String get lbStartsIn => 'BAŞLAMAYA';

  @override
  String get dfTitle => 'Oyun sana nasıl geliyor?';

  @override
  String get dfBody => '1 ile 5 arasında puan ver. Yorum isteğe bağlı.';

  @override
  String get dfLow => 'Beğenmedim';

  @override
  String get dfHigh => 'Bayıldım';

  @override
  String dfRatingOption(int rating) {
    return '$rating / 5';
  }

  @override
  String get dfFixFirst => 'Önce neyi düzeltelim? (isteğe bağlı)';

  @override
  String get dfTooHard => 'Çok zor';

  @override
  String get dfCommentLabel => 'Yorum (isteğe bağlı)';

  @override
  String get dfSend => 'Gönder';

  @override
  String get dfNotNow => 'Sonra';

  @override
  String get dfThanks => 'Sağ ol — bu gerçekten yardımcı.';

  @override
  String get lbHomeFreePowerUp => 'GÜÇLENDİRME';

  @override
  String get lbHomeFreePowerUpSub => 'ücretsiz · kısa reklam';

  @override
  String get lbHomePowerUps => 'GÜÇLENDİRME';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count tane var · birini seç';
  }

  @override
  String get controlsHintSwipe => 'Dönmek için kaydır';

  @override
  String get controlsHintButtons => 'Dönmek için oklara dokun';

  @override
  String get controlsHintTurn => 'Dönmek için sola veya sağa dokun';

  @override
  String get goNextUp => 'SIRADAKİ';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Sezon · kademe $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Yarın · $day. gün · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Bugünün bonusu ana ekranda bekliyor · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Yarın hatırlat';

  @override
  String goRemindBody(Object score) {
    return '$score puanı geçmen için tek hatırlatma. O kadar.';
  }

  @override
  String get goRemindSet => 'Yarın için hatırlatma kuruldu';

  @override
  String get settingsSectionMoreGames => 'DİĞER OYUNLARIMIZ';

  @override
  String get moreGamesTitle => 'OYUNLARIMIZ';

  @override
  String get moreGamesSubtitle =>
      'Snake Classic\'in yapımcılarından diğer oyunlar.';

  @override
  String get moreGamesMenuSub => 'bulmaca, koşu, nişancılık';

  @override
  String get moreGamesSpaceShooter =>
      'Eski telefonundaki gibi, piksel piksel retro uzay oyunu';

  @override
  String get moreGamesSpaceShooterMore =>
      'Yeşil ekran, iri pikseller ve her bölümün sonunda bir boss. Tuş takımıyla, joystickle ya da sadece parmağınla yönet.';

  @override
  String get moreGamesOurPick => 'BİZİM SEÇİMİMİZ';

  @override
  String get moreGamesGet => 'ÜCRETSİZ İNDİR';

  @override
  String get moreGamesOffline => 'Çevrimdışı oynanır';

  @override
  String moreGamesLevels(int count) {
    return '$count bölüm';
  }

  @override
  String moreGamesModes(int count) {
    return '$count mod';
  }

  @override
  String get moreGamesDaily => 'Her gün yeni görev';

  @override
  String get moreGamesNoTimers => 'Süre sınırı yok';

  @override
  String get moreGamesSolvable => 'Her zaman çözülebilir';

  @override
  String get moreGamesWorldRanks => 'Dünya sıralaması';

  @override
  String get moreGamesSunstone =>
      'Tapınak koşusu: kaydır, zıpla, jaguarlardan kaç';

  @override
  String get moreGamesPourfect =>
      'Çevrimdışı oynanan, rahatlatıcı top sıralama bulmacası';

  @override
  String get moreGamesScrewOut =>
      'Sakin bulmaca: vidaları sök, tüm plakaları kurtar';

  @override
  String get moreGamesGridwell =>
      'Nonogram mantık bulmacaları: piksel resmi ortaya çıkar';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitaire: taşları eşleştir, tahtayı temizle';

  @override
  String get moreGamesFeatherwell =>
      'Sıcacık kuş sıralama bulmacası: her sürü şarkıya ses katar';

  @override
  String get updatePlayOfferBody =>
      'Snake Classic\'in yeni sürümü hazır. Güncelleme yaklaşık bir dakika sürer; bitince oyun kendiliğinden yeniden başlar.';

  @override
  String get updateActionUpdateNow => 'Şimdi güncelle';

  @override
  String get ctrlButtonSize => 'Düğme boyutu';

  @override
  String get ctrlSizeSmall => 'Küçük';

  @override
  String get ctrlSizeNormal => 'Normal';

  @override
  String get ctrlSizeLarge => 'Büyük';

  @override
  String get ctrlSizeExtraLarge => 'Kocaman';

  @override
  String get ctrlSwipeSensitivity => 'Kaydırma hassasiyeti';

  @override
  String get ctrlSensitivityLow => 'Düşük';

  @override
  String get ctrlSensitivityNormal => 'Normal';

  @override
  String get ctrlSensitivityHigh => 'Yüksek';

  @override
  String get ctrlIntroTitle => 'Kontrollerini seç';

  @override
  String get ctrlIntroBody =>
      'Kaydırma, yön tuşları, dönüş düğmeleri veya joystick: sana en rahat gelenle yön ver. İstediğin zaman değiştirebilirsin.';

  @override
  String get ctrlIntroTune =>
      'Ayarlar → Kontroller\'den veya duraklatma menüsünden düğmeleri büyüt, yön tuşlarını taşı ya da kaydırma mesafesini değiştir.';

  @override
  String get ctrlIntroPlay => 'Oyna';

  @override
  String get abTitle => 'Hakkında';

  @override
  String get abSubtitle => 'Oyun ve onu yapan kişi.';

  @override
  String get abTheGame => 'Oyun';

  @override
  String get abGameStory =>
      'Snake Classic, birlikte büyüdüğün yılan oyununun bugün için yeniden yapılmış hâli. Tek dokunuşla oyundasın: 8 mod, resim gibi 11 dünya, her gün yeni bir görev ve canlı 1v1 Düello. Karmaşa yok, acele yok. Sadece sen, yılan ve bir sonraki elma.';

  @override
  String get abInside => 'İçinde neler var';

  @override
  String get abYourStory => 'Şimdiye kadarki hikâyen';

  @override
  String get abNoGamesYet =>
      'Hikâyen ilk oyununla başlıyor. Hadi, elma seni bekliyor.';

  @override
  String get abStatGames => 'Oyun';

  @override
  String get abStatBest => 'En iyi';

  @override
  String get abStatFood => 'Yenen elma';

  @override
  String get abStatTime => 'Oyun süresi';

  @override
  String abPlayingSince(String date) {
    return 'İlk oyun: $date';
  }

  @override
  String get abMadeBy => 'Yapan';

  @override
  String get abDevRole => 'Bağımsız geliştirici';

  @override
  String get abDevNote =>
      'Merhaba, ben Pranta. Snake Classic\'i tek başıma yapıyorum ve her güncelleme oyuncuların bana söyledikleriyle başlıyor. Bir şey ters geliyorsa ya da bir fikrin varsa duymayı çok isterim.';

  @override
  String get abWebsite => 'Web';

  @override
  String get abFeedback => 'Görüş gönder';

  @override
  String get abFeedbackSub => 'Fikirler, hatalar, her şey';

  @override
  String get abThanks => 'Teşekkür';

  @override
  String get abThanksBody =>
      'Oynayan, puan veren ve yazan herkese: teşekkürler. Yılan sizin sayenizde büyümeye devam ediyor.';

  @override
  String get crChipHowToPlay => 'Nasıl oynanır';

  @override
  String get tuTitle => 'Yeni tema açıldı';

  @override
  String tuBody(String theme) {
    return '$theme teması önümüzdeki 24 saat senin. Şimdi dene ya da sonra Ayarlar\'dan veya Mağaza\'dan seç.';
  }

  @override
  String get tuTry => 'Dene';

  @override
  String get tuLater => 'Sonra';

  @override
  String get storeProOneTime =>
      'Tek ödeme mi istersin? Reklamları Kaldır tek seferlik bir satın almadır.';

  @override
  String get storeProDownloads => '50.000+ indirme. Teşekkürler!';

  @override
  String storeProRating(String rating) {
    return 'Google Play\'de $rating ★';
  }

  @override
  String lbPopShorter(int count) {
    return '$count KISALDI';
  }

  @override
  String get hintBonus => 'Altın yem: 25 puan';

  @override
  String get hintSpecial => 'Yıldız: 50 puan';

  @override
  String get hintGolden => 'Altın elma: 100 puan!';

  @override
  String get hintBerry => 'Mavi meyve: 3 kısaldın';

  @override
  String get hintSpeed => 'Hız: daha hızlı ve çift puan';

  @override
  String get hintShield => 'Kalkan: duvarlardan ve kendinden geç';

  @override
  String get hintScore => 'Her lokmaya çift puan';

  @override
  String get hintSlow => 'Ağır çekim: dönmek için bol zaman';

  @override
  String get hintMagnet => 'Mıknatıs: yakındaki yem sana gelir';

  @override
  String get hintRewind => 'Geri Sarma: sonraki çarpman geri alınır';

  @override
  String lbLevelGift(String level) {
    return 'SV $level · BONUS GÜÇLENDİRME';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'HIZ · 2× · $secs sn';
  }

  @override
  String get goTipTap => 'İpucu: Dönmek istediğin tarafta tahtaya dokun.';

  @override
  String get goTipWall => 'İpucu: Duvardan birkaç kare önce dön.';

  @override
  String get goTipTail =>
      'İpucu: Başınla kuyruğun arasında biraz boşluk bırak.';

  @override
  String goTryMode(String mode) {
    return 'DENE: $mode';
  }

  @override
  String get pfTitle => 'Sorunu bize anlat';

  @override
  String get pfRowSubtitle => 'Doğrudan geliştiriciye gider';

  @override
  String get pfControls => 'Kontroller';

  @override
  String get pfAds => 'Reklamlar';

  @override
  String get pfPerformance => 'Yavaş veya takılıyor';

  @override
  String get pfOther => 'Başka bir şey';

  @override
  String get pfMessage => 'Ne oldu?';

  @override
  String get pfMessageOptional => 'Ne oldu? (isteğe bağlı)';

  @override
  String get pfSentWith =>
      'Oyun sürümün, telefon modelin ve kontrol ayarlarınla birlikte gönderilir.';

  @override
  String get pfFailed => 'Kaydedilemedi. Lütfen tekrar dene.';

  @override
  String get ccQuestion => 'Kontroller nasıl geliyor?';

  @override
  String get ccGood => 'İyi';

  @override
  String get ccNotGreat => 'Pek iyi değil';

  @override
  String get ccPickTitle => 'Sana uyanı bul';

  @override
  String get ccPickBody =>
      'Değiştirmek için bir kontrole dokun. Hemen kaydedilir.';

  @override
  String get ccPickDone => 'Tamam';

  @override
  String get raceTitle => 'Rekorunla Yarış';

  @override
  String get raceLine =>
      'En iyi turundaki saydam yılanı kovala. Aynı yemler, güçlendirme yok.';

  @override
  String get raceSetPace => 'TEMPOYU BELİRLE';

  @override
  String raceAhead(String gap) {
    return '$gap ÖNDESİN';
  }

  @override
  String raceBehind(String gap) {
    return '$gap GERİDESİN';
  }

  @override
  String get raceEven => 'BAŞA BAŞ';

  @override
  String get raceAgain => 'Yeniden yarış';

  @override
  String get raceCourse => 'Parkur';

  @override
  String get raceRival => 'Rakibin';

  @override
  String get raceRivalBest => 'En iyi yarışın';

  @override
  String get raceRivalLast => 'Son yarışın';

  @override
  String get raceNoRun => 'henüz yarış yok';

  @override
  String get raceNewFood => 'Bu parkur için yeni yem sırası';

  @override
  String get raceNewFoodConfirm =>
      'Bu, buradaki rekorunu siler. Onaylamak için tekrar dokun.';

  @override
  String get raceStart => 'Yarış';

  @override
  String get raceTookLead => 'ÖNE GEÇTİN';

  @override
  String get raceRivalDone => 'ESKİ TURUN BURADA BİTMİŞTİ';

  @override
  String get raceNewBest => 'YENİ REKOR! DEVAM ET';

  @override
  String raceWonBy(String n) {
    return '$n FARKLA YENDİN';
  }

  @override
  String raceLostBy(String n) {
    return '$n FARKLA YENİLDİN';
  }

  @override
  String get raceTied => 'BERABERE';

  @override
  String raceStreak(String n) {
    return 'GALİBİYET SERİSİ: $n';
  }

  @override
  String get raceYou => 'Sen';

  @override
  String get shareAppTitle => 'Snake Classic\'i paylaş';

  @override
  String get shareAppSub => 'Oyunu bir arkadaşına gönder';

  @override
  String get shareAppText => 'Snake Classic oynuyorum. Gel, skorumu geç!';

  @override
  String get shareScoreLabel => 'Skorumu paylaş';

  @override
  String shareScoreText(String score) {
    return 'Snake Classic\'te $score puan yaptım. Geçebilir misin?';
  }

  @override
  String get shareRoomLabel => 'Oda kodunu paylaş';

  @override
  String shareRoomText(String code) {
    return 'Snake Classic\'te bana karşı oyna! Oda kodum: $code';
  }

  @override
  String get updCheckTitle => 'Güncellemeleri denetle';

  @override
  String updCheckVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get updCheckChecking => 'Denetleniyor…';

  @override
  String get updCheckUpToDate => 'En yeni sürüm sende';

  @override
  String get updCheckFailed => 'Denetlenemedi. Daha sonra tekrar dene.';

  @override
  String get notifBlockedTitle => 'Bildirimler kapalı';

  @override
  String get notifBlockedSub => 'Telefonun engelliyor. Açmak için dokun.';

  @override
  String get updateFailedTitle => 'Güncelleme tamamlanmadı';

  @override
  String get updateFailedBody =>
      'İlerlemen güvende, oynamaya devam edebilirsin. Tekrar dene ya da Google Play\'den güncelle.';

  @override
  String get updateOpenPlay => 'Google Play\'i aç';

  @override
  String get continueRunTitle => 'Oyununa devam edecek misin?';

  @override
  String continueRunBody(String score, String level) {
    return 'Skor $score, seviye $level. Yılanın tam bıraktığın yerde.';
  }

  @override
  String get continueRunNew => 'YENİ OYUN';

  @override
  String get mazesTitle => 'Labirentler';

  @override
  String get mazesHow =>
      '20 labirent, her birinde 3 can. 3 yıldız için hepsini koru.';

  @override
  String mazeName(String n) {
    return 'LABİRENT $n';
  }

  @override
  String mazeGoal(String n) {
    return 'GEÇMEK İÇİN $n YEM YE';
  }

  @override
  String get mazeCleared => 'LABİRENT TAMAM';

  @override
  String get mazeNext => 'SONRAKİ';

  @override
  String get mazeAll => 'LABİRENTLER';

  @override
  String mazeStars(String n) {
    return '3 yıldızdan $n';
  }

  @override
  String get mazeLocked => 'Önce bir önceki labirenti geç';

  @override
  String get stepTitle => 'Adım Modu';

  @override
  String get stepHow =>
      'Yılan yalnızca sen hareket edince ilerler. Hamlelerin bitmeden elmaya ulaş.';

  @override
  String get stepStart => 'BİR KAYDIRMA YA DA DOKUNUŞ = BİR HAMLE';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n HAMLE',
      one: '$n HAMLE',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'HAMLE BİTTİ';

  @override
  String get stepOutLine => 'Hamleler bitti. Elma bekledi.';

  @override
  String get stepBoxedTitle => 'SIKIŞTIN';

  @override
  String get stepBoxedLine => 'Her yanda yılan var. Hepsi senin.';

  @override
  String get goalsTitle => 'İLK HEDEFLER';

  @override
  String goalEat(int n) {
    return '$n elma ye';
  }

  @override
  String goalScore(int n) {
    return 'Bir oyunda $n puan yap';
  }

  @override
  String get goalPowerUp => 'Bir güçlendirme kap';

  @override
  String goalPlay(int n) {
    return '$n oyun oyna';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hedef kaldı',
      one: 'Sonuncusu',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hedef tamam! $n hedef kaldı',
      one: 'Hedef tamam! Son bir tane kaldı',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Filiz Yılan için ilk 6 hedefi tamamla';

  @override
  String get goalsAllDone => 'İlk hedeflerin hepsi tamam';

  @override
  String get goalsEarned => 'Filiz Yılan senin';

  @override
  String get skinSprout => 'Filiz Yılan';

  @override
  String get skinSproutDesc => 'Başında iki yaprak olan genç yeşil bir yılan';

  @override
  String get streakForgiven => 'Kaçırılan bir gün affedilir';

  @override
  String goBestThenMode(String mode) {
    return 'Yeni rekor! Şimdi dene: $mode';
  }

  @override
  String get practiceTitle => 'O ANI TEKRAR DENE';

  @override
  String get practiceHow => 'Alıştırma. Burada hiçbir şey sayılmaz.';

  @override
  String get practiceMadeIt => 'BAŞARDIN';

  @override
  String get practiceAgain => 'TEKRAR DENE';

  @override
  String get practiceBack => 'GERİ';

  @override
  String get dailyBoardTitle => 'Günün Tahtası';

  @override
  String get dailyBoardHow =>
      'Herkes için aynı tahta ve aynı yem. En iyi oyunun sayılır.';

  @override
  String get dailyBoardToday => 'Bugün';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n oyuncu',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'BUGÜNÜN EN İYİSİ: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$total oyuncuda $rank. sıra';
  }

  @override
  String get dailyBoardSee => 'Sıralamayı gör';

  @override
  String get dailyBoardNotPlayed => 'Burada oyunun yok';

  @override
  String get dailyBoardWaiting => 'En iyi oyunun henüz gönderilmedi';

  @override
  String get dailyBoardEmpty => 'Bu tahtayı kimse oynamadı';
}
