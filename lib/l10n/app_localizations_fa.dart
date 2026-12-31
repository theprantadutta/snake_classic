// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get settingsSectionLanguage => 'زبان';

  @override
  String get languageSystemDefault => 'پیش‌فرض سیستم';

  @override
  String get languageSystemDefaultSubtitle => 'مطابق زبان دستگاه شما';

  @override
  String get commonCancel => 'لغو';

  @override
  String get mpOpponent => 'حریف';

  @override
  String get mpTimeUpDraw => 'وقت تمام شد — مساوی مساوی!';

  @override
  String get mpTimeUpYouWon => 'وقت تمام شد — امتیاز شما بیشتر بود.';

  @override
  String get mpTimeUpYouLost => 'وقت تمام شد — امتیاز حریف بیشتر بود.';

  @override
  String get mpMutualCrashDraw => 'هر دو مار برخورد کردند — مساوی!';

  @override
  String get mpMutualCrashYouWon =>
      'هر دو مار برخورد کردند — امتیاز شما برنده‌تان کرد.';

  @override
  String get mpMutualCrashYouLost =>
      'هر دو مار برخورد کردند — امتیاز حریف برنده‌اش کرد.';

  @override
  String get mpMatchCancelled => 'مسابقه لغو شد.';

  @override
  String get mpLastSnakeStanding =>
      'حریف برخورد کرد. آخرین مار بازمانده شمایید!';

  @override
  String get mpDeathWall => 'به دیوار خوردید.';

  @override
  String get mpDeathSelf => 'به خودتان خوردید.';

  @override
  String get mpDeathOpponent => 'به حریف خوردید.';

  @override
  String get mpDeathHeadOn => 'تصادف شاخ‌به‌شاخ!';

  @override
  String get mpDeathForfeit => 'قطعی طولانی شد — مسابقه را باختید.';

  @override
  String get mpBetterLuck => 'دفعه بعد جبران می‌کنید!';

  @override
  String get mpRewardProcessing => 'در حال ثبت جایزه…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '‎+$count سکه',
      one: '‎+$count سکه',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'از بازی خارج می‌شوید؟';

  @override
  String get mpLeaveGameBody => 'مسابقه روی سرور ادامه دارد — خروج یعنی باخت.';

  @override
  String get mpLeave => 'خروج';

  @override
  String get mpReconnecting => 'اتصال دوباره…';

  @override
  String get mpReconnectingBody => 'مسابقه هنوز روی سرور در جریان است.';

  @override
  String get mpGetReady => 'آماده شوید';

  @override
  String get mpDroppingIntoArena => 'در حال ورود به میدان…';

  @override
  String get mpWaitingPlayer => 'در انتظار…';

  @override
  String get mpOut => 'حذف';

  @override
  String get mpLength => 'طول';

  @override
  String get mpReconnectingInline => 'اتصال دوباره…';

  @override
  String get puSpeedBoost => 'شتاب';

  @override
  String get puInvincibility => 'شکست‌ناپذیری';

  @override
  String get puScoreMultiplier => 'ضریب امتیاز';

  @override
  String get puSlowMotion => 'اسلوموشن';

  @override
  String get homeNoAdReady =>
      'هنوز تبلیغی آماده نیست — چند ثانیه دیگر دوباره امتحان کنید.';

  @override
  String get homeFreeSpeedBoostTitle => 'شتاب رایگان';

  @override
  String get homeFreeSpeedBoostBody =>
      'یک تبلیغ کوتاه ببینید تا قدرت شتاب رایگان به تجهیزاتتان اضافه شود. 5 ثانیه پس از شروع بازی بعدی فعال می‌شود.';

  @override
  String get homeNotNow => 'الان نه';

  @override
  String get homeWatchAd => 'تماشای تبلیغ';

  @override
  String get homeFreeSpeedBoostAdded => 'شتاب رایگان به تجهیزات شما اضافه شد!';

  @override
  String get homeAdNotFinished =>
      'تبلیغ تمام نشد — برای گرفتن جایزه آن را تا آخر ببینید.';

  @override
  String get homeStartPlaying => 'شروع بازی';

  @override
  String get settingsSectionVisual => 'ظاهر';

  @override
  String get settingsSectionNotifications => 'اعلان‌ها';

  @override
  String get settingsSectionUserProfile => 'پروفایل کاربر';

  @override
  String get settingsSectionHelp => 'راهنما و آموزش';

  @override
  String get settingsSectionLegal => 'حقوقی';

  @override
  String get settingsSectionPremium => 'امکانات پریمیوم';

  @override
  String get settingsSnapMovement => 'حرکت پرشی';

  @override
  String get settingsSnapMovementSubtitle =>
      'حرکت خانه‌به‌خانه مثل نسخه اصلی. مار با فشردن دکمه فوری می‌پیچد.';

  @override
  String get gameTurnLeft => 'پیچیدن به چپ';

  @override
  String get gameTurnRight => 'پیچیدن به راست';

  @override
  String get gameTurnControls => 'دکمه‌های پیچیدن';

  @override
  String get gameJoystick => 'جویستیک';

  @override
  String get gameJoystickHint => 'برای هدایت بکشید';

  @override
  String get wtControlOptionsTitle => 'با کشیدن راحت نیستید؟';

  @override
  String get wtControlOptionsMsg =>
      'دکمه دوست دارید؟ بازی را متوقف کنید و دکمه‌های جهت، دو دکمه بزرگ پیچیدن یا جویستیک شناور را انتخاب کنید. اگر می‌خواهید هر پیچ همان لحظه انجام شود، حرکت پرشی را روشن کنید. همه این‌ها در تنظیمات ← کنترل‌ها هم هست.';

  @override
  String get insTurnButtons => 'دکمه‌های پیچیدن';

  @override
  String get insTurnButtonsDesc =>
      'دو دکمه بزرگ، هر گوشه یکی: پیچیدن به چپ، پیچیدن به راست. هیچ‌وقت دور نمی‌زند';

  @override
  String get insJoystick => 'استیک';

  @override
  String get insJoystickDesc =>
      'هر جای بخش کنترل را لمس کنید و به بالا، پایین، چپ یا راست بکشید';

  @override
  String get insSnap => 'حرکت پرشی';

  @override
  String get insSnapDesc =>
      'حرکت خانه‌به‌خانه مثل نسخه اصلی؛ مار با فشردن دکمه فوری می‌پیچد';

  @override
  String get settingsOnScreenControls => 'کنترل‌های روی صفحه';

  @override
  String get settingsOnScreenControlsDesc =>
      'دکمه‌های جهت، پیچیدن یا جویستیک — از چیدمان دکمه‌ها انتخاب کنید';

  @override
  String get settingsDPadPosition => 'جای دکمه‌های جهت';

  @override
  String get settingsDesktopControls => 'کنترل دسکتاپ/وب';

  @override
  String get settingsArrowKeys => 'کلیدهای جهت';

  @override
  String get settingsWasdKeys => 'کلیدهای WASD';

  @override
  String get settingsSpacebar => 'کلید فاصله';

  @override
  String get settingsMouseClick => 'کلیک ماوس';

  @override
  String get settingsChangeDirection => 'تغییر جهت';

  @override
  String get settingsPauseResume => 'توقف/ادامه بازی';

  @override
  String get settingsTouchControlsIfAvailable => 'کنترل لمسی (در صورت وجود)';

  @override
  String get settingsTouchControls => 'کنترل لمسی';

  @override
  String get settingsSwipeGestures => 'کشیدن انگشت';

  @override
  String get settingsTapScreen => 'لمس صفحه';

  @override
  String get settingsSwipeUp => 'کشیدن به بالا ↑';

  @override
  String get settingsSwipeDown => 'کشیدن به پایین ↓';

  @override
  String get settingsSwipeLeft => 'کشیدن به چپ ←';

  @override
  String get settingsSwipeRight => 'کشیدن به راست →';

  @override
  String get settingsMoveSnakeUp => 'حرکت مار به بالا';

  @override
  String get settingsMoveSnakeDown => 'حرکت مار به پایین';

  @override
  String get settingsMoveSnakeLeft => 'حرکت مار به چپ';

  @override
  String get settingsMoveSnakeRight => 'حرکت مار به راست';

  @override
  String get settingsGameModeLocked =>
      'برای تغییر حالت، اول بازی فعلی را تمام کنید';

  @override
  String get settingsEasyNote =>
      'در حالت آسان هم سکه، XP و دستاورد می‌گیرید — فقط رکوردها و جدول برترین‌ها ثبت نمی‌شوند.';

  @override
  String get settingsDifficultyLocked =>
      'برای تغییر سختی، اول بازی فعلی را تمام کنید.';

  @override
  String get settingsBoardSizeLocked =>
      'برای تغییر اندازه زمین، اول بازی فعلی را تمام کنید';

  @override
  String get settingsCrashFeedbackSubtitle => 'مدت نمایش توضیح برخورد';

  @override
  String get settingsScreenShake => 'لرزش صفحه';

  @override
  String get settingsScreenShakeSubtitle =>
      'لرزش صفحه هنگام برخورد و رویدادهای بازی';

  @override
  String get settingsBrowseThemes => 'دیدن تم‌ها';

  @override
  String get settingsSnakeTrail => 'جلوه دنباله مار';

  @override
  String get settingsSnakeTrailSubtitle => 'نمایش دنباله ذرات پشت سر مار';

  @override
  String get settingsSectionDisplay => 'نمایشگر';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'تا $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'در حال بررسی نمایشگر…';

  @override
  String get settingsDisplayCurrentCaption =>
      'نرخ نوسازی صفحه شما در همین لحظه.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'گوشی شما Snake Classic را روی $rate Hz نگه داشته است. برای نرخ بالاتر، نرخ نوسازی صفحه را در تنظیمات نمایشگر گوشی روی حالت بالا بگذارید.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'ذخیره باتری روشن است؛ تا خاموشش نکنید ممکن است نمایشگر روی نرخ معمولی بماند.';

  @override
  String get settingsDisplayThermalNote =>
      'دستگاه گرم شده است. شاید برای خنک شدن مدتی نرخ پایین‌تری داشته باشد که طبیعی است.';

  @override
  String get settingsDisplaySingleRateNote =>
      'این صفحه فقط یک نرخ نوسازی دارد، پس اینجا چیزی برای فعال کردن نیست. بازی همین حالا روی این دستگاه در روان‌ترین حالت ممکن است.';

  @override
  String get settingsDisplayFooter =>
      'بازی Snake Classic با 60 Hz اجرا می‌شود، مگر اینکه نرخ بالاتر را در «صدا و حس» روشن کنید. نرخ بالاتر روان‌تر است ولی باتری بیشتری مصرف می‌کند و صرفه‌جویی انرژی دستگاه همیشه در اولویت است.';

  @override
  String get settingsDisplaySupportedTitle => 'این نمایشگر';

  @override
  String get settingsNotifDailyReminder => 'یادآور روزانه';

  @override
  String get settingsNotifTournament => 'خبرهای تورنمنت';

  @override
  String get settingsNotifAchievement => 'دستاوردهای تازه';

  @override
  String get settingsNotifSocial => 'خبر دوستان';

  @override
  String get settingsNotifSpecialEvents => 'رویدادهای ویژه';

  @override
  String get settingsNotSet => 'تنظیم نشده';

  @override
  String get settingsUsername => 'نام کاربری';

  @override
  String get settingsGuestAccount => 'حساب مهمان';

  @override
  String get accountSwitchTitle => 'با حساب موجود وارد می‌شوید؟';

  @override
  String get accountSwitchBody =>
      'اگر با این حساب قبلاً Snake Classic بازی کرده باشید، پیشرفت همان حساب بازیابی می‌شود و همان برایتان می‌ماند. سکه‌ها، امتیازها و آمار این دستگاه منتقل نمی‌شوند.\n\nاگر می‌خواهید پیشرفت این دستگاه بماند، با حسابی وارد شوید که تا حالا با آن بازی نکرده‌اید.';

  @override
  String get accountSwitchConfirm => 'به هر حال وارد شو';

  @override
  String get settingsAuthenticatedAccount => 'حساب تأییدشده';

  @override
  String get accountNotBackedUpTitle => 'بدون پشتیبان';

  @override
  String get accountNotBackedUpBody =>
      'این پیشرفت فقط روی همین نصب است. وارد حساب شوید تا بعد از نصب دوباره یا روی گوشی جدید آن را پس بگیرید.';

  @override
  String get settingsChangeUsername => 'تغییر نام کاربری';

  @override
  String get settingsGuestSignInHint =>
      'برای حفظ پیشرفت و بازی با دوستان وارد شوید';

  @override
  String get settingsUsernameVisibleHint =>
      'نام کاربری شما برای دوستان و در جدول برترین‌ها دیده می‌شود';

  @override
  String get settingsReplayTutorial => 'مرور دوباره آموزش';

  @override
  String get settingsReplayTutorialSubtitle =>
      'معرفی صفحه اصلی یا آموزش بازی را دوباره ببینید';

  @override
  String get settingsAboutCredits => 'درباره و سازندگان';

  @override
  String get settingsAboutCreditsSubtitle => 'نسخه برنامه، سازندگان و پیوندها';

  @override
  String get settingsRateApp => 'امتیاز به بازی';

  @override
  String get settingsRateAppSubtitleIos =>
      'بازی را دوست دارید؟ در App Store نظر بدهید';

  @override
  String get settingsRateAppSubtitle =>
      'بازی را دوست دارید؟ برایمان نظر بنویسید!';

  @override
  String get settingsAdPrivacy => 'حریم خصوصی و تبلیغات';

  @override
  String get settingsAdPrivacySubtitle =>
      'مدیریت رضایت برای تبلیغات شخصی‌سازی‌شده';

  @override
  String get settingsAdPrivacyUnavailable =>
      'گزینه‌های حریم خصوصی تبلیغات فعلاً در دسترس نیست.';

  @override
  String get settingsReplayDialogTitle => 'مرور دوباره آموزش';

  @override
  String get settingsReplayDialogBody => 'کدام آموزش را دوباره می‌بینید؟';

  @override
  String get settingsHomeTour => 'معرفی صفحه اصلی';

  @override
  String get settingsGameTutorial => 'آموزش بازی';

  @override
  String get settingsPrivacyPolicyTitle => 'سیاست حریم خصوصی';

  @override
  String get settingsPrivacyPolicyButton => 'سیاست حریم خصوصی';

  @override
  String get settingsTermsTitle => 'شرایط استفاده';

  @override
  String get settingsTermsButton => 'شرایط استفاده';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'وجه هنگام تأیید خرید از حساب App Store شما کسر می‌شود. اشتراک به‌طور خودکار با همان قیمت و همان مدت تمدید می‌شود، مگر اینکه دست‌کم 24 ساعت پیش از پایان دوره جاری لغو شود. پس از خرید می‌توانید هر زمان اشتراک را در تنظیمات حساب خود مدیریت یا لغو کنید.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'وجه هنگام تأیید خرید از حساب Google Play شما کسر می‌شود. اشتراک به‌طور خودکار با همان قیمت و همان مدت تمدید می‌شود، مگر اینکه دست‌کم 24 ساعت پیش از پایان دوره جاری لغو شود. پس از خرید می‌توانید هر زمان اشتراک را در تنظیمات اشتراک‌های Google Play مدیریت یا لغو کنید.';

  @override
  String get legalTermsEulaLink => 'شرایط استفاده (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'تغییر نام کاربری';

  @override
  String get settingsCurrentLabel => 'فعلی:';

  @override
  String get settingsUsernameDialogBody =>
      'یک نام کاربری خاص انتخاب کنید که در بازی معرف شما باشد.';

  @override
  String get settingsEnterNewUsername => 'نام کاربری جدید را وارد کنید';

  @override
  String get settingsUsernameRules =>
      '• 3 تا 20 نویسه\n• شروع با یک حرف\n• فقط حروف، اعداد و زیرخط';

  @override
  String get settingsUsernameUpdateFailed => 'نام کاربری تغییر نکرد';

  @override
  String settingsUsernameUpdated(String name) {
    return 'نام کاربری به «$name» تغییر کرد';
  }

  @override
  String get settingsUpdate => 'به‌روزرسانی';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'وضعیت پریمیوم';

  @override
  String get settingsActiveSubscription => 'اشتراک فعال';

  @override
  String get settingsUnlockPremium => 'باز کردن امکانات پریمیوم';

  @override
  String settingsRenews(String date) {
    return 'تمدید: $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'ارتقا به Pro';

  @override
  String get settingsRestorePurchases => 'بازیابی خریدها';

  @override
  String get settingsPurchaseHistory => 'سابقه خرید';

  @override
  String get settingsSnakeCosmetics => 'ظاهر مار';

  @override
  String get settingsBattlePass => 'بتل‌پس';

  @override
  String settingsTier(int tier) {
    return 'پله $tier';
  }

  @override
  String get settingsRestoring => 'در حال بازیابی خریدها...';

  @override
  String get settingsRestored => 'خریدها بازیابی شدند!';

  @override
  String get settingsRestoreFailed =>
      'خریدها بازیابی نشدند. دوباره امتحان کنید.';

  @override
  String get settingsNoPurchases => 'خریدی پیدا نشد';

  @override
  String get settingsUnknown => 'نامشخص';

  @override
  String settingsStatusLine(String status) {
    return 'وضعیت: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'تاریخ: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'خرید #$number';
  }

  @override
  String get settingsDataParseError => 'خطا در خواندن داده‌ها';

  @override
  String get settingsClose => 'بستن';

  @override
  String get settingsHistoryLoadFailed => 'سابقه خرید بارگذاری نشد';

  @override
  String get settingsUnknownDate => 'تاریخ نامشخص';

  @override
  String get mpLobbyNoFriends =>
      'هنوز دوستی ندارید — از صفحه دوستان اضافه کنید!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'دعوت دوست به اتاق $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 دعوت برای $name فرستاده شد!';
  }

  @override
  String get mpLobbyInviteFailed => 'دعوت فرستاده نشد — دوباره امتحان کنید';

  @override
  String get mpLobbyOffline =>
      'آفلاین هستید. بازی چندنفره به اینترنت نیاز دارد.';

  @override
  String get mpLobbyGo => 'برو!';

  @override
  String get mpLobbyGetReady => 'آماده شوید!';

  @override
  String get mpLobbyRoomCodeCopied => 'کد اتاق کپی شد!';

  @override
  String get mpLobbyFinding => 'جستجو...';

  @override
  String get mpLobbySearching => 'در جستجوی بازیکن...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بازیکن',
      one: '$count بازیکن',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'جای شما در صف: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'اتصال قطع شد';

  @override
  String get mpLobbyConnectionLostBody =>
      'هنگام جستجو اتصال شما قطع شد.\nوای‌فای یا اینترنت همراه را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get mpLobbyTimedOutTitle => 'هنوز حریفی نیست';

  @override
  String get mpLobbyTimedOutBody =>
      'این جستجو بیش از حد طول کشید.\nدوباره امتحان کنید — معمولاً کمتر از یک دقیقه حریف پیدا می‌شود.';

  @override
  String get mpLobbyWaitingForConnection =>
      'اتصال قطع شد — در انتظار اتصال دوباره…';

  @override
  String get mpLobbyUnreachableTitle => 'حریف‌یابی در دسترس نیست';

  @override
  String get mpLobbyUnreachableBody =>
      'به سرور وصل نشدیم.\nاتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get mpLobbyGoBack => 'بازگشت';

  @override
  String get mpLobbyTryAgain => 'تلاش دوباره';

  @override
  String get mpLobbyJoinRoom => 'ورود به اتاق';

  @override
  String get mpLobbyEnterRoomCode => 'کد اتاق را وارد کنید';

  @override
  String get mpLobbyWaitingForPlayer => 'در انتظار بازیکن...';

  @override
  String get mpLobbyStartGame => 'شروع بازی';

  @override
  String get mpLobbyWaitingForHost => 'در انتظار شروع توسط میزبان...';

  @override
  String get mpLobbyReadyDone => 'آماده!';

  @override
  String get mpModeClassicDesc => 'نبرد مارها به سبک قدیم';

  @override
  String get mpModeSpeedDesc => 'سرعت کم‌کم بیشتر می‌شود';

  @override
  String get mpModeSurvivalDesc => 'آخرین مار بازمانده برنده است';

  @override
  String get mpModePowerUpDesc => 'همه‌جا پر از قدرت!';

  @override
  String get mpStatusWaiting => 'در انتظار';

  @override
  String get mpStatusReady => 'آماده';

  @override
  String get mpStatusPlaying => 'در بازی';

  @override
  String get mpStatusCrashed => 'برخورد کرد';

  @override
  String get mpStatusDisconnected => 'قطع شد';

  @override
  String get goNoAdAvailable => 'الان تبلیغی نیست، کمی بعد دوباره امتحان کنید';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 سکه‌ها دوبرابر شد — $count سکه اضافه!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 $count سکه جایزه برای تماشا!';
  }

  @override
  String goClaimedTotal(Object count) {
    return '$count سکه از چالش‌های روزانه گرفتید!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'امتیاز تورنمنت ثبت شد!';

  @override
  String get goRibbonTournamentFailed => 'امتیاز ثبت نشد — اتصال را بررسی کنید';

  @override
  String get goRibbonTournamentSubmitting => 'در حال ثبت امتیاز تورنمنت…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'تبلیغ کوتاه پیش از بازی بعدی · ‎+$count سکه';
  }

  @override
  String get goAdNoticeInterstitial =>
      'پیش از بازی بعدی یک تبلیغ کوتاه پخش می‌شود';

  @override
  String get adBreakStarting => 'شروع تبلیغ…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'سکه‌ها';

  @override
  String get storeTabThemes => 'تم‌ها';

  @override
  String get storeTabSkins => 'اسکین‌ها';

  @override
  String get storeTabTrails => 'دنباله';

  @override
  String get storeTabPowerUps => 'قدرت‌ها';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'جایزه ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'پیش از پایان Pro رایگان مشترک شوید';

  @override
  String get storeMonthly => 'ماهانه';

  @override
  String get storeYearly => 'سالانه';

  @override
  String get storePerMonth => '/ماه';

  @override
  String get storePerYear => '/سال';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days روز آزمایش رایگان';
  }

  @override
  String get storeStartFreeTrial => 'شروع آزمایش رایگان';

  @override
  String storePlanDisplayName(Object title) {
    return 'طرح $title';
  }

  @override
  String get storeVerifyingEllipsis => 'بررسی…';

  @override
  String get storeYoureOnFreePro => 'Pro رایگان دارید!';

  @override
  String get storeFreePro => 'Pro رایگان';

  @override
  String get storeProMonthly => 'Pro ماهانه';

  @override
  String get storeKeepPro => 'Pro را نگه دارید — اشتراک';

  @override
  String get storePromoBadge => 'پیشنهاد';

  @override
  String get storeEndingSoon => 'رو به پایان';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'پایان تا $days روز و $hours س';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'پایان تا $hours س و $minutes د';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'پایان تا $minutes دقیقه';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'شروع خرید $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'اشتراک در دسترس نیست. بعداً دوباره امتحان کنید.';

  @override
  String get storePurchaseFailed => 'خرید انجام نشد. دوباره امتحان کنید.';

  @override
  String get storePurchasePending =>
      'پرداخت در انتظار است. با تأیید فروشگاه، خرید شما باز می‌شود.';

  @override
  String get storeBuyCoins => 'خرید سکه مار';

  @override
  String get storeEarnFreeCoins => 'سکه رایگان بگیرید';

  @override
  String get storeEarnPlay => 'بازی کنید';

  @override
  String get storeEarnPlayReward => 'هر بازی 5 سکه';

  @override
  String get storeEarnDaily => 'ورود روزانه';

  @override
  String get storeEarnDailyReward => 'روزی 10 تا 50 سکه';

  @override
  String get storeEarnAchievements => 'دستاوردها';

  @override
  String get storeEarnAchievementsReward => '25 تا 100 سکه';

  @override
  String get storeEarnTournaments => 'تورنمنت‌ها';

  @override
  String get storeEarnTournamentsReward => 'بیش از 100 سکه';

  @override
  String get storePopularBadge => 'محبوب';

  @override
  String storeBuyItem(Object name) {
    return 'خرید $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '$coins را با $price می‌خرید؟';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'خرید - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'شروع خرید $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'محصول در دسترس نیست. بعداً دوباره امتحان کنید.';

  @override
  String get storeUnlockedWithPro => 'بازشده با Pro';

  @override
  String get storeIncludedWithPro => 'همراه با Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'با اشتراکتان همه تم‌های اینجا مال شماست.';

  @override
  String get storeProBannerThemesUpsell =>
      'با اشتراک Pro همه تم‌های اینجا باز می‌شود — بدون خرید جداگانه.';

  @override
  String get storeProBannerSkinsOwned =>
      'با اشتراکتان همه اسکین‌های اینجا مال شماست.';

  @override
  String get storeProBannerSkinsUpsell =>
      'با اشتراک Pro همه اسکین‌های اینجا باز می‌شود — بدون خرید جداگانه.';

  @override
  String get storeProBannerTrailsOwned =>
      'با اشتراکتان همه دنباله‌های اینجا مال شماست.';

  @override
  String get storeProBannerTrailsUpsell =>
      'با اشتراک Pro همه دنباله‌های اینجا باز می‌شود — بدون خرید جداگانه.';

  @override
  String get storePremiumThemes => 'تم‌های پریمیوم';

  @override
  String get storeFreeThemes => 'تم‌های رایگان';

  @override
  String get storeFreeThemesSubtitle =>
      'همیشه در دسترس — هر وقت خواستید برگردید.';

  @override
  String get storeAllThemesBundle => 'بسته همه تم‌ها';

  @override
  String get storeAllThemesBundleSubtitle => 'هر 6 تم پریمیوم · 33% صرفه‌جویی';

  @override
  String get storeRemoveAdsTitle => 'حذف تبلیغات';

  @override
  String get storeRemoveAdsSubtitle =>
      'یک‌بار خرید · بدون بنر و تبلیغ ناگهانی. تبلیغ‌های جایزه‌دار اختیاری می‌مانند.';

  @override
  String get storeRemoveAdsOwned => 'تبلیغات حذف شد';

  @override
  String get storePillVerifying => 'در حال بررسی';

  @override
  String get storePillOwned => 'مال شما';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'رایگان';

  @override
  String get storePillActive => 'فعال';

  @override
  String get storePillApply => 'استفاده';

  @override
  String get storeThemeDescClassic => 'همان ظاهر اصلی';

  @override
  String get storeThemeDescModern => 'تمیز و ساده';

  @override
  String get storeThemeDescNeon => 'شب‌های نئونی درخشان';

  @override
  String get storeThemeDescRetro => 'آرکید نئونی دهه 80';

  @override
  String get storeThemeDescSpace => 'آسمان پرستاره کیهان';

  @override
  String get storeThemeDescOcean => 'آبی اعماق دریا';

  @override
  String get storeThemeDescCyberpunk => 'فیروزه‌ای و صورتی برقی';

  @override
  String get storeThemeDescForest => 'جنگل زمردی پررنگ';

  @override
  String get storeThemeDescDesert => 'دره و سبز کاکتوسی';

  @override
  String get storeThemeDescCrystal => 'آبی یخی بلورین';

  @override
  String get storeThemeDescMiamiNights => 'غروب نئونی و شب‌های نخل‌دار';

  @override
  String get promoMiamiTitle => 'تم جدید';

  @override
  String promoMiamiBody(String date) {
    return 'بزرگ‌ترین عرضه بازی سال یک غروب درست‌وحسابی می‌خواهد. Miami Nights رسید: نئون، نخل و یک مار صورتی. تا $date برای همه رایگان است.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'مطمئنید؟ الان هیچ هزینه‌ای ندارد و تا $date می‌توانید با آن بازی کنید. بعد از آن فروشی می‌شود.';
  }

  @override
  String get promoMiamiSureYes => 'باشه، امتحان کنیم';

  @override
  String get promoMiamiSureNo => 'نه، ممنون';

  @override
  String get promoMiamiTry => 'امتحان رایگان';

  @override
  String promoSleightherBody(String date) {
    return 'برف، درخت کاج و ریسه‌های نورانی روی زمین بازی. Sleighther تا $date برای همه رایگان است و بعد می‌رود.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'تا $date برای همه رایگان';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return '$name را با $price باز می‌کنید؟';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'در حال بررسی خرید $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'این تم در دسترس نیست. بعداً دوباره امتحان کنید.';

  @override
  String get storeItemNotAvailable =>
      'این مورد در دسترس نیست. بعداً دوباره امتحان کنید.';

  @override
  String storeEquippedToast(Object name) {
    return '$name فعال شد';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return '$name را با $coins سکه برای همیشه باز می‌کنید؟';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name مال شما شد! فعال است.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return '$coins سکه دیگر لازم دارید.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'سکه‌های تازه شما هنوز در حال همگام‌سازی است. کمی بعد دوباره امتحان کنید.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'قیمت همین الان عوض شد. قیمت جدید را ببینید و دوباره امتحان کنید.';

  @override
  String get storeWeeklyPicks => 'منتخب این هفته';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'همین‌ها با همین قیمت برای همه. منتخب بعدی: $date.';
  }

  @override
  String get storeWeeklySale => 'حراج';

  @override
  String get storeCoinLadder => 'بیشتر با سکه';

  @override
  String coinGoalAffordable(String item) {
    return 'الان می‌توانید بخرید: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ تا $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'خرید با سکه به اینترنت نیاز دارد.';

  @override
  String get storePriceNoticeOfflineChip => 'آفلاین';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'آفلاین هستید. برای خرید به اینترنت نیاز دارید.';

  @override
  String get storeOfflineUsdNotice =>
      'آفلاین هستید، پس قیمت‌ها به دلار آمریکا نشان داده می‌شوند و شاید با قیمت منطقه شما فرق کنند. برای خرید به اینترنت نیاز دارید.';

  @override
  String get storeUsdPricesNotice =>
      'قیمت‌های فروشگاه بارگذاری نشد، پس قیمت‌ها به دلار آمریکا نشان داده می‌شوند و شاید با قیمت منطقه شما فرق کنند.';

  @override
  String get storePurchaseNeedsConnection =>
      'الان به فروشگاه دسترسی نداریم. اینترنت خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get storeCoinCosmeticBusy =>
      'فروشگاه شلوغ است. چیزی کم نشد؛ دوباره امتحان کنید.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'این مورد را فعلاً نمی‌شود با سکه خرید.';

  @override
  String get dbItemSpeedBoost => 'شتاب';

  @override
  String get dbItemXpBoost => 'XP فصل ‎×2 · 24 ساعت';

  @override
  String get dbItemThemeDay => 'تم پریمیوم · 1 روز';

  @override
  String get storeTrialStart => '1 روز امتحان · 2 تبلیغ';

  @override
  String get storeTrialOneLeft => '1 روز امتحان · 1 تبلیغ دیگر';

  @override
  String get storeTrialHalfToast =>
      'یک تبلیغ دیگر ببینید تا یک روز مال شما باشد.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name تا 24 ساعت مال شماست!';
  }

  @override
  String get storePreview => 'پیش‌نمایش';

  @override
  String get storePreviewTitle => 'پیش‌نمایش';

  @override
  String get storePreviewInGame => 'در بازی';

  @override
  String get storePreviewHome => 'خانه';

  @override
  String get storePreviewNote =>
      'فقط یک نگاه است. تا نخرید یا فعالش نکنید چیزی عوض نمی‌شود.';

  @override
  String storeTrialAgainIn(int days) {
    return 'امتحان دوباره تا $days روز';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'تا $hours ساعت دیگر مال شماست · بخرید تا بماند';
  }

  @override
  String bpXpBoostActive(int hours) {
    return 'XP ‎×2 · $hours ساعت مانده';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 شتاب رایگان به موجودی شما اضافه شد!';

  @override
  String get storeWatchAdTitle => 'تبلیغ ببینید — شتاب رایگان بگیرید';

  @override
  String get storeWatchAdReady => '1 شتاب به تجهیزات شما اضافه می‌کند';

  @override
  String get storeWatchAdNotReady => 'الان تبلیغی در دسترس نیست';

  @override
  String get puSpeedBoostDesc =>
      'مار سریع‌تر و امتیاز 2× به مدت 9 ثانیه (در تورنمنت بدون امتیاز اضافه).';

  @override
  String get puInvincibilityDesc => '8 ثانیه از دیوارها و خودتان رد شوید.';

  @override
  String get puScoreMultiplierDesc => '13 ثانیه امتیاز دوبرابر.';

  @override
  String get puSlowMotionDesc =>
      'بازی را برای دقت بیشتر آهسته می‌کند (10 ثانیه).';

  @override
  String get puMagnet => 'آهنربا';

  @override
  String get puMagnetDesc =>
      'خوراکی‌های نزدیک را به دهانتان می‌کشد (10 ثانیه).';

  @override
  String get puRewind => 'بازگشت زمان';

  @override
  String get puRewindDesc =>
      'تا برخورد نگهش می‌دارید، بعد شما را 2 ثانیه به عقب می‌برد. هر دور یک بار.';

  @override
  String get storePowerUpsInfo =>
      'با سکه بخرید و پیش از هر دور یکی را از «تجهیزات» در صفحه آماده‌سازی انتخاب کنید — 5 ثانیه پس از شروع فعال می‌شود.';

  @override
  String get storePowerUps => 'قدرت‌ها';

  @override
  String get storePowerUpBundles => 'بسته‌های قدرت';

  @override
  String get storeBundlesSubtitle => 'چند نوع قدرت را با تخفیف باز کنید.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'سکه کافی نیست!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return '1 $name را با $cost سکه می‌خرید؟';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'خرید - $cost سکه';
  }

  @override
  String get storePurchaseFailedRetry => 'خرید انجام نشد. دوباره امتحان کنید.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name به تجهیزات اضافه شد!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count سکه';
  }

  @override
  String get storeBuyUpper => 'خرید';

  @override
  String get storeNeedCoins => 'سکه لازم است';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name باز شد!';
  }

  @override
  String get modeClassic => 'کلاسیک';

  @override
  String get modeZen => 'حالت ذن';

  @override
  String get modeSpeedChallenge => 'چالش سرعت';

  @override
  String get modeMultiFood => 'چند خوراکی';

  @override
  String get modeSurvival => 'بقا';

  @override
  String get modeTimeAttack => 'نبرد با زمان';

  @override
  String get modePowerUpMadness => 'جنون قدرت‌ها';

  @override
  String get modePerfectGame => 'بازی بی‌نقص';

  @override
  String get modeClassicDesc => 'بازی مار کلاسیک با دیوار';

  @override
  String get modeZenDesc => 'بدون دیوار - مار از آن سوی صفحه برمی‌گردد';

  @override
  String get modeSpeedChallengeDesc => 'سرعت خیلی زود بالا می‌رود؛ چالش واقعی';

  @override
  String get modeMultiFoodDesc => 'چند خوراکی هم‌زمان روی زمین';

  @override
  String get modeSurvivalDesc => 'با جان محدود تا می‌توانید دوام بیاورید';

  @override
  String get modeTimeAttackDesc => 'در زمان محدود تا می‌توانید امتیاز بگیرید';

  @override
  String get modePowerUpMadnessDesc =>
      'قدرت‌ها خیلی بیشتر ظاهر می‌شوند — به آشوب خوش آمدید';

  @override
  String get modePerfectGameDesc =>
      'از رد خودتان نگذرید. یک قدم روی خانه تکراری یعنی پایان.';

  @override
  String get diffEasy => 'آسان';

  @override
  String get diffNormal => 'معمولی';

  @override
  String get diffHard => 'سخت';

  @override
  String get diffEasyDesc =>
      'شروع با مار آهسته‌تر. امتیازها در جدول برترین‌ها ثبت نمی‌شود.';

  @override
  String get diffNormalDesc => 'سرعت اصلی Snake Classic.';

  @override
  String get diffHardDesc => 'تند شروع می‌شود و تندتر هم می‌شود.';

  @override
  String get themeClassic => 'کلاسیک';

  @override
  String get themeModern => 'مدرن';

  @override
  String get themeNeon => 'نئون';

  @override
  String get themeRetro => 'رترو';

  @override
  String get themeSpace => 'فضا';

  @override
  String get themeOcean => 'دریا';

  @override
  String get themeCyberpunk => 'سایبرپانک';

  @override
  String get themeForest => 'جنگل';

  @override
  String get themeDesert => 'صحرا';

  @override
  String get themeCrystal => 'کریستال';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'تم زمستانی محدود: بارش برف و ریسه‌های نورانی';

  @override
  String get sleightherNotifTitle => 'تم Sleighther رسید ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'یک تم زمستانی رایگان، فقط تا $date. برای امتحان لمس کنید.';
  }

  @override
  String get dpadLeft => 'چپ';

  @override
  String get dpadCenter => 'وسط';

  @override
  String get dpadRight => 'راست';

  @override
  String get mpModeClassicBattle => 'نبرد کلاسیک';

  @override
  String get mpModeSpeedRun => 'دور سرعتی';

  @override
  String get mpModeSurvivalMode => 'حالت بقا';

  @override
  String get mpModePowerUpMadnessName => 'جنون قدرت‌ها';

  @override
  String get commonClose => 'بستن';

  @override
  String get commonRetry => 'تلاش دوباره';

  @override
  String get pfSigningOut => 'در حال خروج...';

  @override
  String get pfStatistics => 'آمار';

  @override
  String get pfReplays => 'بازپخش‌ها';

  @override
  String get pfLoadingStats => 'در حال بارگذاری آمار...';

  @override
  String get pfPowerUps => 'قدرت‌ها';

  @override
  String get pfUpgradeTitle => 'ارتقا به حساب Google';

  @override
  String get pfUpgradeSubtitle =>
      'پیشرفتتان را ذخیره و بین دستگاه‌ها همگام کنید';

  @override
  String get pfBenefitSync => 'همگام‌سازی پیشرفت';

  @override
  String get pfBenefitSyncSub => 'بین دستگاه‌ها';

  @override
  String get pfBenefitLeaderboards => 'جدول برترین‌های جهان';

  @override
  String get pfBenefitLeaderboardsSub => 'رقابت با همه دنیا';

  @override
  String get pfBenefitSocial => 'دوستان';

  @override
  String get pfBenefitSocialSub => 'ارتباط با دیگران';

  @override
  String get pfSignInGoogle => 'ورود با Google';

  @override
  String get pfSignInApple => 'ورود با Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بازپخش ذخیره‌شده',
      one: '$count بازپخش ذخیره‌شده',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'مدیریت حساب';

  @override
  String get pfSignOut => 'خروج از حساب';

  @override
  String get pfDeleteAccount => 'حذف حساب';

  @override
  String get pfDangerZone => 'منطقه خطر';

  @override
  String get pfDangerZoneNote =>
      'حساب و پیشرفت شما برای همیشه حذف می‌شود. این کار برگشت‌پذیر نیست.';

  @override
  String get pfAppleUpgradeSuccess => 'حساب شما به حساب Apple ارتقا یافت! 🎉';

  @override
  String get pfAppleIdInUse =>
      'این Apple ID از قبل حساب دارد. از حساب خارج شوید و بعد با Apple وارد شوید.';

  @override
  String get pfUpgradeFailed => 'ارتقای حساب انجام نشد. دوباره امتحان کنید.';

  @override
  String get pfUpgradeError => 'هنگام ارتقای حساب خطایی رخ داد.';

  @override
  String get pfGoogleUpgradeSuccess => 'حساب شما به حساب Google ارتقا یافت! 🎉';

  @override
  String get pfDeleteAccountTitle => 'حساب حذف شود؟';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'حساب شما و هر چه به آن وصل است برای همیشه حذف می‌شود:\n\n• رکوردها و آمار\n• سکه‌ها و موارد خریداری‌شده\n• تم‌ها، اسکین‌ها، دنباله‌ها و قدرت‌ها\n• پیشرفت بتل‌پس و چالش‌ها\n• جایگاه در جدول برترین‌ها و دوستان\n\nاین کار برگشت‌پذیر نیست. اشتراک‌های فعال را باید جداگانه در تنظیمات $storeName لغو کنید.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'فروشگاه برنامه دستگاه';

  @override
  String get pfAccountDeleted => 'حساب شما برای همیشه حذف شد.';

  @override
  String get pfDeleteFailed =>
      'حساب شما حذف نشد. اتصال خود را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get pfDeleteForever => 'حذف برای همیشه';

  @override
  String get pfSignOutBody =>
      'مطمئنید که می‌خواهید از حساب خارج شوید؟\n\nاگر با Google وارد شده باشید، پیشرفتتان ذخیره می‌ماند.';

  @override
  String get pfSignedOut => 'از حساب خارج شدید 👋';

  @override
  String get stLoading => 'در حال بارگذاری آمار...';

  @override
  String get stPerformanceOverview => 'نگاه کلی به عملکرد';

  @override
  String get stTotalGames => 'کل بازی‌ها';

  @override
  String get stWinStreak => 'بردهای پیاپی';

  @override
  String get stGameActivity => 'فعالیت بازی';

  @override
  String get stLongestGame => 'طولانی‌ترین بازی';

  @override
  String get stHighestLevel => 'بالاترین سطح';

  @override
  String get stPerfectGames => 'بازی‌های بی‌نقص';

  @override
  String get stFoodPowerUps => 'خوراکی و قدرت‌ها';

  @override
  String get stPowerUpsUsed => 'قدرت‌های استفاده‌شده';

  @override
  String get stFavoriteFood => 'خوراکی محبوب';

  @override
  String get stFavoritePowerUp => 'قدرت محبوب';

  @override
  String get stPerformanceTrends => 'روند عملکرد';

  @override
  String get stOverallTrend => 'روند کلی';

  @override
  String get stRecentAverage => 'میانگین اخیر';

  @override
  String get stBestRecent => 'بهترین اخیر';

  @override
  String get stConsistency => 'ثبات';

  @override
  String get stPlayPatterns => 'الگوی بازی (7 روز گذشته)';

  @override
  String get stWeeklyTime => 'زمان هفتگی';

  @override
  String get stMostActiveDay => 'فعال‌ترین روز';

  @override
  String get stDailyActivity => 'فعالیت روزانه';

  @override
  String get stAchievementProgress => 'پیشرفت دستاوردها';

  @override
  String get stResetStatistics => 'پاک کردن آمار';

  @override
  String get stResetTitle => 'آمار پاک شود؟';

  @override
  String get stResetBody =>
      'همه آمار بازی شما برای همیشه پاک می‌شود. این کار برگشت‌پذیر نیست.';

  @override
  String get stReset => 'پاک کردن';

  @override
  String get stNA => '—';

  @override
  String get stExcellent => 'عالی';

  @override
  String get stGood => 'خوب';

  @override
  String get stFair => 'متوسط';

  @override
  String get stPoor => 'ضعیف';

  @override
  String get stNone => 'هیچ';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بازی آخر',
      one: '$count بازی آخر',
    );
    return 'پیشرفت ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent کامل';
  }

  @override
  String get stInsights => 'تحلیل عملکرد';

  @override
  String get stInsightPlayMore =>
      'بیشتر بازی کنید تا تحلیل عملکردتان را ببینید!';

  @override
  String get stInsightImproving => 'آفرین! عملکرد شما رو به رشد است.';

  @override
  String get stInsightAboveAverage =>
      'بازی‌های اخیرتان خیلی بهتر از میانگین شماست.';

  @override
  String get stInsightDeclined =>
      'عملکردتان این اواخر افت کرده است. کمی بیشتر تمرین کنید.';

  @override
  String get stInsightPractice =>
      'حواستان به برخوردها باشد و حرکت‌ها را از قبل بچینید.';

  @override
  String get stInsightStable => 'عملکردتان ثابت است. خودتان را به چالش بکشید!';

  @override
  String get stInsightPotential =>
      'توان رکوردهای بالا را دارید - روی ثباتتان کار کنید.';

  @override
  String get stInsightSolid => 'در بازی‌های اخیر عملکرد خوبی داشته‌اید.';

  @override
  String get frTitle => 'دوستان';

  @override
  String get frBlockedUsers => 'کاربران مسدود';

  @override
  String get frSearchHint => 'جستجو با نام یا ایمیل...';

  @override
  String get frSearching => 'در جستجو...';

  @override
  String get frSearchTitle => 'جستجوی دوستان';

  @override
  String get frSearchSubtitle => 'برای یافتن دوستان نام یا ایمیل بنویسید';

  @override
  String get frNoUsersFound => 'کاربری پیدا نشد';

  @override
  String get frNoUsersFoundSub => 'نام یا ایمیل دیگری را امتحان کنید';

  @override
  String get frRequests => 'درخواست‌ها';

  @override
  String get frSearch => 'جستجو';

  @override
  String get frNoCacheYet => 'هنوز ذخیره نشده';

  @override
  String frUpdatedAgo(Object ago) {
    return 'به‌روز: $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · تازه نشد، برای تلاش دوباره لمس کنید';
  }

  @override
  String get frJustNow => 'همین حالا';

  @override
  String frSecondsAgo(Object count) {
    return '$count ث پیش';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count د پیش';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count س پیش';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count روز پیش';
  }

  @override
  String get frLoadingFriends => 'بارگذاری دوستان...';

  @override
  String get frNoFriendsYet => 'هنوز دوستی ندارید';

  @override
  String get frNoFriendsSub => 'کاربران را جستجو و به دوستان اضافه کنید!';

  @override
  String get frNoRequests => 'درخواست دوستی ندارید';

  @override
  String get frNoRequestsSub => 'درخواست‌های دوستی اینجا می‌آیند';

  @override
  String get frChallengeMenu => 'دعوت به مسابقه';

  @override
  String get frViewProfile => 'دیدن پروفایل';

  @override
  String get frRemoveFriend => 'حذف از دوستان';

  @override
  String get frBlockUser => 'مسدود کردن کاربر';

  @override
  String frReceivedHeader(Object count) {
    return 'دریافتی ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'فرستاده‌شده ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بازی',
      one: '$count بازی',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'ارسال: $date';
  }

  @override
  String get frPending => 'در انتظار';

  @override
  String get frCancelRequest => 'لغو درخواست';

  @override
  String get frReject => 'رد';

  @override
  String get frAccept => 'پذیرفتن';

  @override
  String get frAlreadyFriends => '✓ دوست';

  @override
  String get frAddFriend => 'افزودن';

  @override
  String get frSendRequestFailed =>
      'درخواست دوستی فرستاده نشد — اتصال را بررسی و دوباره امتحان کنید';

  @override
  String get frAcceptFailed =>
      'درخواست پذیرفته نشد — اتصال را بررسی و دوباره امتحان کنید';

  @override
  String get frRejectFailed =>
      'درخواست رد نشد — اتصال را بررسی و دوباره امتحان کنید';

  @override
  String get frCancelFailed =>
      'درخواست لغو نشد — اتصال را بررسی و دوباره امتحان کنید';

  @override
  String get frBlockFailed =>
      'این کاربر مسدود نشد — اتصال را بررسی و دوباره امتحان کنید';

  @override
  String get frSignInSocial =>
      'برای افزودن دوستان و امکانات اجتماعی وارد حساب شوید';

  @override
  String get frRequestSent => 'درخواست دوستی فرستاده شد!';

  @override
  String get frRequestAccepted => 'درخواست دوستی پذیرفته شد!';

  @override
  String get frRequestRejected => 'درخواست دوستی رد شد';

  @override
  String get frRequestCancelled => 'درخواست دوستی لغو شد';

  @override
  String frChallengeSent(Object name) {
    return '🎮 $name به مسابقه دعوت شد!';
  }

  @override
  String get frChallengeFailed =>
      'دعوت به مسابقه فرستاده نشد — دوباره امتحان کنید';

  @override
  String frBlocked(Object name) {
    return '$name مسدود شد';
  }

  @override
  String frUnblocked(Object name) {
    return '$name رفع مسدودی شد';
  }

  @override
  String get frUnblockFailed => 'رفع مسدودی انجام نشد — دوباره امتحان کنید';

  @override
  String frRemoved(Object name) {
    return '$name از دوستان حذف شد';
  }

  @override
  String frBlockTitle(Object name) {
    return '$name مسدود شود؟';
  }

  @override
  String get frBlockBody =>
      'این کاربر از دوستانتان حذف می‌شود و نمی‌تواند به شما درخواست دوستی یا دعوت به مسابقه بفرستد. به او خبر داده نمی‌شود.';

  @override
  String get frBlock => 'مسدود کردن';

  @override
  String get frNoBlocked => 'کسی را مسدود نکرده‌اید.';

  @override
  String get frUnblock => 'رفع مسدودی';

  @override
  String frHighScoreLine(Object score) {
    return 'رکورد: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'کل بازی‌ها: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'سطح: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'وضعیت: «$status»';
  }

  @override
  String frRemoveBody(Object name) {
    return '$name از فهرست دوستان حذف شود؟';
  }

  @override
  String get frRemove => 'حذف';

  @override
  String get frLeaderboardSubtitle => 'با دوستانتان رقابت کنید';

  @override
  String get frLoadingLeaderboard => 'بارگذاری جدول برترین‌ها...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'دوستانتان را اضافه کنید تا جدول خصوصی‌تان را ببینید!';

  @override
  String get frAddFriends => 'افزودن دوستان';

  @override
  String get tnTitle => 'تورنمنت‌ها';

  @override
  String get tnActive => 'فعال';

  @override
  String get tnHistory => 'سابقه';

  @override
  String get tnMyStats => 'آمار من';

  @override
  String get tnLoading => 'بارگذاری تورنمنت‌ها...';

  @override
  String get tnNoActive => 'تورنمنت فعالی نیست';

  @override
  String get tnNoActiveSub => 'بعداً برای تورنمنت‌های جدید سر بزنید!';

  @override
  String get tnNoHistory => 'سابقه تورنمنت ندارید';

  @override
  String get tnNoHistorySub =>
      'در تورنمنت‌ها شرکت کنید تا سابقه‌تان را ببینید!';

  @override
  String get tnNoStats => 'آمار تورنمنت ندارید';

  @override
  String get tnNoStatsSub => 'به تورنمنت‌ها بپیوندید تا پیشرفتتان ثبت شود!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max بازیکن';
  }

  @override
  String get tnJoined => 'پیوستید';

  @override
  String tnBestScoreChip(Object score) {
    return 'بهترین: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'رتبه $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جایزه آماده',
      one: '$count جایزه آماده',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'دیدن جزئیات ←';

  @override
  String get tnOverviewCard => 'نگاه کلی به تورنمنت';

  @override
  String get tnWins => 'بردها';

  @override
  String get tnTopThree => 'بین 3 نفر اول';

  @override
  String get tnBestScore => 'بهترین امتیاز';

  @override
  String get tnDetailedStats => 'آمار کامل';

  @override
  String get tnTotalAttempts => 'کل تلاش‌ها';

  @override
  String get tnWinRate => 'درصد برد';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'میانگین عملکرد';

  @override
  String tnTopPercent(Object percent) {
    return '$percent% برتر';
  }

  @override
  String get tnNotFound => 'تورنمنت پیدا نشد';

  @override
  String get tnLoadFailed => 'تورنمنت بارگذاری نشد';

  @override
  String get tnLoadingTournament => 'بارگذاری تورنمنت...';

  @override
  String get tnGoBack => 'بازگشت';

  @override
  String get tnParticipating => 'شما شرکت کرده‌اید!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'بهترین امتیاز: $score • تلاش‌ها: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'رتبه $rank';
  }

  @override
  String get tnOverview => 'نگاه کلی';

  @override
  String get tnLeaderboard => 'برترین‌ها';

  @override
  String get tnRules => 'قوانین';

  @override
  String get tnLeaderboardFailed => 'جدول برترین‌ها بارگذاری نشد';

  @override
  String get tnCheckConnection => 'اتصال را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get tnNoParticipants => 'هنوز کسی شرکت نکرده';

  @override
  String get tnBeFirst => 'اولین نفر باشید!';

  @override
  String get tnDescription => 'توضیحات';

  @override
  String get tnRewards => 'جایزه‌ها';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تلاش',
      one: '$count تلاش',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'قوانین تورنمنت';

  @override
  String get tnScoringSystem => 'روش امتیازدهی';

  @override
  String get tnScoringBody =>
      'بالاترین امتیاز شما در زمان تورنمنت برای رتبه‌بندی نهایی حساب می‌شود. برای بهتر کردن امتیازتان می‌توانید چند بار بازی کنید.';

  @override
  String get tnJoining => 'در حال ورود…';

  @override
  String get tnJoin => 'ورود به تورنمنت';

  @override
  String get tnPlayNow => 'شروع بازی';

  @override
  String get tnProUnlimited => 'Pro · ورودی نامحدود';

  @override
  String tnEntriesRemaining(Object count) {
    return 'ورودی باقی‌مانده: $count';
  }

  @override
  String get tnNoEntries => 'ورودی ندارید — برای خرید، «ورود» را بزنید';

  @override
  String tnStarts(Object time) {
    return 'شروع: $time';
  }

  @override
  String get tnRule1 => 'برای ثبت امتیاز، در زمان تورنمنت بازی کنید';

  @override
  String get tnRule2 =>
      'چند بار بازی آزاد است - فقط بالاترین امتیاز حساب می‌شود';

  @override
  String get tnRule3 => 'برای شرکت باید وارد حساب شده باشید';

  @override
  String get tnRule4 => 'رتبه‌های نهایی در پایان تورنمنت مشخص می‌شود';

  @override
  String get tnRuleSpeed => 'با هر 10 امتیاز، سرعت بازی به‌سرعت بالا می‌رود';

  @override
  String get tnRuleSurvival =>
      'امتیاز به زمان بقا بستگی دارد، نه خوراکی خورده‌شده';

  @override
  String get tnRuleNoWalls =>
      'مار به‌جای برخورد با دیوار از آن سوی صفحه برمی‌گردد';

  @override
  String get tnRulePowerUps => 'هر 5 ثانیه یک قدرت ظاهر می‌شود';

  @override
  String get tnRulePerfect => 'هر برخوردی بازی را فوری تمام می‌کند';

  @override
  String get tnRuleClassic => 'قوانین معمول بازی مار';

  @override
  String get tnJoinSuccess => 'به تورنمنت پیوستید!';

  @override
  String get tnJoinFailed => 'ورود به تورنمنت انجام نشد';

  @override
  String get tnJoinError => 'خطا در ورود به تورنمنت';

  @override
  String get tnTierBronze => 'برنز';

  @override
  String get tnTierSilver => 'نقره';

  @override
  String get tnTierGold => 'طلا';

  @override
  String get tnEntryRequired => 'ورودی لازم است';

  @override
  String tnEntryNeeded(Object tier) {
    return 'برای شرکت در این تورنمنت یک ورودی $tier لازم دارید.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'ورودی‌های $tier شما: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'مشترکان Pro ورود نامحدود به تورنمنت‌ها دارند.';

  @override
  String get tnFreeBronzeAdded => '🎉 ورودی برنز رایگان اضافه شد!';

  @override
  String get tnFreeEntryAd => 'ورودی رایگان (تبلیغ)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'خرید ورودی $tier - $price';
  }

  @override
  String get acLocked => 'قفل';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% کامل';
  }

  @override
  String get acEmpty => 'اینجا دستاوردی نیست';

  @override
  String acXpReward(Object xp) {
    return '‎+$xp XP';
  }

  @override
  String get rpRecent => 'اخیر';

  @override
  String get rpBest => 'بهترین';

  @override
  String get rpCrashes => 'برخوردها';

  @override
  String get rpLoading => 'بارگذاری بازپخش‌ها...';

  @override
  String get rpNoRecent => 'بازپخش تازه‌ای نیست';

  @override
  String get rpNoBest => 'بازپخش رکوردی نیست';

  @override
  String get rpNoCrashes => 'بازپخش برخوردی نیست';

  @override
  String get rpEmptySub => 'چند دست بازی کنید تا بازپخش ساخته شود!';

  @override
  String get rpScore => 'امتیاز';

  @override
  String get rpDuration => 'مدت';

  @override
  String get rpFood => 'خوراکی';

  @override
  String get rpFrames => 'فریم‌ها';

  @override
  String get rpMaxLength => 'بیشترین طول';

  @override
  String get rpWatch => 'تماشا';

  @override
  String get rpYesterday => 'دیروز';

  @override
  String get rpDeleteTitle => 'حذف بازپخش';

  @override
  String rpDeleteBody(Object date) {
    return 'بازپخش $date حذف شود؟';
  }

  @override
  String get rpDelete => 'حذف';

  @override
  String get rpDeleted => 'بازپخش حذف شد';

  @override
  String get rpDeleteFailed => 'بازپخش حذف نشد';

  @override
  String get lbWeeklySub =>
      'رتبه‌بندی با بهترین امتیاز یک بازی در این هفته (یکشنبه از نو)';

  @override
  String get lbLoadingGlobal => 'بارگذاری جدول جهانی...';

  @override
  String get lbLoadingWeekly => 'بارگذاری جدول هفتگی...';

  @override
  String get lbNoScores => 'هنوز امتیازی نیست';

  @override
  String get lbNoWeekly => 'هنوز امتیاز هفتگی نیست';

  @override
  String get lbPlayThisWeek => 'این هفته بازی کنید تا اینجا دیده شوید!';

  @override
  String get lbAnonymous => 'ناشناس';

  @override
  String get lbPts => 'پوئن';

  @override
  String bpClaimedToast(Object name) {
    return '$name دریافت شد!';
  }

  @override
  String get bpLoading => 'بارگذاری بتل‌پس...';

  @override
  String get bpXpEarned => '50 XP بتل‌پس گرفتید!';

  @override
  String bpHoursLeft(Object hours) {
    return '$hours ساعت مانده';
  }

  @override
  String get bpSeasonCompleteUpper => 'فصل کامل شد';

  @override
  String get bpSeasonCosmicSerpent => 'فصل مار کیهانی';

  @override
  String get bpUnlockedEverything => 'همه پله‌های این فصل را باز کرده‌اید.';

  @override
  String bpTierN(Object tier) {
    return 'پله $tier';
  }

  @override
  String get bpUnlockWithPro => 'باز کردن با Pro';

  @override
  String get bpAvailableNow => 'همین حالا آماده';

  @override
  String bpTierAbbrev(Object tier) {
    return 'پ$tier';
  }

  @override
  String get bpClaim => 'دریافت';

  @override
  String get bpPremiumWaiting => 'جایزه‌های پریمیوم منتظر شماست';

  @override
  String get bpSubscribeToClaim => 'برای دریافت، مشترک Pro شوید.';

  @override
  String get bpHideTiers => 'پنهان کردن پله‌ها';

  @override
  String bpViewAllTiers(Object count) {
    return 'دیدن هر $count پله';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'پله $tier';
  }

  @override
  String get bpUnlocked => 'باز شد';

  @override
  String bpReachTier(Object tier) {
    return 'برای باز شدن به پله $tier برسید';
  }

  @override
  String get bpBetweenSeasons => 'بین دو فصل';

  @override
  String get bpNoSeasonBody =>
      'الان بتل‌پسی فعال نیست — فصل بعد خودکار شروع می‌شود. به‌زودی سر بزنید.';

  @override
  String get bpCheckNewSeason => 'بررسی فصل جدید';

  @override
  String get pbActiveSub => 'به همه امکانات پریمیوم دسترسی دارید';

  @override
  String get pbYourPlan => 'طرح شما';

  @override
  String get pbPlanMonthly => 'ماهانه';

  @override
  String get pbPlanYearly => 'سالانه';

  @override
  String pbRenewsOn(Object date) {
    return 'تمدید: $date';
  }

  @override
  String get pbSwitchToYearly => 'تغییر به سالانه';

  @override
  String get pbSwitchToMonthly => 'تغییر به ماهانه';

  @override
  String get pbSwitchToYearlyBlurb =>
      'از امروز شروع می‌شود. باقی این ماه به حسابتان منظور می‌شود و یک سال از 12 ماه ارزان‌تر است.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'با پایان سال پرداخت‌شده شروع می‌شود. امروز چیزی کسر نمی‌شود.';

  @override
  String get pbManageSubscription => 'مدیریت اشتراک';

  @override
  String get pbManageBlurb => 'لغو یا تغییر روش پرداخت در فروشگاه';

  @override
  String get pbSwitchedToYearly => 'طرح سالانه شد';

  @override
  String get pbSwitchedToMonthly => 'طرح ماهانه با پایان این دوره شروع می‌شود';

  @override
  String get pbAllUnlocked => 'همه موارد زیر مال شماست';

  @override
  String get pbFeatLucky => 'شکارچی خوش‌شانس — خوراکی ویژه بیشتر';

  @override
  String get pbFeatLuckyDesc =>
      'در هر بازی 50% شانس بیشتر برای ظاهر شدن خوراکی ویژه و کمیاب 50 امتیازی';

  @override
  String get pbFeatPowerUps => 'قدرت‌های بیشتر در بازی';

  @override
  String get pbFeatPowerUpsDesc =>
      'قدرت‌ها حین بازی 30% بیشتر روی زمین ظاهر می‌شوند';

  @override
  String get pbFeatTournament => 'تورنمنت‌ها';

  @override
  String get pbFeatTournamentDesc =>
      'تا وقتی Pro هستید ورود به همه تورنمنت‌ها رایگان است، به‌علاوه یک ورودی برنز، نقره و طلا در هر دوره پرداخت که برایتان می‌ماند';

  @override
  String get pbNotAvailable => 'اشتراک پریمیوم در دسترس نیست';

  @override
  String get eaTitleSignIn => 'ورود با ایمیل';

  @override
  String get eaExplainer =>
      'ایمیل و رمز عبور به حسابتان اضافه کنید تا بتوانید خرید کنید، پس از نصب دوباره بازیابی کنید و از هر دستگاهی وارد شوید.';

  @override
  String get eaLinkExisting => 'اتصال حساب موجود';

  @override
  String get eaSignIn => 'ورود';

  @override
  String get eaCreateAccount => 'ساخت حساب';

  @override
  String get eaForgotPassword => 'رمز را فراموش کردید؟';

  @override
  String get eaLinkToExisting => 'اتصال به حساب موجود';

  @override
  String get eaMinChars => 'دست‌کم 8 نویسه';

  @override
  String eaMinCharsN(Object count) {
    return 'دست‌کم $count نویسه';
  }

  @override
  String get eaCreateAndLink => 'ساخت و اتصال حساب';

  @override
  String get eaEmail => 'ایمیل';

  @override
  String get eaEmailRequired => 'ایمیل لازم است';

  @override
  String get eaEmailInvalid => 'ایمیل درست وارد کنید';

  @override
  String get eaPassword => 'رمز عبور';

  @override
  String get eaPasswordRequired => 'رمز عبور لازم است';

  @override
  String get eaForgotFirst =>
      'اول ایمیلتان را بالا بنویسید، بعد «رمز را فراموش کردید؟» را بزنید.';

  @override
  String eaResetSent(Object email) {
    return 'ایمیل بازنشانی رمز به $email فرستاده شد.';
  }

  @override
  String get eaErrInvalidEmail => 'این نشانی ایمیل درست نیست.';

  @override
  String get eaErrDisabled => 'این حساب غیرفعال شده است.';

  @override
  String get eaErrNoAccount => 'حسابی با این ایمیل پیدا نشد.';

  @override
  String get eaErrWrongCreds => 'ایمیل یا رمز عبور اشتباه است.';

  @override
  String get eaErrEmailInUse =>
      'حسابی با این ایمیل از قبل هست. به‌جای آن وارد شوید.';

  @override
  String get eaErrWeakPassword => 'رمز عبور ضعیف است. دست‌کم 8 نویسه بنویسید.';

  @override
  String get eaErrNotEnabled =>
      'ورود با ایمیل و رمز فعال نیست. با پشتیبانی تماس بگیرید.';

  @override
  String get eaErrTooMany =>
      'تلاش‌ها زیاد شد. چند دقیقه صبر کنید و دوباره امتحان کنید.';

  @override
  String get eaErrNetwork => 'خطای شبکه. اتصال خود را بررسی کنید.';

  @override
  String get eaErrAlreadyLinked => 'این حساب از قبل به ایمیل و رمز وصل است.';

  @override
  String get eaErrRecentLogin =>
      'برای امنیت، پیش از اتصال دوباره وارد حساب شوید.';

  @override
  String get eaErrGeneric => 'مشکلی پیش آمد. دوباره امتحان کنید.';

  @override
  String get faChooseHow => 'چطور می‌خواهید بازی کنید؟';

  @override
  String get faSigningIn => 'در حال ورود...';

  @override
  String get faSignInEmail => 'ورود با ایمیل';

  @override
  String get faContinueGuest => 'ادامه به‌عنوان مهمان';

  @override
  String get faReviewNote =>
      'پیش از ادامه، سیاست حریم خصوصی و شرایط استفاده را بخوانید';

  @override
  String get faAgreeCheckbox =>
      'سیاست حریم خصوصی و شرایط استفاده را خوانده‌ام و می‌پذیرم';

  @override
  String get faContinueToSignIn => 'ادامه و ورود';

  @override
  String get faAppleFailed => 'ورود با Apple انجام نشد. دوباره امتحان کنید.';

  @override
  String get faGoogleFailed => 'ورود با Google انجام نشد. دوباره امتحان کنید.';

  @override
  String get faUnexpected => 'خطای غیرمنتظره‌ای رخ داد. دوباره امتحان کنید.';

  @override
  String get faGuestFailed =>
      'ورود به‌عنوان مهمان انجام نشد. دوباره امتحان کنید.';

  @override
  String get ldInitializing => 'آماده‌سازی Snake Classic...';

  @override
  String get ldStepCore => 'راه‌اندازی بخش‌های اصلی...';

  @override
  String get ldStepProfile => 'ساخت پروفایل بازیکن...';

  @override
  String get ldStepPrefs => 'بارگذاری تنظیمات شما...';

  @override
  String get ldStepCloud => 'همگام‌سازی با فضای ابری...';

  @override
  String get ldStepGameData => 'بارگذاری داده‌های بازی...';

  @override
  String get ldStepAudio => 'تنظیم صدا...';

  @override
  String get ldStepAds => 'آماده کردن جایزه‌ها...';

  @override
  String get ldStepSetup => 'بررسی وضعیت راه‌اندازی...';

  @override
  String get ldWelcome => 'خوش آمدید!';

  @override
  String get ldReady => 'آماده بازی!';

  @override
  String ldInitFailed(Object error) {
    return 'راه‌اندازی انجام نشد: $error';
  }

  @override
  String get ldRetrying => 'تلاش دوباره برای راه‌اندازی...';

  @override
  String get ldInitFailedUpper => 'راه‌اندازی انجام نشد';

  @override
  String get ldRetryUpper => 'تلاش دوباره';

  @override
  String get pgPreparing => 'آماده کردن میدان';

  @override
  String get pgTournamentMode => 'حالت تورنمنت';

  @override
  String get pgDPadControls => 'دکمه‌های جهت';

  @override
  String get pgSwipeControls => 'کنترل با کشیدن';

  @override
  String get pgLevel => 'سطح';

  @override
  String get pgBest => 'بهترین';

  @override
  String get pgGames => 'بازی‌ها';

  @override
  String get pgTapToStart => 'برای شروع هر جا را لمس کنید';

  @override
  String get wtWelcomeTitle => 'به بازی خوش آمدید!';

  @override
  String get wtWelcomeMsg =>
      'بیایید بازی Snake Classic را یاد بگیریم. این آموزش کوتاه اصول کار را نشان می‌دهد.';

  @override
  String get wtHudTitle => 'اطلاعات بازی';

  @override
  String get wtHudMsg =>
      'نوار بالا امتیاز، سطح و رکورد شما را نشان می‌دهد. حین بازی پیشرفتتان را ببینید!';

  @override
  String get wtControlsTitle => 'هدایت مار';

  @override
  String get wtControlsMsg =>
      'با کشیدن انگشت روی زمین، دکمه‌های جهت، دکمه‌های پیچیدن، جویستیک یا کلیدهای جهت مسیر را عوض کنید. روش دلخواهتان را از تنظیمات ← کنترل‌ها یا منوی توقف انتخاب کنید.';

  @override
  String get wtPracticeRightTitle => 'امتحان کنید — به راست';

  @override
  String get wtPracticeRightMsg =>
      'برای ادامه به راست بپیچید. کشیدن، دکمه‌های جهت یا کلیدهای جهت، همه کار می‌کنند.';

  @override
  String get wtPracticeUpTitle => 'عالی — حالا به بالا';

  @override
  String get wtPracticeUpMsg => 'برای ادامه به بالا بپیچید.';

  @override
  String get wtFoodTitle => 'بخورید و بزرگ شوید';

  @override
  String get wtFoodMsg =>
      'مار را به خوراکی‌های روی زمین برسانید. هر خوراکی مار شما را بلندتر می‌کند!';

  @override
  String get wtComboTitle => 'کمبو بسازید';

  @override
  String get wtComboMsg =>
      'بدون مردن بخورید تا کمبو بسازید. با 5 لقمه 1.5×، با 10 لقمه 2× و با 20 لقمه 3× می‌گیرید. نشان آتش کنار امتیاز با هر قدم داغ‌تر می‌شود و می‌تپد.';

  @override
  String get wtPowerUpsTitle => 'قدرت‌ها';

  @override
  String get wtPowerUpsMsg =>
      'گاهی نمادهای درخشان ظاهر می‌شوند — یکی را بخورید تا فعال شود. حلقه دور نماد با تمام شدن اثر خالی می‌شود و اگر بازی را متوقف کنید، زمانش هم می‌ایستد.';

  @override
  String get wtWallsTitle => 'حواستان به دیوار!';

  @override
  String get wtWallsMsg =>
      'به لبه‌های زمین نخورید - اگر به دیوار بخورید بازی تمام است!';

  @override
  String get wtSelfTitle => 'به خودتان نخورید!';

  @override
  String get wtSelfMsg =>
      'هر چه مار بلندتر می‌شود، بیشتر مراقب باشید به بدن خودتان نخورید!';

  @override
  String get wtPauseTitle => 'هر وقت خواستید توقف';

  @override
  String get wtPauseMsg =>
      'نماد توقف را بزنید تا بازی بایستد. از آنجا می‌توانید ادامه دهید، از نو شروع کنید، راهنمای بازی را باز کنید، این آموزش را دوباره ببینید، کنترل‌ها را عوض کنید یا حرکت پرشی را روشن کنید.';

  @override
  String get wtReadyTitle => 'آماده‌اید!';

  @override
  String get wtReadyMsg =>
      'موفق باشید! هر وقت خواستید، راهنمای بازی در منوی توقف درباره کمبو، قدرت‌ها، حالت‌ها و برخورد توضیح می‌دهد. در پروفایلتان هم دستاوردهای بازشده را ببینید.';

  @override
  String get wtStartPlaying => 'شروع بازی!';

  @override
  String get wtSkipTutorial => 'رد کردن آموزش';

  @override
  String get wtSwipeRightUpper => 'به راست بپیچید';

  @override
  String get wtSwipeLeftUpper => 'به چپ بپیچید';

  @override
  String get wtSwipeUpUpper => 'به بالا بپیچید';

  @override
  String get wtSwipeDownUpper => 'به پایین بپیچید';

  @override
  String get wtSwipeAnywhereScreen => 'کشیدن، دکمه‌های جهت یا کلیدهای جهت';

  @override
  String get wtSwipeAnywhere => 'نوبت شماست!';

  @override
  String get wtGotIt => 'فهمیدم!';

  @override
  String get wtNext => 'بعدی';

  @override
  String get wtSkip => 'رد کردن';

  @override
  String get wtWaiting => 'در انتظار...';

  @override
  String get hwDailyTitle => 'چالش‌های روزانه';

  @override
  String get hwDailyMsg =>
      'چالش‌های روزانه را کامل کنید و سکه و جایزه بگیرید. هر روز چالش‌های تازه!';

  @override
  String get hudTournamentBadge => 'تورنمنت';

  @override
  String get poStore => 'فروشگاه';

  @override
  String get poSnapOn => 'پرشی: روشن';

  @override
  String get poSnapOff => 'پرشی: خاموش';

  @override
  String get updateReadyTitle => 'به‌روزرسانی آماده است';

  @override
  String get updateReadyRestart => 'شروع دوباره';

  @override
  String get poUpdateReady => 'شروع دوباره برای به‌روزرسانی';

  @override
  String get poHowToPlay => 'روش بازی';

  @override
  String get poGameGuide => 'راهنمای بازی';

  @override
  String get dcTitle => 'چالش‌های روزانه';

  @override
  String get dcNoChallenges => 'چالشی در دسترس نیست';

  @override
  String get dcAllComplete => 'همه کامل شد!';

  @override
  String dcBonusCoins(Object count) {
    return '‎+$count جایزه';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'نسخه $version · بیلد $build';
  }

  @override
  String get crTagline => 'بازی مار کلاسیک، از نو ساخته‌شده.';

  @override
  String get crChipModes => 'حالت‌ها';

  @override
  String get crChipAchievements => 'دستاوردها';

  @override
  String get crChipDaily => 'روزانه';

  @override
  String get crChipLeaderboards => 'برترین‌ها';

  @override
  String get crChipCosmetics => 'ظاهر';

  @override
  String get crCraftedBy => 'ساخته';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · همه حقوق محفوظ است';
  }

  @override
  String get gbSpeedNormal => 'معمولی';

  @override
  String get gbSpeedFast => 'تند';

  @override
  String get gbSpeedFaster => 'تندتر';

  @override
  String get gbSpeedBlazing => 'آتشین';

  @override
  String get gbSpeedInsane => 'دیوانه';

  @override
  String get gbSpeedMax => 'اوج';

  @override
  String get gbLength => 'طول';

  @override
  String get gbSpeed => 'سرعت';

  @override
  String get rarityCommon => 'معمولی';

  @override
  String get rarityRare => 'کمیاب';

  @override
  String get rarityEpic => 'حماسی';

  @override
  String get rarityLegendary => 'افسانه‌ای';

  @override
  String get rarityDiamond => 'الماس';

  @override
  String get achTitleFirstBite => 'اولین لقمه';

  @override
  String get achDescFirstBite => 'اولین امتیازتان را بگیرید';

  @override
  String get achTitleGettingStarted => 'تازه شروع شد';

  @override
  String get achDescGettingStarted => '100 امتیاز بگیرید';

  @override
  String get achTitleHighScorer => 'امتیازآور';

  @override
  String get achDescHighScorer => 'در یک بازی 500 امتیاز بگیرید';

  @override
  String get achTitleMasterScorer => 'استاد امتیاز';

  @override
  String get achDescMasterScorer => 'در یک بازی 1000 امتیاز بگیرید';

  @override
  String get achTitleLegendaryScorer => 'امتیازآور افسانه‌ای';

  @override
  String get achDescLegendaryScorer => 'در یک بازی 2000 امتیاز بگیرید';

  @override
  String get achTitleFirstGame => 'اولین بازی';

  @override
  String get achDescFirstGame => 'اولین بازی‌تان را انجام دهید';

  @override
  String get achTitleRegularPlayer => 'بازیکن همیشگی';

  @override
  String get achDescRegularPlayer => '10 بازی انجام دهید';

  @override
  String get achTitleDedicatedPlayer => 'بازیکن پیگیر';

  @override
  String get achDescDedicatedPlayer => '50 بازی انجام دهید';

  @override
  String get achTitleSnakeEnthusiast => 'عاشق مار';

  @override
  String get achDescSnakeEnthusiast => '100 بازی انجام دهید';

  @override
  String get achTitleSnakeAddict => 'معتاد ماربازی';

  @override
  String get achDescSnakeAddict => '500 بازی انجام دهید';

  @override
  String get achTitleSurvivor => 'بازمانده';

  @override
  String get achDescSurvivor => '60 ثانیه دوام بیاورید';

  @override
  String get achTitleEndurance => 'استقامت';

  @override
  String get achDescEndurance => '2 دقیقه دوام بیاورید';

  @override
  String get achTitleMarathon => 'ماراتن';

  @override
  String get achDescMarathon => '5 دقیقه دوام بیاورید';

  @override
  String get achTitleNoWalls => 'دیوارگریز';

  @override
  String get achDescNoWalls => '5 بازی بدون برخورد به دیوار انجام دهید';

  @override
  String get achTitleSpeedster => 'سرعتی';

  @override
  String get achDescSpeedster => 'به سطح 10 برسید (بیشترین سرعت)';

  @override
  String get achTitlePerfectionist => 'کمال‌گرا';

  @override
  String get achDescPerfectionist =>
      'یک بازی را بدون برخورد به خودتان تمام کنید';

  @override
  String get achTitleAllFoodTypes => 'خوش‌خوراک';

  @override
  String get achDescAllFoodTypes => 'در یک بازی هر 3 نوع خوراکی را بخورید';

  @override
  String get achTitleHalfGrand => 'نیمه راه';

  @override
  String get achDescHalfGrand => 'در یک بازی 5,000 امتیاز بگیرید';

  @override
  String get achTitleScoreSniper => 'تک‌تیرانداز امتیاز';

  @override
  String get achDescScoreSniper => 'در یک بازی 10,000 امتیاز بگیرید';

  @override
  String get achTitleFiveDigitClub => 'باشگاه پنج‌رقمی‌ها';

  @override
  String get achDescFiveDigitClub => 'در یک بازی 25,000 امتیاز بگیرید';

  @override
  String get achTitleScoreTycoon => 'سلطان امتیاز';

  @override
  String get achDescScoreTycoon => 'در یک بازی 50,000 امتیاز بگیرید';

  @override
  String get achTitleScoreGod => 'اسطوره امتیاز';

  @override
  String get achDescScoreGod => 'در یک بازی 100,000 امتیاز بگیرید';

  @override
  String get achTitlePointCollector => 'امتیاز جمع‌کن';

  @override
  String get achDescPointCollector => 'در کل 10,000 امتیاز جمع کنید';

  @override
  String get achTitlePointHoarder => 'انباردار امتیاز';

  @override
  String get achDescPointHoarder => 'در کل 100,000 امتیاز جمع کنید';

  @override
  String get achTitleHalfMillionClub => 'باشگاه نیم‌میلیونی‌ها';

  @override
  String get achDescHalfMillionClub => 'در کل 500,000 امتیاز جمع کنید';

  @override
  String get achTitlePointMillionaire => 'میلیونر امتیاز';

  @override
  String get achDescPointMillionaire => 'در کل 1,000,000 امتیاز جمع کنید';

  @override
  String get achTitleDecamillionaire => 'ده‌میلیونی';

  @override
  String get achDescDecamillionaire => 'در کل 10,000,000 امتیاز جمع کنید';

  @override
  String get achTitleSnakeVeteran => 'کهنه‌کار ماربازی';

  @override
  String get achDescSnakeVeteran => '1,000 بازی انجام دهید';

  @override
  String get achTitleSnakeLegend => 'افسانه مار';

  @override
  String get achDescSnakeLegend => '5,000 بازی انجام دهید';

  @override
  String get achTitleIronWill => 'اراده آهنین';

  @override
  String get achDescIronWill => 'در یک بازی 10 دقیقه دوام بیاورید';

  @override
  String get achTitleEternalSnake => 'مار جاودان';

  @override
  String get achDescEternalSnake => 'در یک بازی 20 دقیقه دوام بیاورید';

  @override
  String get achTitleTimeLord => 'ارباب زمان';

  @override
  String get achDescTimeLord => 'در یک بازی 30 دقیقه دوام بیاورید';

  @override
  String get achTitleFirstBiteSnack => 'ته‌بندی';

  @override
  String get achDescFirstBiteSnack => 'در یک بازی 5 خوراکی بخورید';

  @override
  String get achTitleHungrySnake => 'مار گرسنه';

  @override
  String get achDescHungrySnake => 'در یک بازی 20 خوراکی بخورید';

  @override
  String get achTitleFamished => 'دل‌ضعفه';

  @override
  String get achDescFamished => 'در یک بازی 50 خوراکی بخورید';

  @override
  String get achTitleRavenous => 'گرسنه گرگی';

  @override
  String get achDescRavenous => 'در یک بازی 100 خوراکی بخورید';

  @override
  String get achTitleInsatiable => 'سیری‌ناپذیر';

  @override
  String get achDescInsatiable => 'در یک بازی 200 خوراکی بخورید';

  @override
  String get achTitleBlackHoleStomach => 'شکم سیاه‌چاله‌ای';

  @override
  String get achDescBlackHoleStomach => 'در یک بازی 500 خوراکی بخورید';

  @override
  String get achTitleFoodieApprentice => 'شکموی تازه‌کار';

  @override
  String get achDescFoodieApprentice => 'در کل 100 خوراکی بخورید';

  @override
  String get achTitleFoodiePro => 'شکموی حرفه‌ای';

  @override
  String get achDescFoodiePro => 'در کل 1,000 خوراکی بخورید';

  @override
  String get achTitleFoodieMaster => 'استاد شکموها';

  @override
  String get achDescFoodieMaster => 'در کل 10,000 خوراکی بخورید';

  @override
  String get achTitleFoodieGod => 'اسطوره شکموها';

  @override
  String get achDescFoodieGod => 'در کل 50,000 خوراکی بخورید';

  @override
  String get achTitleQuickPlayer => 'بازیکن گذری';

  @override
  String get achDescQuickPlayer => 'در کل 1 ساعت بازی کنید';

  @override
  String get achTitleEngagedPlayer => 'بازیکن پای‌کار';

  @override
  String get achDescEngagedPlayer => 'در کل 10 ساعت بازی کنید';

  @override
  String get achTitleHardcorePlayer => 'بازیکن دوآتیشه';

  @override
  String get achDescHardcorePlayer => 'در کل 50 ساعت بازی کنید';

  @override
  String get achTitleSnakeObsessed => 'دیوانه مار';

  @override
  String get achDescSnakeObsessed => 'در کل 100 ساعت بازی کنید';

  @override
  String get achTitleTouchGrass => 'هوایی تازه کنید';

  @override
  String get achDescTouchGrass =>
      'در کل 250 ساعت بازی کنید — شاید وقتش است بیرون بروید؟';

  @override
  String get achTitleLevel5 => 'شاگرد';

  @override
  String get achDescLevel5 => 'به سطح 5 برسید';

  @override
  String get achTitleLevel10 => 'کاربلد';

  @override
  String get achDescLevel10 => 'به سطح 10 برسید';

  @override
  String get achTitleLevel25 => 'خبره';

  @override
  String get achDescLevel25 => 'به سطح 25 برسید';

  @override
  String get achTitleLevel50 => 'استاد';

  @override
  String get achDescLevel50 => 'به سطح 50 برسید';

  @override
  String get achTitleLevel100 => 'استاد بزرگ';

  @override
  String get achDescLevel100 => 'به سطح 100 برسید';

  @override
  String get achTitleClassicInitiate => 'تازه‌کار کلاسیک';

  @override
  String get achDescClassicInitiate => '10 بازی کلاسیک را تمام کنید';

  @override
  String get achTitleClassicVeteran => 'کهنه‌کار کلاسیک';

  @override
  String get achDescClassicVeteran => '100 بازی کلاسیک را تمام کنید';

  @override
  String get achTitleClassic1000 => 'کلاسیک‌شناس';

  @override
  String get achDescClassic1000 => 'در کلاسیک 1,000 امتیاز بگیرید';

  @override
  String get achTitleClassic5000 => 'استاد کلاسیک';

  @override
  String get achDescClassic5000 => 'در کلاسیک 5,000 امتیاز بگیرید';

  @override
  String get achTitleZenInitiate => 'تازه‌کار ذن';

  @override
  String get achDescZenInitiate => '10 بازی ذن را تمام کنید';

  @override
  String get achTitleZenGarden => 'باغ ذن';

  @override
  String get achDescZenGarden => 'در حالت ذن 500 امتیاز بگیرید';

  @override
  String get achTitleZenMaster => 'استاد ذن';

  @override
  String get achDescZenMaster => 'در حالت ذن 5,000 امتیاز بگیرید';

  @override
  String get achTitleSpeedInitiate => 'تشنه سرعت';

  @override
  String get achDescSpeedInitiate => '10 بازی چالش سرعت را تمام کنید';

  @override
  String get achTitleSpeedrunner => 'گازبده';

  @override
  String get achDescSpeedrunner => 'در چالش سرعت 500 امتیاز بگیرید';

  @override
  String get achTitleLightning => 'صاعقه';

  @override
  String get achDescLightning => 'در چالش سرعت 2,000 امتیاز بگیرید';

  @override
  String get achTitleMultifoodInitiate => 'سرزمین خوراکی';

  @override
  String get achDescMultifoodInitiate => '10 بازی چند خوراکی را تمام کنید';

  @override
  String get achTitleBuffet => 'بوفه';

  @override
  String get achDescBuffet => 'در چند خوراکی 1,000 امتیاز بگیرید';

  @override
  String get achTitleSmorgasbord => 'سفره رنگین';

  @override
  String get achDescSmorgasbord => 'در چند خوراکی 5,000 امتیاز بگیرید';

  @override
  String get achTitleSurvivalInitiate => 'تازه‌کار بقا';

  @override
  String get achDescSurvivalInitiate => '10 بازی بقا را تمام کنید';

  @override
  String get achTitleSurvivalPro => 'حرفه‌ای بقا';

  @override
  String get achDescSurvivalPro => 'در حالت بقا 5 دقیقه دوام بیاورید';

  @override
  String get achTitleLastSnakeStanding => 'آخرین مار بازمانده';

  @override
  String get achDescLastSnakeStanding => 'در بقا 2,500 امتیاز بگیرید';

  @override
  String get achTitleTimeattackInitiate => 'حریف زمان';

  @override
  String get achDescTimeattackInitiate => '10 بازی نبرد با زمان را تمام کنید';

  @override
  String get achTitleBeatTheClock => 'شکست ساعت';

  @override
  String get achDescBeatTheClock => 'هر 3 دقیقه نبرد با زمان را دوام بیاورید';

  @override
  String get achTitleTimeattackMaster => 'استاد نبرد با زمان';

  @override
  String get achDescTimeattackMaster => 'در نبرد با زمان 3,000 امتیاز بگیرید';

  @override
  String get achTitleComboStarter => 'شروع کمبو';

  @override
  String get achDescComboStarter => 'در یک بازی به کمبوی 5x برسید';

  @override
  String get achTitleComboMaster => 'استاد کمبو';

  @override
  String get achDescComboMaster => 'در یک بازی به کمبوی 10x برسید';

  @override
  String get achTitleComboPro => 'حرفه‌ای کمبو';

  @override
  String get achDescComboPro => 'در یک بازی به کمبوی 20x برسید';

  @override
  String get achTitleComboGod => 'اسطوره کمبو';

  @override
  String get achDescComboGod => 'در یک بازی به کمبوی 50x برسید';

  @override
  String get achTitleComboLegend => 'افسانه کمبو';

  @override
  String get achDescComboLegend => 'در یک بازی به کمبوی 100x برسید';

  @override
  String get achTitleGrowingSnake => 'مار در حال رشد';

  @override
  String get achDescGrowingSnake => 'طول مار را به 20 برسانید';

  @override
  String get achTitleBigSnake => 'مار بزرگ';

  @override
  String get achDescBigSnake => 'طول مار را به 50 برسانید';

  @override
  String get achTitleHugeSnake => 'مار خیلی بزرگ';

  @override
  String get achDescHugeSnake => 'طول مار را به 100 برسانید';

  @override
  String get achTitleMassiveSnake => 'مار غول‌پیکر';

  @override
  String get achDescMassiveSnake => 'طول مار را به 200 برسانید';

  @override
  String get achTitleAnaconda => 'آناکوندا';

  @override
  String get achDescAnaconda => 'طول مار را به 500 برسانید';

  @override
  String get achTitleFirstPowerUp => 'قدرت گرفتم!';

  @override
  String get achDescFirstPowerUp => 'اولین قدرتتان را بگیرید';

  @override
  String get achTitlePowerPlayer => 'بازیکن قدرتی';

  @override
  String get achDescPowerPlayer => 'در کل 10 قدرت بگیرید';

  @override
  String get achTitlePowerHungry => 'تشنه قدرت';

  @override
  String get achDescPowerHungry => 'در کل 50 قدرت بگیرید';

  @override
  String get achTitlePowerAddict => 'معتاد قدرت';

  @override
  String get achDescPowerAddict => 'در کل 200 قدرت بگیرید';

  @override
  String get achTitlePowerMaster => 'استاد قدرت';

  @override
  String get achDescPowerMaster => 'در کل 1,000 قدرت بگیرید';

  @override
  String get achTitleVarietyPack => 'همه‌رنگ';

  @override
  String get achDescVarietyPack => 'هر 4 نوع قدرت را دست‌کم یک بار بگیرید';

  @override
  String get achTitleSpeedDemon => 'دیو سرعت';

  @override
  String get achDescSpeedDemon => '25 قدرت شتاب بگیرید';

  @override
  String get achTitleImmortalStreak => 'زنجیره جاودانگی';

  @override
  String get achDescImmortalStreak => '25 قدرت شکست‌ناپذیری بگیرید';

  @override
  String get achTitleSpecialDiet => 'رژیم ویژه';

  @override
  String get achDescSpecialDiet => 'در کل 50 خوراکی ویژه بخورید';

  @override
  String get achTitleBonusHunter => 'شکارچی جایزه';

  @override
  String get achDescBonusHunter => 'در کل 100 خوراکی جایزه بخورید';

  @override
  String get achTitleUntouchable5 => 'دست‌نیافتنی';

  @override
  String get achDescUntouchable5 =>
      '5 بازی بی‌نقص (بدون برخورد، دست‌کم 30 ثانیه)';

  @override
  String get achTitleUntouchable20 => 'بی‌عیب';

  @override
  String get achDescUntouchable20 => '20 بازی بی‌نقص انجام دهید';

  @override
  String get achTitleUntouchable50 => 'افسانه دست‌نیافتنی';

  @override
  String get achDescUntouchable50 => '50 بازی بی‌نقص انجام دهید';

  @override
  String get achTitleHotStreak => 'زنجیره داغ';

  @override
  String get achDescHotStreak => '5 بازی پیاپی با امتیاز و دست‌کم 30 ثانیه';

  @override
  String get achTitleOnFire => 'شعله‌ور';

  @override
  String get achDescOnFire => '10 بازی پیاپی (هر کدام دست‌کم 30 ثانیه)';

  @override
  String get achTitleUnstoppable => 'توقف‌ناپذیر';

  @override
  String get achDescUnstoppable => '25 بازی پیاپی (هر کدام دست‌کم 30 ثانیه)';

  @override
  String get achTitleDailyThree => 'بازیکن هرروزه';

  @override
  String get achDescDailyThree => '3 روز پیاپی بازی کنید';

  @override
  String get achTitleWeekWarrior => 'جنگجوی هفته';

  @override
  String get achDescWeekWarrior => '7 روز پیاپی بازی کنید';

  @override
  String get achTitleVelocity => 'سرعت ناب';

  @override
  String get achDescVelocity => 'در یک بازی به سطح 15 برسید';

  @override
  String get achTitleMachSpeed => 'سرعت ماخ';

  @override
  String get achDescMachSpeed => 'در یک بازی به سطح 20 برسید';

  @override
  String get achTitleCosmicSnake => 'مار کیهانی';

  @override
  String get achDescCosmicSnake => 'در یک بازی به سطح 25 برسید';

  @override
  String get achTitleModeExplorer => 'کاشف حالت‌ها';

  @override
  String get achDescModeExplorer => 'در 3 حالت مختلف دست‌کم یک بازی انجام دهید';

  @override
  String get achTitleAllModePlayer => 'همه‌فن‌حریف';

  @override
  String get achDescAllModePlayer => 'در هر 8 حالت دست‌کم یک بازی انجام دهید';

  @override
  String get achTitleNightOwl => 'شب‌زنده‌دار';

  @override
  String get achDescNightOwl => 'بین نیمه‌شب و 5 صبح یک بازی را تمام کنید';

  @override
  String get achTitleEarlyBird => 'سحرخیز';

  @override
  String get achDescEarlyBird => 'بین 5 تا 8 صبح یک بازی را تمام کنید';

  @override
  String get achTitleWeekendWarrior => 'جنگجوی آخر هفته';

  @override
  String get achDescWeekendWarrior => 'آخر هفته‌ها 10 بازی را تمام کنید';

  @override
  String get ppuMegaSpeedBoost => 'مگا شتاب';

  @override
  String get ppuMegaInvincibility => 'مگا شکست‌ناپذیری';

  @override
  String get ppuMegaScoreMultiplier => 'مگا ضریب امتیاز';

  @override
  String get ppuMegaSlowMotion => 'مگا اسلوموشن';

  @override
  String get ppuTeleport => 'تله‌پورت';

  @override
  String get ppuSizeReducer => 'کوچک‌کننده';

  @override
  String get ppuScoreShield => 'سپر امتیاز';

  @override
  String get ppuComboMultiplier => 'ضریب کمبو';

  @override
  String get ppuTimeWarp => 'پیچش زمان';

  @override
  String get ppuMagneticFood => 'خوراکی مغناطیسی';

  @override
  String get ppuGhostMode => 'حالت شبح';

  @override
  String get ppuDoubleTrouble => 'دردسر دوبرابر';

  @override
  String get ppuLuckyCharm => 'طلسم شانس';

  @override
  String get ppuPowerSurge => 'موج قدرت';

  @override
  String get bundleMegaPack => 'بسته مگا قدرت';

  @override
  String get bundleMegaPackDesc => 'نسخه‌های قوی‌تر قدرت‌های کلاسیک';

  @override
  String get skinClassic => 'کلاسیک';

  @override
  String get skinGolden => 'مار طلایی';

  @override
  String get skinRainbow => 'مار رنگین‌کمانی';

  @override
  String get skinGalaxy => 'مار کهکشانی';

  @override
  String get skinDragon => 'مار اژدها';

  @override
  String get skinElectric => 'مار برقی';

  @override
  String get skinFire => 'مار آتشین';

  @override
  String get skinIce => 'مار یخی';

  @override
  String get skinShadow => 'مار سایه';

  @override
  String get skinNeon => 'مار نئونی';

  @override
  String get skinCrystal => 'مار کریستالی';

  @override
  String get skinCosmic => 'مار کیهانی';

  @override
  String get skinClassicDesc => 'ظاهر اصلی مار';

  @override
  String get skinGoldenDesc => 'مار طلایی که با هر حرکت می‌درخشد';

  @override
  String get skinRainbowDesc => 'مار رنگارنگی که مدام رنگین‌کمان عوض می‌کند';

  @override
  String get skinGalaxyDesc => 'مار کیهانی با نقش ستاره‌ها';

  @override
  String get skinDragonDesc => 'مار خشمگین با فلس اژدها و نیروی جادویی';

  @override
  String get skinElectricDesc => 'پر از جرقه‌های برق';

  @override
  String get skinFireDesc => 'شعله‌ور با نقش‌های آتشین';

  @override
  String get skinIceDesc => 'زیبایی یخ‌زده با جلوه بلوری';

  @override
  String get skinShadowDesc => 'مار سایه، تاریک و مرموز';

  @override
  String get skinNeonDesc => 'درخشان با نور نئون سایبرپانکی';

  @override
  String get skinCrystalDesc => 'مار کریستالی شفاف با بازتاب رنگ‌ها';

  @override
  String get skinCosmicDesc => 'ماری از غبار ستاره و ماده کیهانی';

  @override
  String get trailNone => 'بدون دنباله';

  @override
  String get trailParticle => 'دنباله ذرات';

  @override
  String get trailGlow => 'دنباله درخشان';

  @override
  String get trailRainbow => 'دنباله رنگین‌کمانی';

  @override
  String get trailFire => 'دنباله آتش';

  @override
  String get trailElectric => 'دنباله برقی';

  @override
  String get trailStar => 'دنباله ستاره';

  @override
  String get trailCosmic => 'دنباله کیهانی';

  @override
  String get trailNeon => 'دنباله نئون';

  @override
  String get trailShadow => 'دنباله سایه';

  @override
  String get trailCrystal => 'دنباله کریستال';

  @override
  String get trailDragon => 'دنباله اژدها';

  @override
  String get trailNoneDesc => 'مار ساده بدون جلوه دنباله';

  @override
  String get trailParticleDesc => 'ردی از ذرات درخشان به جا می‌گذارد';

  @override
  String get trailGlowDesc => 'دنباله درخشانی که پشت مار محو می‌شود';

  @override
  String get trailRainbowDesc => 'دنباله رنگارنگ رنگین‌کمان';

  @override
  String get trailFireDesc => 'دنباله شعله‌ور با ذرات اخگر';

  @override
  String get trailElectricDesc => 'دنباله برقی پرجرقه با جلوه صاعقه';

  @override
  String get trailStarDesc => 'ستاره‌های چشمک‌زن در پی مار';

  @override
  String get trailCosmicDesc => 'غبار کیهانی و سحابی';

  @override
  String get trailNeonDesc => 'درخشش نئون به سبک سایبرپانک';

  @override
  String get trailShadowDesc => 'دنباله تاریک سایه با جلوه دود';

  @override
  String get trailCrystalDesc => 'خرده‌های بلور که محو می‌شوند';

  @override
  String get trailDragonDesc => 'دنباله جادویی نفس اژدها';

  @override
  String get coinPackSmall => 'بسته شروع';

  @override
  String get coinPackMedium => 'بسته به‌صرفه';

  @override
  String get coinPackLarge => 'بسته پریمیوم';

  @override
  String get coinPackMega => 'بسته نهایی';

  @override
  String coinsAmount(Object coins) {
    return '$coins سکه';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus جایزه';
  }

  @override
  String get boardSmall => 'کوچک';

  @override
  String get boardClassic => 'کلاسیک';

  @override
  String get boardLarge => 'بزرگ';

  @override
  String get boardHuge => 'عظیم';

  @override
  String get boardEpic => 'حماسی';

  @override
  String get boardMassive => 'غول‌پیکر';

  @override
  String get boardUltimate => 'نهایی';

  @override
  String get boardSmallDesc => 'بازی‌های سریع در جای تنگ';

  @override
  String get boardClassicDesc => 'همان تجربه اصلی بازی مار';

  @override
  String get boardLargeDesc => 'جای بیشتر برای رشد';

  @override
  String get boardHugeDesc => 'بیشترین چالش و فضا';

  @override
  String get boardEpicDesc => 'زمین بزرگ برای بازیکنان حرفه‌ای';

  @override
  String get boardMassiveDesc => 'زمین غول‌پیکر برای بازی‌های حماسی';

  @override
  String get boardUltimateDesc => 'بزرگ‌ترین زمین ممکن';

  @override
  String get crashLabelSkip => 'رد کردن';

  @override
  String get crashLabelUntilTap => 'تا لمس صفحه';

  @override
  String get tgmClassic => 'کلاسیک';

  @override
  String get tgmSpeedRun => 'دور سرعتی';

  @override
  String get tgmSurvival => 'بقا';

  @override
  String get tgmNoWalls => 'بدون دیوار';

  @override
  String get tgmPowerUpMadness => 'جنون قدرت‌ها';

  @override
  String get tgmPerfectGame => 'بازی بی‌نقص';

  @override
  String get tgmClassicDesc => 'قوانین معمول بازی مار';

  @override
  String get tgmSpeedRunDesc => 'سرعت بازی زود بالا می‌رود';

  @override
  String get tgmSurvivalDesc => 'تا می‌توانید دوام بیاورید';

  @override
  String get tgmNoWallsDesc => 'مار از آن سوی صفحه برمی‌گردد';

  @override
  String get tgmPowerUpMadnessDesc => 'قدرت‌ها پشت سر هم می‌آیند';

  @override
  String get tgmPerfectGameDesc => 'بدون اشتباه - با یک برخورد بازی تمام است';

  @override
  String get ttDaily => 'چالش روزانه';

  @override
  String get ttWeekly => 'تورنمنت هفتگی';

  @override
  String get ttSpecial => 'رویداد ویژه';

  @override
  String get tsUpcoming => 'به‌زودی';

  @override
  String get tsActive => 'فعال';

  @override
  String get tsEnded => 'تمام‌شده';

  @override
  String get cdEasy => 'آسان';

  @override
  String get cdMedium => 'متوسط';

  @override
  String get cdHard => 'سخت';

  @override
  String get usOnline => 'آنلاین';

  @override
  String get usOffline => 'آفلاین';

  @override
  String get usPlaying => 'در بازی';

  @override
  String get bprXpBoost => 'XP بیشتر';

  @override
  String get bprCoins => 'سکه';

  @override
  String get bprTheme => 'تم';

  @override
  String get bprSkin => 'اسکین مار';

  @override
  String get bprTrail => 'جلوه دنباله';

  @override
  String get bprPowerUp => 'قدرت';

  @override
  String get bprTournamentEntry => 'ورودی تورنمنت';

  @override
  String get bprTitle => 'لقب بازیکن';

  @override
  String get bprAvatar => 'آواتار';

  @override
  String get bprSpecial => 'جایزه ویژه';

  @override
  String get bprnStarDust => 'غبار ستاره';

  @override
  String get bprnEnergyPack => 'بسته انرژی';

  @override
  String get bprnBronzeEntry => 'ورودی برنز';

  @override
  String get bprnSilverEntry => 'ورودی نقره';

  @override
  String get bprnStargazer => 'ستاره‌بین';

  @override
  String get bprnVoyager => 'مسافر فضا';

  @override
  String get bprnNebulaTheme => 'تم سحابی';

  @override
  String get bprnStardustTrail => 'دنباله غبار ستاره';

  @override
  String get bprnLegendaryCrate => 'صندوق افسانه‌ای';

  @override
  String get bprnMegaXp => 'مگا XP';

  @override
  String get bprnCosmicCharge => 'شارژ کیهانی';

  @override
  String get bprnNovaBurst => 'انفجار نواختر';

  @override
  String get bprnGalaxySkin => 'اسکین کهکشان';

  @override
  String get bprnCrystalSerpent => 'مار کریستالی';

  @override
  String get bprnPlasmaWake => 'رد پلاسما';

  @override
  String get bprnCosmicAura => 'هاله کیهانی';

  @override
  String get bprnCyberpunkTheme => 'تم سایبرپانک';

  @override
  String get bprnCrystalTheme => 'تم کریستال';

  @override
  String get bprnSeasonTrophy => 'جام فصل';

  @override
  String get bprnCosmicCrown => 'تاج کیهانی';

  @override
  String get bprnCosmicLegend => 'افسانه کیهانی';

  @override
  String get bprnStarCommander => 'فرمانده ستاره‌ها';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity سکه';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type ‎×$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'جایزه رایگان: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'جایزه ویژه پریمیوم: $type';
  }

  @override
  String get insHowToPlay => 'روش بازی';

  @override
  String get insObjective => 'هدف';

  @override
  String get insObjectiveBody =>
      'بخورید تا رشد کنید. برخورد با دیوار یا بدن خودتان دور را تمام می‌کند و هر چه بیشتر دوام بیاورید مار تندتر می‌شود.';

  @override
  String get insControls => 'کنترل‌ها';

  @override
  String get insSwipeUp => 'کشیدن به بالا ↑';

  @override
  String get insSwipeUpDesc => 'حرکت مار به بالا';

  @override
  String get insSwipeDown => 'کشیدن به پایین ↓';

  @override
  String get insSwipeDownDesc => 'حرکت مار به پایین';

  @override
  String get insSwipeLeft => 'کشیدن به چپ ←';

  @override
  String get insSwipeLeftDesc => 'حرکت مار به چپ';

  @override
  String get insSwipeRight => 'کشیدن به راست →';

  @override
  String get insSwipeRightDesc => 'حرکت مار به راست';

  @override
  String get insArrowKeys => 'کلیدهای جهت';

  @override
  String get insArrowKeysDesc => 'تغییر جهت';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'تغییر جهت';

  @override
  String get insSpacebar => 'کلید فاصله';

  @override
  String get insSpacebarDesc => 'توقف/ادامه بازی';

  @override
  String get insFoodTypes => 'انواع خوراکی';

  @override
  String get insNormalFood => 'خوراکی معمولی';

  @override
  String get insBonusFood => 'خوراکی جایزه';

  @override
  String get insSpecialFood => 'خوراکی ویژه';

  @override
  String get insRules => 'قوانین';

  @override
  String get insRule1 => 'برای رشد و امتیاز، خوراکی بخورید.';

  @override
  String get insRule2 => 'با رشد مار و بالا رفتن سطح، سرعت بیشتر می‌شود.';

  @override
  String get insRule3 => 'برخورد به دیوار یا بدن خودتان دور را تمام می‌کند.';

  @override
  String get insRule4 => 'دور زدن ممنوع: مار نمی‌تواند روی خودش برگردد.';

  @override
  String get insRule5 =>
      'برخورد کردید؟ با «احیا» در صفحه پایان بازی برگردید: پیش از تمام شدن زمان، یک تبلیغ کوتاه ببینید یا سکه بدهید.';

  @override
  String get insProTips => 'نکته حرفه‌ای';

  @override
  String get insTip1 =>
      'اوایل بازی از کنار لبه‌ها بروید و وسط را باز نگه دارید.';

  @override
  String get insTip2 => 'به دو پیچ جلوتر فکر کنید، نه یکی.';

  @override
  String get insTip3 => 'برای فرار از جاهای تنگ از اسلوموشن استفاده کنید.';

  @override
  String get insTip4 =>
      'پشت سر هم بخورید: کمبوی ‎×3 هر خوراکی را سه‌برابر می‌کند.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins سکه و $xp XP گرفتید!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins سکه گرفتید!';
  }

  @override
  String get dchWatchTo2x => 'تماشا برای 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 دوبرابر شد! $coins سکه جایزه!';
  }

  @override
  String get dchAllCompleteTitle => 'همه چالش‌ها کامل شد!';

  @override
  String get dchBonusClaimed => 'جایزه اضافه دریافت شد';

  @override
  String get dchBonusPending =>
      'جایزه اضافه منتظر است — یک چالش را دریافت کنید';

  @override
  String get dchCheckBack => 'بعداً برای چالش‌های تازه سر بزنید!';

  @override
  String get dchAbout => 'درباره چالش‌های روزانه';

  @override
  String get dchAbout1 => 'هر روز نیمه‌شب چالش‌های تازه می‌آید';

  @override
  String get dchAbout2 => 'با کامل کردن چالش‌ها سکه بگیرید';

  @override
  String get dchAbout3 => 'XP بگیرید و سطح پروفایلتان را بالا ببرید';

  @override
  String get dchAbout4 => 'هر 3 را کامل کنید و جایزه اضافه بگیرید!';

  @override
  String get dchAllBonusTitle => 'جایزه همه چالش‌ها';

  @override
  String get dchAllBonusDesc => 'همه چالش‌های امروز را کامل کردید.';

  @override
  String get wqNoQuests => 'هنوز مأموریت هفتگی نیست — دوشنبه سر بزنید';

  @override
  String get wqTitle => 'مأموریت‌های هفتگی';

  @override
  String get rvNotFound => 'بازپخش پیدا نشد';

  @override
  String get rvLoadFailed => 'بازپخش بارگذاری نشد';

  @override
  String get rvLoadingTitle => 'بارگذاری بازپخش...';

  @override
  String get rvLoading => 'بارگذاری بازپخش...';

  @override
  String get rvGoBack => 'بازگشت';

  @override
  String get rvScore => 'امتیاز';

  @override
  String get rvLevel => 'سطح';

  @override
  String get rvFrame => 'فریم';

  @override
  String get rvTime => 'زمان';

  @override
  String get rvNoFrameData => 'فریمی ثبت نشده';

  @override
  String get rvSpeedLabel => 'سرعت: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 خوردن خوراکی $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ گرفتن قدرت $type';
  }

  @override
  String get unEmpty => 'نام کاربری نمی‌تواند خالی باشد';

  @override
  String get unSetFailed => 'نام کاربری ثبت نشد';

  @override
  String get unPickTitle => 'نام کاربری‌تان را انتخاب کنید';

  @override
  String get unPickBody =>
      'در جدول برترین‌ها با این نام دیده می‌شوید. یکی برایتان انتخاب کرده‌ایم — نگهش دارید یا عوضش کنید.';

  @override
  String get unLabel => 'نام کاربری';

  @override
  String get unSaving => 'در حال ذخیره...';

  @override
  String get unContinue => 'ادامه';

  @override
  String get unChangeAnytime => 'هر وقت خواستید از تنظیمات عوضش کنید.';

  @override
  String unMinLength(Object min) {
    return 'نام کاربری باید دست‌کم $min نویسه باشد';
  }

  @override
  String unMaxLength(Object max) {
    return 'نام کاربری نباید بیشتر از $max نویسه باشد';
  }

  @override
  String get unPattern =>
      'نام کاربری باید با حرف شروع شود و فقط حروف، اعداد و زیرخط داشته باشد';

  @override
  String get unReserved => 'این نام کاربری رزرو شده و قابل استفاده نیست';

  @override
  String get unTaken => 'این نام کاربری قبلاً گرفته شده';

  @override
  String get unUpdateFailed => 'نام کاربری تغییر نکرد';

  @override
  String pcVersionLine(Object version) {
    return 'نسخه $version · برای ادامه، آن را بخوانید و بپذیرید';
  }

  @override
  String get pcTabPrivacy => 'سیاست حریم خصوصی';

  @override
  String get pcTabTerms => 'شرایط استفاده';

  @override
  String get pcAgree =>
      'نسخه تازه سیاست حریم خصوصی و شرایط استفاده را خوانده‌ام و می‌پذیرم';

  @override
  String get pcContinue => 'ادامه';

  @override
  String lgAvailableAt(Object url) {
    return 'این سند در $url در دسترس است.';
  }

  @override
  String get lgUnavailable =>
      'این سند فعلاً در دسترس نیست. بعداً دوباره امتحان کنید.';

  @override
  String get auTitle => 'برای خرید حساب بسازید';

  @override
  String get auBody =>
      'با حساب مهمان می‌توانید بازی کنید و پیشرفت را روی دستگاه نگه دارید، ولی خرید و اشتراک ممکن نیست. برای خرید، حسابی را وصل کنید — سکه‌ها، ظاهرها و رکوردهایتان سر جایشان می‌مانند.';

  @override
  String get auSignInTitle => 'پیشرفتتان را ذخیره کنید';

  @override
  String get auSignInBody =>
      'حسابی را وصل کنید تا سکه‌ها، ظاهرها و رکوردهایتان امن بماند و روی هر دستگاهی بازی کنید. چیزی از داشته‌هایتان از دست نمی‌رود.';

  @override
  String get auApple => 'ادامه با Apple';

  @override
  String get auAppleSub =>
      'با Apple ID خود وارد شوید. ایمیلتان می‌تواند خصوصی بماند.';

  @override
  String get auGoogle => 'ادامه با Google';

  @override
  String get auGoogleSub => 'سریع‌ترین راه. با حساب Google خود وارد شوید.';

  @override
  String get auLinked => 'حساب وصل شد. حالا می‌توانید خرید کنید.';

  @override
  String get auEmail => 'ساخت حساب با ایمیل';

  @override
  String get auEmailSub =>
      'هر ایمیل و رمزی که خودتان بخواهید. بازیابی روی هر دستگاه.';

  @override
  String get auNotNow => 'الان نه';

  @override
  String get auErrCredentialInUse =>
      'این مشخصات از قبل به حساب دیگری وصل است. با همان وارد شوید.';

  @override
  String get auErrAlreadyLinked => 'این حساب از قبل وصل است.';

  @override
  String get auErrRequiresRecentLogin =>
      'برای امنیت، پیش از اتصال دوباره وارد حساب شوید.';

  @override
  String get auErrNetwork => 'خطای شبکه. اتصال خود را بررسی کنید.';

  @override
  String get auErrGeneric => 'اتصال حساب انجام نشد. دوباره امتحان کنید.';

  @override
  String get sroSettingUpTitle => 'در حال ساخت حساب شما…';

  @override
  String get sroSettingUpBody =>
      'برای اولین بازی آماده می‌شویم. این کار فقط یک بار انجام می‌شود.';

  @override
  String get sroLoadingTitle => 'بارگذاری داده‌های قبلی شما…';

  @override
  String get sroLoadingBody =>
      'دریافت آمار، دستاوردها، سکه‌ها و موارد بازشده از فضای ابری.';

  @override
  String get sroRestoringTitle => 'بازیابی پیشرفت شما…';

  @override
  String get sroRestoringBody =>
      'همه‌چیز به این دستگاه می‌آید. برنامه را نبندید.';

  @override
  String get sroDoneTitle => 'تمام شد!';

  @override
  String get sroDoneBody => 'پیشرفت شما بازیابی شد.';

  @override
  String get sroFailedTitle => 'داده‌های شما بازیابی نشد';

  @override
  String get sroFailedBody =>
      'الان به فضای ابری وصل نشدیم. اینترنت خود را بررسی کنید و دوباره امتحان کنید. بدون بازیابی هم می‌توانید ادامه دهید — دفعه بعد که برنامه را باز کنید دوباره تلاش می‌کنیم.';

  @override
  String get sroTryAgain => 'تلاش دوباره';

  @override
  String get sroContinueAnyway => 'به هر حال ادامه';

  @override
  String get ssiOfflinePending => 'آفلاین - با وصل شدن، تغییرات همگام می‌شود';

  @override
  String get ssiSyncing => 'همگام‌سازی...';

  @override
  String get ssiAllSynced => 'همه داده‌ها همگام است';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد همگام نشد',
      one: '$count مورد همگام نشد',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد در انتظار همگام‌سازی',
      one: '$count مورد در انتظار همگام‌سازی',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'آفلاین';

  @override
  String get rvoLoadingAd => 'بارگذاری تبلیغ…';

  @override
  String get tbTimesUp => 'وقت تمام شد!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'ادامه دهید · $seconds ث';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'تماشای تبلیغ — ‎+$seconds ث';
  }

  @override
  String get tbEndRun => 'پایان دور';

  @override
  String get dbTitle => 'جایزه روزانه';

  @override
  String get dbClaimToday => 'جایزه امروزتان را بگیرید!';

  @override
  String get dbComeBack => 'فردا دوباره بیایید!';

  @override
  String dbDayChip(Object day) {
    return 'ر$day';
  }

  @override
  String get dbTodaysReward => 'جایزه امروز';

  @override
  String get dbAlreadyClaimed => 'امروز گرفته‌اید';

  @override
  String get dbClaim => 'دریافت جایزه';

  @override
  String get dbClaim2x => 'دریافت 2× — تماشای تبلیغ';

  @override
  String get npPrimerTitle => 'از دستش ندهید!';

  @override
  String get npPrimerBody =>
      'روزی فقط یکی دو اعلان می‌فرستیم — یادآور چالش روزانه و رویدادهای ویژه.\n\nقول می‌دهیم مزاحمتان نشویم. 🐍';

  @override
  String get npMaybeLater => 'شاید بعداً';

  @override
  String get npAllSet => '🎉 همه‌چیز آماده!';

  @override
  String get npTurnOn => 'روشن کن';

  @override
  String get npSoftTitle => 'باخبرتان کنیم؟';

  @override
  String get npSoftBody =>
      'اعلان‌ها را روشن کنید تا چالش‌های روزانه و زنجیره‌تان را یادآوری کنیم — به‌علاوه خبرهای بزرگ مثل هدیه پریمیوم رایگان و رویدادهای ویژه.\n\nروزی یکی دو تا، بدون مزاحمت. 🐍';

  @override
  String get npNotNow => 'الان نه';

  @override
  String get npEnable => 'روشن کردن اعلان‌ها';

  @override
  String get aroUnlocked => 'دستاورد باز شد';

  @override
  String get aroTapToContinue => 'برای ادامه لمس کنید';

  @override
  String get aroSkip => 'رد کردن';

  @override
  String aroSkipCount(Object count) {
    return 'رد کردن ($count)';
  }

  @override
  String get luLevelUp => 'سطح بالاتر!';

  @override
  String luReached(Object level) {
    return 'به سطح $level رسیدید';
  }

  @override
  String get luNice => 'عالی';

  @override
  String get cfTapContinue => 'برای ادامه هر جا را لمس کنید';

  @override
  String get cfTapSkip => 'برای رد کردن هر جا را لمس کنید';

  @override
  String get xgTitle => 'خروج از بازی؟';

  @override
  String get xgBody =>
      'مطمئنید که می‌خواهید خارج شوید؟ پیشرفت این بازی از دست می‌رود.';

  @override
  String get xgExit => 'خروج';

  @override
  String get rgTitle => 'شروع دوباره بازی؟';

  @override
  String get rgBody =>
      'مطمئنید که می‌خواهید از نو شروع کنید؟ دور فعلی از دست می‌رود.';

  @override
  String get rgRestart => 'از نو';

  @override
  String get ccTitle => 'چطور بازی می‌کنید؟';

  @override
  String get ccBody =>
      'یکی را انتخاب کنید — هر وقت خواستید از تنظیمات ← کنترل‌ها عوضش کنید.';

  @override
  String get ccSwipe => 'کشیدن انگشت';

  @override
  String get ccSwipeSub => 'برای پیچیدن، هر جای زمین انگشت بکشید.';

  @override
  String get ccDpad => 'دکمه‌های جهت';

  @override
  String get ccDpadSub => 'دکمه‌های جهت روی صفحه.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 $coins سکه به کیف شما اضافه شد!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'تماشای تبلیغ — ‎+$coins سکه';
  }

  @override
  String get rcNoAd => 'الان تبلیغی در دسترس نیست';

  @override
  String get raOptIn => 'اختیاری — ببینید و جایزه بگیرید';

  @override
  String get compassSemantics => 'نشانگر جهت کشیدن';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 جایزه روزانه دوبرابر شد — $coins سکه اضافه!';
  }

  @override
  String get nsNewNotification => 'یک اعلان تازه دارید';

  @override
  String get nsAchievementUnlocked => '🏆 دستاورد باز شد!';

  @override
  String get nsDailyReminderTitle => '🐍 وقت بازی Snake Classic است!';

  @override
  String get nsDailyReminderBody =>
      'چالش روزانه را کامل کنید و در جدول برترین‌ها بالا بروید!';

  @override
  String get mpErrMatchmaking => 'حریفی پیدا نشد. دوباره امتحان کنید.';

  @override
  String get mpErrCreateFailed => 'بازی ساخته نشد';

  @override
  String get mpErrJoinFailed =>
      'ورود به بازی انجام نشد. شاید پر باشد یا وجود نداشته باشد.';

  @override
  String get mpErrReadyFailed => 'وضعیت آمادگی به‌روز نشد';

  @override
  String get mpErrStartFailed => 'بازی شروع نشد';

  @override
  String get mpErrStartTimeout =>
      'شروع بازی بیش از حد طول کشید. دوباره امتحان کنید.';

  @override
  String get mpErrReconnectFailed => 'به مسابقه دوباره وصل نشدیم.';

  @override
  String get mpErrConnectionLost => 'اتصال قطع شد — مسابقه ادامه پیدا نکرد.';

  @override
  String get mpErrMatchEndedAway => 'وقتی نبودید مسابقه تمام شد.';

  @override
  String get mpErrWaitingReady => 'در انتظار آماده شدن همه بازیکنان';

  @override
  String get mpErrOnlyHost => 'فقط میزبان می‌تواند بازی را شروع کند';

  @override
  String get mpErrSessionExpired =>
      'زمان این بازی گذشته است. یک بازی جدید بسازید';

  @override
  String get mpErrAlreadyStarted => 'این بازی شروع شده است';

  @override
  String get mpErrNeedTwoPlayers => 'مسابقه دقیقاً 2 بازیکن می‌خواهد';

  @override
  String get mpErrSignIn => 'برای بازی چندنفره وارد حساب شوید';

  @override
  String get mpErrReconnectExpired => 'زمان اتصال دوباره تمام شد';

  @override
  String get mpErrCheckInternet => 'اتصال قطع شد. اینترنت خود را بررسی کنید';

  @override
  String get mpErrUnableJoin => 'ورود به اتاق انجام نشد. دوباره امتحان کنید';

  @override
  String get mpErrGeneric => 'مشکلی پیش آمد. دوباره امتحان کنید';

  @override
  String stDurSeconds(Object s) {
    return '$s ث';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m د';
  }

  @override
  String stDurHours(Object h) {
    return '$h س';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m د $s ث';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h س $m د';
  }

  @override
  String wqClaimable(Object count) {
    return '$count آماده دریافت';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '‎+$coins سکه، ‎+$xp XP بتل‌پس';
  }

  @override
  String get insPoints10 => '10 امتیاز';

  @override
  String get insPoints25 => '25 امتیاز';

  @override
  String get insPoints50 => '50 امتیاز';

  @override
  String get unRules =>
      '• 3 تا 20 نویسه\n• شروع با یک حرف\n• فقط حروف، اعداد و زیرخط';

  @override
  String get dcTitleScoreEasy => 'امتیاز تازه‌کار';

  @override
  String get dcTitleScoreMedium => 'بازیکن ماهر';

  @override
  String get dcTitleScoreHard => 'استاد امتیاز';

  @override
  String get dcTitleFoodEasy => 'مار گرسنه';

  @override
  String get dcTitleFoodMedium => 'وقت ضیافت';

  @override
  String get dcTitleFoodHard => 'سیری‌ناپذیر';

  @override
  String get dcTitleSurvivalEasy => 'بازمانده';

  @override
  String get dcTitleSurvivalMedium => 'استقامت';

  @override
  String get dcTitleSurvivalHard => 'جاودانه';

  @override
  String get dcTitleGamesEasy => 'بازیکن تفننی';

  @override
  String get dcTitleGamesMedium => 'پیگیر';

  @override
  String get dcTitleGamesHard => 'معتاد ماربازی';

  @override
  String get dcTitleModeEasy => 'عاشق کلاسیک';

  @override
  String get dcTitleModeMedium => 'استاد ذن';

  @override
  String get dcTitleModeHard => 'دیو سرعت';

  @override
  String dcDescScore(Object target) {
    return 'در یک بازی دست‌کم $target امتیاز بگیرید';
  }

  @override
  String dcDescFood(Object target) {
    return 'امروز $target خوراکی بخورید';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'در یک بازی $target ثانیه دوام بیاورید';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'امروز $target بازی انجام دهید',
      one: 'امروز $target بازی انجام دهید',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'به سکه‌هایتان اضافه شد · ادامه دهید';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · ‎+$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target بازی در $mode انجام دهید',
      one: '$target بازی در $mode انجام دهید',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'گرم کردن هفتگی';

  @override
  String get wqTitleScoreMedium => 'واکنش‌های تیزتر';

  @override
  String get wqTitleScoreHard => 'قهرمان امتیاز';

  @override
  String get wqTitleFoodEasy => 'تنقلات هفتگی';

  @override
  String get wqTitleFoodMedium => 'پرخور';

  @override
  String get wqTitleFoodHard => 'شکم بی‌ته';

  @override
  String get wqTitleGamesEasy => 'پنج‌تا در هفته';

  @override
  String get wqTitleGamesMedium => 'عادت خوب';

  @override
  String get wqTitleGamesHard => 'دونده ماراتن';

  @override
  String get wqTitleSurvivalEasy => 'خزیدن دودقیقه‌ای';

  @override
  String get wqTitleSurvivalMedium => 'خزیدن پنج‌دقیقه‌ای';

  @override
  String get wqTitleSurvivalHard => 'خزیدن ده‌دقیقه‌ای';

  @override
  String get wqTitleTournament => 'پای ثابت تورنمنت';

  @override
  String get wqTitleDailyEasy => 'اهل کار هرروزه';

  @override
  String get wqTitleDailyMedium => 'کاربلد روزانه';

  @override
  String wqDescScore(Object target) {
    return 'در یک بازی $target امتیاز بگیرید';
  }

  @override
  String wqDescFood(Object target) {
    return 'این هفته $target خوراکی بخورید';
  }

  @override
  String wqDescGames(Object target) {
    return 'این هفته $target بازی انجام دهید';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'در یک بازی $target ثانیه دوام بیاورید';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target بازی تورنمنت انجام دهید',
      one: '$target بازی تورنمنت انجام دهید',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'این هفته $target چالش روزانه را کامل کنید';
  }

  @override
  String tnNameDaily(Object date) {
    return 'چالش روزانه - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'قهرمانی هفتگی - هفته $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'جایزه بزرگ ماه - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'در چالش 24 ساعته امروز برای بالاترین امتیاز رقابت کنید! بهترین‌ها سکه و افتخار می‌برند.';

  @override
  String get tnDescWeekly =>
      'نبرد بزرگ هفته! با بهترین بازیکنان برای جایزه‌های بزرگ رقابت کنید.';

  @override
  String get tnDescMonthly =>
      'بزرگ‌ترین تورنمنت ماه! ثابت کنید استاد بی‌رقیب بازی مار هستید.';

  @override
  String tnRewardRank(Object rank) {
    return 'رتبه $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'جایزه سکه برای رتبه $rank';
  }

  @override
  String get achTitleScore1500 => 'روی دور';

  @override
  String get achDescScore1500 => 'در یک بازی 1,500 امتیاز بگیرید';

  @override
  String get achTitleScore3000 => 'رو به اوج';

  @override
  String get achDescScore3000 => 'در یک بازی 3,000 امتیاز بگیرید';

  @override
  String get achTitleScore7500 => 'بی‌امان';

  @override
  String get achDescScore7500 => 'در یک بازی 7,500 امتیاز بگیرید';

  @override
  String get achTitleScore15000 => 'شکارچی برتر';

  @override
  String get achDescScore15000 => 'در یک بازی 15,000 امتیاز بگیرید';

  @override
  String get achTitleScore35000 => 'ذهن ماشینی';

  @override
  String get achDescScore35000 => 'در یک بازی 35,000 امتیاز بگیرید';

  @override
  String get achTitleScore75000 => 'فراتر از انسان';

  @override
  String get achDescScore75000 => 'در یک بازی 75,000 امتیاز بگیرید';

  @override
  String get achTitleScore250000 => 'ربع میلیون';

  @override
  String get achDescScore250000 => 'در یک بازی 250,000 امتیاز بگیرید';

  @override
  String get achTitleBeyondTime => 'فراتر از زمان';

  @override
  String get achDescBeyondTime => 'در یک بازی 45 دقیقه دوام بیاورید';

  @override
  String get achTitleHourbound => 'یک ساعت تمام';

  @override
  String get achDescHourbound => 'در یک بازی یک ساعت کامل دوام بیاورید';

  @override
  String get achTitleSnakeDevotee => 'شیفته مار';

  @override
  String get achDescSnakeDevotee => '2,500 بازی انجام دهید';

  @override
  String get achTitleTenThousandClub => 'باشگاه ده‌هزارتایی‌ها';

  @override
  String get achDescTenThousandClub => '10,000 بازی انجام دهید';

  @override
  String get achTitleZenVeteran => 'کهنه‌کار ذن';

  @override
  String get achDescZenVeteran => '100 بازی ذن را تمام کنید';

  @override
  String get achTitleSpeedVeteran => 'کهنه‌کار سرعت';

  @override
  String get achDescSpeedVeteran => '100 بازی چالش سرعت را تمام کنید';

  @override
  String get achTitleMultifoodVeteran => 'کهنه‌کار چند خوراکی';

  @override
  String get achDescMultifoodVeteran => '100 بازی چند خوراکی را تمام کنید';

  @override
  String get achTitleTimeattackVeteran => 'کهنه‌کار نبرد با زمان';

  @override
  String get achDescTimeattackVeteran => '100 بازی نبرد با زمان را تمام کنید';

  @override
  String get achTitleSurvivalVeteran => 'کهنه‌کار بقا';

  @override
  String get achDescSurvivalVeteran => '100 بازی بقا را تمام کنید';

  @override
  String get achTitlePumInitiate => 'تازه‌کار جنون';

  @override
  String get achDescPumInitiate => '10 بازی جنون قدرت‌ها را تمام کنید';

  @override
  String get achTitlePumVeteran => 'کهنه‌کار جنون';

  @override
  String get achDescPumVeteran => '100 بازی جنون قدرت‌ها را تمام کنید';

  @override
  String get achTitlePerfectInitiate => 'ناب‌گرا';

  @override
  String get achDescPerfectInitiate => '10 دور بازی بی‌نقص را تمام کنید';

  @override
  String get achTitlePerfectVeteran => 'انضباط';

  @override
  String get achDescPerfectVeteran => '100 دور بازی بی‌نقص را تمام کنید';

  @override
  String get achTitleZen10000 => 'سرریز ذن';

  @override
  String get achDescZen10000 => 'در حالت ذن 10,000 امتیاز بگیرید';

  @override
  String get achTitleSpeed5000 => 'مثل برق';

  @override
  String get achDescSpeed5000 => 'در چالش سرعت 5,000 امتیاز بگیرید';

  @override
  String get achTitleMultifood10000 => 'بوفه بی‌پایان';

  @override
  String get achDescMultifood10000 => 'در چند خوراکی 10,000 امتیاز بگیرید';

  @override
  String get achTitleTimeattack5000 => 'مسابقه با ساعت';

  @override
  String get achDescTimeattack5000 => 'در نبرد با زمان 5,000 امتیاز بگیرید';

  @override
  String get achTitlePum2000 => 'شارژ کامل';

  @override
  String get achDescPum2000 => 'در جنون قدرت‌ها 2,000 امتیاز بگیرید';

  @override
  String get achTitlePerfect1000 => 'دور بی‌عیب';

  @override
  String get achDescPerfect1000 => 'در بازی بی‌نقص 1,000 امتیاز بگیرید';

  @override
  String get achTitleComboSingularity => 'تکینگی کمبو';

  @override
  String get achDescComboSingularity => 'در یک بازی به کمبوی 200x برسید';

  @override
  String get achTitleWorldSerpent => 'مار جهان';

  @override
  String get achDescWorldSerpent => 'طول مار را به 750 برسانید';

  @override
  String get achTitleLightspeed => 'سرعت نور';

  @override
  String get achDescLightspeed => 'در یک بازی به سطح 30 برسید';

  @override
  String get achTitlePowerOverwhelming => 'قدرت بی‌حد';

  @override
  String get achDescPowerOverwhelming => 'در کل 5,000 قدرت بگیرید';

  @override
  String get achTitleGreedIsGood => 'طمع خوب است';

  @override
  String get achDescGreedIsGood => '25 قدرت ضریب امتیاز بگیرید';

  @override
  String get achTitleTimeBender => 'خم‌کننده زمان';

  @override
  String get achDescTimeBender => '25 قدرت اسلوموشن بگیرید';

  @override
  String get achTitleGastronome => 'خوراک‌شناس';

  @override
  String get achDescGastronome => 'در کل 100,000 خوراکی بخورید';

  @override
  String get achTitleLivingLegend => 'افسانه زنده';

  @override
  String get achDescLivingLegend => 'در کل 50,000,000 امتیاز جمع کنید';

  @override
  String get achTitlePerpetualMotion => 'حرکت ابدی';

  @override
  String get achDescPerpetualMotion =>
      '50 بازی پیاپی (هر کدام دست‌کم 30 ثانیه)';

  @override
  String get achTitleImmaculate => 'بی‌لکه';

  @override
  String get achDescImmaculate => '100 بازی بی‌نقص انجام دهید';

  @override
  String get achTitleFortnightFaithful => 'وفادار دوهفته‌ای';

  @override
  String get achDescFortnightFaithful => '14 روز پیاپی بازی کنید';

  @override
  String get achTitleSteadySnake => 'مار باثبات';

  @override
  String get achDescSteadySnake => 'در 100 بازی دست‌کم 30 ثانیه دوام بیاورید';

  @override
  String get achTitleMarathonMonth => 'روحیه ماراتن';

  @override
  String get achDescMarathonMonth =>
      'در 1,000 بازی دست‌کم 30 ثانیه دوام بیاورید';

  @override
  String get achTitleLunchtimeLegend => 'افسانه وقت ناهار';

  @override
  String get achDescLunchtimeLegend =>
      'بین 12 ظهر و 2 بعدازظهر یک بازی را تمام کنید';

  @override
  String get achTitleVersusFirstWin => 'حریف لرزید';

  @override
  String get achDescVersusFirstWin => 'اولین دوئلتان را ببرید';

  @override
  String get achTitleVersusWins10 => 'پای ثابت دوئل';

  @override
  String get achDescVersusWins10 => '10 دوئل را ببرید';

  @override
  String get achTitleVersusWins50 => 'قهرمان میدان';

  @override
  String get achDescVersusWins50 => '50 دوئل را ببرید';

  @override
  String get achTitleVersusHouse5 => 'مهمان خانه';

  @override
  String get achDescVersusHouse5 => 'مار خانگی را 5 بار شکست دهید';

  @override
  String get achTitleVersusBeatExpert => 'قانون خانه';

  @override
  String get achDescVersusBeatExpert => 'مار خانگی را در اوج قدرتش شکست دهید';

  @override
  String get achTitleVersusHumanWin => 'حریف شایسته';

  @override
  String get achDescVersusHumanWin => 'در دوئل یک بازیکن واقعی را شکست دهید';

  @override
  String get achTitleVersusBlowout => 'قاطعانه';

  @override
  String get achDescVersusBlowout =>
      'دوئلی را با 50 امتیاز اختلاف یا بیشتر ببرید';

  @override
  String get achTitleCloseCall => 'از بیخ گوش';

  @override
  String get achDescCloseCall => 'در آخرین لحظه از یک برخورد فرار کنید';

  @override
  String get achTitleCloseCall25 => 'چابک مثل گربه';

  @override
  String get achDescCloseCall25 => '25 بار در آخرین لحظه از برخورد فرار کنید';

  @override
  String get achTitleCloseCall100 => 'هفت‌جان';

  @override
  String get achDescCloseCall100 => '100 بار در آخرین لحظه از برخورد فرار کنید';

  @override
  String get achTitleDoubleEscape => 'فرار دوباره';

  @override
  String get achDescDoubleEscape =>
      'در یک بازی 2 بار در آخرین لحظه از برخورد فرار کنید';

  @override
  String get achTitleThemeCollector3 => 'طراح داخلی';

  @override
  String get achDescThemeCollector3 => '3 تم پریمیوم داشته باشید';

  @override
  String get achTitleThemeCollector6 => 'صاحب گالری';

  @override
  String get achDescThemeCollector6 => '6 تم پریمیوم داشته باشید';

  @override
  String get achTitleDressedUp => 'خوش‌تیپ';

  @override
  String get achDescDressedUp => 'یک بازی را با اسکین و دنباله تمام کنید';

  @override
  String get achTitleSeasonalStyle => 'تیپ فصلی';

  @override
  String get achDescSeasonalStyle => 'یک بازی را با تم زمان‌محدود تمام کنید';

  @override
  String get achTitleSeasonTier10 => 'کوهنورد فصل';

  @override
  String get achDescSeasonTier10 => 'به پله 10 فصل برسید';

  @override
  String get achTitleSeasonTier30 => 'قله فصل';

  @override
  String get achDescSeasonTier30 => 'به پله 30 فصل برسید';

  @override
  String get achTitleQuestSweep => 'همه یک‌جا';

  @override
  String get achDescQuestSweep =>
      'همه مأموریت‌های هفتگی را در یک هفته کامل کنید';

  @override
  String get achTitleChristmasRun => 'روز برفی';

  @override
  String get achDescChristmasRun => 'روز کریسمس یک بازی را تمام کنید';

  @override
  String get achTitleNewYearRun => 'شروع تازه';

  @override
  String get achDescNewYearRun => 'روز اول سال میلادی یک بازی را تمام کنید';

  @override
  String get legalNoticePrefix => 'با بازی کردن، این‌ها را می‌پذیرید: ';

  @override
  String get legalNoticeAnd => ' و ';

  @override
  String get dayOneReminderTitle => 'مارتان دلتنگ شماست 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'رکوردتان $score است. می‌توانید بشکنیدش؟';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'یک دور سریع؟ اولین رکوردتان منتظر است.';

  @override
  String get rvAteFoodUnknown => '🍎 خوردن خوراکی';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ گرفتن قدرت';

  @override
  String get boardTall => 'بلند';

  @override
  String get boardTallDesc => 'صفحه گوشی را پر می‌کند — جای بیشتر برای حرکت';

  @override
  String get boardTallPlus => 'بلند پلاس';

  @override
  String get boardTallPlusDesc => 'میدانی بزرگ‌تر به شکل گوشی';

  @override
  String get mpErrReadyTimeout =>
      'مسابقه شروع نشد — همه آماده نبودند. برای تلاش دوباره «یافتن حریف» را بزنید.';

  @override
  String get mpErrHostDidNotStart =>
      'میزبان مسابقه را شروع نکرد. برای تلاش دوباره «یافتن حریف» را بزنید.';

  @override
  String get mpErrNoResult =>
      'مسابقه تمام شد، ولی نتیجه‌اش به این دستگاه نرسید.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'اعلام آمادگی · $seconds ث';
  }

  @override
  String get mpLobbyWaitingOpponentReady => 'در انتظار آماده شدن حریف…';

  @override
  String get gameDirectionalPad => 'دکمه‌های جهت';

  @override
  String get gamePauseGame => 'توقف بازی';

  @override
  String get gameResumeGame => 'ادامه بازی';

  @override
  String get gameLeaveMatch => 'خروج از مسابقه';

  @override
  String get gameSteerUp => 'هدایت به بالا';

  @override
  String get gameSteerDown => 'هدایت به پایین';

  @override
  String get gameSteerLeft => 'هدایت به چپ';

  @override
  String get gameSteerRight => 'هدایت به راست';

  @override
  String get mpTurnBlocked => 'نمی‌شود';

  @override
  String get insHudPause => 'دکمه توقف';

  @override
  String get insHudPauseDesc => 'توقف یا ادامه — بالای صفحه بازی، سمت راست';

  @override
  String get insDpad => 'دکمه‌های جهت روی صفحه';

  @override
  String get insDpadDesc => 'چهار دکمه، هر کدام برای یک جهت';

  @override
  String get insControlsNote =>
      'نوع و اندازه کنترل‌ها را از تنظیمات ← کنترل‌ها یا حین بازی از منوی توقف انتخاب کنید.';

  @override
  String get insVersus => 'دوئل';

  @override
  String get insVersusOnline => '1v1 آنلاین';

  @override
  String get insVersusOnlineDesc => 'قوانین کلاسیک، دو مار، یک زمین، هم‌زمان';

  @override
  String get insVersusQuick => 'بازی سریع';

  @override
  String get insVersusQuickDesc => 'خودش برایتان حریف پیدا می‌کند';

  @override
  String get insVersusRoom => 'اتاق خصوصی';

  @override
  String get insVersusRoomDesc =>
      'اتاق بسازید و کدش را بفرستید، یا وارد اتاق دوستتان شوید';

  @override
  String get homeVersusCta => 'دوئل';

  @override
  String get homeVersusSubtitle => '1v1 کلاسیک · بازی سریع یا دعوت دوست';

  @override
  String get hwVersusTitle => 'با دیگران بازی کنید';

  @override
  String get hwVersusMsg =>
      'دوئل یعنی 1v1 کلاسیک آنلاین. «بازی سریع» برایتان حریف پیدا می‌کند، یا اتاق خصوصی بسازید و دوستتان را دعوت کنید.';

  @override
  String get hwHelpTitle => 'چیز دیگری؟';

  @override
  String get hwHelpMsg =>
      'تنظیمات، جام‌ها، بازپخش‌ها، تورنمنت‌ها، دوستان و قوانین: همه پشت همین چرخ‌دنده است.';

  @override
  String get insOnPhone => 'روی این دستگاه';

  @override
  String get insOnKeyboard => 'با کیبورد';

  @override
  String get insSwipe => 'کشیدن';

  @override
  String get insSwipeDesc => 'هر جای صفحه انگشت بکشید: بالا، پایین، چپ یا راست';

  @override
  String get insFoodNote =>
      'خوراکی‌ها تصادفی ظاهر می‌شوند. هر چه کمیاب‌تر، باارزش‌تر.';

  @override
  String get insGoldenApple => 'سیب طلایی';

  @override
  String get insGoldenAppleDesc => '100 امتیاز · چند ثانیه بعد می‌رود';

  @override
  String get insDietBerry => 'توت رژیمی';

  @override
  String get insDietBerryDesc => '5 امتیاز · 3 خانه کوتاه‌تر';

  @override
  String get rvAteGoldenApple => '✨ سیب طلایی!';

  @override
  String get rvAteDietBerry => '🫐 توت رژیمی: 3 تا کوتاه‌تر';

  @override
  String get insCombos => 'کمبو';

  @override
  String get insCombosBody =>
      'پشت سر هم بخورید تا کمبو بسازید: 5 لقمه پیاپی ‎×1.5، 10 لقمه ‎×2 و 20 لقمه ‎×3. شش ثانیه بدون خوراکی آن را صفر می‌کند (در حالت ذن هرگز).';

  @override
  String get insPowerUps => 'قدرت‌ها';

  @override
  String get insPowerUpsBody =>
      'گاهی یکی روی زمین ظاهر می‌شود. از رویش رد شوید تا فوری کار کند.';

  @override
  String get insModes => 'حالت‌های بازی';

  @override
  String get insModesNote =>
      'همه رایگان. در صفحه اصلی با ◀ ▶ حالت را عوض کنید.';

  @override
  String get settingsSectionYourGame => 'بازی شما';

  @override
  String get settingsStatisticsSubtitle => 'همه دورهایی که بازی کرده‌اید';

  @override
  String get settingsReplaysSubtitle => 'دورهای ذخیره‌شده را دوباره ببینید';

  @override
  String get updateAvailableTitle => 'به‌روزرسانی تازه آمد';

  @override
  String updateAvailableBody(String version) {
    return 'نسخه $version بازی Snake Classic در App Store است. برای تازه‌ترین امکانات و اصلاحات به‌روزرسانی کنید.';
  }

  @override
  String get updateRequiredTitle => 'به‌روزرسانی لازم است';

  @override
  String get updateRequiredBody =>
      'این نسخه Snake Classic دیگر پشتیبانی نمی‌شود. برای ادامه بازی، از App Store به‌روزرسانی کنید.';

  @override
  String get updateActionUpdate => 'به‌روزرسانی';

  @override
  String get updateActionLater => 'بعداً';

  @override
  String get updateOpenStoreFailed => 'باز کردن App Store ممکن نشد';

  @override
  String get updateRequiredBodyPlay =>
      'این نسخه Snake Classic دیگر پشتیبانی نمی‌شود. برای ادامه بازی، از Google Play به‌روزرسانی کنید.';

  @override
  String get updateOpenPlayFailed => 'باز کردن Google Play ممکن نشد';

  @override
  String get lbHomeHint => 'مار را به یک بلوک ببرید. یا لمس کنید. فرقی ندارد.';

  @override
  String get lbDailyAllFed => 'همه سیر شدند. تا فردا.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'حالت $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'رکورد شما';

  @override
  String get lbPlay => 'بازی';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'دوئل';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · ریتینگ $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'روزانه $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'تازه می‌شود تا $time · ‎+$coins¢';
  }

  @override
  String get lbHomeSeason => 'فصل';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز مانده',
      one: '$days روز مانده',
    );
    return 'پله $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'رتبه‌ها';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · رو به بالا';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'بهترین دور: $score';
  }

  @override
  String get lbHomeStore => 'فروشگاه';

  @override
  String get lbHomeStoreSub => 'اسکین، تم، دنباله';

  @override
  String get lbHomeProfile => 'پروفایل';

  @override
  String get lbHomeMenu => 'منو';

  @override
  String get lbTipLabel => 'نکته';

  @override
  String get lbTip1 => 'دیوار تکان نمی‌خورد. شما چرا.';

  @override
  String get lbTip2 => 'کمبو بعد از 6 ثانیه می‌پرد. بجوید.';

  @override
  String get lbTip3 => 'حالت ذن دیوار ندارد. ولی هنوز شما را دارد.';

  @override
  String get lbTip4 => 'بازی آسان در جدول ثبت نمی‌شود. خجالت ندارد.';

  @override
  String get lbTip5 => 'خوراکی جایزه 25 می‌ارزد. ویژه 50. طمع مجانی است.';

  @override
  String get lbTip6 => 'زودتر بکشید. مار اهل حرکت ناگهانی نیست.';

  @override
  String get lbTip7 => 'بازی بی‌نقص: دو بار روی یک خانه نروید. موفق باشید.';

  @override
  String get lbTip8 => 'بازیکنان Pro رایگان احیا می‌شوند. گفته باشیم.';

  @override
  String lbSplashStatus(String pct) {
    return 'سیب‌ها گرم می‌شوند… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · هیچ ماری آسیب ندید';
  }

  @override
  String get lbSetupTitle => 'آماده‌سازی';

  @override
  String get lbSetupSubtitle => 'انتخاب با شما. همه حالت‌ها رایگان. تا همیشه.';

  @override
  String get lbSetupMode => 'حالت';

  @override
  String lbSetupModesAside(String count) {
    return '$count حالت · 0 دیوار پولی';
  }

  @override
  String get lbSetupBoard => 'زمین';

  @override
  String get lbSetupDifficulty => 'درجه سختی';

  @override
  String get lbSetupLoadout => 'تجهیزات';

  @override
  String get lbSetupGet => 'بگیرید';

  @override
  String get lbBoardTall => 'بلند';

  @override
  String get lbModeLineClassic => 'دیوار گاز می‌گیرد.';

  @override
  String get lbModeLineZen => 'بدون دیوار. فقط آرامش.';

  @override
  String get lbModeLineSpeed => 'تند. بعد تندتر.';

  @override
  String get lbModeLineMultiFood => 'بوفه باز است.';

  @override
  String get lbModeLineSurvival => '3 جان. عاقلانه خرج کنید.';

  @override
  String get lbModeLineTimeAttack => '3 دقیقه. همه را بخورید.';

  @override
  String get lbModeLinePowerUp => 'قدرت. خیلی زیاد.';

  @override
  String get lbModeLinePerfect => 'هیچ خانه‌ای دو بار نه.';

  @override
  String get lbDiffEasyLine => 'تمرینی · بدون رتبه';

  @override
  String get lbDiffNormalLine => 'سرعت کلاسیک';

  @override
  String get lbDiffHardLine => 'برای پزدهنده‌ها';

  @override
  String lbComboWarm(String mult) {
    return '‎×$mult گرم';
  }

  @override
  String lbComboHot(String mult) {
    return '‎×$mult داغ · باز هم بخورید';
  }

  @override
  String lbComboFire(String mult) {
    return '‎×$mult شعله‌ور';
  }

  @override
  String get lbComboDecay => 'یک چیزی بخورید. الان.';

  @override
  String get lbComboBroken => 'کمبو پرید. پیش می‌آید.';

  @override
  String lbLevelUp(String level) {
    return 'سطح $level · حالا تندتر';
  }

  @override
  String lbLevelShort(String level) {
    return 'سطح $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'شکست‌ناپذیر · $secs ث';
  }

  @override
  String get lbPowerInvincibleLine => 'دیوارها فقط جنبه پیشنهادی دارند';

  @override
  String lbPowerSpeed(String secs) {
    return 'شتاب · $secs ث';
  }

  @override
  String get lbPowerSpeedLine => 'محکم بنشینید';

  @override
  String lbPowerSlow(String secs) {
    return 'اسلوموشن · $secs ث';
  }

  @override
  String get lbPowerSlowLine => 'کیف کنید';

  @override
  String lbPowerScore(String secs) {
    return '2× امتیاز · $secs ث';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'آهنربا · $secs ث';
  }

  @override
  String get lbRewindReady => 'بازگشت آماده است';

  @override
  String perkLevelReached(int level) {
    return 'رسیدید به سطح $level';
  }

  @override
  String get perkPickTitle => 'یکی را بردارید';

  @override
  String get perkShield => 'نفس تازه';

  @override
  String get perkShieldDesc =>
      'برخورد بعدی به‌جای باخت، 2 ثانیه به عقب برمی‌گردد';

  @override
  String get perkSlow => 'آهسته‌تر';

  @override
  String get perkSlowDesc => '20 ثانیه اسلوموشن';

  @override
  String get perkDouble => 'امتیاز دوبرابر';

  @override
  String get perkDoubleDesc => '20 ثانیه امتیاز 2×';

  @override
  String get perkMagnetDesc => '20 ثانیه خوراکی‌های نزدیک را به دهانتان می‌کشد';

  @override
  String lbPowerEnding(String name, String secs) {
    return 'پایان $name · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 ثانیه مانده. با وقار هول کنید.';

  @override
  String lbLifeLost(String left) {
    return '1 جان رفت · $left تا مانده';
  }

  @override
  String lbHudLen(String len) {
    return 'طول $len';
  }

  @override
  String get lbScoreLabel => 'امتیاز';

  @override
  String get lbTurnLeft => 'به چپ';

  @override
  String get lbTurnRight => 'به راست';

  @override
  String get lbSwipeToSteer => 'بکشید تا بپیچد';

  @override
  String get lbPauseTitle => 'توقف';

  @override
  String get lbPauseLine => 'سیب صبر می‌کند. احتمالاً.';

  @override
  String get lbResume => 'ادامه';

  @override
  String get lbResumeSub => '3 · 2 · 1، بعد شروع';

  @override
  String get lbRestart => 'از نو';

  @override
  String get lbRestartSub => 'همین حالت';

  @override
  String get lbPauseSettings => 'تنظیمات';

  @override
  String get lbPauseSettingsSub => 'کنترل‌ها · صدا';

  @override
  String get lbQuit => 'خروج به منو';

  @override
  String get lbQuitSub => 'دور اینجا تمام می‌شود';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'تا اینجا · $score امتیاز · طول $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'بنگ!';

  @override
  String lbCrashWall1(String len) {
    return 'با طول $len دیوار را بوسیدید.';
  }

  @override
  String get lbCrashWall2 => 'دیوار از اول آنجا بود.';

  @override
  String get lbCrashWall3 => 'دیوارها: از ازل بی‌شکست.';

  @override
  String get lbCrashWallScore => 'دیوار: 1 · شما: 0';

  @override
  String get lbCrashSelfTitle => 'آخ.';

  @override
  String get lbCrashSelf1 => 'خودتان را گاز گرفتید. چرا؟';

  @override
  String get lbCrashSelf2 => 'دم: ظاهراً خیلی خوشمزه.';

  @override
  String get lbCrashSelf3 => 'خودخوری شناسایی شد.';

  @override
  String get lbCrashTimeTitle => 'وقت تمام';

  @override
  String get lbCrashTime1 => 'وقت تمام شد. سیب‌ها در رفتند.';

  @override
  String lbCrashTime2(String food) {
    return 'سه دقیقه، $food سیب. دمتان گرم.';
  }

  @override
  String get lbCrashStepTitle => 'پا گذاشتید.';

  @override
  String get lbCrashStep1 => 'روی مسیر خودتان رفتید. بازی بی‌نقص نمی‌بخشد.';

  @override
  String get lbCrashQuitTitle => 'در رفتید.';

  @override
  String get lbCrashQuit1 => 'خودتان دور را تمام کردید. ما چیزی ندیدیم.';

  @override
  String get lbCrashGeneric => 'پایان بازی.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'یک شانس دیگر؟';

  @override
  String lbSeconds(String secs) {
    return '$secsث';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'طول $len و هر $score امتیاز می‌ماند.';
  }

  @override
  String get lbReviveWatch => 'تماشای تبلیغ · رایگان';

  @override
  String lbRevivePay(String cost) {
    return 'پرداخت $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'دارید: $coins';
  }

  @override
  String get lbReviveDecline => 'نه، امتیازم را نشان بده';

  @override
  String get lbRevivePro => 'احیا · رایگان با Pro';

  @override
  String get lbReviveProHint => 'بازیکنان Pro رایگان احیا می‌شوند. گفته باشیم.';

  @override
  String get lbGoBest => 'بهترین';

  @override
  String lbGoBehind(String gap) {
    return '‎−$gap';
  }

  @override
  String get lbGoBehindLine => 'خیلی نزدیک. (نه واقعاً.)';

  @override
  String get lbGoNewBest => 'رکورد جدید!';

  @override
  String get lbGoNewBestLine => 'این یکی را قاب کنید.';

  @override
  String lbGoRun(String run) {
    return 'دور $run';
  }

  @override
  String get lbGoChartTitle => 'دور شما، از سر تا دم';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food خوراکی · اوج ‎×$combo';
  }

  @override
  String get lbGoChartCaption => 'هر ستون یک خوراکی · بلندتر، خوشمزه‌تر';

  @override
  String get lbGoNoBites =>
      'این دور چیزی نخوردید. نمودار از اولین لقمه شروع می‌شود.';

  @override
  String get lbAgain => 'دوباره';

  @override
  String get lbGoContinue => 'ادامه';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ یا تبلیغ · طول $len می‌ماند';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'رایگان با Pro · طول $len می‌ماند';
  }

  @override
  String get lbGoRevive => 'احیا';

  @override
  String get lbGoReviveWatchAd => 'تماشای تبلیغ';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'یا $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'رایگان · PRO';

  @override
  String get lbGoReviveTimedOut => 'وقت گذشت';

  @override
  String lbGoEarned(String coins) {
    return '‎+$coins¢ گرفتید';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready روزانه آماده · ‎+$coins¢ · ‎+$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'هنوز جایزه‌ای نیست · ادامه دهید';

  @override
  String get lbClaim => 'دریافت';

  @override
  String get lbGoDoubleCoins => '2× سکه · تبلیغ';

  @override
  String get lbGoWatchReplay => 'تماشای بازپخش';

  @override
  String get lbHome => 'خانه';

  @override
  String get lbDailyTitle => 'روزانه';

  @override
  String get lbDailySubtitle => 'روزی سه لقمه. به دستور پزشک.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done از $total انجام شد';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'زنجیره: $days روز',
      one: 'زنجیره: $days روز',
    );
    return '$_temp0 · تازه می‌شود تا $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'تازه می‌شود تا $time';
  }

  @override
  String get lbClaimAll => 'دریافت همه';

  @override
  String get lbClaimAllDouble => 'دریافت همه ‎×2';

  @override
  String get lbClaimAllDoubleLine => 'یک تبلیغ کوتاه، دوبرابر جایزه';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'مأموریت‌های هفتگی · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'جایزه بزرگ یکشنبه می‌رسد';

  @override
  String get lbWeeklyTitle => 'هفتگی';

  @override
  String get lbWeeklySubtitle => 'لقمه‌های بزرگ‌تر. هفت روز فرصت دارید.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'بازی $mode';
  }

  @override
  String get lbTrophiesTitle => 'جام‌ها';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked از $total. آن $locked تای دیگر قضاوتتان می‌کنند.';
  }

  @override
  String get lbFilterAll => 'همه';

  @override
  String lbFilterUnlocked(String count) {
    return 'بازشده $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'قفل $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% کامل · $claimed دریافت‌شده · $waiting در انتظار';
  }

  @override
  String get lbClaimed => 'گرفتید';

  @override
  String lbCoinsReward(String coins) {
    return '‎+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'فصل';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز مانده',
      one: '$days روز مانده',
    );
    return '$season · $_temp0. قدرشان را بدانید.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · فصل تمام شد. بعدی در راه است.';
  }

  @override
  String get lbTier => 'پله';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'مسیر PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp از $need XP تا پله $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'بعدی · پله $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n پله مانده. تندتر بخورید.',
      one: '$n پله مانده. تندتر بخورید.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n پله',
      one: '$n پله',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '‎+$xp XP · تماشای تبلیغ';
  }

  @override
  String get lbYouAreHere => 'شما اینجایید';

  @override
  String get lbFree => 'رایگان';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'رتبه‌ها';

  @override
  String get lbRanksSubtitle => 'بر اساس بهترین دور شما. بدون استرس.';

  @override
  String get lbTabGlobal => 'جهانی';

  @override
  String get lbTabWeekly => 'هفتگی';

  @override
  String get lbTabFriends => 'دوستان';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · شما · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'شما · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$gap تا $leader. بیشتر بخورید.';
  }

  @override
  String get lbRanksLeader => 'شما اول هستید. همه دنبالتان‌اند.';

  @override
  String get lbRanksEasyOnly => 'بازی آسان رتبه ندارد. معمولی منتظر شماست.';

  @override
  String get lbRanksOffline => 'رتبه‌ها اینترنت می‌خواهند. مار شما نه.';

  @override
  String get lbRanksEmpty => 'هنوز کسی اینجا نیست. اولین نفر باشید.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دور',
      one: '$n دور',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'پروفایل';

  @override
  String get lbProfileSubtitle => 'مار شما به روایت آمار.';

  @override
  String get lbFunFact => 'جالب است';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies پای سیب',
      one: '$pies پای سیب',
    );
    return '$apples سیب خوردید. یعنی حدود $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقیقه',
      one: '$minutes دقیقه',
    );
    return '$_temp0 خزیدن. آب بخورید.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups قدرت',
      one: '$powerups قدرت',
    );
    return '$_temp0 گرفتید. طمع‌کار دوست‌داشتنی.';
  }

  @override
  String get lbSynced => 'پیشرفت همگام است';

  @override
  String get lbSyncedLine => 'آفلاینید؟ بازی کنید. بعداً همگام می‌کنیم.';

  @override
  String get lbSyncPending => 'در انتظار همگام‌سازی';

  @override
  String get lbGuest => 'بازی به‌عنوان مهمان';

  @override
  String get lbGuestLine => 'حسابی را وصل کنید تا این مار همیشه بماند.';

  @override
  String lbSignedInWith(String provider) {
    return 'وارد شده · $provider';
  }

  @override
  String get lbStatBest => 'بهترین';

  @override
  String get lbStatGames => 'بازی‌ها';

  @override
  String get lbStatPlayTime => 'زمان بازی';

  @override
  String get lbStatAverage => 'میانگین';

  @override
  String get lbStatFood => 'خوراکی خورده';

  @override
  String get lbStatPowerups => 'قدرت‌ها';

  @override
  String get lbStats => 'آمار';

  @override
  String get lbReplays => 'بازپخش‌ها';

  @override
  String get lbFriends => 'دوستان';

  @override
  String get lbTrophies => 'جام‌ها';

  @override
  String lbFriendsOn(String count) {
    return '$count آنلاین';
  }

  @override
  String get lbStoreTitle => 'فروشگاه';

  @override
  String get lbStoreSubPro => 'بدون تبلیغ. کلی تیپ. انتخاب با شما.';

  @override
  String get lbStoreSubCoins => 'سکه برای کم‌حوصله‌ها.';

  @override
  String get lbStoreSubThemes => 'زمین جدید، همان عادت‌های بد.';

  @override
  String get lbStoreSubSkins => 'همان مار. خیلی خوش‌تیپ‌تر.';

  @override
  String get lbStoreSubTrails => 'ردی بگذارید.';

  @override
  String get lbStoreSubPowerups => 'تقلب کوچولو. کاملاً قانونی.';

  @override
  String get lbSnakeCoins => 'سکه‌های مار';

  @override
  String lbFreeCoins(String coins) {
    return '‎+$coins¢ رایگان';
  }

  @override
  String get lbFreeCoinsLine => 'یک تبلیغ کوتاه ببینید';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'بدون تبلیغ. حتی یکی. هرگز.';

  @override
  String get lbProPerkRevive => 'در هر دور یک احیای رایگان';

  @override
  String lbProPerkThemes(String count) {
    return 'بازی در هر $count دنیای نقاشی‌شده';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'استفاده از هر $skins اسکین و $trails دنباله';
  }

  @override
  String get lbProPerkCoins => 'دوبرابر سریع‌تر به هدف‌های سکه‌ای برسید';

  @override
  String get lbMonthly => 'ماهانه';

  @override
  String get lbYearly => 'سالانه';

  @override
  String get lbPerMonth => 'در ماه';

  @override
  String get lbGoPro => 'تهیه PRO';

  @override
  String get lbProActive => 'PRO فعال';

  @override
  String get lbProActiveLine => 'ممنون که پشت مار ایستاده‌اید.';

  @override
  String get lbStoreFooter =>
      'قیمت‌ها از فروشگاه برنامه شما می‌آید. هر زمان می‌توانید لغو کنید.';

  @override
  String get lbRestorePurchases => 'بازیابی خریدها';

  @override
  String get lbRestoreAccountHint =>
      'بیش از یک حساب دارید؟ خریدها روی همان حسابی می‌مانند که با آن خریده‌اید. برای بازیابی با همان وارد شوید.';

  @override
  String get settingsRestoreSubtitle => 'با حسابی که خرید کرده‌اید وارد شوید';

  @override
  String get purchaseOtherAccountTitle => 'خرید با حساب دیگر';

  @override
  String get purchaseOtherAccountBody =>
      'این خرید وقتی انجام شده که با حساب Snake Classic دیگری وارد شده بودید و روی همان حساب می‌ماند. اگر بیش از یک حساب دارید، با همان حسابی وارد شوید که با آن خریده‌اید.';

  @override
  String lbBuyPrice(String price) {
    return 'خرید · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'خرید · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'یا رایگان با Pro';

  @override
  String get lbEquipped => 'فعال';

  @override
  String get lbEquip => 'استفاده';

  @override
  String get lbSkinTagGolden => 'پولدار. مشهور. کمی ازخودراضی.';

  @override
  String get lbSkinTagFire => 'دست نزنید، داغ است.';

  @override
  String get lbSkinTagIce => 'زیر فشار هم خونسرد.';

  @override
  String get lbSkinTagElectric => 'سرعتش برق از سر می‌پراند.';

  @override
  String get lbSkinTagRainbow => 'همه رنگ‌ها. یک‌جا.';

  @override
  String get lbSkinTagNeon => 'از فضا هم پیداست.';

  @override
  String get lbSkinTagShadow => 'حالا می‌بینیدش.';

  @override
  String get lbSkinTagGalaxy => 'یک دنیا در دلش.';

  @override
  String get lbSkinTagCrystal => 'با احتیاط حمل شود.';

  @override
  String get lbSkinTagCosmic => 'به بزرگی کائنات.';

  @override
  String get lbSkinTagDragon => 'قانوناً اژدها نیست.';

  @override
  String get lbSettingsTitle => 'تنظیمات';

  @override
  String get lbSettingsSubtitle => 'دستکاری کنید تا به دلتان بنشیند.';

  @override
  String get lbControls => 'کنترل‌ها';

  @override
  String get lbCtrlSwipe => 'کشیدن';

  @override
  String get lbCtrlSwipeSub => 'هر جا';

  @override
  String get lbCtrlDpad => 'جهت‌ها';

  @override
  String get lbCtrlDpadSub => '4 جهت';

  @override
  String get lbCtrlTurn => 'پیچیدن';

  @override
  String get lbCtrlTurnSub => 'چپ · راست';

  @override
  String get lbCtrlStick => 'استیک';

  @override
  String get lbCtrlStickSub => 'شناور';

  @override
  String get lbCtrlTagSwipe => 'کلاسیک';

  @override
  String get lbCtrlTagDpad => 'دقیق';

  @override
  String get lbCtrlTagTurn => 'راحت';

  @override
  String get lbCtrlTagStick => 'انتخاب سازنده';

  @override
  String get gameJoystickHintDetail => 'به بالا، پایین، چپ یا راست بکشید';

  @override
  String get lbGameplay => 'بازی';

  @override
  String get lbMode => 'حالت';

  @override
  String get lbBoard => 'زمین';

  @override
  String get lbDifficulty => 'درجه سختی';

  @override
  String get lbCrashReplay => 'بازپخش برخورد';

  @override
  String get lbCrashReplaySub => 'چقدر به رویتان بیاوریم';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'نرخ نوسازی بالا';

  @override
  String get settingsHighRefreshUnavailable => 'روی این صفحه در دسترس نیست';

  @override
  String get lbTheme => 'تم';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free رایگان · $premium پریمیوم';
  }

  @override
  String get lbSoundFeel => 'صدا و حس';

  @override
  String get lbSoundFx => 'جلوه‌های صوتی';

  @override
  String get lbSoundFxSub => 'قرچ‌قروچ، همان‌طور که باید';

  @override
  String get lbMusic => 'موسیقی';

  @override
  String get lbHaptics => 'لرزش';

  @override
  String get lbHapticsSub => 'لرزش کوچک با هر لقمه';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'نرم مثل کره (اگر گوشی‌تان بکشد)';

  @override
  String get lbReplayTutorial => 'مرور دوباره آموزش';

  @override
  String get lbPrivacy => 'حریم خصوصی';

  @override
  String get lbVersusTitle => 'دوئل';

  @override
  String get lbVersusSubtitle => 'آدم‌های واقعی. مارهای واقعی. کل‌کل واقعی.';

  @override
  String get lbWins => 'برد';

  @override
  String get lbLosses => 'باخت';

  @override
  String get lbDraws => 'مساوی';

  @override
  String get lbRating => 'ریتینگ';

  @override
  String get lbQuickMatch => 'بازی سریع';

  @override
  String get lbQuickMatchLine =>
      '1v1 کلاسیک. چند ثانیه‌ای برایتان حریف پیدا می‌کنیم.';

  @override
  String get lbFindMatch => 'یافتن حریف';

  @override
  String lbSearching(String secs) {
    return 'بو کشیدن رد حریف… $secs ث';
  }

  @override
  String get lbCancel => 'لغو';

  @override
  String get lbGotCode => 'کد دارید؟';

  @override
  String get lbGotCodeLine => 'شش حرف. کوچک و بزرگ فرقی ندارد. رفاقت شاید.';

  @override
  String get lbCreateRoom => 'ساخت اتاق';

  @override
  String get lbCreateRoomLine => 'دوستتان را دعوت کنید. یا رقیبتان را.';

  @override
  String get lbHouseSnake =>
      'کسی آنلاین نیست؟ مار خانگی بعد از 15 ثانیه می‌آید. کری هم نمی‌خواند.';

  @override
  String get lbTournamentsLive => 'تورنمنت‌ها · زنده';

  @override
  String get lbTournamentsLine => 'برنز رایگان · ورودی نقره و طلا';

  @override
  String get lbRoomTitle => 'اتاق';

  @override
  String get lbRoomSubtitle => 'کد را بفرستید. با دلهره منتظر بمانید.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'بازیکنان $count/$max';
  }

  @override
  String get lbYou => 'شما';

  @override
  String get lbRival => 'حریف';

  @override
  String get lbWaitingYou => 'در انتظار · آماده را بزنید، قهرمان';

  @override
  String get lbWaiting => 'در انتظار';

  @override
  String get lbReadyThem => 'آماده · با نگاه تهدیدآمیز گرم می‌کند';

  @override
  String get lbReadyYou => 'آماده · با اعصاب فولادی';

  @override
  String get lbReadyCheck => 'اعلام آمادگی';

  @override
  String get lbReady => 'آماده';

  @override
  String get lbLeaveRoom => 'خروج از اتاق';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'زنده';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival با $gap امتیاز جلوست. چه بی‌ادب.';
  }

  @override
  String lbMatchAhead(String gap) {
    return '$gap امتیاز جلویید. مغرور نشوید.';
  }

  @override
  String get lbMatchTied => 'مساوی مساوی. چیزی بخورید.';

  @override
  String get lbVictory => 'پیروزی';

  @override
  String lbVictoryLine(String rival) {
    return 'از $rival مارتر بودید.';
  }

  @override
  String get lbDefeat => 'شکست';

  @override
  String lbDefeatLine(String rival) {
    return 'این یکی را $rival برد.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'هر دو مار برخورد کردند. امتیاز حریف برنده‌اش کرد.';

  @override
  String lbDefeatLine2(String rival) {
    return 'حالا دیگر $rival را نمی‌شود تحمل کرد.';
  }

  @override
  String get lbDraw => 'مساوی';

  @override
  String get lbDrawLine => 'تعادل کامل. یک بار دیگر؟';

  @override
  String get lbVersusFooterVictory =>
      'هر برد فقط یعنی باید از عنوانتان دفاع کنید.';

  @override
  String get lbVersusFooterDraw => 'هر تساوی فقط یعنی یک بازی دیگر لازم است.';

  @override
  String get lbVersusFooterDefeat => 'هر باخت فقط یعنی یک انتقام در راه است.';

  @override
  String get lbFinal => 'پایان';

  @override
  String get lbMatchOver => 'مسابقه تمام شد.';

  @override
  String get lbLength => 'طول';

  @override
  String get lbSurvived => 'زمان بقا';

  @override
  String get lbRematch => 'بازی مجدد';

  @override
  String get lbBackToLobby => 'بازگشت به لابی';

  @override
  String get lbAdBreak => 'وقت تبلیغ';

  @override
  String lbAdBreakLine(String coins) {
    return 'حالا یک تبلیغ پخش می‌شود. کاملش را برای $coins سکه می‌بینید؟';
  }

  @override
  String get lbAdBreakLine2 => 'یا یک تبلیغ کوتاه بدون سکه ببینید.';

  @override
  String lbAdStartsIn(String secs) {
    return 'شروع تا $secs · یا تبلیغ کوتاه را بزنید';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '‎+$coins¢ در پایان';
  }

  @override
  String get lbWatchNow => 'تماشا کنید';

  @override
  String get lbShortAd => 'تبلیغ کوتاه';

  @override
  String get lbAdBackHint => 'حرکت بازگشت هم تبلیغ کوتاه را انتخاب می‌کند.';

  @override
  String get lbAdStarting => 'شروع تبلیغ…';

  @override
  String get lbNoAdNow => 'الان تبلیغی نیست. کمی بعد دوباره امتحان کنید.';

  @override
  String get lbServerDown =>
      'سرورهای ما به دیوار خوردند. پیشرفتتان روی این گوشی امن است.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · حریف واقعی';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جایزه آماده',
      one: '$count جایزه آماده',
    );
    return 'پله $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'در هر دور XP بگیرید';

  @override
  String get lbMenuHowToPlay => 'روش بازی';

  @override
  String get lbMenuTournaments => 'تورنمنت‌ها';

  @override
  String get lbMenuAbout => 'درباره';

  @override
  String get lbMenuHowToPlaySub => 'کنترل، حالت‌ها، قدرت‌ها';

  @override
  String get lbMenuAboutSub => 'نسخه، سازندگان، حقوقی';

  @override
  String get lbMenuFriendsSub => 'رقیب اضافه کنید، ببینید کی هست';

  @override
  String get lbMenuTrophiesSub => 'هدف‌هایی برای باز کردن';

  @override
  String get lbLoadFailedTitle => 'بارگذاری نشد';

  @override
  String get lbLoadFailedLine =>
      'اتصال را بررسی کنید و دوباره امتحان کنید. پیشرفتتان روی این گوشی امن است.';

  @override
  String get lbSetupLoadoutNone => 'یکی را انتخاب کنید';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name آماده';
  }

  @override
  String lbOwnedCount(String count) {
    return '‎×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'آماده · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'مهمان می‌تواند بازی کند و پیشرفت را روی دستگاه نگه دارد، ولی خرید ممکن نیست. هر وقت خواستید مشترک شوید یا خرید کنید، با Apple، Google یا ایمیل وارد شوید.';

  @override
  String get lbGuestNoteNoApple =>
      'مهمان می‌تواند بازی کند و پیشرفت را روی دستگاه نگه دارد، ولی خرید ممکن نیست. هر وقت خواستید مشترک شوید یا خرید کنید، با Google یا ایمیل وارد شوید.';

  @override
  String get lbAuthLegalTitle => 'حریم خصوصی + شرایط';

  @override
  String get lbConsentTitle => 'شرایط تازه شد';

  @override
  String get lbEmailTitle => 'ایمیل';

  @override
  String get lbEmailLinkTitle => 'ذخیره پیشرفت';

  @override
  String get lbUsernameTitle => 'نام کاربری';

  @override
  String get lbShowPassword => 'نمایش رمز عبور';

  @override
  String get lbHidePassword => 'پنهان کردن رمز عبور';

  @override
  String get lbSignedIn => 'وارد شده';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'ایمیل';

  @override
  String get lbStatsSubtitle => 'همه دورها شمرده شده. حتی بدهایش.';

  @override
  String get lbTrendUp => 'رو به رشد';

  @override
  String get lbTrendDown => 'رو به افت';

  @override
  String get lbTrendFlat => 'ثابت';

  @override
  String get lbReplaysSubtitle => 'روی همین دستگاه. هیچ‌وقت آپلود نمی‌شود.';

  @override
  String get lbReplayTitle => 'بازپخش';

  @override
  String get lbReplayEnded => 'پایان';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'توقف';

  @override
  String get lbReplayPrevFrame => 'فریم قبلی';

  @override
  String get lbReplayNextFrame => 'فریم بعدی';

  @override
  String get lbFriendsSubtitle => 'مارهایی که می‌شناسید. رقیب‌هایی که می‌برید.';

  @override
  String lbDurDayHour(String d, String h) {
    return '$dروز $hس';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز پیاپی',
      one: '$days روز پیاپی',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points پوئن';
  }

  @override
  String get lbRefresh => 'تازه‌سازی';

  @override
  String get lbRouteErrorTitle => 'رد گم شد';

  @override
  String get lbRouteErrorBody => 'این صفحه در این نسخه بازی وجود ندارد.';

  @override
  String get lbRouteErrorHome => 'بازگشت به خانه';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'حرکت‌ها و کلیدها';

  @override
  String get lbCtrlReferenceSub => 'کار هر حرکت و هر کلید';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme، قفل';
  }

  @override
  String get lbLanguageRow => 'زبان برنامه';

  @override
  String get lbPerYearBestValue => 'در سال · به‌صرفه‌ترین';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'در سال\n$perMonth/ماه';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'حراج PRO: $percent% تخفیف';
  }

  @override
  String storeSaleEnds(String date) {
    return 'تا $date. طرح شما با قیمت حراج تمدید می‌شود.';
  }

  @override
  String storeSaleChip(int percent) {
    return '$percent% آف';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return '$percent% تخفیف Pro';
  }

  @override
  String storeSavePercent(int percent) {
    return '$percent% صرفه‌جویی';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days روز رایگان، سپس $price$period. اگر پیش از پایان دوره آزمایشی لغو کنید، چیزی کسر نمی‌شود.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period، تمدید خودکار. هر زمان می‌توانید لغو کنید.';
  }

  @override
  String get lbProAlsoIncluded => 'همچنین شامل';

  @override
  String get lbFreeTrack => 'مسیر رایگان';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. قدرش را بدانید.';
  }

  @override
  String get lbEndsIn => 'پایان تا';

  @override
  String get lbStartsIn => 'شروع تا';

  @override
  String get dfTitle => 'حس بازی چطور است؟';

  @override
  String get dfBody => 'از 1 تا 5 امتیاز دهید. نوشتن نظر اختیاری است.';

  @override
  String get dfLow => 'نه چندان';

  @override
  String get dfHigh => 'عاشقشم';

  @override
  String dfRatingOption(int rating) {
    return '$rating از 5';
  }

  @override
  String get dfFixFirst => 'اول کدام را درست کنیم؟ (اختیاری)';

  @override
  String get dfTooHard => 'خیلی سخت';

  @override
  String get dfCommentLabel => 'نظر (اختیاری)';

  @override
  String get dfSend => 'ارسال';

  @override
  String get dfNotNow => 'الان نه';

  @override
  String get dfThanks => 'ممنون — واقعاً کمک می‌کند.';

  @override
  String get lbHomeFreePowerUp => 'قدرت';

  @override
  String get lbHomeFreePowerUpSub => 'رایگان · تبلیغ کوتاه';

  @override
  String get lbHomePowerUps => 'قدرت‌ها';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count آماده · یکی را بردارید';
  }

  @override
  String get controlsHintSwipe => 'برای پیچیدن بکشید';

  @override
  String get controlsHintButtons => 'برای پیچیدن دکمه‌های جهت را بزنید';

  @override
  String get controlsHintTurn => 'برای پیچیدن چپ یا راست را بزنید';

  @override
  String get goNextUp => 'بعدی';

  @override
  String goNextSeasonTier(Object tier) {
    return 'فصل · پله $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '‎+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'فردا · روز $day · ‎+$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'جایزه امروز در خانه منتظر است · ‎+$coins¢';
  }

  @override
  String get goRemindTitle => 'فردا یادم بیاور';

  @override
  String goRemindBody(Object score) {
    return 'یک یادآوری برای شکستن $score. همین.';
  }

  @override
  String get goRemindSet => 'یادآور برای فردا تنظیم شد';

  @override
  String get settingsSectionMoreGames => 'بازی‌های دیگر ما';

  @override
  String get moreGamesTitle => 'بازی‌های ما';

  @override
  String get moreGamesSubtitle => 'بازی‌های دیگر سازندگان Snake Classic.';

  @override
  String get moreGamesMenuSub => 'پازل، دونده، تیراندازی';

  @override
  String get moreGamesSpaceShooter =>
      'تیراندازی فضایی پیکسلی، مثل گوشی قدیمی‌تان';

  @override
  String get moreGamesSpaceShooterMore =>
      'صفحهٔ سبز، پیکسل‌های درشت و یک غول در پایان هر مرحله. با صفحه‌کلید عددی، جوی‌استیک یا فقط با انگشت هدایت کنید.';

  @override
  String get moreGamesOurPick => 'انتخاب ما';

  @override
  String get moreGamesGet => 'دریافت رایگان';

  @override
  String get moreGamesOffline => 'بدون اینترنت';

  @override
  String moreGamesLevels(int count) {
    return '$count مرحله';
  }

  @override
  String moreGamesModes(int count) {
    return '$count حالت';
  }

  @override
  String get moreGamesDaily => 'هر روز یک چالش تازه';

  @override
  String get moreGamesNoTimers => 'بدون محدودیت زمان';

  @override
  String get moreGamesSolvable => 'همیشه حل‌شدنی';

  @override
  String get moreGamesWorldRanks => 'رتبه‌بندی جهانی';

  @override
  String get moreGamesSunstone =>
      'دونده معبد: بکشید، بپرید و از جگوارها جلو بزنید';

  @override
  String get moreGamesPourfect => 'پازل آرام مرتب‌سازی توپ، حتی آفلاین';

  @override
  String get moreGamesScrewOut =>
      'پازل آرام: پیچ‌ها را باز کنید و صفحه‌ها را آزاد کنید';

  @override
  String get moreGamesGridwell =>
      'پازل منطقی نونوگرام: تصویر پیکسلی را پیدا کنید';

  @override
  String get moreGamesJadewell =>
      'ماهجونگ تک‌نفره: کاشی‌ها را جفت و زمین را خالی کنید';

  @override
  String get moreGamesFeatherwell =>
      'پازل دنج مرتب‌سازی پرنده‌ها: هر دسته به آواز اضافه می‌کند';

  @override
  String get updatePlayOfferBody =>
      'نسخه جدید Snake Classic آماده است. به‌روزرسانی حدود یک دقیقه طول می‌کشد و بعد بازی خودش دوباره باز می‌شود.';

  @override
  String get updateActionUpdateNow => 'الان به‌روز کنید';

  @override
  String get ctrlButtonSize => 'اندازه دکمه';

  @override
  String get ctrlSizeSmall => 'کوچک';

  @override
  String get ctrlSizeNormal => 'معمولی';

  @override
  String get ctrlSizeLarge => 'بزرگ';

  @override
  String get ctrlSizeExtraLarge => 'بزرگ‌تر';

  @override
  String get ctrlSwipeSensitivity => 'حساسیت کشیدن';

  @override
  String get ctrlSensitivityLow => 'کم';

  @override
  String get ctrlSensitivityNormal => 'معمولی';

  @override
  String get ctrlSensitivityHigh => 'زیاد';

  @override
  String get ctrlIntroTitle => 'کنترل را انتخاب کنید';

  @override
  String get ctrlIntroBody =>
      'کشیدن، دکمه‌های جهت، دکمه‌های پیچیدن یا استیک: هر طور راحت‌ترید هدایت کنید. هر وقت خواستید عوضش کنید.';

  @override
  String get ctrlIntroTune =>
      'از تنظیمات ← کنترل‌ها یا منوی توقف، دکمه‌ها را بزرگ‌تر کنید، جای دکمه‌های جهت را عوض کنید یا حساسیت کشیدن را تغییر دهید.';

  @override
  String get ctrlIntroPlay => 'بازی';

  @override
  String get abTitle => 'درباره';

  @override
  String get abSubtitle => 'بازی و کسی که آن را می‌سازد.';

  @override
  String get abTheGame => 'بازی';

  @override
  String get abGameStory =>
      'بازی Snake Classic همان ماری است که با آن بزرگ شدید، ساخته‌شده برای امروز. یک لمس و بازی شروع می‌شود: 8 حالت، 11 دنیای نقاشی‌شده، هر روز یک چالش تازه و دوئل 1v1 زنده. نه شلوغی، نه عجله. فقط شما، مار و سیب بعدی.';

  @override
  String get abInside => 'داخل بازی';

  @override
  String get abYourStory => 'داستان شما تا اینجا';

  @override
  String get abNoGamesYet =>
      'داستان شما با اولین بازی شروع می‌شود. بفرمایید، سیب منتظر است.';

  @override
  String get abStatGames => 'بازی‌ها';

  @override
  String get abStatBest => 'بهترین';

  @override
  String get abStatFood => 'سیب خورده‌شده';

  @override
  String get abStatTime => 'زمان بازی';

  @override
  String abPlayingSince(String date) {
    return 'بازیکن از $date';
  }

  @override
  String get abMadeBy => 'سازنده';

  @override
  String get abDevRole => 'سازنده مستقل';

  @override
  String get abDevNote =>
      'سلام، من Pranta هستم. Snake Classic را تنها می‌سازم و هر به‌روزرسانی با حرف‌های بازیکنان شروع می‌شود. اگر چیزی درست نیست یا ایده‌ای دارید، خوشحال می‌شوم بشنوم.';

  @override
  String get abWebsite => 'وب‌سایت';

  @override
  String get abFeedback => 'ارسال بازخورد';

  @override
  String get abFeedbackSub => 'ایده، باگ، هر چیزی';

  @override
  String get abThanks => 'ممنونیم';

  @override
  String get abThanksBody =>
      'به همه کسانی که بازی می‌کنند، امتیاز می‌دهند و می‌نویسند: ممنونیم. مار به لطف شما بزرگ می‌شود.';

  @override
  String get crChipHowToPlay => 'روش بازی';

  @override
  String get tuTitle => 'تم جدید باز شد';

  @override
  String tuBody(String theme) {
    return '$theme تا 24 ساعت آینده مال شماست. همین حالا امتحانش کنید یا بعداً از تنظیمات یا فروشگاه انتخابش کنید.';
  }

  @override
  String get tuTry => 'امتحان کنید';

  @override
  String get tuLater => 'بعداً';

  @override
  String get storeProOneTime =>
      'ترجیح می‌دهید یک بار پرداخت کنید؟ حذف تبلیغات خرید یک‌باره است.';

  @override
  String get storeProDownloads => 'بیش از 50,000 دانلود. ممنونیم!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ در Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '$count کوتاه‌تر';
  }

  @override
  String get hintBonus => 'خوراکی طلایی: 25 امتیاز';

  @override
  String get hintSpecial => 'ستاره: 50 امتیاز';

  @override
  String get hintGolden => 'سیب طلایی: 100 امتیاز!';

  @override
  String get hintBerry => 'توت آبی: 3 تا کوتاه‌تر شدید';

  @override
  String get hintSpeed => 'شتاب: تندتر، با امتیاز دوبرابر';

  @override
  String get hintShield => 'سپر: از دیوار و خودتان رد شوید';

  @override
  String get hintScore => 'هر لقمه، امتیاز دوبرابر';

  @override
  String get hintSlow => 'اسلوموشن: وقت دارید بپیچید';

  @override
  String get hintMagnet => 'آهنربا: خوراکی نزدیک خودش می‌آید';

  @override
  String get hintRewind => 'بازگشت زمان: برخورد بعدی پاک می‌شود';

  @override
  String lbLevelGift(String level) {
    return 'سطح $level · قدرت جایزه';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'شتاب · 2× · $secs ث';
  }

  @override
  String get goTipTap => 'نکته: روی همان سمت صفحه بزنید که می‌خواهید بپیچید.';

  @override
  String get goTipWall => 'نکته: چند خانه پیش از دیوار بپیچید.';

  @override
  String get goTipTail => 'نکته: بین سر و دم کمی فاصله بگذارید.';

  @override
  String goTryMode(String mode) {
    return 'امتحان $mode';
  }

  @override
  String get pfTitle => 'بگویید چه مشکلی هست';

  @override
  String get pfRowSubtitle => 'مستقیم به دست سازنده می‌رسد';

  @override
  String get pfControls => 'کنترل‌ها';

  @override
  String get pfAds => 'تبلیغات';

  @override
  String get pfPerformance => 'کندی یا اشکال';

  @override
  String get pfOther => 'چیز دیگر';

  @override
  String get pfMessage => 'چه شد؟';

  @override
  String get pfMessageOptional => 'چه شد؟ (اختیاری)';

  @override
  String get pfSentWith =>
      'همراه با نسخه بازی، مدل گوشی و تنظیمات کنترل شما فرستاده می‌شود.';

  @override
  String get pfFailed => 'ذخیره نشد. دوباره امتحان کنید.';

  @override
  String get ccQuestion => 'کنترل‌ها چطورند؟';

  @override
  String get ccGood => 'خوب';

  @override
  String get ccNotGreat => 'نه چندان';

  @override
  String get ccPickTitle => 'کنترل بهتری پیدا کنید';

  @override
  String get ccPickBody =>
      'برای تغییر، یک کنترل را بزنید. همان لحظه ذخیره می‌شود.';

  @override
  String get ccPickDone => 'تمام';

  @override
  String get raceTitle => 'رقابت با رکورد خود';

  @override
  String get raceLine =>
      'مار نیمه‌شفاف بهترین دورتان را دنبال کنید. همان خوراکی‌ها، بدون قدرت.';

  @override
  String get raceSetPace => 'رکورد بسازید';

  @override
  String raceAhead(String gap) {
    return '$gap جلوتر';
  }

  @override
  String raceBehind(String gap) {
    return '$gap عقب‌تر';
  }

  @override
  String get raceEven => 'شانه‌به‌شانه';

  @override
  String get raceAgain => 'رقابت دوباره';

  @override
  String get raceCourse => 'مسیر';

  @override
  String get raceRival => 'رقابت با';

  @override
  String get raceRivalBest => 'بهترین شما';

  @override
  String get raceRivalLast => 'رقابت قبلی';

  @override
  String get raceNoRun => 'هنوز نه';

  @override
  String get raceNewFood => 'چیدمان تازه خوراکی برای این مسیر';

  @override
  String get raceNewFoodConfirm =>
      'رکورد اینجا پاک می‌شود. برای انجام دوباره لمس کنید.';

  @override
  String get raceStart => 'شروع';

  @override
  String get raceTookLead => 'جلو افتادید';

  @override
  String get raceRivalDone => 'دور قبلی شما اینجا تمام شد';

  @override
  String get raceNewBest => 'رکورد جدید! ادامه دهید';

  @override
  String raceWonBy(String n) {
    return 'با $n امتیاز بردید';
  }

  @override
  String raceLostBy(String n) {
    return 'با $n امتیاز باختید';
  }

  @override
  String get raceTied => 'مساوی';

  @override
  String raceStreak(String n) {
    return 'بردهای پیاپی: $n';
  }

  @override
  String get raceYou => 'شما';

  @override
  String get shareAppTitle => 'اشتراک‌گذاری Snake Classic';

  @override
  String get shareAppSub => 'بازی را برای دوستتان بفرستید';

  @override
  String get shareAppText =>
      'دارم Snake Classic بازی می‌کنم. بیا امتیازم را بزن!';

  @override
  String get shareScoreLabel => 'اشتراک‌گذاری امتیازم';

  @override
  String shareScoreText(String score) {
    return 'در Snake Classic امتیاز $score گرفتم. می‌توانی بیشتر بگیری؟';
  }

  @override
  String get shareRoomLabel => 'اشتراک‌گذاری کد اتاق';

  @override
  String shareRoomText(String code) {
    return 'در Snake Classic با من بازی کن! کد اتاقم: $code';
  }

  @override
  String get updCheckTitle => 'بررسی به‌روزرسانی';

  @override
  String updCheckVersion(String version) {
    return 'نسخهٔ $version';
  }

  @override
  String get updCheckChecking => 'در حال بررسی…';

  @override
  String get updCheckUpToDate => 'جدیدترین نسخه را دارید';

  @override
  String get updCheckFailed => 'بررسی نشد. بعداً دوباره امتحان کنید.';

  @override
  String get notifBlockedTitle => 'اعلان‌ها خاموش است';

  @override
  String get notifBlockedSub =>
      'گوشی شما جلوی آن‌ها را گرفته. برای روشن کردن بزنید.';

  @override
  String get updateFailedTitle => 'به‌روزرسانی کامل نشد';

  @override
  String get updateFailedBody =>
      'پیشرفتتان محفوظ است و می‌توانید به بازی ادامه دهید. دوباره امتحان کنید یا از Google Play به‌روزرسانی کنید.';

  @override
  String get updateOpenPlay => 'باز کردن Google Play';

  @override
  String get continueRunTitle => 'بازی را ادامه می‌دهید؟';

  @override
  String continueRunBody(String score, String level) {
    return 'امتیاز $score، مرحله $level. مار شما همان جایی است که رهایش کردید.';
  }

  @override
  String get continueRunNew => 'بازی جدید';

  @override
  String get mazesTitle => 'هزارتوها';

  @override
  String get mazesHow =>
      '20 هزارتو، هر کدام با 3 جان. هر 3 جان را نگه دارید تا 3 ستاره بگیرید.';

  @override
  String mazeName(String n) {
    return 'هزارتوی $n';
  }

  @override
  String mazeGoal(String n) {
    return 'غذای لازم: $n';
  }

  @override
  String get mazeCleared => 'هزارتو تمام شد';

  @override
  String get mazeNext => 'بعدی';

  @override
  String get mazeAll => 'همهٔ هزارتوها';

  @override
  String mazeStars(String n) {
    return 'ستاره‌ها: $n از 3';
  }

  @override
  String get mazeLocked => 'اول هزارتوی قبلی را تمام کنید';

  @override
  String get stepTitle => 'حالت گام‌به‌گام';

  @override
  String get stepHow =>
      'مار فقط وقتی حرکت می‌کند که تو حرکت کنی. پیش از تمام شدن حرکت‌ها به سیب برس.';

  @override
  String get stepStart => 'یک کشیدن یا لمس = یک حرکت';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حرکت',
      one: '$n حرکت',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'حرکت تمام شد';

  @override
  String get stepOutLine => 'حرکت‌ها تمام شد. سیب منتظر ماند.';

  @override
  String get stepBoxedTitle => 'گیر افتادی';

  @override
  String get stepBoxedLine => 'از هر طرف مار است. همه‌اش مال خودت.';

  @override
  String get goalsTitle => 'هدف‌های اول';

  @override
  String goalEat(int n) {
    return '$n سیب بخور';
  }

  @override
  String goalScore(int n) {
    return 'در یک بازی $n امتیاز بگیر';
  }

  @override
  String get goalPowerUp => 'یک تقویت بگیر';

  @override
  String goalPlay(int n) {
    return '$n بار بازی کن';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n هدف مانده',
      one: 'هدف آخر',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'هدف انجام شد! $n هدف مانده',
      one: 'هدف انجام شد! فقط یکی مانده',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'هر 6 هدف اول را انجام بده تا مار جوانه را بگیری';

  @override
  String get goalsAllDone => 'همه هدف‌های اول انجام شد';

  @override
  String get goalsEarned => 'مار جوانه مال توست';

  @override
  String get skinSprout => 'مار جوانه';

  @override
  String get skinSproutDesc => 'مار سبز جوانی با دو برگ روی سر';

  @override
  String get streakForgiven => 'یک روز غیبت بخشیده می‌شود';

  @override
  String goBestThenMode(String mode) {
    return 'رکورد تازه! حالا $mode را امتحان کن';
  }

  @override
  String get practiceTitle => 'آن لحظه را دوباره امتحان کن';

  @override
  String get practiceHow => 'تمرین. اینجا چیزی حساب نمی‌شود.';

  @override
  String get practiceMadeIt => 'موفق شدی';

  @override
  String get practiceAgain => 'دوباره';

  @override
  String get practiceBack => 'بازگشت';

  @override
  String get dailyBoardTitle => 'صفحهٔ روز';

  @override
  String get dailyBoardHow =>
      'صفحه و غذای یکسان برای همه. بهترین بازی شما حساب می‌شود.';

  @override
  String get dailyBoardToday => 'امروز';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n بازیکن',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'بهترین امروز: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return 'رتبهٔ $rank از $total';
  }

  @override
  String get dailyBoardSee => 'دیدن رده‌بندی';

  @override
  String get dailyBoardNotPlayed => 'اینجا بازی‌ای ندارید';

  @override
  String get dailyBoardWaiting => 'بهترین بازی شما هنوز فرستاده نشده';

  @override
  String get dailyBoardEmpty => 'کسی این صفحه را بازی نکرده';
}
