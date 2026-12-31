// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get settingsSectionLanguage => 'TIL';

  @override
  String get languageSystemDefault => 'Qurilma tili';

  @override
  String get languageSystemDefaultSubtitle => 'Qurilmangiz tiliga moslashadi';

  @override
  String get commonCancel => 'Bekor';

  @override
  String get mpOpponent => 'Raqib';

  @override
  String get mpTimeUpDraw => 'Vaqt tugadi — durang!';

  @override
  String get mpTimeUpYouWon => 'Vaqt tugadi — ballingiz ko‘proq edi.';

  @override
  String get mpTimeUpYouLost => 'Vaqt tugadi — raqibning balli ko‘proq edi.';

  @override
  String get mpMutualCrashDraw => 'Ikkala ilon ham urildi — durang!';

  @override
  String get mpMutualCrashYouWon =>
      'Ikkala ilon ham urildi — ballingiz hal qildi.';

  @override
  String get mpMutualCrashYouLost =>
      'Ikkala ilon ham urildi — raqibning balli hal qildi.';

  @override
  String get mpMatchCancelled => 'Match bekor qilindi.';

  @override
  String get mpLastSnakeStanding => 'Raqibingiz urildi. Oxirgi ilon — siz!';

  @override
  String get mpDeathWall => 'Devorga urildingiz.';

  @override
  String get mpDeathSelf => 'O‘zingizga urildingiz.';

  @override
  String get mpDeathOpponent => 'Raqibingizga urildingiz.';

  @override
  String get mpDeathHeadOn => 'Peshonama-peshona!';

  @override
  String get mpDeathForfeit => 'Aloqa uzoq uzildi — matchda yutqazdingiz.';

  @override
  String get mpBetterLuck => 'Keyingi safar omad kulsin!';

  @override
  String get mpRewardProcessing => 'Mukofot hisoblanmoqda…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count tanga',
      one: '+$count tanga',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'O‘yindan chiqasizmi?';

  @override
  String get mpLeaveGameBody =>
      'Match serverda davom etadi — chiqsangiz, yutqazasiz.';

  @override
  String get mpLeave => 'Chiqish';

  @override
  String get mpReconnecting => 'QAYTA ULANMOQDA…';

  @override
  String get mpReconnectingBody => 'Match serverda hali davom etmoqda.';

  @override
  String get mpGetReady => 'TAYYORLANING';

  @override
  String get mpDroppingIntoArena => 'Arenaga tushmoqdasiz…';

  @override
  String get mpWaitingPlayer => 'Kutamiz…';

  @override
  String get mpOut => 'O‘LDI';

  @override
  String get mpLength => 'UZUNLIK';

  @override
  String get mpReconnectingInline => 'qayta ulanmoqda…';

  @override
  String get puSpeedBoost => 'Tezlashtirgich';

  @override
  String get puInvincibility => 'O‘lmaslik';

  @override
  String get puScoreMultiplier => 'Ball ko‘paytirgich';

  @override
  String get puSlowMotion => 'Sekinlashuv';

  @override
  String get homeNoAdReady =>
      'Reklama hali tayyor emas — bir necha soniyadan keyin urinib ko‘ring.';

  @override
  String get homeFreeSpeedBoostTitle => 'Bepul Tezlashtirgich';

  @override
  String get homeFreeSpeedBoostBody =>
      'Qisqa reklama ko‘ring va jihozlaringizga bepul Tezlashtirgich oling. U keyingi o‘yinning 5-soniyasida ishga tushadi.';

  @override
  String get homeNotNow => 'Keyinroq';

  @override
  String get homeWatchAd => 'Reklama ko‘rish';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Bepul Tezlashtirgich jihozlaringizga qo‘shildi!';

  @override
  String get homeAdNotFinished =>
      'Reklama tugamadi — mukofot olish uchun oxirigacha ko‘ring.';

  @override
  String get homeStartPlaying => 'O‘YINNI BOSHLASH';

  @override
  String get settingsSectionVisual => 'KO‘RINISH';

  @override
  String get settingsSectionNotifications => 'XABARNOMALAR';

  @override
  String get settingsSectionUserProfile => 'PROFIL';

  @override
  String get settingsSectionHelp => 'YORDAM VA DARSLIK';

  @override
  String get settingsSectionLegal => 'HUQUQIY MA’LUMOT';

  @override
  String get settingsSectionPremium => 'PREMIUM IMKONIYATLAR';

  @override
  String get settingsSnapMovement => 'Katakma-katak yurish';

  @override
  String get settingsSnapMovementSubtitle =>
      'Asl o‘yindagidek katakma-katak yurish. Bosishingiz bilan buriladi.';

  @override
  String get gameTurnLeft => 'Chapga burilish';

  @override
  String get gameTurnRight => 'O‘ngga burilish';

  @override
  String get gameTurnControls => 'Burilish tugmalari';

  @override
  String get gameJoystick => 'Joystik';

  @override
  String get gameJoystickHint => 'Suring va boshqaring';

  @override
  String get wtControlOptionsTitle => 'Surish yoqmadimi?';

  @override
  String get wtControlOptionsMsg =>
      'Tugmalar qulayroqmi? Pauza qilib, D-pad, ikkita katta burilish tugmasi yoki suzuvchi joystikni tanlang. Har bir burilish bosishingiz bilan ishlasin desangiz, Katakma-katak yurishni yoqing. Hammasi Sozlamalar → Boshqaruvda ham bor.';

  @override
  String get insTurnButtons => 'Burilish tugmalari';

  @override
  String get insTurnButtonsDesc =>
      'Ikki burchakda ikkita katta tugma: chapga va o‘ngga burilish. Orqaga burilib ketmaysiz';

  @override
  String get insJoystick => 'Stik';

  @override
  String get insJoystickDesc =>
      'Boshqaruv joyining istalgan yeriga tegib, tepaga, pastga, chapga yoki o‘ngga suring';

  @override
  String get insSnap => 'Katakma-katak yurish';

  @override
  String get insSnapDesc =>
      'Asl o‘yindagidek katakma-katak yurish: bosishingiz bilan buriladi';

  @override
  String get settingsOnScreenControls => 'Ekrandagi boshqaruv';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-pad, burilish tugmalari yoki joystik — Tugmalar joylashuvidan tanlang';

  @override
  String get settingsDPadPosition => 'D-pad joyi';

  @override
  String get settingsDesktopControls => 'Kompyuter/veb boshqaruvi';

  @override
  String get settingsArrowKeys => 'Strelkalar';

  @override
  String get settingsWasdKeys => 'WASD tugmalari';

  @override
  String get settingsSpacebar => 'Probel';

  @override
  String get settingsMouseClick => 'Sichqoncha bosish';

  @override
  String get settingsChangeDirection => 'Yo‘nalishni burish';

  @override
  String get settingsPauseResume => 'Pauza/davom ettirish';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Sensorli boshqaruv (agar bo‘lsa)';

  @override
  String get settingsTouchControls => 'Sensorli boshqaruv';

  @override
  String get settingsSwipeGestures => 'Surish harakatlari';

  @override
  String get settingsTapScreen => 'Ekranga bosish';

  @override
  String get settingsSwipeUp => 'Tepaga surish ↑';

  @override
  String get settingsSwipeDown => 'Pastga surish ↓';

  @override
  String get settingsSwipeLeft => 'Chapga surish ←';

  @override
  String get settingsSwipeRight => 'O‘ngga surish →';

  @override
  String get settingsMoveSnakeUp => 'Ilonni tepaga burish';

  @override
  String get settingsMoveSnakeDown => 'Ilonni pastga burish';

  @override
  String get settingsMoveSnakeLeft => 'Ilonni chapga burish';

  @override
  String get settingsMoveSnakeRight => 'Ilonni o‘ngga burish';

  @override
  String get settingsGameModeLocked =>
      'Rejimni almashtirish uchun o‘yinni tugating';

  @override
  String get settingsEasyNote =>
      'Oson darajada ham tanga, XP va yutuqlar hisoblanadi — faqat rekord va reyting to‘xtab turadi.';

  @override
  String get settingsDifficultyLocked =>
      'Qiyinlikni o‘zgartirish uchun o‘yinni tugating.';

  @override
  String get settingsBoardSizeLocked =>
      'Maydon o‘lchamini o‘zgartirish uchun o‘yinni tugating';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Urilish sababi qancha vaqt ko‘rinsin';

  @override
  String get settingsScreenShake => 'Ekran silkinishi';

  @override
  String get settingsScreenShakeSubtitle =>
      'Urilish va o‘yin voqealarida ekran silkinadi';

  @override
  String get settingsBrowseThemes => 'MAVZULARNI KO‘RISH';

  @override
  String get settingsSnakeTrail => 'Ilon izi effektlari';

  @override
  String get settingsSnakeTrailSubtitle => 'Ilon ortidan zarrachali iz qoladi';

  @override
  String get settingsSectionDisplay => 'EKRAN';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return '$rate Hz gacha';
  }

  @override
  String get settingsDisplayReading => 'Ekran tekshirilmoqda…';

  @override
  String get settingsDisplayCurrentCaption =>
      'Ekraningiz hozir shu tezlikda yangilanmoqda.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Telefoningiz Snake Classic uchun $rate Hz ni ushlab turibdi. Ko‘proq bo‘lishi uchun telefonning ekran sozlamalarida yangilanish tezligini yuqori qilib qo‘ying.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Quvvat tejash yoqilgan, shuning uchun u o‘chirilguncha ekran odatdagi tezlikda qolishi mumkin.';

  @override
  String get settingsDisplayThermalNote =>
      'Qurilmangiz qizigan. Sovib olguncha tezlikni biroz pasaytirishi mumkin, bu normal holat.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Bu ekran faqat bitta yangilanish tezligida ishlaydi, shuning uchun bu yerda yoqadigan narsa yo‘q. O‘yin bu qurilmada shundoq ham eng silliq holatda.';

  @override
  String get settingsDisplayFooter =>
      'Ovoz va tebranish bo‘limida yuqori tezlikni yoqmasangiz, Snake Classic 60 Hz da ishlaydi. Yuqori tezlik silliqroq ko‘rinadi, lekin batareyani ko‘proq sarflaydi. Qurilmaning quvvat tejashi doim birinchi o‘rinda.';

  @override
  String get settingsDisplaySupportedTitle => 'BU EKRAN';

  @override
  String get settingsNotifDailyReminder => 'Kunlik eslatma';

  @override
  String get settingsNotifTournament => 'Turnir xabarlari';

  @override
  String get settingsNotifAchievement => 'Ochilgan yutuqlar';

  @override
  String get settingsNotifSocial => 'Do‘stlar yangiliklari';

  @override
  String get settingsNotifSpecialEvents => 'Maxsus tadbirlar';

  @override
  String get settingsNotSet => 'Kiritilmagan';

  @override
  String get settingsUsername => 'Taxallus';

  @override
  String get settingsGuestAccount => 'Mehmon hisobi';

  @override
  String get accountSwitchTitle => 'Mavjud hisobga kirasizmi?';

  @override
  String get accountSwitchBody =>
      'Agar bu hisobda avval Snake Classic o‘ynalgan bo‘lsa, uning natijalari tiklanadi va sizda o‘sha qoladi. Bu qurilmadagi tanga, ball va statistika unga o‘tmaydi.\n\nBu qurilmadagi natijalarni saqlab qolish uchun hali o‘ynalmagan hisobdan foydalaning.';

  @override
  String get accountSwitchConfirm => 'Baribir kirish';

  @override
  String get settingsAuthenticatedAccount => 'Tasdiqlangan hisob';

  @override
  String get accountNotBackedUpTitle => 'Zaxira yo‘q';

  @override
  String get accountNotBackedUpBody =>
      'Natijalaringiz faqat shu o‘rnatilgan ilovada turibdi. Qayta o‘rnatganda yoki yangi telefonda tiklash uchun hisobga kiring.';

  @override
  String get settingsChangeUsername => 'TAXALLUSNI O‘ZGARTIRISH';

  @override
  String get settingsGuestSignInHint =>
      'Natijalarni saqlash va do‘stlar bilan o‘ynash uchun kiring';

  @override
  String get settingsUsernameVisibleHint =>
      'Taxallusingizni do‘stlar va reytingdagilar ko‘radi';

  @override
  String get settingsReplayTutorial => 'DARSLIKNI KO‘RISH';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Bosh sahifa yoki o‘yin darsligini qayta ko‘ring';

  @override
  String get settingsAboutCredits => 'ILOVA VA MUALLIF';

  @override
  String get settingsAboutCreditsSubtitle => 'Versiya, mualliflar va havolalar';

  @override
  String get settingsRateApp => 'ILOVANI BAHOLASH';

  @override
  String get settingsRateAppSubtitleIos =>
      'O‘yin yoqdimi? App Store’da sharh qoldiring';

  @override
  String get settingsRateAppSubtitle => 'O‘yin yoqdimi? Bizga sharh qoldiring!';

  @override
  String get settingsAdPrivacy => 'MAXFIYLIK VA REKLAMA';

  @override
  String get settingsAdPrivacySubtitle =>
      'Shaxsiy reklamaga rozilikni boshqarish';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Reklama maxfiyligi sozlamalari hozir mavjud emas.';

  @override
  String get settingsReplayDialogTitle => 'Darslikni ko‘rish';

  @override
  String get settingsReplayDialogBody => 'Qaysi darslikni qayta ko‘rasiz?';

  @override
  String get settingsHomeTour => 'Bosh sahifa';

  @override
  String get settingsGameTutorial => 'O‘yin darsligi';

  @override
  String get settingsPrivacyPolicyTitle => 'Maxfiylik siyosati';

  @override
  String get settingsPrivacyPolicyButton => 'MAXFIYLIK SIYOSATI';

  @override
  String get settingsTermsTitle => 'Foydalanish shartlari';

  @override
  String get settingsTermsButton => 'FOYDALANISH SHARTLARI';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'To‘lov xarid tasdiqlanganda App Store hisobingizdan yechiladi. Joriy davr tugashidan kamida 24 soat oldin bekor qilinmasa, obuna xuddi shu narx va muddat bilan avtomatik uzaytiriladi. Xariddan keyin uni istalgan vaqtda hisobingiz sozlamalarida boshqarishingiz yoki bekor qilishingiz mumkin.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'To‘lov xarid tasdiqlanganda Google Play hisobingizdan yechiladi. Joriy davr tugashidan kamida 24 soat oldin bekor qilinmasa, obuna xuddi shu narx va muddat bilan avtomatik uzaytiriladi. Xariddan keyin uni istalgan vaqtda Google Play obuna sozlamalarida boshqarishingiz yoki bekor qilishingiz mumkin.';

  @override
  String get legalTermsEulaLink => 'Foydalanish shartlari (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Taxallusni o‘zgartirish';

  @override
  String get settingsCurrentLabel => 'Hozirgi:';

  @override
  String get settingsUsernameDialogBody =>
      'O‘yinda sizni ifodalaydigan takrorlanmas taxallus tanlang.';

  @override
  String get settingsEnterNewUsername => 'Yangi taxallusni kiriting';

  @override
  String get settingsUsernameRules =>
      '• 3-20 ta belgi\n• Harf bilan boshlanishi kerak\n• Faqat harf, raqam va pastki chiziq';

  @override
  String get settingsUsernameUpdateFailed => 'Taxallus o‘zgarmadi';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Yangi taxallus: “$name”';
  }

  @override
  String get settingsUpdate => 'Yangilash';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Premium holati';

  @override
  String get settingsActiveSubscription => 'Obuna faol';

  @override
  String get settingsUnlockPremium => 'Premium imkoniyatlarni oching';

  @override
  String settingsRenews(String date) {
    return 'Uzayadi: $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Pro’ga o‘tish';

  @override
  String get settingsRestorePurchases => 'Xaridlarni tiklash';

  @override
  String get settingsPurchaseHistory => 'Xaridlar tarixi';

  @override
  String get settingsSnakeCosmetics => 'Ilon bezaklari';

  @override
  String get settingsBattlePass => 'Battle Pass';

  @override
  String settingsTier(int tier) {
    return '$tier-bosqich';
  }

  @override
  String get settingsRestoring => 'Xaridlar tiklanmoqda...';

  @override
  String get settingsRestored => 'Xaridlar tiklandi!';

  @override
  String get settingsRestoreFailed =>
      'Xaridlar tiklanmadi. Qayta urinib ko‘ring.';

  @override
  String get settingsNoPurchases => 'Xaridlar topilmadi';

  @override
  String get settingsUnknown => 'Noma’lum';

  @override
  String settingsStatusLine(String status) {
    return 'Holat: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Sana: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Xarid #$number';
  }

  @override
  String get settingsDataParseError => 'Ma’lumotni o‘qishda xato';

  @override
  String get settingsClose => 'Yopish';

  @override
  String get settingsHistoryLoadFailed => 'Xaridlar tarixi yuklanmadi';

  @override
  String get settingsUnknownDate => 'Sana noma’lum';

  @override
  String get mpLobbyNoFriends =>
      'Hali do‘stlar yo‘q — Do‘stlar sahifasidan qo‘shing!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return '$code xonasiga do‘st chaqiring';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 ${name}ga taklif yuborildi!';
  }

  @override
  String get mpLobbyInviteFailed => 'Taklif yuborilmadi — qayta urinib ko‘ring';

  @override
  String get mpLobbyOffline =>
      'Siz oflaynsiz. Boshqalar bilan o‘ynash uchun internet kerak.';

  @override
  String get mpLobbyGo => 'KETDIK';

  @override
  String get mpLobbyGetReady => 'Tayyorlaning!';

  @override
  String get mpLobbyRoomCodeCopied => 'Xona kodi nusxalandi!';

  @override
  String get mpLobbyFinding => 'IZLANMOQDA..';

  @override
  String get mpLobbySearching => 'O‘YINCHI IZLANMOQDA...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kishi',
      one: '$count kishi',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Navbatdagi o‘rin: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'ALOQA UZILDI';

  @override
  String get mpLobbyConnectionLostBody =>
      'Raqib izlayotganda aloqa uzilib qoldi.\nWi-Fi yoki mobil internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get mpLobbyTimedOutTitle => 'RAQIB TOPILMADI';

  @override
  String get mpLobbyTimedOutBody =>
      'Izlash odatdagidan uzoq cho‘zildi.\nQayta urinib ko‘ring — odatda raqib bir daqiqada topiladi.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Aloqa uzildi — qayta ulanish kutilmoqda…';

  @override
  String get mpLobbyUnreachableTitle => 'SERVERGA ULANIB BO‘LMADI';

  @override
  String get mpLobbyUnreachableBody =>
      'Serverga ulana olmadik.\nInternetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get mpLobbyGoBack => 'ORTGA';

  @override
  String get mpLobbyTryAgain => 'QAYTA URINISH';

  @override
  String get mpLobbyJoinRoom => 'XONAGA KIRISH';

  @override
  String get mpLobbyEnterRoomCode => 'Xona kodini kiriting';

  @override
  String get mpLobbyWaitingForPlayer => 'O‘yinchi kutilmoqda...';

  @override
  String get mpLobbyStartGame => 'BOSHLASH';

  @override
  String get mpLobbyWaitingForHost => 'Xona egasi boshlashini kuting...';

  @override
  String get mpLobbyReadyDone => 'TAYYOR!';

  @override
  String get mpModeClassicDesc => 'Ilonlarning klassik jangi';

  @override
  String get mpModeSpeedDesc => 'Tezlik borgan sari oshadi';

  @override
  String get mpModeSurvivalDesc => 'Oxirgi qolgan ilon yutadi';

  @override
  String get mpModePowerUpDesc => 'Hamma yoqda busterlar!';

  @override
  String get mpStatusWaiting => 'Kutmoqda';

  @override
  String get mpStatusReady => 'Tayyor';

  @override
  String get mpStatusPlaying => 'O‘yinda';

  @override
  String get mpStatusCrashed => 'Urildi';

  @override
  String get mpStatusDisconnected => 'Aloqa uzildi';

  @override
  String get goNoAdAvailable =>
      'Hozir reklama yo‘q, birozdan keyin urinib ko‘ring';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Tanga ikki baravar: +$count bonus!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 Ko‘rganingiz uchun +$count bonus tanga!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Kunlik topshiriqlardan $count tanga oldingiz!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'TURNIR NATIJASI YUBORILDI!';

  @override
  String get goRibbonTournamentFailed =>
      'NATIJA YUBORILMADI — INTERNETNI TEKSHIRING';

  @override
  String get goRibbonTournamentSubmitting => 'TURNIR NATIJASI YUBORILMOQDA…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Keyingi o‘yin oldidan qisqa reklama · +$count tanga';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Keyingi o‘yin oldidan qisqa reklama chiqadi';

  @override
  String get adBreakStarting => 'Reklama boshlanmoqda…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Tanga';

  @override
  String get storeTabThemes => 'Mavzu';

  @override
  String get storeTabSkins => 'Skinlar';

  @override
  String get storeTabTrails => 'Izlar';

  @override
  String get storeTabPowerUps => 'Busterlar';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '${multiplier}x BONUS';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Bepul Pro tugashidan oldin obuna bo‘ling';

  @override
  String get storeMonthly => 'Oylik';

  @override
  String get storeYearly => 'Yillik';

  @override
  String get storePerMonth => '/oy';

  @override
  String get storePerYear => '/yil';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days kun bepul sinov';
  }

  @override
  String get storeStartFreeTrial => 'Bepul sinovni boshlash';

  @override
  String storePlanDisplayName(Object title) {
    return '$title reja';
  }

  @override
  String get storeVerifyingEllipsis => 'Tekshiruv…';

  @override
  String get storeYoureOnFreePro => 'Sizda bepul Pro bor!';

  @override
  String get storeFreePro => 'Bepul Pro';

  @override
  String get storeProMonthly => 'Oylik Pro';

  @override
  String get storeKeepPro => 'Pro qolsin — Obuna';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Tez orada tugaydi';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return '$days kun $hours soat qoldi';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return '$hours soat $minutes daq qoldi';
  }

  @override
  String storeEndsInM(Object minutes) {
    return '$minutes daq qoldi';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Xarid boshlanmoqda: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Obuna hozir mavjud emas. Keyinroq urinib ko‘ring.';

  @override
  String get storePurchaseFailed => 'Xarid amalga oshmadi. Qayta urining.';

  @override
  String get storePurchasePending =>
      'To‘lov kutilmoqda. Do‘kon tasdiqlashi bilan xaridingiz ochiladi.';

  @override
  String get storeBuyCoins => 'Tanga sotib olish';

  @override
  String get storeEarnFreeCoins => 'Bepul tanga ishlash';

  @override
  String get storeEarnPlay => 'O‘yin o‘ynash';

  @override
  String get storeEarnPlayReward => 'Har o‘yinga 5 tanga';

  @override
  String get storeEarnDaily => 'Har kuni kirish';

  @override
  String get storeEarnDailyReward => 'Kuniga 10-50 tanga';

  @override
  String get storeEarnAchievements => 'Yutuqlar';

  @override
  String get storeEarnAchievementsReward => '25-100 tanga';

  @override
  String get storeEarnTournaments => 'Turnirlar';

  @override
  String get storeEarnTournamentsReward => '100+ tanga';

  @override
  String get storePopularBadge => 'OMMABOP';

  @override
  String storeBuyItem(Object name) {
    return '$name olish';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '${price}ga $coins olasizmi?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Olish - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return '$name uchun xarid boshlanmoqda...';
  }

  @override
  String get storeProductNotAvailable =>
      'Mahsulot hozir yo‘q. Keyinroq urinib ko‘ring.';

  @override
  String get storeUnlockedWithPro => 'Pro bilan ochilgan';

  @override
  String get storeIncludedWithPro => 'Snake Classic Pro tarkibida bor';

  @override
  String get storeProBannerThemesOwned =>
      'Obuna bilan bu yerdagi barcha mavzular sizniki.';

  @override
  String get storeProBannerThemesUpsell =>
      'Pro’ga obuna bo‘ling va barcha mavzularni oching — alohida xarid shart emas.';

  @override
  String get storeProBannerSkinsOwned =>
      'Obuna bilan bu yerdagi barcha skinlar sizniki.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Pro’ga obuna bo‘ling va barcha skinlarni oching — alohida xarid shart emas.';

  @override
  String get storeProBannerTrailsOwned =>
      'Obuna bilan bu yerdagi barcha izlar sizniki.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Pro’ga obuna bo‘ling va barcha izlarni oching — alohida xarid shart emas.';

  @override
  String get storePremiumThemes => 'Premium mavzu';

  @override
  String get storeFreeThemes => 'Bepul mavzular';

  @override
  String get storeFreeThemesSubtitle =>
      'Doim ochiq — istalgan payt qaytishingiz mumkin.';

  @override
  String get storeAllThemesBundle => 'Barcha mavzular to‘plami';

  @override
  String get storeAllThemesBundleSubtitle =>
      '6 ta premium mavzu · 33% tejaysiz';

  @override
  String get storeRemoveAdsTitle => 'Reklamani o‘chirish';

  @override
  String get storeRemoveAdsSubtitle =>
      'Bir martalik to‘lov · banner va ochiladigan reklamalarsiz. Bonusli reklama ixtiyoriy qoladi.';

  @override
  String get storeRemoveAdsOwned => 'REKLAMA O‘CHGAN';

  @override
  String get storePillVerifying => 'TEKSHIRUV';

  @override
  String get storePillOwned => 'SIZNIKI';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'BEPUL';

  @override
  String get storePillActive => 'FAOL';

  @override
  String get storePillApply => 'YOQISH';

  @override
  String get storeThemeDescClassic => 'Asl ko‘rinish';

  @override
  String get storeThemeDescModern => 'Toza va sodda';

  @override
  String get storeThemeDescNeon => 'Neon nurli tunlar';

  @override
  String get storeThemeDescRetro => '80-yillar neon arkadasi';

  @override
  String get storeThemeDescSpace => 'Yulduzli koinot';

  @override
  String get storeThemeDescOcean => 'Dengiz tubi ko‘ki';

  @override
  String get storeThemeDescCyberpunk => 'Yorqin havorang va pushti';

  @override
  String get storeThemeDescForest => 'Yam-yashil jungli';

  @override
  String get storeThemeDescDesert => 'Kanyon va yashil kaktus';

  @override
  String get storeThemeDescCrystal => 'Muzdek ko‘k kristall';

  @override
  String get storeThemeDescMiamiNights => 'Neon shom va palmali tunlar';

  @override
  String get promoMiamiTitle => 'YANGI MAVZU';

  @override
  String promoMiamiBody(String date) {
    return 'Yilning eng katta o‘yin premyerasiga chiroyli shom yarashadi. Miami Nights keldi: neon, palmalar va pushti ilon. ${date}gacha hammaga bepul.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Rostdanmi? Hozir u bepul va ${date}gacha bemalol o‘ynaysiz. Keyin sotuvga chiqadi.';
  }

  @override
  String get promoMiamiSureYes => 'Mayli, sinayman';

  @override
  String get promoMiamiSureNo => 'Yo‘q, rahmat';

  @override
  String get promoMiamiTry => 'Bepul sinab ko‘rish';

  @override
  String promoSleightherBody(String date) {
    return 'Maydonda qor, archalar va rangli chiroqlar. Sleighther ${date}gacha hammaga bepul, keyin yo‘qoladi.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return '${date}gacha hammaga bepul';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return '$name: ${price}ga ochilsinmi?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return '$name xaridi tekshirilmoqda…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Mavzu hozir yo‘q. Keyinroq urinib ko‘ring.';

  @override
  String get storeItemNotAvailable =>
      'Bu narsa hozir yo‘q. Keyinroq urinib ko‘ring.';

  @override
  String storeEquippedToast(Object name) {
    return '$name yoqildi';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return '$name $coins tangaga butunlay ochilsinmi?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name sizniki! Yoqildi.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Yana $coins tanga kerak.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Oxirgi tangalaringiz hali sinxronlanmoqda. Birozdan keyin urinib ko‘ring.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Narx hozirgina o‘zgardi. Yangi narxni ko‘rib, qayta urinib ko‘ring.';

  @override
  String get storeWeeklyPicks => 'Hafta tanlovi';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Tanlov va narxlar hammaga bir xil. Yangisi: $date.';
  }

  @override
  String get storeWeeklySale => 'AKSIYA';

  @override
  String get storeCoinLadder => 'Yana tangaga';

  @override
  String coinGoalAffordable(String item) {
    return 'Tangangiz yetadi: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '${item}gacha $coins¢';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Tangaga sotib olish uchun internet kerak.';

  @override
  String get storePriceNoticeOfflineChip => 'OFLAYN';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Siz oflaynsiz. Xarid qilish uchun internet kerak.';

  @override
  String get storeOfflineUsdNotice =>
      'Siz oflaynsiz, shuning uchun narxlar AQSH dollarida ko‘rsatilgan va mahalliy narxdan farq qilishi mumkin. Xarid qilish uchun internet kerak.';

  @override
  String get storeUsdPricesNotice =>
      'Do‘kon narxlari yuklanmadi, shuning uchun narxlar AQSH dollarida ko‘rsatilgan va mahalliy narxdan farq qilishi mumkin.';

  @override
  String get storePurchaseNeedsConnection =>
      'Hozir do‘konga ulanib bo‘lmayapti. Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get storeCoinCosmeticBusy =>
      'Do‘kon hozir band. Tanga yechilmadi, qayta urinib ko‘ring.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Buni hozir tangaga sotib olib bo‘lmaydi.';

  @override
  String get dbItemSpeedBoost => 'Tezlashtirgich';

  @override
  String get dbItemXpBoost => '2× mavsum XP · 24 soat';

  @override
  String get dbItemThemeDay => 'Premium mavzu · 1 kun';

  @override
  String get storeTrialStart => '1 kun sinash · 2 reklama';

  @override
  String get storeTrialOneLeft => '1 kun sinash · yana 1 reklama';

  @override
  String get storeTrialHalfToast =>
      'Yana bitta reklama va u bir kunga sizniki.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name 24 soatga sizniki!';
  }

  @override
  String get storePreview => 'Ko‘rib chiqish';

  @override
  String get storePreviewTitle => 'Ko‘rib chiqish';

  @override
  String get storePreviewInGame => 'O‘yinda';

  @override
  String get storePreviewHome => 'Asosiy';

  @override
  String get storePreviewNote =>
      'Shunchaki ko‘rish. Sotib olmaguncha yoki yoqmaguncha hech narsa o‘zgarmaydi.';

  @override
  String storeTrialAgainIn(int days) {
    return '$days kundan keyin sinang';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Yana $hours soat sizniki · qolishi uchun oling';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · $hours soat qoldi';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Sizga bepul Tezlashtirgich qo‘shildi!';

  @override
  String get storeWatchAdTitle => 'Reklama ko‘ring — bepul Tezlashtirgich';

  @override
  String get storeWatchAdReady =>
      'Jihozlaringizga 1 ta Tezlashtirgich qo‘shiladi';

  @override
  String get storeWatchAdNotReady => 'Hozir reklama yo‘q';

  @override
  String get puSpeedBoostDesc =>
      '9 soniya tezroq ilon va 2× ball (turnirlarda qo‘shimcha ball yo‘q).';

  @override
  String get puInvincibilityDesc =>
      '8 soniya devor va o‘zingizdan o‘tib ketasiz.';

  @override
  String get puScoreMultiplierDesc => '13 soniya ikki baravar ball.';

  @override
  String get puSlowMotionDesc =>
      'Aniq burilish uchun o‘yinni sekinlatadi (10 soniya).';

  @override
  String get puMagnet => 'Magnit';

  @override
  String get puMagnetDesc => 'Yaqindagi yemni og‘zingizga tortadi (10 soniya).';

  @override
  String get puRewind => 'Ortga qaytish';

  @override
  String get puRewindDesc =>
      'Urilguningizcha saqlanadi, keyin sizni 2 soniya ortga qaytaradi. Har o‘yinda bir marta.';

  @override
  String get storePowerUpsInfo =>
      'Tangaga sotib oling, keyin o‘yin oldidan Tayyorlov ekranidagi JIHOZLAR bo‘limida tanlang — o‘yinning 5-soniyasida ishga tushadi.';

  @override
  String get storePowerUps => 'Busterlar';

  @override
  String get storePowerUpBundles => 'Buster to‘plamlari';

  @override
  String get storeBundlesSubtitle =>
      'Bir necha turdagi busterni chegirma bilan oling.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Tanga yetmaydi!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return '$cost tangaga 1 ta $name olasizmi?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Olish - $cost tanga';
  }

  @override
  String get storePurchaseFailedRetry => 'Xarid amalga oshmadi. Qayta urining.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name jihozlaringizga qo‘shildi!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count tanga';
  }

  @override
  String get storeBuyUpper => 'OLISH';

  @override
  String get storeNeedCoins => 'TANGA YETMAYDI';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name ochildi!';
  }

  @override
  String get modeClassic => 'Klassik';

  @override
  String get modeZen => 'Zen rejimi';

  @override
  String get modeSpeedChallenge => 'Tezlik sinovi';

  @override
  String get modeMultiFood => 'Mo‘l yem';

  @override
  String get modeSurvival => 'Omon qolish';

  @override
  String get modeTimeAttack => 'Vaqtga qarshi';

  @override
  String get modePowerUpMadness => 'Busterlar bo‘roni';

  @override
  String get modePerfectGame => 'Bexato o‘yin';

  @override
  String get modeClassicDesc => 'Devorlari bor klassik ilon o‘yini';

  @override
  String get modeZenDesc =>
      'Devor yo‘q - ilon ekranning narigi tomonidan chiqadi';

  @override
  String get modeSpeedChallengeDesc => 'Tezlik juda tez oshadi — haqiqiy sinov';

  @override
  String get modeMultiFoodDesc => 'Bir vaqtda bir nechta yem chiqadi';

  @override
  String get modeSurvivalDesc =>
      'Cheklangan jonlar bilan iloji boricha uzoq yashang';

  @override
  String get modeTimeAttackDesc => 'Cheklangan vaqtda ko‘proq ball to‘plang';

  @override
  String get modePowerUpMadnessDesc =>
      'Busterlar ancha tez-tez chiqadi — to‘s-to‘polondan zavqlaning';

  @override
  String get modePerfectGameDesc =>
      'O‘z izingizni kesib o‘tmang. Yurilgan katakka bir qadam — o‘yin tugaydi.';

  @override
  String get diffEasy => 'Oson';

  @override
  String get diffNormal => 'Oddiy';

  @override
  String get diffHard => 'Qiyin';

  @override
  String get diffEasyDesc =>
      'Boshida ilon sekinroq. Ballar reytingga kirmaydi.';

  @override
  String get diffNormalDesc => 'Snake Classic’ning asl tezligi.';

  @override
  String get diffHardDesc => 'Tez boshlanadi va yana tezlashadi.';

  @override
  String get themeClassic => 'Klassik';

  @override
  String get themeModern => 'Zamonaviy';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Koinot';

  @override
  String get themeOcean => 'Okean';

  @override
  String get themeCyberpunk => 'Kiberpank';

  @override
  String get themeForest => 'O‘rmon';

  @override
  String get themeDesert => 'Sahro';

  @override
  String get themeCrystal => 'Kristall';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Vaqtinchalik qishki mavzu: qor va rangli chiroqlar';

  @override
  String get sleightherNotifTitle => 'Sleighther keldi ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Bepul qishki mavzu, faqat ${date}gacha. Sinash uchun bosing.';
  }

  @override
  String get dpadLeft => 'Chapda';

  @override
  String get dpadCenter => 'Markazda';

  @override
  String get dpadRight => 'O‘ngda';

  @override
  String get mpModeClassicBattle => 'Klassik jang';

  @override
  String get mpModeSpeedRun => 'Tezlik poygasi';

  @override
  String get mpModeSurvivalMode => 'Omon qolish rejimi';

  @override
  String get mpModePowerUpMadnessName => 'Busterlar bo‘roni';

  @override
  String get commonClose => 'Yopish';

  @override
  String get commonRetry => 'Qayta urinish';

  @override
  String get pfSigningOut => 'Chiqilmoqda...';

  @override
  String get pfStatistics => 'Statistika';

  @override
  String get pfReplays => 'Takrorlar';

  @override
  String get pfLoadingStats => 'Statistika yuklanmoqda...';

  @override
  String get pfPowerUps => 'Busterlar';

  @override
  String get pfUpgradeTitle => 'Google hisobiga o‘tish';

  @override
  String get pfUpgradeSubtitle =>
      'Natijalarni saqlang va barcha qurilmalarda sinxronlang';

  @override
  String get pfBenefitSync => 'Sinxronlash';

  @override
  String get pfBenefitSyncSub => 'barcha qurilmalarda';

  @override
  String get pfBenefitLeaderboards => 'Global reyting';

  @override
  String get pfBenefitLeaderboardsSub => 'dunyo bo‘ylab bellashing';

  @override
  String get pfBenefitSocial => 'Do‘stlar';

  @override
  String get pfBenefitSocialSub => 'boshqalar bilan muloqot';

  @override
  String get pfSignInGoogle => 'Google orqali kirish';

  @override
  String get pfSignInApple => 'Apple orqali kirish';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta takror saqlangan',
      one: '$count ta takror saqlangan',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Hisobni boshqarish';

  @override
  String get pfSignOut => 'Chiqish';

  @override
  String get pfDeleteAccount => 'Hisobni o‘chirish';

  @override
  String get pfDangerZone => 'XAVFLI HUDUD';

  @override
  String get pfDangerZoneNote =>
      'Hisobingiz va natijalaringiz butunlay o‘chadi. Buni ortga qaytarib bo‘lmaydi.';

  @override
  String get pfAppleUpgradeSuccess =>
      'Apple hisobiga muvaffaqiyatli o‘tdingiz! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Bu Apple ID’da allaqachon hisob bor. Avval chiqing, so‘ng Apple orqali kiring.';

  @override
  String get pfUpgradeFailed => 'Hisobga o‘tib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get pfUpgradeError => 'Hisobga o‘tishda xato yuz berdi.';

  @override
  String get pfGoogleUpgradeSuccess =>
      'Google hisobiga muvaffaqiyatli o‘tdingiz! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Hisob o‘chirilsinmi?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Hisobingiz va unga bog‘liq hamma narsa butunlay o‘chiriladi:\n\n• Rekordlar va statistika\n• Tangalar va sotib olingan narsalar\n• Mavzular, skinlar, izlar va busterlar\n• Battle Pass va topshiriqlar natijalari\n• Reytingdagi natijalar va do‘stlar\n\nBuni ortga qaytarib bo‘lmaydi. Faol obunalarni alohida, $storeName sozlamalarida bekor qilish kerak.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'qurilmangizdagi ilovalar do‘koni';

  @override
  String get pfAccountDeleted => 'Hisobingiz butunlay o‘chirildi.';

  @override
  String get pfDeleteFailed =>
      'Hisobingiz o‘chirilmadi. Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get pfDeleteForever => 'Butunlay o‘chirish';

  @override
  String get pfSignOutBody =>
      'Rostdan ham hisobdan chiqasizmi?\n\nGoogle orqali kirgan bo‘lsangiz, natijalaringiz saqlanadi.';

  @override
  String get pfSignedOut => 'Hisobdan chiqdingiz 👋';

  @override
  String get stLoading => 'Statistika yuklanmoqda...';

  @override
  String get stPerformanceOverview => 'Umumiy natijalar';

  @override
  String get stTotalGames => 'Jami o‘yinlar';

  @override
  String get stWinStreak => 'G‘alabalar seriyasi';

  @override
  String get stGameActivity => 'O‘yin faolligi';

  @override
  String get stLongestGame => 'Eng uzun o‘yin';

  @override
  String get stHighestLevel => 'Eng yuqori daraja';

  @override
  String get stPerfectGames => 'Bexato o‘yinlar';

  @override
  String get stFoodPowerUps => 'Yem va busterlar';

  @override
  String get stPowerUpsUsed => 'Ishlatilgan busterlar';

  @override
  String get stFavoriteFood => 'Sevimli yem';

  @override
  String get stFavoritePowerUp => 'Sevimli buster';

  @override
  String get stPerformanceTrends => 'Natijalar o‘zgarishi';

  @override
  String get stOverallTrend => 'Umumiy yo‘nalish';

  @override
  String get stRecentAverage => 'So‘nggi o‘rtacha ball';

  @override
  String get stBestRecent => 'So‘nggi eng yaxshisi';

  @override
  String get stConsistency => 'Barqarorlik';

  @override
  String get stPlayPatterns => 'O‘yin odatlari (oxirgi 7 kun)';

  @override
  String get stWeeklyTime => 'Haftalik vaqt';

  @override
  String get stMostActiveDay => 'Eng faol kun';

  @override
  String get stDailyActivity => 'Kunlik faollik';

  @override
  String get stAchievementProgress => 'Yutuqlar holati';

  @override
  String get stResetStatistics => 'STATISTIKANI TOZALASH';

  @override
  String get stResetTitle => 'Statistika tozalansinmi?';

  @override
  String get stResetBody =>
      'Barcha o‘yin statistikangiz butunlay o‘chiriladi. Buni ortga qaytarib bo‘lmaydi.';

  @override
  String get stReset => 'Tozalash';

  @override
  String get stNA => '—';

  @override
  String get stExcellent => 'A’lo';

  @override
  String get stGood => 'Yaxshi';

  @override
  String get stFair => 'O‘rtacha';

  @override
  String get stPoor => 'Past';

  @override
  String get stNone => 'Yo‘q';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count o‘yin',
      one: '$count o‘yin',
    );
    return 'Natijalar (oxirgi $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent bajarildi';
  }

  @override
  String get stInsights => 'Natijalar tahlili';

  @override
  String get stInsightPlayMore => 'Tahlilni ko‘rish uchun ko‘proq o‘ynang!';

  @override
  String get stInsightImproving => 'Zo‘r! Natijalaringiz o‘sib bormoqda.';

  @override
  String get stInsightAboveAverage =>
      'So‘nggi o‘yinlaringiz o‘rtachangizdan ancha yuqori.';

  @override
  String get stInsightDeclined =>
      'So‘nggi paytda natijalaringiz pasaydi. Ko‘proq mashq qilib ko‘ring.';

  @override
  String get stInsightPractice =>
      'Urilib ketmaslikka va yurishlarni oldindan o‘ylashga harakat qiling.';

  @override
  String get stInsightStable =>
      'Natijalaringiz barqaror. Endi o‘zingizdan o‘zib ko‘ring!';

  @override
  String get stInsightPotential =>
      'Rekordga kuchingiz yetadi - barqarorlik ustida ishlang.';

  @override
  String get stInsightSolid =>
      'So‘nggi o‘yinlarda yaxshi natijani ushlab turibsiz.';

  @override
  String get frTitle => 'Do‘stlar';

  @override
  String get frBlockedUsers => 'Bloklanganlar';

  @override
  String get frSearchHint => 'Ism yoki email bo‘yicha izlash...';

  @override
  String get frSearching => 'Izlanmoqda..';

  @override
  String get frSearchTitle => 'Do‘stlarni izlash';

  @override
  String get frSearchSubtitle => 'Do‘st topish uchun ism yoki email kiriting';

  @override
  String get frNoUsersFound => 'Hech kim topilmadi';

  @override
  String get frNoUsersFoundSub => 'Boshqa ism yoki email bilan izlab ko‘ring';

  @override
  String get frRequests => 'So‘rovlar';

  @override
  String get frSearch => 'Izlash';

  @override
  String get frNoCacheYet => 'Hali saqlanmagan';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Yangilandi: $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · yangilanmadi, qayta urinish uchun bosing';
  }

  @override
  String get frJustNow => 'hozirgina';

  @override
  String frSecondsAgo(Object count) {
    return '$count s oldin';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count daq oldin';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count soat oldin';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count kun old.';
  }

  @override
  String get frLoadingFriends => 'Do‘stlar yuklanmoqda...';

  @override
  String get frNoFriendsYet => 'Hali do‘stlar yo‘q';

  @override
  String get frNoFriendsSub => 'Odamlarni izlab, do‘st qilib qo‘shing!';

  @override
  String get frNoRequests => 'Do‘stlik so‘rovlari yo‘q';

  @override
  String get frNoRequestsSub => 'Do‘stlik so‘rovlari shu yerda chiqadi';

  @override
  String get frChallengeMenu => 'Matchga chaqirish';

  @override
  String get frViewProfile => 'Profilni ko‘rish';

  @override
  String get frRemoveFriend => 'Do‘stni o‘chirish';

  @override
  String get frBlockUser => 'Bloklash';

  @override
  String frReceivedHeader(Object count) {
    return 'Kelgan ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Yuborilgan ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count o‘yin',
      one: '$count o‘yin',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Yuborildi: $date';
  }

  @override
  String get frPending => 'Kutilmoqda';

  @override
  String get frCancelRequest => 'Bekor qilish';

  @override
  String get frReject => 'Rad etish';

  @override
  String get frAccept => 'Qabul';

  @override
  String get frAlreadyFriends => '✓ Do‘st';

  @override
  String get frAddFriend => 'Qo‘shish';

  @override
  String get frSendRequestFailed =>
      'Do‘stlik so‘rovi yuborilmadi — internetni tekshirib, qayta urinib ko‘ring';

  @override
  String get frAcceptFailed =>
      'So‘rov qabul qilinmadi — internetni tekshirib, qayta urinib ko‘ring';

  @override
  String get frRejectFailed =>
      'So‘rov rad etilmadi — internetni tekshirib, qayta urinib ko‘ring';

  @override
  String get frCancelFailed =>
      'So‘rov bekor qilinmadi — internetni tekshirib, qayta urinib ko‘ring';

  @override
  String get frBlockFailed =>
      'Bloklab bo‘lmadi — internetni tekshirib, qayta urinib ko‘ring';

  @override
  String get frSignInSocial =>
      'Do‘st qo‘shish va birga o‘ynash uchun hisobga kiring';

  @override
  String get frRequestSent => 'Do‘stlik so‘rovi yuborildi!';

  @override
  String get frRequestAccepted => 'Do‘stlik so‘rovi qabul qilindi!';

  @override
  String get frRequestRejected => 'Do‘stlik so‘rovi rad etildi';

  @override
  String get frRequestCancelled => 'Do‘stlik so‘rovi bekor qilindi';

  @override
  String frChallengeSent(Object name) {
    return '🎮 $name matchga chaqirildi!';
  }

  @override
  String get frChallengeFailed => 'Chaqiruv yuborilmadi — qayta urinib ko‘ring';

  @override
  String frBlocked(Object name) {
    return '$name bloklandi';
  }

  @override
  String frUnblocked(Object name) {
    return '$name blokdan olindi';
  }

  @override
  String get frUnblockFailed => 'Blokdan olinmadi — qayta urinib ko‘ring';

  @override
  String frRemoved(Object name) {
    return '$name do‘stlardan o‘chirildi';
  }

  @override
  String frBlockTitle(Object name) {
    return '$name bloklansinmi?';
  }

  @override
  String get frBlockBody =>
      'Do‘stlaringizdan o‘chiriladi, sizga do‘stlik so‘rovi yoki matchga chaqiruv yubora olmaydi. Bu haqda unga xabar bormaydi.';

  @override
  String get frBlock => 'Bloklash';

  @override
  String get frNoBlocked => 'Hech kimni bloklamagansiz.';

  @override
  String get frUnblock => 'Blokdan olish';

  @override
  String frHighScoreLine(Object score) {
    return 'Rekord: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Jami o‘yinlar: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Daraja: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Holat: “$status”';
  }

  @override
  String frRemoveBody(Object name) {
    return '$name do‘stlardan o‘chirilsinmi?';
  }

  @override
  String get frRemove => 'Ha';

  @override
  String get frLeaderboardSubtitle => 'Do‘stlar bilan bellashing';

  @override
  String get frLoadingLeaderboard => 'Reyting yuklanmoqda...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Shaxsiy reytingni ko‘rish uchun do‘st qo‘shing!';

  @override
  String get frAddFriends => 'Do‘st qo‘shish';

  @override
  String get tnTitle => 'Turnirlar';

  @override
  String get tnActive => 'Faol';

  @override
  String get tnHistory => 'Tarix';

  @override
  String get tnMyStats => 'Statistikam';

  @override
  String get tnLoading => 'Turnirlar yuklanmoqda...';

  @override
  String get tnNoActive => 'Faol turnirlar yo‘q';

  @override
  String get tnNoActiveSub => 'Yangi turnirlar uchun keyinroq kiring!';

  @override
  String get tnNoHistory => 'Turnirlar tarixi bo‘sh';

  @override
  String get tnNoHistorySub =>
      'Tarix paydo bo‘lishi uchun turnirlarda qatnashing!';

  @override
  String get tnNoStats => 'Turnir statistikasi yo‘q';

  @override
  String get tnNoStatsSub =>
      'Natijalaringizni kuzatish uchun turnirga qo‘shiling!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max o‘yinchi';
  }

  @override
  String get tnJoined => 'Qatnashyapsiz';

  @override
  String tnBestScoreChip(Object score) {
    return 'Rekord: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return '$rank-o‘rin - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta mukofot bor',
      one: '$count ta mukofot bor',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Batafsil →';

  @override
  String get tnOverviewCard => 'Turnirlar bo‘yicha';

  @override
  String get tnWins => 'G‘alaba';

  @override
  String get tnTopThree => 'Top-3 o‘rinlar';

  @override
  String get tnBestScore => 'Eng yaxshi ball';

  @override
  String get tnDetailedStats => 'Batafsil statistika';

  @override
  String get tnTotalAttempts => 'Jami urinishlar';

  @override
  String get tnWinRate => 'G‘alaba foizi';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'O‘rtacha natija';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Turnir topilmadi';

  @override
  String get tnLoadFailed => 'Turnir yuklanmadi';

  @override
  String get tnLoadingTournament => 'Turnir yuklanmoqda...';

  @override
  String get tnGoBack => 'Ortga';

  @override
  String get tnParticipating => 'Siz qatnashyapsiz!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Rekord: $score • Urinishlar: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return '$rank-o‘rin';
  }

  @override
  String get tnOverview => 'Umumiy';

  @override
  String get tnLeaderboard => 'Reyting';

  @override
  String get tnRules => 'Qoida';

  @override
  String get tnLeaderboardFailed => 'Reyting yuklanmadi';

  @override
  String get tnCheckConnection => 'Internetni tekshirib, qayta urinib ko‘ring.';

  @override
  String get tnNoParticipants => 'Hali qatnashchilar yo‘q';

  @override
  String get tnBeFirst => 'Birinchi bo‘lib qo‘shiling!';

  @override
  String get tnDescription => 'Tavsif';

  @override
  String get tnRewards => 'Mukofotlar';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count urinish',
      one: '$count urinish',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Turnir qoidalari';

  @override
  String get tnScoringSystem => 'Ball hisoblash';

  @override
  String get tnScoringBody =>
      'Yakuniy o‘rin uchun turnir davomidagi eng yuqori ballingiz hisoblanadi. Natijani yaxshilash uchun bir necha marta o‘ynashingiz mumkin.';

  @override
  String get tnJoining => 'KUTING…';

  @override
  String get tnJoin => 'TURNIRGA QO‘SHILISH';

  @override
  String get tnPlayNow => 'HOZIR O‘YNASH';

  @override
  String get tnProUnlimited => 'Pro · Cheksiz kirish';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Qolgan chiptalar: $count';
  }

  @override
  String get tnNoEntries => 'Chipta yo‘q — olish uchun QO‘SHILISHni bosing';

  @override
  String tnStarts(Object time) {
    return 'Start: $time';
  }

  @override
  String get tnRule1 => 'Ball hisoblanishi uchun turnir davomida o‘ynang';

  @override
  String get tnRule2 =>
      'Bir necha marta o‘ynash mumkin - faqat eng yuqori ball hisoblanadi';

  @override
  String get tnRule3 => 'Qatnashish uchun hisobga kirish shart';

  @override
  String get tnRule4 => 'Yakuniy o‘rinlar turnir oxirida aniqlanadi';

  @override
  String get tnRuleSpeed => 'Har 10 ballda o‘yin tezligi keskin oshadi';

  @override
  String get tnRuleSurvival =>
      'Ball yeyilgan yem emas, yashagan vaqt bo‘yicha beriladi';

  @override
  String get tnRuleNoWalls =>
      'Ilon devorga urilmaydi, ekranning narigi tomonidan chiqadi';

  @override
  String get tnRulePowerUps => 'Har 5 soniyada buster chiqadi';

  @override
  String get tnRulePerfect => 'Har qanday urilish o‘yinni darhol tugatadi';

  @override
  String get tnRuleClassic => 'Odatdagi ilon o‘yini qoidalari';

  @override
  String get tnJoinSuccess => 'Turnirga qo‘shildingiz!';

  @override
  String get tnJoinFailed => 'Turnirga qo‘shilib bo‘lmadi';

  @override
  String get tnJoinError => 'Turnirga qo‘shilishda xato';

  @override
  String get tnTierBronze => 'Bronza';

  @override
  String get tnTierSilver => 'Kumush';

  @override
  String get tnTierGold => 'Oltin';

  @override
  String get tnEntryRequired => 'Chipta kerak';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Bu turnirga qo‘shilish uchun $tier chipta kerak.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return '$tier chiptalar: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Pro obunachilari turnirlarga cheksiz kiradi.';

  @override
  String get tnFreeBronzeAdded => '🎉 Bepul Bronza turnir chiptasi berildi!';

  @override
  String get tnFreeEntryAd => 'Bepul chipta (reklama)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return '$tier chipta olish - $price';
  }

  @override
  String get acLocked => 'Yopiq';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% bajarildi';
  }

  @override
  String get acEmpty => 'Bu yerda yutuqlar yo‘q';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'So‘nggi';

  @override
  String get rpBest => 'Rekordlar';

  @override
  String get rpCrashes => 'Urilishlar';

  @override
  String get rpLoading => 'Takrorlar yuklanmoqda...';

  @override
  String get rpNoRecent => 'So‘nggi takrorlar yo‘q';

  @override
  String get rpNoBest => 'Rekord takrorlari yo‘q';

  @override
  String get rpNoCrashes => 'Urilish takrorlari yo‘q';

  @override
  String get rpEmptySub => 'Takrorlar paydo bo‘lishi uchun o‘ynang!';

  @override
  String get rpScore => 'Ball';

  @override
  String get rpDuration => 'Davomiylik';

  @override
  String get rpFood => 'Yem';

  @override
  String get rpFrames => 'Kadrlar';

  @override
  String get rpMaxLength => 'Eng uzun ilon';

  @override
  String get rpWatch => 'Ko‘rish';

  @override
  String get rpYesterday => 'Kecha';

  @override
  String get rpDeleteTitle => 'Takrorni o‘chirish';

  @override
  String rpDeleteBody(Object date) {
    return '$date takrori o‘chirilsinmi?';
  }

  @override
  String get rpDelete => 'O‘chirish';

  @override
  String get rpDeleted => 'Takror o‘chirildi';

  @override
  String get rpDeleteFailed => 'Takror o‘chirilmadi';

  @override
  String get lbWeeklySub =>
      'Shu haftadagi bitta o‘yinda eng yuqori ball bo‘yicha (yakshanba yangilanadi)';

  @override
  String get lbLoadingGlobal => 'Global reyting yuklanmoqda...';

  @override
  String get lbLoadingWeekly => 'Haftalik reyting yuklanmoqda...';

  @override
  String get lbNoScores => 'Hali natijalar yo‘q';

  @override
  String get lbNoWeekly => 'Bu hafta hali natijalar yo‘q';

  @override
  String get lbPlayThisWeek => 'Bu yerga chiqish uchun shu hafta o‘ynang!';

  @override
  String get lbAnonymous => 'Nomsiz';

  @override
  String get lbPts => 'ball';

  @override
  String bpClaimedToast(Object name) {
    return '$name olindi!';
  }

  @override
  String get bpLoading => 'Battle Pass yuklanmoqda...';

  @override
  String get bpXpEarned => '+50 Battle Pass XP oldingiz!';

  @override
  String bpHoursLeft(Object hours) {
    return '$hours soat qoldi';
  }

  @override
  String get bpSeasonCompleteUpper => 'MAVSUM YAKUNLANDI';

  @override
  String get bpSeasonCosmicSerpent => 'Koinot iloni mavsumi';

  @override
  String get bpUnlockedEverything =>
      'Bu mavsumning barcha bosqichlarini ochdingiz.';

  @override
  String bpTierN(Object tier) {
    return '$tier-bosqich';
  }

  @override
  String get bpUnlockWithPro => 'PRO BILAN OCHISH';

  @override
  String get bpAvailableNow => 'HOZIR OLISH MUMKIN';

  @override
  String bpTierAbbrev(Object tier) {
    return 'B$tier';
  }

  @override
  String get bpClaim => 'OLISH';

  @override
  String get bpPremiumWaiting => 'Premium mukofotlar kutmoqda';

  @override
  String get bpSubscribeToClaim => 'Olish uchun Pro’ga obuna bo‘ling.';

  @override
  String get bpHideTiers => 'Yashirish';

  @override
  String bpViewAllTiers(Object count) {
    return 'Barcha $count bosqichni ko‘rish';
  }

  @override
  String bpTierUpperN(Object tier) {
    return '$tier-BOSQICH';
  }

  @override
  String get bpUnlocked => 'Ochildi';

  @override
  String bpReachTier(Object tier) {
    return 'Ochish uchun $tier-bosqichga yeting';
  }

  @override
  String get bpBetweenSeasons => 'Mavsumlar orasi';

  @override
  String get bpNoSeasonBody =>
      'Hozir Battle Pass yo‘q — keyingi mavsum o‘zi boshlanadi. Tez orada yana kiring.';

  @override
  String get bpCheckNewSeason => 'Yangi mavsumni tekshirish';

  @override
  String get pbActiveSub => 'Sizga barcha premium imkoniyatlar ochiq';

  @override
  String get pbYourPlan => 'Rejangiz';

  @override
  String get pbPlanMonthly => 'Oylik';

  @override
  String get pbPlanYearly => 'Yillik';

  @override
  String pbRenewsOn(Object date) {
    return 'Uzayadi: $date';
  }

  @override
  String get pbSwitchToYearly => 'Yillikka o‘tish';

  @override
  String get pbSwitchToMonthly => 'Oylikka o‘tish';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Bugundan boshlanadi. Bu oyning qolgani hisobga olinadi, bir yil 12 oydan arzon.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'To‘langan yil tugagach boshlanadi. Bugun pul yechilmaydi.';

  @override
  String get pbManageSubscription => 'Obunani boshqarish';

  @override
  String get pbManageBlurb => 'Do‘konda bekor qilish yoki to‘lovni yangilash';

  @override
  String get pbSwitchedToYearly => 'Yillik rejaga o‘tdingiz';

  @override
  String get pbSwitchedToMonthly => 'Bu davr tugagach oylik reja boshlanadi';

  @override
  String get pbAllUnlocked => 'Quyidagi hammasi sizniki';

  @override
  String get pbFeatLucky => 'Omadli ovchi — ko‘proq maxsus yem';

  @override
  String get pbFeatLuckyDesc =>
      'Har o‘yinda 50 ballik noyob maxsus yem chiqish ehtimoli +50%';

  @override
  String get pbFeatPowerUps => 'O‘yinda ko‘proq buster';

  @override
  String get pbFeatPowerUpsDesc =>
      'O‘yin paytida maydonda busterlar chiqishi +30%';

  @override
  String get pbFeatTournament => 'Turnirlar';

  @override
  String get pbFeatTournamentDesc =>
      'Pro davomida har bir turnirga bepul kiring, yana har to‘lov davrida bittadan Bronza, Kumush va Oltin chipta — ular sizda qoladi';

  @override
  String get pbNotAvailable => 'Premium obuna hozir mavjud emas';

  @override
  String get eaTitleSignIn => 'Email orqali kirish';

  @override
  String get eaExplainer =>
      'Hisobingizga email va parol qo‘shing: xarid qilish, qayta o‘rnatganda tiklash va istalgan qurilmadan kirish uchun.';

  @override
  String get eaLinkExisting => 'Mavjudini ulash';

  @override
  String get eaSignIn => 'Kirish';

  @override
  String get eaCreateAccount => 'Hisob ochish';

  @override
  String get eaForgotPassword => 'Parolni unutdingizmi?';

  @override
  String get eaLinkToExisting => 'Mavjud hisobga ulash';

  @override
  String get eaMinChars => 'Kamida 8 ta belgi';

  @override
  String eaMinCharsN(Object count) {
    return 'Kamida $count ta belgi';
  }

  @override
  String get eaCreateAndLink => 'Hisob ochish va ulash';

  @override
  String get eaEmail => 'Email';

  @override
  String get eaEmailRequired => 'Email kiritilishi shart';

  @override
  String get eaEmailInvalid => 'To‘g‘ri email kiriting';

  @override
  String get eaPassword => 'Parol';

  @override
  String get eaPasswordRequired => 'Parol kiritilishi shart';

  @override
  String get eaForgotFirst =>
      'Avval yuqoriga emailingizni yozing, keyin “Parolni unutdingizmi?”ni bosing.';

  @override
  String eaResetSent(Object email) {
    return 'Parolni tiklash xati $email manziliga yuborildi.';
  }

  @override
  String get eaErrInvalidEmail => 'Bu email manzili noto‘g‘ri.';

  @override
  String get eaErrDisabled => 'Bu hisob o‘chirib qo‘yilgan.';

  @override
  String get eaErrNoAccount => 'Bu email bilan hisob topilmadi.';

  @override
  String get eaErrWrongCreds => 'Email yoki parol noto‘g‘ri.';

  @override
  String get eaErrEmailInUse =>
      'Bu email bilan hisob allaqachon bor. O‘sha hisobga kirib ko‘ring.';

  @override
  String get eaErrWeakPassword =>
      'Parol juda oddiy. Kamida 8 ta belgi kiriting.';

  @override
  String get eaErrNotEnabled =>
      'Email/parol orqali kirish yoqilmagan. Yordam xizmatiga yozing.';

  @override
  String get eaErrTooMany =>
      'Urinishlar juda ko‘p. Bir necha daqiqa kutib, qayta urining.';

  @override
  String get eaErrNetwork => 'Tarmoq xatosi. Internetni tekshiring.';

  @override
  String get eaErrAlreadyLinked => 'Bu hisob email/parolga allaqachon ulangan.';

  @override
  String get eaErrRecentLogin =>
      'Xavfsizlik uchun ulashdan oldin qaytadan kiring.';

  @override
  String get eaErrGeneric => 'Nimadir xato ketdi. Qayta urinib ko‘ring.';

  @override
  String get faChooseHow => 'Qanday o‘ynashni tanlang:';

  @override
  String get faSigningIn => 'Hisobga kirilmoqda...';

  @override
  String get faSignInEmail => 'Email orqali kirish';

  @override
  String get faContinueGuest => 'Mehmon bo‘lib o‘ynash';

  @override
  String get faReviewNote =>
      'Davom etishdan oldin Maxfiylik siyosati va Foydalanish shartlarini ko‘rib chiqing';

  @override
  String get faAgreeCheckbox =>
      'Maxfiylik siyosati va Foydalanish shartlarini o‘qidim va roziman';

  @override
  String get faContinueToSignIn => 'Kirishga o‘tish';

  @override
  String get faAppleFailed =>
      'Apple orqali kirib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get faGoogleFailed =>
      'Google orqali kirib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get faUnexpected => 'Kutilmagan xato yuz berdi. Qayta urinib ko‘ring.';

  @override
  String get faGuestFailed =>
      'Mehmon bo‘lib kirib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get ldInitializing => 'Snake Classic ishga tushmoqda...';

  @override
  String get ldStepCore => 'Asosiy tizimlar ishga tushmoqda...';

  @override
  String get ldStepProfile => 'Profilingiz yaratilmoqda...';

  @override
  String get ldStepPrefs => 'Sozlamalaringiz yuklanmoqda...';

  @override
  String get ldStepCloud => 'Bulut bilan sinxronlanmoqda...';

  @override
  String get ldStepGameData => 'O‘yin ma’lumotlari yuklanmoqda...';

  @override
  String get ldStepAudio => 'Ovoz sozlanmoqda...';

  @override
  String get ldStepAds => 'Mukofotlar tayyorlanmoqda...';

  @override
  String get ldStepSetup => 'Sozlash holati tekshirilmoqda...';

  @override
  String get ldWelcome => 'Xush kelibsiz!';

  @override
  String get ldReady => 'O‘yinga tayyor!';

  @override
  String ldInitFailed(Object error) {
    return 'Ishga tushmadi: $error';
  }

  @override
  String get ldRetrying => 'Qayta ishga tushirilmoqda...';

  @override
  String get ldInitFailedUpper => 'ISHGA TUSHMADI';

  @override
  String get ldRetryUpper => 'QAYTA URINISH';

  @override
  String get pgPreparing => 'ARENA TAYYORLANMOQDA';

  @override
  String get pgTournamentMode => 'TURNIR REJIMI';

  @override
  String get pgDPadControls => 'D-pad boshqaruvi';

  @override
  String get pgSwipeControls => 'Surib boshqarish';

  @override
  String get pgLevel => 'DARAJA';

  @override
  String get pgBest => 'REKORD';

  @override
  String get pgGames => 'O‘YINLAR';

  @override
  String get pgTapToStart => 'BOSHLASH UCHUN EKRANGA BOSING';

  @override
  String get wtWelcomeTitle => 'O‘yinga xush kelibsiz!';

  @override
  String get wtWelcomeMsg =>
      'Snake Classic’ni o‘ynashni o‘rganamiz. Bu qisqa darslik asosiy narsalarni ko‘rsatadi.';

  @override
  String get wtHudTitle => 'O‘yin ma’lumoti';

  @override
  String get wtHudMsg =>
      'Yuqori qatorda ball, daraja va rekordingiz ko‘rinadi. O‘ynab turib natijangizni kuzating!';

  @override
  String get wtControlsTitle => 'Boshqaruv';

  @override
  String get wtControlsMsg =>
      'Yo‘nalishni maydonni surib, ekrandagi D-pad, burilish tugmalari yoki joystik bilan yoxud strelkalar bilan o‘zgartiring. O‘zingizga qulayini Sozlamalar → Boshqaruvdan yoki pauza menyusidan tanlang.';

  @override
  String get wtPracticeRightTitle => 'Sinab ko‘ring — O‘NGGA buring';

  @override
  String get wtPracticeRightMsg =>
      'Davom etish uchun o‘ngga buring. Surish, D-pad yoki strelkalar — hammasi bo‘ladi.';

  @override
  String get wtPracticeUpTitle => 'Zo‘r — endi TEPAGA buring';

  @override
  String get wtPracticeUpMsg => 'Davom etish uchun tepaga buring.';

  @override
  String get wtFoodTitle => 'Yeng va o‘sing';

  @override
  String get wtFoodMsg =>
      'Ilonni maydonda chiqqan yemga olib boring. Har bir yem uni uzunroq qiladi!';

  @override
  String get wtComboTitle => 'Kombo yig‘ing';

  @override
  String get wtComboMsg =>
      'O‘lmasdan ketma-ket yem yeb, kombo yig‘ing. 5 ta yemda 1.5×, 10 tada 2×, 20 tada 3× olasiz. Kombo o‘sgan sari ball yonidagi olov belgisi qizib, lipillaydi.';

  @override
  String get wtPowerUpsTitle => 'Busterlar';

  @override
  String get wtPowerUpsMsg =>
      'Ba’zida yaltiroq belgilar chiqadi — yeb, ishga tushiring. Belgi atrofidagi halqa ta’sir tugagan sari kamayadi, pauzada esa vaqt to‘xtab turadi.';

  @override
  String get wtWallsTitle => 'Devordan qoching!';

  @override
  String get wtWallsMsg =>
      'Maydon chetiga urilmang - devorga urilsangiz, o‘yin tugaydi!';

  @override
  String get wtSelfTitle => 'O‘zingizga urilmang!';

  @override
  String get wtSelfMsg =>
      'Ilon uzaygan sari ehtiyot bo‘ling: o‘z tanangizga urilib ketmang!';

  @override
  String get wtPauseTitle => 'Istalgan payt pauza';

  @override
  String get wtPauseMsg =>
      'O‘yinni to‘xtatish uchun pauza belgisini bosing. U yerda davom ettirish, qayta boshlash, O‘yin qo‘llanmasini ochish, darslikni qayta ko‘rish, boshqaruvni almashtirish yoki Katakma-katak yurishni yoqish mumkin.';

  @override
  String get wtReadyTitle => 'Tayyorsiz!';

  @override
  String get wtReadyMsg =>
      'Omad! Kombo, busterlar, rejimlar va urilishlar haqida istalgan payt pauza menyusidagi O‘yin qo‘llanmasidan o‘qing. Maqsadlarga yetganda ochiladigan yutuqlarni Profilda ko‘ring.';

  @override
  String get wtStartPlaying => 'O‘yinni boshlash!';

  @override
  String get wtSkipTutorial => 'O‘tkazib yuborish';

  @override
  String get wtSwipeRightUpper => 'O‘NGGA BURING';

  @override
  String get wtSwipeLeftUpper => 'CHAPGA BURING';

  @override
  String get wtSwipeUpUpper => 'TEPAGA BURING';

  @override
  String get wtSwipeDownUpper => 'PASTGA BURING';

  @override
  String get wtSwipeAnywhereScreen => 'Surish, D-pad yoki strelkalar';

  @override
  String get wtSwipeAnywhere => 'Navbat sizda!';

  @override
  String get wtGotIt => 'Tushundim!';

  @override
  String get wtNext => 'Keyingi';

  @override
  String get wtSkip => 'O‘tkazish';

  @override
  String get wtWaiting => 'Kutilmoqda...';

  @override
  String get hwDailyTitle => 'Kunlik topshiriqlar';

  @override
  String get hwDailyMsg =>
      'Kunlik topshiriqlarni bajarib, bonus tanga va mukofotlar oling. Har kuni yangi topshiriqlar!';

  @override
  String get hudTournamentBadge => 'TURNIR';

  @override
  String get poStore => 'Do‘kon';

  @override
  String get poSnapOn => 'KATAK: BOR';

  @override
  String get poSnapOff => 'KATAK: YO‘Q';

  @override
  String get updateReadyTitle => 'Yangilanish tayyor';

  @override
  String get updateReadyRestart => 'Qayta ochish';

  @override
  String get poUpdateReady => 'YANGILASH UCHUN QAYTA OCHING';

  @override
  String get poHowToPlay => 'O‘YIN QOIDASI';

  @override
  String get poGameGuide => 'QO‘LLANMA';

  @override
  String get dcTitle => 'Kunlik topshiriqlar';

  @override
  String get dcNoChallenges => 'Hozircha topshiriqlar yo‘q';

  @override
  String get dcAllComplete => 'Hammasi bajarildi!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'Klassik ilon o‘yini, yangicha ko‘rinishda.';

  @override
  String get crChipModes => 'Rejimlar';

  @override
  String get crChipAchievements => 'Yutuqlar';

  @override
  String get crChipDaily => 'Kunlik';

  @override
  String get crChipLeaderboards => 'Reyting';

  @override
  String get crChipCosmetics => 'Bezaklar';

  @override
  String get crCraftedBy => 'Muallif';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Barcha huquqlar himoyalangan';
  }

  @override
  String get gbSpeedNormal => 'Oddiy';

  @override
  String get gbSpeedFast => 'Tez';

  @override
  String get gbSpeedFaster => 'Tezroq';

  @override
  String get gbSpeedBlazing => 'Yashindek';

  @override
  String get gbSpeedInsane => 'Aqldan oz';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Uzunlik';

  @override
  String get gbSpeed => 'Tezlik';

  @override
  String get rarityCommon => 'Oddiy';

  @override
  String get rarityRare => 'Noyob';

  @override
  String get rarityEpic => 'Epik';

  @override
  String get rarityLegendary => 'Afsonaviy';

  @override
  String get rarityDiamond => 'Olmos';

  @override
  String get achTitleFirstBite => 'Birinchi luqma';

  @override
  String get achDescFirstBite => 'Birinchi ballni oling';

  @override
  String get achTitleGettingStarted => 'Boshlandi';

  @override
  String get achDescGettingStarted => '100 ball to‘plang';

  @override
  String get achTitleHighScorer => 'Ball ovchisi';

  @override
  String get achDescHighScorer => 'Bir o‘yinda 500 ball to‘plang';

  @override
  String get achTitleMasterScorer => 'Ball ustasi';

  @override
  String get achDescMasterScorer => 'Bir o‘yinda 1000 ball to‘plang';

  @override
  String get achTitleLegendaryScorer => 'Ball afsonasi';

  @override
  String get achDescLegendaryScorer => 'Bir o‘yinda 2000 ball to‘plang';

  @override
  String get achTitleFirstGame => 'Birinchi o‘yin';

  @override
  String get achDescFirstGame => 'Birinchi o‘yinni o‘ynang';

  @override
  String get achTitleRegularPlayer => 'Doimiy o‘yinchi';

  @override
  String get achDescRegularPlayer => '10 marta o‘ynang';

  @override
  String get achTitleDedicatedPlayer => 'Sodiq o‘yinchi';

  @override
  String get achDescDedicatedPlayer => '50 marta o‘ynang';

  @override
  String get achTitleSnakeEnthusiast => 'Ilon ishqibozi';

  @override
  String get achDescSnakeEnthusiast => '100 marta o‘ynang';

  @override
  String get achTitleSnakeAddict => 'Ilonsiz turolmaydi';

  @override
  String get achDescSnakeAddict => '500 marta o‘ynang';

  @override
  String get achTitleSurvivor => 'Omon qolgan';

  @override
  String get achDescSurvivor => '60 soniya omon qoling';

  @override
  String get achTitleEndurance => 'Chidamli';

  @override
  String get achDescEndurance => '2 daqiqa omon qoling';

  @override
  String get achTitleMarathon => 'Marafon';

  @override
  String get achDescMarathon => '5 daqiqa omon qoling';

  @override
  String get achTitleNoWalls => 'Devordan uzoq';

  @override
  String get achDescNoWalls => 'Devorga urilmay 5 marta o‘ynang';

  @override
  String get achTitleSpeedster => 'Tezlik shaydosi';

  @override
  String get achDescSpeedster => '10-darajaga yeting (eng yuqori tezlik)';

  @override
  String get achTitlePerfectionist => 'Mukammalchi';

  @override
  String get achDescPerfectionist => 'O‘zingizga urilmay o‘yinni tugating';

  @override
  String get achTitleAllFoodTypes => 'Oshxo‘r';

  @override
  String get achDescAllFoodTypes => 'Bir o‘yinda 3 xil yemning hammasini yeng';

  @override
  String get achTitleHalfGrand => 'Besh ming';

  @override
  String get achDescHalfGrand => 'Bir o‘yinda 5 000 ball to‘plang';

  @override
  String get achTitleScoreSniper => 'Ball mergani';

  @override
  String get achDescScoreSniper => 'Bir o‘yinda 10 000 ball to‘plang';

  @override
  String get achTitleFiveDigitClub => 'Besh xonalilar klubi';

  @override
  String get achDescFiveDigitClub => 'Bir o‘yinda 25 000 ball to‘plang';

  @override
  String get achTitleScoreTycoon => 'Ball boyvachchasi';

  @override
  String get achDescScoreTycoon => 'Bir o‘yinda 50 000 ball to‘plang';

  @override
  String get achTitleScoreGod => 'Ball sultoni';

  @override
  String get achDescScoreGod => 'Bir o‘yinda 100 000 ball to‘plang';

  @override
  String get achTitlePointCollector => 'Ball yig‘uvchi';

  @override
  String get achDescPointCollector => 'Jami 10 000 ball to‘plang';

  @override
  String get achTitlePointHoarder => 'Ball xazinasi';

  @override
  String get achDescPointHoarder => 'Jami 100 000 ball to‘plang';

  @override
  String get achTitleHalfMillionClub => 'Yarim million klubi';

  @override
  String get achDescHalfMillionClub => 'Jami 500 000 ball to‘plang';

  @override
  String get achTitlePointMillionaire => 'Ball millioneri';

  @override
  String get achDescPointMillionaire => 'Jami 1 000 000 ball to‘plang';

  @override
  String get achTitleDecamillionaire => 'O‘n millioner';

  @override
  String get achDescDecamillionaire => 'Jami 10 000 000 ball to‘plang';

  @override
  String get achTitleSnakeVeteran => 'Ilon faxriysi';

  @override
  String get achDescSnakeVeteran => '1 000 marta o‘ynang';

  @override
  String get achTitleSnakeLegend => 'Ilon afsonasi';

  @override
  String get achDescSnakeLegend => '5 000 marta o‘ynang';

  @override
  String get achTitleIronWill => 'Temir iroda';

  @override
  String get achDescIronWill => 'Bir o‘yinda 10 daqiqa omon qoling';

  @override
  String get achTitleEternalSnake => 'Mangu ilon';

  @override
  String get achDescEternalSnake => 'Bir o‘yinda 20 daqiqa omon qoling';

  @override
  String get achTitleTimeLord => 'Vaqt hukmdori';

  @override
  String get achDescTimeLord => 'Bir o‘yinda 30 daqiqa omon qoling';

  @override
  String get achTitleFirstBiteSnack => 'Yengil tamaddi';

  @override
  String get achDescFirstBiteSnack => 'Bir o‘yinda 5 ta yem yeng';

  @override
  String get achTitleHungrySnake => 'Och ilon';

  @override
  String get achDescHungrySnake => 'Bir o‘yinda 20 ta yem yeng';

  @override
  String get achTitleFamished => 'Juda och';

  @override
  String get achDescFamished => 'Bir o‘yinda 50 ta yem yeng';

  @override
  String get achTitleRavenous => 'Ochofat';

  @override
  String get achDescRavenous => 'Bir o‘yinda 100 ta yem yeng';

  @override
  String get achTitleInsatiable => 'To‘ymas';

  @override
  String get achDescInsatiable => 'Bir o‘yinda 200 ta yem yeng';

  @override
  String get achTitleBlackHoleStomach => 'Qorni qora tuynuk';

  @override
  String get achDescBlackHoleStomach => 'Bir o‘yinda 500 ta yem yeng';

  @override
  String get achTitleFoodieApprentice => 'Yeyish shogirdi';

  @override
  String get achDescFoodieApprentice => 'Jami 100 ta yem yeng';

  @override
  String get achTitleFoodiePro => 'Yeyish bilimdoni';

  @override
  String get achDescFoodiePro => 'Jami 1 000 ta yem yeng';

  @override
  String get achTitleFoodieMaster => 'Yeyish ustasi';

  @override
  String get achDescFoodieMaster => 'Jami 10 000 ta yem yeng';

  @override
  String get achTitleFoodieGod => 'Yeyish sultoni';

  @override
  String get achDescFoodieGod => 'Jami 50 000 ta yem yeng';

  @override
  String get achTitleQuickPlayer => 'Bir soatlik';

  @override
  String get achDescQuickPlayer => 'Jami 1 soat o‘ynang';

  @override
  String get achTitleEngagedPlayer => 'Berilgan o‘yinchi';

  @override
  String get achDescEngagedPlayer => 'Jami 10 soat o‘ynang';

  @override
  String get achTitleHardcorePlayer => 'Haqiqiy geymer';

  @override
  String get achDescHardcorePlayer => 'Jami 50 soat o‘ynang';

  @override
  String get achTitleSnakeObsessed => 'Ilonga mukkasidan ketgan';

  @override
  String get achDescSnakeObsessed => 'Jami 100 soat o‘ynang';

  @override
  String get achTitleTouchGrass => 'Ko‘chaga chiq';

  @override
  String get achDescTouchGrass =>
      'Jami 250 soat o‘ynang — balki toza havo olarsiz?';

  @override
  String get achTitleLevel5 => 'Shogird';

  @override
  String get achDescLevel5 => '5-darajaga yeting';

  @override
  String get achTitleLevel10 => 'Xalfa';

  @override
  String get achDescLevel10 => '10-darajaga yeting';

  @override
  String get achTitleLevel25 => 'Bilimdon';

  @override
  String get achDescLevel25 => '25-darajaga yeting';

  @override
  String get achTitleLevel50 => 'Usta';

  @override
  String get achDescLevel50 => '50-darajaga yeting';

  @override
  String get achTitleLevel100 => 'Grossmeyster';

  @override
  String get achDescLevel100 => '100-darajaga yeting';

  @override
  String get achTitleClassicInitiate => 'Klassika: ilk qadam';

  @override
  String get achDescClassicInitiate => 'Klassik rejimda 10 ta o‘yinni tugating';

  @override
  String get achTitleClassicVeteran => 'Klassika faxriysi';

  @override
  String get achDescClassicVeteran => 'Klassik rejimda 100 ta o‘yinni tugating';

  @override
  String get achTitleClassic1000 => 'Klassika bilimdoni';

  @override
  String get achDescClassic1000 => 'Klassik rejimda 1 000 ball to‘plang';

  @override
  String get achTitleClassic5000 => 'Klassika maestrosi';

  @override
  String get achDescClassic5000 => 'Klassik rejimda 5 000 ball to‘plang';

  @override
  String get achTitleZenInitiate => 'Zen: ilk qadam';

  @override
  String get achDescZenInitiate => 'Zen rejimida 10 ta o‘yin tugating';

  @override
  String get achTitleZenGarden => 'Zen bog‘i';

  @override
  String get achDescZenGarden => 'Zen rejimida 500 ball yig‘ing';

  @override
  String get achTitleZenMaster => 'Zen ustasi';

  @override
  String get achDescZenMaster => 'Zen rejimida 5 000 ball to‘plang';

  @override
  String get achTitleSpeedInitiate => 'Tezlikka chanqoq';

  @override
  String get achDescSpeedInitiate => 'Tezlik sinovida 10 ta o‘yinni tugating';

  @override
  String get achTitleSpeedrunner => 'Spidraner';

  @override
  String get achDescSpeedrunner => 'Tezlik sinovida 500 ball to‘plang';

  @override
  String get achTitleLightning => 'Chaqmoq';

  @override
  String get achDescLightning => 'Tezlik sinovida 2 000 ball to‘plang';

  @override
  String get achTitleMultifoodInitiate => 'Yem olami';

  @override
  String get achDescMultifoodInitiate => 'Mo‘l yemda 10 ta o‘yinni tugating';

  @override
  String get achTitleBuffet => 'Bufet';

  @override
  String get achDescBuffet => 'Mo‘l yemda 1 000 ball to‘plang';

  @override
  String get achTitleSmorgasbord => 'Dasturxon';

  @override
  String get achDescSmorgasbord => 'Mo‘l yemda 5 000 ball to‘plang';

  @override
  String get achTitleSurvivalInitiate => 'Omon qolish: ilk qadam';

  @override
  String get achDescSurvivalInitiate => 'Omon qolishda 10 ta o‘yinni tugating';

  @override
  String get achTitleSurvivalPro => 'Omon qolish ustasi';

  @override
  String get achDescSurvivalPro => 'Omon qolish rejimida 5 daqiqa yashang';

  @override
  String get achTitleLastSnakeStanding => 'Oxirgi qolgan ilon';

  @override
  String get achDescLastSnakeStanding => 'Omon qolishda 2 500 ball oling';

  @override
  String get achTitleTimeattackInitiate => 'Vaqt raqibi';

  @override
  String get achDescTimeattackInitiate =>
      'Vaqtga qarshida 10 ta o‘yinni tugating';

  @override
  String get achTitleBeatTheClock => 'Vaqtdan ustun';

  @override
  String get achDescBeatTheClock =>
      'Vaqtga qarshida to‘liq 3 daqiqa omon qoling';

  @override
  String get achTitleTimeattackMaster => 'Vaqtga qarshi ustasi';

  @override
  String get achDescTimeattackMaster => 'Vaqtga qarshida 3 000 ball to‘plang';

  @override
  String get achTitleComboStarter => 'Kombo: ilk qadam';

  @override
  String get achDescComboStarter => 'Bir o‘yinda 5x kombo qiling';

  @override
  String get achTitleComboMaster => 'Kombo ustasi';

  @override
  String get achDescComboMaster => 'Bir o‘yinda 10x kombo qiling';

  @override
  String get achTitleComboPro => 'Kombo bilimdoni';

  @override
  String get achDescComboPro => 'Bir o‘yinda 20x kombo qiling';

  @override
  String get achTitleComboGod => 'Kombo sultoni';

  @override
  String get achDescComboGod => 'Bir o‘yinda 50x kombo qiling';

  @override
  String get achTitleComboLegend => 'Kombo afsonasi';

  @override
  String get achDescComboLegend => 'Bir o‘yinda 100x kombo qiling';

  @override
  String get achTitleGrowingSnake => 'O‘sayotgan ilon';

  @override
  String get achDescGrowingSnake => 'Ilon uzunligini 20 taga yetkazing';

  @override
  String get achTitleBigSnake => 'Katta ilon';

  @override
  String get achDescBigSnake => 'Ilon uzunligini 50 taga yetkazing';

  @override
  String get achTitleHugeSnake => 'Ulkan ilon';

  @override
  String get achDescHugeSnake => 'Ilon uzunligini 100 taga yetkazing';

  @override
  String get achTitleMassiveSnake => 'Bahaybat ilon';

  @override
  String get achDescMassiveSnake => 'Ilon uzunligini 200 taga yetkazing';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Ilon uzunligini 500 taga yetkazing';

  @override
  String get achTitleFirstPowerUp => 'Kuch oldim!';

  @override
  String get achDescFirstPowerUp => 'Birinchi busteringizni oling';

  @override
  String get achTitlePowerPlayer => 'Kuchli o‘yinchi';

  @override
  String get achDescPowerPlayer => 'Jami 10 ta buster yig‘ing';

  @override
  String get achTitlePowerHungry => 'Kuchga och';

  @override
  String get achDescPowerHungry => 'Jami 50 ta buster yig‘ing';

  @override
  String get achTitlePowerAddict => 'Bustersiz turolmaydi';

  @override
  String get achDescPowerAddict => 'Jami 200 ta buster yig‘ing';

  @override
  String get achTitlePowerMaster => 'Buster ustasi';

  @override
  String get achDescPowerMaster => 'Jami 1 000 ta buster yig‘ing';

  @override
  String get achTitleVarietyPack => 'Hammasidan bittadan';

  @override
  String get achDescVarietyPack =>
      '4 xil busterning har birini kamida bir marta oling';

  @override
  String get achTitleSpeedDemon => 'Tezlik jinnisi';

  @override
  String get achDescSpeedDemon => '25 ta Tezlashtirgich yig‘ing';

  @override
  String get achTitleImmortalStreak => 'O‘lmas';

  @override
  String get achDescImmortalStreak => '25 ta O‘lmaslik busterini yig‘ing';

  @override
  String get achTitleSpecialDiet => 'Maxsus parhez';

  @override
  String get achDescSpecialDiet => 'Jami 50 ta maxsus yem yeng';

  @override
  String get achTitleBonusHunter => 'Bonus ovchisi';

  @override
  String get achDescBonusHunter => 'Jami 100 ta bonus yem yeng';

  @override
  String get achTitleUntouchable5 => 'Tegib bo‘lmas';

  @override
  String get achDescUntouchable5 =>
      '5 ta bexato o‘yin o‘ynang (urilmasdan, 30+ soniya)';

  @override
  String get achTitleUntouchable20 => 'Benuqson';

  @override
  String get achDescUntouchable20 => '20 ta bexato o‘yin o‘ynang';

  @override
  String get achTitleUntouchable50 => 'Tegib bo‘lmas afsona';

  @override
  String get achDescUntouchable50 => '50 ta bexato o‘yin o‘ynang';

  @override
  String get achTitleHotStreak => 'Qizg‘in seriya';

  @override
  String get achDescHotStreak =>
      'Ketma-ket 5 o‘yin: 0 dan ko‘p ball va 30+ soniya';

  @override
  String get achTitleOnFire => 'Olovdek';

  @override
  String get achDescOnFire => '10 o‘yinlik seriya (har biri 30+ s)';

  @override
  String get achTitleUnstoppable => 'To‘xtatib bo‘lmas';

  @override
  String get achDescUnstoppable => '25 o‘yinlik seriya (har biri 30+ s)';

  @override
  String get achTitleDailyThree => 'Har kuni o‘yinda';

  @override
  String get achDescDailyThree => 'Ketma-ket 3 kun o‘ynang';

  @override
  String get achTitleWeekWarrior => 'Hafta jangchisi';

  @override
  String get achDescWeekWarrior => 'Ketma-ket 7 kun o‘ynang';

  @override
  String get achTitleVelocity => 'Shiddat';

  @override
  String get achDescVelocity => 'Bir o‘yinda 15-darajaga yeting';

  @override
  String get achTitleMachSpeed => 'Tovushdan tez';

  @override
  String get achDescMachSpeed => 'Bir o‘yinda 20-darajaga yeting';

  @override
  String get achTitleCosmicSnake => 'Koinot iloni';

  @override
  String get achDescCosmicSnake => 'Bir o‘yinda 25-darajaga yeting';

  @override
  String get achTitleModeExplorer => 'Rejim kashfiyotchisi';

  @override
  String get achDescModeExplorer => '3 xil rejimda kamida bittadan o‘ynang';

  @override
  String get achTitleAllModePlayer => 'Hamma rejim ustasi';

  @override
  String get achDescAllModePlayer =>
      'Har bir rejimda kamida bir marta o‘ynang (8 rejim)';

  @override
  String get achTitleNightOwl => 'Tungi boyo‘g‘li';

  @override
  String get achDescNightOwl => 'Soat 0:00 va 5:00 orasida o‘yinni tugating';

  @override
  String get achTitleEarlyBird => 'Erta turgan';

  @override
  String get achDescEarlyBird =>
      'Ertalab 5:00 va 8:00 orasida o‘yinni tugating';

  @override
  String get achTitleWeekendWarrior => 'Dam olish jangchisi';

  @override
  String get achDescWeekendWarrior => 'Dam olish kunlari 10 ta o‘yin tugating';

  @override
  String get ppuMegaSpeedBoost => 'Mega Tezlashtirgich';

  @override
  String get ppuMegaInvincibility => 'Mega O‘lmaslik';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Ball ko‘paytirgich';

  @override
  String get ppuMegaSlowMotion => 'Mega Sekinlashuv';

  @override
  String get ppuTeleport => 'Teleport';

  @override
  String get ppuSizeReducer => 'Kichraytirgich';

  @override
  String get ppuScoreShield => 'Ball qalqoni';

  @override
  String get ppuComboMultiplier => 'Kombo ko‘paytirgich';

  @override
  String get ppuTimeWarp => 'Vaqt burmasi';

  @override
  String get ppuMagneticFood => 'Magnitli yem';

  @override
  String get ppuGhostMode => 'Arvoh rejimi';

  @override
  String get ppuDoubleTrouble => 'Qo‘sh balo';

  @override
  String get ppuLuckyCharm => 'Omad tumori';

  @override
  String get ppuPowerSurge => 'Kuch to‘lqini';

  @override
  String get bundleMegaPack => 'Mega busterlar to‘plami';

  @override
  String get bundleMegaPackDesc =>
      'Klassik busterlarning kuchaytirilgan turlari';

  @override
  String get skinClassic => 'Klassik';

  @override
  String get skinGolden => 'Oltin ilon';

  @override
  String get skinRainbow => 'Kamalak ilon';

  @override
  String get skinGalaxy => 'Galaktika iloni';

  @override
  String get skinDragon => 'Ajdar ilon';

  @override
  String get skinElectric => 'Elektr ilon';

  @override
  String get skinFire => 'Olov ilon';

  @override
  String get skinIce => 'Muz ilon';

  @override
  String get skinShadow => 'Soya ilon';

  @override
  String get skinNeon => 'Neon ilon';

  @override
  String get skinCrystal => 'Kristall ilon';

  @override
  String get skinCosmic => 'Koinot iloni';

  @override
  String get skinClassicDesc => 'Ilonning asl ko‘rinishi';

  @override
  String get skinGoldenDesc => 'Har harakatida yaltiraydigan oltin ilon';

  @override
  String get skinRainbowDesc => 'Kamalak ranglarida tovlanadigan ilon';

  @override
  String get skinGalaxyDesc => 'Yulduzli naqshlari bor koinot iloni';

  @override
  String get skinDragonDesc => 'Sirli kuchga ega, ajdar tangachali yovqur ilon';

  @override
  String get skinElectricDesc => 'Elektr quvvatidan chaqnaydi';

  @override
  String get skinFireDesc => 'Olovli naqshlari bilan yonib turadi';

  @override
  String get skinIceDesc => 'Kristall jiloli muzlagan go‘zallik';

  @override
  String get skinShadowDesc => 'Qorong‘i va sirli soya ilon';

  @override
  String get skinNeonDesc => 'Kiberpank neon chiroqlarida porlaydi';

  @override
  String get skinCrystalDesc =>
      'Nurni kamalakdek sindiradigan shaffof kristall ilon';

  @override
  String get skinCosmicDesc =>
      'Yulduz changi va koinot zarralaridan yaralgan ilon';

  @override
  String get trailNone => 'Izsiz';

  @override
  String get trailParticle => 'Zarrachali iz';

  @override
  String get trailGlow => 'Nurli iz';

  @override
  String get trailRainbow => 'Kamalak iz';

  @override
  String get trailFire => 'Olov iz';

  @override
  String get trailElectric => 'Elektr iz';

  @override
  String get trailStar => 'Yulduzli iz';

  @override
  String get trailCosmic => 'Koinot izi';

  @override
  String get trailNeon => 'Neon iz';

  @override
  String get trailShadow => 'Soya iz';

  @override
  String get trailCrystal => 'Kristall iz';

  @override
  String get trailDragon => 'Ajdar izi';

  @override
  String get trailNoneDesc => 'Hech qanday izsiz, toza ilon';

  @override
  String get trailParticleDesc => 'Ortidan yaltiroq zarrachalar qoladi';

  @override
  String get trailGlowDesc => 'Ilon ortidan asta so‘nadigan nurli iz';

  @override
  String get trailRainbowDesc => 'Rang-barang kamalak izi';

  @override
  String get trailFireDesc => 'Cho‘g‘ zarralari uchgan alangali iz';

  @override
  String get trailElectricDesc => 'Chaqmoq effektli, chirsillagan elektr iz';

  @override
  String get trailStarDesc => 'Ilon ortidan miltillagan yulduzlar ergashadi';

  @override
  String get trailCosmicDesc => 'Koinot changi va tumanlik effektlari';

  @override
  String get trailNeonDesc => 'Kiberpank uslubidagi yorqin neon nur';

  @override
  String get trailShadowDesc => 'Tutunli effektga ega qora soya iz';

  @override
  String get trailCrystalDesc => 'Asta so‘nadigan kristall parchalari';

  @override
  String get trailDragonDesc => 'Ajdar nafasidan qolgan sirli iz';

  @override
  String get coinPackSmall => 'Ilk to‘plam';

  @override
  String get coinPackMedium => 'Foydali to‘plam';

  @override
  String get coinPackLarge => 'Premium to‘plam';

  @override
  String get coinPackMega => 'Ulkan to‘plam';

  @override
  String coinsAmount(Object coins) {
    return '$coins tanga';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonus';
  }

  @override
  String get boardSmall => 'Kichik';

  @override
  String get boardClassic => 'Klassik';

  @override
  String get boardLarge => 'Katta';

  @override
  String get boardHuge => 'Ulkan';

  @override
  String get boardEpic => 'Epik';

  @override
  String get boardMassive => 'Bahaybat';

  @override
  String get boardUltimate => 'Maksimal';

  @override
  String get boardSmallDesc => 'Tez o‘yinlar, tor joylar';

  @override
  String get boardClassicDesc => 'Asl ilon o‘yini tuyg‘usi';

  @override
  String get boardLargeDesc => 'O‘sishga ko‘proq joy';

  @override
  String get boardHugeDesc => 'Eng katta sinov va keng joy';

  @override
  String get boardEpicDesc => 'Tajribali o‘yinchilar uchun katta maydon';

  @override
  String get boardMassiveDesc => 'Epik o‘yinlar uchun bahaybat maydon';

  @override
  String get boardUltimateDesc => 'Bundan kattasi yo‘q';

  @override
  String get crashLabelSkip => 'O‘tkazish';

  @override
  String get crashLabelUntilTap => 'Bosguncha';

  @override
  String get tgmClassic => 'Klassik';

  @override
  String get tgmSpeedRun => 'Tezlik poygasi';

  @override
  String get tgmSurvival => 'Omon qolish';

  @override
  String get tgmNoWalls => 'Devorsiz';

  @override
  String get tgmPowerUpMadness => 'Busterlar bo‘roni';

  @override
  String get tgmPerfectGame => 'Bexato o‘yin';

  @override
  String get tgmClassicDesc => 'Odatdagi ilon o‘yini qoidalari';

  @override
  String get tgmSpeedRunDesc => 'O‘yin tezligi keskin oshib boradi';

  @override
  String get tgmSurvivalDesc => 'Iloji boricha uzoq yashang';

  @override
  String get tgmNoWallsDesc => 'Ilon ekranning narigi tomonidan chiqadi';

  @override
  String get tgmPowerUpMadnessDesc => 'Busterlar tez-tez chiqadi';

  @override
  String get tgmPerfectGameDesc =>
      'Xato qilish mumkin emas - bir urilish va tamom';

  @override
  String get ttDaily => 'Kunlik topshiriq';

  @override
  String get ttWeekly => 'Haftalik turnir';

  @override
  String get ttSpecial => 'Maxsus tadbir';

  @override
  String get tsUpcoming => 'Kutilmoqda';

  @override
  String get tsActive => 'Faol';

  @override
  String get tsEnded => 'Tugagan';

  @override
  String get cdEasy => 'Oson';

  @override
  String get cdMedium => 'O‘rta';

  @override
  String get cdHard => 'Qiyin';

  @override
  String get usOnline => 'Onlayn';

  @override
  String get usOffline => 'Oflayn';

  @override
  String get usPlaying => 'O‘yinda';

  @override
  String get bprXpBoost => 'XP oshirgich';

  @override
  String get bprCoins => 'Tanga';

  @override
  String get bprTheme => 'Mavzu';

  @override
  String get bprSkin => 'Ilon skini';

  @override
  String get bprTrail => 'Iz effekti';

  @override
  String get bprPowerUp => 'Buster';

  @override
  String get bprTournamentEntry => 'Turnir chiptasi';

  @override
  String get bprTitle => 'O‘yinchi unvoni';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Maxsus mukofot';

  @override
  String get bprnStarDust => 'Yulduz changi';

  @override
  String get bprnEnergyPack => 'Quvvat to‘plami';

  @override
  String get bprnBronzeEntry => 'Bronza chipta';

  @override
  String get bprnSilverEntry => 'Kumush chipta';

  @override
  String get bprnStargazer => 'Yulduz kuzatuvchisi';

  @override
  String get bprnVoyager => 'Sayyoh';

  @override
  String get bprnNebulaTheme => 'Tumanlik mavzusi';

  @override
  String get bprnStardustTrail => 'Yulduz changi izi';

  @override
  String get bprnLegendaryCrate => 'Afsonaviy sandiq';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Koinot zaryadi';

  @override
  String get bprnNovaBurst => 'Yulduz portlashi';

  @override
  String get bprnGalaxySkin => 'Galaktika skini';

  @override
  String get bprnCrystalSerpent => 'Kristall ilon';

  @override
  String get bprnPlasmaWake => 'Plazma izi';

  @override
  String get bprnCosmicAura => 'Koinot aurasi';

  @override
  String get bprnCyberpunkTheme => 'Kiberpank mavzu';

  @override
  String get bprnCrystalTheme => 'Kristall mavzu';

  @override
  String get bprnSeasonTrophy => 'Mavsum kubogi';

  @override
  String get bprnCosmicCrown => 'Koinot toji';

  @override
  String get bprnCosmicLegend => 'Koinot afsonasi';

  @override
  String get bprnStarCommander => 'Yulduz qo‘mondoni';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity tanga';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Bepul mukofot: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Eksklyuziv premium mukofot: $type';
  }

  @override
  String get insHowToPlay => 'O‘YIN QOIDASI';

  @override
  String get insObjective => 'MAQSAD';

  @override
  String get insObjectiveBody =>
      'Yeng va o‘sing. Devor yoki o‘z tanangiz o‘yinni tugatadi, qancha uzoq yashasangiz, ilon shuncha tezlashadi.';

  @override
  String get insControls => 'BOSHQARUV';

  @override
  String get insSwipeUp => 'Tepaga surish ↑';

  @override
  String get insSwipeUpDesc => 'Ilonni tepaga burish';

  @override
  String get insSwipeDown => 'Pastga surish ↓';

  @override
  String get insSwipeDownDesc => 'Ilonni pastga burish';

  @override
  String get insSwipeLeft => 'Chapga surish ←';

  @override
  String get insSwipeLeftDesc => 'Ilonni chapga burish';

  @override
  String get insSwipeRight => 'O‘ngga surish →';

  @override
  String get insSwipeRightDesc => 'Ilonni o‘ngga burish';

  @override
  String get insArrowKeys => 'Strelkalar';

  @override
  String get insArrowKeysDesc => 'Yo‘nalishni burish';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Yo‘nalishni burish';

  @override
  String get insSpacebar => 'Probel';

  @override
  String get insSpacebarDesc => 'Pauza/davom ettirish';

  @override
  String get insFoodTypes => 'YEM TURLARI';

  @override
  String get insNormalFood => 'Oddiy yem';

  @override
  String get insBonusFood => 'Bonus yem';

  @override
  String get insSpecialFood => 'Maxsus yem';

  @override
  String get insRules => 'QOIDA';

  @override
  String get insRule1 => 'O‘sish va ball olish uchun yem yeng.';

  @override
  String get insRule2 => 'Ilon o‘sgani va darajangiz oshgani sari tezlashadi.';

  @override
  String get insRule3 =>
      'Devorga yoki o‘z tanangizga urilsangiz, o‘yin tugaydi.';

  @override
  String get insRule4 =>
      'Birdan orqaga burilib bo‘lmaydi: ilon o‘z ustiga qaytolmaydi.';

  @override
  String get insRule5 =>
      'Urildingizmi? O‘yin tugagan ekrandagi +1 JON sizni qaytaradi: vaqt tugaguncha qisqa reklama ko‘ring yoki tanga to‘lang.';

  @override
  String get insProTips => 'MASLAHATLAR';

  @override
  String get insTip1 => 'Boshida chetdan yuring, o‘rtani bo‘sh qoldiring.';

  @override
  String get insTip2 => 'Bitta emas, ikki burilish oldinni o‘ylang.';

  @override
  String get insTip3 => 'Tor joydan chiqish uchun Sekinlashuvni ishlating.';

  @override
  String get insTip4 =>
      'Ketma-ket yeng: ×3 kombo har yem ballini uch baravar qiladi.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins tanga va $xp XP olindi!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins tanga olindi!';
  }

  @override
  String get dchWatchTo2x => '2× UCHUN KO‘RING';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Ikki baravar! +$coins bonus tanga!';
  }

  @override
  String get dchAllCompleteTitle => 'Barcha topshiriqlar bajarildi!';

  @override
  String get dchBonusClaimed => 'Bonus mukofot olindi';

  @override
  String get dchBonusPending => 'Bonus kutmoqda — istalgan topshiriqni oling';

  @override
  String get dchCheckBack => 'Yangi kunlik topshiriqlar uchun keyinroq kiring!';

  @override
  String get dchAbout => 'Kunlik topshiriqlar haqida';

  @override
  String get dchAbout1 => 'Har kuni yarim tunda yangi topshiriqlar';

  @override
  String get dchAbout2 => 'Topshiriqlarni bajarib, tanga ishlang';

  @override
  String get dchAbout3 => 'Profil darajasini oshirish uchun XP yig‘ing';

  @override
  String get dchAbout4 => '3 tasini ham bajarib, bonus mukofot oling!';

  @override
  String get dchAllBonusTitle => 'Barchasi uchun bonus';

  @override
  String get dchAllBonusDesc => 'Bugungi barcha topshiriqlar bajarildi.';

  @override
  String get wqNoQuests =>
      'Hali haftalik vazifalar yo‘q — dushanba kuni kiring';

  @override
  String get wqTitle => 'Haftalik vazifalar';

  @override
  String get rvNotFound => 'Takror topilmadi';

  @override
  String get rvLoadFailed => 'Takror yuklanmadi';

  @override
  String get rvLoadingTitle => 'Takror yuklanmoqda...';

  @override
  String get rvLoading => 'Takror yuklanmoqda...';

  @override
  String get rvGoBack => 'Ortga';

  @override
  String get rvScore => 'Ball';

  @override
  String get rvLevel => 'Daraja';

  @override
  String get rvFrame => 'Kadr';

  @override
  String get rvTime => 'Vaqt';

  @override
  String get rvNoFrameData => 'Kadrlar yo‘q';

  @override
  String get rvSpeedLabel => 'Tezlik: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Yeyildi: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Buster olindi: $type';
  }

  @override
  String get unEmpty => 'Taxallus bo‘sh bo‘lmasin';

  @override
  String get unSetFailed => 'Taxallus saqlanmadi';

  @override
  String get unPickTitle => 'Taxallus tanlang';

  @override
  String get unPickBody =>
      'Reytingda shu nom bilan chiqasiz. Sizga bittasini tanlab qo‘ydik — qoldiring yoki o‘zgartiring.';

  @override
  String get unLabel => 'Taxallus';

  @override
  String get unSaving => 'SAQLANMOQDA...';

  @override
  String get unContinue => 'DAVOM';

  @override
  String get unChangeAnytime =>
      'Buni istalgan payt Sozlamalarda o‘zgartirasiz.';

  @override
  String unMinLength(Object min) {
    return 'Taxallus kamida $min ta belgidan iborat bo‘lsin';
  }

  @override
  String unMaxLength(Object max) {
    return 'Taxallus ko‘pi bilan $max ta belgidan iborat bo‘lsin';
  }

  @override
  String get unPattern =>
      'Taxallus harf bilan boshlanib, faqat harf, raqam va pastki chiziqdan iborat bo‘lishi kerak';

  @override
  String get unReserved =>
      'Bu taxallus band qilingan, undan foydalanib bo‘lmaydi';

  @override
  String get unTaken => 'Bu taxallus allaqachon band';

  @override
  String get unUpdateFailed => 'Taxallus o‘zgarmadi';

  @override
  String pcVersionLine(Object version) {
    return 'Versiya $version · davom etish uchun o‘qib, qabul qiling';
  }

  @override
  String get pcTabPrivacy => 'Maxfiylik siyosati';

  @override
  String get pcTabTerms => 'Foydalanish shartlari';

  @override
  String get pcAgree =>
      'Yangilangan Maxfiylik siyosati va Foydalanish shartlarini o‘qidim va roziman';

  @override
  String get pcContinue => 'Davom';

  @override
  String lgAvailableAt(Object url) {
    return 'Bu hujjat shu yerda: $url.';
  }

  @override
  String get lgUnavailable =>
      'Bu hujjat hozir ochilmayapti. Keyinroq urinib ko‘ring.';

  @override
  String get auTitle => 'Xarid uchun hisob oching';

  @override
  String get auBody =>
      'Mehmon hisobi bilan o‘ynash va natijalarni shu qurilmada saqlash mumkin, lekin xarid qilib yoki obuna bo‘lib bo‘lmaydi. Xaridlarni ochish uchun hisob ulang — tangalar, bezaklar va rekordlaringiz sizda qoladi.';

  @override
  String get auSignInTitle => 'Natijalarni saqlang';

  @override
  String get auSignInBody =>
      'Tanga, bezak va rekordlaringizni asrash hamda istalgan qurilmada o‘ynash uchun hisob ulang. Hozirgi hech narsangiz yo‘qolmaydi.';

  @override
  String get auApple => 'Apple bilan davom';

  @override
  String get auAppleSub =>
      'Apple ID bilan kiring. Emailingiz maxfiy qolishi mumkin.';

  @override
  String get auGoogle => 'Google bilan davom';

  @override
  String get auGoogleSub => 'Eng tez yo‘l. Google hisobingiz bilan kiring.';

  @override
  String get auLinked => 'Hisob ulandi. Endi xarid qilishingiz mumkin.';

  @override
  String get auEmail => 'Email bilan hisob ochish';

  @override
  String get auEmailSub =>
      'Istalgan email va o‘zingiz tanlagan parol. Istalgan qurilmada tiklang.';

  @override
  String get auNotNow => 'Keyinroq';

  @override
  String get auErrCredentialInUse =>
      'Bu ma’lumot boshqa hisobga ulangan. Uning o‘zi bilan kirib ko‘ring.';

  @override
  String get auErrAlreadyLinked => 'Bu hisob allaqachon ulangan.';

  @override
  String get auErrRequiresRecentLogin =>
      'Xavfsizlik uchun ulashdan oldin qaytadan kiring.';

  @override
  String get auErrNetwork => 'Tarmoq xatosi. Internetni tekshiring.';

  @override
  String get auErrGeneric => 'Hisob ulanmadi. Qayta urinib ko‘ring.';

  @override
  String get sroSettingUpTitle => 'Hisobingiz sozlanmoqda…';

  @override
  String get sroSettingUpBody =>
      'Birinchi o‘yiningizga hammasini tayyorlayapmiz. Bu faqat bir marta bo‘ladi.';

  @override
  String get sroLoadingTitle => 'Oldingi ma’lumotlar yuklanmoqda…';

  @override
  String get sroLoadingBody =>
      'Statistika, yutuqlar, tangalar va ochilganlar bulutdan olinmoqda.';

  @override
  String get sroRestoringTitle => 'Natijalaringiz tiklanmoqda…';

  @override
  String get sroRestoringBody =>
      'Hammasi shu qurilmaga o‘tkazilmoqda. Ilovani yopmang.';

  @override
  String get sroDoneTitle => 'Tayyor!';

  @override
  String get sroDoneBody => 'Natijalaringiz tiklandi.';

  @override
  String get sroFailedTitle => 'Ma’lumotlar tiklanmadi';

  @override
  String get sroFailedBody =>
      'Hozir bulutga ulana olmadik. Internetni tekshirib, qayta urinib ko‘ring. Tiklamasdan ham davom etishingiz mumkin — ilovani keyingi safar ochganingizda yana urinib ko‘ramiz.';

  @override
  String get sroTryAgain => 'Qayta urinish';

  @override
  String get sroContinueAnyway => 'Baribir davom etish';

  @override
  String get ssiOfflinePending => 'Oflayn - internet chiqqanda sinxronlanadi';

  @override
  String get ssiSyncing => 'Sinxronlanmoqda..';

  @override
  String get ssiAllSynced => 'Hammasi sinxronlangan';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta narsa sinxronlanmadi',
      one: '$count ta narsa sinxronlanmadi',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta narsa sinxronlashni kutmoqda',
      one: '$count ta narsa sinxronlashni kutmoqda',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Oflayn';

  @override
  String get rvoLoadingAd => 'Reklama yuklanmoqda…';

  @override
  String get tbTimesUp => 'VAQT TUGADI!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Davom · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Reklama ko‘rish — +${seconds}s';
  }

  @override
  String get tbEndRun => 'O‘yinni tugatish';

  @override
  String get dbTitle => 'Kunlik bonus';

  @override
  String get dbClaimToday => 'Kunlik mukofotingizni oling!';

  @override
  String get dbComeBack => 'Ertaga yana keling!';

  @override
  String dbDayChip(Object day) {
    return 'K$day';
  }

  @override
  String get dbTodaysReward => 'Bugungi mukofot';

  @override
  String get dbAlreadyClaimed => 'Bugun olib bo‘lingan';

  @override
  String get dbClaim => 'MUKOFOTNI OLISH';

  @override
  String get dbClaim2x => '2× OLISH — REKLAMA';

  @override
  String get npPrimerTitle => 'O‘tkazib yubormang!';

  @override
  String get npPrimerBody =>
      'Kuniga bir-ikkita xabarnoma yuboramiz, xolos — kunlik topshiriq eslatmasi va maxsus tadbirlar.\n\nSpam yo‘q, va’da. 🐍';

  @override
  String get npMaybeLater => 'Balki keyinroq';

  @override
  String get npAllSet => '🎉 Hammasi tayyor!';

  @override
  String get npTurnOn => 'Yoqish';

  @override
  String get npSoftTitle => 'Xabardor bo‘lasizmi?';

  @override
  String get npSoftBody =>
      'Xabarnomalarni yoqsangiz, kunlik topshiriq va seriyalaringizni eslatib turamiz — yana BEPUL Premium sovg‘alari va maxsus tadbirlar kabi muhim narsalarni ham.\n\nKuniga bir-ikkita, spam yo‘q. 🐍';

  @override
  String get npNotNow => 'Keyinroq';

  @override
  String get npEnable => 'Xabarnomalarni yoqish';

  @override
  String get aroUnlocked => 'YUTUQ OCHILDI';

  @override
  String get aroTapToContinue => 'Davom etish uchun bosing';

  @override
  String get aroSkip => 'O‘TKAZISH';

  @override
  String aroSkipCount(Object count) {
    return 'O‘TKAZISH ($count)';
  }

  @override
  String get luLevelUp => 'YANGI DARAJA!';

  @override
  String luReached(Object level) {
    return 'Siz $level-darajaga yetdingiz';
  }

  @override
  String get luNice => 'ZO‘R';

  @override
  String get cfTapContinue => 'Davom etish uchun ekranga bosing';

  @override
  String get cfTapSkip => 'O‘tkazish uchun ekranga bosing';

  @override
  String get xgTitle => 'O‘yindan chiqasizmi?';

  @override
  String get xgBody =>
      'Rostdan ham chiqasizmi? Joriy o‘yin natijasi yo‘qoladi.';

  @override
  String get xgExit => 'Chiqish';

  @override
  String get rgTitle => 'Qayta boshlaysizmi?';

  @override
  String get rgBody =>
      'Rostdan ham boshidan boshlaysizmi? Joriy o‘yin bekor bo‘ladi.';

  @override
  String get rgRestart => 'Qaytadan';

  @override
  String get ccTitle => 'Qanday o‘ynaysiz?';

  @override
  String get ccBody =>
      'Birini tanlang — istalgan payt Sozlamalar → Boshqaruvda o‘zgartirasiz.';

  @override
  String get ccSwipe => 'Surish harakatlari';

  @override
  String get ccSwipeSub => 'Burilish uchun maydonning istalgan yerida suring.';

  @override
  String get ccDpad => 'D-pad boshqaruvi';

  @override
  String get ccDpadSub => 'Ekrandagi yo‘nalish tugmalari.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 Hamyoningizga +$coins tanga qo‘shildi!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Reklama ko‘ring — +$coins tanga';
  }

  @override
  String get rcNoAd => 'Hozir reklama yo‘q';

  @override
  String get raOptIn => 'Ixtiyoriy — ko‘ring va ishlang';

  @override
  String get compassSemantics => 'Surish yo‘nalishi ko‘rsatkichi';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Kunlik bonus ikki baravar — +$coins tanga!';
  }

  @override
  String get nsNewNotification => 'Yangi xabarnoma bor';

  @override
  String get nsAchievementUnlocked => '🏆 Yutuq ochildi!';

  @override
  String get nsDailyReminderTitle => '🐍 Snake Classic vaqti keldi!';

  @override
  String get nsDailyReminderBody =>
      'Kunlik topshiriqni bajarib, reytingda yuqorilang!';

  @override
  String get mpErrMatchmaking => 'Raqib topib bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get mpErrCreateFailed => 'O‘yin yaratilmadi';

  @override
  String get mpErrJoinFailed =>
      'O‘yinga kirib bo‘lmadi. U to‘lgan yoki mavjud emas.';

  @override
  String get mpErrReadyFailed => 'Tayyorlik holati yangilanmadi';

  @override
  String get mpErrStartFailed => 'O‘yin boshlanmadi';

  @override
  String get mpErrStartTimeout =>
      'O‘yin vaqtida boshlanmadi. Qayta urinib ko‘ring.';

  @override
  String get mpErrReconnectFailed => 'Matchga qayta ulanib bo‘lmadi.';

  @override
  String get mpErrConnectionLost =>
      'Aloqa uzildi — matchni davom ettirib bo‘lmadi.';

  @override
  String get mpErrMatchEndedAway => 'Siz yo‘qligingizda match tugadi.';

  @override
  String get mpErrWaitingReady => 'Hamma tayyor bo‘lishi kutilmoqda';

  @override
  String get mpErrOnlyHost => 'O‘yinni faqat xona egasi boshlaydi';

  @override
  String get mpErrSessionExpired =>
      'O‘yin sessiyasi eskirdi. Yangi o‘yin yarating';

  @override
  String get mpErrAlreadyStarted => 'Bu o‘yin allaqachon boshlangan';

  @override
  String get mpErrNeedTwoPlayers => 'Match uchun roppa-rosa 2 o‘yinchi kerak';

  @override
  String get mpErrSignIn => 'Boshqalar bilan o‘ynash uchun kiring';

  @override
  String get mpErrReconnectExpired => 'Qayta ulanish vaqti tugadi';

  @override
  String get mpErrCheckInternet => 'Aloqa uzildi. Internetni tekshiring';

  @override
  String get mpErrUnableJoin => 'Xonaga kirib bo‘lmadi. Qayta urinib ko‘ring';

  @override
  String get mpErrGeneric => 'Nimadir xato ketdi. Qayta urinib ko‘ring';

  @override
  String stDurSeconds(Object s) {
    return '$s s';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m daq';
  }

  @override
  String stDurHours(Object h) {
    return '$h soat';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m daq $s s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h soat $m daq';
  }

  @override
  String wqClaimable(Object count) {
    return '$count mukofot';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins tanga, +$xp BP XP';
  }

  @override
  String get insPoints10 => '10 ball';

  @override
  String get insPoints25 => '25 ball';

  @override
  String get insPoints50 => '50 ball';

  @override
  String get unRules =>
      '• 3-20 ta belgi\n• Harf bilan boshlanishi kerak\n• Faqat harf, raqam va pastki chiziq';

  @override
  String get dcTitleScoreEasy => 'Boshlovchi natijasi';

  @override
  String get dcTitleScoreMedium => 'Mohir o‘yinchi';

  @override
  String get dcTitleScoreHard => 'Ball ustasi';

  @override
  String get dcTitleFoodEasy => 'Och ilon';

  @override
  String get dcTitleFoodMedium => 'Ziyofat';

  @override
  String get dcTitleFoodHard => 'To‘ymas';

  @override
  String get dcTitleSurvivalEasy => 'Omon qolgan';

  @override
  String get dcTitleSurvivalMedium => 'Chidamli';

  @override
  String get dcTitleSurvivalHard => 'O‘lmas';

  @override
  String get dcTitleGamesEasy => 'Havaskor';

  @override
  String get dcTitleGamesMedium => 'Sodiq';

  @override
  String get dcTitleGamesHard => 'Ilonsiz turolmaydi';

  @override
  String get dcTitleModeEasy => 'Klassika ishqibozi';

  @override
  String get dcTitleModeMedium => 'Zen ustasi';

  @override
  String get dcTitleModeHard => 'Tezlik jinnisi';

  @override
  String dcDescScore(Object target) {
    return 'Bir o‘yinda kamida $target ball to‘plang';
  }

  @override
  String dcDescFood(Object target) {
    return 'Bugun $target ta yem yeng';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Bir o‘yinda $target soniya omon qoling';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Bugun $target marta o‘ynang',
      one: 'Bugun $target marta o‘ynang',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'tangangizga qo‘shildi · o‘ynayvering';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$mode: $target marta o‘ynang',
      one: '$mode: $target marta o‘ynang',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Haftalik mashq';

  @override
  String get wqTitleScoreMedium => 'O‘tkir refleks';

  @override
  String get wqTitleScoreHard => 'Ball chempioni';

  @override
  String get wqTitleFoodEasy => 'Hafta tamaddisi';

  @override
  String get wqTitleFoodMedium => 'Yeb to‘ymas';

  @override
  String get wqTitleFoodHard => 'Tubsiz';

  @override
  String get wqTitleGamesEasy => 'Haftada besh';

  @override
  String get wqTitleGamesMedium => 'Odat bo‘ldi';

  @override
  String get wqTitleGamesHard => 'Marafonchi';

  @override
  String get wqTitleSurvivalEasy => 'Ikki daqiqalik yurish';

  @override
  String get wqTitleSurvivalMedium => 'Besh daqiqalik yurish';

  @override
  String get wqTitleSurvivalHard => 'O‘n daqiqalik yurish';

  @override
  String get wqTitleTournament => 'Turnir doimiysi';

  @override
  String get wqTitleDailyEasy => 'Kunlik uddaburon';

  @override
  String get wqTitleDailyMedium => 'Kunlik usta';

  @override
  String wqDescScore(Object target) {
    return 'Bir o‘yinda $target ball to‘plang';
  }

  @override
  String wqDescFood(Object target) {
    return 'Shu hafta $target ta yem yeng';
  }

  @override
  String wqDescGames(Object target) {
    return 'Shu hafta $target marta o‘ynang';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Bir o‘yinda $target s omon qoling';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Turnirda $target marta o‘ynang',
      one: 'Turnirda $target marta o‘ynang',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Shu hafta $target ta kunlik topshiriq bajaring';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Kunlik topshiriq - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Haftalik chempionat - $week-hafta';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Oylik Gran-pri - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Bugungi 24 soatlik sinovda eng yuqori ball uchun bellashing! Kuchlilar tanga va shuhrat oladi.';

  @override
  String get tnDescWeekly =>
      'Haftaning asosiy bellashuvi! Kuchli o‘yinchilarga qarshi chiqib, katta mukofotlar yuting.';

  @override
  String get tnDescMonthly =>
      'Oyning eng katta turniri! Haqiqiy ilon ustasi ekaningizni isbotlang.';

  @override
  String tnRewardRank(Object rank) {
    return '$rank-o‘rin';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return '$rank-o‘rin uchun tanga';
  }

  @override
  String get achTitleScore1500 => 'Avjida';

  @override
  String get achDescScore1500 => 'Bir o‘yinda 1 500 ball to‘plang';

  @override
  String get achTitleScore3000 => 'Zo‘r ketyapti';

  @override
  String get achDescScore3000 => 'Bir o‘yinda 3 000 ball to‘plang';

  @override
  String get achTitleScore7500 => 'Tinib-tinmas';

  @override
  String get achDescScore7500 => 'Bir o‘yinda 7 500 ball to‘plang';

  @override
  String get achTitleScore15000 => 'Bosh yirtqich';

  @override
  String get achDescScore15000 => 'Bir o‘yinda 15 000 ball to‘plang';

  @override
  String get achTitleScore35000 => 'Mashina aqli';

  @override
  String get achDescScore35000 => 'Bir o‘yinda 35 000 ball to‘plang';

  @override
  String get achTitleScore75000 => 'Inson zotidan ustun';

  @override
  String get achDescScore75000 => 'Bir o‘yinda 75 000 ball to‘plang';

  @override
  String get achTitleScore250000 => 'Chorak million';

  @override
  String get achDescScore250000 => 'Bir o‘yinda 250 000 ball to‘plang';

  @override
  String get achTitleBeyondTime => 'Vaqtdan tashqari';

  @override
  String get achDescBeyondTime => 'Bir o‘yinda 45 daqiqa omon qoling';

  @override
  String get achTitleHourbound => 'Bir soat';

  @override
  String get achDescHourbound => 'Bir o‘yinda to‘liq bir soat omon qoling';

  @override
  String get achTitleSnakeDevotee => 'Ilon muxlisi';

  @override
  String get achDescSnakeDevotee => '2 500 marta o‘ynang';

  @override
  String get achTitleTenThousandClub => 'O‘n minglar klubi';

  @override
  String get achDescTenThousandClub => '10 000 marta o‘ynang';

  @override
  String get achTitleZenVeteran => 'Zen faxriysi';

  @override
  String get achDescZenVeteran => 'Zen rejimida 100 ta o‘yin tugating';

  @override
  String get achTitleSpeedVeteran => 'Tezlik faxriysi';

  @override
  String get achDescSpeedVeteran => 'Tezlik sinovida 100 ta o‘yinni tugating';

  @override
  String get achTitleMultifoodVeteran => 'Mo‘l yem faxriysi';

  @override
  String get achDescMultifoodVeteran => 'Mo‘l yemda 100 ta o‘yinni tugating';

  @override
  String get achTitleTimeattackVeteran => 'Vaqtga qarshi faxriysi';

  @override
  String get achDescTimeattackVeteran =>
      'Vaqtga qarshida 100 ta o‘yinni tugating';

  @override
  String get achTitleSurvivalVeteran => 'Omon qolish faxriysi';

  @override
  String get achDescSurvivalVeteran => 'Omon qolishda 100 ta o‘yinni tugating';

  @override
  String get achTitlePumInitiate => 'Bo‘ron: ilk qadam';

  @override
  String get achDescPumInitiate => 'Busterlar bo‘ronida 10 ta o‘yinni tugating';

  @override
  String get achTitlePumVeteran => 'Bo‘ron faxriysi';

  @override
  String get achDescPumVeteran => 'Busterlar bo‘ronida 100 ta o‘yinni tugating';

  @override
  String get achTitlePerfectInitiate => 'Bexato';

  @override
  String get achDescPerfectInitiate => '10 marta Bexato o‘yinni tugating';

  @override
  String get achTitlePerfectVeteran => 'Intizom';

  @override
  String get achDescPerfectVeteran => '100 marta Bexato o‘yinni tugating';

  @override
  String get achTitleZen10000 => 'Zen to‘lib-toshdi';

  @override
  String get achDescZen10000 => 'Zen rejimida 10 000 ball to‘plang';

  @override
  String get achTitleSpeed5000 => 'Chaqindek';

  @override
  String get achDescSpeed5000 => 'Tezlik sinovida 5 000 ball to‘plang';

  @override
  String get achTitleMultifood10000 => 'Bitmas bufet';

  @override
  String get achDescMultifood10000 => 'Mo‘l yemda 10 000 ball to‘plang';

  @override
  String get achTitleTimeattack5000 => 'Vaqt bilan poyga';

  @override
  String get achDescTimeattack5000 => 'Vaqtga qarshida 5 000 ball to‘plang';

  @override
  String get achTitlePum2000 => 'Quvvatga to‘la';

  @override
  String get achDescPum2000 => 'Busterlar bo‘ronida 2 000 ball to‘plang';

  @override
  String get achTitlePerfect1000 => 'Benuqson yurish';

  @override
  String get achDescPerfect1000 => 'Bexato o‘yin rejimida 1 000 ball to‘plang';

  @override
  String get achTitleComboSingularity => 'Kombo portlashi';

  @override
  String get achDescComboSingularity => 'Bir o‘yinda 200x kombo qiling';

  @override
  String get achTitleWorldSerpent => 'Dunyo iloni';

  @override
  String get achDescWorldSerpent => 'Ilon uzunligini 750 taga yetkazing';

  @override
  String get achTitleLightspeed => 'Yorug‘lik tezligi';

  @override
  String get achDescLightspeed => 'Bir o‘yinda 30-darajaga yeting';

  @override
  String get achTitlePowerOverwhelming => 'Cheksiz qudrat';

  @override
  String get achDescPowerOverwhelming => 'Jami 5 000 ta buster yig‘ing';

  @override
  String get achTitleGreedIsGood => 'Ochko‘zlik — yaxshi';

  @override
  String get achDescGreedIsGood => '25 ta Ball ko‘paytirgich yig‘ing';

  @override
  String get achTitleTimeBender => 'Vaqtni bukuvchi';

  @override
  String get achDescTimeBender => '25 ta Sekinlashuv busterini yig‘ing';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Jami 100 000 ta yem yeng';

  @override
  String get achTitleLivingLegend => 'Tirik afsona';

  @override
  String get achDescLivingLegend => 'Jami 50 000 000 ball to‘plang';

  @override
  String get achTitlePerpetualMotion => 'Abadiy harakat';

  @override
  String get achDescPerpetualMotion => '50 o‘yinlik seriya (har biri 30+ s)';

  @override
  String get achTitleImmaculate => 'Beg‘ubor';

  @override
  String get achDescImmaculate => '100 ta bexato o‘yin o‘ynang';

  @override
  String get achTitleFortnightFaithful => 'Ikki hafta sodiq';

  @override
  String get achDescFortnightFaithful => 'Ketma-ket 14 kun o‘ynang';

  @override
  String get achTitleSteadySnake => 'Barqaror ilon';

  @override
  String get achDescSteadySnake => '100 ta o‘yinda 30+ soniya omon qoling';

  @override
  String get achTitleMarathonMonth => 'Marafon ruhi';

  @override
  String get achDescMarathonMonth => '1 000 ta o‘yinda 30+ soniya omon qoling';

  @override
  String get achTitleLunchtimeLegend => 'Tushlik afsonasi';

  @override
  String get achDescLunchtimeLegend =>
      'Soat 12:00 va 14:00 orasida o‘yinni tugating';

  @override
  String get achTitleVersusFirstWin => 'Raqib shoshib qoldi';

  @override
  String get achDescVersusFirstWin => 'Versus’da birinchi matchni yuting';

  @override
  String get achTitleVersusWins10 => 'Duel doimiysi';

  @override
  String get achDescVersusWins10 => 'Versus’da 10 ta match yuting';

  @override
  String get achTitleVersusWins50 => 'Arena chempioni';

  @override
  String get achDescVersusWins50 => 'Versus’da 50 ta match yuting';

  @override
  String get achTitleVersusHouse5 => 'Uy mehmoni';

  @override
  String get achDescVersusHouse5 => 'Uy ilonini 5 marta yuting';

  @override
  String get achTitleVersusBeatExpert => 'Uy qoidalari';

  @override
  String get achDescVersusBeatExpert => 'Uy ilonini to‘liq kuchida yuting';

  @override
  String get achTitleVersusHumanWin => 'Munosib raqib';

  @override
  String get achDescVersusHumanWin => 'Versus’da haqiqiy o‘yinchini yuting';

  @override
  String get achTitleVersusBlowout => 'Tor-mor';

  @override
  String get achDescVersusBlowout =>
      'Versus matchini 50+ ball farq bilan yuting';

  @override
  String get achTitleCloseCall => 'Qil ustida';

  @override
  String get achDescCloseCall => 'So‘nggi lahzada urilishdan qoching';

  @override
  String get achTitleCloseCall25 => 'Mushuk refleksi';

  @override
  String get achDescCloseCall25 => 'So‘nggi lahzada 25 ta urilishdan qoching';

  @override
  String get achTitleCloseCall100 => 'To‘qqiz jon';

  @override
  String get achDescCloseCall100 => 'So‘nggi lahzada 100 ta urilishdan qoching';

  @override
  String get achTitleDoubleEscape => 'Ikki karra qochish';

  @override
  String get achDescDoubleEscape =>
      'Bir o‘yinda so‘nggi lahzada 2 ta urilishdan qoching';

  @override
  String get achTitleThemeCollector3 => 'Interyer dizayneri';

  @override
  String get achDescThemeCollector3 => '3 ta premium mavzu oling';

  @override
  String get achTitleThemeCollector6 => 'Galereya egasi';

  @override
  String get achDescThemeCollector6 => '6 ta premium mavzu oling';

  @override
  String get achTitleDressedUp => 'Yasangan';

  @override
  String get achDescDressedUp => 'Skin va iz bilan o‘yinni tugating';

  @override
  String get achTitleSeasonalStyle => 'Mavsum uslubi';

  @override
  String get achDescSeasonalStyle => 'Vaqtinchalik mavzuda o‘yinni tugating';

  @override
  String get achTitleSeasonTier10 => 'Mavsum zabtkori';

  @override
  String get achDescSeasonTier10 => 'Mavsumda 10-bosqichga yeting';

  @override
  String get achTitleSeasonTier30 => 'Mavsum cho‘qqisi';

  @override
  String get achDescSeasonTier30 => 'Mavsumda 30-bosqichga yeting';

  @override
  String get achTitleQuestSweep => 'Hammasi toza';

  @override
  String get achDescQuestSweep =>
      'Bir haftada barcha haftalik vazifalarni bajaring';

  @override
  String get achTitleChristmasRun => 'Qorli kun';

  @override
  String get achDescChristmasRun => 'Rojdestvo kuni o‘yinni tugating';

  @override
  String get achTitleNewYearRun => 'Yangi boshlanish';

  @override
  String get achDescNewYearRun => 'Yangi yil kuni o‘yinni tugating';

  @override
  String get legalNoticePrefix => 'O‘ynab, quyidagilarga rozi bo‘lasiz: ';

  @override
  String get legalNoticeAnd => ' va ';

  @override
  String get dayOneReminderTitle => 'Iloningiz sizni sog‘indi 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Rekordingiz — $score. Undan o‘ta olasizmi?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Bir tez o‘yin? Birinchi rekordingiz kutmoqda.';

  @override
  String get rvAteFoodUnknown => '🍎 Yem yeyildi';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Buster olindi';

  @override
  String get boardTall => 'Baland';

  @override
  String get boardTallDesc =>
      'Telefon ekranini to‘ldiradi — yurishga ko‘proq joy';

  @override
  String get boardTallPlus => 'Baland Plus';

  @override
  String get boardTallPlusDesc => 'Telefon shaklidagi kattaroq arena';

  @override
  String get mpErrReadyTimeout =>
      'Match boshlanmadi — hamma ham tayyor bo‘lmadi. Yana urinish uchun “Match topish”ni bosing.';

  @override
  String get mpErrHostDidNotStart =>
      'Xona egasi matchni boshlamadi. Yana urinish uchun “Match topish”ni bosing.';

  @override
  String get mpErrNoResult =>
      'Match tugadi, lekin natijasi bu qurilmaga yetib kelmadi.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Tayyorlik · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady => 'Raqib tayyor bo‘lishi kutilmoqda…';

  @override
  String get gameDirectionalPad => 'Yo‘nalish tugmalari';

  @override
  String get gamePauseGame => 'Pauza';

  @override
  String get gameResumeGame => 'Davom ettirish';

  @override
  String get gameLeaveMatch => 'Matchdan chiqish';

  @override
  String get gameSteerUp => 'Tepaga burish';

  @override
  String get gameSteerDown => 'Pastga burish';

  @override
  String get gameSteerLeft => 'Chapga burish';

  @override
  String get gameSteerRight => 'O‘ngga burish';

  @override
  String get mpTurnBlocked => 'Yo‘l yo‘q';

  @override
  String get insHudPause => 'Pauza tugmasi';

  @override
  String get insHudPauseDesc =>
      'Pauza yoki davom — o‘yin ekranining yuqori o‘ngida';

  @override
  String get insDpad => 'Ekrandagi D-pad';

  @override
  String get insDpadDesc => 'To‘rtta strelka, har yo‘nalishga bittadan';

  @override
  String get insControlsNote =>
      'Boshqaruv turi va o‘lchamini Sozlamalar → Boshqaruvda yoki o‘yin paytida pauza menyusida tanlang.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => 'Onlayn 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Klassik qoidalar, ikki ilon, bitta maydon, jonli o‘yin';

  @override
  String get insVersusQuick => 'Tezkor match';

  @override
  String get insVersusQuickDesc => 'Raqibni avtomatik topadi';

  @override
  String get insVersusRoom => 'Yopiq xona';

  @override
  String get insVersusRoomDesc =>
      'Xona ochib, kodini ulashing yoki do‘stingiz xonasiga kiring';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Klassik · Tezkor match yoki do‘st bilan';

  @override
  String get hwVersusTitle => 'Boshqalar bilan bellash';

  @override
  String get hwVersusMsg =>
      'Versus — onlayn 1v1 Klassik. Tezkor match raqib topib beradi yoki yopiq xona ochib, do‘st chaqiring.';

  @override
  String get hwHelpTitle => 'Yana nima bor?';

  @override
  String get hwHelpMsg =>
      'Sozlamalar, kuboklar, takrorlar, turnirlar, do‘stlar va qoidalar: hammasi shu tishli belgi ortida.';

  @override
  String get insOnPhone => 'Shu qurilmada';

  @override
  String get insOnKeyboard => 'Klaviaturada';

  @override
  String get insSwipe => 'Surish';

  @override
  String get insSwipeDesc =>
      'Ekranning istalgan yerida suring: tepaga, pastga, chapga yoki o‘ngga';

  @override
  String get insFoodNote =>
      'Yem tasodifiy joyda chiqadi. Qancha noyob bo‘lsa, shuncha qimmat.';

  @override
  String get insGoldenApple => 'Oltin olma';

  @override
  String get insGoldenAppleDesc => '100 ball · bir zumda yo‘qoladi';

  @override
  String get insDietBerry => 'Parhez meva';

  @override
  String get insDietBerryDesc => '5 ball · sizni 3 ta qisqartiradi';

  @override
  String get rvAteGoldenApple => '✨ Oltin olma!';

  @override
  String get rvAteDietBerry => '🫐 Parhez meva: 3 ta qisqa';

  @override
  String get insCombos => 'KOMBO';

  @override
  String get insCombosBody =>
      'Kombo yig‘ish uchun to‘xtamay yeng: ketma-ket 5 ta yem ×1.5, 10 ta ×2, 20 ta ×3 ball beradi. Olti soniya yemsiz qolsangiz, kombo uziladi (Zen rejimida hech qachon).';

  @override
  String get insPowerUps => 'BUSTERLAR';

  @override
  String get insPowerUpsBody =>
      'Vaqti-vaqti bilan maydonda bittasi chiqadi. Ustidan yursangiz, darhol ishlaydi.';

  @override
  String get insModes => 'O‘YIN REJIMLARI';

  @override
  String get insModesNote =>
      'Hammasi bepul. Rejimni bosh sahifada ◀ ▶ bilan almashtiring.';

  @override
  String get settingsSectionYourGame => 'O‘YININGIZ';

  @override
  String get settingsStatisticsSubtitle => 'Barcha o‘yinlaringiz hisob-kitobi';

  @override
  String get settingsReplaysSubtitle => 'Saqlangan o‘yinlarni qayta ko‘ring';

  @override
  String get updateAvailableTitle => 'Yangilanish bor';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version App Store’da. Eng yangi imkoniyatlar va tuzatishlar uchun yangilang.';
  }

  @override
  String get updateRequiredTitle => 'Yangilash kerak';

  @override
  String get updateRequiredBody =>
      'Snake Classic’ning bu versiyasi endi ishlamaydi. O‘ynashda davom etish uchun App Store’dan yangilang.';

  @override
  String get updateActionUpdate => 'Yangilash';

  @override
  String get updateActionLater => 'Keyinroq';

  @override
  String get updateOpenStoreFailed => 'App Store ochilmadi';

  @override
  String get updateRequiredBodyPlay =>
      'Snake Classic’ning bu versiyasi endi ishlamaydi. O‘ynashda davom etish uchun Google Play’dan yangilang.';

  @override
  String get updateOpenPlayFailed => 'Google Play ochilmadi';

  @override
  String get lbHomeHint => 'ILONNI BLOKKA BURING. YOKI BOSING. IXTIYOR SIZDA.';

  @override
  String get lbDailyAllFed => 'HAMMA TO‘YDI. ERTAGA KELING.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'REJIM $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'REKORDINGIZ';

  @override
  String get lbPlay => 'START';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'VERSUS';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · reyting $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'KUNLIK $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'yangilanishi: $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'MAVSUM';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun qoldi',
      one: '$days kun qoldi',
    );
    return '$tier-bosqich · $_temp0';
  }

  @override
  String get lbHomeRanks => 'REYTING';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · o‘smoqda';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Rekord: $score';
  }

  @override
  String get lbHomeStore => 'DO‘KON';

  @override
  String get lbHomeStoreSub => 'Skinlar, mavzular, izlar';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'MASLAHAT';

  @override
  String get lbTip1 => 'Devor qimirlamaydi. Siz esa — ha.';

  @override
  String get lbTip2 => 'Kombo 6 soniyada so‘nadi. Chaynashdan to‘xtamang.';

  @override
  String get lbTip3 => 'Zen rejimida devor yo‘q. Lekin siz borsiz.';

  @override
  String get lbTip4 =>
      'Oson o‘yinlar reytingga kirmaydi. Uyaladigan joyi yo‘q.';

  @override
  String get lbTip5 => 'Bonus yem 25 ball. Maxsusi 50. Ochko‘zlik bepul.';

  @override
  String get lbTip6 => 'Oldinroq suring. Ilon birdan burilishni yoqtirmaydi.';

  @override
  String get lbTip7 => 'Bexato o‘yin: bitta katakka ikki marta kirmang. Omad.';

  @override
  String get lbTip8 => 'Pro o‘yinchilar bepul tiriladi. Shunchaki aytdik-da.';

  @override
  String lbSplashStatus(String pct) {
    return 'OLMALAR PISHMOQDA… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · BIRORTA ILON ZARAR KO‘RMADI';
  }

  @override
  String get lbSetupTitle => 'TAYYORLOV';

  @override
  String get lbSetupSubtitle =>
      'Ko‘nglingiz tusaganini tanlang. Har bir rejim bepul. Doim.';

  @override
  String get lbSetupMode => 'REJIM';

  @override
  String lbSetupModesAside(String count) {
    return '$count REJIM · HAMMASI BEPUL';
  }

  @override
  String get lbSetupBoard => 'MAYDON';

  @override
  String get lbSetupDifficulty => 'QIYINLIK';

  @override
  String get lbSetupLoadout => 'JIHOZLAR';

  @override
  String get lbSetupGet => 'OLISH';

  @override
  String get lbBoardTall => 'BALAND';

  @override
  String get lbModeLineClassic => 'Devor tishlaydi.';

  @override
  String get lbModeLineZen => 'Devor yo‘q. Faqat rohat.';

  @override
  String get lbModeLineSpeed => 'Tez. Keyin yana tez.';

  @override
  String get lbModeLineMultiFood => 'Dasturxon ochiq.';

  @override
  String get lbModeLineSurvival => '3 ta jon. Tejab ishlating.';

  @override
  String get lbModeLineTimeAttack => '3 daqiqa. Hammasini yeng.';

  @override
  String get lbModeLinePowerUp => 'Busterlar. Juda ko‘p.';

  @override
  String get lbModeLinePerfect => 'Ikki marta bosmang.';

  @override
  String get lbDiffEasyLine => 'mashq · reytingsiz';

  @override
  String get lbDiffNormalLine => 'klassik tezlik';

  @override
  String get lbDiffHardLine => 'ustalar uchun';

  @override
  String lbComboWarm(String mult) {
    return '×$mult ILIQ';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult QAYNOQ · YEYAVERING';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult OLOV';
  }

  @override
  String get lbComboDecay => 'BIROR NIMA YENG. HOZIR.';

  @override
  String get lbComboBroken => 'kombo uzildi. bo‘lib turadi.';

  @override
  String lbLevelUp(String level) {
    return 'LV $level · ENDI TEZROQ';
  }

  @override
  String lbLevelShort(String level) {
    return 'LV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'O‘LMASLIK · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'devor endi shunchaki bezak';

  @override
  String lbPowerSpeed(String secs) {
    return 'TEZLIK · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'mahkam turing';

  @override
  String lbPowerSlow(String secs) {
    return 'SEKIN · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'rohatlaning';

  @override
  String lbPowerScore(String secs) {
    return '2× BALL · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNIT · ${secs}s';
  }

  @override
  String get lbRewindReady => 'QAYTISH TAYYOR';

  @override
  String perkLevelReached(int level) {
    return '$level-darajaga yetdingiz';
  }

  @override
  String get perkPickTitle => 'BIRINI OLING';

  @override
  String get perkShield => 'Ikkinchi nafas';

  @override
  String get perkShieldDesc =>
      'Keyingi urilishda o‘yin tugamaydi, 2 soniya ortga qaytasiz';

  @override
  String get perkSlow => 'Sekinroq';

  @override
  String get perkSlowDesc => '20 soniya sekinlashuv';

  @override
  String get perkDouble => 'Qo‘sh ball';

  @override
  String get perkDoubleDesc => '20 soniya 2× ball';

  @override
  String get perkMagnetDesc => '20 soniya yaqindagi yemni og‘zingizga tortadi';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name TUGAYAPTI · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SONIYA. VAZMINLIK BILAN VAHIMA QILING.';

  @override
  String lbLifeLost(String left) {
    return '1 JON KETDI · $left TA QOLDI';
  }

  @override
  String lbHudLen(String len) {
    return 'UZUN $len';
  }

  @override
  String get lbScoreLabel => 'BALL';

  @override
  String get lbTurnLeft => 'CHAPGA';

  @override
  String get lbTurnRight => 'O‘NGGA';

  @override
  String get lbSwipeToSteer => 'SURIB BOSHQARING';

  @override
  String get lbPauseTitle => 'PAUZA';

  @override
  String get lbPauseLine => 'Olma kutib turadi. Balki.';

  @override
  String get lbResume => 'DAVOM';

  @override
  String get lbResumeSub => '3 · 2 · 1 VA KETDIK';

  @override
  String get lbRestart => 'QAYTADAN';

  @override
  String get lbRestartSub => 'o‘sha rejim';

  @override
  String get lbPauseSettings => 'SOZLAMALAR';

  @override
  String get lbPauseSettingsSub => 'boshqaruv · ovoz';

  @override
  String get lbQuit => 'MENYUGA';

  @override
  String get lbQuitSub => 'o‘yin shu yerda tugaydi';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'HOZIRCHA · $score BALL · UZUN $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'TAQ!';

  @override
  String lbCrashWall1(String len) {
    return '$len uzunlikda devorni o‘pdingiz.';
  }

  @override
  String get lbCrashWall2 => 'Devor avval kelgan edi.';

  @override
  String get lbCrashWall3 => 'Devorlar hali biror marta yutqazmagan.';

  @override
  String get lbCrashWallScore => 'DEVOR: 1 · SIZ: 0';

  @override
  String get lbCrashSelfTitle => 'VOY!';

  @override
  String get lbCrashSelf1 => 'O‘zingizni tishladingiz. Nega?';

  @override
  String get lbCrashSelf2 => 'Dum shirin ekan, shekilli.';

  @override
  String get lbCrashSelf3 => 'O‘zini yeyish aniqlandi.';

  @override
  String get lbCrashTimeTitle => 'VAQT!';

  @override
  String get lbCrashTime1 => 'Vaqt tugadi. Olmalar qochib qoldi.';

  @override
  String lbCrashTime2(String food) {
    return 'Uch daqiqada $food ta olma. Qoyil.';
  }

  @override
  String get lbCrashStepTitle => 'BOSDINGIZ.';

  @override
  String get lbCrashStep1 =>
      'O‘z izingizni bosdingiz. Bexato o‘yin buni kechirmaydi.';

  @override
  String get lbCrashQuitTitle => 'KETDINGIZ';

  @override
  String get lbCrashQuit1 => 'O‘zingiz chiqdingiz. Biz hech narsa ko‘rmadik.';

  @override
  String get lbCrashGeneric => 'O‘yin tugadi.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'YANA BIR IMKON?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return '$len uzunlik va $score ballning bari qoladi.';
  }

  @override
  String get lbReviveWatch => 'REKLAMA KO‘RISH · BEPUL';

  @override
  String lbRevivePay(String cost) {
    return 'TO‘LASH $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'sizda $coins';
  }

  @override
  String get lbReviveDecline => 'YO‘Q, NATIJAMNI KO‘RSAT';

  @override
  String get lbRevivePro => '+1 JON · PRO BILAN BEPUL';

  @override
  String get lbReviveProHint =>
      'Pro o‘yinchilar bepul tiriladi. Shunchaki aytdik-da.';

  @override
  String get lbGoBest => 'REKORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'oz qoldi. (unchalik emas.)';

  @override
  String get lbGoNewBest => 'YANGI REKORD!';

  @override
  String get lbGoNewBestLine => 'Ramkaga solib qo‘ying.';

  @override
  String lbGoRun(String run) {
    return '$run-O‘YIN';
  }

  @override
  String get lbGoChartTitle => 'O‘YININGIZ YOYILMASI';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food YEM · ENG KO‘PI ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 USTUN = 1 YEM · BALANDI MAZALIROQ';

  @override
  String get lbGoNoBites =>
      'Bu o‘yinda yem yeyilmadi. Grafik birinchi luqmadan boshlanadi.';

  @override
  String get lbAgain => 'YANA';

  @override
  String get lbGoContinue => 'DAVOM';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ yoki reklama · uzunlik $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'Pro bilan bepul · uzunlik $len qoladi';
  }

  @override
  String get lbGoRevive => '+1 JON';

  @override
  String get lbGoReviveWatchAd => 'REKLAMA KO‘RISH';

  @override
  String lbGoReviveOrCoins(String cost) {
    return '/ $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'BEPUL · PRO';

  @override
  String get lbGoReviveTimedOut => 'VAQT TUGADI';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ OLINDI';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready kunlik tayyor · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'hali oladigan narsa yo‘q · o‘ynayvering';

  @override
  String get lbClaim => 'OLISH';

  @override
  String get lbGoDoubleCoins => '2× TANGA · REKLAMA';

  @override
  String get lbGoWatchReplay => 'TAKRORNI KO‘RISH';

  @override
  String get lbHome => 'ASOSIY';

  @override
  String get lbDailyTitle => 'KUNLIK';

  @override
  String get lbDailySubtitle => 'Kuniga uch luqma. Shifokor buyurgan.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done/$total BAJARILDI';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'seriya: $days kun',
      one: 'seriya: $days kun',
    );
    return '$_temp0 · yangilanishi: $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'yangilanishi: $time';
  }

  @override
  String get lbClaimAll => 'HAMMASINI OLISH';

  @override
  String get lbClaimAllDouble => 'HAMMASINI OLISH ×2';

  @override
  String get lbClaimAllDoubleLine => 'bitta qisqa reklama, ikki karra o‘lja';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'HAFTALIK VAZIFALAR · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'katta o‘lja yakshanba kuni';

  @override
  String get lbWeeklyTitle => 'HAFTALIK';

  @override
  String get lbWeeklySubtitle => 'Kattaroq luqmalar. Yeb tugatishga yetti kun.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'START $mode';
  }

  @override
  String get lbTrophiesTitle => 'KUBOKLAR';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked/$total. Qolgan $locked tasi sizga qarab turibdi.';
  }

  @override
  String get lbFilterAll => 'BARI';

  @override
  String lbFilterUnlocked(String count) {
    return 'OCHILGAN $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'YOPIQ $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% TAYYOR · $claimed OLINDI · $waiting KUTMOQDA';
  }

  @override
  String get lbClaimed => 'OLINGAN';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'MAVSUM';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days kun qoldi',
      one: '$days kun qoldi',
    );
    return '$season · $_temp0. Bekor o‘tkazmang.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · mavsum tugadi. Yangisi yo‘lda.';
  }

  @override
  String get lbTier => 'BOSQICH';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PRO YO‘L';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$tier-BOSQICHGACHA $xp / $need XP';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'KEYINGI · $tier-BOSQICH · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Yana $n bosqich. Tezroq yeng.',
      one: 'Yana $n bosqich. Tezroq yeng.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n BOSQICH',
      one: '$n BOSQICH',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · REKLAMA KO‘RISH';
  }

  @override
  String get lbYouAreHere => 'SIZ SHU YERDA';

  @override
  String get lbFree => 'BEPUL';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'REYTING';

  @override
  String get lbRanksSubtitle =>
      'Eng yaxshi bitta o‘yiningiz bo‘yicha. Hayajonlanmang.';

  @override
  String get lbTabGlobal => 'GLOBAL';

  @override
  String get lbTabWeekly => 'HAFTALIK';

  @override
  String get lbTabFriends => 'DO‘STLAR';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · SIZ · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'SIZ · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$leader $gap ball oldinda. Ko‘proq yeng.';
  }

  @override
  String get lbRanksLeader => 'Siz birinchisiz. Hamma sizni quvlayapti.';

  @override
  String get lbRanksEasyOnly =>
      'Oson o‘yinlar reytingga kirmaydi. Oddiy daraja kutmoqda.';

  @override
  String get lbRanksOffline => 'Reytingga internet kerak. Iloningizga — yo‘q.';

  @override
  String get lbRanksEmpty => 'Hali hech kim yo‘q. Birinchi bo‘ling.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n o‘yin',
      one: '$n o‘yin',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Iloningiz raqamlarda.';

  @override
  String get lbFunFact => 'QIZIQ FAKT';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies ta pirog',
      one: '$pies ta pirog',
    );
    return '$apples ta olma yeyildi. Bu taxminan $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes daqiqa',
      one: '$minutes daqiqa',
    );
    return '$_temp0 sudraldingiz. Suv iching.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups ta buster',
      one: '$powerups ta buster',
    );
    return '$_temp0 yig‘ildi. Ochko‘zlik, zo‘r.';
  }

  @override
  String get lbSynced => 'NATIJALAR SAQLANGAN';

  @override
  String get lbSyncedLine =>
      'Oflaynmisiz? Baribir o‘ynang. Keyin sinxronlaymiz.';

  @override
  String get lbSyncPending => 'SINXRONLASH KUTILMOQDA';

  @override
  String get lbGuest => 'MEHMON BO‘LIB O‘YINDA';

  @override
  String get lbGuestLine => 'Ilon doim sizda qolishi uchun hisob ulang.';

  @override
  String lbSignedInWith(String provider) {
    return 'HISOB · $provider';
  }

  @override
  String get lbStatBest => 'REKORD';

  @override
  String get lbStatGames => 'O‘YINLAR';

  @override
  String get lbStatPlayTime => 'O‘YIN VAQTI';

  @override
  String get lbStatAverage => 'O‘RTA';

  @override
  String get lbStatFood => 'YEYILGAN YEM';

  @override
  String get lbStatPowerups => 'BUSTERLAR';

  @override
  String get lbStats => 'STATISTIKA';

  @override
  String get lbReplays => 'TAKRORLAR';

  @override
  String get lbFriends => 'DO‘STLAR';

  @override
  String get lbTrophies => 'KUBOKLAR';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLAYN';
  }

  @override
  String get lbStoreTitle => 'DO‘KON';

  @override
  String get lbStoreSubPro => 'Reklama yo‘q. Bezaklar bari. O‘zingiz biling.';

  @override
  String get lbStoreSubCoins => 'Sabrsizlar uchun tanga.';

  @override
  String get lbStoreSubThemes => 'Maydon yangi, odatlar o‘sha-o‘sha.';

  @override
  String get lbStoreSubSkins => 'Ilon o‘sha. Ko‘rinishi ancha zo‘r.';

  @override
  String get lbStoreSubTrails => 'Iz qoldiring.';

  @override
  String get lbStoreSubPowerups => 'Mayda hiylalar. Butunlay qonuniy.';

  @override
  String get lbSnakeCoins => 'ILON TANGASI';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ BEPUL';
  }

  @override
  String get lbFreeCoinsLine => 'qisqa reklama ko‘ring';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Reklamasiz. Butunlay. Har doim.';

  @override
  String get lbProPerkRevive => 'Har bir o‘yinda bitta bepul tirilish';

  @override
  String lbProPerkThemes(String count) {
    return 'Barcha $count ta chizilgan dunyoda o‘ynang';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return '$skins ta skin va $trails ta izdan istaganini taqing';
  }

  @override
  String get lbProPerkCoins =>
      'Do‘kondagi maqsadga ikki baravar tez tanga yig‘ing';

  @override
  String get lbMonthly => 'OYLIK';

  @override
  String get lbYearly => 'YILLIK';

  @override
  String get lbPerMonth => 'oyiga';

  @override
  String get lbGoPro => 'PRO OLISH';

  @override
  String get lbProActive => 'PRO YONIQ';

  @override
  String get lbProActiveLine => 'Ilonni qo‘llaganingiz uchun rahmat.';

  @override
  String get lbStoreFooter =>
      'Narxlar ilovalar do‘konidan olinadi. Istalgan payt bekor qiling.';

  @override
  String get lbRestorePurchases => 'XARIDLARNI TIKLASH';

  @override
  String get lbRestoreAccountHint =>
      'Bir nechta hisobingiz bormi? Xaridlar qaysi hisobda qilingan bo‘lsa, o‘shanda qoladi. Tiklash uchun o‘sha hisobga kiring.';

  @override
  String get settingsRestoreSubtitle => 'Xarid qilgan hisobingizga kiring';

  @override
  String get purchaseOtherAccountTitle => 'Boshqa hisobda sotib olingan';

  @override
  String get purchaseOtherAccountBody =>
      'Bu xarid Snake Classic’dagi boshqa hisobingizda qilingan va o‘sha hisobda qoladi. Bir nechta hisobingiz bo‘lsa, xarid qilganiga kiring.';

  @override
  String lbBuyPrice(String price) {
    return 'OLISH · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'OLISH · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'yoki Pro bilan bepul';

  @override
  String get lbEquipped => 'YOQILGAN';

  @override
  String get lbEquip => 'YOQISH';

  @override
  String get lbSkinTagGolden => 'Boy. Mashhur. Biroz kekkaygan.';

  @override
  String get lbSkinTagFire => 'Tegsang — kuyasan.';

  @override
  String get lbSkinTagIce => 'Bosim ostida ham sovuqqon.';

  @override
  String get lbSkinTagElectric => 'Tok urgandek tez.';

  @override
  String get lbSkinTagRainbow => 'Hamma rang. Birdaniga.';

  @override
  String get lbSkinTagNeon => 'Koinotdan ham ko‘rinadi.';

  @override
  String get lbSkinTagShadow => 'Goh bor, goh yo‘q.';

  @override
  String get lbSkinTagGalaxy => 'Ichida butun olam bor.';

  @override
  String get lbSkinTagCrystal => 'Ehtiyot bo‘ling, mo‘rt.';

  @override
  String get lbSkinTagCosmic => 'Koinotcha quvvat.';

  @override
  String get lbSkinTagDragon => 'Rasman ajdar emas.';

  @override
  String get lbSettingsTitle => 'SOZLAMALAR';

  @override
  String get lbSettingsSubtitle => 'O‘zingizga moslab oling.';

  @override
  String get lbControls => 'BOSHQARUV';

  @override
  String get lbCtrlSwipe => 'SURISH';

  @override
  String get lbCtrlSwipeSub => 'istalgan joyda';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 strelka';

  @override
  String get lbCtrlTurn => 'BURISH';

  @override
  String get lbCtrlTurnSub => 'chap · o‘ng';

  @override
  String get lbCtrlStick => 'JOYSTIK';

  @override
  String get lbCtrlStickSub => 'suzuvchi';

  @override
  String get lbCtrlTagSwipe => 'Klassik';

  @override
  String get lbCtrlTagDpad => 'Aniq';

  @override
  String get lbCtrlTagTurn => 'Bemalol';

  @override
  String get lbCtrlTagStick => 'Muallifga yoqadi';

  @override
  String get gameJoystickHintDetail =>
      'Tepaga, pastga, chapga yoki o‘ngga suring';

  @override
  String get lbGameplay => 'O‘YIN';

  @override
  String get lbMode => 'REJIM';

  @override
  String get lbBoard => 'MAYDON';

  @override
  String get lbDifficulty => 'QIYINLIK';

  @override
  String get lbCrashReplay => 'URILISH TAKRORI';

  @override
  String get lbCrashReplaySub => 'alamini qancha eslatib turamiz';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'YUQORI YANGILANISH TEZLIGI';

  @override
  String get settingsHighRefreshUnavailable => 'bu ekranda mavjud emas';

  @override
  String get lbTheme => 'MAVZU';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free BEPUL · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'OVOZ VA TEBRANISH';

  @override
  String get lbSoundFx => 'TOVUSHLAR';

  @override
  String get lbSoundFxSub => 'qarsillagan, atay shunday';

  @override
  String get lbMusic => 'MUSIQA';

  @override
  String get lbHaptics => 'TEBRANISH';

  @override
  String get lbHapticsSub => 'har luqmada yengil titrash';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'sariyog‘dek silliq (telefoningiz ham bo‘lsa)';

  @override
  String get lbReplayTutorial => 'DARSLIKNI KO‘RISH';

  @override
  String get lbPrivacy => 'MAXFIYLIK';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle =>
      'Haqiqiy odamlar. Haqiqiy ilonlar. Haqiqiy jang.';

  @override
  String get lbWins => 'G‘ALABA';

  @override
  String get lbLosses => 'MAG‘LUB';

  @override
  String get lbDraws => 'DURANG';

  @override
  String get lbRating => 'REYTING';

  @override
  String get lbQuickMatch => 'TEZKOR MATCH';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klassik. Bir necha soniyada raqib topamiz.';

  @override
  String get lbFindMatch => 'MATCH TOPISH';

  @override
  String lbSearching(String secs) {
    return 'RAQIB HIDLANMOQDA… ${secs}s';
  }

  @override
  String get lbCancel => 'BEKOR';

  @override
  String get lbGotCode => 'KOD BORMI?';

  @override
  String get lbGotCodeLine =>
      'Olti harf. Katta-kichigi farqsiz. Do‘stlik esa — balki.';

  @override
  String get lbCreateRoom => 'XONA OCHISH';

  @override
  String get lbCreateRoomLine => 'Do‘st chaqiring. Yoki do‘st-dushmanni.';

  @override
  String get lbHouseSnake =>
      'Onlaynda botir yo‘qmi? 15 soniyadan keyin uy iloni qo‘shiladi. U mazax qilmaydi.';

  @override
  String get lbTournamentsLive => 'TURNIRLAR · JONLI';

  @override
  String get lbTournamentsLine => 'Bronza bepul · Kumush va Oltin chiptalar';

  @override
  String get lbRoomTitle => 'XONA';

  @override
  String get lbRoomSubtitle => 'Kodni ulashing. Hayajon bilan kuting.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'O‘YINCHI $count/$max';
  }

  @override
  String get lbYou => 'SIZ';

  @override
  String get lbRival => 'RAQIB';

  @override
  String get lbWaitingYou => 'KUTMOQDA · tayyorni bosing, botir';

  @override
  String get lbWaiting => 'KUTMOQDA';

  @override
  String get lbReadyThem => 'TAYYOR · dahshatli kerishmoqda';

  @override
  String get lbReadyYou => 'TAYYOR · asablar po‘lat';

  @override
  String get lbReadyCheck => 'TAYYORMISIZ?';

  @override
  String get lbReady => 'TAYYOR';

  @override
  String get lbLeaveRoom => 'XONADAN CHIQISH';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'JONLI';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival $gap ball oldinda. Surbet.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Siz $gap ball oldindasiz. Kekkaymang.';
  }

  @override
  String get lbMatchTied => 'Teppa-teng. Biror nima yeng.';

  @override
  String get lbVictory => 'G‘ALABA';

  @override
  String lbVictoryLine(String rival) {
    return '$rival sizga yetolmadi.';
  }

  @override
  String get lbDefeat => 'MAG‘LUB';

  @override
  String lbDefeatLine(String rival) {
    return 'Bu safar $rival yutdi.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Ikkala ilon ham urildi. Raqibning balli hal qildi.';

  @override
  String lbDefeatLine2(String rival) {
    return 'Endi ${rival}ga gap uqtirib bo‘lmaydi.';
  }

  @override
  String get lbDraw => 'DURANG';

  @override
  String get lbDrawLine => 'Mutlaqo teng. Revansh?';

  @override
  String get lbVersusFooterVictory =>
      'Har bir g‘alaba — himoya qilinadigan yangi unvon.';

  @override
  String get lbVersusFooterDraw =>
      'Har bir durang — kutayotgan hal qiluvchi o‘yin.';

  @override
  String get lbVersusFooterDefeat =>
      'Har bir mag‘lubiyat — kutayotgan revansh.';

  @override
  String get lbFinal => 'YAKUN';

  @override
  String get lbMatchOver => 'Match tugadi.';

  @override
  String get lbLength => 'UZUNLIK';

  @override
  String get lbSurvived => 'YASHADI';

  @override
  String get lbRematch => 'REVANSH';

  @override
  String get lbBackToLobby => 'LOBBIGA QAYTISH';

  @override
  String get lbAdBreak => 'REKLAMA TANAFFUSI';

  @override
  String lbAdBreakLine(String coins) {
    return 'Hozir reklama chiqadi. $coins tangaga oxirigacha ko‘rasizmi?';
  }

  @override
  String get lbAdBreakLine2 => 'Yoki tangasiz, qisqasini tanlang.';

  @override
  String lbAdStartsIn(String secs) {
    return '${secs}s DAN KEYIN · YOKI QISQA REKLAMA';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return 'OXIRIDA +$coins¢';
  }

  @override
  String get lbWatchNow => 'HOZIR KO‘RISH';

  @override
  String get lbShortAd => 'QISQA REKLAMA';

  @override
  String get lbAdBackHint => 'Orqaga qaytish ham qisqa reklamani tanlaydi.';

  @override
  String get lbAdStarting => 'REKLAMA BOSHLANDI…';

  @override
  String get lbNoAdNow => 'Hozir reklama yo‘q. Birozdan keyin urinib ko‘ring.';

  @override
  String get lbServerDown =>
      'Serverlarimiz qoqilib ketdi. Natijalaringiz shu telefonda xavfsiz.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · haqiqiy raqiblar';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta mukofot kutmoqda',
      one: '$count ta mukofot kutmoqda',
    );
    return '$tier-bosqich · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Har o‘yinda XP yig‘ing';

  @override
  String get lbMenuHowToPlay => 'O‘YIN QOIDASI';

  @override
  String get lbMenuTournaments => 'TURNIRLAR';

  @override
  String get lbMenuAbout => 'ILOVA';

  @override
  String get lbMenuHowToPlaySub => 'Surish, rejimlar, busterlar';

  @override
  String get lbMenuAboutSub => 'versiya, mualliflar, huquqlar';

  @override
  String get lbMenuFriendsSub => 'Raqib qo‘shing, kim onlayn — ko‘ring';

  @override
  String get lbMenuTrophiesSub => 'Ochiladigan marralar';

  @override
  String get lbLoadFailedTitle => 'Yuklanmadi';

  @override
  String get lbLoadFailedLine =>
      'Internetni tekshirib, qayta urinib ko‘ring. Natijalaringiz shu telefonda xavfsiz.';

  @override
  String get lbSetupLoadoutNone => 'BITTASINI TANLANG';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name TAYYOR';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'TAYYOR · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Mehmonlar o‘ynab, natijalarni shu qurilmada saqlashi mumkin, lekin xarid qila olmaydi. Obuna yoki xarid qilmoqchi bo‘lsangiz, Apple, Google yoki email orqali kiring.';

  @override
  String get lbGuestNoteNoApple =>
      'Mehmonlar o‘ynab, natijalarni shu qurilmada saqlashi mumkin, lekin xarid qila olmaydi. Obuna yoki xarid qilmoqchi bo‘lsangiz, Google yoki email orqali kiring.';

  @override
  String get lbAuthLegalTitle => 'MAXFIYLIK + SHARTLAR';

  @override
  String get lbConsentTitle => 'SHARTLAR YANGILANDI';

  @override
  String get lbEmailTitle => 'EMAIL';

  @override
  String get lbEmailLinkTitle => 'NATIJANI SAQLASH';

  @override
  String get lbUsernameTitle => 'TAXALLUS';

  @override
  String get lbShowPassword => 'Parolni ko‘rsatish';

  @override
  String get lbHidePassword => 'Parolni yashirish';

  @override
  String get lbSignedIn => 'HISOBDASIZ';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'EMAIL';

  @override
  String get lbStatsSubtitle => 'Har bir o‘yin hisobda. Yomonlari ham.';

  @override
  String get lbTrendUp => 'O‘SMOQDA';

  @override
  String get lbTrendDown => 'TUSHMOQDA';

  @override
  String get lbTrendFlat => 'BARQAROR';

  @override
  String get lbReplaysSubtitle =>
      'Shu qurilmada saqlanadi. Hech qayerga yuklanmaydi.';

  @override
  String get lbReplayTitle => 'TAKROR';

  @override
  String get lbReplayEnded => 'TUGADI';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUZA';

  @override
  String get lbReplayPrevFrame => 'OLDINGI KADR';

  @override
  String get lbReplayNextFrame => 'KEYINGI KADR';

  @override
  String get lbFriendsSubtitle => 'Tanish ilonlar. Yengiladigan raqiblar.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}k ${h}s';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days KUNLIK SERIYA',
      one: '$days KUNLIK SERIYA',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points BALL';
  }

  @override
  String get lbRefresh => 'YANGILASH';

  @override
  String get lbRouteErrorTitle => 'IZ YO‘QOLDI';

  @override
  String get lbRouteErrorBody => 'O‘yinning bu versiyasida bunday sahifa yo‘q.';

  @override
  String get lbRouteErrorHome => 'BOSH SAHIFAGA';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'SURISH VA TUGMA';

  @override
  String get lbCtrlReferenceSub => 'har bir surish va tugma vazifasi';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, yopiq';
  }

  @override
  String get lbLanguageRow => 'ILOVA TILI';

  @override
  String get lbPerYearBestValue => 'yiliga · eng foydali';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'yiliga\n$perMonth/oy';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PRO AKSIYA: −$percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Tugashi: $date. Rejangiz aksiya narxida uzayadi.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro $percent% arzon';
  }

  @override
  String storeSavePercent(int percent) {
    return '$percent% TEJANG';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days kun bepul, keyin $price$period. Sinov tugashidan oldin bekor qilsangiz, pul yechilmaydi.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, avtomatik uzayadi. Istalgan payt bekor qiling.';
  }

  @override
  String get lbProAlsoIncluded => 'YANA BOR';

  @override
  String get lbFreeTrack => 'BEPUL YO‘L';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Shoshiling.';
  }

  @override
  String get lbEndsIn => 'TUGASHIGA';

  @override
  String get lbStartsIn => 'STARTGA';

  @override
  String get dfTitle => 'O‘yin sizga qanday tuyulyapti?';

  @override
  String get dfBody => '1 dan 5 gacha baholang. Izoh ixtiyoriy.';

  @override
  String get dfLow => 'Unchalik';

  @override
  String get dfHigh => 'Juda zo‘r';

  @override
  String dfRatingOption(int rating) {
    return '5 dan $rating';
  }

  @override
  String get dfFixFirst => 'Avval nimani tuzataylik? (ixtiyoriy)';

  @override
  String get dfTooHard => 'Juda qiyin';

  @override
  String get dfCommentLabel => 'Izoh (ixtiyoriy)';

  @override
  String get dfSend => 'Yuborish';

  @override
  String get dfNotNow => 'Keyinroq';

  @override
  String get dfThanks => 'Rahmat — bu juda foydali.';

  @override
  String get lbHomeFreePowerUp => 'BUSTER';

  @override
  String get lbHomeFreePowerUpSub => 'bepul · qisqa reklama';

  @override
  String get lbHomePowerUps => 'BUSTERLAR';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count ta bor · birini tanlang';
  }

  @override
  String get controlsHintSwipe => 'Burilish uchun suring';

  @override
  String get controlsHintButtons => 'Burilish uchun strelkani bosing';

  @override
  String get controlsHintTurn => 'Burilish uchun chapga yoki o‘ngga bosing';

  @override
  String get goNextUp => 'KEYINGISI';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Mavsum · $tier-bosqich';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Ertaga · $day-kun · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Bugungi bonus bosh sahifada kutmoqda · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Ertaga eslatish';

  @override
  String goRemindBody(Object score) {
    return '$score balldan o‘tish uchun bitta eslatma. Xolos.';
  }

  @override
  String get goRemindSet => 'Ertangi eslatma qo‘yildi';

  @override
  String get settingsSectionMoreGames => 'BOSHQA O‘YINLARIMIZ';

  @override
  String get moreGamesTitle => 'O‘YINLARIMIZ';

  @override
  String get moreGamesSubtitle =>
      'Snake Classic yaratuvchisidan boshqa o‘yinlar.';

  @override
  String get moreGamesMenuSub => 'jumboq, yugurish, otishma';

  @override
  String get moreGamesSpaceShooter =>
      'Eski telefoningizdagidek pikselli retro kosmik otishma';

  @override
  String get moreGamesSpaceShooterMore =>
      'Yashil ekran, yirik piksellar va har bir bosqich oxirida boss. Raqamli tugmalar, joystik yoki shunchaki barmoq bilan boshqaring.';

  @override
  String get moreGamesOurPick => 'BIZNING TANLOVIMIZ';

  @override
  String get moreGamesGet => 'BEPUL OLISH';

  @override
  String get moreGamesOffline => 'Oflayn ishlaydi';

  @override
  String moreGamesLevels(int count) {
    return '$count ta bosqich';
  }

  @override
  String moreGamesModes(int count) {
    return '$count ta rejim';
  }

  @override
  String get moreGamesDaily => 'Har kuni yangi sinov';

  @override
  String get moreGamesNoTimers => 'Vaqt cheklovi yo‘q';

  @override
  String get moreGamesSolvable => 'Doim yechimi bor';

  @override
  String get moreGamesWorldRanks => 'Jahon reytingi';

  @override
  String get moreGamesSunstone =>
      'Ibodatxonada yugurish: suring, sakrang, yaguardan qoching';

  @override
  String get moreGamesPourfect =>
      'Oflayn ishlaydigan sokin shar saralash jumbog‘i';

  @override
  String get moreGamesScrewOut =>
      'Sokin jumboq: boltlarni burab oling, plitalarni bo‘shating';

  @override
  String get moreGamesGridwell =>
      'Nonogramma jumboqlari: pikselli rasmni oching';

  @override
  String get moreGamesJadewell =>
      'Majong pasyans: toshlarni juftlab, maydonni tozalang';

  @override
  String get moreGamesFeatherwell =>
      'Shinam qush saralash jumbog‘i: har bir gala qo‘shiqqa qo‘shiladi';

  @override
  String get updatePlayOfferBody =>
      'Snake Classic’ning yangi versiyasi tayyor. Yangilash bir daqiqacha davom etadi, tugagach o‘yin o‘zi qayta ochiladi.';

  @override
  String get updateActionUpdateNow => 'Hozir yangilash';

  @override
  String get ctrlButtonSize => 'Tugma o‘lchami';

  @override
  String get ctrlSizeSmall => 'Kichik';

  @override
  String get ctrlSizeNormal => 'Oddiy';

  @override
  String get ctrlSizeLarge => 'Katta';

  @override
  String get ctrlSizeExtraLarge => 'Ulkan';

  @override
  String get ctrlSwipeSensitivity => 'Surish sezgirligi';

  @override
  String get ctrlSensitivityLow => 'Past';

  @override
  String get ctrlSensitivityNormal => 'Oddiy';

  @override
  String get ctrlSensitivityHigh => 'Yuqori';

  @override
  String get ctrlIntroTitle => 'Boshqaruvni tanlang';

  @override
  String get ctrlIntroBody =>
      'Surish, D-pad, burilish tugmalari yoki joystik: o‘zingizga qulayi bilan o‘ynang. Istalgan payt almashtirasiz.';

  @override
  String get ctrlIntroTune =>
      'Tugmalarni kattalashtirish, D-pad joyini yoki surish masofasini o‘zgartirish: Sozlamalar → Boshqaruv yoki pauza menyusi.';

  @override
  String get ctrlIntroPlay => 'Start';

  @override
  String get abTitle => 'Ilova haqida';

  @override
  String get abSubtitle => 'O‘yin va uni yaratgan odam haqida.';

  @override
  String get abTheGame => 'O‘yin';

  @override
  String get abGameStory =>
      'Snake Classic — bolalikdan tanish ilon o‘yini, bugungi kun uchun qayta yaratilgan. Bir bosishda o‘yindasiz: 8 rejim, 11 ta chizilgan dunyo, har kuni yangi topshiriq va jonli 1v1 Versus. Ortiqcha narsa yo‘q, shoshilish yo‘q. Faqat siz, ilon va navbatdagi olma.';

  @override
  String get abInside => 'Ichida nima bor';

  @override
  String get abYourStory => 'Hozirgacha tarixingiz';

  @override
  String get abNoGamesYet =>
      'Tarixingiz birinchi o‘yindan boshlanadi. Qani, olma kutmoqda.';

  @override
  String get abStatGames => 'O‘yinlar';

  @override
  String get abStatBest => 'Rekord';

  @override
  String get abStatFood => 'Yeyilgan olma';

  @override
  String get abStatTime => 'O‘yin vaqti';

  @override
  String abPlayingSince(String date) {
    return '${date}dan beri o‘yinda';
  }

  @override
  String get abMadeBy => 'Muallif';

  @override
  String get abDevRole => 'Mustaqil dasturchi';

  @override
  String get abDevNote =>
      'Salom, men Pranta. Snake Classic’ni yolg‘iz o‘zim yarataman, har bir yangilanish o‘yinchilar fikridan boshlanadi. Biror narsa yoqmasa yoki g‘oyangiz bo‘lsa, yozing, xursand bo‘laman.';

  @override
  String get abWebsite => 'Veb-sayt';

  @override
  String get abFeedback => 'Fikr yuborish';

  @override
  String get abFeedbackSub => 'G‘oyalar, xatolar, istalgan narsa';

  @override
  String get abThanks => 'Rahmat';

  @override
  String get abThanksBody =>
      'O‘ynagan, baholagan va yozgan hammaga rahmat. Ilon sizlar tufayli o‘sib bormoqda.';

  @override
  String get crChipHowToPlay => 'O‘yin qoidasi';

  @override
  String get tuTitle => 'Yangi mavzu ochildi';

  @override
  String tuBody(String theme) {
    return '$theme keyingi 24 soat davomida sizniki. Hozir sinab ko‘ring yoki keyinroq Sozlamalar yoki Do‘kondan tanlang.';
  }

  @override
  String get tuTry => 'Sinash';

  @override
  String get tuLater => 'Keyinroq';

  @override
  String get storeProOneTime =>
      'Bir marta to‘lagan ma’qulmi? Reklamani o‘chirish — bir martalik xarid.';

  @override
  String get storeProDownloads => '50 000+ yuklab olish. Rahmat!';

  @override
  String storeProRating(String rating) {
    return 'Google Play’da $rating ★';
  }

  @override
  String lbPopShorter(int count) {
    return '$count TA QISQA';
  }

  @override
  String get hintBonus => 'Oltinrang yem: 25 ball';

  @override
  String get hintSpecial => 'Yulduz: 50 ball';

  @override
  String get hintGolden => 'Oltin olma: 100 ball!';

  @override
  String get hintBerry => 'Ko‘k meva: 3 ta qisqardingiz';

  @override
  String get hintSpeed => 'Tezlik: tezroq va ikki baravar ball';

  @override
  String get hintShield => 'O‘lmaslik: devor va o‘zingizdan o‘ting';

  @override
  String get hintScore => 'Har luqmaga ikki baravar ball';

  @override
  String get hintSlow => 'Sekinlashuv: burilishga vaqt bor';

  @override
  String get hintMagnet => 'Magnit: yaqindagi yem o‘zi keladi';

  @override
  String get hintRewind => 'Ortga qaytish: keyingi urilish bekor';

  @override
  String lbLevelGift(String level) {
    return 'LV $level · BONUS BUSTER';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'TEZLIK · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Maslahat: burilmoqchi bo‘lgan tomondagi maydonga teging.';

  @override
  String get goTipWall =>
      'Maslahat: devorga bir necha katak qolganda buriling.';

  @override
  String get goTipTail => 'Maslahat: bosh va dum orasida biroz joy qoldiring.';

  @override
  String goTryMode(String mode) {
    return 'SINANG: $mode';
  }

  @override
  String get pfTitle => 'Nima yoqmadi, ayting';

  @override
  String get pfRowSubtitle => 'To‘g‘ridan-to‘g‘ri dasturchiga boradi';

  @override
  String get pfControls => 'Boshqaruv';

  @override
  String get pfAds => 'Reklama';

  @override
  String get pfPerformance => 'Sekin yoki qotadi';

  @override
  String get pfOther => 'Boshqa narsa';

  @override
  String get pfMessage => 'Nima bo‘ldi?';

  @override
  String get pfMessageOptional => 'Nima bo‘ldi? (ixtiyoriy)';

  @override
  String get pfSentWith =>
      'O‘yin versiyasi, telefon modeli va boshqaruv sozlamalari bilan yuboriladi.';

  @override
  String get pfFailed => 'Saqlab bo‘lmadi. Qayta urinib ko‘ring.';

  @override
  String get ccQuestion => 'Boshqaruv qulaymi?';

  @override
  String get ccGood => 'Yaxshi';

  @override
  String get ccNotGreat => 'Unchalik emas';

  @override
  String get ccPickTitle => 'Qulayrog‘ini toping';

  @override
  String get ccPickBody =>
      'Almashtirish uchun birini bosing. Darhol saqlanadi.';

  @override
  String get ccPickDone => 'Tayyor';

  @override
  String get raceTitle => 'Rekord bilan poyga';

  @override
  String get raceLine =>
      'Eng yaxshi o‘yiningizning shaffof ilonini quving. Yem o‘sha, busterlar yo‘q.';

  @override
  String get raceSetPace => 'SUR’AT BERING';

  @override
  String raceAhead(String gap) {
    return '$gap OLDINDA';
  }

  @override
  String raceBehind(String gap) {
    return '$gap ORQADA';
  }

  @override
  String get raceEven => 'TEPPA-TENG';

  @override
  String get raceAgain => 'Yana poyga';

  @override
  String get raceCourse => 'Trassa';

  @override
  String get raceRival => 'Raqib';

  @override
  String get raceRivalBest => 'Rekordingiz';

  @override
  String get raceRivalLast => 'Oxirgi poyga';

  @override
  String get raceNoRun => 'hali poyga yo‘q';

  @override
  String get raceNewFood => 'Bu trassaga yangi yem tartibi';

  @override
  String get raceNewFoodConfirm =>
      'Bu yerdagi rekordingiz o‘chadi. Rozi bo‘lsangiz, yana bosing.';

  @override
  String get raceStart => 'Poyga';

  @override
  String get raceTookLead => 'OLDINGA CHIQDINGIZ';

  @override
  String get raceRivalDone => 'ESKI O‘YININGIZ SHU YERDA TUGAGAN';

  @override
  String get raceNewBest => 'YANGI REKORD! DAVOM ETING';

  @override
  String raceWonBy(String n) {
    return 'YUTDINGIZ: +$n';
  }

  @override
  String raceLostBy(String n) {
    return 'YUTQAZDINGIZ: −$n';
  }

  @override
  String get raceTied => 'DURANG';

  @override
  String raceStreak(String n) {
    return 'G‘ALABALAR SERIYASI: $n';
  }

  @override
  String get raceYou => 'Siz';

  @override
  String get shareAppTitle => 'Snake Classic’ni ulashish';

  @override
  String get shareAppSub => 'O‘yinni do‘stingizga yuboring';

  @override
  String get shareAppText =>
      'Snake Classic o‘ynayapman. Kel, natijamni yengib ko‘r!';

  @override
  String get shareScoreLabel => 'Natijamni ulashish';

  @override
  String shareScoreText(String score) {
    return 'Snake Classic’da $score ochko to‘pladim. Yenga olasanmi?';
  }

  @override
  String get shareRoomLabel => 'Xona kodini ulashish';

  @override
  String shareRoomText(String code) {
    return 'Snake Classic’da men bilan bellash! Xona kodim: $code';
  }

  @override
  String get updCheckTitle => 'Yangilanishni tekshirish';

  @override
  String updCheckVersion(String version) {
    return 'Versiya $version';
  }

  @override
  String get updCheckChecking => 'Tekshirilmoqda…';

  @override
  String get updCheckUpToDate => 'Sizda eng yangi versiya';

  @override
  String get updCheckFailed => 'Tekshirib bo‘lmadi. Keyinroq urinib ko‘ring.';

  @override
  String get notifBlockedTitle => 'Bildirishnomalar o‘chiq';

  @override
  String get notifBlockedSub =>
      'Ularni telefon bloklagan. Yoqish uchun bosing.';

  @override
  String get updateFailedTitle => 'Yangilanish tugallanmadi';

  @override
  String get updateFailedBody =>
      'Yutuqlaringiz saqlangan, o‘ynashda davom etishingiz mumkin. Qayta urinib ko‘ring yoki Google Play orqali yangilang.';

  @override
  String get updateOpenPlay => 'Google Play’ni ochish';

  @override
  String get continueRunTitle => 'O‘yinni davom ettirasizmi?';

  @override
  String continueRunBody(String score, String level) {
    return 'Hisob $score, daraja $level. Ilon siz qoldirgan joyda turibdi.';
  }

  @override
  String get continueRunNew => 'YANGI O‘YIN';

  @override
  String get mazesTitle => 'Labirintlar';

  @override
  String get mazesHow =>
      '20 ta labirint, har birida 3 jon. Uchalasini saqlang va 3 yulduz oling.';

  @override
  String mazeName(String n) {
    return '$n-LABIRINT';
  }

  @override
  String mazeGoal(String n) {
    return 'O\'TISH UCHUN $n TA YENG';
  }

  @override
  String get mazeCleared => 'LABIRINT O\'TILDI';

  @override
  String get mazeNext => 'KEYINGI';

  @override
  String get mazeAll => 'LABIRINTLAR';

  @override
  String mazeStars(String n) {
    return '3 yulduzdan $n tasi';
  }

  @override
  String get mazeLocked => 'Avval oldingi labirintdan o\'ting';

  @override
  String get stepTitle => 'Qadam rejimi';

  @override
  String get stepHow =>
      'Ilon faqat siz yurganda harakatlanadi. Yurishlar tugamasdan olmaga yeting.';

  @override
  String get stepStart => 'BIR SURISH YOKI TEGISH = BIR YURISH';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n YURISH',
      one: '$n YURISH',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'YURISH TUGADI';

  @override
  String get stepOutLine => 'Yurishlar tugadi. Olma kutib turdi.';

  @override
  String get stepBoxedTitle => 'QAMALDINGIZ';

  @override
  String get stepBoxedLine => 'Har tomonda ilon. Hammasi sizniki.';

  @override
  String get goalsTitle => 'BIRINCHI MAQSADLAR';

  @override
  String goalEat(int n) {
    return '$n ta olma yeng';
  }

  @override
  String goalScore(int n) {
    return 'Bir o‘yinda $n ochko to‘plang';
  }

  @override
  String get goalPowerUp => 'Bitta kuchaytirgich oling';

  @override
  String goalPlay(int n) {
    return '$n ta o‘yin o‘ynang';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Yana $n ta',
      one: 'Oxirgisi',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Maqsad bajarildi! Yana $n ta',
      one: 'Maqsad bajarildi! Bittasi qoldi',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Nihol ilon uchun 6 ta birinchi maqsadni bajaring';

  @override
  String get goalsAllDone => 'Birinchi maqsadlar bajarildi';

  @override
  String get goalsEarned => 'Nihol ilon sizniki';

  @override
  String get skinSprout => 'Nihol ilon';

  @override
  String get skinSproutDesc => 'Boshida ikki bargi bor yosh yashil ilon';

  @override
  String get streakForgiven => 'O‘tkazilgan bir kun kechiriladi';

  @override
  String goBestThenMode(String mode) {
    return 'Yangi rekord! Endi sinang: $mode';
  }

  @override
  String get practiceTitle => 'SHU LAHZANI QAYTA SINANG';

  @override
  String get practiceHow => 'Mashq. Bu yerda hech narsa hisoblanmaydi.';

  @override
  String get practiceMadeIt => 'UDDALADINGIZ';

  @override
  String get practiceAgain => 'YANA SINASH';

  @override
  String get practiceBack => 'ORQAGA';

  @override
  String get dailyBoardTitle => 'Kun maydoni';

  @override
  String get dailyBoardHow =>
      'Hamma uchun bir xil maydon va bir xil yem. Eng yaxshi oʻyiningiz hisoblanadi.';

  @override
  String get dailyBoardToday => 'Bugun';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n oʻyinchi',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'BUGUNGI ENG YAXSHI: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$total kishidan $rank-oʻrin';
  }

  @override
  String get dailyBoardSee => 'Reytingni koʻrish';

  @override
  String get dailyBoardNotPlayed => 'Bu yerda oʻyiningiz yoʻq';

  @override
  String get dailyBoardWaiting => 'Eng yaxshi oʻyiningiz hali yuborilmagan';

  @override
  String get dailyBoardEmpty => 'Bu maydonda hech kim oʻynamagan';
}
