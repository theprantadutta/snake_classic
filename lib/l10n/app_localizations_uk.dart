// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get settingsSectionLanguage => 'МОВА';

  @override
  String get languageSystemDefault => 'Мова системи';

  @override
  String get languageSystemDefaultSubtitle => 'Така сама, як на пристрої';

  @override
  String get commonCancel => 'Назад';

  @override
  String get mpOpponent => 'Суперник';

  @override
  String get mpTimeUpDraw => 'Час вийшов — цілковита нічия!';

  @override
  String get mpTimeUpYouWon => 'Час вийшов — твій рахунок вищий.';

  @override
  String get mpTimeUpYouLost => 'Час вийшов — у суперника вищий рахунок.';

  @override
  String get mpMutualCrashDraw => 'Обидві змійки розбилися — нічия!';

  @override
  String get mpMutualCrashYouWon =>
      'Обидві змійки розбилися — усе вирішив твій рахунок.';

  @override
  String get mpMutualCrashYouLost =>
      'Обидві змійки розбилися — усе вирішив рахунок суперника.';

  @override
  String get mpMatchCancelled => 'Матч скасовано.';

  @override
  String get mpLastSnakeStanding => 'Суперник розбився. Твоя змійка вистояла!';

  @override
  String get mpDeathWall => 'Твоя змійка врізалася в стіну.';

  @override
  String get mpDeathSelf => 'Твоя змійка врізалася в себе.';

  @override
  String get mpDeathOpponent => 'Твоя змійка врізалася в суперника.';

  @override
  String get mpDeathHeadOn => 'Зіткнення лоб у лоб!';

  @override
  String get mpDeathForfeit => 'Надто довго без зв’язку — поразка в матчі.';

  @override
  String get mpBetterLuck => 'Наступного разу пощастить!';

  @override
  String get mpRewardProcessing => 'Нараховуємо нагороди…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count монети',
      many: '+$count монет',
      few: '+$count монети',
      one: '+$count монета',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Вийти з гри?';

  @override
  String get mpLeaveGameBody =>
      'Матч триває на сервері — якщо вийдеш, зарахується поразка.';

  @override
  String get mpLeave => 'Вийти';

  @override
  String get mpReconnecting => 'ПЕРЕПІДКЛЮЧЕННЯ…';

  @override
  String get mpReconnectingBody => 'Матч досі триває на сервері.';

  @override
  String get mpGetReady => 'ПРИГОТУЙСЯ';

  @override
  String get mpDroppingIntoArena => 'Виходимо на арену…';

  @override
  String get mpWaitingPlayer => 'Чекаємо…';

  @override
  String get mpOut => 'ВИБУВ';

  @override
  String get mpLength => 'ДОВЖИНА';

  @override
  String get mpReconnectingInline => 'підключається…';

  @override
  String get puSpeedBoost => 'Прискорення';

  @override
  String get puInvincibility => 'Невразливість';

  @override
  String get puScoreMultiplier => 'Множник очок';

  @override
  String get puSlowMotion => 'Сповільнення';

  @override
  String get homeNoAdReady =>
      'Реклама ще не готова — спробуй за кілька секунд.';

  @override
  String get homeFreeSpeedBoostTitle => 'Безкоштовне прискорення';

  @override
  String get homeFreeSpeedBoostBody =>
      'Переглянь коротку рекламу й додай до спорядження безкоштовне прискорення. Воно спрацює через 5 секунд після початку наступної гри.';

  @override
  String get homeNotNow => 'Не зараз';

  @override
  String get homeWatchAd => 'Дивитися рекламу';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Безкоштовне прискорення вже у спорядженні!';

  @override
  String get homeAdNotFinished =>
      'Рекламу не додивлено — переглянь її до кінця, щоб отримати нагороду.';

  @override
  String get homeStartPlaying => 'ПОЧАТИ ГРУ';

  @override
  String get settingsSectionVisual => 'ВИГЛЯД';

  @override
  String get settingsSectionNotifications => 'СПОВІЩЕННЯ';

  @override
  String get settingsSectionUserProfile => 'ПРОФІЛЬ ГРАВЦЯ';

  @override
  String get settingsSectionHelp => 'ДОВІДКА Й НАВЧАННЯ';

  @override
  String get settingsSectionLegal => 'ПРАВОВА ІНФОРМАЦІЯ';

  @override
  String get settingsSectionPremium => 'ПРЕМІУМ-ФУНКЦІЇ';

  @override
  String get settingsSnapMovement => 'Рух по клітинках';

  @override
  String get settingsSnapMovementSubtitle =>
      'Змійка рухається клітинка за клітинкою, як колись. Повороти миттєві.';

  @override
  String get gameTurnLeft => 'Поворот ліворуч';

  @override
  String get gameTurnRight => 'Поворот праворуч';

  @override
  String get gameTurnControls => 'Кнопки повороту';

  @override
  String get gameJoystick => 'Джойстик';

  @override
  String get gameJoystickHint => 'Веди, щоб кермувати';

  @override
  String get wtControlOptionsTitle => 'Не любиш свайпи?';

  @override
  String get wtControlOptionsMsg =>
      'Більше до вподоби кнопки? Постав паузу й вибери D-pad, дві великі кнопки повороту або плаваючий джойстик. Хочеш миттєвих поворотів — увімкни рух по клітинках. Усе це є і в «Налаштування → Керування».';

  @override
  String get insTurnButtons => 'Кнопки повороту';

  @override
  String get insTurnButtonsDesc =>
      'Дві великі кнопки по кутах: ліворуч і праворуч. Жодних розворотів назад';

  @override
  String get insJoystick => 'Стік';

  @override
  String get insJoystickDesc =>
      'Торкнися зони керування будь-де й веди вгору, вниз, ліворуч або праворуч';

  @override
  String get insSnap => 'Рух по клітинках';

  @override
  String get insSnapDesc =>
      'Змійка рухається клітинка за клітинкою, як колись, а повороти миттєві';

  @override
  String get settingsOnScreenControls => 'Керування на екрані';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-pad, кнопки повороту чи джойстик — вибери в розкладці кнопок';

  @override
  String get settingsDPadPosition => 'Розташування D-pad';

  @override
  String get settingsDesktopControls => 'Керування на комп’ютері';

  @override
  String get settingsArrowKeys => 'Клавіші-стрілки';

  @override
  String get settingsWasdKeys => 'Клавіші WASD';

  @override
  String get settingsSpacebar => 'Пробіл';

  @override
  String get settingsMouseClick => 'Клацання миші';

  @override
  String get settingsChangeDirection => 'Змінити напрямок';

  @override
  String get settingsPauseResume => 'Пауза / продовжити';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Сенсорне керування (якщо доступне)';

  @override
  String get settingsTouchControls => 'Сенсорне керування';

  @override
  String get settingsSwipeGestures => 'Керування свайпами';

  @override
  String get settingsTapScreen => 'Дотик до екрана';

  @override
  String get settingsSwipeUp => 'Свайп угору ↑';

  @override
  String get settingsSwipeDown => 'Свайп униз ↓';

  @override
  String get settingsSwipeLeft => 'Свайп ліворуч ←';

  @override
  String get settingsSwipeRight => 'Свайп праворуч →';

  @override
  String get settingsMoveSnakeUp => 'Змійка повзе вгору';

  @override
  String get settingsMoveSnakeDown => 'Змійка повзе вниз';

  @override
  String get settingsMoveSnakeLeft => 'Змійка повзе ліворуч';

  @override
  String get settingsMoveSnakeRight => 'Змійка повзе праворуч';

  @override
  String get settingsGameModeLocked => 'Щоб змінити режим, заверши поточну гру';

  @override
  String get settingsEasyNote =>
      'На рівні «Легко» монети, XP і досягнення зараховуються — не враховуються лише рекорди й таблиці лідерів.';

  @override
  String get settingsDifficultyLocked =>
      'Щоб змінити складність, заверши поточну гру.';

  @override
  String get settingsBoardSizeLocked =>
      'Щоб змінити розмір поля, заверши поточну гру';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Як довго показувати причину аварії';

  @override
  String get settingsScreenShake => 'Тремтіння екрана';

  @override
  String get settingsScreenShakeSubtitle =>
      'Екран тремтить від зіткнень та ігрових подій';

  @override
  String get settingsBrowseThemes => 'ПЕРЕГЛЯНУТИ ТЕМИ';

  @override
  String get settingsSnakeTrail => 'Ефекти сліду змійки';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Показувати слід із часточок за змійкою';

  @override
  String get settingsSectionDisplay => 'ЕКРАН';

  @override
  String get settingsDisplayHz => 'Гц';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'до $rate Гц';
  }

  @override
  String get settingsDisplayReading => 'Перевіряємо екран…';

  @override
  String get settingsDisplayCurrentCaption =>
      'З такою частотою екран оновлюється просто зараз.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Телефон обмежує Snake Classic до $rate Гц. Щоб дозволити більше, вибери високу частоту оновлення в налаштуваннях екрана телефона.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Увімкнено енергозбереження, тож екран може працювати зі стандартною частотою, доки його не вимкнеш.';

  @override
  String get settingsDisplayThermalNote =>
      'Пристрій нагрівся. Він може певний час тримати нижчу частоту, щоб охолонути, — це нормально.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Цей екран має лише одну частоту оновлення, тож умикати тут нічого. Гра вже працює настільки плавно, наскільки може цей пристрій.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic працює на 60 Гц, якщо не ввімкнути вищу частоту в розділі «Звук і відчуття». Вища частота плавніша, але витрачає більше заряду, а енергозбереження пристрою завжди має пріоритет.';

  @override
  String get settingsDisplaySupportedTitle => 'ЦЕЙ ЕКРАН';

  @override
  String get settingsNotifDailyReminder => 'Щоденне нагадування';

  @override
  String get settingsNotifTournament => 'Новини турнірів';

  @override
  String get settingsNotifAchievement => 'Нові досягнення';

  @override
  String get settingsNotifSocial => 'Новини від друзів';

  @override
  String get settingsNotifSpecialEvents => 'Особливі події';

  @override
  String get settingsNotSet => 'Не вказано';

  @override
  String get settingsUsername => 'Нікнейм';

  @override
  String get settingsGuestAccount => 'Гостьовий акаунт';

  @override
  String get accountSwitchTitle => 'Увійти в наявний акаунт?';

  @override
  String get accountSwitchBody =>
      'Якщо на цьому акаунті вже грали у Snake Classic, його прогрес відновиться і стане твоїм основним. Монети, рахунки й статистика з цього пристрою не перенесуться.\n\nЩоб зберегти прогрес цього пристрою, увійди в акаунт, на якому ще не було гри.';

  @override
  String get accountSwitchConfirm => 'Усе одно ввійти';

  @override
  String get settingsAuthenticatedAccount => 'Підтверджений акаунт';

  @override
  String get accountNotBackedUpTitle => 'Немає резервної копії';

  @override
  String get accountNotBackedUpBody =>
      'Цей прогрес є лише в цій інсталяції. Увійди, щоб повернути його після перевстановлення або на новому телефоні.';

  @override
  String get settingsChangeUsername => 'ЗМІНИТИ НІКНЕЙМ';

  @override
  String get settingsGuestSignInHint =>
      'Увійди, щоб зберегти прогрес і грати з друзями';

  @override
  String get settingsUsernameVisibleHint =>
      'Твій нікнейм бачать друзі та всі в таблицях лідерів';

  @override
  String get settingsReplayTutorial => 'ПОВТОРИТИ НАВЧАННЯ';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Ще раз пройти огляд головного екрана або гри';

  @override
  String get settingsAboutCredits => 'ПРО ГРУ ТА АВТОРІВ';

  @override
  String get settingsAboutCreditsSubtitle => 'Версія гри, автори й посилання';

  @override
  String get settingsRateApp => 'ОЦІНИТИ SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Подобається гра? Залиш відгук в App Store';

  @override
  String get settingsRateAppSubtitle => 'Подобається гра? Залиш нам відгук!';

  @override
  String get settingsAdPrivacy => 'ПРИВАТНІСТЬ І РЕКЛАМА';

  @override
  String get settingsAdPrivacySubtitle => 'Згода на персоналізовану рекламу';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Налаштування приватності реклами зараз недоступні.';

  @override
  String get settingsReplayDialogTitle => 'Повторити навчання';

  @override
  String get settingsReplayDialogBody => 'Що саме повторити?';

  @override
  String get settingsHomeTour => 'Головний екран';

  @override
  String get settingsGameTutorial => 'Навчання грі';

  @override
  String get settingsPrivacyPolicyTitle => 'Політика приватності';

  @override
  String get settingsPrivacyPolicyButton => 'ПОЛІТИКА ПРИВАТНОСТІ';

  @override
  String get settingsTermsTitle => 'Умови використання';

  @override
  String get settingsTermsButton => 'УМОВИ ВИКОРИСТАННЯ';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Оплата стягується з твого облікового запису App Store під час підтвердження покупки. Підписка автоматично поновлюється за тією самою ціною та на той самий строк, якщо її не скасувати щонайменше за 24 години до завершення поточного періоду. Керувати підпискою або скасувати її можна будь-коли після покупки в налаштуваннях облікового запису.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Оплата стягується з твого облікового запису Google Play під час підтвердження покупки. Підписка автоматично поновлюється за тією самою ціною та на той самий строк, якщо її не скасувати щонайменше за 24 години до завершення поточного періоду. Керувати підпискою або скасувати її можна будь-коли після покупки в налаштуваннях підписок Google Play.';

  @override
  String get legalTermsEulaLink => 'Умови використання (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Змінити нікнейм';

  @override
  String get settingsCurrentLabel => 'Зараз:';

  @override
  String get settingsUsernameDialogBody =>
      'Вибери унікальний нікнейм, під яким тебе знатимуть у грі.';

  @override
  String get settingsEnterNewUsername => 'Введи новий нікнейм';

  @override
  String get settingsUsernameRules =>
      '• 3-20 символів\n• Перший символ — літера\n• Лише літери, цифри та підкреслення';

  @override
  String get settingsUsernameUpdateFailed => 'Не вдалося змінити нікнейм';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Твій новий нікнейм: «$name»';
  }

  @override
  String get settingsUpdate => 'Оновити';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Статус преміум';

  @override
  String get settingsActiveSubscription => 'Підписка активна';

  @override
  String get settingsUnlockPremium => 'Відкрий преміум-функції';

  @override
  String settingsRenews(String date) {
    return 'Поновиться $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Перейти на Pro';

  @override
  String get settingsRestorePurchases => 'Відновити покупки';

  @override
  String get settingsPurchaseHistory => 'Історія покупок';

  @override
  String get settingsSnakeCosmetics => 'Вигляд змійки';

  @override
  String get settingsBattlePass => 'Бойовий пропуск';

  @override
  String settingsTier(int tier) {
    return 'Ступінь $tier';
  }

  @override
  String get settingsRestoring => 'Відновлюємо покупки...';

  @override
  String get settingsRestored => 'Покупки відновлено!';

  @override
  String get settingsRestoreFailed =>
      'Не вдалося відновити покупки. Спробуй ще раз.';

  @override
  String get settingsNoPurchases => 'Покупок не знайдено';

  @override
  String get settingsUnknown => 'Невідомо';

  @override
  String settingsStatusLine(String status) {
    return 'Статус: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Дата: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Покупка №$number';
  }

  @override
  String get settingsDataParseError => 'Помилка обробки даних';

  @override
  String get settingsClose => 'Закрити';

  @override
  String get settingsHistoryLoadFailed =>
      'Не вдалося завантажити історію покупок';

  @override
  String get settingsUnknownDate => 'Дата невідома';

  @override
  String get mpLobbyNoFriends =>
      'Друзів поки немає — додай їх на екрані «Друзі»!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Запроси друга до кімнати $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 $name: запрошення надіслано!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Не вдалося надіслати запрошення — спробуй ще раз';

  @override
  String get mpLobbyOffline =>
      'Немає мережі. Для мультиплеєра потрібен інтернет.';

  @override
  String get mpLobbyGo => 'СТАРТ!';

  @override
  String get mpLobbyGetReady => 'Приготуйся!';

  @override
  String get mpLobbyRoomCodeCopied => 'Код кімнати скопійовано!';

  @override
  String get mpLobbyFinding => 'ШУКАЄМО...';

  @override
  String get mpLobbySearching => 'ШУКАЄМО ГРАВЦІВ...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гравця',
      many: '$count гравців',
      few: '$count гравці',
      one: '$count гравець',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Місце в черзі: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'ЗВ’ЯЗОК ВТРАЧЕНО';

  @override
  String get mpLobbyConnectionLostBody =>
      'Під час пошуку зник зв’язок.\nПеревір Wi-Fi або мобільний інтернет і спробуй ще раз.';

  @override
  String get mpLobbyTimedOutTitle => 'СУПЕРНИКА НЕ ЗНАЙДЕНО';

  @override
  String get mpLobbyTimedOutBody =>
      'Пошук тривав довше, ніж мав би.\nСпробуй ще раз — зазвичай матч знаходиться менш ніж за хвилину.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Зв’язок втрачено — чекаємо на підключення…';

  @override
  String get mpLobbyUnreachableTitle => 'ПОШУК МАТЧУ НЕДОСТУПНИЙ';

  @override
  String get mpLobbyUnreachableBody =>
      'Не вдалося зв’язатися із сервером.\nПеревір з’єднання та спробуй ще раз.';

  @override
  String get mpLobbyGoBack => 'НАЗАД';

  @override
  String get mpLobbyTryAgain => 'ЩЕ РАЗ';

  @override
  String get mpLobbyJoinRoom => 'УВІЙТИ В КІМНАТУ';

  @override
  String get mpLobbyEnterRoomCode => 'Введи код кімнати';

  @override
  String get mpLobbyWaitingForPlayer => 'Чекаємо на гравця...';

  @override
  String get mpLobbyStartGame => 'ПОЧАТИ ГРУ';

  @override
  String get mpLobbyWaitingForHost => 'Чекаємо, поки господар почне гру...';

  @override
  String get mpLobbyReadyDone => 'ГОТОВО!';

  @override
  String get mpModeClassicDesc => 'Традиційна битва змійок';

  @override
  String get mpModeSpeedDesc => 'Швидкість поступово зростає';

  @override
  String get mpModeSurvivalDesc => 'Перемагає остання вціліла змійка';

  @override
  String get mpModePowerUpDesc => 'Підсилення на кожному кроці!';

  @override
  String get mpStatusWaiting => 'Чекає';

  @override
  String get mpStatusReady => 'Готово';

  @override
  String get mpStatusPlaying => 'Грає';

  @override
  String get mpStatusCrashed => 'Аварія';

  @override
  String get mpStatusDisconnected => 'Без зв’язку';

  @override
  String get goNoAdAvailable => 'Реклами зараз немає, спробуй трохи згодом';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Монети подвоєно — ще +$count!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 Бонус за перегляд: +$count монет!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Отримано монет за щоденні завдання: $count!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'ТУРНІРНИЙ РАХУНОК НАДІСЛАНО!';

  @override
  String get goRibbonTournamentFailed =>
      'РАХУНОК НЕ НАДІСЛАНО — ПЕРЕВІР ЗВ’ЯЗОК';

  @override
  String get goRibbonTournamentSubmitting => 'НАДСИЛАЄМО ТУРНІРНИЙ РАХУНОК…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Коротка реклама перед наступною грою · +$count монет';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Перед наступною грою буде коротка реклама';

  @override
  String get adBreakStarting => 'Реклама починається…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Монети';

  @override
  String get storeTabThemes => 'Теми';

  @override
  String get storeTabSkins => 'Скіни';

  @override
  String get storeTabTrails => 'Сліди';

  @override
  String get storeTabPowerUps => 'Підсилення';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'БОНУС ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Оформи підписку, поки діє безкоштовний Pro';

  @override
  String get storeMonthly => 'На місяць';

  @override
  String get storeYearly => 'На рік';

  @override
  String get storePerMonth => '/міс.';

  @override
  String get storePerYear => '/рік';

  @override
  String storeFreeTrialBadge(Object days) {
    return 'Безкоштовний період: $days дн.';
  }

  @override
  String get storeStartFreeTrial => 'Спробувати безкоштовно';

  @override
  String storePlanDisplayName(Object title) {
    return 'план $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Перевіряємо…';

  @override
  String get storeYoureOnFreePro => 'Діє безкоштовний Pro!';

  @override
  String get storeFreePro => 'Pro безоплатно';

  @override
  String get storeProMonthly => 'Pro на місяць';

  @override
  String get storeKeepPro => 'Залишити Pro за підпискою';

  @override
  String get storePromoBadge => 'АКЦІЯ';

  @override
  String get storeEndingSoon => 'Скоро завершиться';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Залишилося $days д $hours год';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Залишилося $hours год $minutes хв';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Залишилося $minutes хв';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Починаємо покупку: $name...';
  }

  @override
  String get storeSubNotAvailable => 'Підписка недоступна. Спробуй пізніше.';

  @override
  String get storePurchaseFailed => 'Не вдалося купити. Спробуй ще раз.';

  @override
  String get storePurchasePending =>
      'Платіж обробляється. Покупка відкриється, щойно магазин його підтвердить.';

  @override
  String get storeBuyCoins => 'Купити монети змійки';

  @override
  String get storeEarnFreeCoins => 'Безкоштовні монети';

  @override
  String get storeEarnPlay => 'Зіграй гру';

  @override
  String get storeEarnPlayReward => '5 монет за гру';

  @override
  String get storeEarnDaily => 'Щоденний вхід';

  @override
  String get storeEarnDailyReward => '10-50 монет щодня';

  @override
  String get storeEarnAchievements => 'Досягнення';

  @override
  String get storeEarnAchievementsReward => '25-100 монет';

  @override
  String get storeEarnTournaments => 'Турніри';

  @override
  String get storeEarnTournamentsReward => '100+ монет';

  @override
  String get storePopularBadge => 'ХІТ';

  @override
  String storeBuyItem(Object name) {
    return 'Купити $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Купити $coins за $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Купити - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Починаємо покупку: $name...';
  }

  @override
  String get storeProductNotAvailable => 'Товар недоступний. Спробуй пізніше.';

  @override
  String get storeUnlockedWithPro => 'Відкрито з Pro';

  @override
  String get storeIncludedWithPro => 'Входить до Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned => 'З підпискою всі ці теми твої.';

  @override
  String get storeProBannerThemesUpsell =>
      'Оформи Pro й відкрий усі ці теми — окремо купувати не треба.';

  @override
  String get storeProBannerSkinsOwned => 'З підпискою всі ці скіни твої.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Оформи Pro й відкрий усі ці скіни — окремо купувати не треба.';

  @override
  String get storeProBannerTrailsOwned => 'З підпискою всі ці сліди твої.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Оформи Pro й відкрий усі ці сліди — окремо купувати не треба.';

  @override
  String get storePremiumThemes => 'Преміум-теми';

  @override
  String get storeFreeThemes => 'Базові теми';

  @override
  String get storeFreeThemesSubtitle =>
      'Безкоштовні й завжди доступні — повертайся будь-коли.';

  @override
  String get storeAllThemesBundle => 'Набір «Усі теми»';

  @override
  String get storeAllThemesBundleSubtitle => 'Усі 6 преміум-тем · економія 33%';

  @override
  String get storeRemoveAdsTitle => 'Вимкнути рекламу';

  @override
  String get storeRemoveAdsSubtitle =>
      'Одноразова покупка · без банерів і спливної реклами. Реклама за бонуси лишається за бажанням.';

  @override
  String get storeRemoveAdsOwned => 'РЕКЛАМУ ВИМКНЕНО';

  @override
  String get storePillVerifying => 'ПЕРЕВІРКА';

  @override
  String get storePillOwned => 'ТВОЄ';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'ЗАДАРМА';

  @override
  String get storePillActive => 'ОБРАНО';

  @override
  String get storePillApply => 'ОБРАТИ';

  @override
  String get storeThemeDescClassic => 'Той самий вигляд';

  @override
  String get storeThemeDescModern => 'Чисто й лаконічно';

  @override
  String get storeThemeDescNeon => 'Сяйво неонових ночей';

  @override
  String get storeThemeDescRetro => 'Неонова аркада 80-х';

  @override
  String get storeThemeDescSpace => 'Безмежне зоряне небо';

  @override
  String get storeThemeDescOcean => 'Синь морських глибин';

  @override
  String get storeThemeDescCyberpunk => 'Електричний синьо-рожевий';

  @override
  String get storeThemeDescForest => 'Смарагдові джунглі';

  @override
  String get storeThemeDescDesert => 'Каньйон і зелень кактусів';

  @override
  String get storeThemeDescCrystal => 'Крижана синява';

  @override
  String get storeThemeDescMiamiNights =>
      'Неоновий захід сонця й ночі під пальмами';

  @override
  String get promoMiamiTitle => 'НОВА ТЕМА';

  @override
  String promoMiamiBody(String date) {
    return 'Найбільша ігрова прем’єра року заслуговує на захід сонця. Зустрічай Miami Nights: неон, пальми й рожева змійка. Безкоштовно для всіх до $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Точно? Зараз тема безкоштовна, і грати з нею можна до $date. Потім вона стане платною.';
  }

  @override
  String get promoMiamiSureYes => 'Гаразд, спробую';

  @override
  String get promoMiamiSureNo => 'Ні, дякую';

  @override
  String get promoMiamiTry => 'Спробувати задарма';

  @override
  String promoSleightherBody(String date) {
    return 'Сніг, ялинки й гірлянди на полі. Sleighther безкоштовна для всіх до $date, а потім зникне.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Безкоштовно для всіх до $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Відкрити $name за $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Перевіряємо покупку: $name…';
  }

  @override
  String get storeThemeNotAvailable => 'Тема недоступна. Спробуй пізніше.';

  @override
  String get storeItemNotAvailable => 'Товар недоступний. Спробуй пізніше.';

  @override
  String storeEquippedToast(Object name) {
    return 'Обрано: $name';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Відкрити $name назавжди за $coins монет?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name — твоє! Обрано.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Бракує монет: $coins.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Останні монети ще синхронізуються. Спробуй за мить.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Ціна щойно змінилася. Глянь на нову й спробуй ще раз.';

  @override
  String get storeWeeklyPicks => 'Добірка тижня';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Товари й ціни однакові для всіх. Нова добірка — $date.';
  }

  @override
  String get storeWeeklySale => 'ЗНИЖКА';

  @override
  String get storeCoinLadder => 'Ще за монети';

  @override
  String coinGoalAffordable(String item) {
    return 'Монет вистачає: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ до: $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Для покупок за монети потрібен інтернет.';

  @override
  String get storePriceNoticeOfflineChip => 'НЕМАЄ МЕРЕЖІ';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Немає мережі. Для покупок потрібен інтернет.';

  @override
  String get storeOfflineUsdNotice =>
      'Немає мережі, тому ціни показано в доларах США — вони можуть відрізнятися від місцевих. Для покупок потрібен інтернет.';

  @override
  String get storeUsdPricesNotice =>
      'Ціни з магазину не завантажилися, тому їх показано в доларах США — вони можуть відрізнятися від місцевих.';

  @override
  String get storePurchaseNeedsConnection =>
      'Магазин зараз недоступний. Перевір інтернет і спробуй ще раз.';

  @override
  String get storeCoinCosmeticBusy =>
      'Магазин перевантажений. Нічого не списано, спробуй ще раз.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Цей товар зараз не можна купити за монети.';

  @override
  String get dbItemSpeedBoost => 'Прискорення';

  @override
  String get dbItemXpBoost => '2× XP сезону · 24 год';

  @override
  String get dbItemThemeDay => 'Преміум-тема · 1 день';

  @override
  String get storeTrialStart => 'На 1 день за 2 реклами';

  @override
  String get storeTrialOneLeft => 'На 1 день · ще 1 реклама';

  @override
  String get storeTrialHalfToast => 'Ще одна реклама — і це твоє на день.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name — твоє на 24 години!';
  }

  @override
  String get storePreview => 'Перегляд';

  @override
  String get storePreviewTitle => 'Перегляд';

  @override
  String get storePreviewInGame => 'У грі';

  @override
  String get storePreviewHome => 'Головна';

  @override
  String get storePreviewNote =>
      'Це лише перегляд. Нічого не зміниться, доки не купиш або не обереш тему.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Знову доступно за $days дн.';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Твоє ще $hours год · купи, щоб залишити';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · ще $hours год';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Безкоштовне прискорення додано до запасів!';

  @override
  String get storeWatchAdTitle => 'Прискорення за перегляд реклами';

  @override
  String get storeWatchAdReady => 'Додає 1 прискорення до спорядження';

  @override
  String get storeWatchAdNotReady => 'Реклами зараз немає';

  @override
  String get puSpeedBoostDesc =>
      'Швидша змійка й 2× очки на 9 секунд (у турнірах без додаткових очок).';

  @override
  String get puInvincibilityDesc =>
      '8 секунд проходь крізь стіни та крізь себе.';

  @override
  String get puScoreMultiplierDesc => 'Подвійні очки на 13 секунд.';

  @override
  String get puSlowMotionDesc => 'Сповільнює гру для точних рухів (10 секунд).';

  @override
  String get puMagnet => 'Магніт';

  @override
  String get puMagnetDesc =>
      'Притягує найближчу їжу просто до рота (10 секунд).';

  @override
  String get puRewind => 'Перемотка';

  @override
  String get puRewindDesc =>
      'Чекає на аварію, а тоді повертає тебе на 2 секунди назад. Один раз за забіг.';

  @override
  String get storePowerUpsInfo =>
      'Купи за монети й перед забігом візьми одне у СПОРЯДЖЕННІ на екрані підготовки — спрацює через 5 с після старту.';

  @override
  String get storePowerUps => 'Підсилення';

  @override
  String get storePowerUpBundles => 'Набори підсилень';

  @override
  String get storeBundlesSubtitle =>
      'Кілька видів підсилень за вигідною ціною.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Не вистачає монет!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Купити $name ×1 за $cost монет?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Купити - $cost монет';
  }

  @override
  String get storePurchaseFailedRetry => 'Не вдалося купити. Спробуй ще раз.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name — уже у спорядженні!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count монет';
  }

  @override
  String get storeBuyUpper => 'КУПИТИ';

  @override
  String get storeNeedCoins => 'БРАКУЄ МОНЕТ';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name: відкрито!';
  }

  @override
  String get modeClassic => 'Класика';

  @override
  String get modeZen => 'Режим дзен';

  @override
  String get modeSpeedChallenge => 'Швидкісний виклик';

  @override
  String get modeMultiFood => 'Багато їжі';

  @override
  String get modeSurvival => 'Виживання';

  @override
  String get modeTimeAttack => 'Гра на час';

  @override
  String get modePowerUpMadness => 'Шалені підсилення';

  @override
  String get modePerfectGame => 'Ідеальна гра';

  @override
  String get modeClassicDesc => 'Класична гра «Змійка» зі стінами';

  @override
  String get modeZenDesc => 'Без стін: змійка виповзає з іншого боку екрана';

  @override
  String get modeSpeedChallengeDesc =>
      'Швидкість стрімко зростає — випробуй себе';

  @override
  String get modeMultiFoodDesc => 'На полі одразу кілька частувань';

  @override
  String get modeSurvivalDesc =>
      'Протримайся якнайдовше з обмеженою кількістю життів';

  @override
  String get modeTimeAttackDesc => 'Набери якнайбільше очок за обмежений час';

  @override
  String get modePowerUpMadnessDesc =>
      'Підсилення з’являються набагато частіше — насолоджуйся хаосом';

  @override
  String get modePerfectGameDesc =>
      'Не перетинай власний шлях. Один крок на пройдену клітинку — і забігу кінець.';

  @override
  String get diffEasy => 'Легко';

  @override
  String get diffNormal => 'Середньо';

  @override
  String get diffHard => 'Складно';

  @override
  String get diffEasyDesc =>
      'Спочатку змійка повільніша. Рахунок не потрапляє до таблиць лідерів.';

  @override
  String get diffNormalDesc => 'Звичний темп Snake Classic.';

  @override
  String get diffHardDesc => 'Швидко зі старту, а далі ще швидше.';

  @override
  String get themeClassic => 'Класика';

  @override
  String get themeModern => 'Модерн';

  @override
  String get themeNeon => 'Неон';

  @override
  String get themeRetro => 'Ретро';

  @override
  String get themeSpace => 'Космос';

  @override
  String get themeOcean => 'Океан';

  @override
  String get themeCyberpunk => 'Кіберпанк';

  @override
  String get themeForest => 'Ліс';

  @override
  String get themeDesert => 'Пустеля';

  @override
  String get themeCrystal => 'Кришталь';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Зимова тема на обмежений час: сніг і гірлянди';

  @override
  String get sleightherNotifTitle => 'Sleighther уже тут ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Безкоштовна зимова тема, лише до $date. Торкнися, щоб спробувати.';
  }

  @override
  String get dpadLeft => 'Ліворуч';

  @override
  String get dpadCenter => 'Центр';

  @override
  String get dpadRight => 'Праворуч';

  @override
  String get mpModeClassicBattle => 'Класична битва';

  @override
  String get mpModeSpeedRun => 'Швидкісний забіг';

  @override
  String get mpModeSurvivalMode => 'Режим виживання';

  @override
  String get mpModePowerUpMadnessName => 'Шалені підсилення';

  @override
  String get commonClose => 'Закрити';

  @override
  String get commonRetry => 'Ще раз';

  @override
  String get pfSigningOut => 'Виходимо...';

  @override
  String get pfStatistics => 'Статистика';

  @override
  String get pfReplays => 'Повтори';

  @override
  String get pfLoadingStats => 'Завантажуємо статистику...';

  @override
  String get pfPowerUps => 'Підсилення';

  @override
  String get pfUpgradeTitle => 'Перейти на акаунт Google';

  @override
  String get pfUpgradeSubtitle =>
      'Збережи прогрес і синхронізуй його між пристроями';

  @override
  String get pfBenefitSync => 'Синхронізація прогресу';

  @override
  String get pfBenefitSyncSub => 'між пристроями';

  @override
  String get pfBenefitLeaderboards => 'Світові таблиці лідерів';

  @override
  String get pfBenefitLeaderboardsSub => 'змагайся з усім світом';

  @override
  String get pfBenefitSocial => 'Друзі та спілкування';

  @override
  String get pfBenefitSocialSub => 'грай разом з іншими';

  @override
  String get pfSignInGoogle => 'Увійти через Google';

  @override
  String get pfSignInApple => 'Увійти через Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережено $count повтору',
      many: 'Збережено $count повторів',
      few: 'Збережено $count повтори',
      one: 'Збережено $count повтор',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Керування акаунтом';

  @override
  String get pfSignOut => 'Вийти';

  @override
  String get pfDeleteAccount => 'Видалити акаунт';

  @override
  String get pfDangerZone => 'НЕБЕЗПЕЧНА ЗОНА';

  @override
  String get pfDangerZoneNote =>
      'Назавжди видаляє акаунт і прогрес. Скасувати це неможливо.';

  @override
  String get pfAppleUpgradeSuccess => 'Тепер у тебе акаунт Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Для цього Apple ID вже є акаунт. Вийди, а потім увійди через Apple.';

  @override
  String get pfUpgradeFailed => 'Не вдалося оновити акаунт. Спробуй ще раз.';

  @override
  String get pfUpgradeError => 'Під час оновлення акаунта сталася помилка.';

  @override
  String get pfGoogleUpgradeSuccess => 'Тепер у тебе акаунт Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Видалити акаунт?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Твій акаунт і все, що з ним пов’язано, буде видалено назавжди:\n\n• Рекорди та статистика\n• Монети й куплені товари\n• Теми, скіни, сліди та підсилення\n• Прогрес бойового пропуску й завдань\n• Місця в таблицях лідерів і друзі\n\nСкасувати це неможливо. Активні підписки потрібно скасувати окремо в налаштуваннях $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'магазину застосунків на пристрої';

  @override
  String get pfAccountDeleted => 'Твій акаунт видалено назавжди.';

  @override
  String get pfDeleteFailed =>
      'Не вдалося видалити акаунт. Перевір з’єднання та спробуй ще раз.';

  @override
  String get pfDeleteForever => 'Видалити назавжди';

  @override
  String get pfSignOutBody =>
      'Точно вийти?\n\nТвій прогрес збережеться, якщо ти користуєшся входом через Google.';

  @override
  String get pfSignedOut => 'Вихід виконано 👋';

  @override
  String get stLoading => 'Завантажуємо статистику...';

  @override
  String get stPerformanceOverview => 'Огляд результатів';

  @override
  String get stTotalGames => 'Усього ігор';

  @override
  String get stWinStreak => 'Серія перемог';

  @override
  String get stGameActivity => 'Ігрова активність';

  @override
  String get stLongestGame => 'Найдовша гра';

  @override
  String get stHighestLevel => 'Найвищий рівень';

  @override
  String get stPerfectGames => 'Ідеальні ігри';

  @override
  String get stFoodPowerUps => 'Їжа та підсилення';

  @override
  String get stPowerUpsUsed => 'Ужито підсилень';

  @override
  String get stFavoriteFood => 'Улюблена їжа';

  @override
  String get stFavoritePowerUp => 'Улюблене підсилення';

  @override
  String get stPerformanceTrends => 'Динаміка результатів';

  @override
  String get stOverallTrend => 'Загальна динаміка';

  @override
  String get stRecentAverage => 'Середнє за останні ігри';

  @override
  String get stBestRecent => 'Найкраще за останні ігри';

  @override
  String get stConsistency => 'Стабільність';

  @override
  String get stPlayPatterns => 'Як ти граєш (останні 7 днів)';

  @override
  String get stWeeklyTime => 'Час за тиждень';

  @override
  String get stMostActiveDay => 'Найактивніший день';

  @override
  String get stDailyActivity => 'Активність за день';

  @override
  String get stAchievementProgress => 'Прогрес досягнень';

  @override
  String get stResetStatistics => 'СКИНУТИ СТАТИСТИКУ';

  @override
  String get stResetTitle => 'Скинути статистику?';

  @override
  String get stResetBody =>
      'Уся статистика гри буде видалена назавжди. Скасувати це неможливо.';

  @override
  String get stReset => 'Скинути';

  @override
  String get stNA => 'н/д';

  @override
  String get stExcellent => 'Чудово';

  @override
  String get stGood => 'Добре';

  @override
  String get stFair => 'Непогано';

  @override
  String get stPoor => 'Слабо';

  @override
  String get stNone => 'Немає';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'останні $count гри',
      many: 'останні $count ігор',
      few: 'останні $count гри',
      one: 'остання $count гра',
    );
    return 'Прогрес ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return 'Готово: $percent';
  }

  @override
  String get stInsights => 'Аналіз результатів';

  @override
  String get stInsightPlayMore =>
      'Зіграй ще, щоб отримати аналіз своїх результатів!';

  @override
  String get stInsightImproving => 'Чудова робота! Твої результати зростають.';

  @override
  String get stInsightAboveAverage =>
      'Останні ігри значно кращі за твій середній рівень.';

  @override
  String get stInsightDeclined =>
      'Останнім часом результати знизилися. Варто трохи потренуватися.';

  @override
  String get stInsightPractice =>
      'Спробуй уникати зіткнень і планувати ходи наперед.';

  @override
  String get stInsightStable =>
      'Твої результати стабільні. Спробуй перевершити себе!';

  @override
  String get stInsightPotential =>
      'Тобі до снаги високі рекорди — попрацюй над стабільністю.';

  @override
  String get stInsightSolid => 'Ти тримаєш хороший рівень в останніх іграх.';

  @override
  String get frTitle => 'Друзі';

  @override
  String get frBlockedUsers => 'Заблоковані гравці';

  @override
  String get frSearchHint => 'Пошук за ім’ям або поштою...';

  @override
  String get frSearching => 'Шукаємо...';

  @override
  String get frSearchTitle => 'Пошук друзів';

  @override
  String get frSearchSubtitle => 'Введи ім’я або пошту, щоб знайти друзів';

  @override
  String get frNoUsersFound => 'Нікого не знайдено';

  @override
  String get frNoUsersFoundSub => 'Спробуй інше ім’я або пошту';

  @override
  String get frRequests => 'Запити';

  @override
  String get frSearch => 'Пошук';

  @override
  String get frNoCacheYet => 'Збережених даних немає';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Оновлено $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · не вдалося оновити, торкнися ще раз';
  }

  @override
  String get frJustNow => 'щойно';

  @override
  String frSecondsAgo(Object count) {
    return '$count с тому';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count хв тому';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count год тому';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count дн. тому';
  }

  @override
  String get frLoadingFriends => 'Завантажуємо друзів...';

  @override
  String get frNoFriendsYet => 'Друзів поки немає';

  @override
  String get frNoFriendsSub => 'Знайди гравців і додай їх у друзі!';

  @override
  String get frNoRequests => 'Запитів у друзі немає';

  @override
  String get frNoRequestsSub => 'Тут з’являться запити в друзі';

  @override
  String get frChallengeMenu => 'Викликати на матч';

  @override
  String get frViewProfile => 'Профіль';

  @override
  String get frRemoveFriend => 'Видалити друга';

  @override
  String get frBlockUser => 'Заблокувати гравця';

  @override
  String frReceivedHeader(Object count) {
    return 'Отримані ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Надіслані ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гри',
      many: '$count ігор',
      few: '$count гри',
      one: '$count гра',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Надіслано $date';
  }

  @override
  String get frPending => 'Очікує';

  @override
  String get frCancelRequest => 'Скасувати запит';

  @override
  String get frReject => 'Відхилити';

  @override
  String get frAccept => 'Прийняти';

  @override
  String get frAlreadyFriends => '✓ Друзі';

  @override
  String get frAddFriend => 'Додати';

  @override
  String get frSendRequestFailed =>
      'Не вдалося надіслати запит у друзі — перевір з’єднання та спробуй ще раз';

  @override
  String get frAcceptFailed =>
      'Не вдалося прийняти запит — перевір з’єднання та спробуй ще раз';

  @override
  String get frRejectFailed =>
      'Не вдалося відхилити запит — перевір з’єднання та спробуй ще раз';

  @override
  String get frCancelFailed =>
      'Не вдалося скасувати запит — перевір з’єднання та спробуй ще раз';

  @override
  String get frBlockFailed =>
      'Не вдалося заблокувати гравця — перевір з’єднання та спробуй ще раз';

  @override
  String get frSignInSocial => 'Увійди, щоб додавати друзів і грати разом';

  @override
  String get frRequestSent => 'Запит у друзі надіслано!';

  @override
  String get frRequestAccepted => 'Запит у друзі прийнято!';

  @override
  String get frRequestRejected => 'Запит у друзі відхилено';

  @override
  String get frRequestCancelled => 'Запит у друзі скасовано';

  @override
  String frChallengeSent(Object name) {
    return '🎮 $name: виклик надіслано!';
  }

  @override
  String get frChallengeFailed =>
      'Не вдалося надіслати виклик — спробуй ще раз';

  @override
  String frBlocked(Object name) {
    return 'Заблоковано: $name';
  }

  @override
  String frUnblocked(Object name) {
    return 'Розблоковано: $name';
  }

  @override
  String get frUnblockFailed => 'Не вдалося розблокувати — спробуй ще раз';

  @override
  String frRemoved(Object name) {
    return '$name більше не в друзях';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Заблокувати $name?';
  }

  @override
  String get frBlockBody =>
      'Цей гравець зникне зі списку друзів і не зможе надсилати тобі запити в друзі чи виклики на матч. Сповіщення про це він не отримає.';

  @override
  String get frBlock => 'Заблокувати';

  @override
  String get frNoBlocked => 'Заблокованих гравців немає.';

  @override
  String get frUnblock => 'Розблокувати';

  @override
  String frHighScoreLine(Object score) {
    return 'Рекорд: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Усього ігор: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Рівень: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Статус: «$status»';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Видалити $name зі списку друзів?';
  }

  @override
  String get frRemove => 'Видалити';

  @override
  String get frLeaderboardSubtitle => 'Змагайся з друзями';

  @override
  String get frLoadingLeaderboard => 'Завантажуємо таблицю...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Додай друзів, щоб побачити власну таблицю лідерів!';

  @override
  String get frAddFriends => 'Додати друзів';

  @override
  String get tnTitle => 'Турніри';

  @override
  String get tnActive => 'Активні';

  @override
  String get tnHistory => 'Історія';

  @override
  String get tnMyStats => 'Моя статистика';

  @override
  String get tnLoading => 'Завантажуємо турніри...';

  @override
  String get tnNoActive => 'Активних турнірів немає';

  @override
  String get tnNoActiveSub => 'Зазирни пізніше — будуть нові турніри!';

  @override
  String get tnNoHistory => 'Історії турнірів немає';

  @override
  String get tnNoHistorySub =>
      'Бери участь у турнірах, і тут з’явиться історія!';

  @override
  String get tnNoStats => 'Турнірної статистики немає';

  @override
  String get tnNoStatsSub =>
      'Бери участь у турнірах і стеж за своїм прогресом!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max гравців';
  }

  @override
  String get tnJoined => 'Ти в грі';

  @override
  String tnBestScoreChip(Object score) {
    return 'Рекорд: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Місце №$rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доступно $count нагороди',
      many: 'Доступно $count нагород',
      few: 'Доступні $count нагороди',
      one: 'Доступна $count нагорода',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Докладніше →';

  @override
  String get tnOverviewCard => 'Огляд турнірів';

  @override
  String get tnWins => 'Перемоги';

  @override
  String get tnTopThree => 'Фініші в топ-3';

  @override
  String get tnBestScore => 'Рекорд';

  @override
  String get tnDetailedStats => 'Докладна статистика';

  @override
  String get tnTotalAttempts => 'Усього спроб';

  @override
  String get tnWinRate => 'Частка перемог';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Середній результат';

  @override
  String tnTopPercent(Object percent) {
    return 'Топ $percent%';
  }

  @override
  String get tnNotFound => 'Турнір не знайдено';

  @override
  String get tnLoadFailed => 'Не вдалося завантажити турнір';

  @override
  String get tnLoadingTournament => 'Завантажуємо турнір...';

  @override
  String get tnGoBack => 'Назад';

  @override
  String get tnParticipating => 'Ти береш участь!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Рекорд: $score • Спроби: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Місце №$rank';
  }

  @override
  String get tnOverview => 'Огляд';

  @override
  String get tnLeaderboard => 'Лідери';

  @override
  String get tnRules => 'Правила';

  @override
  String get tnLeaderboardFailed => 'Таблиця лідерів не завантажилася';

  @override
  String get tnCheckConnection => 'Перевір з’єднання та спробуй ще раз.';

  @override
  String get tnNoParticipants => 'Учасників поки немає';

  @override
  String get tnBeFirst => 'Перше місце ще вільне!';

  @override
  String get tnDescription => 'Опис';

  @override
  String get tnRewards => 'Нагороди';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count спроби',
      many: '$count спроб',
      few: '$count спроби',
      one: '$count спроба',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Правила турніру';

  @override
  String get tnScoringSystem => 'Підрахунок очок';

  @override
  String get tnScoringBody =>
      'До підсумкового рейтингу йде твій найкращий рахунок за час турніру. Грай скільки завгодно разів, щоб його покращити.';

  @override
  String get tnJoining => 'ВХОДИМО…';

  @override
  String get tnJoin => 'УЗЯТИ УЧАСТЬ';

  @override
  String get tnPlayNow => 'ГРАТИ ЗАРАЗ';

  @override
  String get tnProUnlimited => 'Pro · Входи без обмежень';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Залишилося входів: $count';
  }

  @override
  String get tnNoEntries => 'Входів немає — торкнися УЗЯТИ УЧАСТЬ і купи';

  @override
  String tnStarts(Object time) {
    return 'Старт $time';
  }

  @override
  String get tnRule1 => 'Зараховуються лише ігри, зіграні під час турніру';

  @override
  String get tnRule2 =>
      'Грати можна багато разів — враховується лише найкращий рахунок';

  @override
  String get tnRule3 => 'Для участі потрібно ввійти в акаунт';

  @override
  String get tnRule4 => 'Остаточні місця визначаються після завершення турніру';

  @override
  String get tnRuleSpeed => 'Швидкість гри стрімко зростає кожні 10 очок';

  @override
  String get tnRuleSurvival =>
      'Рахунок залежить від часу виживання, а не від з’їденого';

  @override
  String get tnRuleNoWalls =>
      'Змійка не б’ється об стіни, а виповзає з іншого боку екрана';

  @override
  String get tnRulePowerUps => 'Підсилення з’являються кожні 5 секунд';

  @override
  String get tnRulePerfect => 'Будь-яке зіткнення одразу завершує гру';

  @override
  String get tnRuleClassic => 'Діють звичайні правила «Змійки»';

  @override
  String get tnJoinSuccess => 'Ти береш участь у турнірі!';

  @override
  String get tnJoinFailed => 'Не вдалося приєднатися до турніру';

  @override
  String get tnJoinError => 'Помилка приєднання до турніру';

  @override
  String get tnTierBronze => 'Бронза';

  @override
  String get tnTierSilver => 'Срібло';

  @override
  String get tnTierGold => 'Золото';

  @override
  String get tnEntryRequired => 'Потрібен вхід';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Щоб узяти участь, потрібен турнірний вхід рівня «$tier».';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Входів «$tier»: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'З підпискою Pro участь у турнірах без обмежень.';

  @override
  String get tnFreeBronzeAdded => '🎉 Додано безкоштовний бронзовий вхід!';

  @override
  String get tnFreeEntryAd => 'Вхід за рекламу';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Купити вхід «$tier» - $price';
  }

  @override
  String get acLocked => 'Закрито';

  @override
  String acPercentComplete(Object percent) {
    return 'Готово: $percent%';
  }

  @override
  String get acEmpty => 'Тут немає досягнень';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Останні';

  @override
  String get rpBest => 'Найкращі';

  @override
  String get rpCrashes => 'Аварії';

  @override
  String get rpLoading => 'Завантажуємо повтори...';

  @override
  String get rpNoRecent => 'Останніх повторів немає';

  @override
  String get rpNoBest => 'Рекордних повторів немає';

  @override
  String get rpNoCrashes => 'Повторів аварій немає';

  @override
  String get rpEmptySub => 'Зіграй кілька ігор, і повтори з’являться!';

  @override
  String get rpScore => 'Рахунок';

  @override
  String get rpDuration => 'Тривалість';

  @override
  String get rpFood => 'Їжа';

  @override
  String get rpFrames => 'Кадри';

  @override
  String get rpMaxLength => 'Макс. довжина';

  @override
  String get rpWatch => 'Дивитися';

  @override
  String get rpYesterday => 'Учора';

  @override
  String get rpDeleteTitle => 'Видалити повтор';

  @override
  String rpDeleteBody(Object date) {
    return 'Видалити повтор за $date?';
  }

  @override
  String get rpDelete => 'Видалити';

  @override
  String get rpDeleted => 'Повтор видалено';

  @override
  String get rpDeleteFailed => 'Не вдалося видалити повтор';

  @override
  String get lbWeeklySub =>
      'За найкращим рахунком в одній грі цього тижня (оновлення в неділю)';

  @override
  String get lbLoadingGlobal => 'Завантажуємо світову таблицю...';

  @override
  String get lbLoadingWeekly => 'Завантажуємо таблицю тижня...';

  @override
  String get lbNoScores => 'Результатів ще немає';

  @override
  String get lbNoWeekly => 'Цього тижня результатів ще немає';

  @override
  String get lbPlayThisWeek => 'Зіграй цього тижня, щоб потрапити сюди!';

  @override
  String get lbAnonymous => 'Анонім';

  @override
  String get lbPts => 'очк.';

  @override
  String bpClaimedToast(Object name) {
    return 'Отримано: $name!';
  }

  @override
  String get bpLoading => 'Завантажуємо бойовий пропуск...';

  @override
  String get bpXpEarned => '+50 XP бойового пропуску!';

  @override
  String bpHoursLeft(Object hours) {
    return 'Ще $hours год';
  }

  @override
  String get bpSeasonCompleteUpper => 'СЕЗОН ПРОЙДЕНО';

  @override
  String get bpSeasonCosmicSerpent => 'Сезон Космічного Змія';

  @override
  String get bpUnlockedEverything => 'Відкрито всі ступені цього сезону.';

  @override
  String bpTierN(Object tier) {
    return 'Ступінь $tier';
  }

  @override
  String get bpUnlockWithPro => 'ВІДКРИТИ З PRO';

  @override
  String get bpAvailableNow => 'УЖЕ ДОСТУПНО';

  @override
  String bpTierAbbrev(Object tier) {
    return 'С$tier';
  }

  @override
  String get bpClaim => 'ЗАБРАТИ';

  @override
  String get bpPremiumWaiting => 'На тебе чекають преміум-нагороди';

  @override
  String get bpSubscribeToClaim => 'Оформи Pro, щоб забрати їх.';

  @override
  String get bpHideTiers => 'Сховати ступені';

  @override
  String bpViewAllTiers(Object count) {
    return 'Усі ступені ($count)';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'СТУПІНЬ $tier';
  }

  @override
  String get bpUnlocked => 'Відкрито';

  @override
  String bpReachTier(Object tier) {
    return 'Відкриється на ступені $tier';
  }

  @override
  String get bpBetweenSeasons => 'Перерва між сезонами';

  @override
  String get bpNoSeasonBody =>
      'Зараз бойовий пропуск не діє — наступний сезон почнеться автоматично. Зазирни трохи згодом.';

  @override
  String get bpCheckNewSeason => 'Перевірити новий сезон';

  @override
  String get pbActiveSub => 'Тобі доступні всі преміум-функції';

  @override
  String get pbYourPlan => 'Твій план';

  @override
  String get pbPlanMonthly => 'На місяць';

  @override
  String get pbPlanYearly => 'На рік';

  @override
  String pbRenewsOn(Object date) {
    return 'Поновиться $date';
  }

  @override
  String get pbSwitchToYearly => 'Перейти на річний';

  @override
  String get pbSwitchToMonthly => 'Перейти на місячний';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Почнеться сьогодні. Решту місяця буде зараховано, а рік коштує менше, ніж 12 місяців.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Почнеться після завершення оплаченого року. Сьогодні нічого не спишеться.';

  @override
  String get pbManageSubscription => 'Керувати підпискою';

  @override
  String get pbManageBlurb => 'Скасувати або змінити оплату в магазині';

  @override
  String get pbSwitchedToYearly => 'Річний план активовано';

  @override
  String get pbSwitchedToMonthly =>
      'Місячний план почнеться після цього періоду';

  @override
  String get pbAllUnlocked => 'Усе, що нижче, — твоє';

  @override
  String get pbFeatLucky => 'Щасливий шукач — більше особливої їжі';

  @override
  String get pbFeatLuckyDesc =>
      '+50% до шансу появи рідкісної особливої їжі на 50 очок у кожній грі';

  @override
  String get pbFeatPowerUps => 'Більше підсилень у грі';

  @override
  String get pbFeatPowerUpsDesc =>
      '+30% до частоти появи підсилень на полі під час гри';

  @override
  String get pbFeatTournament => 'Турніри';

  @override
  String get pbFeatTournamentDesc =>
      'Безкоштовна участь у всіх турнірах, поки діє Pro, а також бронзовий, срібний і золотий входи за кожен розрахунковий період — вони лишаються тобі';

  @override
  String get pbNotAvailable => 'Преміум-підписка недоступна';

  @override
  String get eaTitleSignIn => 'Вхід через пошту';

  @override
  String get eaExplainer =>
      'Додай до акаунта пошту й пароль, щоб купувати товари, відновлювати їх після перевстановлення та входити з будь-якого пристрою.';

  @override
  String get eaLinkExisting => 'Прив’язати наявний';

  @override
  String get eaSignIn => 'Увійти';

  @override
  String get eaCreateAccount => 'Створити акаунт';

  @override
  String get eaForgotPassword => 'Не пам’ятаєш пароль?';

  @override
  String get eaLinkToExisting => 'Прив’язати до наявного акаунта';

  @override
  String get eaMinChars => 'Щонайменше 8 символів';

  @override
  String eaMinCharsN(Object count) {
    return 'Мінімум символів: $count';
  }

  @override
  String get eaCreateAndLink => 'Створити й прив’язати акаунт';

  @override
  String get eaEmail => 'Пошта';

  @override
  String get eaEmailRequired => 'Введи адресу пошти';

  @override
  String get eaEmailInvalid => 'Введи правильну адресу';

  @override
  String get eaPassword => 'Пароль';

  @override
  String get eaPasswordRequired => 'Введи пароль';

  @override
  String get eaForgotFirst =>
      'Спочатку введи пошту вище, а потім торкнися «Не пам’ятаєш пароль?».';

  @override
  String eaResetSent(Object email) {
    return 'Лист для скидання пароля надіслано на $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Ця адреса пошти неправильна.';

  @override
  String get eaErrDisabled => 'Цей акаунт вимкнено.';

  @override
  String get eaErrNoAccount => 'Акаунта з такою поштою не знайдено.';

  @override
  String get eaErrWrongCreds => 'Неправильна пошта або пароль.';

  @override
  String get eaErrEmailInUse =>
      'Акаунт із такою поштою вже існує. Спробуй увійти.';

  @override
  String get eaErrWeakPassword =>
      'Пароль надто простий. Потрібно щонайменше 8 символів.';

  @override
  String get eaErrNotEnabled =>
      'Вхід за поштою та паролем вимкнено. Звернися до підтримки.';

  @override
  String get eaErrTooMany =>
      'Забагато спроб. Зачекай кілька хвилин і спробуй ще раз.';

  @override
  String get eaErrNetwork => 'Помилка мережі. Перевір з’єднання.';

  @override
  String get eaErrAlreadyLinked =>
      'До цього акаунта вже прив’язано пошту й пароль.';

  @override
  String get eaErrRecentLogin =>
      'Заради безпеки увійди ще раз перед прив’язкою.';

  @override
  String get eaErrGeneric => 'Щось пішло не так. Спробуй ще раз.';

  @override
  String get faChooseHow => 'Вибери, як хочеш грати:';

  @override
  String get faSigningIn => 'Входимо...';

  @override
  String get faSignInEmail => 'Увійти через пошту';

  @override
  String get faContinueGuest => 'Продовжити як гість';

  @override
  String get faReviewNote =>
      'Перш ніж продовжити, переглянь нашу Політику приватності та Умови використання';

  @override
  String get faAgreeCheckbox =>
      'Політику приватності й Умови використання прочитано, погоджуюся з ними';

  @override
  String get faContinueToSignIn => 'Перейти до входу';

  @override
  String get faAppleFailed => 'Не вдалося ввійти через Apple. Спробуй ще раз.';

  @override
  String get faGoogleFailed =>
      'Не вдалося ввійти через Google. Спробуй ще раз.';

  @override
  String get faUnexpected => 'Сталася неочікувана помилка. Спробуй ще раз.';

  @override
  String get faGuestFailed => 'Не вдалося продовжити як гість. Спробуй ще раз.';

  @override
  String get ldInitializing => 'Запускаємо Snake Classic...';

  @override
  String get ldStepCore => 'Запускаємо основні системи...';

  @override
  String get ldStepProfile => 'Створюємо профіль гравця...';

  @override
  String get ldStepPrefs => 'Завантажуємо налаштування...';

  @override
  String get ldStepCloud => 'Синхронізуємо з хмарою...';

  @override
  String get ldStepGameData => 'Завантажуємо дані гри...';

  @override
  String get ldStepAudio => 'Налаштовуємо звук...';

  @override
  String get ldStepAds => 'Готуємо нагороди...';

  @override
  String get ldStepSetup => 'Перевіряємо готовність...';

  @override
  String get ldWelcome => 'Вітаємо!';

  @override
  String get ldReady => 'Можна грати!';

  @override
  String ldInitFailed(Object error) {
    return 'Помилка запуску: $error';
  }

  @override
  String get ldRetrying => 'Пробуємо запустити ще раз...';

  @override
  String get ldInitFailedUpper => 'НЕ ВДАЛОСЯ ЗАПУСТИТИ';

  @override
  String get ldRetryUpper => 'ЩЕ РАЗ';

  @override
  String get pgPreparing => 'ГОТУЄМО АРЕНУ';

  @override
  String get pgTournamentMode => 'ТУРНІРНА ГРА';

  @override
  String get pgDPadControls => 'Керування D-pad';

  @override
  String get pgSwipeControls => 'Керування свайпами';

  @override
  String get pgLevel => 'РІВЕНЬ';

  @override
  String get pgBest => 'РЕКОРД';

  @override
  String get pgGames => 'ІГРИ';

  @override
  String get pgTapToStart => 'ТОРКНИСЯ ЕКРАНА, ЩОБ ПОЧАТИ';

  @override
  String get wtWelcomeTitle => 'Вітаємо у грі!';

  @override
  String get wtWelcomeMsg =>
      'Навчімося грати у Snake Classic. Це коротке навчання покаже основи.';

  @override
  String get wtHudTitle => 'Перебіг гри';

  @override
  String get wtHudMsg =>
      'На верхній панелі — твій рахунок, рівень і рекорд. Стеж за прогресом під час гри!';

  @override
  String get wtControlsTitle => 'Керування';

  @override
  String get wtControlsMsg =>
      'Змінюй напрямок свайпом по полю, екранним D-pad, кнопками повороту, джойстиком або клавішами-стрілками. Вибери свій спосіб у «Налаштування → Керування» або в меню паузи.';

  @override
  String get wtPracticeRightTitle => 'Спробуй — поверни ПРАВОРУЧ';

  @override
  String get wtPracticeRightMsg =>
      'Поверни праворуч, щоб продовжити. Підійде свайп, D-pad або стрілки.';

  @override
  String get wtPracticeUpTitle => 'Чудово — тепер ВГОРУ';

  @override
  String get wtPracticeUpMsg => 'Поверни вгору, щоб продовжити.';

  @override
  String get wtFoodTitle => 'Їж, щоб рости';

  @override
  String get wtFoodMsg =>
      'Веди змійку до їжі, що з’являється на полі. З кожним шматочком змійка довшає!';

  @override
  String get wtComboTitle => 'Збирай комбо';

  @override
  String get wtComboMsg =>
      'Їж і не розбивайся, щоб набирати комбо. 5 укусів дають 1.5×, 10 — 2×, 20 — 3×. Що вище комбо, то яскравіше палає вогник біля рахунку.';

  @override
  String get wtPowerUpsTitle => 'Підсилення';

  @override
  String get wtPowerUpsMsg =>
      'Часом з’являються блискучі значки — з’їж, і підсилення спрацює. Кільце навколо значка тане разом із його дією, а на паузі відлік зупиняється.';

  @override
  String get wtWallsTitle => 'Стережися стін!';

  @override
  String get wtWallsMsg =>
      'Не торкайся країв поля: врізалася змійка в стіну — і гру закінчено!';

  @override
  String get wtSelfTitle => 'Не вкуси себе!';

  @override
  String get wtSelfMsg =>
      'Що довша змійка, то обережніше: не врізайся у власне тіло!';

  @override
  String get wtPauseTitle => 'Пауза будь-коли';

  @override
  String get wtPauseMsg =>
      'Торкнися значка паузи, щоб зупинити забіг. Звідти можна продовжити, почати спочатку, відкрити довідник, повторити навчання, змінити керування або ввімкнути рух по клітинках.';

  @override
  String get wtReadyTitle => 'Усе готово!';

  @override
  String get wtReadyMsg =>
      'Хай щастить! У меню паузи є довідник: комбо, підсилення, режими й причини аварій. А в профілі відкриватимуться досягнення.';

  @override
  String get wtStartPlaying => 'Почати гру!';

  @override
  String get wtSkipTutorial => 'Пропустити навчання';

  @override
  String get wtSwipeRightUpper => 'ПРАВОРУЧ';

  @override
  String get wtSwipeLeftUpper => 'ЛІВОРУЧ';

  @override
  String get wtSwipeUpUpper => 'ВГОРУ';

  @override
  String get wtSwipeDownUpper => 'ВНИЗ';

  @override
  String get wtSwipeAnywhereScreen => 'Свайп, D-pad або стрілки';

  @override
  String get wtSwipeAnywhere => 'Твій хід!';

  @override
  String get wtGotIt => 'Зрозуміло!';

  @override
  String get wtNext => 'Далі';

  @override
  String get wtSkip => 'Пропустити';

  @override
  String get wtWaiting => 'Чекаємо...';

  @override
  String get hwDailyTitle => 'Щоденні завдання';

  @override
  String get hwDailyMsg =>
      'Виконуй щоденні завдання й отримуй додаткові монети та нагороди. Щодня нові!';

  @override
  String get hudTournamentBadge => 'ТУРНІР';

  @override
  String get poStore => 'Магазин';

  @override
  String get poSnapOn => 'КЛІТКИ: ТАК';

  @override
  String get poSnapOff => 'КЛІТКИ: НІ';

  @override
  String get updateReadyTitle => 'Оновлення готове';

  @override
  String get updateReadyRestart => 'Перезапустити';

  @override
  String get poUpdateReady => 'ПЕРЕЗАПУСТИ, ЩОБ ОНОВИТИ';

  @override
  String get poHowToPlay => 'ЯК ГРАТИ';

  @override
  String get poGameGuide => 'ДОВІДНИК';

  @override
  String get dcTitle => 'Щоденні завдання';

  @override
  String get dcNoChallenges => 'Завдань немає';

  @override
  String get dcAllComplete => 'Усе виконано!';

  @override
  String dcBonusCoins(Object count) {
    return 'Бонус +$count';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · збірка $build';
  }

  @override
  String get crTagline => 'Класична «Змійка» в новому образі.';

  @override
  String get crChipModes => 'Режими';

  @override
  String get crChipAchievements => 'Досягнення';

  @override
  String get crChipDaily => 'Щоденні';

  @override
  String get crChipLeaderboards => 'Таблиці лідерів';

  @override
  String get crChipCosmetics => 'Вигляд';

  @override
  String get crCraftedBy => 'Автор гри';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Усі права захищено';
  }

  @override
  String get gbSpeedNormal => 'Звичайна';

  @override
  String get gbSpeedFast => 'Швидка';

  @override
  String get gbSpeedFaster => 'Ще швидша';

  @override
  String get gbSpeedBlazing => 'Шалена';

  @override
  String get gbSpeedInsane => 'Безумна';

  @override
  String get gbSpeedMax => 'МАКС';

  @override
  String get gbLength => 'Довжина';

  @override
  String get gbSpeed => 'Швидкість';

  @override
  String get rarityCommon => 'Звичайне';

  @override
  String get rarityRare => 'Цінне';

  @override
  String get rarityEpic => 'Епічне';

  @override
  String get rarityLegendary => 'Легендарне';

  @override
  String get rarityDiamond => 'Діамантове';

  @override
  String get achTitleFirstBite => 'Перший укус';

  @override
  String get achDescFirstBite => 'Набери своє перше очко';

  @override
  String get achTitleGettingStarted => 'Гарний початок';

  @override
  String get achDescGettingStarted => 'Набери 100 очок';

  @override
  String get achTitleHighScorer => 'Високий рахунок';

  @override
  String get achDescHighScorer => 'Набери 500 очок за одну гру';

  @override
  String get achTitleMasterScorer => 'Майстер очок';

  @override
  String get achDescMasterScorer => 'Набери 1000 очок за одну гру';

  @override
  String get achTitleLegendaryScorer => 'Легендарний рахунок';

  @override
  String get achDescLegendaryScorer => 'Набери 2000 очок за одну гру';

  @override
  String get achTitleFirstGame => 'Перша гра';

  @override
  String get achDescFirstGame => 'Зіграй свою першу гру';

  @override
  String get achTitleRegularPlayer => 'Постійний гравець';

  @override
  String get achDescRegularPlayer => 'Зіграй 10 ігор';

  @override
  String get achTitleDedicatedPlayer => 'Відданий гравець';

  @override
  String get achDescDedicatedPlayer => 'Зіграй 50 ігор';

  @override
  String get achTitleSnakeEnthusiast => 'Любов до змійки';

  @override
  String get achDescSnakeEnthusiast => 'Зіграй 100 ігор';

  @override
  String get achTitleSnakeAddict => 'Змійкозалежність';

  @override
  String get achDescSnakeAddict => 'Зіграй 500 ігор';

  @override
  String get achTitleSurvivor => 'Жива й ціла';

  @override
  String get achDescSurvivor => 'Протримайся 60 секунд';

  @override
  String get achTitleEndurance => 'Витривалість';

  @override
  String get achDescEndurance => 'Протримайся 2 хвилини';

  @override
  String get achTitleMarathon => 'Марафон';

  @override
  String get achDescMarathon => 'Протримайся 5 хвилин';

  @override
  String get achTitleNoWalls => 'Повз стіни';

  @override
  String get achDescNoWalls => 'Зіграй 5 ігор, не врізавшись у стіну';

  @override
  String get achTitleSpeedster => 'Гонщик';

  @override
  String get achDescSpeedster => 'Дійди до рівня 10 (найвища швидкість)';

  @override
  String get achTitlePerfectionist => 'Перфекціоніст';

  @override
  String get achDescPerfectionist => 'Заверши гру, не врізавшись у себе';

  @override
  String get achTitleAllFoodTypes => 'Гурман';

  @override
  String get achDescAllFoodTypes => 'З’їж усі 3 види їжі за одну гру';

  @override
  String get achTitleHalfGrand => 'П’ять тисяч';

  @override
  String get achDescHalfGrand => 'Набери 5000 очок за одну гру';

  @override
  String get achTitleScoreSniper => 'Снайпер очок';

  @override
  String get achDescScoreSniper => 'Набери 10 000 очок за одну гру';

  @override
  String get achTitleFiveDigitClub => 'Клуб п’ятизначних';

  @override
  String get achDescFiveDigitClub => 'Набери 25 000 очок за одну гру';

  @override
  String get achTitleScoreTycoon => 'Магнат очок';

  @override
  String get achDescScoreTycoon => 'Набери 50 000 очок за одну гру';

  @override
  String get achTitleScoreGod => 'Божество очок';

  @override
  String get achDescScoreGod => 'Набери 100 000 очок за одну гру';

  @override
  String get achTitlePointCollector => 'Збирач очок';

  @override
  String get achDescPointCollector => 'Назбирай 10 000 очок за весь час';

  @override
  String get achTitlePointHoarder => 'Скарбниця очок';

  @override
  String get achDescPointHoarder => 'Назбирай 100 000 очок за весь час';

  @override
  String get achTitleHalfMillionClub => 'Клуб пів мільйона';

  @override
  String get achDescHalfMillionClub => 'Назбирай 500 000 очок за весь час';

  @override
  String get achTitlePointMillionaire => 'Мільйонер';

  @override
  String get achDescPointMillionaire => 'Назбирай 1 000 000 очок за весь час';

  @override
  String get achTitleDecamillionaire => 'Мультимільйонер';

  @override
  String get achDescDecamillionaire => 'Назбирай 10 000 000 очок за весь час';

  @override
  String get achTitleSnakeVeteran => 'Ветеран змійки';

  @override
  String get achDescSnakeVeteran => 'Зіграй 1000 ігор';

  @override
  String get achTitleSnakeLegend => 'Легенда змійки';

  @override
  String get achDescSnakeLegend => 'Зіграй 5000 ігор';

  @override
  String get achTitleIronWill => 'Залізна воля';

  @override
  String get achDescIronWill => 'Протримайся 10 хвилин за одну гру';

  @override
  String get achTitleEternalSnake => 'Вічна змійка';

  @override
  String get achDescEternalSnake => 'Протримайся 20 хвилин за одну гру';

  @override
  String get achTitleTimeLord => 'Володар часу';

  @override
  String get achDescTimeLord => 'Протримайся 30 хвилин за одну гру';

  @override
  String get achTitleFirstBiteSnack => 'Легкий перекус';

  @override
  String get achDescFirstBiteSnack => 'З’їж 5 частувань за одну гру';

  @override
  String get achTitleHungrySnake => 'Голодна змійка';

  @override
  String get achDescHungrySnake => 'З’їж 20 частувань за одну гру';

  @override
  String get achTitleFamished => 'Вовчий апетит';

  @override
  String get achDescFamished => 'З’їж 50 частувань за одну гру';

  @override
  String get achTitleRavenous => 'Ненажера';

  @override
  String get achDescRavenous => 'З’їж 100 частувань за одну гру';

  @override
  String get achTitleInsatiable => 'Ненаситна';

  @override
  String get achDescInsatiable => 'З’їж 200 частувань за одну гру';

  @override
  String get achTitleBlackHoleStomach => 'Шлунок — чорна діра';

  @override
  String get achDescBlackHoleStomach => 'З’їж 500 частувань за одну гру';

  @override
  String get achTitleFoodieApprentice => 'Ласун-початківець';

  @override
  String get achDescFoodieApprentice => 'З’їж 100 частувань за весь час';

  @override
  String get achTitleFoodiePro => 'Ласун-профі';

  @override
  String get achDescFoodiePro => 'З’їж 1000 частувань за весь час';

  @override
  String get achTitleFoodieMaster => 'Майстер-ласун';

  @override
  String get achDescFoodieMaster => 'З’їж 10 000 частувань за весь час';

  @override
  String get achTitleFoodieGod => 'Божество ласунів';

  @override
  String get achDescFoodieGod => 'З’їж 50 000 частувань за весь час';

  @override
  String get achTitleQuickPlayer => 'Швидка гра';

  @override
  String get achDescQuickPlayer => 'Грай загалом 1 годину';

  @override
  String get achTitleEngagedPlayer => 'Захоплений гравець';

  @override
  String get achDescEngagedPlayer => 'Грай загалом 10 годин';

  @override
  String get achTitleHardcorePlayer => 'Хардкорний гравець';

  @override
  String get achDescHardcorePlayer => 'Грай загалом 50 годин';

  @override
  String get achTitleSnakeObsessed => 'Одержимість змійкою';

  @override
  String get achDescSnakeObsessed => 'Грай загалом 100 годин';

  @override
  String get achTitleTouchGrass => 'Вийди надвір';

  @override
  String get achDescTouchGrass =>
      'Грай загалом 250 годин — може, час прогулятися?';

  @override
  String get achTitleLevel5 => 'Учень';

  @override
  String get achDescLevel5 => 'Досягни рівня 5';

  @override
  String get achTitleLevel10 => 'Підмайстер';

  @override
  String get achDescLevel10 => 'Досягни рівня 10';

  @override
  String get achTitleLevel25 => 'Знавець';

  @override
  String get achDescLevel25 => 'Досягни рівня 25';

  @override
  String get achTitleLevel50 => 'Майстер';

  @override
  String get achDescLevel50 => 'Досягни рівня 50';

  @override
  String get achTitleLevel100 => 'Гросмейстер';

  @override
  String get achDescLevel100 => 'Досягни рівня 100';

  @override
  String get achTitleClassicInitiate => 'Новачок класики';

  @override
  String get achDescClassicInitiate => 'Заверши 10 ігор у режимі «Класика»';

  @override
  String get achTitleClassicVeteran => 'Ветеран класики';

  @override
  String get achDescClassicVeteran => 'Заверши 100 ігор у режимі «Класика»';

  @override
  String get achTitleClassic1000 => 'Поціновувач класики';

  @override
  String get achDescClassic1000 => 'Набери 1000 очок у «Класиці»';

  @override
  String get achTitleClassic5000 => 'Маестро класики';

  @override
  String get achDescClassic5000 => 'Набери 5000 очок у «Класиці»';

  @override
  String get achTitleZenInitiate => 'Новачок дзену';

  @override
  String get achDescZenInitiate => 'Заверши 10 ігор у режимі дзен';

  @override
  String get achTitleZenGarden => 'Сад дзен';

  @override
  String get achDescZenGarden => '500 очок у режимі дзен';

  @override
  String get achTitleZenMaster => 'Майстер дзен';

  @override
  String get achDescZenMaster => '5000 очок у режимі дзен';

  @override
  String get achTitleSpeedInitiate => 'Жага швидкості';

  @override
  String get achDescSpeedInitiate => 'Заверши 10 ігор «Швидкісний виклик»';

  @override
  String get achTitleSpeedrunner => 'Спідранер';

  @override
  String get achDescSpeedrunner => '500 очок у «Швидкісному виклику»';

  @override
  String get achTitleLightning => 'Блискавка';

  @override
  String get achDescLightning => '2000 очок у «Швидкісному виклику»';

  @override
  String get achTitleMultifoodInitiate => 'Їстівний краєвид';

  @override
  String get achDescMultifoodInitiate => 'Заверши 10 ігор «Багато їжі»';

  @override
  String get achTitleBuffet => 'Фуршет';

  @override
  String get achDescBuffet => '1000 очок у режимі «Багато їжі»';

  @override
  String get achTitleSmorgasbord => 'Бенкет';

  @override
  String get achDescSmorgasbord => '5000 очок у режимі «Багато їжі»';

  @override
  String get achTitleSurvivalInitiate => 'Новачок виживання';

  @override
  String get achDescSurvivalInitiate => 'Заверши 10 ігор «Виживання»';

  @override
  String get achTitleSurvivalPro => 'Профі виживання';

  @override
  String get achDescSurvivalPro => 'Протримайся 5 хвилин у «Виживанні»';

  @override
  String get achTitleLastSnakeStanding => 'Остання змійка';

  @override
  String get achDescLastSnakeStanding => '2500 очок у «Виживанні»';

  @override
  String get achTitleTimeattackInitiate => 'Наввипередки з часом';

  @override
  String get achDescTimeattackInitiate => 'Заверши 10 ігор «Гра на час»';

  @override
  String get achTitleBeatTheClock => 'Швидше за час';

  @override
  String get achDescBeatTheClock => 'Протримайся всі 3 хвилини у «Грі на час»';

  @override
  String get achTitleTimeattackMaster => 'Майстер гри на час';

  @override
  String get achDescTimeattackMaster => 'Набери 3000 очок у «Грі на час»';

  @override
  String get achTitleComboStarter => 'Перше комбо';

  @override
  String get achDescComboStarter => 'Збери комбо 5x за одну гру';

  @override
  String get achTitleComboMaster => 'Майстер комбо';

  @override
  String get achDescComboMaster => 'Збери комбо 10x за одну гру';

  @override
  String get achTitleComboPro => 'Профі комбо';

  @override
  String get achDescComboPro => 'Збери комбо 20x за одну гру';

  @override
  String get achTitleComboGod => 'Божество комбо';

  @override
  String get achDescComboGod => 'Збери комбо 50x за одну гру';

  @override
  String get achTitleComboLegend => 'Легенда комбо';

  @override
  String get achDescComboLegend => 'Збери комбо 100x за одну гру';

  @override
  String get achTitleGrowingSnake => 'Змійка росте';

  @override
  String get achDescGrowingSnake => 'Вирости змійку до довжини 20';

  @override
  String get achTitleBigSnake => 'Велика змійка';

  @override
  String get achDescBigSnake => 'Вирости змійку до довжини 50';

  @override
  String get achTitleHugeSnake => 'Величезна змійка';

  @override
  String get achDescHugeSnake => 'Вирости змійку до довжини 100';

  @override
  String get achTitleMassiveSnake => 'Гігантська змійка';

  @override
  String get achDescMassiveSnake => 'Вирости змійку до довжини 200';

  @override
  String get achTitleAnaconda => 'Анаконда';

  @override
  String get achDescAnaconda => 'Вирости змійку до довжини 500';

  @override
  String get achTitleFirstPowerUp => 'Підсилення!';

  @override
  String get achDescFirstPowerUp => 'Збери своє перше підсилення';

  @override
  String get achTitlePowerPlayer => 'Сильний гравець';

  @override
  String get achDescPowerPlayer => 'Збери 10 підсилень за весь час';

  @override
  String get achTitlePowerHungry => 'Жага сили';

  @override
  String get achDescPowerHungry => 'Збери 50 підсилень за весь час';

  @override
  String get achTitlePowerAddict => 'Силозалежність';

  @override
  String get achDescPowerAddict => 'Збери 200 підсилень за весь час';

  @override
  String get achTitlePowerMaster => 'Володар сили';

  @override
  String get achDescPowerMaster => 'Збери 1000 підсилень за весь час';

  @override
  String get achTitleVarietyPack => 'Повний асортимент';

  @override
  String get achDescVarietyPack =>
      'Збери кожен із 4 видів підсилень хоча б раз';

  @override
  String get achTitleSpeedDemon => 'Демон швидкості';

  @override
  String get achDescSpeedDemon => 'Збери 25 підсилень «Прискорення»';

  @override
  String get achTitleImmortalStreak => 'Серія безсмертя';

  @override
  String get achDescImmortalStreak => 'Збери 25 підсилень «Невразливість»';

  @override
  String get achTitleSpecialDiet => 'Особлива дієта';

  @override
  String get achDescSpecialDiet => 'З’їж 50 особливих частувань за весь час';

  @override
  String get achTitleBonusHunter => 'Ловець бонусів';

  @override
  String get achDescBonusHunter => 'З’їж 100 бонусних частувань за весь час';

  @override
  String get achTitleUntouchable5 => 'Недосяжність';

  @override
  String get achDescUntouchable5 =>
      'Заверши 5 ідеальних ігор (без зіткнень, від 30 с)';

  @override
  String get achTitleUntouchable20 => 'Бездоганність';

  @override
  String get achDescUntouchable20 => 'Заверши 20 ідеальних ігор';

  @override
  String get achTitleUntouchable50 => 'Недосяжна легенда';

  @override
  String get achDescUntouchable50 => 'Заверши 50 ідеальних ігор';

  @override
  String get achTitleHotStreak => 'Гаряча серія';

  @override
  String get achDescHotStreak =>
      '5 ігор поспіль із рахунком >0 і довших за 30 с';

  @override
  String get achTitleOnFire => 'У вогні';

  @override
  String get achDescOnFire => 'Серія з 10 ігор (від 30 с кожна)';

  @override
  String get achTitleUnstoppable => 'Не спинити';

  @override
  String get achDescUnstoppable => 'Серія з 25 ігор (від 30 с кожна)';

  @override
  String get achTitleDailyThree => 'Щоденна гра';

  @override
  String get achDescDailyThree => 'Грай 3 дні поспіль';

  @override
  String get achTitleWeekWarrior => 'Воїн тижня';

  @override
  String get achDescWeekWarrior => 'Грай 7 днів поспіль';

  @override
  String get achTitleVelocity => 'Розгін';

  @override
  String get achDescVelocity => 'Дійди до рівня 15 за одну гру';

  @override
  String get achTitleMachSpeed => 'Надзвук';

  @override
  String get achDescMachSpeed => 'Дійди до рівня 20 за одну гру';

  @override
  String get achTitleCosmicSnake => 'Космічна змійка';

  @override
  String get achDescCosmicSnake => 'Дійди до рівня 25 за одну гру';

  @override
  String get achTitleModeExplorer => 'Дослідник режимів';

  @override
  String get achDescModeExplorer =>
      'Зіграй хоча б по одній грі у 3 різних режимах';

  @override
  String get achTitleAllModePlayer => 'Гравець усіх режимів';

  @override
  String get achDescAllModePlayer =>
      'Зіграй хоча б по одній грі в кожному з 8 режимів';

  @override
  String get achTitleNightOwl => 'Нічна сова';

  @override
  String get achDescNightOwl => 'Заверши гру між північчю та 5-ю ранку';

  @override
  String get achTitleEarlyBird => 'Рання пташка';

  @override
  String get achDescEarlyBird => 'Заверши гру між 5-ю та 8-ю ранку';

  @override
  String get achTitleWeekendWarrior => 'Воїн вихідних';

  @override
  String get achDescWeekendWarrior => 'Заверши 10 ігор у вихідні';

  @override
  String get ppuMegaSpeedBoost => 'Мегаприскорення';

  @override
  String get ppuMegaInvincibility => 'Меганевразливість';

  @override
  String get ppuMegaScoreMultiplier => 'Мегамножник очок';

  @override
  String get ppuMegaSlowMotion => 'Мегасповільнення';

  @override
  String get ppuTeleport => 'Телепорт';

  @override
  String get ppuSizeReducer => 'Зменшувач';

  @override
  String get ppuScoreShield => 'Щит очок';

  @override
  String get ppuComboMultiplier => 'Множник комбо';

  @override
  String get ppuTimeWarp => 'Викривлення часу';

  @override
  String get ppuMagneticFood => 'Магнітна їжа';

  @override
  String get ppuGhostMode => 'Режим привида';

  @override
  String get ppuDoubleTrouble => 'Подвійна біда';

  @override
  String get ppuLuckyCharm => 'Талісман удачі';

  @override
  String get ppuPowerSurge => 'Сплеск сили';

  @override
  String get bundleMegaPack => 'Меганабір підсилень';

  @override
  String get bundleMegaPackDesc => 'Потужніші версії класичних підсилень';

  @override
  String get skinClassic => 'Класична';

  @override
  String get skinGolden => 'Золота змійка';

  @override
  String get skinRainbow => 'Веселкова змійка';

  @override
  String get skinGalaxy => 'Галактична змійка';

  @override
  String get skinDragon => 'Змійка-дракон';

  @override
  String get skinElectric => 'Електрична змійка';

  @override
  String get skinFire => 'Вогняна змійка';

  @override
  String get skinIce => 'Крижана змійка';

  @override
  String get skinShadow => 'Тіньова змійка';

  @override
  String get skinNeon => 'Неонова змійка';

  @override
  String get skinCrystal => 'Кришталева змійка';

  @override
  String get skinCosmic => 'Космічна змійка';

  @override
  String get skinClassicDesc => 'Змійка у своєму звичному вигляді';

  @override
  String get skinGoldenDesc => 'Золота змійка, що сяє з кожним рухом';

  @override
  String get skinRainbowDesc =>
      'Барвиста змійка, що переливається всіма кольорами веселки';

  @override
  String get skinGalaxyDesc => 'Космічна змійка із зоряним візерунком';

  @override
  String get skinDragonDesc =>
      'Люта змійка в драконячій лусці з містичною силою';

  @override
  String get skinElectricDesc => 'Потріскує від електрики';

  @override
  String get skinFireDesc => 'Яскраво палає вогняним візерунком';

  @override
  String get skinIceDesc => 'Крижана краса з кришталевим блиском';

  @override
  String get skinShadowDesc => 'Темна й загадкова змійка-тінь';

  @override
  String get skinNeonDesc => 'Сяє неоновими вогнями кіберпанку';

  @override
  String get skinCrystalDesc =>
      'Прозора кришталева змійка з райдужними відблисками';

  @override
  String get skinCosmicDesc => 'Змійка із зоряного пилу та космічної матерії';

  @override
  String get trailNone => 'Без сліду';

  @override
  String get trailParticle => 'Слід із часточок';

  @override
  String get trailGlow => 'Сяйливий слід';

  @override
  String get trailRainbow => 'Веселковий слід';

  @override
  String get trailFire => 'Вогняний слід';

  @override
  String get trailElectric => 'Електричний слід';

  @override
  String get trailStar => 'Зоряний слід';

  @override
  String get trailCosmic => 'Космічний слід';

  @override
  String get trailNeon => 'Неоновий слід';

  @override
  String get trailShadow => 'Тіньовий слід';

  @override
  String get trailCrystal => 'Кришталевий слід';

  @override
  String get trailDragon => 'Драконячий слід';

  @override
  String get trailNoneDesc => 'Сама змійка, без жодного сліду';

  @override
  String get trailParticleDesc => 'Лишає по собі блискучі часточки';

  @override
  String get trailGlowDesc => 'Сяйво, що згасає позаду змійки';

  @override
  String get trailRainbowDesc => 'Барвистий слід усіх кольорів веселки';

  @override
  String get trailFireDesc => 'Палаючий слід із жаринами';

  @override
  String get trailElectricDesc => 'Іскристий електричний слід із блискавками';

  @override
  String get trailStarDesc => 'Мерехтливі зірки пливуть слідом за змійкою';

  @override
  String get trailCosmicDesc => 'Космічний пил і туманності';

  @override
  String get trailNeonDesc => 'Яскраве неонове сяйво в стилі кіберпанк';

  @override
  String get trailShadowDesc => 'Темна тінь із димними клубами';

  @override
  String get trailCrystalDesc => 'Кришталеві скалки, що поволі тануть';

  @override
  String get trailDragonDesc => 'Містичний слід драконячого подиху';

  @override
  String get coinPackSmall => 'Стартовий набір';

  @override
  String get coinPackMedium => 'Вигідний набір';

  @override
  String get coinPackLarge => 'Преміум-набір';

  @override
  String get coinPackMega => 'Найбільший набір';

  @override
  String coinsAmount(Object coins) {
    return '$coins монет';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus бонус';
  }

  @override
  String get boardSmall => 'Мале';

  @override
  String get boardClassic => 'Класичне';

  @override
  String get boardLarge => 'Велике';

  @override
  String get boardHuge => 'Просторе';

  @override
  String get boardEpic => 'Епічне';

  @override
  String get boardMassive => 'Величезне';

  @override
  String get boardUltimate => 'Найбільше';

  @override
  String get boardSmallDesc => 'Швидкі ігри, обмаль місця';

  @override
  String get boardClassicDesc => 'Та сама «Змійка»';

  @override
  String get boardLargeDesc => 'Більше місця, щоб рости';

  @override
  String get boardHugeDesc => 'Багато місця й великий виклик';

  @override
  String get boardEpicDesc => 'Велике поле для досвідчених гравців';

  @override
  String get boardMassiveDesc => 'Величезне поле для епічних ігор';

  @override
  String get boardUltimateDesc => 'Найбільше поле з можливих';

  @override
  String get crashLabelSkip => 'Пропуск';

  @override
  String get crashLabelUntilTap => 'До дотику';

  @override
  String get tgmClassic => 'Класика';

  @override
  String get tgmSpeedRun => 'Швидкісний забіг';

  @override
  String get tgmSurvival => 'Виживання';

  @override
  String get tgmNoWalls => 'Без стін';

  @override
  String get tgmPowerUpMadness => 'Шалені підсилення';

  @override
  String get tgmPerfectGame => 'Ідеальна гра';

  @override
  String get tgmClassicDesc => 'Звичайні правила «Змійки»';

  @override
  String get tgmSpeedRunDesc => 'Швидкість гри стрімко зростає';

  @override
  String get tgmSurvivalDesc => 'Протримайся якнайдовше';

  @override
  String get tgmNoWallsDesc => 'Змійка виповзає з іншого боку екрана';

  @override
  String get tgmPowerUpMadnessDesc => 'Підсилення з’являються часто';

  @override
  String get tgmPerfectGameDesc =>
      'Без права на помилку: одне зіткнення — і кінець';

  @override
  String get ttDaily => 'Виклик дня';

  @override
  String get ttWeekly => 'Турнір тижня';

  @override
  String get ttSpecial => 'Особлива подія';

  @override
  String get tsUpcoming => 'Незабаром';

  @override
  String get tsActive => 'Триває';

  @override
  String get tsEnded => 'Завершено';

  @override
  String get cdEasy => 'Легке';

  @override
  String get cdMedium => 'Звичне';

  @override
  String get cdHard => 'Складне';

  @override
  String get usOnline => 'У мережі';

  @override
  String get usOffline => 'Не в мережі';

  @override
  String get usPlaying => 'Грає';

  @override
  String get bprXpBoost => 'Бонус XP';

  @override
  String get bprCoins => 'Монети';

  @override
  String get bprTheme => 'Тема';

  @override
  String get bprSkin => 'Скін змійки';

  @override
  String get bprTrail => 'Ефект сліду';

  @override
  String get bprPowerUp => 'Підсилення';

  @override
  String get bprTournamentEntry => 'Вхід на турнір';

  @override
  String get bprTitle => 'Титул гравця';

  @override
  String get bprAvatar => 'Аватар';

  @override
  String get bprSpecial => 'Особлива нагорода';

  @override
  String get bprnStarDust => 'Зоряний пил';

  @override
  String get bprnEnergyPack => 'Набір енергії';

  @override
  String get bprnBronzeEntry => 'Бронзовий вхід';

  @override
  String get bprnSilverEntry => 'Срібний вхід';

  @override
  String get bprnStargazer => 'Споглядач зірок';

  @override
  String get bprnVoyager => 'Мандрівник';

  @override
  String get bprnNebulaTheme => 'Тема «Туманність»';

  @override
  String get bprnStardustTrail => 'Слід зоряного пилу';

  @override
  String get bprnLegendaryCrate => 'Легендарна скриня';

  @override
  String get bprnMegaXp => 'Мега XP';

  @override
  String get bprnCosmicCharge => 'Космічний заряд';

  @override
  String get bprnNovaBurst => 'Спалах наднової';

  @override
  String get bprnGalaxySkin => 'Галактичний скін';

  @override
  String get bprnCrystalSerpent => 'Кришталевий змій';

  @override
  String get bprnPlasmaWake => 'Плазмовий слід';

  @override
  String get bprnCosmicAura => 'Космічна аура';

  @override
  String get bprnCyberpunkTheme => 'Тема «Кіберпанк»';

  @override
  String get bprnCrystalTheme => 'Тема «Кришталь»';

  @override
  String get bprnSeasonTrophy => 'Трофей сезону';

  @override
  String get bprnCosmicCrown => 'Космічна корона';

  @override
  String get bprnCosmicLegend => 'Космічна легенда';

  @override
  String get bprnStarCommander => 'Зоряний командир';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity монет';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Безкоштовна нагорода: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Ексклюзивна преміум-нагорода: $type';
  }

  @override
  String get insHowToPlay => 'ЯК ГРАТИ';

  @override
  String get insObjective => 'МЕТА';

  @override
  String get insObjectiveBody =>
      'Їж, щоб рости. Стіна або власне тіло завершують забіг, а що довше тримаєшся, то швидша змійка.';

  @override
  String get insControls => 'КЕРУВАННЯ';

  @override
  String get insSwipeUp => 'Свайп угору ↑';

  @override
  String get insSwipeUpDesc => 'Змійка повзе вгору';

  @override
  String get insSwipeDown => 'Свайп униз ↓';

  @override
  String get insSwipeDownDesc => 'Змійка повзе вниз';

  @override
  String get insSwipeLeft => 'Свайп ліворуч ←';

  @override
  String get insSwipeLeftDesc => 'Змійка повзе ліворуч';

  @override
  String get insSwipeRight => 'Свайп праворуч →';

  @override
  String get insSwipeRightDesc => 'Змійка повзе праворуч';

  @override
  String get insArrowKeys => 'Клавіші-стрілки';

  @override
  String get insArrowKeysDesc => 'Змінити напрямок';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Змінити напрямок';

  @override
  String get insSpacebar => 'Пробіл';

  @override
  String get insSpacebarDesc => 'Пауза / продовжити';

  @override
  String get insFoodTypes => 'ВИДИ ЇЖІ';

  @override
  String get insNormalFood => 'Звичайна їжа';

  @override
  String get insBonusFood => 'Бонусна їжа';

  @override
  String get insSpecialFood => 'Особлива їжа';

  @override
  String get insRules => 'ПРАВИЛА';

  @override
  String get insRule1 => 'Їж, щоб рости й набирати очки.';

  @override
  String get insRule2 =>
      'Змійка пришвидшується, коли росте й переходить на новий рівень.';

  @override
  String get insRule3 => 'Удар об стіну чи власне тіло завершує забіг.';

  @override
  String get insRule4 => 'Без розворотів: змійка не може повзти просто в себе.';

  @override
  String get insRule5 =>
      'Аварія? Кнопка ОЖИТИ на екрані завершення гри повертає в забіг: переглянь коротку рекламу або заплати монетами, доки не сплив час.';

  @override
  String get insProTips => 'ПОРАДИ ПРОФІ';

  @override
  String get insTip1 => 'Спочатку тримайся країв, а середину лишай вільною.';

  @override
  String get insTip2 => 'Думай на два повороти вперед, а не на один.';

  @override
  String get insTip3 => 'Вибирайся з тісних місць завдяки «Сповільненню».';

  @override
  String get insTip4 => 'Їж без перерв: комбо ×3 потроює кожен шматочок.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Отримано $coins монет і $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Отримано $coins монет!';
  }

  @override
  String get dchWatchTo2x => '2× ЗА РЕКЛАМУ';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Подвоєно! Ще +$coins монет!';
  }

  @override
  String get dchAllCompleteTitle => 'Усі завдання виконано!';

  @override
  String get dchBonusClaimed => 'Бонусну нагороду отримано';

  @override
  String get dchBonusPending =>
      'Бонус чекає — забери нагороду за будь-яке завдання';

  @override
  String get dchCheckBack => 'Зазирни згодом — будуть нові щоденні завдання!';

  @override
  String get dchAbout => 'Про щоденні завдання';

  @override
  String get dchAbout1 => 'Нові завдання щодня опівночі';

  @override
  String get dchAbout2 => 'Виконуй завдання й заробляй монети';

  @override
  String get dchAbout3 => 'Набирай XP, щоб підвищити рівень профілю';

  @override
  String get dchAbout4 => 'Виконай усі 3 й отримай бонусну нагороду!';

  @override
  String get dchAllBonusTitle => 'Бонус за всі завдання';

  @override
  String get dchAllBonusDesc => 'Усі щоденні завдання на сьогодні виконано.';

  @override
  String get wqNoQuests => 'Тижневих квестів ще немає — зазирни в понеділок';

  @override
  String get wqTitle => 'Тижневі квести';

  @override
  String get rvNotFound => 'Повтор не знайдено';

  @override
  String get rvLoadFailed => 'Не вдалося завантажити повтор';

  @override
  String get rvLoadingTitle => 'Завантажуємо повтор...';

  @override
  String get rvLoading => 'Завантажуємо повтор...';

  @override
  String get rvGoBack => 'Назад';

  @override
  String get rvScore => 'Очки';

  @override
  String get rvLevel => 'Рівень';

  @override
  String get rvFrame => 'Кадр';

  @override
  String get rvTime => 'Час';

  @override
  String get rvNoFrameData => 'Немає даних кадру';

  @override
  String get rvSpeedLabel => 'Швидкість: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 З’їдено їжу: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Підсилення: $type';
  }

  @override
  String get unEmpty => 'Нікнейм не може бути порожнім';

  @override
  String get unSetFailed => 'Не вдалося встановити нікнейм';

  @override
  String get unPickTitle => 'Вибери нікнейм';

  @override
  String get unPickBody =>
      'Під ним тебе бачитимуть у таблиці лідерів. Один ми вже підібрали — залиш його або зміни.';

  @override
  String get unLabel => 'Нікнейм';

  @override
  String get unSaving => 'ЗБЕРІГАЄМО...';

  @override
  String get unContinue => 'ПРОДОВЖИТИ';

  @override
  String get unChangeAnytime => 'Його можна будь-коли змінити в налаштуваннях.';

  @override
  String unMinLength(Object min) {
    return 'Мінімальна довжина нікнейму — $min символи';
  }

  @override
  String unMaxLength(Object max) {
    return 'Максимальна довжина нікнейму — $max символів';
  }

  @override
  String get unPattern =>
      'Нікнейм має починатися з літери й містити лише літери, цифри та підкреслення';

  @override
  String get unReserved =>
      'Цей нікнейм зарезервовано, його не можна використати';

  @override
  String get unTaken => 'Цей нікнейм уже зайнято';

  @override
  String get unUpdateFailed => 'Не вдалося змінити нікнейм';

  @override
  String pcVersionLine(Object version) {
    return 'Версія $version · переглянь і прийми, щоб продовжити';
  }

  @override
  String get pcTabPrivacy => 'Політика приватності';

  @override
  String get pcTabTerms => 'Умови використання';

  @override
  String get pcAgree =>
      'Оновлені Політику приватності й Умови використання прочитано, погоджуюся з ними';

  @override
  String get pcContinue => 'Продовжити';

  @override
  String lgAvailableAt(Object url) {
    return 'Цей документ доступний за адресою $url.';
  }

  @override
  String get lgUnavailable =>
      'Цей документ зараз недоступний. Спробуй пізніше.';

  @override
  String get auTitle => 'Створи акаунт, щоб купувати';

  @override
  String get auBody =>
      'Гості можуть грати й зберігати прогрес на пристрої, але не можуть купувати товари чи оформлювати підписку. Прив’яжи акаунт, щоб відкрити покупки, — твої монети, прикраси й рекорди збережуться.';

  @override
  String get auSignInTitle => 'Збережи свій прогрес';

  @override
  String get auSignInBody =>
      'Прив’яжи акаунт, щоб зберегти монети, прикраси й рекорди та грати на будь-якому пристрої. Нічого з наявного не зникне.';

  @override
  String get auApple => 'Увійти через Apple';

  @override
  String get auAppleSub =>
      'Увійди за допомогою Apple ID. Адресу пошти можна приховати.';

  @override
  String get auGoogle => 'Увійти через Google';

  @override
  String get auGoogleSub => 'Найшвидший спосіб. Увійди з акаунтом Google.';

  @override
  String get auLinked => 'Акаунт прив’язано. Тепер можна купувати.';

  @override
  String get auEmail => 'Створити акаунт із поштою';

  @override
  String get auEmailSub =>
      'Будь-яка пошта й твій власний пароль. Відновлення на будь-якому пристрої.';

  @override
  String get auNotNow => 'Не зараз';

  @override
  String get auErrCredentialInUse =>
      'Ці дані вже прив’язано до іншого акаунта. Спробуй увійти з ними.';

  @override
  String get auErrAlreadyLinked => 'Цей акаунт уже прив’язано.';

  @override
  String get auErrRequiresRecentLogin =>
      'Заради безпеки увійди ще раз перед прив’язкою.';

  @override
  String get auErrNetwork => 'Помилка мережі. Перевір з’єднання.';

  @override
  String get auErrGeneric => 'Не вдалося прив’язати. Спробуй ще раз.';

  @override
  String get sroSettingUpTitle => 'Налаштовуємо твій акаунт…';

  @override
  String get sroSettingUpBody =>
      'Готуємо все до першої гри. Це буває лише раз.';

  @override
  String get sroLoadingTitle => 'Завантажуємо твої дані…';

  @override
  String get sroLoadingBody =>
      'Отримуємо з хмари твою статистику, досягнення, монети й усе відкрите.';

  @override
  String get sroRestoringTitle => 'Відновлюємо твій прогрес…';

  @override
  String get sroRestoringBody =>
      'Переносимо все на цей пристрій. Не закривай гру.';

  @override
  String get sroDoneTitle => 'Усе готово!';

  @override
  String get sroDoneBody => 'Твій прогрес відновлено.';

  @override
  String get sroFailedTitle => 'Не вдалося відновити дані';

  @override
  String get sroFailedBody =>
      'Не вдалося зв’язатися з хмарою. Перевір інтернет і спробуй ще раз. Можна продовжити й без відновлення — ми спробуємо знову, коли наступного разу відкриєш гру.';

  @override
  String get sroTryAgain => 'Ще раз';

  @override
  String get sroContinueAnyway => 'Усе одно продовжити';

  @override
  String get ssiOfflinePending =>
      'Немає мережі - зміни синхронізуються після підключення';

  @override
  String get ssiSyncing => 'Синхронізуємо...';

  @override
  String get ssiAllSynced => 'Усі дані синхронізовано';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не синхронізовано $count запису',
      many: 'Не синхронізовано $count записів',
      few: 'Не синхронізовано $count записи',
      one: 'Не синхронізовано $count запис',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Чекають на синхронізацію $count запису',
      many: 'Чекають на синхронізацію $count записів',
      few: 'Чекають на синхронізацію $count записи',
      one: 'Чекає на синхронізацію $count запис',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Немає мережі';

  @override
  String get rvoLoadingAd => 'Готуємо рекламу…';

  @override
  String get tbTimesUp => 'ЧАС ВИЙШОВ!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Грай далі · $seconds с';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'За рекламу: +$seconds с';
  }

  @override
  String get tbEndRun => 'Завершити забіг';

  @override
  String get dbTitle => 'Бонус дня';

  @override
  String get dbClaimToday => 'Забери щоденну нагороду!';

  @override
  String get dbComeBack => 'Повертайся завтра!';

  @override
  String dbDayChip(Object day) {
    return 'Д$day';
  }

  @override
  String get dbTodaysReward => 'Нагорода дня';

  @override
  String get dbAlreadyClaimed => 'Сьогодні вже отримано';

  @override
  String get dbClaim => 'ЗАБРАТИ НАГОРОДУ';

  @override
  String get dbClaim2x => 'ЗАБРАТИ 2× — ЗА РЕКЛАМУ';

  @override
  String get npPrimerTitle => 'Не проґав!';

  @override
  String get npPrimerBody =>
      'Ми надсилаємо лише кілька сповіщень на день — нагадування про щоденне завдання й особливі події.\n\nЖодного спаму, обіцяємо. 🐍';

  @override
  String get npMaybeLater => 'Може, пізніше';

  @override
  String get npAllSet => '🎉 Усе готово!';

  @override
  String get npTurnOn => 'Увімкни';

  @override
  String get npSoftTitle => 'Хочеш знати новини?';

  @override
  String get npSoftBody =>
      'Увімкни сповіщення, і ми нагадаємо про щоденні завдання та серії, а також про головне: роздачі БЕЗКОШТОВНОГО преміуму й особливі події.\n\nЛише кілька на день, без спаму. 🐍';

  @override
  String get npNotNow => 'Не зараз';

  @override
  String get npEnable => 'Увімкнути сповіщення';

  @override
  String get aroUnlocked => 'ДОСЯГНЕННЯ ВІДКРИТО';

  @override
  String get aroTapToContinue => 'Торкнися, щоб іти далі';

  @override
  String get aroSkip => 'ПРОПУСТИТИ';

  @override
  String aroSkipCount(Object count) {
    return 'ПРОПУСТИТИ ($count)';
  }

  @override
  String get luLevelUp => 'НОВИЙ РІВЕНЬ!';

  @override
  String luReached(Object level) {
    return 'Тепер у тебе рівень $level';
  }

  @override
  String get luNice => 'СУПЕР';

  @override
  String get cfTapContinue => 'Торкнися екрана, щоб продовжити';

  @override
  String get cfTapSkip => 'Торкнися екрана, щоб пропустити';

  @override
  String get xgTitle => 'Вийти з гри?';

  @override
  String get xgBody => 'Точно вийти? Прогрес цієї гри буде втрачено.';

  @override
  String get xgExit => 'Вийти';

  @override
  String get rgTitle => 'Почати спочатку?';

  @override
  String get rgBody => 'Точно почати спочатку? Поточний забіг буде втрачено.';

  @override
  String get rgRestart => 'Спочатку';

  @override
  String get ccTitle => 'Як хочеш керувати?';

  @override
  String get ccBody =>
      'Вибери спосіб — його можна будь-коли змінити в «Налаштування → Керування».';

  @override
  String get ccSwipe => 'Керування свайпами';

  @override
  String get ccSwipeSub => 'Проведи по полю будь-де, щоб повернути.';

  @override
  String get ccDpad => 'Керування D-pad';

  @override
  String get ccDpadSub => 'Екранні кнопки напрямків.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins монет у твоєму гаманці!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Реклама — +$coins монет';
  }

  @override
  String get rcNoAd => 'Реклами зараз немає';

  @override
  String get raOptIn => 'За бажанням — дивись і заробляй';

  @override
  String get compassSemantics => 'Індикатор напрямку свайпу';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Бонус дня подвоєно — ще +$coins монет!';
  }

  @override
  String get nsNewNotification => 'У тебе нове сповіщення';

  @override
  String get nsAchievementUnlocked => '🏆 Досягнення відкрито!';

  @override
  String get nsDailyReminderTitle => '🐍 Час грати у Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Виконай щоденне завдання й піднімайся в таблиці лідерів!';

  @override
  String get mpErrMatchmaking => 'Не вдалося знайти матч. Спробуй ще раз.';

  @override
  String get mpErrCreateFailed => 'Не вдалося створити гру';

  @override
  String get mpErrJoinFailed =>
      'Не вдалося приєднатися. Можливо, місць немає або такої гри не існує.';

  @override
  String get mpErrReadyFailed => 'Не вдалося оновити готовність';

  @override
  String get mpErrStartFailed => 'Не вдалося почати гру';

  @override
  String get mpErrStartTimeout => 'Гра не почалася вчасно. Спробуй ще раз.';

  @override
  String get mpErrReconnectFailed => 'Не вдалося повернутися до матчу.';

  @override
  String get mpErrConnectionLost =>
      'Зв’язок втрачено — матч не вдалося відновити.';

  @override
  String get mpErrMatchEndedAway => 'Матч завершився, поки тебе не було.';

  @override
  String get mpErrWaitingReady => 'Чекаємо, поки всі гравці будуть готові';

  @override
  String get mpErrOnlyHost => 'Почати гру може лише господар кімнати';

  @override
  String get mpErrSessionExpired => 'Час сеансу гри минув. Створи нову гру';

  @override
  String get mpErrAlreadyStarted => 'Ця гра вже почалася';

  @override
  String get mpErrNeedTwoPlayers => 'Для матчу потрібно рівно 2 гравці';

  @override
  String get mpErrSignIn => 'Увійди, щоб грати в мультиплеєр';

  @override
  String get mpErrReconnectExpired => 'Час на повернення минув';

  @override
  String get mpErrCheckInternet => 'Зв’язок втрачено. Перевір інтернет';

  @override
  String get mpErrUnableJoin => 'Не вдалося ввійти в кімнату. Спробуй ще раз';

  @override
  String get mpErrGeneric => 'Щось пішло не так. Спробуй ще раз';

  @override
  String stDurSeconds(Object s) {
    return '$s с';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m хв';
  }

  @override
  String stDurHours(Object h) {
    return '$h год';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m хв $s с';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h год $m хв';
  }

  @override
  String wqClaimable(Object count) {
    return 'Забрати: $count';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins монет, +$xp XP пропуску';
  }

  @override
  String get insPoints10 => '10 очок';

  @override
  String get insPoints25 => '25 очок';

  @override
  String get insPoints50 => '50 очок';

  @override
  String get unRules =>
      '• 3-20 символів\n• Перший символ — літера\n• Лише літери, цифри та підкреслення';

  @override
  String get dcTitleScoreEasy => 'Перші очки';

  @override
  String get dcTitleScoreMedium => 'Вправний гравець';

  @override
  String get dcTitleScoreHard => 'Майстер очок';

  @override
  String get dcTitleFoodEasy => 'Голодна змійка';

  @override
  String get dcTitleFoodMedium => 'Час бенкету';

  @override
  String get dcTitleFoodHard => 'Ненаситна';

  @override
  String get dcTitleSurvivalEasy => 'Жива й ціла';

  @override
  String get dcTitleSurvivalMedium => 'Витривалість';

  @override
  String get dcTitleSurvivalHard => 'Безсмертя';

  @override
  String get dcTitleGamesEasy => 'Гра залюбки';

  @override
  String get dcTitleGamesMedium => 'Завзяття';

  @override
  String get dcTitleGamesHard => 'Змійкозалежність';

  @override
  String get dcTitleModeEasy => 'Любов до класики';

  @override
  String get dcTitleModeMedium => 'Майстер дзен';

  @override
  String get dcTitleModeHard => 'Демон швидкості';

  @override
  String dcDescScore(Object target) {
    return 'Набери щонайменше $target очок за одну гру';
  }

  @override
  String dcDescFood(Object target) {
    return 'З’їж сьогодні $target частувань';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Протримайся $target секунд за одну гру';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Зіграй сьогодні $target гри',
      many: 'Зіграй сьогодні $target ігор',
      few: 'Зіграй сьогодні $target гри',
      one: 'Зіграй сьогодні $target гру',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'додано до твоїх монет · грай далі';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Зіграй $target гри: $mode',
      many: 'Зіграй $target ігор: $mode',
      few: 'Зіграй $target гри: $mode',
      one: 'Зіграй $target гру: $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Тижнева розминка';

  @override
  String get wqTitleScoreMedium => 'Гостріші рефлекси';

  @override
  String get wqTitleScoreHard => 'Чемпіон очок';

  @override
  String get wqTitleFoodEasy => 'Тижневий перекус';

  @override
  String get wqTitleFoodMedium => 'Ненажера';

  @override
  String get wqTitleFoodHard => 'Без дна';

  @override
  String get wqTitleGamesEasy => 'П’ять на тиждень';

  @override
  String get wqTitleGamesMedium => 'Звичка вилупилася';

  @override
  String get wqTitleGamesHard => 'Марафонець';

  @override
  String get wqTitleSurvivalEasy => 'Дві хвилини повзання';

  @override
  String get wqTitleSurvivalMedium => 'П’ять хвилин повзання';

  @override
  String get wqTitleSurvivalHard => 'Десять хвилин повзання';

  @override
  String get wqTitleTournament => 'Завсідник турнірів';

  @override
  String get wqTitleDailyEasy => 'Щодня при ділі';

  @override
  String get wqTitleDailyMedium => 'Знавець завдань';

  @override
  String wqDescScore(Object target) {
    return 'Набери $target очок за одну гру';
  }

  @override
  String wqDescFood(Object target) {
    return 'З’їж $target частувань цього тижня';
  }

  @override
  String wqDescGames(Object target) {
    return 'Зіграй $target ігор цього тижня';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Протримайся $target с за одну гру';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Зіграй $target турнірної гри',
      many: 'Зіграй $target турнірних ігор',
      few: 'Зіграй $target турнірні гри',
      one: 'Зіграй $target турнірну гру',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Виконай щоденних завдань за тиждень: $target';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Виклик дня - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Чемпіонат тижня - тиждень $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Гран-прі місяця - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Змагайся за найвищий рахунок у сьогоднішньому 24-годинному виклику! Найкращих чекають монети і слава.';

  @override
  String get tnDescWeekly =>
      'Головна битва тижня! Змагайся з найсильнішими гравцями за величезні нагороди.';

  @override
  String get tnDescMonthly =>
      'Найбільший турнір місяця! Доведи, що ти — справжній майстер «Змійки».';

  @override
  String tnRewardRank(Object rank) {
    return 'Місце $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Монети за місце $rank';
  }

  @override
  String get achTitleScore1500 => 'Імпульс';

  @override
  String get achDescScore1500 => 'Набери 1500 очок за одну гру';

  @override
  String get achTitleScore3000 => 'Шалений темп';

  @override
  String get achDescScore3000 => 'Набери 3000 очок за одну гру';

  @override
  String get achTitleScore7500 => 'Невпинність';

  @override
  String get achDescScore7500 => 'Набери 7500 очок за одну гру';

  @override
  String get achTitleScore15000 => 'Верховний хижак';

  @override
  String get achDescScore15000 => 'Набери 15 000 очок за одну гру';

  @override
  String get achTitleScore35000 => 'Машинний розум';

  @override
  String get achDescScore35000 => 'Набери 35 000 очок за одну гру';

  @override
  String get achTitleScore75000 => 'Понад людські сили';

  @override
  String get achDescScore75000 => 'Набери 75 000 очок за одну гру';

  @override
  String get achTitleScore250000 => 'Чверть мільйона';

  @override
  String get achDescScore250000 => 'Набери 250 000 очок за одну гру';

  @override
  String get achTitleBeyondTime => 'Поза часом';

  @override
  String get achDescBeyondTime => 'Протримайся 45 хвилин за одну гру';

  @override
  String get achTitleHourbound => 'Година пік';

  @override
  String get achDescHourbound => 'Протримайся цілу годину за одну гру';

  @override
  String get achTitleSnakeDevotee => 'Відданість змійці';

  @override
  String get achDescSnakeDevotee => 'Зіграй 2500 ігор';

  @override
  String get achTitleTenThousandClub => 'Клуб десяти тисяч';

  @override
  String get achDescTenThousandClub => 'Зіграй 10 000 ігор';

  @override
  String get achTitleZenVeteran => 'Ветеран дзену';

  @override
  String get achDescZenVeteran => 'Заверши 100 ігор у режимі дзен';

  @override
  String get achTitleSpeedVeteran => 'Ветеран швидкості';

  @override
  String get achDescSpeedVeteran => 'Заверши 100 ігор «Швидкісний виклик»';

  @override
  String get achTitleMultifoodVeteran => 'Ветеран фуршетів';

  @override
  String get achDescMultifoodVeteran => 'Заверши 100 ігор «Багато їжі»';

  @override
  String get achTitleTimeattackVeteran => 'Ветеран гри на час';

  @override
  String get achDescTimeattackVeteran => 'Заверши 100 ігор «Гра на час»';

  @override
  String get achTitleSurvivalVeteran => 'Ветеран виживання';

  @override
  String get achDescSurvivalVeteran => 'Заверши 100 ігор «Виживання»';

  @override
  String get achTitlePumInitiate => 'Новачок шаленства';

  @override
  String get achDescPumInitiate => 'Заверши 10 ігор «Шалені підсилення»';

  @override
  String get achTitlePumVeteran => 'Ветеран шаленства';

  @override
  String get achDescPumVeteran => 'Заверши 100 ігор «Шалені підсилення»';

  @override
  String get achTitlePerfectInitiate => 'Пурист';

  @override
  String get achDescPerfectInitiate => 'Заверши 10 забігів «Ідеальна гра»';

  @override
  String get achTitlePerfectVeteran => 'Дисципліна';

  @override
  String get achDescPerfectVeteran => 'Заверши 100 забігів «Ідеальна гра»';

  @override
  String get achTitleZen10000 => 'Дзен через край';

  @override
  String get achDescZen10000 => '10 000 очок у режимі дзен';

  @override
  String get achTitleSpeed5000 => 'Вихор';

  @override
  String get achDescSpeed5000 => '5000 очок у «Швидкісному виклику»';

  @override
  String get achTitleMultifood10000 => 'Вічний фуршет';

  @override
  String get achDescMultifood10000 => '10 000 очок у режимі «Багато їжі»';

  @override
  String get achTitleTimeattack5000 => 'Перегони з часом';

  @override
  String get achDescTimeattack5000 => 'Набери 5000 очок у «Грі на час»';

  @override
  String get achTitlePum2000 => 'Повний заряд';

  @override
  String get achDescPum2000 => '2000 очок у «Шалених підсиленнях»';

  @override
  String get achTitlePerfect1000 => 'Бездоганний забіг';

  @override
  String get achDescPerfect1000 => 'Набери 1000 очок в «Ідеальній грі»';

  @override
  String get achTitleComboSingularity => 'Сингулярність комбо';

  @override
  String get achDescComboSingularity => 'Збери комбо 200x за одну гру';

  @override
  String get achTitleWorldSerpent => 'Світовий змій';

  @override
  String get achDescWorldSerpent => 'Вирости змійку до довжини 750';

  @override
  String get achTitleLightspeed => 'Швидкість світла';

  @override
  String get achDescLightspeed => 'Дійди до рівня 30 за одну гру';

  @override
  String get achTitlePowerOverwhelming => 'Сила без меж';

  @override
  String get achDescPowerOverwhelming => 'Збери 5000 підсилень за весь час';

  @override
  String get achTitleGreedIsGood => 'Жадібність — це добре';

  @override
  String get achDescGreedIsGood => 'Збери 25 підсилень «Множник очок»';

  @override
  String get achTitleTimeBender => 'Приборкувач часу';

  @override
  String get achDescTimeBender => 'Збери 25 підсилень «Сповільнення»';

  @override
  String get achTitleGastronome => 'Епікуреєць';

  @override
  String get achDescGastronome => 'З’їж 100 000 частувань за весь час';

  @override
  String get achTitleLivingLegend => 'Жива легенда';

  @override
  String get achDescLivingLegend => 'Назбирай 50 000 000 очок за весь час';

  @override
  String get achTitlePerpetualMotion => 'Вічний двигун';

  @override
  String get achDescPerpetualMotion => 'Серія з 50 ігор (від 30 с кожна)';

  @override
  String get achTitleImmaculate => 'Без жодної плями';

  @override
  String get achDescImmaculate => 'Заверши 100 ідеальних ігор';

  @override
  String get achTitleFortnightFaithful => 'Два тижні вірності';

  @override
  String get achDescFortnightFaithful => 'Грай 14 днів поспіль';

  @override
  String get achTitleSteadySnake => 'Стабільна змійка';

  @override
  String get achDescSteadySnake => 'Протримайся від 30 секунд у 100 іграх';

  @override
  String get achTitleMarathonMonth => 'Дух марафону';

  @override
  String get achDescMarathonMonth => 'Протримайся від 30 секунд у 1000 ігор';

  @override
  String get achTitleLunchtimeLegend => 'Легенда обіду';

  @override
  String get achDescLunchtimeLegend => 'Заверши гру між полуднем і 14:00';

  @override
  String get achTitleVersusFirstWin => 'Суперник у шоці';

  @override
  String get achDescVersusFirstWin => 'Виграй свою першу дуель';

  @override
  String get achTitleVersusWins10 => 'Завсідник дуелей';

  @override
  String get achDescVersusWins10 => 'Виграй 10 дуелей';

  @override
  String get achTitleVersusWins50 => 'Чемпіон арени';

  @override
  String get achDescVersusWins50 => 'Виграй 50 дуелей';

  @override
  String get achTitleVersusHouse5 => 'У гостях';

  @override
  String get achDescVersusHouse5 => 'Здолай домашню змійку 5 разів';

  @override
  String get achTitleVersusBeatExpert => 'Правила дому';

  @override
  String get achDescVersusBeatExpert => 'Здолай домашню змійку на повній силі';

  @override
  String get achTitleVersusHumanWin => 'Гідний суперник';

  @override
  String get achDescVersusHumanWin => 'Здолай у дуелі справжнього гравця';

  @override
  String get achTitleVersusBlowout => 'Розгром';

  @override
  String get achDescVersusBlowout => 'Виграй дуель з відривом від 50 очок';

  @override
  String get achTitleCloseCall => 'На волосині';

  @override
  String get achDescCloseCall => 'Відверни від аварії в останню мить';

  @override
  String get achTitleCloseCall25 => 'Котячі рефлекси';

  @override
  String get achDescCloseCall25 => 'Уникни 25 аварій в останню мить';

  @override
  String get achTitleCloseCall100 => 'Дев’ять життів';

  @override
  String get achDescCloseCall100 => 'Уникни 100 аварій в останню мить';

  @override
  String get achTitleDoubleEscape => 'Двічі врятовано';

  @override
  String get achDescDoubleEscape =>
      'Уникни 2 аварій в останню мить за одну гру';

  @override
  String get achTitleThemeCollector3 => 'Дизайнер інтер’єру';

  @override
  String get achDescThemeCollector3 => 'Май 3 преміум-теми';

  @override
  String get achTitleThemeCollector6 => 'Власник галереї';

  @override
  String get achDescThemeCollector6 => 'Май 6 преміум-тем';

  @override
  String get achTitleDressedUp => 'При параді';

  @override
  String get achDescDressedUp => 'Заверши гру зі скіном і слідом';

  @override
  String get achTitleSeasonalStyle => 'Сезонний стиль';

  @override
  String get achDescSeasonalStyle => 'Заверши гру в тимчасовій темі';

  @override
  String get achTitleSeasonTier10 => 'Сходження сезону';

  @override
  String get achDescSeasonTier10 => 'Досягни ступеня 10 у сезоні';

  @override
  String get achTitleSeasonTier30 => 'Вершина сезону';

  @override
  String get achDescSeasonTier30 => 'Досягни ступеня 30 у сезоні';

  @override
  String get achTitleQuestSweep => 'Чиста робота';

  @override
  String get achDescQuestSweep => 'Виконай усі тижневі квести за один тиждень';

  @override
  String get achTitleChristmasRun => 'Сніжний день';

  @override
  String get achDescChristmasRun => 'Заверши гру на Різдво';

  @override
  String get achTitleNewYearRun => 'Новий початок';

  @override
  String get achDescNewYearRun => 'Заверши гру в день Нового року';

  @override
  String get legalNoticePrefix => 'Граючи, ти приймаєш такі документи: ';

  @override
  String get legalNoticeAnd => ' та ';

  @override
  String get dayOneReminderTitle => 'Твоя змійка сумує 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Твій рекорд — $score. Зможеш побити?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Один швидкий забіг? Перший рекорд уже чекає.';

  @override
  String get rvAteFoodUnknown => '🍎 З’їдено їжу';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Зібрано підсилення';

  @override
  String get boardTall => 'Високе';

  @override
  String get boardTallDesc =>
      'На весь екран телефона — більше простору для забігу';

  @override
  String get boardTallPlus => 'Високе плюс';

  @override
  String get boardTallPlusDesc => 'Більша арена у формі телефона';

  @override
  String get mpErrReadyTimeout =>
      'Матч не почався — не всі були готові. Торкнися «Знайти матч», щоб спробувати ще раз.';

  @override
  String get mpErrHostDidNotStart =>
      'Господар так і не почав матч. Торкнися «Знайти матч», щоб спробувати ще раз.';

  @override
  String get mpErrNoResult =>
      'Матч завершився, але результат не дійшов до цього пристрою.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Готовність · $seconds с';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Чекаємо, поки суперник буде готовий…';

  @override
  String get gameDirectionalPad => 'Кнопки напрямків';

  @override
  String get gamePauseGame => 'Пауза';

  @override
  String get gameResumeGame => 'Продовжити гру';

  @override
  String get gameLeaveMatch => 'Вийти з матчу';

  @override
  String get gameSteerUp => 'Повернути вгору';

  @override
  String get gameSteerDown => 'Повернути вниз';

  @override
  String get gameSteerLeft => 'Повернути ліворуч';

  @override
  String get gameSteerRight => 'Повернути праворуч';

  @override
  String get mpTurnBlocked => 'Туди не можна';

  @override
  String get insHudPause => 'Кнопка паузи';

  @override
  String get insHudPauseDesc =>
      'Пауза або продовження — угорі праворуч на екрані гри';

  @override
  String get insDpad => 'Екранний D-pad';

  @override
  String get insDpadDesc => 'Чотири кнопки-стрілки, по одній на напрямок';

  @override
  String get insControlsNote =>
      'Вибери керування та його розмір у «Налаштування → Керування» або в меню паузи під час забігу.';

  @override
  String get insVersus => 'Дуель';

  @override
  String get insVersusOnline => 'Онлайн 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Класичні правила, дві змійки, одне поле, у реальному часі';

  @override
  String get insVersusQuick => 'Швидкий матч';

  @override
  String get insVersusQuickDesc => 'Автоматично знаходить суперника';

  @override
  String get insVersusRoom => 'Приватна кімната';

  @override
  String get insVersusRoomDesc =>
      'Створи кімнату й поділися кодом або приєднайся до друга';

  @override
  String get homeVersusCta => 'ДУЕЛЬ';

  @override
  String get homeVersusSubtitle =>
      '1v1, класика · Швидкий матч або запроси друга';

  @override
  String get hwVersusTitle => 'Грай проти когось';

  @override
  String get hwVersusMsg =>
      'Дуель — це онлайн-гра 1v1 за класичними правилами. «Швидкий матч» знайде суперника, або створи приватну кімнату й запроси друга.';

  @override
  String get hwHelpTitle => 'Щось іще?';

  @override
  String get hwHelpMsg =>
      'Налаштування, трофеї, повтори, турніри, друзі та правила — усе за цією шестернею.';

  @override
  String get insOnPhone => 'На цьому пристрої';

  @override
  String get insOnKeyboard => 'На клавіатурі';

  @override
  String get insSwipe => 'Свайп';

  @override
  String get insSwipeDesc =>
      'Проведи по екрану будь-де: вгору, вниз, ліворуч або праворуч';

  @override
  String get insFoodNote =>
      'Їжа з’являється випадково. Що вона рідкісніша, то цінніша.';

  @override
  String get insGoldenApple => 'Золоте яблуко';

  @override
  String get insGoldenAppleDesc => '100 очок · зникає за лічені секунди';

  @override
  String get insDietBerry => 'Легка ягода';

  @override
  String get insDietBerryDesc => '5 очок · скорочує змійку на 3';

  @override
  String get rvAteGoldenApple => '✨ Золоте яблуко!';

  @override
  String get rvAteDietBerry => '🫐 Легка ягода: коротше на 3';

  @override
  String get insCombos => 'КОМБО';

  @override
  String get insCombosBody =>
      'Їж без зупину, щоб набирати комбо: 5 укусів поспіль дають ×1.5, 10 — ×2, 20 — ×3. Шість секунд без їжі, і комбо зникає (але не в режимі дзен).';

  @override
  String get insPowerUps => 'ПІДСИЛЕННЯ';

  @override
  String get insPowerUpsBody =>
      'Час від часу з’являються на полі. Проповзи по підсиленню — і воно одразу діє.';

  @override
  String get insModes => 'РЕЖИМИ ГРИ';

  @override
  String get insModesNote =>
      'Усі безкоштовні. Змінюй режим кнопками ◀ ▶ на головному екрані.';

  @override
  String get settingsSectionYourGame => 'ТВОЯ ГРА';

  @override
  String get settingsStatisticsSubtitle => 'Усі твої забіги в цифрах';

  @override
  String get settingsReplaysSubtitle => 'Переглянь збережені забіги';

  @override
  String get updateAvailableTitle => 'Є оновлення';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version уже в App Store. Онови гру, щоб отримати нові функції та виправлення.';
  }

  @override
  String get updateRequiredTitle => 'Потрібне оновлення';

  @override
  String get updateRequiredBody =>
      'Ця версія Snake Classic більше не підтримується. Онови гру в App Store, щоб грати далі.';

  @override
  String get updateActionUpdate => 'Оновити';

  @override
  String get updateActionLater => 'Пізніше';

  @override
  String get updateOpenStoreFailed => 'Не вдалося відкрити App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Ця версія Snake Classic більше не підтримується. Онови гру в Google Play, щоб грати далі.';

  @override
  String get updateOpenPlayFailed => 'Не вдалося відкрити Google Play';

  @override
  String get lbHomeHint => 'ВЕДИ ЗМІЙКУ В БЛОК. АБО ТОРКНИСЯ. МИ НЕ ОСУДИМО.';

  @override
  String get lbDailyAllFed => 'УСІ СИТІ. ПРИХОДЬ ЗАВТРА.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'РЕЖИМ $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'ТВІЙ РЕКОРД';

  @override
  String get lbPlay => 'ГРАТИ';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'ДУЕЛЬ';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · рейтинг $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'ЗАВДАННЯ $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'оновлення через $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'СЕЗОН';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ще $days дня',
      many: 'ще $days днів',
      few: 'ще $days дні',
      one: 'ще $days день',
    );
    return 'Ступінь $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'ЛІДЕРИ';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · повзеш угору';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Рекорд: $score';
  }

  @override
  String get lbHomeStore => 'МАГАЗИН';

  @override
  String get lbHomeStoreSub => 'Скіни, теми, сліди';

  @override
  String get lbHomeProfile => 'ПРОФІЛЬ';

  @override
  String get lbHomeMenu => 'МЕНЮ';

  @override
  String get lbTipLabel => 'ПОРАДА';

  @override
  String get lbTip1 => 'Стіна не рухається. А ти — так.';

  @override
  String get lbTip2 => 'Комбо згасає за 6 секунд. Жуй далі.';

  @override
  String get lbTip3 => 'У режимі дзен стін немає. Але є ти.';

  @override
  String get lbTip4 => '«Легко» не йде до таблиці лідерів. І нічого.';

  @override
  String get lbTip5 =>
      'Бонусна їжа дає 25 очок, особлива — 50. Жадібність — безкоштовна.';

  @override
  String get lbTip6 => 'Повертай заздалегідь. Змійка не любить різкості.';

  @override
  String get lbTip7 =>
      'Ідеальна гра: не ставай на ту саму клітинку двічі. Хай щастить.';

  @override
  String get lbTip8 => 'З Pro оживають безкоштовно. Просто кажемо.';

  @override
  String lbSplashStatus(String pct) {
    return 'РОЗІГРІВАЄМО ЯБЛУКА… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · ЖОДНА ЗМІЙКА НЕ ПОСТРАЖДАЛА';
  }

  @override
  String get lbSetupTitle => 'ПІДГОТОВКА';

  @override
  String get lbSetupSubtitle =>
      'Обирай, що до смаку. Усі режими безкоштовні. Назавжди.';

  @override
  String get lbSetupMode => 'РЕЖИМ';

  @override
  String lbSetupModesAside(String count) {
    return 'РЕЖИМІВ: $count · ДОПЛАТ: 0';
  }

  @override
  String get lbSetupBoard => 'ПОЛЕ';

  @override
  String get lbSetupDifficulty => 'СКЛАДНІСТЬ';

  @override
  String get lbSetupLoadout => 'СПОРЯДЖЕННЯ';

  @override
  String get lbSetupGet => 'КУПИТИ';

  @override
  String get lbBoardTall => 'ВИСОКЕ';

  @override
  String get lbModeLineClassic => 'Стіни кусаються.';

  @override
  String get lbModeLineZen => 'Без стін. Самий спокій.';

  @override
  String get lbModeLineSpeed => 'Швидко. Потім ще швидше.';

  @override
  String get lbModeLineMultiFood => 'Фуршет відкрито.';

  @override
  String get lbModeLineSurvival => '3 життя. Бережи їх.';

  @override
  String get lbModeLineTimeAttack => '3 хвилини. З’їж усе.';

  @override
  String get lbModeLinePowerUp => 'Підсилення. Ціла купа.';

  @override
  String get lbModeLinePerfect => 'Не ступай двічі.';

  @override
  String get lbDiffEasyLine => 'тренування · без рейтингу';

  @override
  String get lbDiffNormalLine => 'класичний темп';

  @override
  String get lbDiffHardLine => 'для хвальків';

  @override
  String lbComboWarm(String mult) {
    return '×$mult ТЕПЛО';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult ГАРЯЧЕ · ЇЖ ДАЛІ';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult У ВОГНІ';
  }

  @override
  String get lbComboDecay => 'З’ЇЖ ЩОСЬ. НЕГАЙНО.';

  @override
  String get lbComboBroken => 'комбо зникло. буває.';

  @override
  String lbLevelUp(String level) {
    return 'РІВ. $level · ТЕПЕР ШВИДШЕ';
  }

  @override
  String lbLevelShort(String level) {
    return 'РІВ. $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'НЕВРАЗЛИВІСТЬ · $secs с';
  }

  @override
  String get lbPowerInvincibleLine => 'стіни — це радше порада';

  @override
  String lbPowerSpeed(String secs) {
    return 'ШВИДКІСТЬ · $secs с';
  }

  @override
  String get lbPowerSpeedLine => 'тримайся';

  @override
  String lbPowerSlow(String secs) {
    return 'СПОВІЛЬНЕННЯ · $secs с';
  }

  @override
  String get lbPowerSlowLine => 'смакуй мить';

  @override
  String lbPowerScore(String secs) {
    return '2× ОЧКИ · $secs с';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'МАГНІТ · $secs с';
  }

  @override
  String get lbRewindReady => 'ПЕРЕМОТКА ГОТОВА';

  @override
  String perkLevelReached(int level) {
    return 'Рівень $level досягнуто';
  }

  @override
  String get perkPickTitle => 'ВИБЕРИ ОДНЕ';

  @override
  String get perkShield => 'Друге дихання';

  @override
  String get perkShieldDesc =>
      'Наступна аварія просто поверне тебе на 2 секунди назад';

  @override
  String get perkSlow => 'Пригальмуй';

  @override
  String get perkSlowDesc => 'Сповільнення на 20 секунд';

  @override
  String get perkDouble => 'Подвійні очки';

  @override
  String get perkDoubleDesc => '2× очки на 20 секунд';

  @override
  String get perkMagnetDesc =>
      '20 секунд притягує найближчу їжу просто до рота';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name ЗНИКАЄ · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 СЕКУНД. ПАНІКУЙ ВІДПОВІДАЛЬНО.';

  @override
  String lbLifeLost(String left) {
    return '−1 ЖИТТЯ · ЛИШИЛОСЯ: $left';
  }

  @override
  String lbHudLen(String len) {
    return 'ДОВЖ. $len';
  }

  @override
  String get lbScoreLabel => 'ОЧКИ';

  @override
  String get lbTurnLeft => 'ЛІВОРУЧ';

  @override
  String get lbTurnRight => 'ПРАВОРУЧ';

  @override
  String get lbSwipeToSteer => 'КЕРУЙ СВАЙПАМИ';

  @override
  String get lbPauseTitle => 'ПАУЗА';

  @override
  String get lbPauseLine => 'Яблуко зачекає. Мабуть.';

  @override
  String get lbResume => 'ПРОДОВЖИТИ';

  @override
  String get lbResumeSub => '3 · 2 · 1 — І ВПЕРЕД';

  @override
  String get lbRestart => 'СПОЧАТКУ';

  @override
  String get lbRestartSub => 'той самий режим';

  @override
  String get lbPauseSettings => 'НАЛАШТУВАННЯ';

  @override
  String get lbPauseSettingsSub => 'керування · звук';

  @override
  String get lbQuit => 'ВИЙТИ В МЕНЮ';

  @override
  String get lbQuitSub => 'забіг завершиться';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'ПОКИ ЩО · $score ОЧОК · ДОВЖ. $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'БАЦ!';

  @override
  String lbCrashWall1(String len) {
    return 'Поцілунок зі стіною на довжині $len.';
  }

  @override
  String get lbCrashWall2 => 'Стіна стояла тут перша.';

  @override
  String get lbCrashWall3 => 'Стіни: без поразок від початку часів.';

  @override
  String get lbCrashWallScore => 'СТІНА: 1 · ТИ: 0';

  @override
  String get lbCrashSelfTitle => 'ОЙ!';

  @override
  String get lbCrashSelf1 => 'Кусати себе? Навіщо?';

  @override
  String get lbCrashSelf2 => 'Хвіст: виявляється, смачний.';

  @override
  String get lbCrashSelf3 => 'Виявлено самоперекус.';

  @override
  String get lbCrashTimeTitle => 'ЧАС!';

  @override
  String get lbCrashTime1 => 'Час вийшов. Яблука втекли.';

  @override
  String lbCrashTime2(String food) {
    return 'Три хвилини, яблук: $food. Повага.';
  }

  @override
  String get lbCrashStepTitle => 'ХИБНИЙ КРОК';

  @override
  String get lbCrashStep1 =>
      'Крок на власний шлях. Ідеальна гра такого не пробачає.';

  @override
  String get lbCrashQuitTitle => 'ВТЕЧА.';

  @override
  String get lbCrashQuit1 => 'Ти завершуєш забіг. Ми нічого не бачили.';

  @override
  String get lbCrashGeneric => 'Гру закінчено.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'ДРУГИЙ ШАНС?';

  @override
  String lbSeconds(String secs) {
    return '$secsс';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Збережи довжину $len і всі $score очок.';
  }

  @override
  String get lbReviveWatch => 'РЕКЛАМА · БЕЗКОШТОВНО';

  @override
  String lbRevivePay(String cost) {
    return 'ЗАПЛАТИТИ $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'у тебе $coins';
  }

  @override
  String get lbReviveDecline => 'НІ, ПОКАЖИ РЕЗУЛЬТАТ';

  @override
  String get lbRevivePro => 'ОЖИТИ · БЕЗКОШТОВНО З PRO';

  @override
  String get lbReviveProHint => 'З Pro оживають безкоштовно. Просто кажемо.';

  @override
  String get lbGoBest => 'РЕКОРД';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'ще трішки. (та ні.)';

  @override
  String get lbGoNewBest => 'НОВИЙ РЕКОРД!';

  @override
  String get lbGoNewBestLine => 'Бери це в рамочку.';

  @override
  String lbGoRun(String run) {
    return 'ЗАБІГ $run';
  }

  @override
  String get lbGoChartTitle => 'ТВІЙ ЗАБІГ, РОЗМОТАНИЙ';

  @override
  String lbGoChartStats(String food, String combo) {
    return 'ЇЖА: $food · ПІК ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 СТОВПЧИК = 1 ЧАСТУВАННЯ · ВИЩЕ = СМАЧНІШЕ';

  @override
  String get lbGoNoBites =>
      'Цього разу без їжі. Графік починається з першого укусу.';

  @override
  String get lbAgain => 'ЩЕ РАЗ';

  @override
  String get lbGoContinue => 'ПРОДОВЖИТИ';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ або реклама · довжина $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'безкоштовно з Pro · довжина $len';
  }

  @override
  String get lbGoRevive => 'ОЖИТИ';

  @override
  String get lbGoReviveWatchAd => 'ЗА РЕКЛАМУ';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'або $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'ЗАДАРМА · PRO';

  @override
  String get lbGoReviveTimedOut => 'ЧАС ВИЙШОВ';

  @override
  String lbGoEarned(String coins) {
    return 'ЗДОБУТО +$coins¢';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'завдань готово: $ready · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'забирати поки нічого · грай далі';

  @override
  String get lbClaim => 'ЗАБРАТИ';

  @override
  String get lbGoDoubleCoins => '2× МОНЕТИ · РЕКЛАМА';

  @override
  String get lbGoWatchReplay => 'ДИВИТИСЯ ПОВТОР';

  @override
  String get lbHome => 'ГОЛОВНА';

  @override
  String get lbDailyTitle => 'ЗАВДАННЯ ДНЯ';

  @override
  String get lbDailySubtitle => 'Три перекуси на день. Так лікар прописав.';

  @override
  String lbDailyProgress(String done, String total) {
    return 'ВИКОНАНО $done З $total';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'серія: $days дня',
      many: 'серія: $days днів',
      few: 'серія: $days дні',
      one: 'серія: $days день',
    );
    return '$_temp0 · оновлення через $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'оновлення через $time';
  }

  @override
  String get lbClaimAll => 'ЗАБРАТИ ВСЕ';

  @override
  String get lbClaimAllDouble => 'ЗАБРАТИ ВСЕ ×2';

  @override
  String get lbClaimAllDoubleLine => 'одна коротка реклама, удвічі більше';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'ТИЖНЕВІ КВЕСТИ · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'велика здобич — у неділю';

  @override
  String get lbWeeklyTitle => 'ТИЖНЕВІ КВЕСТИ';

  @override
  String get lbWeeklySubtitle => 'Більші перекуси. На все — сім днів.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'ГРАТИ: $mode';
  }

  @override
  String get lbTrophiesTitle => 'ТРОФЕЇ';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked з $total. Решта $locked тебе осуджують.';
  }

  @override
  String get lbFilterAll => 'УСІ';

  @override
  String lbFilterUnlocked(String count) {
    return 'ВІДКРИТІ $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'ЗАКРИТІ $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return 'ГОТОВО $pct% · ОТРИМАНО $claimed · ЧЕКАЮТЬ $waiting';
  }

  @override
  String get lbClaimed => 'ОТРИМАНО';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'СЕЗОН';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ще $days дня',
      many: 'ще $days днів',
      few: 'ще $days дні',
      one: 'ще $days день',
    );
    return '$season · $_temp0. Не гай часу.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · сезон завершено. Скоро новий.';
  }

  @override
  String get lbTier => 'СТУПІНЬ';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'ШЛЯХ PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP ДО СТУПЕНЯ $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'ДАЛІ · СТУПІНЬ $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ще $n ступеня. Їж швидше.',
      many: 'Ще $n ступенів. Їж швидше.',
      few: 'Ще $n ступені. Їж швидше.',
      one: 'Ще $n ступінь. Їж швидше.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n СТУПЕНЯ',
      many: '$n СТУПЕНІВ',
      few: '$n СТУПЕНІ',
      one: '$n СТУПІНЬ',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · ЗА РЕКЛАМУ';
  }

  @override
  String get lbYouAreHere => 'ТИ ТУТ';

  @override
  String get lbFree => 'ЗАДАРМА';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'ЛІДЕРИ';

  @override
  String get lbRanksSubtitle => 'За найкращим забігом. Жодного тиску.';

  @override
  String get lbTabGlobal => 'СВІТ';

  @override
  String get lbTabWeekly => 'ТИЖДЕНЬ';

  @override
  String get lbTabFriends => 'ДРУЗІ';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · ТИ · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'ТИ · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$leader попереду на $gap. Їж завзятіше.';
  }

  @override
  String get lbRanksLeader => 'Ти #1. Усі женуться за тобою.';

  @override
  String get lbRanksEasyOnly =>
      'Забіги на «Легко» не йдуть у рейтинг. «Середньо» вже чекає.';

  @override
  String get lbRanksOffline => 'Рейтингу потрібен інтернет. Змійці — ні.';

  @override
  String get lbRanksEmpty => 'Тут ще нікого. Перше місце вільне.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n забігу',
      many: '$n забігів',
      few: '$n забіги',
      one: '$n забіг',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'ПРОФІЛЬ';

  @override
  String get lbProfileSubtitle => 'Твоя змійка в цифрах.';

  @override
  String get lbFunFact => 'ЦІКАВИЙ ФАКТ';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies пирога',
      many: '$pies пирогів',
      few: '$pies пироги',
      one: '$pies пиріг',
    );
    return 'З’їдено яблук: $apples. Це приблизно $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилина',
    );
    return '$_temp0 повзання. Попий води.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: 'Зібрано $powerups підсилення',
      many: 'Зібрано $powerups підсилень',
      few: 'Зібрано $powerups підсилення',
      one: 'Зібрано $powerups підсилення',
    );
    return '$_temp0. Апетит що треба.';
  }

  @override
  String get lbSynced => 'ПРОГРЕС СИНХРОНІЗОВАНО';

  @override
  String get lbSyncedLine => 'Немає мережі? Грай. Синхронізуємо потім.';

  @override
  String get lbSyncPending => 'ЧЕКАЄ НА СИНХРОНІЗАЦІЮ';

  @override
  String get lbGuest => 'ГРА В РЕЖИМІ ГОСТЯ';

  @override
  String get lbGuestLine => 'Прив’яжи акаунт, щоб зберегти змійку назавжди.';

  @override
  String lbSignedInWith(String provider) {
    return 'АКАУНТ · $provider';
  }

  @override
  String get lbStatBest => 'РЕКОРД';

  @override
  String get lbStatGames => 'ІГРИ';

  @override
  String get lbStatPlayTime => 'ЧАС У ГРІ';

  @override
  String get lbStatAverage => 'СЕРЕДНЄ';

  @override
  String get lbStatFood => 'З’ЇДЕНО ЇЖІ';

  @override
  String get lbStatPowerups => 'ПІДСИЛЕННЯ';

  @override
  String get lbStats => 'СТАТИСТИКА';

  @override
  String get lbReplays => 'ПОВТОРИ';

  @override
  String get lbFriends => 'ДРУЗІ';

  @override
  String get lbTrophies => 'ТРОФЕЇ';

  @override
  String lbFriendsOn(String count) {
    return 'ОНЛАЙН: $count';
  }

  @override
  String get lbStoreTitle => 'МАГАЗИН';

  @override
  String get lbStoreSubPro => 'Без реклами. Увесь стиль. Вирішуй.';

  @override
  String get lbStoreSubCoins => 'Монети для нетерплячих.';

  @override
  String get lbStoreSubThemes => 'Нове поле, старі звички.';

  @override
  String get lbStoreSubSkins => 'Та сама змійка. Більше стилю.';

  @override
  String get lbStoreSubTrails => 'Залиш слід.';

  @override
  String get lbStoreSubPowerups => 'Дрібні хитрощі. Цілком законні.';

  @override
  String get lbSnakeCoins => 'МОНЕТИ ЗМІЙКИ';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ ЗАДАРМА';
  }

  @override
  String get lbFreeCoinsLine => 'за коротку рекламу';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Без реклами. Зовсім. Ніколи.';

  @override
  String get lbProPerkRevive => 'Безкоштовне оживання в кожному забігу';

  @override
  String lbProPerkThemes(String count) {
    return 'Грай у всіх мальованих світах: $count';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Обирай будь-що: скінів — $skins, слідів — $trails';
  }

  @override
  String get lbProPerkCoins => 'Збирай на товари за монети вдвічі швидше';

  @override
  String get lbMonthly => 'НА МІСЯЦЬ';

  @override
  String get lbYearly => 'НА РІК';

  @override
  String get lbPerMonth => 'за місяць';

  @override
  String get lbGoPro => 'ОФОРМИТИ PRO';

  @override
  String get lbProActive => 'PRO ДІЄ';

  @override
  String get lbProActiveLine => 'Дякуємо, що підтримуєш змійку.';

  @override
  String get lbStoreFooter =>
      'Ціни надає твій магазин застосунків. Скасувати можна будь-коли.';

  @override
  String get lbRestorePurchases => 'ВІДНОВИТИ ПОКУПКИ';

  @override
  String get lbRestoreAccountHint =>
      'Маєш кілька акаунтів? Покупки лишаються на тому, з якого їх зроблено. Увійди в нього, щоб їх відновити.';

  @override
  String get settingsRestoreSubtitle => 'Увійди в акаунт, з якого купуєш';

  @override
  String get purchaseOtherAccountTitle => 'Куплено з іншого акаунта';

  @override
  String get purchaseOtherAccountBody =>
      'Цю покупку зроблено з іншого акаунта Snake Classic, і вона лишається на ньому. Якщо в тебе кілька акаунтів, увійди в той, з якого її оплачено.';

  @override
  String lbBuyPrice(String price) {
    return 'КУПИТИ · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'КУПИТИ · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'або задарма з Pro';

  @override
  String get lbEquipped => 'ОБРАНО';

  @override
  String get lbEquip => 'ОБРАТИ';

  @override
  String get lbSkinTagGolden => 'Багата. Відома. Трохи пихата.';

  @override
  String get lbSkinTagFire => 'Гаряча на дотик.';

  @override
  String get lbSkinTagIce => 'Холоднокровна завжди.';

  @override
  String get lbSkinTagElectric => 'Приголомшливо швидка.';

  @override
  String get lbSkinTagRainbow => 'Усі кольори. Одразу.';

  @override
  String get lbSkinTagNeon => 'Видно з космосу.';

  @override
  String get lbSkinTagShadow => 'Щойно була тут.';

  @override
  String get lbSkinTagGalaxy => 'У ній цілі світи.';

  @override
  String get lbSkinTagCrystal => 'Обережно, крихка.';

  @override
  String get lbSkinTagCosmic => 'Енергія Всесвіту.';

  @override
  String get lbSkinTagDragon => 'Юридично не дракон.';

  @override
  String get lbSettingsTitle => 'НАЛАШТУВАННЯ';

  @override
  String get lbSettingsSubtitle => 'Крути, доки не буде ідеально.';

  @override
  String get lbControls => 'КЕРУВАННЯ';

  @override
  String get lbCtrlSwipe => 'СВАЙП';

  @override
  String get lbCtrlSwipeSub => 'будь-де';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 стрілки';

  @override
  String get lbCtrlTurn => 'ПОВОРОТ';

  @override
  String get lbCtrlTurnSub => 'ліворуч · праворуч';

  @override
  String get lbCtrlStick => 'ДЖОЙСТИК';

  @override
  String get lbCtrlStickSub => 'плаваючий';

  @override
  String get lbCtrlTagSwipe => 'Класика';

  @override
  String get lbCtrlTagDpad => 'Точність';

  @override
  String get lbCtrlTagTurn => 'Спокій';

  @override
  String get lbCtrlTagStick => 'Вибір автора';

  @override
  String get gameJoystickHintDetail => 'Веди вгору, вниз, ліворуч або праворуч';

  @override
  String get lbGameplay => 'ГРА';

  @override
  String get lbMode => 'РЕЖИМ';

  @override
  String get lbBoard => 'ПОЛЕ';

  @override
  String get lbDifficulty => 'СКЛАДНІСТЬ';

  @override
  String get lbCrashReplay => 'ПОВТОР АВАРІЇ';

  @override
  String get lbCrashReplaySub => 'як довго ми це смакуватимемо';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate ГЦ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'ВИСОКА ЧАСТОТА ОНОВЛЕННЯ';

  @override
  String get settingsHighRefreshUnavailable => 'недоступно на цьому екрані';

  @override
  String get lbTheme => 'ТЕМА';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · БАЗОВИХ: $free · ПРЕМІУМ: $premium';
  }

  @override
  String get lbSoundFeel => 'ЗВУК І ВІДЧУТТЯ';

  @override
  String get lbSoundFx => 'ЗВУКОВІ ЕФЕКТИ';

  @override
  String get lbSoundFxSub => 'хрумкі, як і годиться';

  @override
  String get lbMusic => 'МУЗИКА';

  @override
  String get lbHaptics => 'ВІБРАЦІЯ';

  @override
  String get lbHapticsSub => 'легкий дриж на кожен укус';

  @override
  String get lb120Hz => '120 ГЦ';

  @override
  String get lb120HzSub => 'як по маслу (якщо телефон потягне)';

  @override
  String get lbReplayTutorial => 'ПОВТОРИТИ НАВЧАННЯ';

  @override
  String get lbPrivacy => 'ПРИВАТНІСТЬ';

  @override
  String get lbVersusTitle => 'ДУЕЛЬ';

  @override
  String get lbVersusSubtitle =>
      'Справжні люди. Справжні змійки. Справжні пристрасті.';

  @override
  String get lbWins => 'ПЕРЕМОГИ';

  @override
  String get lbLosses => 'ПОРАЗКИ';

  @override
  String get lbDraws => 'НІЧИЇ';

  @override
  String get lbRating => 'РЕЙТИНГ';

  @override
  String get lbQuickMatch => 'ШВИДКИЙ МАТЧ';

  @override
  String get lbQuickMatchLine =>
      '1v1, класика. Знайдемо суперника за лічені секунди.';

  @override
  String get lbFindMatch => 'ЗНАЙТИ МАТЧ';

  @override
  String lbSearching(String secs) {
    return 'ВИНЮХУЄМО СУПЕРНИКА… $secsс';
  }

  @override
  String get lbCancel => 'ВІДБІЙ';

  @override
  String get lbGotCode => 'Є КОД?';

  @override
  String get lbGotCodeLine =>
      'Шість літер. Регістр не важливий. А от дружба — може.';

  @override
  String get lbCreateRoom => 'НОВА КІМНАТА';

  @override
  String get lbCreateRoomLine => 'Запроси друга. Або заклятого друга.';

  @override
  String get lbHouseSnake =>
      'Сміливців онлайн немає? За 15 с приповзе домашня змійка. Вона не кепкує.';

  @override
  String get lbTournamentsLive => 'ТУРНІРИ · НАЖИВО';

  @override
  String get lbTournamentsLine => 'Бронза безкоштовно · Срібні й золоті входи';

  @override
  String get lbRoomTitle => 'КІМНАТА';

  @override
  String get lbRoomSubtitle => 'Поділися кодом. Чекай і хвилюйся.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'ГРАВЦІ $count/$max';
  }

  @override
  String get lbYou => 'ТИ';

  @override
  String get lbRival => 'СУПЕРНИК';

  @override
  String get lbWaitingYou => 'ЧЕКАЄМО · тисни «Готово»';

  @override
  String get lbWaiting => 'ЧЕКАЄМО';

  @override
  String get lbReadyThem => 'ГОТОВО · грізно розминається';

  @override
  String get lbReadyYou => 'ГОТОВО · сталеві нерви';

  @override
  String get lbReadyCheck => 'УСІ ГОТОВІ?';

  @override
  String get lbReady => 'ГОТОВО';

  @override
  String get lbLeaveRoom => 'ВИЙТИ З КІМНАТИ';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'НАЖИВО';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival попереду на $gap. Яке нахабство.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Ти попереду на $gap. Не зазнавайся.';
  }

  @override
  String get lbMatchTied => 'Цілковита рівність. З’їж щось.';

  @override
  String get lbVictory => 'ПЕРЕМОГА';

  @override
  String lbVictoryLine(String rival) {
    return 'Ти крутіша змійка, ніж $rival.';
  }

  @override
  String get lbDefeat => 'ПОРАЗКА';

  @override
  String lbDefeatLine(String rival) {
    return '$rival бере цей матч.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Обидві змійки розбилися. Усе вирішив рахунок суперника.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival тепер нестерпно хизуватиметься.';
  }

  @override
  String get lbDraw => 'НІЧИЯ';

  @override
  String get lbDrawLine => 'Ідеальна рівновага. Реванш?';

  @override
  String get lbVersusFooterVictory =>
      'Кожна перемога — це титул, який ще доведеться захищати.';

  @override
  String get lbVersusFooterDraw =>
      'Кожна нічия — це вирішальний матч, який ще попереду.';

  @override
  String get lbVersusFooterDefeat =>
      'Кожна поразка — це реванш, який ще попереду.';

  @override
  String get lbFinal => 'КІНЕЦЬ';

  @override
  String get lbMatchOver => 'Матч завершено.';

  @override
  String get lbLength => 'ДОВЖИНА';

  @override
  String get lbSurvived => 'ПРОЖИТО';

  @override
  String get lbRematch => 'РЕВАНШ';

  @override
  String get lbBackToLobby => 'НАЗАД ДО ЛОБІ';

  @override
  String get lbAdBreak => 'РЕКЛАМНА ПАУЗА';

  @override
  String lbAdBreakLine(String coins) {
    return 'Далі реклама. Додивишся до кінця за $coins монет?';
  }

  @override
  String get lbAdBreakLine2 => 'Або вибери коротку, але без монет.';

  @override
  String lbAdStartsIn(String secs) {
    return 'ПОЧАТОК ЗА $secs · АБО ВИБЕРИ КОРОТКУ';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ НАПРИКІНЦІ';
  }

  @override
  String get lbWatchNow => 'ДИВИТИСЯ';

  @override
  String get lbShortAd => 'КОРОТКА РЕКЛАМА';

  @override
  String get lbAdBackHint => 'Жест «Назад» теж вибирає коротку рекламу.';

  @override
  String get lbAdStarting => 'РЕКЛАМА ПОЧИНАЄТЬСЯ…';

  @override
  String get lbNoAdNow => 'Реклами зараз немає. Спробуй за мить.';

  @override
  String get lbServerDown =>
      'Наші сервери врізалися в стіну. Твій прогрес у безпеці на цьому телефоні.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · живі суперники';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'забери $count нагороди',
      many: 'забери $count нагород',
      few: 'забери $count нагороди',
      one: 'забери $count нагороду',
    );
    return 'Ступінь $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'XP за кожен забіг';

  @override
  String get lbMenuHowToPlay => 'ЯК ГРАТИ';

  @override
  String get lbMenuTournaments => 'ТУРНІРИ';

  @override
  String get lbMenuAbout => 'ПРО ГРУ';

  @override
  String get lbMenuHowToPlaySub => 'Свайпи, режими, підсилення';

  @override
  String get lbMenuAboutSub => 'версія, автори, правова інформація';

  @override
  String get lbMenuFriendsSub => 'Додавай суперників, дивись, хто онлайн';

  @override
  String get lbMenuTrophiesSub => 'Досягнення чекають на тебе';

  @override
  String get lbLoadFailedTitle => 'Не вдалося завантажити';

  @override
  String get lbLoadFailedLine =>
      'Перевір з’єднання та спробуй ще раз. Твій прогрес у безпеці на цьому телефоні.';

  @override
  String get lbSetupLoadoutNone => 'ТОРКНИСЯ, ЩОБ УЗЯТИ';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'ВЗЯТО: $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ВЗЯТО · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Гості можуть грати й зберігати прогрес на пристрої, але не можуть купувати. Увійди через Apple, Google або пошту, коли захочеш оформити підписку чи щось купити.';

  @override
  String get lbGuestNoteNoApple =>
      'Гості можуть грати й зберігати прогрес на пристрої, але не можуть купувати. Увійди через Google або пошту, коли захочеш оформити підписку чи щось купити.';

  @override
  String get lbAuthLegalTitle => 'ПРИВАТНІСТЬ + УМОВИ';

  @override
  String get lbConsentTitle => 'УМОВИ ОНОВЛЕНО';

  @override
  String get lbEmailTitle => 'ПОШТА';

  @override
  String get lbEmailLinkTitle => 'ЗБЕРЕГТИ ПРОГРЕС';

  @override
  String get lbUsernameTitle => 'НІКНЕЙМ';

  @override
  String get lbShowPassword => 'Показати пароль';

  @override
  String get lbHidePassword => 'Сховати пароль';

  @override
  String get lbSignedIn => 'ВХІД ВИКОНАНО';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'ПОШТА';

  @override
  String get lbStatsSubtitle => 'Кожен забіг пораховано. Навіть невдалий.';

  @override
  String get lbTrendUp => 'РОСТЕ';

  @override
  String get lbTrendDown => 'СПАДАЄ';

  @override
  String get lbTrendFlat => 'СТАБІЛЬНО';

  @override
  String get lbReplaysSubtitle =>
      'Лише на цьому пристрої. Нікуди не надсилаються.';

  @override
  String get lbReplayTitle => 'ПОВТОР';

  @override
  String get lbReplayEnded => 'КІНЕЦЬ';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'ПАУЗА';

  @override
  String get lbReplayPrevFrame => 'ПОПЕРЕДНІЙ КАДР';

  @override
  String get lbReplayNextFrame => 'НАСТУПНИЙ КАДР';

  @override
  String get lbFriendsSubtitle => 'Знайомі змійки. Суперники, яких ти здолаєш.';

  @override
  String lbDurDayHour(String d, String h) {
    return '$dд $hгод';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'СЕРІЯ: $days ДНЯ',
      many: 'СЕРІЯ: $days ДНІВ',
      few: 'СЕРІЯ: $days ДНІ',
      one: 'СЕРІЯ: $days ДЕНЬ',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points ОЧК.';
  }

  @override
  String get lbRefresh => 'ОНОВИТИ';

  @override
  String get lbRouteErrorTitle => 'СЛІД ЗАГУБЛЕНО';

  @override
  String get lbRouteErrorBody => 'У цій версії гри такого екрана немає.';

  @override
  String get lbRouteErrorHome => 'НА ГОЛОВНУ';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'ЖЕСТИ Й КЛАВІШІ';

  @override
  String get lbCtrlReferenceSub => 'що робить кожен свайп і клавіша';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, закрито';
  }

  @override
  String get lbLanguageRow => 'МОВА ГРИ';

  @override
  String get lbPerYearBestValue => 'за рік · найвигідніше';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'за рік\n$perMonth/міс.';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'РОЗПРОДАЖ PRO: −$percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'До $date. Підписка поновиться за ціною зі знижкою.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Знижка $percent% на Pro';
  }

  @override
  String storeSavePercent(int percent) {
    return 'ВИГОДА $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days дн. безкоштовно, потім $price$period. Скасуй до кінця пробного періоду, і нічого не спишеться.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, поновлюється автоматично. Скасувати можна будь-коли.';
  }

  @override
  String get lbProAlsoIncluded => 'А ТАКОЖ';

  @override
  String get lbFreeTrack => 'БЕЗКОШТОВНИЙ';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Не гай часу.';
  }

  @override
  String get lbEndsIn => 'КІНЕЦЬ ЗА';

  @override
  String get lbStartsIn => 'СТАРТ ЗА';

  @override
  String get dfTitle => 'Як тобі гра?';

  @override
  String get dfBody => 'Оціни від 1 до 5. Коментар — за бажанням.';

  @override
  String get dfLow => 'Так собі';

  @override
  String get dfHigh => 'У захваті';

  @override
  String dfRatingOption(int rating) {
    return '$rating з 5';
  }

  @override
  String get dfFixFirst => 'Що виправити насамперед? (необов’язково)';

  @override
  String get dfTooHard => 'Надто складно';

  @override
  String get dfCommentLabel => 'Коментар (за бажанням)';

  @override
  String get dfSend => 'Надіслати';

  @override
  String get dfNotNow => 'Не зараз';

  @override
  String get dfThanks => 'Дякуємо — це дуже допомагає.';

  @override
  String get lbHomeFreePowerUp => 'ПІДСИЛЕННЯ';

  @override
  String get lbHomeFreePowerUpSub => 'за коротку рекламу';

  @override
  String get lbHomePowerUps => 'ПІДСИЛЕННЯ';

  @override
  String lbHomePowerUpsSub(String count) {
    return 'готово: $count · візьми одне';
  }

  @override
  String get controlsHintSwipe => 'Проведи, щоб повернути';

  @override
  String get controlsHintButtons => 'Торкайся стрілок, щоб повертати';

  @override
  String get controlsHintTurn => 'Торкайся ліворуч або праворуч, щоб повертати';

  @override
  String get goNextUp => 'ДАЛІ';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Сезон · ступінь $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Завтра · день $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Бонус дня чекає на головному екрані · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Нагадати завтра';

  @override
  String goRemindBody(Object score) {
    return 'Одне нагадування побити $score. І все.';
  }

  @override
  String get goRemindSet => 'Нагадаємо завтра';

  @override
  String get settingsSectionMoreGames => 'ІНШІ НАШІ ІГРИ';

  @override
  String get moreGamesTitle => 'ІНШІ ІГРИ';

  @override
  String get moreGamesSubtitle => 'Інші ігри від творців Snake Classic.';

  @override
  String get moreGamesMenuSub => 'головоломки, ранери, шутери';

  @override
  String get moreGamesSpaceShooter =>
      'Ретрошутер у космосі: пікселі, як на старому телефоні';

  @override
  String get moreGamesSpaceShooterMore =>
      'Зелений екран, великі пікселі й бос у кінці кожного рівня. Керуй кнопками, джойстиком або просто пальцем.';

  @override
  String get moreGamesOurPick => 'НАШ ВИБІР';

  @override
  String get moreGamesGet => 'ЗАВАНТАЖИТИ БЕЗПЛАТНО';

  @override
  String get moreGamesOffline => 'Без інтернету';

  @override
  String moreGamesLevels(int count) {
    return '$count рівнів';
  }

  @override
  String moreGamesModes(int count) {
    return '$count режимів';
  }

  @override
  String get moreGamesDaily => 'Щодня нове завдання';

  @override
  String get moreGamesNoTimers => 'Без таймера';

  @override
  String get moreGamesSolvable => 'Завжди можна розв\'язати';

  @override
  String get moreGamesWorldRanks => 'Світовий рейтинг';

  @override
  String get moreGamesSunstone =>
      'Забіг храмом: свайпай, стрибай і тікай від ягуарів';

  @override
  String get moreGamesPourfect =>
      'Спокійне сортування кульок, працює без мережі';

  @override
  String get moreGamesScrewOut =>
      'Спокійна головоломка: викручуй болти, звільняй пластини';

  @override
  String get moreGamesGridwell =>
      'Японські кросворди: відкрий піксельну картинку';

  @override
  String get moreGamesJadewell =>
      'Маджонг-пасьянс: добирай пари й розчищай поле';

  @override
  String get moreGamesFeatherwell =>
      'Затишне сортування пташок: кожна зграя доповнює пісню';

  @override
  String get updatePlayOfferBody =>
      'Нова версія Snake Classic готова. Оновлення триває близько хвилини, а потім гра перезапуститься сама.';

  @override
  String get updateActionUpdateNow => 'Оновити зараз';

  @override
  String get ctrlButtonSize => 'Розмір кнопок';

  @override
  String get ctrlSizeSmall => 'Малий';

  @override
  String get ctrlSizeNormal => 'Звичний';

  @override
  String get ctrlSizeLarge => 'Великий';

  @override
  String get ctrlSizeExtraLarge => 'Гігант';

  @override
  String get ctrlSwipeSensitivity => 'Чутливість свайпу';

  @override
  String get ctrlSensitivityLow => 'Низька';

  @override
  String get ctrlSensitivityNormal => 'Звичайна';

  @override
  String get ctrlSensitivityHigh => 'Висока';

  @override
  String get ctrlIntroTitle => 'Вибери керування';

  @override
  String get ctrlIntroBody =>
      'Свайп, D-pad, кнопки повороту чи джойстик: керуй так, як тобі зручно. Змінити можна будь-коли.';

  @override
  String get ctrlIntroTune =>
      'Збільш кнопки, пересунь D-pad або зміни довжину свайпу в «Налаштування → Керування» чи в меню паузи.';

  @override
  String get ctrlIntroPlay => 'Грати';

  @override
  String get abTitle => 'Про гру';

  @override
  String get abSubtitle => 'Гра та людина, яка її робить.';

  @override
  String get abTheGame => 'Гра';

  @override
  String get abGameStory =>
      'Snake Classic — це змійка твого дитинства, створена заново для сьогодення. Один дотик — і ти граєш: 8 режимів, 11 мальованих світів, нові щоденні завдання та живі дуелі 1v1. Нічого зайвого, жодного поспіху. Лише ти, змійка й наступне яблуко.';

  @override
  String get abInside => 'Що всередині';

  @override
  String get abYourStory => 'Твоя історія';

  @override
  String get abNoGamesYet =>
      'Твоя історія почнеться з першої гри. Уперед, яблуко чекає.';

  @override
  String get abStatGames => 'Ігри';

  @override
  String get abStatBest => 'Рекорд';

  @override
  String get abStatFood => 'З’їдено яблук';

  @override
  String get abStatTime => 'Час у грі';

  @override
  String abPlayingSince(String date) {
    return 'У грі з $date';
  }

  @override
  String get abMadeBy => 'Автор';

  @override
  String get abDevRole => 'Незалежна розробка';

  @override
  String get abDevNote =>
      'Привіт, я Pranta. Я роблю Snake Classic самотужки, і кожне оновлення починається з відгуків гравців. Якщо щось не так або маєш ідею — напиши, мені справді цікаво.';

  @override
  String get abWebsite => 'Сайт';

  @override
  String get abFeedback => 'Надіслати відгук';

  @override
  String get abFeedbackSub => 'Ідеї, помилки, будь-що';

  @override
  String get abThanks => 'Дякую';

  @override
  String get abThanksBody =>
      'Усім, хто грає, ставить оцінки й пише: дякую. Саме завдяки вам змійка росте далі.';

  @override
  String get crChipHowToPlay => 'Як грати';

  @override
  String get tuTitle => 'Відкрито нову тему';

  @override
  String tuBody(String theme) {
    return 'Тема «$theme» твоя на наступні 24 години. Спробуй зараз або вибери її пізніше в налаштуваннях чи магазині.';
  }

  @override
  String get tuTry => 'Спробувати';

  @override
  String get tuLater => 'Пізніше';

  @override
  String get storeProOneTime =>
      'Краще заплатити раз? «Вимкнути рекламу» — одноразова покупка.';

  @override
  String get storeProDownloads => 'Понад 50 000 завантажень. Дякуємо!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ у Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return 'КОРОТШЕ НА $count';
  }

  @override
  String get hintBonus => 'Золота їжа: 25 очок';

  @override
  String get hintSpecial => 'Зірка: 50 очок';

  @override
  String get hintGolden => 'Золоте яблуко: 100 очок!';

  @override
  String get hintBerry => 'Легка ягода: коротше на 3';

  @override
  String get hintSpeed => 'Прискорення: швидше й подвійні очки';

  @override
  String get hintShield => 'Невразливість: крізь стіни та крізь себе';

  @override
  String get hintScore => 'Подвійні очки за кожен укус';

  @override
  String get hintSlow => 'Сповільнення: є час повернути';

  @override
  String get hintMagnet => 'Магніт: їжа поруч сама йде до тебе';

  @override
  String get hintRewind => 'Перемотка: скасує наступну аварію';

  @override
  String lbLevelGift(String level) {
    return 'РІВ. $level · БОНУСНЕ ПІДСИЛЕННЯ';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'ШВИДКІСТЬ · 2× · $secs с';
  }

  @override
  String get goTipTap =>
      'Порада: торкніться поля з того боку, куди хочете повернути.';

  @override
  String get goTipWall => 'Порада: повертайте за кілька клітинок до стіни.';

  @override
  String get goTipTail => 'Порада: залишайте місце між головою та хвостом.';

  @override
  String goTryMode(String mode) {
    return 'СПРОБУЙ: $mode';
  }

  @override
  String get pfTitle => 'Розкажи, що не так';

  @override
  String get pfRowSubtitle => 'Повідомлення одразу отримає розробник';

  @override
  String get pfControls => 'Керування';

  @override
  String get pfAds => 'Реклама';

  @override
  String get pfPerformance => 'Гальмує чи глючить';

  @override
  String get pfOther => 'Щось інше';

  @override
  String get pfMessage => 'Що сталося?';

  @override
  String get pfMessageOptional => 'Що сталося? (за бажанням)';

  @override
  String get pfSentWith =>
      'Разом надсилаються версія гри, модель телефона й налаштування керування.';

  @override
  String get pfFailed => 'Не вдалося зберегти. Спробуй ще раз.';

  @override
  String get ccQuestion => 'Чи зручно керувати?';

  @override
  String get ccGood => 'Зручно';

  @override
  String get ccNotGreat => 'Не дуже';

  @override
  String get ccPickTitle => 'Знайди зручніше';

  @override
  String get ccPickBody =>
      'Торкнися способу керування, щоб змінити. Збережеться одразу.';

  @override
  String get ccPickDone => 'Готово';

  @override
  String get raceTitle => 'Перегони з рекордом';

  @override
  String get raceLine =>
      'Наздожени прозору змійку свого найкращого забігу. Та сама їжа, без підсилень.';

  @override
  String get raceSetPace => 'ЗАДАЙ ТЕМП';

  @override
  String raceAhead(String gap) {
    return 'ПОПЕРЕДУ НА $gap';
  }

  @override
  String raceBehind(String gap) {
    return 'ПОЗАДУ НА $gap';
  }

  @override
  String get raceEven => 'НАРІВНІ';

  @override
  String get raceAgain => 'Ще одні перегони';

  @override
  String get raceCourse => 'Траса';

  @override
  String get raceRival => 'Проти кого';

  @override
  String get raceRivalBest => 'Твій рекорд';

  @override
  String get raceRivalLast => 'Останні перегони';

  @override
  String get raceNoRun => 'ще не було';

  @override
  String get raceNewFood => 'Новий порядок їжі для цієї траси';

  @override
  String get raceNewFoodConfirm =>
      'Це зітре твій рекорд на цій трасі. Торкнися ще раз, щоб підтвердити.';

  @override
  String get raceStart => 'Перегони';

  @override
  String get raceTookLead => 'ТИ ВИРИВАЄШСЯ ВПЕРЕД';

  @override
  String get raceRivalDone => 'ТУТ ЗАКІНЧИВСЯ СТАРИЙ ЗАБІГ';

  @override
  String get raceNewBest => 'НОВИЙ РЕКОРД! ГРАЙ ДАЛІ';

  @override
  String raceWonBy(String n) {
    return 'ПЕРЕМОГА: +$n';
  }

  @override
  String raceLostBy(String n) {
    return 'ПОРАЗКА: −$n';
  }

  @override
  String get raceTied => 'НІЧИЯ';

  @override
  String raceStreak(String n) {
    return 'СЕРІЯ ПЕРЕМОГ: $n';
  }

  @override
  String get raceYou => 'Ти';

  @override
  String get shareAppTitle => 'Поділитися Snake Classic';

  @override
  String get shareAppSub => 'Надішли гру другові';

  @override
  String get shareAppText => 'Я граю в Snake Classic. Побий мій рекорд!';

  @override
  String get shareScoreLabel => 'Поділитися результатом';

  @override
  String shareScoreText(String score) {
    return 'Мій результат у Snake Classic: $score. Зможеш краще?';
  }

  @override
  String get shareRoomLabel => 'Поділитися кодом кімнати';

  @override
  String shareRoomText(String code) {
    return 'Зіграй зі мною у Snake Classic! Код моєї кімнати: $code';
  }

  @override
  String get updCheckTitle => 'Перевірити оновлення';

  @override
  String updCheckVersion(String version) {
    return 'Версія $version';
  }

  @override
  String get updCheckChecking => 'Перевіряємо…';

  @override
  String get updCheckUpToDate => 'У тебе найновіша версія';

  @override
  String get updCheckFailed => 'Не вдалося перевірити. Спробуй пізніше.';

  @override
  String get notifBlockedTitle => 'Сповіщення вимкнено';

  @override
  String get notifBlockedSub => 'Їх блокує телефон. Торкнись, щоб увімкнути.';

  @override
  String get updateFailedTitle => 'Оновлення не завершилося';

  @override
  String get updateFailedBody =>
      'Твій прогрес збережено, можна грати далі. Спробуй ще раз або онови гру в Google Play.';

  @override
  String get updateOpenPlay => 'Відкрити Google Play';

  @override
  String get continueRunTitle => 'Продовжити гру?';

  @override
  String continueRunBody(String score, String level) {
    return 'Рахунок $score, рівень $level. Змійка там, де ви її залишили.';
  }

  @override
  String get continueRunNew => 'НОВА ГРА';

  @override
  String get mazesTitle => 'Лабіринти';

  @override
  String get mazesHow =>
      '20 лабіринтів, у кожному 3 життя. Збережіть усі й отримайте 3 зірки.';

  @override
  String mazeName(String n) {
    return 'ЛАБІРИНТ $n';
  }

  @override
  String mazeGoal(String n) {
    return 'ТРЕБА З\'ЇСТИ: $n';
  }

  @override
  String get mazeCleared => 'ЛАБІРИНТ ПРОЙДЕНО';

  @override
  String get mazeNext => 'ДАЛІ';

  @override
  String get mazeAll => 'УСІ ЛАБІРИНТИ';

  @override
  String mazeStars(String n) {
    return 'Зірки: $n з 3';
  }

  @override
  String get mazeLocked => 'Спершу пройдіть попередній лабіринт';

  @override
  String get stepTitle => 'Покроковий режим';

  @override
  String get stepHow =>
      'Змійка рухається, лише коли ходиш ти. Дістанься яблука, доки не скінчилися ходи.';

  @override
  String get stepStart => 'ОДИН СВАЙП АБО ДОТИК = ОДИН ХІД';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ХОДУ',
      many: '$n ХОДІВ',
      few: '$n ХОДИ',
      one: '$n ХІД',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'НЕМАЄ ХОДІВ';

  @override
  String get stepOutLine => 'Ходи скінчилися. Яблуко чекало.';

  @override
  String get stepBoxedTitle => 'ГЛУХИЙ КУТ';

  @override
  String get stepBoxedLine => 'Змійка з усіх боків. І вся твоя.';

  @override
  String get goalsTitle => 'ПЕРШІ ЦІЛІ';

  @override
  String goalEat(int n) {
    return 'З’їж $n яблук';
  }

  @override
  String goalScore(int n) {
    return 'Набери $n очок за гру';
  }

  @override
  String get goalPowerUp => 'Спіймай підсилення';

  @override
  String goalPlay(int n) {
    return 'Зіграй $n ігор';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Залишилося $n',
      many: 'Залишилося $n',
      few: 'Залишилося $n',
      one: 'Остання',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ціль виконано! Залишилося $n',
      many: 'Ціль виконано! Залишилося $n',
      few: 'Ціль виконано! Залишилося $n',
      one: 'Ціль виконано! Лишилася остання',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward =>
      'Виконай 6 перших цілей і отримай змійку «Паросток»';

  @override
  String get goalsAllDone => 'Усі перші цілі виконано';

  @override
  String get goalsEarned => 'Змійка «Паросток» твоя';

  @override
  String get skinSprout => 'Змійка «Паросток»';

  @override
  String get skinSproutDesc =>
      'Молода зелена змійка з двома листочками на голові';

  @override
  String get streakForgiven => 'Один пропущений день пробачається';

  @override
  String goBestThenMode(String mode) {
    return 'Новий рекорд! Тепер спробуй: $mode';
  }

  @override
  String get practiceTitle => 'СПРОБУЙ ЦЕ ЩЕ РАЗ';

  @override
  String get practiceHow => 'Тренування. Тут нічого не зараховується.';

  @override
  String get practiceMadeIt => 'ВИЙШЛО';

  @override
  String get practiceAgain => 'ЩЕ РАЗ';

  @override
  String get practiceBack => 'НАЗАД';

  @override
  String get dailyBoardTitle => 'Поле дня';

  @override
  String get dailyBoardHow =>
      'Одне поле та одна їжа для всіх. Зараховується ваша найкраща гра.';

  @override
  String get dailyBoardToday => 'Сьогодні';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n гравця',
      many: '$n гравців',
      few: '$n гравці',
      one: '$n гравець',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'НАЙКРАЩИЙ ЗА ДЕНЬ: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rank-е місце з $total';
  }

  @override
  String get dailyBoardSee => 'Відкрити рейтинг';

  @override
  String get dailyBoardNotPlayed => 'Тут немає ваших ігор';

  @override
  String get dailyBoardWaiting => 'Вашу найкращу гру ще не надіслано';

  @override
  String get dailyBoardEmpty => 'На цьому полі ніхто не грав';
}
