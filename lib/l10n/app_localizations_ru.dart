// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get settingsSectionLanguage => 'ЯЗЫК';

  @override
  String get languageSystemDefault => 'Как в системе';

  @override
  String get languageSystemDefaultSubtitle => 'Использовать язык устройства';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get mpOpponent => 'Соперник';

  @override
  String get mpTimeUpDraw => 'Время вышло — абсолютное равенство!';

  @override
  String get mpTimeUpYouWon => 'Время вышло — у вас счёт выше.';

  @override
  String get mpTimeUpYouLost => 'Время вышло — у соперника счёт выше.';

  @override
  String get mpMutualCrashDraw => 'Обе змейки разбились — ничья!';

  @override
  String get mpMutualCrashYouWon => 'Обе змейки разбились — решил ваш счёт.';

  @override
  String get mpMutualCrashYouLost =>
      'Обе змейки разбились — решил счёт соперника.';

  @override
  String get mpMatchCancelled => 'Матч был отменён.';

  @override
  String get mpLastSnakeStanding => 'Соперник разбился. Вы — последняя змейка!';

  @override
  String get mpDeathWall => 'Вы врезались в стену.';

  @override
  String get mpDeathSelf => 'Вы врезались в себя.';

  @override
  String get mpDeathOpponent => 'Вы врезались в соперника.';

  @override
  String get mpDeathHeadOn => 'Лобовое столкновение!';

  @override
  String get mpDeathForfeit =>
      'Слишком долгое отключение — техническое поражение.';

  @override
  String get mpBetterLuck => 'Повезёт в следующий раз!';

  @override
  String get mpRewardProcessing => 'Начисление наград…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count монеты',
      many: '+$count монет',
      few: '+$count монеты',
      one: '+$count монета',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Покинуть игру?';

  @override
  String get mpLeaveGameBody =>
      'Матч продолжается на сервере — выход засчитывается как поражение.';

  @override
  String get mpLeave => 'Выйти';

  @override
  String get mpReconnecting => 'ПЕРЕПОДКЛЮЧЕНИЕ…';

  @override
  String get mpReconnectingBody => 'Матч всё ещё идёт на сервере.';

  @override
  String get mpGetReady => 'ПРИГОТОВЬТЕСЬ';

  @override
  String get mpDroppingIntoArena => 'Отправляем вас на арену…';

  @override
  String get mpWaitingPlayer => 'Ожидание…';

  @override
  String get mpOut => 'ВЫБЫЛ';

  @override
  String get mpLength => 'ДЛИНА';

  @override
  String get mpReconnectingInline => 'переподключение…';

  @override
  String get puSpeedBoost => 'Ускорение';

  @override
  String get puInvincibility => 'Неуязвимость';

  @override
  String get puScoreMultiplier => 'Множитель очков';

  @override
  String get puSlowMotion => 'Замедление';

  @override
  String get homeNoAdReady =>
      'Реклама ещё не готова — попробуйте через несколько секунд.';

  @override
  String get homeFreeSpeedBoostTitle => 'Бесплатное ускорение';

  @override
  String get homeFreeSpeedBoostBody =>
      'Посмотрите короткую рекламу и получите бесплатное ускорение в снаряжение. Оно активируется через 5 секунд после начала следующей игры.';

  @override
  String get homeNotNow => 'Не сейчас';

  @override
  String get homeWatchAd => 'Смотреть рекламу';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Бесплатное ускорение добавлено в снаряжение!';

  @override
  String get homeAdNotFinished =>
      'Реклама не досмотрена — досмотрите до конца, чтобы получить награду.';

  @override
  String get homeStartPlaying => 'НАЧАТЬ ИГРУ';

  @override
  String get settingsSectionVisual => 'ВНЕШНИЙ ВИД';

  @override
  String get settingsSectionNotifications => 'УВЕДОМЛЕНИЯ';

  @override
  String get settingsSectionUserProfile => 'ПРОФИЛЬ';

  @override
  String get settingsSectionHelp => 'ПОМОЩЬ И ОБУЧЕНИЕ';

  @override
  String get settingsSectionLegal => 'ПРАВОВАЯ ИНФОРМАЦИЯ';

  @override
  String get settingsSectionPremium => 'ПРЕМИУМ-ФУНКЦИИ';

  @override
  String get settingsSnapMovement => 'Движение по клеткам';

  @override
  String get settingsSnapMovementSubtitle =>
      'Двигайтесь по клеткам, как в оригинале. Повороты срабатывают сразу.';

  @override
  String get gameTurnLeft => 'Повернуть влево';

  @override
  String get gameTurnRight => 'Повернуть вправо';

  @override
  String get gameTurnControls => 'Кнопки поворота';

  @override
  String get gameJoystick => 'Джойстик';

  @override
  String get gameJoystickHint => 'Толкните, чтобы рулить';

  @override
  String get wtControlOptionsTitle => 'Не любите свайпы?';

  @override
  String get wtControlOptionsMsg =>
      'Предпочитаете кнопки? Поставьте паузу и выберите D-Pad, две большие кнопки поворота или плавающий джойстик. Включите движение по клеткам, чтобы каждый поворот срабатывал сразу. Всё это есть и в Настройках → Управление.';

  @override
  String get insTurnButtons => 'Кнопки поворота';

  @override
  String get insTurnButtonsDesc =>
      'Две большие кнопки, по одной в углу: повернуть влево, повернуть вправо. Никакого разворота';

  @override
  String get insJoystick => 'Стик';

  @override
  String get insJoystickDesc =>
      'Коснись любой точки зоны управления и веди вверх, вниз, влево или вправо';

  @override
  String get insSnap => 'Движение по клеткам';

  @override
  String get insSnapDesc =>
      'Двигайтесь по клеткам, как в оригинале, чтобы повороты срабатывали сразу';

  @override
  String get settingsOnScreenControls => 'Экранное управление';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, кнопки поворота или джойстик — выбирайте в Раскладке кнопок';

  @override
  String get settingsDPadPosition => 'Положение D-Pad';

  @override
  String get settingsDesktopControls => 'Управление на компьютере';

  @override
  String get settingsArrowKeys => 'Стрелки';

  @override
  String get settingsWasdKeys => 'Клавиши WASD';

  @override
  String get settingsSpacebar => 'Пробел';

  @override
  String get settingsMouseClick => 'Клик мыши';

  @override
  String get settingsChangeDirection => 'Сменить направление';

  @override
  String get settingsPauseResume => 'Пауза/продолжить';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Сенсорное управление (если доступно)';

  @override
  String get settingsTouchControls => 'Сенсорное управление';

  @override
  String get settingsSwipeGestures => 'Свайпы';

  @override
  String get settingsTapScreen => 'Касание экрана';

  @override
  String get settingsSwipeUp => 'Свайп вверх ↑';

  @override
  String get settingsSwipeDown => 'Свайп вниз ↓';

  @override
  String get settingsSwipeLeft => 'Свайп влево ←';

  @override
  String get settingsSwipeRight => 'Свайп вправо →';

  @override
  String get settingsMoveSnakeUp => 'Змейка вверх';

  @override
  String get settingsMoveSnakeDown => 'Змейка вниз';

  @override
  String get settingsMoveSnakeLeft => 'Змейка влево';

  @override
  String get settingsMoveSnakeRight => 'Змейка вправо';

  @override
  String get settingsGameModeLocked =>
      'Завершите текущую игру, чтобы сменить режим';

  @override
  String get settingsEasyNote =>
      'Монеты, опыт и достижения засчитываются и на лёгком — приостановлены только рекорды и рейтинги.';

  @override
  String get settingsDifficultyLocked =>
      'Завершите текущую игру, чтобы сменить сложность.';

  @override
  String get settingsBoardSizeLocked =>
      'Завершите текущую игру, чтобы сменить размер поля';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Как долго показывать объяснение столкновения';

  @override
  String get settingsScreenShake => 'Тряска экрана';

  @override
  String get settingsScreenShakeSubtitle =>
      'Трясти экран при столкновениях и игровых событиях';

  @override
  String get settingsBrowseThemes => 'СМОТРЕТЬ ТЕМЫ';

  @override
  String get settingsSnakeTrail => 'Эффекты следа змейки';

  @override
  String get settingsSnakeTrailSubtitle => 'Включить след из частиц за змейкой';

  @override
  String get settingsSectionDisplay => 'ЭКРАН';

  @override
  String get settingsDisplayHz => 'Гц';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'до $rate Гц';
  }

  @override
  String get settingsDisplayReading => 'Читаем параметры экрана…';

  @override
  String get settingsDisplayCurrentCaption =>
      'С какой частотой ваш экран обновляется прямо сейчас.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Телефон держит Snake Classic на $rate Гц. Чтобы разрешить больше, выберите высокую частоту обновления экрана в настройках дисплея телефона.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Включён режим энергосбережения, поэтому экран может оставаться на стандартной частоте, пока вы его не отключите.';

  @override
  String get settingsDisplayThermalNote =>
      'Устройство нагрелось. Какое-то время оно может держать более низкую частоту, чтобы остыть, — это нормально.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Этот экран работает только на одной частоте обновления, так что здесь нечего разблокировать. На этом устройстве игра уже настолько плавная, насколько возможно.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic работает на 60 Гц, пока вы не включите более высокую частоту в разделе «Звук и отклик». Высокая частота выглядит плавнее и расходует больше батареи, а энергосбережение устройства всегда в приоритете.';

  @override
  String get settingsDisplaySupportedTitle => 'ЭТОТ ЭКРАН';

  @override
  String get settingsNotifDailyReminder => 'Ежедневное напоминание';

  @override
  String get settingsNotifTournament => 'Оповещения о турнирах';

  @override
  String get settingsNotifAchievement => 'Новые достижения';

  @override
  String get settingsNotifSocial => 'Социальные обновления';

  @override
  String get settingsNotifSpecialEvents => 'Особые события';

  @override
  String get settingsNotSet => 'Не задано';

  @override
  String get settingsUsername => 'Имя пользователя';

  @override
  String get settingsGuestAccount => 'Гостевой аккаунт';

  @override
  String get accountSwitchTitle => 'Войти в существующий аккаунт?';

  @override
  String get accountSwitchBody =>
      'Если с этого аккаунта уже играли в Snake Classic, будет восстановлен его прогресс — именно он останется у вас. Монеты, рекорды и статистика с этого устройства не переносятся.\n\nЧтобы сохранить прогресс этого устройства, используйте аккаунт, с которого вы ещё не играли.';

  @override
  String get accountSwitchConfirm => 'Всё равно войти';

  @override
  String get settingsAuthenticatedAccount => 'Авторизованный аккаунт';

  @override
  String get accountNotBackedUpTitle => 'Нет резервной копии';

  @override
  String get accountNotBackedUpBody =>
      'Этот прогресс привязан к текущей установке. Войдите, чтобы вернуть его после переустановки или на новом телефоне.';

  @override
  String get settingsChangeUsername => 'СМЕНИТЬ ИМЯ';

  @override
  String get settingsGuestSignInHint =>
      'Войдите, чтобы сохранить прогресс и играть с друзьями';

  @override
  String get settingsUsernameVisibleHint =>
      'Ваше имя видно друзьям и в рейтингах';

  @override
  String get settingsReplayTutorial => 'ПОВТОРИТЬ ОБУЧЕНИЕ';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Посмотреть экскурсию или обучение ещё раз';

  @override
  String get settingsAboutCredits => 'О ПРИЛОЖЕНИИ';

  @override
  String get settingsAboutCreditsSubtitle =>
      'Версия приложения, авторы и ссылки';

  @override
  String get settingsRateApp => 'ОЦЕНИТЬ SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Нравится игра? Оставьте отзыв в App Store';

  @override
  String get settingsRateAppSubtitle => 'Нравится игра? Оставьте отзыв!';

  @override
  String get settingsAdPrivacy => 'КОНФИДЕНЦИАЛЬНОСТЬ И РЕКЛАМА';

  @override
  String get settingsAdPrivacySubtitle =>
      'Управление согласием на персонализированную рекламу';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Настройки рекламы сейчас недоступны.';

  @override
  String get settingsReplayDialogTitle => 'Повторить обучение';

  @override
  String get settingsReplayDialogBody => 'Какое обучение вы хотите повторить?';

  @override
  String get settingsHomeTour => 'Экскурсия по меню';

  @override
  String get settingsGameTutorial => 'Обучение игре';

  @override
  String get settingsPrivacyPolicyTitle => 'Политика конфиденциальности';

  @override
  String get settingsPrivacyPolicyButton => 'ПОЛИТИКА КОНФИДЕНЦИАЛЬНОСТИ';

  @override
  String get settingsTermsTitle => 'Условия использования';

  @override
  String get settingsTermsButton => 'УСЛОВИЯ ИСПОЛЬЗОВАНИЯ';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Оплата списывается с вашего аккаунта App Store при подтверждении покупки. Подписка автоматически продлевается по той же цене и на тот же срок, если она не отменена не позднее чем за 24 часа до окончания текущего периода. Управлять подпиской или отменить её можно в любое время в настройках аккаунта после покупки.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Оплата списывается с вашего аккаунта Google Play при подтверждении покупки. Подписка автоматически продлевается по той же цене и на тот же срок, если она не отменена не позднее чем за 24 часа до окончания текущего периода. Управлять подпиской или отменить её можно в любое время в настройках подписок Google Play после покупки.';

  @override
  String get legalTermsEulaLink => 'Условия использования (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Сменить имя пользователя';

  @override
  String get settingsCurrentLabel => 'Текущее:';

  @override
  String get settingsUsernameDialogBody =>
      'Выберите уникальное имя, которое будет представлять вас в игре.';

  @override
  String get settingsEnterNewUsername => 'Введите новое имя';

  @override
  String get settingsUsernameRules =>
      '• 3-20 символов\n• Должно начинаться с буквы\n• Только буквы, цифры и подчёркивания';

  @override
  String get settingsUsernameUpdateFailed => 'Не удалось обновить имя';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Имя изменено на «$name»';
  }

  @override
  String get settingsUpdate => 'Обновить';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Премиум-статус';

  @override
  String get settingsActiveSubscription => 'Активная подписка';

  @override
  String get settingsUnlockPremium => 'Откройте премиум-функции';

  @override
  String settingsRenews(String date) {
    return 'Продление $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Перейти на Pro';

  @override
  String get settingsRestorePurchases => 'Восстановить покупки';

  @override
  String get settingsPurchaseHistory => 'История покупок';

  @override
  String get settingsSnakeCosmetics => 'Стили змейки';

  @override
  String get settingsBattlePass => 'Боевой пропуск';

  @override
  String settingsTier(int tier) {
    return 'Уровень $tier';
  }

  @override
  String get settingsRestoring => 'Восстановление покупок...';

  @override
  String get settingsRestored => 'Покупки успешно восстановлены!';

  @override
  String get settingsRestoreFailed =>
      'Не удалось восстановить покупки. Попробуйте ещё раз.';

  @override
  String get settingsNoPurchases => 'Покупки не найдены';

  @override
  String get settingsUnknown => 'Неизвестно';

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
  String get settingsDataParseError => 'Ошибка чтения данных';

  @override
  String get settingsClose => 'Закрыть';

  @override
  String get settingsHistoryLoadFailed =>
      'Не удалось загрузить историю покупок';

  @override
  String get settingsUnknownDate => 'Дата неизвестна';

  @override
  String get mpLobbyNoFriends =>
      'Пока нет друзей — добавьте их на экране «Друзья»!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Пригласите друга в комнату $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Приглашение отправлено $name!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Не удалось отправить приглашение — попробуйте ещё раз';

  @override
  String get mpLobbyOffline => 'Вы офлайн. Для мультиплеера нужен интернет.';

  @override
  String get mpLobbyGo => 'СТАРТ!';

  @override
  String get mpLobbyGetReady => 'Приготовьтесь!';

  @override
  String get mpLobbyRoomCodeCopied => 'Код комнаты скопирован!';

  @override
  String get mpLobbyFinding => 'ПОИСК...';

  @override
  String get mpLobbySearching => 'ПОИСК ИГРОКОВ...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count игрока',
      many: '$count игроков',
      few: '$count игрока',
      one: '$count игрок',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Место в очереди: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'СОЕДИНЕНИЕ ПОТЕРЯНО';

  @override
  String get mpLobbyConnectionLostBody =>
      'Соединение оборвалось во время поиска.\nПроверьте Wi-Fi или мобильные данные и попробуйте снова.';

  @override
  String get mpLobbyTimedOutTitle => 'МАТЧ ПОКА НЕ НАЙДЕН';

  @override
  String get mpLobbyTimedOutBody =>
      'Поиск занял больше времени, чем должен.\nПопробуйте снова — обычно матч находится меньше чем за минуту.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Соединение потеряно — ждём переподключения…';

  @override
  String get mpLobbyUnreachableTitle => 'МАТЧМЕЙКИНГ НЕДОСТУПЕН';

  @override
  String get mpLobbyUnreachableBody =>
      'Не удалось связаться с сервером.\nПроверьте подключение и попробуйте снова.';

  @override
  String get mpLobbyGoBack => 'НАЗАД';

  @override
  String get mpLobbyTryAgain => 'ПОВТОРИТЬ';

  @override
  String get mpLobbyJoinRoom => 'ВОЙТИ В КОМНАТУ';

  @override
  String get mpLobbyEnterRoomCode => 'Введите код комнаты';

  @override
  String get mpLobbyWaitingForPlayer => 'Ожидание игрока...';

  @override
  String get mpLobbyStartGame => 'НАЧАТЬ ИГРУ';

  @override
  String get mpLobbyWaitingForHost => 'Ожидание запуска хостом...';

  @override
  String get mpLobbyReadyDone => 'ГОТОВ!';

  @override
  String get mpModeClassicDesc => 'Классическая битва змеек';

  @override
  String get mpModeSpeedDesc => 'Скорость растёт со временем';

  @override
  String get mpModeSurvivalDesc => 'Побеждает последняя выжившая змейка';

  @override
  String get mpModePowerUpDesc => 'Усиления повсюду!';

  @override
  String get mpStatusWaiting => 'Ожидает';

  @override
  String get mpStatusReady => 'Готов';

  @override
  String get mpStatusPlaying => 'Играет';

  @override
  String get mpStatusCrashed => 'Разбился';

  @override
  String get mpStatusDisconnected => 'Отключён';

  @override
  String get goNoAdAvailable =>
      'Реклама сейчас недоступна, попробуйте чуть позже';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Монеты удвоены — +$count бонусных монет!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count бонусных монет за просмотр!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Получено $count монет за ежедневные задания!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'ТУРНИРНЫЙ СЧЁТ ОТПРАВЛЕН!';

  @override
  String get goRibbonTournamentFailed =>
      'СЧЁТ НЕ ОТПРАВЛЕН — ПРОВЕРЬТЕ СОЕДИНЕНИЕ';

  @override
  String get goRibbonTournamentSubmitting => 'ОТПРАВКА ТУРНИРНОГО СЧЁТА…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Короткая реклама перед следующей игрой · +$count монет';
  }

  @override
  String get goAdNoticeInterstitial => 'Короткая реклама перед следующей игрой';

  @override
  String get adBreakStarting => 'Сейчас начнётся реклама…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Монеты';

  @override
  String get storeTabThemes => 'Темы';

  @override
  String get storeTabSkins => 'Скины';

  @override
  String get storeTabTrails => 'Следы';

  @override
  String get storeTabPowerUps => 'Усиления';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'БОНУС ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Оформите подписку, пока не закончился бесплатный Pro';

  @override
  String get storeMonthly => 'Месяц';

  @override
  String get storeYearly => 'Год';

  @override
  String get storePerMonth => '/мес';

  @override
  String get storePerYear => '/год';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days дней бесплатно';
  }

  @override
  String get storeStartFreeTrial => 'Начать бесплатный период';

  @override
  String storePlanDisplayName(Object title) {
    return 'план $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Проверка…';

  @override
  String get storeYoureOnFreePro => 'У вас бесплатный Pro!';

  @override
  String get storeFreePro => 'Бесплатный Pro';

  @override
  String get storeProMonthly => 'Pro на месяц';

  @override
  String get storeKeepPro => 'Сохранить Pro — подписаться';

  @override
  String get storePromoBadge => 'ПРОМО';

  @override
  String get storeEndingSoon => 'Скоро закончится';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Закончится через $daysд $hoursч';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Закончится через $hoursч $minutesм';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Закончится через $minutesм';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Оформляем покупку $name...';
  }

  @override
  String get storeSubNotAvailable => 'Подписка недоступна. Попробуйте позже.';

  @override
  String get storePurchaseFailed => 'Покупка не удалась. Попробуйте ещё раз.';

  @override
  String get storePurchasePending =>
      'Платёж в обработке. Покупка откроется, как только магазин её подтвердит.';

  @override
  String get storeBuyCoins => 'Купить монеты Snake';

  @override
  String get storeEarnFreeCoins => 'Получайте монеты бесплатно';

  @override
  String get storeEarnPlay => 'Сыграйте игру';

  @override
  String get storeEarnPlayReward => '5 монет за игру';

  @override
  String get storeEarnDaily => 'Ежедневный вход';

  @override
  String get storeEarnDailyReward => '10-50 монет в день';

  @override
  String get storeEarnAchievements => 'Достижения';

  @override
  String get storeEarnAchievementsReward => '25-100 монет';

  @override
  String get storeEarnTournaments => 'Турниры';

  @override
  String get storeEarnTournamentsReward => '100+ монет';

  @override
  String get storePopularBadge => 'ПОПУЛЯРНО';

  @override
  String storeBuyItem(Object name) {
    return 'Купить $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Купить $coins за $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Купить - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Оформляем покупку $name...';
  }

  @override
  String get storeProductNotAvailable => 'Товар недоступен. Попробуйте позже.';

  @override
  String get storeUnlockedWithPro => 'Открыто с Pro';

  @override
  String get storeIncludedWithPro => 'Входит в Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned => 'Все темы здесь ваши по подписке.';

  @override
  String get storeProBannerThemesUpsell =>
      'Оформите Pro и откройте все темы — без отдельных покупок.';

  @override
  String get storeProBannerSkinsOwned => 'Все скины здесь ваши по подписке.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Оформите Pro и откройте все скины — без отдельных покупок.';

  @override
  String get storeProBannerTrailsOwned => 'Все следы здесь ваши по подписке.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Оформите Pro и откройте все следы — без отдельных покупок.';

  @override
  String get storePremiumThemes => 'Премиум-темы';

  @override
  String get storeFreeThemes => 'Бесплатные темы';

  @override
  String get storeFreeThemesSubtitle =>
      'Всегда доступны — вернитесь в любой момент.';

  @override
  String get storeAllThemesBundle => 'Набор всех тем';

  @override
  String get storeAllThemesBundleSubtitle => 'Все 6 премиум-тем · экономия 33%';

  @override
  String get storeRemoveAdsTitle => 'Убрать рекламу';

  @override
  String get storeRemoveAdsSubtitle =>
      'Разовая покупка · без баннеров и всплывающей рекламы. Бонусная реклама остаётся по желанию.';

  @override
  String get storeRemoveAdsOwned => 'РЕКЛАМА УБРАНА';

  @override
  String get storePillVerifying => 'ПРОВЕРКА';

  @override
  String get storePillOwned => 'КУПЛЕНО';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'БЕСПЛАТНО';

  @override
  String get storePillActive => 'АКТИВНА';

  @override
  String get storePillApply => 'ПРИМЕНИТЬ';

  @override
  String get storeThemeDescClassic => 'Тот самый первый облик';

  @override
  String get storeThemeDescModern => 'Чисто и минималистично';

  @override
  String get storeThemeDescNeon => 'Сияющие неоновые ночи';

  @override
  String get storeThemeDescRetro => 'Неоновая аркада 80-х';

  @override
  String get storeThemeDescSpace => 'Космическое звёздное поле';

  @override
  String get storeThemeDescOcean => 'Глубоководная синева';

  @override
  String get storeThemeDescCyberpunk => 'Электрический циан и розовый';

  @override
  String get storeThemeDescForest => 'Яркие изумрудные джунгли';

  @override
  String get storeThemeDescDesert => 'Каньон и бирюза кактусов';

  @override
  String get storeThemeDescCrystal => 'Ледяной кристальный синий';

  @override
  String get storeThemeDescMiamiNights => 'Неон заката и ночи под пальмами';

  @override
  String get promoMiamiTitle => 'НОВАЯ ТЕМА';

  @override
  String promoMiamiBody(String date) {
    return 'Самый громкий игровой релиз года заслуживает заката. Встречайте «Ночи Майами»: неон, пальмы и розовая змейка. Бесплатно для всех до $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Точно? Сейчас это ничего не стоит, и тема ваша до $date. Потом она станет платной.';
  }

  @override
  String get promoMiamiSureYes => 'Ладно, попробую';

  @override
  String get promoMiamiSureNo => 'Нет, спасибо';

  @override
  String get promoMiamiTry => 'Попробовать бесплатно';

  @override
  String promoSleightherBody(String date) {
    return 'Снег, ёлки и гирлянды на поле. Sleighther бесплатна для всех до $date, потом исчезнет.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Бесплатно для всех до $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Открыть $name за $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Проверяем покупку $name…';
  }

  @override
  String get storeThemeNotAvailable => 'Тема недоступна. Попробуйте позже.';

  @override
  String get storeItemNotAvailable => 'Предмет недоступен. Попробуйте позже.';

  @override
  String storeEquippedToast(Object name) {
    return '$name — надето';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Открыть $name навсегда за $coins монет?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name теперь твоё! Надето.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Не хватает монет: $coins.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Последние монеты ещё синхронизируются. Попробуй чуть позже.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Цена только что изменилась. Проверь новую цену и попробуй ещё раз.';

  @override
  String get storeWeeklyPicks => 'Подборка недели';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Одна подборка и одни цены для всех. Новая подборка $date.';
  }

  @override
  String get storeWeeklySale => 'СКИДКА';

  @override
  String get storeCoinLadder => 'Ещё за монеты';

  @override
  String coinGoalAffordable(String item) {
    return 'Уже по карману: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ до: $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Для покупки за монеты нужно подключение к интернету.';

  @override
  String get storePriceNoticeOfflineChip => 'ОФЛАЙН';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Вы офлайн. Для покупок нужно подключение к интернету.';

  @override
  String get storeOfflineUsdNotice =>
      'Вы офлайн, поэтому цены показаны в долларах США и могут отличаться от местных. Для покупок нужно подключение к интернету.';

  @override
  String get storeUsdPricesNotice =>
      'Цены магазина не загрузились, поэтому они показаны в долларах США и могут отличаться от местных.';

  @override
  String get storePurchaseNeedsConnection =>
      'Сейчас не удаётся связаться с магазином. Проверьте подключение к интернету и попробуйте снова.';

  @override
  String get storeCoinCosmeticBusy =>
      'Магазин занят. Монеты не списаны, попробуй ещё раз.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Этот предмет сейчас нельзя купить за монеты.';

  @override
  String get dbItemSpeedBoost => 'Ускорение';

  @override
  String get dbItemXpBoost => '×2 опыта сезона · 24 ч';

  @override
  String get dbItemThemeDay => 'Премиум-тема · 1 день';

  @override
  String get storeTrialStart => '1 день бесплатно · 2 рекламы';

  @override
  String get storeTrialOneLeft => '1 день бесплатно · ещё 1 реклама';

  @override
  String get storeTrialHalfToast => 'Ещё одна реклама — и это твоё на день.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name — твоё на 24 часа!';
  }

  @override
  String get storePreview => 'Предпросмотр';

  @override
  String get storePreviewTitle => 'Предпросмотр';

  @override
  String get storePreviewInGame => 'В игре';

  @override
  String get storePreviewHome => 'Главная';

  @override
  String get storePreviewNote =>
      'Просто посмотреть. Ничего не изменится, пока ты не купишь или не применишь тему.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Снова через $days дн.';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Твоё ещё $hours ч · купи, чтобы оставить';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '×2 опыта · осталось $hoursч';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Бесплатное ускорение добавлено в инвентарь!';

  @override
  String get storeWatchAdTitle => 'Посмотреть рекламу — бесплатное ускорение';

  @override
  String get storeWatchAdReady => 'Добавляет 1 ускорение в снаряжение';

  @override
  String get storeWatchAdNotReady => 'Реклама сейчас недоступна';

  @override
  String get puSpeedBoostDesc =>
      'Быстрее змейка и двойные очки на 9 секунд (в турнирах без бонусных очков).';

  @override
  String get puInvincibilityDesc => 'Проходите сквозь стены и себя 8 секунд.';

  @override
  String get puScoreMultiplierDesc => 'Двойные очки в течение 13 секунд.';

  @override
  String get puSlowMotionDesc => 'Замедляет игру для точности (10 секунд).';

  @override
  String get puMagnet => 'Магнит';

  @override
  String get puMagnetDesc =>
      'Притягивает ближнюю еду прямо в пасть (10 секунд).';

  @override
  String get puRewind => 'Перемотка';

  @override
  String get puRewindDesc =>
      'Ждёт до столкновения, затем возвращает на 2 секунды назад. Один раз за забег.';

  @override
  String get storePowerUpsInfo =>
      'Купите за монеты, затем зарядите одно в СНАРЯЖЕНИИ на экране настройки перед игрой — оно активируется через 5 с после старта.';

  @override
  String get storePowerUps => 'Усиления';

  @override
  String get storePowerUpBundles => 'Наборы усилений';

  @override
  String get storeBundlesSubtitle =>
      'Откройте несколько видов усилений со скидкой.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Недостаточно монет!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Купить 1 $name за $cost монет?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Купить - $cost монет';
  }

  @override
  String get storePurchaseFailedRetry =>
      'Покупка не удалась. Попробуйте ещё раз.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name добавлено в снаряжение!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count монет';
  }

  @override
  String get storeBuyUpper => 'КУПИТЬ';

  @override
  String get storeNeedCoins => 'НУЖНЫ МОНЕТЫ';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name открыт!';
  }

  @override
  String get modeClassic => 'Классика';

  @override
  String get modeZen => 'Дзен';

  @override
  String get modeSpeedChallenge => 'Скоростной вызов';

  @override
  String get modeMultiFood => 'Мульти-еда';

  @override
  String get modeSurvival => 'Выживание';

  @override
  String get modeTimeAttack => 'На время';

  @override
  String get modePowerUpMadness => 'Безумие усилений';

  @override
  String get modePerfectGame => 'Идеальная игра';

  @override
  String get modeClassicDesc => 'Классическая змейка со стенами';

  @override
  String get modeZenDesc => 'Без стен - змейка проходит сквозь края экрана';

  @override
  String get modeSpeedChallengeDesc =>
      'Скорость растёт стремительно — максимальный вызов';

  @override
  String get modeMultiFoodDesc =>
      'Несколько кусочков еды появляются одновременно';

  @override
  String get modeSurvivalDesc =>
      'Продержитесь как можно дольше с ограниченными жизнями';

  @override
  String get modeTimeAttackDesc =>
      'Наберите максимум очков за ограниченное время';

  @override
  String get modePowerUpMadnessDesc =>
      'Усиления появляются гораздо чаще — окунитесь в хаос';

  @override
  String get modePerfectGameDesc =>
      'Никогда не пересекайте свой след. Один шаг на пройденную клетку — конец игры.';

  @override
  String get diffEasy => 'Лёгкий';

  @override
  String get diffNormal => 'Обычный';

  @override
  String get diffHard => 'Сложный';

  @override
  String get diffEasyDesc =>
      'Змейка медленнее на старте. Очки не попадают в рейтинги.';

  @override
  String get diffNormalDesc => 'Оригинальный темп Snake Classic.';

  @override
  String get diffHardDesc => 'Начинает быстро и только ускоряется.';

  @override
  String get themeClassic => 'Классика';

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
  String get themeCyberpunk => 'Киберпанк';

  @override
  String get themeForest => 'Лес';

  @override
  String get themeDesert => 'Пустыня';

  @override
  String get themeCrystal => 'Кристалл';

  @override
  String get themeMiamiNights => 'Ночи Майами';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Зимняя тема на время: снегопад и гирлянды';

  @override
  String get sleightherNotifTitle => 'Sleighther уже здесь ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Бесплатная зимняя тема, только до $date. Нажмите, чтобы попробовать.';
  }

  @override
  String get dpadLeft => 'Слева';

  @override
  String get dpadCenter => 'По центру';

  @override
  String get dpadRight => 'Справа';

  @override
  String get mpModeClassicBattle => 'Классическая битва';

  @override
  String get mpModeSpeedRun => 'Скоростной забег';

  @override
  String get mpModeSurvivalMode => 'Режим выживания';

  @override
  String get mpModePowerUpMadnessName => 'Безумие усилений';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get pfSigningOut => 'Выход...';

  @override
  String get pfStatistics => 'Статистика';

  @override
  String get pfReplays => 'Повторы';

  @override
  String get pfLoadingStats => 'Загрузка статистики...';

  @override
  String get pfPowerUps => 'Усиления';

  @override
  String get pfUpgradeTitle => 'Перейти на аккаунт Google';

  @override
  String get pfUpgradeSubtitle =>
      'Сохраните прогресс и синхронизируйте между устройствами';

  @override
  String get pfBenefitSync => 'Синхронизация прогресса';

  @override
  String get pfBenefitSyncSub => 'между устройствами';

  @override
  String get pfBenefitLeaderboards => 'Мировые рейтинги';

  @override
  String get pfBenefitLeaderboardsSub => 'соревнуйтесь со всем миром';

  @override
  String get pfBenefitSocial => 'Друзья и общение';

  @override
  String get pfBenefitSocialSub => 'общайтесь с другими';

  @override
  String get pfSignInGoogle => 'Войти через Google';

  @override
  String get pfSignInApple => 'Войти через Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повтора сохранено',
      many: '$count повторов сохранено',
      few: '$count повтора сохранено',
      one: '$count повтор сохранён',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Управление аккаунтом';

  @override
  String get pfSignOut => 'Выйти';

  @override
  String get pfDeleteAccount => 'Удалить аккаунт';

  @override
  String get pfDangerZone => 'ОПАСНАЯ ЗОНА';

  @override
  String get pfDangerZoneNote =>
      'Навсегда удаляет аккаунт и весь прогресс. Отменить нельзя.';

  @override
  String get pfAppleUpgradeSuccess => 'Аккаунт успешно привязан к Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'У этого Apple ID уже есть аккаунт. Выйдите и войдите через Apple.';

  @override
  String get pfUpgradeFailed =>
      'Не удалось обновить аккаунт. Попробуйте ещё раз.';

  @override
  String get pfUpgradeError => 'Произошла ошибка при обновлении аккаунта.';

  @override
  String get pfGoogleUpgradeSuccess => 'Аккаунт успешно привязан к Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Удалить аккаунт?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Это навсегда удалит ваш аккаунт и всё, что с ним связано:\n\n• Рекорды и статистику\n• Монеты и покупки\n• Темы, скины, следы и усиления\n• Прогресс боевого пропуска и заданий\n• Записи в рейтингах и друзей\n\nЭто нельзя отменить. Активные подписки нужно отменить отдельно в настройках $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'магазина приложений устройства';

  @override
  String get pfAccountDeleted => 'Ваш аккаунт навсегда удалён.';

  @override
  String get pfDeleteFailed =>
      'Не удалось удалить аккаунт. Проверьте соединение и попробуйте ещё раз.';

  @override
  String get pfDeleteForever => 'Удалить навсегда';

  @override
  String get pfSignOutBody =>
      'Точно выйти?\n\nВаш прогресс сохранится, если вы вошли через Google.';

  @override
  String get pfSignedOut => 'Вы успешно вышли 👋';

  @override
  String get stLoading => 'Загрузка статистики...';

  @override
  String get stPerformanceOverview => 'Обзор результатов';

  @override
  String get stTotalGames => 'Всего игр';

  @override
  String get stWinStreak => 'Серия побед';

  @override
  String get stGameActivity => 'Игровая активность';

  @override
  String get stLongestGame => 'Самая долгая игра';

  @override
  String get stHighestLevel => 'Максимальный уровень';

  @override
  String get stPerfectGames => 'Идеальные игры';

  @override
  String get stFoodPowerUps => 'Еда и усиления';

  @override
  String get stPowerUpsUsed => 'Использовано усилений';

  @override
  String get stFavoriteFood => 'Любимая еда';

  @override
  String get stFavoritePowerUp => 'Любимое усиление';

  @override
  String get stPerformanceTrends => 'Динамика результатов';

  @override
  String get stOverallTrend => 'Общий тренд';

  @override
  String get stRecentAverage => 'Средний за последнее время';

  @override
  String get stBestRecent => 'Лучший за последнее время';

  @override
  String get stConsistency => 'Стабильность';

  @override
  String get stPlayPatterns => 'Игровые привычки (последние 7 дней)';

  @override
  String get stWeeklyTime => 'Время за неделю';

  @override
  String get stMostActiveDay => 'Самый активный день';

  @override
  String get stDailyActivity => 'Активность по дням';

  @override
  String get stAchievementProgress => 'Прогресс достижений';

  @override
  String get stResetStatistics => 'СБРОСИТЬ СТАТИСТИКУ';

  @override
  String get stResetTitle => 'Сбросить статистику?';

  @override
  String get stResetBody =>
      'Это навсегда удалит всю вашу игровую статистику. Действие нельзя отменить.';

  @override
  String get stReset => 'Сбросить';

  @override
  String get stNA => 'Н/Д';

  @override
  String get stExcellent => 'Отлично';

  @override
  String get stGood => 'Хорошо';

  @override
  String get stFair => 'Средне';

  @override
  String get stPoor => 'Слабо';

  @override
  String get stNone => 'Нет';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count игры',
      many: '$count игр',
      few: '$count игры',
      one: '$count игра',
    );
    return 'Прогресс (последние $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent завершено';
  }

  @override
  String get stInsights => 'Анализ результатов';

  @override
  String get stInsightPlayMore =>
      'Сыграйте больше игр, чтобы получить анализ результатов!';

  @override
  String get stInsightImproving => 'Отлично! Ваши результаты растут.';

  @override
  String get stInsightAboveAverage =>
      'Ваши последние игры заметно выше вашего среднего.';

  @override
  String get stInsightDeclined =>
      'Результаты в последнее время снизились. Стоит потренироваться.';

  @override
  String get stInsightPractice =>
      'Сосредоточьтесь на избегании столкновений и планировании ходов.';

  @override
  String get stInsightStable =>
      'Ваши результаты стабильны. Бросьте себе вызов!';

  @override
  String get stInsightPotential =>
      'У вас есть потенциал для рекордов - поработайте над стабильностью.';

  @override
  String get stInsightSolid =>
      'Вы стабильно показываете хорошие результаты в последних играх.';

  @override
  String get frTitle => 'Друзья';

  @override
  String get frBlockedUsers => 'Заблокированные';

  @override
  String get frSearchHint => 'Поиск по имени или почте...';

  @override
  String get frSearching => 'Поиск...';

  @override
  String get frSearchTitle => 'Найти друзей';

  @override
  String get frSearchSubtitle => 'Введите имя или почту, чтобы найти друзей';

  @override
  String get frNoUsersFound => 'Никого не нашли';

  @override
  String get frNoUsersFoundSub => 'Попробуйте другое имя или почту';

  @override
  String get frRequests => 'Заявки';

  @override
  String get frSearch => 'Поиск';

  @override
  String get frNoCacheYet => 'Кэша ещё нет';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Обновлено $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · не обновилось, нажмите для повтора';
  }

  @override
  String get frJustNow => 'только что';

  @override
  String frSecondsAgo(Object count) {
    return '$count с назад';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count мин назад';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count ч назад';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count д назад';
  }

  @override
  String get frLoadingFriends => 'Загрузка друзей...';

  @override
  String get frNoFriendsYet => 'Пока нет друзей';

  @override
  String get frNoFriendsSub => 'Найдите игроков и добавьте их в друзья!';

  @override
  String get frNoRequests => 'Нет заявок в друзья';

  @override
  String get frNoRequestsSub => 'Заявки в друзья появятся здесь';

  @override
  String get frChallengeMenu => 'Вызвать на матч';

  @override
  String get frViewProfile => 'Открыть профиль';

  @override
  String get frRemoveFriend => 'Удалить из друзей';

  @override
  String get frBlockUser => 'Заблокировать';

  @override
  String frReceivedHeader(Object count) {
    return 'Входящие ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Отправленные ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count игры',
      many: '$count игр',
      few: '$count игры',
      one: '$count игра',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Отправлено $date';
  }

  @override
  String get frPending => 'Ожидает';

  @override
  String get frCancelRequest => 'Отменить заявку';

  @override
  String get frReject => 'Отклонить';

  @override
  String get frAccept => 'Принять';

  @override
  String get frAlreadyFriends => '✓ Друзья';

  @override
  String get frAddFriend => 'Добавить';

  @override
  String get frSendRequestFailed =>
      'Не удалось отправить заявку — проверьте соединение и попробуйте ещё раз';

  @override
  String get frAcceptFailed =>
      'Не удалось принять заявку — проверьте соединение и попробуйте ещё раз';

  @override
  String get frRejectFailed =>
      'Не удалось отклонить заявку — проверьте соединение и попробуйте ещё раз';

  @override
  String get frCancelFailed =>
      'Не удалось отменить заявку — проверьте соединение и попробуйте ещё раз';

  @override
  String get frBlockFailed =>
      'Не удалось заблокировать — проверьте соединение и попробуйте ещё раз';

  @override
  String get frSignInSocial =>
      'Войдите, чтобы добавлять друзей и пользоваться социальными функциями';

  @override
  String get frRequestSent => 'Заявка в друзья отправлена!';

  @override
  String get frRequestAccepted => 'Заявка в друзья принята!';

  @override
  String get frRequestRejected => 'Заявка в друзья отклонена';

  @override
  String get frRequestCancelled => 'Заявка в друзья отменена';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Вызов отправлен $name!';
  }

  @override
  String get frChallengeFailed =>
      'Не удалось отправить вызов — попробуйте ещё раз';

  @override
  String frBlocked(Object name) {
    return '$name заблокирован';
  }

  @override
  String frUnblocked(Object name) {
    return '$name разблокирован';
  }

  @override
  String get frUnblockFailed =>
      'Не удалось разблокировать — попробуйте ещё раз';

  @override
  String frRemoved(Object name) {
    return '$name удалён из друзей';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Заблокировать $name?';
  }

  @override
  String get frBlockBody =>
      'Игрок будет удалён из ваших друзей и не сможет отправлять вам заявки и вызовы. Уведомления об этом он не получит.';

  @override
  String get frBlock => 'Заблокировать';

  @override
  String get frNoBlocked => 'Вы никого не заблокировали.';

  @override
  String get frUnblock => 'Разблокировать';

  @override
  String frHighScoreLine(Object score) {
    return 'Рекорд: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Всего игр: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Уровень: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Статус: «$status»';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Удалить $name из списка друзей?';
  }

  @override
  String get frRemove => 'Удалить';

  @override
  String get frLeaderboardSubtitle => 'Соревнуйтесь с друзьями';

  @override
  String get frLoadingLeaderboard => 'Загрузка рейтинга...';

  @override
  String frRankBadge(Object rank) {
    return '№$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Добавьте друзей, чтобы увидеть свой личный рейтинг!';

  @override
  String get frAddFriends => 'Добавить друзей';

  @override
  String get tnTitle => 'Турниры';

  @override
  String get tnActive => 'Активные';

  @override
  String get tnHistory => 'История';

  @override
  String get tnMyStats => 'Моя статистика';

  @override
  String get tnLoading => 'Загрузка турниров...';

  @override
  String get tnNoActive => 'Нет активных турниров';

  @override
  String get tnNoActiveSub => 'Загляните позже за новыми турнирами!';

  @override
  String get tnNoHistory => 'Нет истории турниров';

  @override
  String get tnNoHistorySub => 'Участвуйте в турнирах, чтобы увидеть историю!';

  @override
  String get tnNoStats => 'Нет турнирной статистики';

  @override
  String get tnNoStatsSub =>
      'Участвуйте в турнирах, чтобы отслеживать прогресс!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max игроков';
  }

  @override
  String get tnJoined => 'Вы участвуете';

  @override
  String tnBestScoreChip(Object score) {
    return 'Лучший: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Место №$rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'доступно $count награды',
      many: 'доступно $count наград',
      few: 'доступно $count награды',
      one: 'доступна $count награда',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Подробнее →';

  @override
  String get tnOverviewCard => 'Обзор турниров';

  @override
  String get tnWins => 'Победы';

  @override
  String get tnTopThree => 'Топ-3 финиша';

  @override
  String get tnBestScore => 'Лучший счёт';

  @override
  String get tnDetailedStats => 'Подробная статистика';

  @override
  String get tnTotalAttempts => 'Всего попыток';

  @override
  String get tnWinRate => 'Процент побед';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Средний результат';

  @override
  String tnTopPercent(Object percent) {
    return 'Топ $percent%';
  }

  @override
  String get tnNotFound => 'Турнир не найден';

  @override
  String get tnLoadFailed => 'Не удалось загрузить турнир';

  @override
  String get tnLoadingTournament => 'Загрузка турнира...';

  @override
  String get tnGoBack => 'Назад';

  @override
  String get tnParticipating => 'Вы участвуете!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Лучший: $score • Попытки: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Место №$rank';
  }

  @override
  String get tnOverview => 'Обзор';

  @override
  String get tnLeaderboard => 'Рейтинг';

  @override
  String get tnRules => 'Правила';

  @override
  String get tnLeaderboardFailed => 'Не удалось загрузить рейтинг';

  @override
  String get tnCheckConnection => 'Проверьте соединение и попробуйте ещё раз.';

  @override
  String get tnNoParticipants => 'Пока нет участников';

  @override
  String get tnBeFirst => 'Станьте первым участником!';

  @override
  String get tnDescription => 'Описание';

  @override
  String get tnRewards => 'Награды';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count попытки',
      many: '$count попыток',
      few: '$count попытки',
      one: '$count попытка',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Правила турнира';

  @override
  String get tnScoringSystem => 'Система очков';

  @override
  String get tnScoringBody =>
      'В итоговый рейтинг идёт ваш лучший счёт за время турнира. Можно играть сколько угодно раз, улучшая результат.';

  @override
  String get tnJoining => 'ВСТУПЛЕНИЕ…';

  @override
  String get tnJoin => 'ВСТУПИТЬ В ТУРНИР';

  @override
  String get tnPlayNow => 'ИГРАТЬ';

  @override
  String get tnProUnlimited => 'Pro · Безлимитные входы';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Осталось входов: $count';
  }

  @override
  String get tnNoEntries => 'Нет входов — нажмите ВСТУПИТЬ, чтобы купить';

  @override
  String tnStarts(Object time) {
    return 'Начало $time';
  }

  @override
  String get tnRule1 => 'Играйте во время турнира, чтобы счёт засчитывался';

  @override
  String get tnRule2 =>
      'Можно играть много раз - учитывается только лучший счёт';

  @override
  String get tnRule3 => 'Для участия нужно войти в аккаунт';

  @override
  String get tnRule4 => 'Итоговые места определяются по окончании турнира';

  @override
  String get tnRuleSpeed => 'Скорость игры быстро растёт каждые 10 очков';

  @override
  String get tnRuleSurvival => 'Счёт зависит от времени выживания, а не еды';

  @override
  String get tnRuleNoWalls =>
      'Змейка проходит сквозь края экрана вместо столкновения со стенами';

  @override
  String get tnRulePowerUps => 'Усиления появляются каждые 5 секунд';

  @override
  String get tnRulePerfect => 'Любое столкновение сразу заканчивает игру';

  @override
  String get tnRuleClassic => 'Действуют стандартные правила змейки';

  @override
  String get tnJoinSuccess => 'Вы вступили в турнир!';

  @override
  String get tnJoinFailed => 'Не удалось вступить в турнир';

  @override
  String get tnJoinError => 'Ошибка при вступлении в турнир';

  @override
  String get tnTierBronze => 'Бронзовый';

  @override
  String get tnTierSilver => 'Серебряный';

  @override
  String get tnTierGold => 'Золотой';

  @override
  String get tnEntryRequired => 'Нужен вход';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Для участия в этом турнире нужен $tier вход.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Ваши $tier входы: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Подписчики Pro получают безлимитный доступ к турнирам.';

  @override
  String get tnFreeBronzeAdded => '🎉 Бесплатный бронзовый вход добавлен!';

  @override
  String get tnFreeEntryAd => 'Бесплатный вход (реклама)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Купить $tier вход - $price';
  }

  @override
  String get acLocked => 'Закрытые';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% выполнено';
  }

  @override
  String get acEmpty => 'Здесь нет достижений';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Недавние';

  @override
  String get rpBest => 'Лучшие';

  @override
  String get rpCrashes => 'Столкновения';

  @override
  String get rpLoading => 'Загрузка повторов...';

  @override
  String get rpNoRecent => 'Нет недавних повторов';

  @override
  String get rpNoBest => 'Нет повторов с рекордами';

  @override
  String get rpNoCrashes => 'Нет повторов столкновений';

  @override
  String get rpEmptySub => 'Сыграйте пару игр, чтобы появились повторы!';

  @override
  String get rpScore => 'Счёт';

  @override
  String get rpDuration => 'Длительность';

  @override
  String get rpFood => 'Еда';

  @override
  String get rpFrames => 'Кадры';

  @override
  String get rpMaxLength => 'Макс. длина';

  @override
  String get rpWatch => 'Смотреть';

  @override
  String get rpYesterday => 'Вчера';

  @override
  String get rpDeleteTitle => 'Удалить повтор';

  @override
  String rpDeleteBody(Object date) {
    return 'Удалить повтор от $date?';
  }

  @override
  String get rpDelete => 'Удалить';

  @override
  String get rpDeleted => 'Повтор удалён';

  @override
  String get rpDeleteFailed => 'Не удалось удалить повтор';

  @override
  String get lbWeeklySub =>
      'По вашему лучшему счёту за неделю (сброс в воскресенье)';

  @override
  String get lbLoadingGlobal => 'Загрузка мирового рейтинга...';

  @override
  String get lbLoadingWeekly => 'Загрузка недельного рейтинга...';

  @override
  String get lbNoScores => 'Пока нет результатов';

  @override
  String get lbNoWeekly => 'На этой неделе результатов нет';

  @override
  String get lbPlayThisWeek => 'Сыграйте на этой неделе, чтобы попасть сюда!';

  @override
  String get lbAnonymous => 'Аноним';

  @override
  String get lbPts => 'очк.';

  @override
  String bpClaimedToast(Object name) {
    return '$name — получено!';
  }

  @override
  String get bpLoading => 'Загрузка боевого пропуска...';

  @override
  String get bpXpEarned => '+50 XP боевого пропуска!';

  @override
  String bpHoursLeft(Object hours) {
    return 'осталось $hoursч';
  }

  @override
  String get bpSeasonCompleteUpper => 'СЕЗОН ПРОЙДЕН';

  @override
  String get bpSeasonCosmicSerpent => 'Сезон «Космический змей»';

  @override
  String get bpUnlockedEverything => 'Вы открыли все уровни этого сезона.';

  @override
  String bpTierN(Object tier) {
    return 'Уровень $tier';
  }

  @override
  String get bpUnlockWithPro => 'ОТКРЫТЬ С PRO';

  @override
  String get bpAvailableNow => 'ДОСТУПНО СЕЙЧАС';

  @override
  String bpTierAbbrev(Object tier) {
    return 'У$tier';
  }

  @override
  String get bpClaim => 'ЗАБРАТЬ';

  @override
  String get bpPremiumWaiting => 'Премиум-награды ждут';

  @override
  String get bpSubscribeToClaim => 'Оформите Pro, чтобы забрать их.';

  @override
  String get bpHideTiers => 'Скрыть уровни';

  @override
  String bpViewAllTiers(Object count) {
    return 'Показать все $count уровней';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'УРОВЕНЬ $tier';
  }

  @override
  String get bpUnlocked => 'Открыто';

  @override
  String bpReachTier(Object tier) {
    return 'Достигните уровня $tier, чтобы открыть';
  }

  @override
  String get bpBetweenSeasons => 'Между сезонами';

  @override
  String get bpNoSeasonBody =>
      'Сейчас боевой пропуск не идёт — новый сезон начнётся автоматически. Загляните позже.';

  @override
  String get bpCheckNewSeason => 'Проверить новый сезон';

  @override
  String get pbActiveSub => 'Вам доступны все премиум-функции';

  @override
  String get pbYourPlan => 'Ваш план';

  @override
  String get pbPlanMonthly => 'Ежемесячно';

  @override
  String get pbPlanYearly => 'Ежегодно';

  @override
  String pbRenewsOn(Object date) {
    return 'Продлится $date';
  }

  @override
  String get pbSwitchToYearly => 'Перейти на годовой';

  @override
  String get pbSwitchToMonthly => 'Перейти на месячный';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Начнётся сегодня. Остаток месяца засчитается, а год обходится дешевле 12 месяцев.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Начнётся после окончания оплаченного года. Сегодня ничего не спишется.';

  @override
  String get pbManageSubscription => 'Управление подпиской';

  @override
  String get pbManageBlurb => 'Отмена и способ оплаты — в магазине';

  @override
  String get pbSwitchedToYearly => 'Переключено на годовой';

  @override
  String get pbSwitchedToMonthly => 'Месячный начнётся после этого периода';

  @override
  String get pbAllUnlocked => 'Всё это уже ваше';

  @override
  String get pbFeatLucky => 'Счастливчик — больше особой еды';

  @override
  String get pbFeatLuckyDesc =>
      '+50% шанс появления редкой особой еды на 50 очков в каждой игре';

  @override
  String get pbFeatPowerUps => 'Больше усилений в игре';

  @override
  String get pbFeatPowerUpsDesc => '+30% к частоте появления усилений на поле';

  @override
  String get pbFeatTournament => 'Турниры';

  @override
  String get pbFeatTournamentDesc =>
      'Бесплатный вход во все турниры, пока у тебя Pro, плюс билет Бронза, Серебро и Золото за каждый оплаченный период — они остаются у тебя';

  @override
  String get pbNotAvailable => 'Премиум-подписка недоступна';

  @override
  String get eaTitleSignIn => 'Вход по почте';

  @override
  String get eaExplainer =>
      'Добавьте почту и пароль к аккаунту, чтобы покупать, восстанавливаться после переустановки и входить с любого устройства.';

  @override
  String get eaLinkExisting => 'Привязать существующий';

  @override
  String get eaSignIn => 'Войти';

  @override
  String get eaCreateAccount => 'Создать аккаунт';

  @override
  String get eaForgotPassword => 'Забыли пароль?';

  @override
  String get eaLinkToExisting => 'Привязать к существующему аккаунту';

  @override
  String get eaMinChars => 'Не менее 8 символов';

  @override
  String eaMinCharsN(Object count) {
    return 'Не менее $count символов';
  }

  @override
  String get eaCreateAndLink => 'Создать и привязать аккаунт';

  @override
  String get eaEmail => 'Почта';

  @override
  String get eaEmailRequired => 'Укажите почту';

  @override
  String get eaEmailInvalid => 'Введите корректную почту';

  @override
  String get eaPassword => 'Пароль';

  @override
  String get eaPasswordRequired => 'Укажите пароль';

  @override
  String get eaForgotFirst =>
      'Сначала введите почту выше, затем нажмите «Забыли пароль».';

  @override
  String eaResetSent(Object email) {
    return 'Письмо для сброса пароля отправлено на $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Этот адрес почты некорректен.';

  @override
  String get eaErrDisabled => 'Этот аккаунт отключён.';

  @override
  String get eaErrNoAccount => 'Аккаунт с этой почтой не найден.';

  @override
  String get eaErrWrongCreds => 'Неверная почта или пароль.';

  @override
  String get eaErrEmailInUse =>
      'Аккаунт с этой почтой уже существует. Попробуйте войти.';

  @override
  String get eaErrWeakPassword =>
      'Пароль слишком слабый. Используйте не менее 8 символов.';

  @override
  String get eaErrNotEnabled =>
      'Вход по почте/паролю не включён. Обратитесь в поддержку.';

  @override
  String get eaErrTooMany =>
      'Слишком много попыток. Подождите несколько минут и попробуйте снова.';

  @override
  String get eaErrNetwork => 'Ошибка сети. Проверьте соединение.';

  @override
  String get eaErrAlreadyLinked => 'Этот аккаунт уже привязан к почте/паролю.';

  @override
  String get eaErrRecentLogin =>
      'В целях безопасности войдите снова перед привязкой.';

  @override
  String get eaErrGeneric => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get faChooseHow => 'Выберите, как хотите играть:';

  @override
  String get faSigningIn => 'Выполняется вход...';

  @override
  String get faSignInEmail => 'Войти по почте';

  @override
  String get faContinueGuest => 'Продолжить как гость';

  @override
  String get faReviewNote =>
      'Перед продолжением ознакомьтесь с политикой конфиденциальности и условиями использования';

  @override
  String get faAgreeCheckbox =>
      'Я прочитал(а) и принимаю политику конфиденциальности и условия использования';

  @override
  String get faContinueToSignIn => 'Перейти ко входу';

  @override
  String get faAppleFailed =>
      'Не удалось войти через Apple. Попробуйте ещё раз.';

  @override
  String get faGoogleFailed =>
      'Не удалось войти через Google. Попробуйте ещё раз.';

  @override
  String get faUnexpected =>
      'Произошла непредвиденная ошибка. Попробуйте ещё раз.';

  @override
  String get faGuestFailed =>
      'Не удалось продолжить как гость. Попробуйте ещё раз.';

  @override
  String get ldInitializing => 'Запуск Snake Classic...';

  @override
  String get ldStepCore => 'Запуск основных систем...';

  @override
  String get ldStepProfile => 'Создание профиля игрока...';

  @override
  String get ldStepPrefs => 'Загрузка ваших настроек...';

  @override
  String get ldStepCloud => 'Синхронизация с облаком...';

  @override
  String get ldStepGameData => 'Загрузка игровых данных...';

  @override
  String get ldStepAudio => 'Настройка аудиосистемы...';

  @override
  String get ldStepAds => 'Подготовка наград...';

  @override
  String get ldStepSetup => 'Проверка состояния настройки...';

  @override
  String get ldWelcome => 'Добро пожаловать!';

  @override
  String get ldReady => 'Готово к игре!';

  @override
  String ldInitFailed(Object error) {
    return 'Сбой запуска: $error';
  }

  @override
  String get ldRetrying => 'Повторный запуск...';

  @override
  String get ldInitFailedUpper => 'СБОЙ ЗАПУСКА';

  @override
  String get ldRetryUpper => 'ПОВТОРИТЬ';

  @override
  String get pgPreparing => 'ПОДГОТОВКА АРЕНЫ';

  @override
  String get pgTournamentMode => 'ТУРНИРНЫЙ РЕЖИМ';

  @override
  String get pgDPadControls => 'Управление D-Pad';

  @override
  String get pgSwipeControls => 'Управление свайпами';

  @override
  String get pgLevel => 'УРОВЕНЬ';

  @override
  String get pgBest => 'РЕКОРД';

  @override
  String get pgGames => 'ИГРЫ';

  @override
  String get pgTapToStart => 'КОСНИТЕСЬ ЭКРАНА, ЧТОБЫ НАЧАТЬ';

  @override
  String get wtWelcomeTitle => 'Добро пожаловать в игру!';

  @override
  String get wtWelcomeMsg =>
      'Давайте научимся играть в Snake Classic. Этот быстрый урок покажет основы.';

  @override
  String get wtHudTitle => 'Игровая информация';

  @override
  String get wtHudMsg =>
      'Верхняя панель показывает счёт, уровень и рекорд. Следите за прогрессом во время игры!';

  @override
  String get wtControlsTitle => 'Управление';

  @override
  String get wtControlsMsg =>
      'Меняйте направление свайпом по полю, экранным D-Pad, кнопками поворота или джойстиком, либо стрелками. Выберите свой стиль в Настройках → Управление или в меню паузы.';

  @override
  String get wtPracticeRightTitle => 'Попробуйте — поверните ВПРАВО';

  @override
  String get wtPracticeRightMsg =>
      'Поверните вправо, чтобы продолжить. Свайп, крестовина или стрелки — подойдёт любой способ.';

  @override
  String get wtPracticeUpTitle => 'Отлично — теперь ВВЕРХ';

  @override
  String get wtPracticeUpMsg => 'Поверните вверх, чтобы продолжить.';

  @override
  String get wtFoodTitle => 'Ешьте и растите';

  @override
  String get wtFoodMsg =>
      'Ведите змейку к еде на поле. Каждый кусочек делает её длиннее!';

  @override
  String get wtComboTitle => 'Собирайте комбо';

  @override
  String get wtComboMsg =>
      'Ешьте, не умирая, чтобы собрать комбо. 5 укусов — 1,5×, 10 — 2×, 20 — 3×. Огненный чип у счёта разгорается и пульсирует по мере роста.';

  @override
  String get wtPowerUpsTitle => 'Усиления';

  @override
  String get wtPowerUpsMsg =>
      'Иногда появляются блестящие значки — съешьте, чтобы активировать. Кольцо вокруг значка тает по мере действия, а на паузе таймер замирает.';

  @override
  String get wtWallsTitle => 'Избегайте стен!';

  @override
  String get wtWallsMsg =>
      'Не врезайтесь в края поля - столкновение со стеной означает конец игры!';

  @override
  String get wtSelfTitle => 'Не врезайтесь в себя!';

  @override
  String get wtSelfMsg =>
      'Когда змейка вырастет, берегитесь столкновения с собственным телом!';

  @override
  String get wtPauseTitle => 'Пауза в любой момент';

  @override
  String get wtPauseMsg =>
      'Нажмите значок паузы, чтобы остановить забег. Оттуда можно продолжить, начать заново, открыть руководство, повторить обучение, сменить управление или включить движение по клеткам.';

  @override
  String get wtReadyTitle => 'Вы готовы!';

  @override
  String get wtReadyMsg =>
      'Удачи! Открывайте гид по игре в меню паузы, чтобы читать про комбо, усиления, режимы и подсказки о столкновениях. Заглядывайте в профиль — там открываются достижения.';

  @override
  String get wtStartPlaying => 'Начать игру!';

  @override
  String get wtSkipTutorial => 'Пропустить обучение';

  @override
  String get wtSwipeRightUpper => 'ВПРАВО';

  @override
  String get wtSwipeLeftUpper => 'ВЛЕВО';

  @override
  String get wtSwipeUpUpper => 'ВВЕРХ';

  @override
  String get wtSwipeDownUpper => 'ВНИЗ';

  @override
  String get wtSwipeAnywhereScreen => 'Свайп, крестовина или стрелки';

  @override
  String get wtSwipeAnywhere => 'Ваш ход!';

  @override
  String get wtGotIt => 'Понятно!';

  @override
  String get wtNext => 'Дальше';

  @override
  String get wtSkip => 'Пропустить';

  @override
  String get wtWaiting => 'Ожидание...';

  @override
  String get hwDailyTitle => 'Ежедневные задания';

  @override
  String get hwDailyMsg =>
      'Выполняйте ежедневные задания ради бонусных монет и наград. Каждый день новые!';

  @override
  String get hudTournamentBadge => 'ТУРНИР';

  @override
  String get poStore => 'Магазин';

  @override
  String get poSnapOn => 'КЛЕТКИ: ВКЛ';

  @override
  String get poSnapOff => 'КЛЕТКИ: ВЫКЛ';

  @override
  String get updateReadyTitle => 'Обновление готово';

  @override
  String get updateReadyRestart => 'Перезапустить';

  @override
  String get poUpdateReady => 'ПЕРЕЗАПУСТИТЬ ДЛЯ ОБНОВЛЕНИЯ';

  @override
  String get poHowToPlay => 'КАК ИГРАТЬ';

  @override
  String get poGameGuide => 'ГИД ПО ИГРЕ';

  @override
  String get dcTitle => 'Ежедневные задания';

  @override
  String get dcNoChallenges => 'Нет доступных заданий';

  @override
  String get dcAllComplete => 'Всё выполнено!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count бонус';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · сборка $build';
  }

  @override
  String get crTagline => 'Классическая змейка в новом прочтении.';

  @override
  String get crChipModes => 'Режимы';

  @override
  String get crChipAchievements => 'Достижения';

  @override
  String get crChipDaily => 'Ежедневно';

  @override
  String get crChipLeaderboards => 'Рейтинги';

  @override
  String get crChipCosmetics => 'Косметика';

  @override
  String get crCraftedBy => 'Автор';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Все права защищены';
  }

  @override
  String get gbSpeedNormal => 'Обычная';

  @override
  String get gbSpeedFast => 'Быстрая';

  @override
  String get gbSpeedFaster => 'Быстрее';

  @override
  String get gbSpeedBlazing => 'Жгучая';

  @override
  String get gbSpeedInsane => 'Безумная';

  @override
  String get gbSpeedMax => 'МАКС';

  @override
  String get gbLength => 'Длина';

  @override
  String get gbSpeed => 'Скорость';

  @override
  String get rarityCommon => 'Обычное';

  @override
  String get rarityRare => 'Редкое';

  @override
  String get rarityEpic => 'Эпическое';

  @override
  String get rarityLegendary => 'Легендарное';

  @override
  String get rarityDiamond => 'Алмазное';

  @override
  String get achTitleFirstBite => 'Первый укус';

  @override
  String get achDescFirstBite => 'Наберите свой первый балл';

  @override
  String get achTitleGettingStarted => 'Начало пути';

  @override
  String get achDescGettingStarted => 'Наберите 100 очков';

  @override
  String get achTitleHighScorer => 'Хороший счёт';

  @override
  String get achDescHighScorer => 'Наберите 500 очков за одну игру';

  @override
  String get achTitleMasterScorer => 'Мастер очков';

  @override
  String get achDescMasterScorer => 'Наберите 1000 очков за одну игру';

  @override
  String get achTitleLegendaryScorer => 'Легендарный счёт';

  @override
  String get achDescLegendaryScorer => 'Наберите 2000 очков за одну игру';

  @override
  String get achTitleFirstGame => 'Первая игра';

  @override
  String get achDescFirstGame => 'Сыграйте свою первую игру';

  @override
  String get achTitleRegularPlayer => 'Постоянный игрок';

  @override
  String get achDescRegularPlayer => 'Сыграйте 10 игр';

  @override
  String get achTitleDedicatedPlayer => 'Преданный игрок';

  @override
  String get achDescDedicatedPlayer => 'Сыграйте 50 игр';

  @override
  String get achTitleSnakeEnthusiast => 'Энтузиаст змейки';

  @override
  String get achDescSnakeEnthusiast => 'Сыграйте 100 игр';

  @override
  String get achTitleSnakeAddict => 'Зависимый от змейки';

  @override
  String get achDescSnakeAddict => 'Сыграйте 500 игр';

  @override
  String get achTitleSurvivor => 'Выживший';

  @override
  String get achDescSurvivor => 'Продержитесь 60 секунд';

  @override
  String get achTitleEndurance => 'Выносливость';

  @override
  String get achDescEndurance => 'Продержитесь 2 минуты';

  @override
  String get achTitleMarathon => 'Марафон';

  @override
  String get achDescMarathon => 'Продержитесь 5 минут';

  @override
  String get achTitleNoWalls => 'Мимо стен';

  @override
  String get achDescNoWalls => 'Сыграйте 5 игр, не врезаясь в стены';

  @override
  String get achTitleSpeedster => 'Гонщик';

  @override
  String get achDescSpeedster => 'Достигните уровня 10 (максимальная скорость)';

  @override
  String get achTitlePerfectionist => 'Перфекционист';

  @override
  String get achDescPerfectionist => 'Завершите игру, не врезавшись в себя';

  @override
  String get achTitleAllFoodTypes => 'Гурман';

  @override
  String get achDescAllFoodTypes => 'Съешьте все 3 вида еды за одну игру';

  @override
  String get achTitleHalfGrand => 'Пять тысяч';

  @override
  String get achDescHalfGrand => 'Наберите 5 000 за одну игру';

  @override
  String get achTitleScoreSniper => 'Снайпер очков';

  @override
  String get achDescScoreSniper => 'Наберите 10 000 за одну игру';

  @override
  String get achTitleFiveDigitClub => 'Клуб пяти цифр';

  @override
  String get achDescFiveDigitClub => 'Наберите 25 000 за одну игру';

  @override
  String get achTitleScoreTycoon => 'Магнат очков';

  @override
  String get achDescScoreTycoon => 'Наберите 50 000 за одну игру';

  @override
  String get achTitleScoreGod => 'Бог очков';

  @override
  String get achDescScoreGod => 'Наберите 100 000 за одну игру';

  @override
  String get achTitlePointCollector => 'Коллекционер очков';

  @override
  String get achDescPointCollector => 'Накопите 10 000 очков за всё время';

  @override
  String get achTitlePointHoarder => 'Накопитель очков';

  @override
  String get achDescPointHoarder => 'Накопите 100 000 очков за всё время';

  @override
  String get achTitleHalfMillionClub => 'Клуб полумиллиона';

  @override
  String get achDescHalfMillionClub => 'Накопите 500 000 очков за всё время';

  @override
  String get achTitlePointMillionaire => 'Миллионер очков';

  @override
  String get achDescPointMillionaire => 'Накопите 1 000 000 очков за всё время';

  @override
  String get achTitleDecamillionaire => 'Декамиллионер';

  @override
  String get achDescDecamillionaire => 'Накопите 10 000 000 очков за всё время';

  @override
  String get achTitleSnakeVeteran => 'Ветеран змейки';

  @override
  String get achDescSnakeVeteran => 'Сыграйте 1 000 игр';

  @override
  String get achTitleSnakeLegend => 'Легенда змейки';

  @override
  String get achDescSnakeLegend => 'Сыграйте 5 000 игр';

  @override
  String get achTitleIronWill => 'Железная воля';

  @override
  String get achDescIronWill => 'Продержитесь 10 минут за одну игру';

  @override
  String get achTitleEternalSnake => 'Вечная змейка';

  @override
  String get achDescEternalSnake => 'Продержитесь 20 минут за одну игру';

  @override
  String get achTitleTimeLord => 'Повелитель времени';

  @override
  String get achDescTimeLord => 'Продержитесь 30 минут за одну игру';

  @override
  String get achTitleFirstBiteSnack => 'Первый перекус';

  @override
  String get achDescFirstBiteSnack => 'Съешьте 5 единиц еды за игру';

  @override
  String get achTitleHungrySnake => 'Голодная змейка';

  @override
  String get achDescHungrySnake => 'Съешьте 20 единиц еды за игру';

  @override
  String get achTitleFamished => 'Изголодавшийся';

  @override
  String get achDescFamished => 'Съешьте 50 единиц еды за игру';

  @override
  String get achTitleRavenous => 'Прожорливый';

  @override
  String get achDescRavenous => 'Съешьте 100 единиц еды за игру';

  @override
  String get achTitleInsatiable => 'Ненасытный';

  @override
  String get achDescInsatiable => 'Съешьте 200 единиц еды за игру';

  @override
  String get achTitleBlackHoleStomach => 'Желудок — чёрная дыра';

  @override
  String get achDescBlackHoleStomach => 'Съешьте 500 единиц еды за игру';

  @override
  String get achTitleFoodieApprentice => 'Начинающий гурман';

  @override
  String get achDescFoodieApprentice => 'Съешьте 100 единиц еды за всё время';

  @override
  String get achTitleFoodiePro => 'Гурман-профи';

  @override
  String get achDescFoodiePro => 'Съешьте 1 000 единиц еды за всё время';

  @override
  String get achTitleFoodieMaster => 'Мастер-гурман';

  @override
  String get achDescFoodieMaster => 'Съешьте 10 000 единиц еды за всё время';

  @override
  String get achTitleFoodieGod => 'Бог-гурман';

  @override
  String get achDescFoodieGod => 'Съешьте 50 000 единиц еды за всё время';

  @override
  String get achTitleQuickPlayer => 'Быстрый игрок';

  @override
  String get achDescQuickPlayer => 'Играйте 1 час в сумме';

  @override
  String get achTitleEngagedPlayer => 'Увлечённый игрок';

  @override
  String get achDescEngagedPlayer => 'Играйте 10 часов в сумме';

  @override
  String get achTitleHardcorePlayer => 'Хардкорный игрок';

  @override
  String get achDescHardcorePlayer => 'Играйте 50 часов в сумме';

  @override
  String get achTitleSnakeObsessed => 'Одержимый змейкой';

  @override
  String get achDescSnakeObsessed => 'Играйте 100 часов в сумме';

  @override
  String get achTitleTouchGrass => 'Потрогай траву';

  @override
  String get achDescTouchGrass =>
      'Играйте 250 часов в сумме — может, пора на улицу?';

  @override
  String get achTitleLevel5 => 'Ученик';

  @override
  String get achDescLevel5 => 'Достигните 5-го уровня';

  @override
  String get achTitleLevel10 => 'Подмастерье';

  @override
  String get achDescLevel10 => 'Достигните 10-го уровня';

  @override
  String get achTitleLevel25 => 'Эксперт';

  @override
  String get achDescLevel25 => 'Достигните 25-го уровня';

  @override
  String get achTitleLevel50 => 'Мастер';

  @override
  String get achDescLevel50 => 'Достигните 50-го уровня';

  @override
  String get achTitleLevel100 => 'Гроссмейстер';

  @override
  String get achDescLevel100 => 'Достигните 100-го уровня';

  @override
  String get achTitleClassicInitiate => 'Новичок классики';

  @override
  String get achDescClassicInitiate => 'Завершите 10 игр в классическом режиме';

  @override
  String get achTitleClassicVeteran => 'Ветеран классики';

  @override
  String get achDescClassicVeteran => 'Завершите 100 игр в классическом режиме';

  @override
  String get achTitleClassic1000 => 'Знаток классики';

  @override
  String get achDescClassic1000 => 'Наберите 1 000 в классическом режиме';

  @override
  String get achTitleClassic5000 => 'Маэстро классики';

  @override
  String get achDescClassic5000 => 'Наберите 5 000 в классическом режиме';

  @override
  String get achTitleZenInitiate => 'Новичок дзена';

  @override
  String get achDescZenInitiate => 'Завершите 10 игр в режиме «Дзен»';

  @override
  String get achTitleZenGarden => 'Сад дзен';

  @override
  String get achDescZenGarden => 'Наберите 500 в режиме «Дзен»';

  @override
  String get achTitleZenMaster => 'Мастер дзена';

  @override
  String get achDescZenMaster => 'Наберите 5 000 в режиме «Дзен»';

  @override
  String get achTitleSpeedInitiate => 'Жажда скорости';

  @override
  String get achDescSpeedInitiate => 'Завершите 10 игр «Скоростного вызова»';

  @override
  String get achTitleSpeedrunner => 'Спидраннер';

  @override
  String get achDescSpeedrunner => 'Наберите 500 в «Скоростном вызове»';

  @override
  String get achTitleLightning => 'Молния';

  @override
  String get achDescLightning => 'Наберите 2 000 в «Скоростном вызове»';

  @override
  String get achTitleMultifoodInitiate => 'Мир еды';

  @override
  String get achDescMultifoodInitiate => 'Завершите 10 игр «Мультиеды»';

  @override
  String get achTitleBuffet => 'Буфет';

  @override
  String get achDescBuffet => 'Наберите 1 000 в «Мультиеде»';

  @override
  String get achTitleSmorgasbord => 'Пир';

  @override
  String get achDescSmorgasbord => 'Наберите 5 000 в «Мультиеде»';

  @override
  String get achTitleSurvivalInitiate => 'Новичок выживания';

  @override
  String get achDescSurvivalInitiate => 'Завершите 10 игр «Выживания»';

  @override
  String get achTitleSurvivalPro => 'Профи выживания';

  @override
  String get achDescSurvivalPro => 'Продержитесь 5 минут в режиме «Выживание»';

  @override
  String get achTitleLastSnakeStanding => 'Последняя змейка';

  @override
  String get achDescLastSnakeStanding => 'Наберите 2 500 в «Выживании»';

  @override
  String get achTitleTimeattackInitiate => 'Атакующий время';

  @override
  String get achDescTimeattackInitiate => 'Завершите 10 игр «На время»';

  @override
  String get achTitleBeatTheClock => 'Обгони часы';

  @override
  String get achDescBeatTheClock =>
      'Продержитесь все 3 минуты режима «На время»';

  @override
  String get achTitleTimeattackMaster => 'Мастер режима «На время»';

  @override
  String get achDescTimeattackMaster => 'Наберите 3 000 в режиме «На время»';

  @override
  String get achTitleComboStarter => 'Начинающий комбо';

  @override
  String get achDescComboStarter => 'Сделайте комбо 5x за одну игру';

  @override
  String get achTitleComboMaster => 'Мастер комбо';

  @override
  String get achDescComboMaster => 'Сделайте комбо 10x за одну игру';

  @override
  String get achTitleComboPro => 'Профи комбо';

  @override
  String get achDescComboPro => 'Сделайте комбо 20x за одну игру';

  @override
  String get achTitleComboGod => 'Бог комбо';

  @override
  String get achDescComboGod => 'Сделайте комбо 50x за одну игру';

  @override
  String get achTitleComboLegend => 'Легенда комбо';

  @override
  String get achDescComboLegend => 'Сделайте комбо 100x за одну игру';

  @override
  String get achTitleGrowingSnake => 'Растущая змейка';

  @override
  String get achDescGrowingSnake => 'Вырастите змейку до длины 20';

  @override
  String get achTitleBigSnake => 'Большая змейка';

  @override
  String get achDescBigSnake => 'Вырастите змейку до длины 50';

  @override
  String get achTitleHugeSnake => 'Огромная змейка';

  @override
  String get achDescHugeSnake => 'Вырастите змейку до длины 100';

  @override
  String get achTitleMassiveSnake => 'Гигантская змейка';

  @override
  String get achDescMassiveSnake => 'Вырастите змейку до длины 200';

  @override
  String get achTitleAnaconda => 'Анаконда';

  @override
  String get achDescAnaconda => 'Вырастите змейку до длины 500';

  @override
  String get achTitleFirstPowerUp => 'Усиление!';

  @override
  String get achDescFirstPowerUp => 'Соберите своё первое усиление';

  @override
  String get achTitlePowerPlayer => 'Игрок силы';

  @override
  String get achDescPowerPlayer => 'Соберите 10 усилений за всё время';

  @override
  String get achTitlePowerHungry => 'Жаждущий силы';

  @override
  String get achDescPowerHungry => 'Соберите 50 усилений за всё время';

  @override
  String get achTitlePowerAddict => 'Зависимый от силы';

  @override
  String get achDescPowerAddict => 'Соберите 200 усилений за всё время';

  @override
  String get achTitlePowerMaster => 'Мастер силы';

  @override
  String get achDescPowerMaster => 'Соберите 1 000 усилений за всё время';

  @override
  String get achTitleVarietyPack => 'Полный набор';

  @override
  String get achDescVarietyPack =>
      'Соберите каждое из 4 усилений хотя бы по разу';

  @override
  String get achTitleSpeedDemon => 'Демон скорости';

  @override
  String get achDescSpeedDemon => 'Соберите 25 усилений «Ускорение»';

  @override
  String get achTitleImmortalStreak => 'Бессмертная серия';

  @override
  String get achDescImmortalStreak => 'Соберите 25 усилений «Неуязвимость»';

  @override
  String get achTitleSpecialDiet => 'Особая диета';

  @override
  String get achDescSpecialDiet => 'Съешьте 50 особой еды за всё время';

  @override
  String get achTitleBonusHunter => 'Охотник за бонусами';

  @override
  String get achDescBonusHunter => 'Съешьте 100 бонусной еды за всё время';

  @override
  String get achTitleUntouchable5 => 'Неприкасаемый';

  @override
  String get achDescUntouchable5 =>
      'Завершите 5 идеальных игр (без столкновений, 30 с+)';

  @override
  String get achTitleUntouchable20 => 'Безупречный';

  @override
  String get achDescUntouchable20 => 'Завершите 20 идеальных игр';

  @override
  String get achTitleUntouchable50 => 'Легенда без единой ошибки';

  @override
  String get achDescUntouchable50 => 'Завершите 50 идеальных игр';

  @override
  String get achTitleHotStreak => 'Горячая серия';

  @override
  String get achDescHotStreak =>
      '5 игр подряд со счётом >0 и длительностью 30 с+';

  @override
  String get achTitleOnFire => 'В ударе';

  @override
  String get achDescOnFire => 'Серия из 10 игр (каждая 30 с+)';

  @override
  String get achTitleUnstoppable => 'Неудержимый';

  @override
  String get achDescUnstoppable => 'Серия из 25 игр (каждая 30 с+)';

  @override
  String get achTitleDailyThree => 'Ежедневный игрок';

  @override
  String get achDescDailyThree => 'Играйте 3 дня подряд';

  @override
  String get achTitleWeekWarrior => 'Воин недели';

  @override
  String get achDescWeekWarrior => 'Играйте 7 дней подряд';

  @override
  String get achTitleVelocity => 'Скорость';

  @override
  String get achDescVelocity => 'Достигните 15-го игрового уровня за одну игру';

  @override
  String get achTitleMachSpeed => 'Скорость Маха';

  @override
  String get achDescMachSpeed =>
      'Достигните 20-го игрового уровня за одну игру';

  @override
  String get achTitleCosmicSnake => 'Космическая змейка';

  @override
  String get achDescCosmicSnake =>
      'Достигните 25-го игрового уровня за одну игру';

  @override
  String get achTitleModeExplorer => 'Исследователь режимов';

  @override
  String get achDescModeExplorer =>
      'Сыграйте хотя бы одну игру в 3 разных режимах';

  @override
  String get achTitleAllModePlayer => 'Игрок всех режимов';

  @override
  String get achDescAllModePlayer =>
      'Сыграйте хотя бы одну игру в каждом режиме (8 режимов)';

  @override
  String get achTitleNightOwl => 'Сова';

  @override
  String get achDescNightOwl => 'Завершите игру между полуночью и 5 утра';

  @override
  String get achTitleEarlyBird => 'Жаворонок';

  @override
  String get achDescEarlyBird => 'Завершите игру между 5 и 8 утра';

  @override
  String get achTitleWeekendWarrior => 'Воин выходных';

  @override
  String get achDescWeekendWarrior => 'Завершите 10 игр в выходные';

  @override
  String get ppuMegaSpeedBoost => 'Мега-ускорение';

  @override
  String get ppuMegaInvincibility => 'Мега-неуязвимость';

  @override
  String get ppuMegaScoreMultiplier => 'Мега-множитель очков';

  @override
  String get ppuMegaSlowMotion => 'Мега-замедление';

  @override
  String get ppuTeleport => 'Телепорт';

  @override
  String get ppuSizeReducer => 'Уменьшитель размера';

  @override
  String get ppuScoreShield => 'Щит очков';

  @override
  String get ppuComboMultiplier => 'Множитель комбо';

  @override
  String get ppuTimeWarp => 'Искажение времени';

  @override
  String get ppuMagneticFood => 'Магнитная еда';

  @override
  String get ppuGhostMode => 'Режим призрака';

  @override
  String get ppuDoubleTrouble => 'Двойная беда';

  @override
  String get ppuLuckyCharm => 'Талисман удачи';

  @override
  String get ppuPowerSurge => 'Всплеск силы';

  @override
  String get bundleMegaPack => 'Мега-набор силы';

  @override
  String get bundleMegaPackDesc => 'Улучшенные версии классических усилений';

  @override
  String get skinClassic => 'Классическая';

  @override
  String get skinGolden => 'Золотая змейка';

  @override
  String get skinRainbow => 'Радужная змейка';

  @override
  String get skinGalaxy => 'Галактическая змейка';

  @override
  String get skinDragon => 'Змейка-дракон';

  @override
  String get skinElectric => 'Электрическая змейка';

  @override
  String get skinFire => 'Огненная змейка';

  @override
  String get skinIce => 'Ледяная змейка';

  @override
  String get skinShadow => 'Теневая змейка';

  @override
  String get skinNeon => 'Неоновая змейка';

  @override
  String get skinCrystal => 'Хрустальная змейка';

  @override
  String get skinCosmic => 'Космическая змейка';

  @override
  String get skinClassicDesc => 'Оригинальный облик змейки';

  @override
  String get skinGoldenDesc =>
      'Сверкающая золотая змейка, блестящая при каждом движении';

  @override
  String get skinRainbowDesc =>
      'Разноцветная змейка, переливающаяся цветами радуги';

  @override
  String get skinGalaxyDesc => 'Космическая змейка со звёздными узорами';

  @override
  String get skinDragonDesc =>
      'Грозная змейка в драконьей чешуе с мистической силой';

  @override
  String get skinElectricDesc => 'Потрескивает электрической энергией';

  @override
  String get skinFireDesc => 'Пылает огненными узорами';

  @override
  String get skinIceDesc => 'Замёрзшая красота с кристальными эффектами';

  @override
  String get skinShadowDesc => 'Тёмная и загадочная теневая змейка';

  @override
  String get skinNeonDesc => 'Светится неоновыми огнями в стиле киберпанк';

  @override
  String get skinCrystalDesc =>
      'Полупрозрачная хрустальная змейка с призматическими эффектами';

  @override
  String get skinCosmicDesc => 'Змейка из звёздной пыли и космической материи';

  @override
  String get trailNone => 'Без следа';

  @override
  String get trailParticle => 'След из частиц';

  @override
  String get trailGlow => 'Светящийся след';

  @override
  String get trailRainbow => 'Радужный след';

  @override
  String get trailFire => 'Огненный след';

  @override
  String get trailElectric => 'Электрический след';

  @override
  String get trailStar => 'Звёздный след';

  @override
  String get trailCosmic => 'Космический след';

  @override
  String get trailNeon => 'Неоновый след';

  @override
  String get trailShadow => 'Теневой след';

  @override
  String get trailCrystal => 'Хрустальный след';

  @override
  String get trailDragon => 'Драконий след';

  @override
  String get trailNoneDesc => 'Чистая змейка без эффектов следа';

  @override
  String get trailParticleDesc => 'Оставляет след из сверкающих частиц';

  @override
  String get trailGlowDesc => 'Светящийся след, тающий позади змейки';

  @override
  String get trailRainbowDesc => 'Разноцветный радужный след';

  @override
  String get trailFireDesc => 'Пылающий огненный след с угольками';

  @override
  String get trailElectricDesc =>
      'Потрескивающий электрический след с молниями';

  @override
  String get trailStarDesc => 'Мерцающие звёзды следуют по пути змейки';

  @override
  String get trailCosmicDesc => 'Эффекты космической пыли и туманности';

  @override
  String get trailNeonDesc => 'Яркое неоновое свечение в стиле киберпанк';

  @override
  String get trailShadowDesc => 'Тёмный теневой след с дымкой';

  @override
  String get trailCrystalDesc => 'Тающие кристальные осколки';

  @override
  String get trailDragonDesc => 'Мистический след драконьего дыхания';

  @override
  String get coinPackSmall => 'Стартовый набор';

  @override
  String get coinPackMedium => 'Выгодный набор';

  @override
  String get coinPackLarge => 'Премиум-набор';

  @override
  String get coinPackMega => 'Абсолютный набор';

  @override
  String coinsAmount(Object coins) {
    return '$coins монет';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus бонусом';
  }

  @override
  String get boardSmall => 'Маленькое';

  @override
  String get boardClassic => 'Классическое';

  @override
  String get boardLarge => 'Большое';

  @override
  String get boardHuge => 'Огромное';

  @override
  String get boardEpic => 'Эпическое';

  @override
  String get boardMassive => 'Гигантское';

  @override
  String get boardUltimate => 'Абсолютное';

  @override
  String get boardSmallDesc => 'Быстрые игры, тесные пространства';

  @override
  String get boardClassicDesc => 'Оригинальный опыт «Змейки»';

  @override
  String get boardLargeDesc => 'Больше места для роста';

  @override
  String get boardHugeDesc => 'Максимум вызова и пространства';

  @override
  String get boardEpicDesc => 'Большое поле для опытных игроков';

  @override
  String get boardMassiveDesc => 'Громадное поле для эпичных игр';

  @override
  String get boardUltimateDesc => 'Самое большое возможное поле';

  @override
  String get crashLabelSkip => 'Пропустить';

  @override
  String get crashLabelUntilTap => 'До касания';

  @override
  String get tgmClassic => 'Классика';

  @override
  String get tgmSpeedRun => 'Скоростной забег';

  @override
  String get tgmSurvival => 'Выживание';

  @override
  String get tgmNoWalls => 'Без стен';

  @override
  String get tgmPowerUpMadness => 'Безумие усилений';

  @override
  String get tgmPerfectGame => 'Идеальная игра';

  @override
  String get tgmClassicDesc => 'Стандартные правила «Змейки»';

  @override
  String get tgmSpeedRunDesc => 'Скорость игры быстро растёт';

  @override
  String get tgmSurvivalDesc => 'Продержитесь как можно дольше';

  @override
  String get tgmNoWallsDesc => 'Змейка проходит сквозь края экрана';

  @override
  String get tgmPowerUpMadnessDesc => 'Усиления появляются часто';

  @override
  String get tgmPerfectGameDesc =>
      'Ошибки запрещены — одно столкновение завершает игру';

  @override
  String get ttDaily => 'Ежедневный вызов';

  @override
  String get ttWeekly => 'Еженедельный турнир';

  @override
  String get ttSpecial => 'Особое событие';

  @override
  String get tsUpcoming => 'Скоро';

  @override
  String get tsActive => 'Идёт';

  @override
  String get tsEnded => 'Завершён';

  @override
  String get cdEasy => 'Легко';

  @override
  String get cdMedium => 'Средне';

  @override
  String get cdHard => 'Сложно';

  @override
  String get usOnline => 'В сети';

  @override
  String get usOffline => 'Не в сети';

  @override
  String get usPlaying => 'Играет';

  @override
  String get bprXpBoost => 'Буст опыта';

  @override
  String get bprCoins => 'Монеты';

  @override
  String get bprTheme => 'Тема';

  @override
  String get bprSkin => 'Скин змейки';

  @override
  String get bprTrail => 'Эффект следа';

  @override
  String get bprPowerUp => 'Усиление';

  @override
  String get bprTournamentEntry => 'Входной билет на турнир';

  @override
  String get bprTitle => 'Титул игрока';

  @override
  String get bprAvatar => 'Аватар';

  @override
  String get bprSpecial => 'Особая награда';

  @override
  String get bprnStarDust => 'Звёздная пыль';

  @override
  String get bprnEnergyPack => 'Энергетический набор';

  @override
  String get bprnBronzeEntry => 'Бронзовый билет';

  @override
  String get bprnSilverEntry => 'Серебряный билет';

  @override
  String get bprnStargazer => 'Звездочёт';

  @override
  String get bprnVoyager => 'Странник';

  @override
  String get bprnNebulaTheme => 'Тема «Туманность»';

  @override
  String get bprnStardustTrail => 'След звёздной пыли';

  @override
  String get bprnLegendaryCrate => 'Легендарный сундук';

  @override
  String get bprnMegaXp => 'Мега-опыт';

  @override
  String get bprnCosmicCharge => 'Космический заряд';

  @override
  String get bprnNovaBurst => 'Вспышка новой';

  @override
  String get bprnGalaxySkin => 'Скин «Галактика»';

  @override
  String get bprnCrystalSerpent => 'Хрустальный змей';

  @override
  String get bprnPlasmaWake => 'Плазменный шлейф';

  @override
  String get bprnCosmicAura => 'Космическая аура';

  @override
  String get bprnCyberpunkTheme => 'Тема «Киберпанк»';

  @override
  String get bprnCrystalTheme => 'Тема «Кристалл»';

  @override
  String get bprnSeasonTrophy => 'Трофей сезона';

  @override
  String get bprnCosmicCrown => 'Космическая корона';

  @override
  String get bprnCosmicLegend => 'Космическая легенда';

  @override
  String get bprnStarCommander => 'Звёздный командир';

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
    return 'Бесплатная награда: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Эксклюзивная премиум-награда: $type';
  }

  @override
  String get insHowToPlay => 'КАК ИГРАТЬ';

  @override
  String get insObjective => 'ЦЕЛЬ';

  @override
  String get insObjectiveBody =>
      'Ешь, чтобы расти. Стена или собственное тело заканчивают забег, а змейка ускоряется, чем дольше ты держишься.';

  @override
  String get insControls => 'УПРАВЛЕНИЕ';

  @override
  String get insSwipeUp => 'Свайп вверх ↑';

  @override
  String get insSwipeUpDesc => 'Двигает змейку вверх';

  @override
  String get insSwipeDown => 'Свайп вниз ↓';

  @override
  String get insSwipeDownDesc => 'Двигает змейку вниз';

  @override
  String get insSwipeLeft => 'Свайп влево ←';

  @override
  String get insSwipeLeftDesc => 'Двигает змейку влево';

  @override
  String get insSwipeRight => 'Свайп вправо →';

  @override
  String get insSwipeRightDesc => 'Двигает змейку вправо';

  @override
  String get insArrowKeys => 'Стрелки';

  @override
  String get insArrowKeysDesc => 'Сменить направление';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Сменить направление';

  @override
  String get insSpacebar => 'Пробел';

  @override
  String get insSpacebarDesc => 'Пауза/продолжение игры';

  @override
  String get insFoodTypes => 'ВИДЫ ЕДЫ';

  @override
  String get insNormalFood => 'Обычная еда';

  @override
  String get insBonusFood => 'Бонусная еда';

  @override
  String get insSpecialFood => 'Особая еда';

  @override
  String get insRules => 'ПРАВИЛА';

  @override
  String get insRule1 => 'Ешь, чтобы расти и набирать очки.';

  @override
  String get insRule2 => 'Змейка ускоряется, когда растёт и повышает уровень.';

  @override
  String get insRule3 => 'Удар о стену или собственное тело заканчивает забег.';

  @override
  String get insRule4 => 'Никаких разворотов: повернуть назад в себя нельзя.';

  @override
  String get insRule5 =>
      'Разбился? ОЖИВИТЬ на экране конца игры вернёт тебя: посмотри короткую рекламу или заплати монетами, пока не кончилось время.';

  @override
  String get insProTips => 'СОВЕТЫ ПРО';

  @override
  String get insTip1 => 'В начале держись у стен, а центр оставь свободным.';

  @override
  String get insTip2 => 'Думай на два поворота вперёд, а не на один.';

  @override
  String get insTip3 => 'Используй Замедление, чтобы выбраться из тесных мест.';

  @override
  String get insTip4 => 'Ешь без пауз: комбо ×3 утраивает каждую еду.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Получено $coins монет и $xp опыта!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Получено $coins монет!';
  }

  @override
  String get dchWatchTo2x => 'СМОТРЕТЬ ЗА 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Удвоено! +$coins бонусных монет!';
  }

  @override
  String get dchAllCompleteTitle => 'Все вызовы выполнены!';

  @override
  String get dchBonusClaimed => 'Бонусная награда получена';

  @override
  String get dchBonusPending => 'Бонус ждёт — заберите любой вызов';

  @override
  String get dchCheckBack => 'Загляните позже за новыми ежедневными вызовами!';

  @override
  String get dchAbout => 'О ежедневных вызовах';

  @override
  String get dchAbout1 => 'Новые вызовы каждый день в полночь';

  @override
  String get dchAbout2 => 'Выполняйте вызовы и зарабатывайте монеты';

  @override
  String get dchAbout3 => 'Получайте опыт и повышайте уровень профиля';

  @override
  String get dchAbout4 => 'Выполните все 3 и получите бонусную награду!';

  @override
  String get dchAllBonusTitle => 'Бонус за все вызовы';

  @override
  String get dchAllBonusDesc => 'Выполнены все ежедневные вызовы за сегодня.';

  @override
  String get wqNoQuests =>
      'Еженедельных заданий пока нет — загляните в понедельник';

  @override
  String get wqTitle => 'Еженедельные задания';

  @override
  String get rvNotFound => 'Повтор не найден';

  @override
  String get rvLoadFailed => 'Не удалось загрузить повтор';

  @override
  String get rvLoadingTitle => 'Загрузка повтора...';

  @override
  String get rvLoading => 'Загрузка повтора...';

  @override
  String get rvGoBack => 'Назад';

  @override
  String get rvScore => 'Очки';

  @override
  String get rvLevel => 'Уровень';

  @override
  String get rvFrame => 'Кадр';

  @override
  String get rvTime => 'Время';

  @override
  String get rvNoFrameData => 'Нет данных кадров';

  @override
  String get rvSpeedLabel => 'Скорость: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Съедена еда: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Подобрано усиление: $type';
  }

  @override
  String get unEmpty => 'Имя пользователя не может быть пустым';

  @override
  String get unSetFailed => 'Не удалось установить имя пользователя';

  @override
  String get unPickTitle => 'Выберите имя пользователя';

  @override
  String get unPickBody =>
      'Под этим именем вы будете в таблице лидеров. Мы подобрали вам одно — оставьте или измените.';

  @override
  String get unLabel => 'Имя пользователя';

  @override
  String get unSaving => 'СОХРАНЕНИЕ...';

  @override
  String get unContinue => 'ПРОДОЛЖИТЬ';

  @override
  String get unChangeAnytime =>
      'Вы можете изменить его в любой момент в настройках.';

  @override
  String unMinLength(Object min) {
    return 'Имя пользователя должно содержать не менее $min символов';
  }

  @override
  String unMaxLength(Object max) {
    return 'Имя пользователя должно содержать не более $max символов';
  }

  @override
  String get unPattern =>
      'Имя должно начинаться с буквы и содержать только буквы, цифры и подчёркивания';

  @override
  String get unReserved => 'Это имя пользователя зарезервировано и недоступно';

  @override
  String get unTaken => 'Это имя пользователя уже занято';

  @override
  String get unUpdateFailed => 'Не удалось обновить имя пользователя';

  @override
  String pcVersionLine(Object version) {
    return 'Версия $version · ознакомьтесь и примите, чтобы продолжить';
  }

  @override
  String get pcTabPrivacy => 'Политика конфиденциальности';

  @override
  String get pcTabTerms => 'Условия использования';

  @override
  String get pcAgree =>
      'Я прочитал(а) и принимаю обновлённые Политику конфиденциальности и Условия использования';

  @override
  String get pcContinue => 'Продолжить';

  @override
  String lgAvailableAt(Object url) {
    return 'Документ доступен по адресу $url.';
  }

  @override
  String get lgUnavailable => 'Документ сейчас недоступен. Попробуйте позже.';

  @override
  String get auTitle => 'Зарегистрируйтесь для покупок';

  @override
  String get auBody =>
      'Гостевые аккаунты могут играть и сохранять прогресс локально, но не могут покупать предметы и оформлять подписку. Привяжите аккаунт, чтобы открыть покупки — ваши монеты, косметика и рекорды останутся с вами.';

  @override
  String get auSignInTitle => 'Сохрани прогресс';

  @override
  String get auSignInBody =>
      'Привяжи аккаунт, чтобы сохранить монеты, оформление и рекорды и играть на любом устройстве. Ничего из того, что есть сейчас, не пропадёт.';

  @override
  String get auApple => 'Продолжить с Apple';

  @override
  String get auAppleSub =>
      'Войдите с Apple ID. Ваш адрес почты может остаться скрытым.';

  @override
  String get auGoogle => 'Продолжить с Google';

  @override
  String get auGoogleSub =>
      'Самый быстрый способ. Войдите через аккаунт Google.';

  @override
  String get auLinked =>
      'Аккаунт привязан. Теперь вы можете совершать покупки.';

  @override
  String get auEmail => 'Создать аккаунт с почтой';

  @override
  String get auEmailSub =>
      'Любая почта и пароль на ваш выбор. Восстановление на любом устройстве.';

  @override
  String get auNotNow => 'Не сейчас';

  @override
  String get auErrCredentialInUse =>
      'Эти данные уже привязаны к другому аккаунту. Попробуйте войти через них.';

  @override
  String get auErrAlreadyLinked => 'Этот аккаунт уже привязан.';

  @override
  String get auErrRequiresRecentLogin =>
      'В целях безопасности войдите заново перед привязкой.';

  @override
  String get auErrNetwork => 'Ошибка сети. Проверьте подключение.';

  @override
  String get auErrGeneric => 'Не удалось привязать. Попробуйте ещё раз.';

  @override
  String get sroSettingUpTitle => 'Настройка вашего аккаунта…';

  @override
  String get sroSettingUpBody =>
      'Готовим всё к вашей первой сессии. Это происходит только один раз.';

  @override
  String get sroLoadingTitle => 'Загрузка ваших прежних данных…';

  @override
  String get sroLoadingBody =>
      'Получаем вашу статистику, достижения, монеты и разблокировки из облака.';

  @override
  String get sroRestoringTitle => 'Восстановление прогресса…';

  @override
  String get sroRestoringBody =>
      'Применяем всё на этом устройстве. Не закрывайте приложение.';

  @override
  String get sroDoneTitle => 'Готово!';

  @override
  String get sroDoneBody => 'Ваш прогресс восстановлен.';

  @override
  String get sroFailedTitle => 'Не удалось восстановить данные';

  @override
  String get sroFailedBody =>
      'Сейчас не удалось связаться с облаком. Проверьте интернет и попробуйте снова. Можно продолжить без восстановления — мы повторим попытку при следующем запуске.';

  @override
  String get sroTryAgain => 'Повторить';

  @override
  String get sroContinueAnyway => 'Продолжить всё равно';

  @override
  String get ssiOfflinePending =>
      'Офлайн - изменения синхронизируются при подключении';

  @override
  String get ssiSyncing => 'Синхронизация...';

  @override
  String get ssiAllSynced => 'Все данные синхронизированы';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента не синхронизировалось',
      many: '$count элементов не синхронизировались',
      few: '$count элемента не синхронизировались',
      one: '$count элемент не синхронизировался',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента ждёт синхронизации',
      many: '$count элементов ждут синхронизации',
      few: '$count элемента ждут синхронизации',
      one: '$count элемент ждёт синхронизации',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Офлайн';

  @override
  String get rvoLoadingAd => 'Загрузка рекламы…';

  @override
  String get tbTimesUp => 'ВРЕМЯ ВЫШЛО!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Продолжить · $seconds с';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Смотреть рекламу — +$seconds с';
  }

  @override
  String get tbEndRun => 'Завершить забег';

  @override
  String get dbTitle => 'Ежедневный бонус';

  @override
  String get dbClaimToday => 'Заберите свою ежедневную награду!';

  @override
  String get dbComeBack => 'Возвращайтесь завтра!';

  @override
  String dbDayChip(Object day) {
    return 'Д$day';
  }

  @override
  String get dbTodaysReward => 'Награда за сегодня';

  @override
  String get dbAlreadyClaimed => 'Сегодня уже получено';

  @override
  String get dbClaim => 'ЗАБРАТЬ НАГРАДУ';

  @override
  String get dbClaim2x => 'ЗАБРАТЬ 2× — СМОТРЕТЬ РЕКЛАМУ';

  @override
  String get npPrimerTitle => 'Не пропустите!';

  @override
  String get npPrimerBody =>
      'Мы шлём лишь пару уведомлений в день — напоминание о ежедневном вызове и особые события.\n\nБез спама, обещаем. 🐍';

  @override
  String get npMaybeLater => 'Может, позже';

  @override
  String get npAllSet => '🎉 Всё готово!';

  @override
  String get npTurnOn => 'Включить';

  @override
  String get npSoftTitle => 'Хотите быть в курсе?';

  @override
  String get npSoftBody =>
      'Включите уведомления, и мы напомним о ежедневных вызовах и сериях — а ещё о важном: БЕСПЛАТНЫХ раздачах Premium и особых событиях.\n\nВсего пара в день, без спама. 🐍';

  @override
  String get npNotNow => 'Не сейчас';

  @override
  String get npEnable => 'Включить уведомления';

  @override
  String get aroUnlocked => 'ДОСТИЖЕНИЕ ОТКРЫТО';

  @override
  String get aroTapToContinue => 'Нажмите, чтобы продолжить';

  @override
  String get aroSkip => 'ПРОПУСТИТЬ';

  @override
  String aroSkipCount(Object count) {
    return 'ПРОПУСТИТЬ ($count)';
  }

  @override
  String get luLevelUp => 'НОВЫЙ УРОВЕНЬ!';

  @override
  String luReached(Object level) {
    return 'Вы достигли уровня $level';
  }

  @override
  String get luNice => 'КЛАСС';

  @override
  String get cfTapContinue => 'Нажмите в любом месте, чтобы продолжить';

  @override
  String get cfTapSkip => 'Нажмите в любом месте, чтобы пропустить';

  @override
  String get xgTitle => 'Выйти из игры?';

  @override
  String get xgBody =>
      'Вы уверены, что хотите выйти? Текущий прогресс будет потерян.';

  @override
  String get xgExit => 'Выйти';

  @override
  String get rgTitle => 'Начать заново?';

  @override
  String get rgBody =>
      'Вы уверены, что хотите начать заново? Текущий забег будет потерян.';

  @override
  String get rgRestart => 'Заново';

  @override
  String get ccTitle => 'Как вы хотите играть?';

  @override
  String get ccBody =>
      'Выберите вариант — его можно сменить в Настройках → Управление.';

  @override
  String get ccSwipe => 'Свайпы';

  @override
  String get ccSwipeSub => 'Свайпайте в любом месте поля для поворота.';

  @override
  String get ccDpad => 'Кнопки D-Pad';

  @override
  String get ccDpadSub => 'Экранные кнопки направлений.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins монет добавлено в ваш кошелёк!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Смотреть рекламу — +$coins монет';
  }

  @override
  String get rcNoAd => 'Сейчас нет доступной рекламы';

  @override
  String get raOptIn => 'По желанию — смотрите и зарабатывайте';

  @override
  String get compassSemantics => 'Индикатор направления свайпа';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Ежедневный бонус удвоен — +$coins бонусных монет!';
  }

  @override
  String get nsNewNotification => 'У вас новое уведомление';

  @override
  String get nsAchievementUnlocked => '🏆 Достижение открыто!';

  @override
  String get nsDailyReminderTitle => '🐍 Пора сыграть в Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Выполните ежедневный вызов и поднимитесь в таблице лидеров!';

  @override
  String get mpErrMatchmaking => 'Подбор матча не удался. Попробуйте ещё раз.';

  @override
  String get mpErrCreateFailed => 'Не удалось создать игру';

  @override
  String get mpErrJoinFailed =>
      'Не удалось присоединиться. Игра заполнена или не существует.';

  @override
  String get mpErrReadyFailed => 'Не удалось обновить статус готовности';

  @override
  String get mpErrStartFailed => 'Не удалось начать игру';

  @override
  String get mpErrStartTimeout =>
      'Время запуска игры истекло. Попробуйте ещё раз.';

  @override
  String get mpErrReconnectFailed => 'Не удалось переподключиться к матчу.';

  @override
  String get mpErrConnectionLost =>
      'Связь потеряна — матч не удалось возобновить.';

  @override
  String get mpErrMatchEndedAway => 'Матч завершился, пока вас не было.';

  @override
  String get mpErrWaitingReady => 'Ожидание готовности всех игроков';

  @override
  String get mpErrOnlyHost => 'Только хост может начать игру';

  @override
  String get mpErrSessionExpired =>
      'Игровая сессия истекла. Создайте новую игру';

  @override
  String get mpErrAlreadyStarted => 'Эта игра уже началась';

  @override
  String get mpErrNeedTwoPlayers => 'Для матча нужно ровно 2 игрока';

  @override
  String get mpErrSignIn => 'Войдите, чтобы играть в мультиплеер';

  @override
  String get mpErrReconnectExpired => 'Время переподключения истекло';

  @override
  String get mpErrCheckInternet => 'Связь потеряна. Проверьте интернет';

  @override
  String get mpErrUnableJoin =>
      'Не удалось войти в комнату. Попробуйте ещё раз';

  @override
  String get mpErrGeneric => 'Что-то пошло не так. Попробуйте ещё раз';

  @override
  String stDurSeconds(Object s) {
    return '$s с';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m мин';
  }

  @override
  String stDurHours(Object h) {
    return '$h ч';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m мин $s с';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h ч $m мин';
  }

  @override
  String wqClaimable(Object count) {
    return '$count можно забрать';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins монет, +$xp опыта пропуска';
  }

  @override
  String get insPoints10 => '10 очков';

  @override
  String get insPoints25 => '25 очков';

  @override
  String get insPoints50 => '50 очков';

  @override
  String get unRules =>
      '• 3–20 символов\n• Должно начинаться с буквы\n• Только буквы, цифры и подчёркивания';

  @override
  String get dcTitleScoreEasy => 'Счёт новичка';

  @override
  String get dcTitleScoreMedium => 'Умелый игрок';

  @override
  String get dcTitleScoreHard => 'Мастер очков';

  @override
  String get dcTitleFoodEasy => 'Голодная змейка';

  @override
  String get dcTitleFoodMedium => 'Режим пира';

  @override
  String get dcTitleFoodHard => 'Ненасытный';

  @override
  String get dcTitleSurvivalEasy => 'Выживший';

  @override
  String get dcTitleSurvivalMedium => 'Выносливость';

  @override
  String get dcTitleSurvivalHard => 'Бессмертный';

  @override
  String get dcTitleGamesEasy => 'Казуальный игрок';

  @override
  String get dcTitleGamesMedium => 'Преданный';

  @override
  String get dcTitleGamesHard => 'Зависимый от змейки';

  @override
  String get dcTitleModeEasy => 'Любитель классики';

  @override
  String get dcTitleModeMedium => 'Мастер дзена';

  @override
  String get dcTitleModeHard => 'Демон скорости';

  @override
  String dcDescScore(Object target) {
    return 'Наберите не менее $target очков за одну игру';
  }

  @override
  String dcDescFood(Object target) {
    return 'Съешьте сегодня $target единиц еды';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Продержитесь $target секунд за одну игру';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Сыграйте сегодня $target игры',
      many: 'Сыграйте сегодня $target игр',
      few: 'Сыграйте сегодня $target игры',
      one: 'Сыграйте сегодня $target игру',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'добавлены к твоим монетам · играй дальше';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Сыграйте $target игры в режиме «$mode»',
      many: 'Сыграйте $target игр в режиме «$mode»',
      few: 'Сыграйте $target игры в режиме «$mode»',
      one: 'Сыграйте $target игру в режиме «$mode»',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Недельная разминка';

  @override
  String get wqTitleScoreMedium => 'Острые рефлексы';

  @override
  String get wqTitleScoreHard => 'Чемпион очков';

  @override
  String get wqTitleFoodEasy => 'Недельный перекус';

  @override
  String get wqTitleFoodMedium => 'Прожорливый';

  @override
  String get wqTitleFoodHard => 'Бездонный';

  @override
  String get wqTitleGamesEasy => 'Пять за неделю';

  @override
  String get wqTitleGamesMedium => 'Дело привычки';

  @override
  String get wqTitleGamesHard => 'Марафонец';

  @override
  String get wqTitleSurvivalEasy => 'Двухминутный заплыв';

  @override
  String get wqTitleSurvivalMedium => 'Пятиминутный заплыв';

  @override
  String get wqTitleSurvivalHard => 'Десятиминутный заплыв';

  @override
  String get wqTitleTournament => 'Завсегдатай турниров';

  @override
  String get wqTitleDailyEasy => 'Ежедневный исполнитель';

  @override
  String get wqTitleDailyMedium => 'Ежедневный знаток';

  @override
  String wqDescScore(Object target) {
    return 'Наберите $target за одну игру';
  }

  @override
  String wqDescFood(Object target) {
    return 'Съешьте $target единиц еды за неделю';
  }

  @override
  String wqDescGames(Object target) {
    return 'Сыграйте $target игр за неделю';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Продержитесь $target с за одну игру';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Сыграйте $target турнирной игры',
      many: 'Сыграйте $target турнирных игр',
      few: 'Сыграйте $target турнирные игры',
      one: 'Сыграйте $target турнирную игру',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Выполните $target ежедневных вызовов за неделю';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Ежедневный вызов - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Еженедельный чемпионат - неделя $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Месячное Гран-при - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Сразитесь за лучший счёт в сегодняшнем 24-часовом вызове! Лучшие получают монеты и славу.';

  @override
  String get tnDescWeekly =>
      'Главная битва недели! Соревнуйтесь с сильнейшими за крупные награды.';

  @override
  String get tnDescMonthly =>
      'Крупнейший турнир месяца! Докажите, что вы — истинный мастер «Змейки».';

  @override
  String tnRewardRank(Object rank) {
    return 'Место $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Награда монетами за место $rank';
  }

  @override
  String get achTitleScore1500 => 'Разгон';

  @override
  String get achDescScore1500 => 'Наберите 1 500 очков за одну игру';

  @override
  String get achTitleScore3000 => 'В ударе';

  @override
  String get achDescScore3000 => 'Наберите 3 000 очков за одну игру';

  @override
  String get achTitleScore7500 => 'Неумолимый';

  @override
  String get achDescScore7500 => 'Наберите 7 500 очков за одну игру';

  @override
  String get achTitleScore15000 => 'Верховный охотник';

  @override
  String get achDescScore15000 => 'Наберите 15 000 очков за одну игру';

  @override
  String get achTitleScore35000 => 'Машинный разум';

  @override
  String get achDescScore35000 => 'Наберите 35 000 очков за одну игру';

  @override
  String get achTitleScore75000 => 'За гранью смертного';

  @override
  String get achDescScore75000 => 'Наберите 75 000 очков за одну игру';

  @override
  String get achTitleScore250000 => 'Четверть миллиона';

  @override
  String get achDescScore250000 => 'Наберите 250 000 очков за одну игру';

  @override
  String get achTitleBeyondTime => 'Вне времени';

  @override
  String get achDescBeyondTime => 'Продержитесь 45 минут за одну игру';

  @override
  String get achTitleHourbound => 'Целый час';

  @override
  String get achDescHourbound => 'Продержитесь целый час за одну игру';

  @override
  String get achTitleSnakeDevotee => 'Преданный змейке';

  @override
  String get achDescSnakeDevotee => 'Сыграйте 2 500 игр';

  @override
  String get achTitleTenThousandClub => 'Клуб десяти тысяч';

  @override
  String get achDescTenThousandClub => 'Сыграйте 10 000 игр';

  @override
  String get achTitleZenVeteran => 'Ветеран дзена';

  @override
  String get achDescZenVeteran => 'Завершите 100 игр в режиме «Дзен»';

  @override
  String get achTitleSpeedVeteran => 'Ветеран скорости';

  @override
  String get achDescSpeedVeteran => 'Завершите 100 игр «Скоростного вызова»';

  @override
  String get achTitleMultifoodVeteran => 'Ветеран «Мультиеды»';

  @override
  String get achDescMultifoodVeteran => 'Завершите 100 игр «Мультиеды»';

  @override
  String get achTitleTimeattackVeteran => 'Ветеран режима «На время»';

  @override
  String get achDescTimeattackVeteran => 'Завершите 100 игр «На время»';

  @override
  String get achTitleSurvivalVeteran => 'Ветеран выживания';

  @override
  String get achDescSurvivalVeteran => 'Завершите 100 игр «Выживания»';

  @override
  String get achTitlePumInitiate => 'Новичок безумия';

  @override
  String get achDescPumInitiate => 'Завершите 10 игр «Безумия усилений»';

  @override
  String get achTitlePumVeteran => 'Ветеран безумия';

  @override
  String get achDescPumVeteran => 'Завершите 100 игр «Безумия усилений»';

  @override
  String get achTitlePerfectInitiate => 'Пурист';

  @override
  String get achDescPerfectInitiate => 'Завершите 10 «Идеальных игр»';

  @override
  String get achTitlePerfectVeteran => 'Дисциплина';

  @override
  String get achDescPerfectVeteran => 'Завершите 100 «Идеальных игр»';

  @override
  String get achTitleZen10000 => 'Дзен через край';

  @override
  String get achDescZen10000 => 'Наберите 10 000 в режиме «Дзен»';

  @override
  String get achTitleSpeed5000 => 'Размытие';

  @override
  String get achDescSpeed5000 => 'Наберите 5 000 в «Скоростном вызове»';

  @override
  String get achTitleMultifood10000 => 'Бесконечный буфет';

  @override
  String get achDescMultifood10000 => 'Наберите 10 000 в «Мультиеде»';

  @override
  String get achTitleTimeattack5000 => 'Гонка с часами';

  @override
  String get achDescTimeattack5000 => 'Наберите 5 000 в режиме «На время»';

  @override
  String get achTitlePum2000 => 'Полный заряд';

  @override
  String get achDescPum2000 => 'Наберите 2 000 в «Безумии усилений»';

  @override
  String get achTitlePerfect1000 => 'Безупречный забег';

  @override
  String get achDescPerfect1000 => 'Наберите 1 000 в «Идеальной игре»';

  @override
  String get achTitleComboSingularity => 'Сингулярность комбо';

  @override
  String get achDescComboSingularity => 'Сделайте комбо 200x за одну игру';

  @override
  String get achTitleWorldSerpent => 'Мировой змей';

  @override
  String get achDescWorldSerpent => 'Вырастите змейку до длины 750';

  @override
  String get achTitleLightspeed => 'Скорость света';

  @override
  String get achDescLightspeed =>
      'Достигните 30-го игрового уровня за одну игру';

  @override
  String get achTitlePowerOverwhelming => 'Сокрушительная мощь';

  @override
  String get achDescPowerOverwhelming => 'Соберите 5 000 усилений за всё время';

  @override
  String get achTitleGreedIsGood => 'Жадность — это хорошо';

  @override
  String get achDescGreedIsGood => 'Соберите 25 усилений «Множитель очков»';

  @override
  String get achTitleTimeBender => 'Повелитель замедления';

  @override
  String get achDescTimeBender => 'Соберите 25 усилений «Замедление»';

  @override
  String get achTitleGastronome => 'Гастроном';

  @override
  String get achDescGastronome => 'Съешьте 100 000 единиц еды за всё время';

  @override
  String get achTitleLivingLegend => 'Живая легенда';

  @override
  String get achDescLivingLegend => 'Накопите 50 000 000 очков за всё время';

  @override
  String get achTitlePerpetualMotion => 'Вечный двигатель';

  @override
  String get achDescPerpetualMotion => 'Серия из 50 игр (каждая 30 с+)';

  @override
  String get achTitleImmaculate => 'Безукоризненный';

  @override
  String get achDescImmaculate => 'Завершите 100 идеальных игр';

  @override
  String get achTitleFortnightFaithful => 'Верный две недели';

  @override
  String get achDescFortnightFaithful => 'Играйте 14 дней подряд';

  @override
  String get achTitleSteadySnake => 'Стойкая змейка';

  @override
  String get achDescSteadySnake => 'Продержитесь 30+ секунд в 100 играх';

  @override
  String get achTitleMarathonMonth => 'Дух марафона';

  @override
  String get achDescMarathonMonth => 'Продержитесь 30+ секунд в 1 000 играх';

  @override
  String get achTitleLunchtimeLegend => 'Легенда обеда';

  @override
  String get achDescLunchtimeLegend => 'Завершите игру между полуднем и 14:00';

  @override
  String get achTitleVersusFirstWin => 'Соперник в шоке';

  @override
  String get achDescVersusFirstWin => 'Выиграйте первый матч Versus';

  @override
  String get achTitleVersusWins10 => 'Завсегдатай дуэлей';

  @override
  String get achDescVersusWins10 => 'Выиграйте 10 матчей Versus';

  @override
  String get achTitleVersusWins50 => 'Чемпион арены';

  @override
  String get achDescVersusWins50 => 'Выиграйте 50 матчей Versus';

  @override
  String get achTitleVersusHouse5 => 'Гость дома';

  @override
  String get achDescVersusHouse5 => 'Победите домашнюю змейку 5 раз';

  @override
  String get achTitleVersusBeatExpert => 'Правила дома';

  @override
  String get achDescVersusBeatExpert =>
      'Победите домашнюю змейку в полную силу';

  @override
  String get achTitleVersusHumanWin => 'Достойный соперник';

  @override
  String get achDescVersusHumanWin => 'Победите живого игрока в Versus';

  @override
  String get achTitleVersusBlowout => 'Разгром';

  @override
  String get achDescVersusBlowout =>
      'Выиграйте матч Versus с отрывом от 50 очков';

  @override
  String get achTitleCloseCall => 'На волосок';

  @override
  String get achDescCloseCall => 'Уйдите от столкновения в последний момент';

  @override
  String get achTitleCloseCall25 => 'Кошачья реакция';

  @override
  String get achDescCloseCall25 =>
      'Уйдите от 25 столкновений в последний момент';

  @override
  String get achTitleCloseCall100 => 'Девять жизней';

  @override
  String get achDescCloseCall100 =>
      'Уйдите от 100 столкновений в последний момент';

  @override
  String get achTitleDoubleEscape => 'Двойной побег';

  @override
  String get achDescDoubleEscape =>
      'Уйдите от 2 столкновений в последний момент за одну игру';

  @override
  String get achTitleThemeCollector3 => 'Дизайнер интерьеров';

  @override
  String get achDescThemeCollector3 => 'Соберите 3 премиум-темы';

  @override
  String get achTitleThemeCollector6 => 'Владелец галереи';

  @override
  String get achDescThemeCollector6 => 'Соберите 6 премиум-тем';

  @override
  String get achTitleDressedUp => 'При параде';

  @override
  String get achDescDressedUp => 'Завершите игру со скином и следом';

  @override
  String get achTitleSeasonalStyle => 'Сезонный стиль';

  @override
  String get achDescSeasonalStyle =>
      'Завершите игру в теме ограниченного времени';

  @override
  String get achTitleSeasonTier10 => 'Покоритель сезона';

  @override
  String get achDescSeasonTier10 => 'Достигните 10-го уровня Сезона';

  @override
  String get achTitleSeasonTier30 => 'Вершина сезона';

  @override
  String get achDescSeasonTier30 => 'Достигните 30-го уровня Сезона';

  @override
  String get achTitleQuestSweep => 'Всё чисто';

  @override
  String get achDescQuestSweep =>
      'Выполните все еженедельные задания за неделю';

  @override
  String get achTitleChristmasRun => 'Снежный день';

  @override
  String get achDescChristmasRun => 'Завершите игру в Рождество (25 декабря)';

  @override
  String get achTitleNewYearRun => 'С чистого листа';

  @override
  String get achDescNewYearRun => 'Завершите игру 1 января';

  @override
  String get legalNoticePrefix => 'Играя, вы принимаете наши ';

  @override
  String get legalNoticeAnd => ' и ';

  @override
  String get dayOneReminderTitle => 'Змейка скучает по тебе 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Твой рекорд — $score. Сможешь побить?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Быстрая партия? Твой первый рекорд ждёт.';

  @override
  String get rvAteFoodUnknown => '🍎 Съел еду';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Подобрал усиление';

  @override
  String get boardTall => 'Высокое';

  @override
  String get boardTallDesc =>
      'Заполняет экран телефона — больше места для манёвра';

  @override
  String get boardTallPlus => 'Высокое плюс';

  @override
  String get boardTallPlusDesc => 'Арена побольше в формате телефона';

  @override
  String get mpErrReadyTimeout =>
      'Матч не начался: не все были готовы. Нажмите «Найти матч», чтобы попробовать снова.';

  @override
  String get mpErrHostDidNotStart =>
      'Хост так и не начал матч. Нажмите «Найти матч», чтобы попробовать снова.';

  @override
  String get mpErrNoResult =>
      'Матч завершён, но его результат не дошёл до этого устройства.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Готовность · $secondsс';
  }

  @override
  String get mpLobbyWaitingOpponentReady => 'Ждём готовности соперника…';

  @override
  String get gameDirectionalPad => 'Крестовина';

  @override
  String get gamePauseGame => 'Пауза';

  @override
  String get gameResumeGame => 'Продолжить';

  @override
  String get gameLeaveMatch => 'Покинуть матч';

  @override
  String get gameSteerUp => 'Повернуть вверх';

  @override
  String get gameSteerDown => 'Повернуть вниз';

  @override
  String get gameSteerLeft => 'Повернуть влево';

  @override
  String get gameSteerRight => 'Повернуть вправо';

  @override
  String get mpTurnBlocked => 'Заблокировано';

  @override
  String get insHudPause => 'Кнопка паузы';

  @override
  String get insHudPauseDesc => 'Пауза и продолжение — вверху справа';

  @override
  String get insDpad => 'Экранная крестовина';

  @override
  String get insDpadDesc => 'Четыре кнопки-стрелки, по одной на направление';

  @override
  String get insControlsNote =>
      'Выбери управление и его размер в Настройки → Управление или в меню паузы прямо в игре.';

  @override
  String get insVersus => 'Версус';

  @override
  String get insVersusOnline => 'Онлайн 1 на 1';

  @override
  String get insVersusOnlineDesc =>
      'Классические правила, две змейки, одно поле, в реальном времени';

  @override
  String get insVersusQuick => 'Быстрый матч';

  @override
  String get insVersusQuickDesc => 'Автоматически находит соперника';

  @override
  String get insVersusRoom => 'Приватная комната';

  @override
  String get insVersusRoomDesc =>
      'Создайте комнату и поделитесь кодом или присоединитесь к другу';

  @override
  String get homeVersusCta => 'ВЕРСУС';

  @override
  String get homeVersusSubtitle => '1 на 1, классика · Быстрый матч или друг';

  @override
  String get hwVersusTitle => 'Сыграйте с кем-то';

  @override
  String get hwVersusMsg =>
      'Версус — это онлайн 1 на 1 по классическим правилам. Быстрый матч найдёт соперника, или создайте приватную комнату.';

  @override
  String get hwHelpTitle => 'Что-то ещё?';

  @override
  String get hwHelpMsg =>
      'Настройки, а также достижения, повторы, турниры, друзья и правила — всё за этой шестерёнкой.';

  @override
  String get insOnPhone => 'На этом устройстве';

  @override
  String get insOnKeyboard => 'На клавиатуре';

  @override
  String get insSwipe => 'Свайп';

  @override
  String get insSwipeDesc =>
      'Свайпай в любом месте экрана: вверх, вниз, влево или вправо';

  @override
  String get insFoodNote =>
      'Еда появляется случайно. Чем она реже, тем дороже.';

  @override
  String get insGoldenApple => 'Золотое яблоко';

  @override
  String get insGoldenAppleDesc => '100 очков · исчезает за секунды';

  @override
  String get insDietBerry => 'Диет-ягода';

  @override
  String get insDietBerryDesc => '5 очков · укорачивает на 3';

  @override
  String get rvAteGoldenApple => '✨ Золотое яблоко!';

  @override
  String get rvAteDietBerry => '🫐 Диет-ягода: на 3 короче';

  @override
  String get insCombos => 'КОМБО';

  @override
  String get insCombosBody =>
      'Ешь без остановки, чтобы собрать комбо: 5 подряд дают ×1,5, 10 — ×2, 20 — ×3. Шесть секунд без еды сбрасывают его (кроме режима Дзен).';

  @override
  String get insPowerUps => 'БОНУСЫ';

  @override
  String get insPowerUpsBody =>
      'Время от времени на поле появляется бонус. Проползи по нему — и он сработает сразу.';

  @override
  String get insModes => 'РЕЖИМЫ ИГРЫ';

  @override
  String get insModesNote =>
      'Все бесплатны. Меняй режим кнопками ◀ ▶ на главном экране.';

  @override
  String get settingsSectionYourGame => 'ВАША ИГРА';

  @override
  String get settingsStatisticsSubtitle => 'Все ваши игры в цифрах';

  @override
  String get settingsReplaysSubtitle => 'Пересмотреть сохранённые игры';

  @override
  String get updateAvailableTitle => 'Доступно обновление';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version уже в App Store. Обновите, чтобы получить новые возможности и исправления.';
  }

  @override
  String get updateRequiredTitle => 'Требуется обновление';

  @override
  String get updateRequiredBody =>
      'Эта версия Snake Classic больше не поддерживается. Обновите приложение в App Store, чтобы продолжить игру.';

  @override
  String get updateActionUpdate => 'Обновить';

  @override
  String get updateActionLater => 'Позже';

  @override
  String get updateOpenStoreFailed => 'Не удалось открыть App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Эта версия Snake Classic больше не поддерживается. Обновите приложение в Google Play, чтобы продолжить игру.';

  @override
  String get updateOpenPlayFailed => 'Не удалось открыть Google Play';

  @override
  String get lbHomeHint => 'ЗАРУЛИ В БЛОК. ИЛИ ТАПНИ. МЫ НЕ СУДИМ.';

  @override
  String get lbDailyAllFed => 'ВСЕ СЫТЫ. ПРИХОДИ ЗАВТРА.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'РЕЖИМ $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'ТВОЙ РЕКОРД';

  @override
  String get lbPlay => 'ИГРАТЬ';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'ВЕРСУС';

  @override
  String lbHomeVersusSub(String rating) {
    return '1 на 1 · рейтинг $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'ЗАДАНИЯ $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'сброс через $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'СЕЗОН';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'осталось $days дня',
      many: 'осталось $days дней',
      few: 'осталось $days дня',
      one: 'остался $days день',
    );
    return 'Ур. $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'РЕЙТИНГ';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · ползём вверх';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Лучший забег: $score';
  }

  @override
  String get lbHomeStore => 'МАГАЗИН';

  @override
  String get lbHomeStoreSub => 'Скины, темы, следы';

  @override
  String get lbHomeProfile => 'ПРОФИЛЬ';

  @override
  String get lbHomeMenu => 'МЕНЮ';

  @override
  String get lbTipLabel => 'СОВЕТ';

  @override
  String get lbTip1 => 'Стена не двигается. Двигаешься ты.';

  @override
  String get lbTip2 => 'Комбо гаснет через 6 секунд. Жуй дальше.';

  @override
  String get lbTip3 => 'В Дзене нет стен. Зато есть ты.';

  @override
  String get lbTip4 => 'Лёгкие забеги не идут в рейтинг. Это не стыдно.';

  @override
  String get lbTip5 => 'Бонусная еда — 25. Особая — 50. Жадность бесплатна.';

  @override
  String get lbTip6 => 'Свайпай заранее. Змейка не умеет резко.';

  @override
  String get lbTip7 => 'Идеальная игра: не наступай на клетку дважды. Удачи.';

  @override
  String get lbTip8 => 'С Pro воскрешение бесплатно. Просто к слову.';

  @override
  String lbSplashStatus(String pct) {
    return 'РАЗОГРЕВАЕМ ЯБЛОКИ… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · НИ ОДНА ЗМЕЯ НЕ ПОСТРАДАЛА';
  }

  @override
  String get lbSetupTitle => 'НАСТРОЙКА';

  @override
  String get lbSetupSubtitle =>
      'Выбирай свой яд. Все режимы бесплатны. Навсегда.';

  @override
  String get lbSetupMode => 'РЕЖИМ';

  @override
  String lbSetupModesAside(String count) {
    return 'РЕЖИМОВ: $count · ПЕЙВОЛЛОВ: 0';
  }

  @override
  String get lbSetupBoard => 'ПОЛЕ';

  @override
  String get lbSetupDifficulty => 'СЛОЖНОСТЬ';

  @override
  String get lbSetupLoadout => 'СНАРЯЖЕНИЕ';

  @override
  String get lbSetupGet => 'КУПИТЬ';

  @override
  String get lbBoardTall => 'ВЫСОКОЕ';

  @override
  String get lbModeLineClassic => 'Стены кусаются.';

  @override
  String get lbModeLineZen => 'Без стен. Чистый вайб.';

  @override
  String get lbModeLineSpeed => 'Быстро. Потом быстрее.';

  @override
  String get lbModeLineMultiFood => 'Шведский стол открыт.';

  @override
  String get lbModeLineSurvival => '3 жизни. Трать с умом.';

  @override
  String get lbModeLineTimeAttack => '3 минуты. Съешь всё.';

  @override
  String get lbModeLinePowerUp => 'Усиления. Очень много.';

  @override
  String get lbModeLinePerfect => 'Не наступай дважды.';

  @override
  String get lbDiffEasyLine => 'тренировка · без рейтинга';

  @override
  String get lbDiffNormalLine => 'классический темп';

  @override
  String get lbDiffHardLine => 'для позёров';

  @override
  String lbComboWarm(String mult) {
    return '×$mult ТЕПЛО';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult ГОРЯЧО · ЕШЬ ДАЛЬШЕ';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult В ОГНЕ';
  }

  @override
  String get lbComboDecay => 'СЪЕШЬ ЧТО-НИБУДЬ. СРОЧНО.';

  @override
  String get lbComboBroken => 'комбо сорвалось. бывает.';

  @override
  String lbLevelUp(String level) {
    return 'УР $level · ТЕПЕРЬ БЫСТРЕЕ';
  }

  @override
  String lbLevelShort(String level) {
    return 'УР $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'НЕУЯЗВИМОСТЬ · $secsс';
  }

  @override
  String get lbPowerInvincibleLine => 'стены — скорее рекомендация';

  @override
  String lbPowerSpeed(String secs) {
    return 'УСКОРЕНИЕ · $secsс';
  }

  @override
  String get lbPowerSpeedLine => 'держись';

  @override
  String lbPowerSlow(String secs) {
    return 'ЗАМЕДЛЕНИЕ · $secsс';
  }

  @override
  String get lbPowerSlowLine => 'смакуй';

  @override
  String lbPowerScore(String secs) {
    return 'ОЧКИ ×2 · $secsс';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'МАГНИТ · $secsс';
  }

  @override
  String get lbRewindReady => 'ПЕРЕМОТКА ГОТОВА';

  @override
  String perkLevelReached(int level) {
    return 'Уровень $level пройден';
  }

  @override
  String get perkPickTitle => 'ВЫБЕРИ ОДНО';

  @override
  String get perkShield => 'Второе дыхание';

  @override
  String get perkShieldDesc =>
      'Следующее столкновение вернёт тебя на 2 секунды назад';

  @override
  String get perkSlow => 'Замедление';

  @override
  String get perkSlowDesc => 'Замедление на 20 секунд';

  @override
  String get perkDouble => 'Двойные очки';

  @override
  String get perkDoubleDesc => 'Очки ×2 на 20 секунд';

  @override
  String get perkMagnetDesc => 'Притягивает ближнюю еду в пасть на 20 секунд';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name ИСТЕКАЕТ · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 СЕКУНД. ПАНИКУЙ ОТВЕТСТВЕННО.';

  @override
  String lbLifeLost(String left) {
    return 'МИНУС ЖИЗНЬ · ОСТАЛОСЬ $left';
  }

  @override
  String lbHudLen(String len) {
    return 'ДЛ. $len';
  }

  @override
  String get lbScoreLabel => 'СЧЁТ';

  @override
  String get lbTurnLeft => 'НАЛЕВО';

  @override
  String get lbTurnRight => 'НАПРАВО';

  @override
  String get lbSwipeToSteer => 'РУЛИ СВАЙПАМИ';

  @override
  String get lbPauseTitle => 'ПАУЗА';

  @override
  String get lbPauseLine => 'Яблоко подождёт. Наверное.';

  @override
  String get lbResume => 'ПРОДОЛЖИТЬ';

  @override
  String get lbResumeSub => '3 · 2 · 1, И ПОЕХАЛИ';

  @override
  String get lbRestart => 'ЗАНОВО';

  @override
  String get lbRestartSub => 'тот же режим';

  @override
  String get lbPauseSettings => 'НАСТРОЙКИ';

  @override
  String get lbPauseSettingsSub => 'управление · звук';

  @override
  String get lbQuit => 'ВЫЙТИ В МЕНЮ';

  @override
  String get lbQuitSub => 'забег закончится';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'ПОКА ЧТО · $score ОЧК. · ДЛ. $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'БАЦ!';

  @override
  String lbCrashWall1(String len) {
    return 'Поцелуй со стеной на длине $len.';
  }

  @override
  String get lbCrashWall2 => 'Стена была тут первой.';

  @override
  String get lbCrashWall3 => 'Стены: непобедимы с начала времён.';

  @override
  String get lbCrashWallScore => 'СТЕНА: 1 · ТЫ: 0';

  @override
  String get lbCrashSelfTitle => 'АЙ.';

  @override
  String get lbCrashSelf1 => 'Кусать себя? Зачем?';

  @override
  String get lbCrashSelf2 => 'Хвост, видимо, вкусный.';

  @override
  String get lbCrashSelf3 => 'Обнаружен самоперекус.';

  @override
  String get lbCrashTimeTitle => 'ВРЕМЯ!';

  @override
  String get lbCrashTime1 => 'Время вышло. Яблоки сбежали.';

  @override
  String lbCrashTime2(String food) {
    return 'Три минуты. Яблок: $food. Респект.';
  }

  @override
  String get lbCrashStepTitle => 'ШАГ НЕ ТУДА.';

  @override
  String get lbCrashStep1 =>
      'Шаг по собственному следу. Идеальная игра не прощает.';

  @override
  String get lbCrashQuitTitle => 'ПОБЕГ.';

  @override
  String get lbCrashQuit1 => 'Забег прерван тобой. Мы ничего не видели.';

  @override
  String get lbCrashGeneric => 'Игра окончена.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'ВТОРОЙ ШАНС?';

  @override
  String lbSeconds(String secs) {
    return '$secsс';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Сохрани длину $len и счёт $score.';
  }

  @override
  String get lbReviveWatch => 'РЕКЛАМА · БЕСПЛАТНО';

  @override
  String lbRevivePay(String cost) {
    return 'ЗАПЛАТИТЬ $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'у тебя $coins';
  }

  @override
  String get lbReviveDecline => 'НЕ, ПОКАЖИ МОЙ СЧЁТ';

  @override
  String get lbRevivePro => 'ВОСКРЕСНУТЬ · БЕСПЛАТНО С PRO';

  @override
  String get lbReviveProHint => 'С Pro воскрешение бесплатно. Просто к слову.';

  @override
  String get lbGoBest => 'РЕКОРД';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'так близко. (нет.)';

  @override
  String get lbGoNewBest => 'НОВЫЙ РЕКОРД!';

  @override
  String get lbGoNewBestLine => 'Это в рамочку.';

  @override
  String lbGoRun(String run) {
    return 'ЗАБЕГ $run';
  }

  @override
  String get lbGoChartTitle => 'ТВОЙ ЗАБЕГ ВО ВСЮ ДЛИНУ';

  @override
  String lbGoChartStats(String food, String combo) {
    return 'ЕДА: $food · ПИК ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 СТОЛБИК = 1 ЕДА · ВЫШЕ = ВКУСНЕЕ';

  @override
  String get lbGoNoBites =>
      'В этом забеге ни одной еды. График начинается с первого укуса.';

  @override
  String get lbAgain => 'ЕЩЁ РАЗ';

  @override
  String get lbGoContinue => 'ПРОДОЛЖИТЬ';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ или реклама · с длиной $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'бесплатно с Pro · с длиной $len';
  }

  @override
  String get lbGoRevive => 'ОЖИВИТЬ';

  @override
  String get lbGoReviveWatchAd => 'СМОТРЕТЬ РЕКЛАМУ';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'или $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'БЕСПЛАТНО · PRO';

  @override
  String get lbGoReviveTimedOut => 'ВРЕМЯ ВЫШЛО';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ ЗАРАБОТАНО';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'заданий готово: $ready · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'забирать пока нечего · играй дальше';

  @override
  String get lbClaim => 'ЗАБРАТЬ';

  @override
  String get lbGoDoubleCoins => 'МОНЕТЫ ×2 · РЕКЛАМА';

  @override
  String get lbGoWatchReplay => 'СМОТРЕТЬ ПОВТОР';

  @override
  String get lbHome => 'ДОМОЙ';

  @override
  String get lbDailyTitle => 'ЗАДАНИЯ ДНЯ';

  @override
  String get lbDailySubtitle => 'Три перекуса в день. Доктор прописал.';

  @override
  String lbDailyProgress(String done, String total) {
    return 'ГОТОВО $done ИЗ $total';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'серия: $days дня',
      many: 'серия: $days дней',
      few: 'серия: $days дня',
      one: 'серия: $days день',
    );
    return '$_temp0 · сброс через $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'сброс через $time';
  }

  @override
  String get lbClaimAll => 'ЗАБРАТЬ ВСЁ';

  @override
  String get lbClaimAllDouble => 'ЗАБРАТЬ ВСЁ ×2';

  @override
  String get lbClaimAllDoubleLine => 'одна короткая реклама — добыча ×2';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'ЗАДАНИЯ НЕДЕЛИ · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'крупная добыча — в воскресенье';

  @override
  String get lbWeeklyTitle => 'ЗАДАНИЯ НЕДЕЛИ';

  @override
  String get lbWeeklySubtitle => 'Перекусы покрупнее. Семь дней на всё.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'ИГРАТЬ: $mode';
  }

  @override
  String get lbTrophiesTitle => 'ТРОФЕИ';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked из $total. Остальные ($locked) тебя осуждают.';
  }

  @override
  String get lbFilterAll => 'ВСЕ';

  @override
  String lbFilterUnlocked(String count) {
    return 'ОТКРЫТЫ $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'ЗАКРЫТЫ $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% ГОТОВО · ПОЛУЧЕНО $claimed · ЖДУТ $waiting';
  }

  @override
  String get lbClaimed => 'ПОЛУЧЕНО';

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
      other: 'осталось $days дня',
      many: 'осталось $days дней',
      few: 'осталось $days дня',
      one: 'остался $days день',
    );
    return '$season · $_temp0. Не трать зря.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · сезон окончен. Скоро будет новый.';
  }

  @override
  String get lbTier => 'УРОВЕНЬ';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'ЛИНИЯ PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP ДО УРОВНЯ $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'ДАЛЕЕ · УРОВЕНЬ $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ещё $n уровня. Ешь быстрее.',
      many: 'Ещё $n уровней. Ешь быстрее.',
      few: 'Ещё $n уровня. Ешь быстрее.',
      one: 'Ещё $n уровень. Ешь быстрее.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n УРОВНЯ',
      many: '$n УРОВНЕЙ',
      few: '$n УРОВНЯ',
      one: '$n УРОВЕНЬ',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · РЕКЛАМА';
  }

  @override
  String get lbYouAreHere => 'ТЫ ЗДЕСЬ';

  @override
  String get lbFree => 'БЕСПЛАТНО';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'РЕЙТИНГ';

  @override
  String get lbRanksSubtitle => 'По лучшему забегу. Без давления.';

  @override
  String get lbTabGlobal => 'МИР';

  @override
  String get lbTabWeekly => 'НЕДЕЛЯ';

  @override
  String get lbTabFriends => 'ДРУЗЬЯ';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · ТЫ · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'ТЫ · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return 'До $leader: $gap. Жуй усерднее.';
  }

  @override
  String get lbRanksLeader => 'Ты №1. Все гонятся за тобой.';

  @override
  String get lbRanksEasyOnly =>
      'Лёгкие забеги не в рейтинге. Попробуй Обычный.';

  @override
  String get lbRanksOffline => 'Рейтингу нужен интернет. Твоей змейке — нет.';

  @override
  String get lbRanksEmpty => 'Тут пока пусто. Займи первое место.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n забега',
      many: '$n забегов',
      few: '$n забега',
      one: '$n забег',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'ПРОФИЛЬ';

  @override
  String get lbProfileSubtitle => 'Твоя змейка в цифрах.';

  @override
  String get lbFunFact => 'ЗАБАВНЫЙ ФАКТ';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies пирога',
      many: '$pies пирогов',
      few: '$pies пирога',
      one: '$pies пирог',
    );
    return 'Съедено яблок: $apples. Это примерно $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0 ползания. Пей воду.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: 'Схвачено $powerups усиления',
      many: 'Схвачено $powerups усилений',
      few: 'Схвачено $powerups усиления',
      one: 'Схвачено $powerups усиление',
    );
    return '$_temp0. Жадно. Нам нравится.';
  }

  @override
  String get lbSynced => 'ПРОГРЕСС В ОБЛАКЕ';

  @override
  String get lbSyncedLine => 'Офлайн? Играй всё равно. Синхронизируем потом.';

  @override
  String get lbSyncPending => 'ЖДЁТ СИНХРОНИЗАЦИИ';

  @override
  String get lbGuest => 'ИГРАЕШЬ КАК ГОСТЬ';

  @override
  String get lbGuestLine =>
      'Привяжи аккаунт, чтобы змейка осталась с тобой навсегда.';

  @override
  String lbSignedInWith(String provider) {
    return 'ВХОД · $provider';
  }

  @override
  String get lbStatBest => 'РЕКОРД';

  @override
  String get lbStatGames => 'ИГРЫ';

  @override
  String get lbStatPlayTime => 'ВРЕМЯ В ИГРЕ';

  @override
  String get lbStatAverage => 'СРЕДНИЙ';

  @override
  String get lbStatFood => 'СЪЕДЕНО';

  @override
  String get lbStatPowerups => 'УСИЛЕНИЯ';

  @override
  String get lbStats => 'СТАТИСТИКА';

  @override
  String get lbReplays => 'ПОВТОРЫ';

  @override
  String get lbFriends => 'ДРУЗЬЯ';

  @override
  String get lbTrophies => 'ТРОФЕИ';

  @override
  String lbFriendsOn(String count) {
    return '$count В СЕТИ';
  }

  @override
  String get lbStoreTitle => 'МАГАЗИН';

  @override
  String get lbStoreSubPro => 'Без рекламы. Весь стиль. Решать тебе.';

  @override
  String get lbStoreSubCoins => 'Монеты для нетерпеливых.';

  @override
  String get lbStoreSubThemes => 'Новое поле, старые привычки.';

  @override
  String get lbStoreSubSkins => 'Та же змейка. Куда стильнее.';

  @override
  String get lbStoreSubTrails => 'Оставь след.';

  @override
  String get lbStoreSubPowerups => 'Мелкие читы. Вполне легальные.';

  @override
  String get lbSnakeCoins => 'МОНЕТЫ SNAKE';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ БЕСПЛАТНО';
  }

  @override
  String get lbFreeCoinsLine => 'посмотри короткую рекламу';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Без рекламы. Вообще. Никогда.';

  @override
  String get lbProPerkRevive => 'Бесплатное воскрешение в каждом забеге';

  @override
  String lbProPerkThemes(String count) {
    return 'Играйте во всех нарисованных мирах ($count)';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Носите любой из скинов ($skins) и следов ($trails)';
  }

  @override
  String get lbProPerkCoins => 'Цели в магазине монет — вдвое быстрее';

  @override
  String get lbMonthly => 'МЕСЯЦ';

  @override
  String get lbYearly => 'ГОД';

  @override
  String get lbPerMonth => 'в месяц';

  @override
  String get lbGoPro => 'ВЗЯТЬ PRO';

  @override
  String get lbProActive => 'PRO ВКЛЮЧЁН';

  @override
  String get lbProActiveLine => 'Спасибо, что поддерживаешь змейку.';

  @override
  String get lbStoreFooter =>
      'Цены берутся из магазина приложений. Отмена в любое время.';

  @override
  String get lbRestorePurchases => 'ВОССТАНОВИТЬ ПОКУПКИ';

  @override
  String get lbRestoreAccountHint =>
      'У вас несколько аккаунтов? Покупки остаются в том аккаунте, с которого они сделаны. Войдите в него, чтобы восстановить их.';

  @override
  String get settingsRestoreSubtitle =>
      'Войдите в аккаунт, с которого покупали';

  @override
  String get purchaseOtherAccountTitle => 'Куплено в другом аккаунте';

  @override
  String get purchaseOtherAccountBody =>
      'Эта покупка сделана в другом аккаунте Snake Classic и остаётся в нём. Если у вас несколько аккаунтов, войдите в тот, с которого покупали.';

  @override
  String lbBuyPrice(String price) {
    return 'КУПИТЬ · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'КУПИТЬ · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'или бесплатно с Pro';

  @override
  String get lbEquipped => 'ВЫБРАНО';

  @override
  String get lbEquip => 'ВЫБРАТЬ';

  @override
  String get lbSkinTagGolden => 'Богатый. Знаменитый. Чуть самодовольный.';

  @override
  String get lbSkinTagFire => 'Горячо. Не трогать.';

  @override
  String get lbSkinTagIce => 'Хладнокровие под давлением.';

  @override
  String get lbSkinTagElectric => 'Шокирующе быстрый.';

  @override
  String get lbSkinTagRainbow => 'Все цвета. Сразу.';

  @override
  String get lbSkinTagNeon => 'Видно из космоса.';

  @override
  String get lbSkinTagShadow => 'Видишь? А теперь нет.';

  @override
  String get lbSkinTagGalaxy => 'Вмещает множества.';

  @override
  String get lbSkinTagCrystal => 'Обращаться бережно.';

  @override
  String get lbSkinTagCosmic => 'Вселенский размах.';

  @override
  String get lbSkinTagDragon => 'Юридически не дракон.';

  @override
  String get lbSettingsTitle => 'НАСТРОЙКИ';

  @override
  String get lbSettingsSubtitle => 'Подкрути, пока не станет в самый раз.';

  @override
  String get lbControls => 'УПРАВЛЕНИЕ';

  @override
  String get lbCtrlSwipe => 'СВАЙП';

  @override
  String get lbCtrlSwipeSub => 'где угодно';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 стрелки';

  @override
  String get lbCtrlTurn => 'ПОВОРОТ';

  @override
  String get lbCtrlTurnSub => 'влево · вправо';

  @override
  String get lbCtrlStick => 'СТИК';

  @override
  String get lbCtrlStickSub => 'плавающий';

  @override
  String get lbCtrlTagSwipe => 'Классика';

  @override
  String get lbCtrlTagDpad => 'Точность';

  @override
  String get lbCtrlTagTurn => 'Спокойно';

  @override
  String get lbCtrlTagStick => 'Выбор автора';

  @override
  String get gameJoystickHintDetail => 'Ведите вверх, вниз, влево или вправо';

  @override
  String get lbGameplay => 'ГЕЙМПЛЕЙ';

  @override
  String get lbMode => 'РЕЖИМ';

  @override
  String get lbBoard => 'ПОЛЕ';

  @override
  String get lbDifficulty => 'СЛОЖНОСТЬ';

  @override
  String get lbCrashReplay => 'ПОВТОР АВАРИИ';

  @override
  String get lbCrashReplaySub => 'сколько сыпать соль на рану';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate ГЦ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'ВЫСОКАЯ ЧАСТОТА ОБНОВЛЕНИЯ';

  @override
  String get settingsHighRefreshUnavailable => 'недоступно на этом экране';

  @override
  String get lbTheme => 'ТЕМА';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free БЕСПЛ. · $premium ПРЕМИУМ';
  }

  @override
  String get lbSoundFeel => 'ЗВУК И ОТКЛИК';

  @override
  String get lbSoundFx => 'ЗВУКИ';

  @override
  String get lbSoundFxSub => 'хрустящие, как задумано';

  @override
  String get lbMusic => 'МУЗЫКА';

  @override
  String get lbHaptics => 'ВИБРАЦИЯ';

  @override
  String get lbHapticsSub => 'лёгкая дрожь на каждый укус';

  @override
  String get lb120Hz => '120 ГЦ';

  @override
  String get lb120HzSub => 'плавно, как по маслу (если телефон тянет)';

  @override
  String get lbReplayTutorial => 'ОБУЧЕНИЕ ЗАНОВО';

  @override
  String get lbPrivacy => 'ПРИВАТНОСТЬ';

  @override
  String get lbVersusTitle => 'ВЕРСУС';

  @override
  String get lbVersusSubtitle => 'Живые люди. Живые змеи. Настоящие разборки.';

  @override
  String get lbWins => 'ПОБЕДЫ';

  @override
  String get lbLosses => 'ПОРАЖЕНИЯ';

  @override
  String get lbDraws => 'НИЧЬИ';

  @override
  String get lbRating => 'РЕЙТИНГ';

  @override
  String get lbQuickMatch => 'БЫСТРЫЙ МАТЧ';

  @override
  String get lbQuickMatchLine =>
      'Классика 1 на 1. Найдём соперника за секунды.';

  @override
  String get lbFindMatch => 'НАЙТИ МАТЧ';

  @override
  String lbSearching(String secs) {
    return 'ВЫНЮХИВАЕМ СОПЕРНИКА… $secsс';
  }

  @override
  String get lbCancel => 'ОТМЕНА';

  @override
  String get lbGotCode => 'ЕСТЬ КОД?';

  @override
  String get lbGotCodeLine =>
      'Шесть букв. Регистр не важен. Дружба — может быть.';

  @override
  String get lbCreateRoom => 'СОЗДАТЬ КОМНАТУ';

  @override
  String get lbCreateRoomLine => 'Позови друга. Или заклятого друга.';

  @override
  String get lbHouseSnake =>
      'Смельчаков онлайн нет? Через 15 с зайдёт змейка заведения. Она не дерзит.';

  @override
  String get lbTournamentsLive => 'ТУРНИРЫ · ИДУТ';

  @override
  String get lbTournamentsLine => 'Бронза бесплатно · Серебро и Золото за вход';

  @override
  String get lbRoomTitle => 'КОМНАТА';

  @override
  String get lbRoomSubtitle => 'Поделись кодом. Жди и нервничай.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'ИГРОКИ $count/$max';
  }

  @override
  String get lbYou => 'ТЫ';

  @override
  String get lbRival => 'СОПЕРНИК';

  @override
  String get lbWaitingYou => 'ЖДЁМ · жми «готов», герой';

  @override
  String get lbWaiting => 'ЖДЁМ';

  @override
  String get lbReadyThem => 'ГОТОВ · угрожающе разминается';

  @override
  String get lbReadyYou => 'ГОТОВ · стальные нервы';

  @override
  String get lbReadyCheck => 'ВСЕ ГОТОВЫ?';

  @override
  String get lbReady => 'ГОТОВ';

  @override
  String get lbLeaveRoom => 'ВЫЙТИ ИЗ КОМНАТЫ';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'В ИГРЕ';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival впереди на $gap очк. Невежливо.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Ты впереди на $gap. Не зазнавайся.';
  }

  @override
  String get lbMatchTied => 'Ровно. Съешь что-нибудь.';

  @override
  String get lbVictory => 'ПОБЕДА';

  @override
  String lbVictoryLine(String rival) {
    return 'Победа над $rival. Чисто по-змеиному.';
  }

  @override
  String get lbDefeat => 'ПОРАЖЕНИЕ';

  @override
  String lbDefeatLine(String rival) {
    return 'Этот раунд за $rival.';
  }

  @override
  String get lbDefeatBothCrashed => 'Обе змейки разбились. Решил счёт.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival теперь будет задаваться. Долго.';
  }

  @override
  String get lbDraw => 'НИЧЬЯ';

  @override
  String get lbDrawLine => 'Идеальный баланс. Реванш?';

  @override
  String get lbVersusFooterVictory =>
      'Каждая победа — это титул, который ещё придётся защищать.';

  @override
  String get lbVersusFooterDraw =>
      'Каждая ничья — это решающий матч, который ждёт своего часа.';

  @override
  String get lbVersusFooterDefeat =>
      'Каждое поражение — это реванш, который ждёт своего часа.';

  @override
  String get lbFinal => 'ИТОГ';

  @override
  String get lbMatchOver => 'Матч окончен.';

  @override
  String get lbLength => 'ДЛИНА';

  @override
  String get lbSurvived => 'ВРЕМЯ ЖИЗНИ';

  @override
  String get lbRematch => 'РЕВАНШ';

  @override
  String get lbBackToLobby => 'В ЛОББИ';

  @override
  String get lbAdBreak => 'РЕКЛАМНАЯ ПАУЗА';

  @override
  String lbAdBreakLine(String coins) {
    return 'Сейчас будет реклама. Досмотри до конца — награда: $coins¢.';
  }

  @override
  String get lbAdBreakLine2 => 'Или выбери короткую, без монет.';

  @override
  String lbAdStartsIn(String secs) {
    return 'СТАРТ ЧЕРЕЗ $secs · ИЛИ ВЫБЕРИ КОРОТКУЮ';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ ПО ОКОНЧАНИИ';
  }

  @override
  String get lbWatchNow => 'СМОТРЕТЬ';

  @override
  String get lbShortAd => 'КОРОТКАЯ РЕКЛАМА';

  @override
  String get lbAdBackHint => 'Жест «назад» тоже выбирает короткую рекламу.';

  @override
  String get lbAdStarting => 'ЗАПУСК РЕКЛАМЫ…';

  @override
  String get lbNoAdNow => 'Рекламы сейчас нет. Попробуй через секунду.';

  @override
  String get lbServerDown =>
      'Наши серверы врезались в стену. Прогресс в сохранности на этом телефоне.';

  @override
  String get lbHomeVersusSubOffline => '1 на 1 · живые соперники';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count награды ждут',
      many: '$count наград ждут',
      few: '$count награды ждут',
      one: '$count награда ждёт',
    );
    return 'Ур. $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'XP за каждый забег';

  @override
  String get lbMenuHowToPlay => 'КАК ИГРАТЬ';

  @override
  String get lbMenuTournaments => 'ТУРНИРЫ';

  @override
  String get lbMenuAbout => 'ОБ ИГРЕ';

  @override
  String get lbMenuHowToPlaySub => 'Свайпы, режимы, усиления';

  @override
  String get lbMenuAboutSub => 'версия, авторы, правовое';

  @override
  String get lbMenuFriendsSub => 'Добавь соперников, смотри, кто в сети';

  @override
  String get lbMenuTrophiesSub => 'Достижения ждут';

  @override
  String get lbLoadFailedTitle => 'Не удалось загрузить';

  @override
  String get lbLoadFailedLine =>
      'Проверь подключение и попробуй снова. Твой прогресс сохранён на этом телефоне.';

  @override
  String get lbSetupLoadoutNone => 'ЗАРЯДИ ОДНО ТАПОМ';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'ЗАРЯЖЕНО: $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ЗАРЯЖЕНО · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Гости могут играть и сохранять прогресс на устройстве, но не могут совершать покупки. Войди через Apple, Google или почту, когда захочешь оформить подписку или что-то купить.';

  @override
  String get lbGuestNoteNoApple =>
      'Гости могут играть и сохранять прогресс на устройстве, но не могут совершать покупки. Войди через Google или почту, когда захочешь оформить подписку или что-то купить.';

  @override
  String get lbAuthLegalTitle => 'ПРИВАТНОСТЬ + УСЛОВИЯ';

  @override
  String get lbConsentTitle => 'УСЛОВИЯ ОБНОВЛЕНЫ';

  @override
  String get lbEmailTitle => 'ПОЧТА';

  @override
  String get lbEmailLinkTitle => 'СОХРАНИТЬ ПРОГРЕСС';

  @override
  String get lbUsernameTitle => 'ИМЯ ИГРОКА';

  @override
  String get lbShowPassword => 'Показать пароль';

  @override
  String get lbHidePassword => 'Скрыть пароль';

  @override
  String get lbSignedIn => 'ВХОД ВЫПОЛНЕН';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'ПОЧТА';

  @override
  String get lbStatsSubtitle => 'Каждый забег на счету. Даже неудачный.';

  @override
  String get lbTrendUp => 'РАСТЁТ';

  @override
  String get lbTrendDown => 'ПАДАЕТ';

  @override
  String get lbTrendFlat => 'СТАБИЛЬНО';

  @override
  String get lbReplaysSubtitle =>
      'Хранятся на этом устройстве. Никуда не загружаются.';

  @override
  String get lbReplayTitle => 'ПОВТОР';

  @override
  String get lbReplayEnded => 'КОНЕЦ';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'ПАУЗА';

  @override
  String get lbReplayPrevFrame => 'ПРЕДЫДУЩИЙ КАДР';

  @override
  String get lbReplayNextFrame => 'СЛЕДУЮЩИЙ КАДР';

  @override
  String get lbFriendsSubtitle =>
      'Змейки, которых ты знаешь. Соперники, которых обыграешь.';

  @override
  String lbDurDayHour(String d, String h) {
    return '$dд $hч';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'СЕРИЯ: $days ДНЯ',
      many: 'СЕРИЯ: $days ДНЕЙ',
      few: 'СЕРИЯ: $days ДНЯ',
      one: 'СЕРИЯ: $days ДЕНЬ',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points ОЧК.';
  }

  @override
  String get lbRefresh => 'ОБНОВИТЬ';

  @override
  String get lbRouteErrorTitle => 'СЛЕД ПОТЕРЯН';

  @override
  String get lbRouteErrorBody => 'Такого экрана нет в этой версии игры.';

  @override
  String get lbRouteErrorHome => 'НА ГЛАВНУЮ';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'ЖЕСТЫ И КЛАВИШИ';

  @override
  String get lbCtrlReferenceSub => 'что делает каждый свайп и клавиша';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, закрыто';
  }

  @override
  String get lbLanguageRow => 'ЯЗЫК ПРИЛОЖЕНИЯ';

  @override
  String get lbPerYearBestValue => 'в год · выгоднее всего';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'в год\n$perMonth/мес.';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'СКИДКА НА PRO: $percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'До: $date. Подписка продлевается по цене со скидкой.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Скидка $percent% на Pro';
  }

  @override
  String storeSavePercent(int percent) {
    return 'ВЫГОДА $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return 'Бесплатных дней: $days, затем $price$period. Отмените до конца пробного периода — плата не спишется.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, продлевается автоматически. Отменить можно в любой момент.';
  }

  @override
  String get lbProAlsoIncluded => 'ТАКЖЕ ВХОДИТ';

  @override
  String get lbFreeTrack => 'БЕСПЛ. ЛИНИЯ';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Не трать зря.';
  }

  @override
  String get lbEndsIn => 'ДО КОНЦА';

  @override
  String get lbStartsIn => 'ДО НАЧАЛА';

  @override
  String get dfTitle => 'Как вам игра?';

  @override
  String get dfBody => 'Оцените от 1 до 5. Комментарий — по желанию.';

  @override
  String get dfLow => 'Не очень';

  @override
  String get dfHigh => 'Обожаю';

  @override
  String dfRatingOption(int rating) {
    return '$rating из 5';
  }

  @override
  String get dfFixFirst => 'Что исправить в первую очередь? (необязательно)';

  @override
  String get dfTooHard => 'Слишком сложно';

  @override
  String get dfCommentLabel => 'Комментарий (необязательно)';

  @override
  String get dfSend => 'Отправить';

  @override
  String get dfNotNow => 'Не сейчас';

  @override
  String get dfThanks => 'Спасибо — это очень помогает.';

  @override
  String get lbHomeFreePowerUp => 'УСИЛЕНИЕ';

  @override
  String get lbHomeFreePowerUpSub => 'даром · короткая реклама';

  @override
  String get lbHomePowerUps => 'УСИЛЕНИЯ';

  @override
  String lbHomePowerUpsSub(String count) {
    return 'готово: $count · выбери одно';
  }

  @override
  String get controlsHintSwipe => 'Проведи, чтобы повернуть';

  @override
  String get controlsHintButtons => 'Нажимай стрелки, чтобы повернуть';

  @override
  String get controlsHintTurn => 'Нажимай влево или вправо, чтобы повернуть';

  @override
  String get goNextUp => 'ДАЛЬШЕ';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Сезон · уровень $tier';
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
    return 'Сегодняшний бонус ждёт на главном экране · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Напомни завтра';

  @override
  String goRemindBody(Object score) {
    return 'Одно напоминание побить $score. И всё.';
  }

  @override
  String get goRemindSet => 'Напоминание на завтра готово';

  @override
  String get settingsSectionMoreGames => 'ДРУГИЕ НАШИ ИГРЫ';

  @override
  String get moreGamesTitle => 'ДРУГИЕ ИГРЫ';

  @override
  String get moreGamesSubtitle => 'Другие игры от создателей Snake Classic.';

  @override
  String get moreGamesMenuSub => 'головоломки, раннеры, шутеры';

  @override
  String get moreGamesSpaceShooter =>
      'Ретро-шутер в космосе: пиксели, как на старом телефоне';

  @override
  String get moreGamesSpaceShooterMore =>
      'Зелёный экран, крупные пиксели и босс в конце каждого уровня. Управляй кнопками, джойстиком или просто пальцем.';

  @override
  String get moreGamesOurPick => 'НАШ ВЫБОР';

  @override
  String get moreGamesGet => 'СКАЧАТЬ БЕСПЛАТНО';

  @override
  String get moreGamesOffline => 'Без интернета';

  @override
  String moreGamesLevels(int count) {
    return '$count уровней';
  }

  @override
  String moreGamesModes(int count) {
    return '$count режимов';
  }

  @override
  String get moreGamesDaily => 'Новое задание каждый день';

  @override
  String get moreGamesNoTimers => 'Без таймера';

  @override
  String get moreGamesSolvable => 'Всегда есть решение';

  @override
  String get moreGamesWorldRanks => 'Мировой рейтинг';

  @override
  String get moreGamesSunstone =>
      'Бег по храму: свайпай, прыгай, убегай от ягуаров';

  @override
  String get moreGamesPourfect =>
      'Расслабляющая сортировка шариков, без интернета';

  @override
  String get moreGamesScrewOut =>
      'Спокойная головоломка: открути болты, освободи пластины';

  @override
  String get moreGamesGridwell =>
      'Японские кроссворды: открой картинку из пикселей';

  @override
  String get moreGamesJadewell => 'Маджонг-пасьянс: собирай пары, очищай поле';

  @override
  String get moreGamesFeatherwell =>
      'Уютная сортировка птиц: каждая стайка дополняет песню';

  @override
  String get updatePlayOfferBody =>
      'Готова новая версия Snake Classic. Обновление займёт около минуты, а игра сама перезапустится по завершении.';

  @override
  String get updateActionUpdateNow => 'Обновить сейчас';

  @override
  String get ctrlButtonSize => 'Размер кнопок';

  @override
  String get ctrlSizeSmall => 'Маленький';

  @override
  String get ctrlSizeNormal => 'Обычный';

  @override
  String get ctrlSizeLarge => 'Большой';

  @override
  String get ctrlSizeExtraLarge => 'Огромный';

  @override
  String get ctrlSwipeSensitivity => 'Чувствительность свайпа';

  @override
  String get ctrlSensitivityLow => 'Низкая';

  @override
  String get ctrlSensitivityNormal => 'Обычная';

  @override
  String get ctrlSensitivityHigh => 'Высокая';

  @override
  String get ctrlIntroTitle => 'Выберите управление';

  @override
  String get ctrlIntroBody =>
      'Свайпы, крестовина, кнопки поворота или стик: управляйте так, как вам удобно. Сменить можно в любой момент.';

  @override
  String get ctrlIntroTune =>
      'Увеличьте кнопки, переместите крестовину или настройте чувствительность свайпа в Настройках → Управление или в меню паузы.';

  @override
  String get ctrlIntroPlay => 'Играть';

  @override
  String get abTitle => 'Об игре';

  @override
  String get abSubtitle => 'Игра и человек, который её делает.';

  @override
  String get abTheGame => 'Игра';

  @override
  String get abGameStory =>
      'Snake Classic — та самая змейка из детства, переделанная для сегодняшнего дня. Одно касание, и вы уже играете: 8 режимов, 11 нарисованных миров, новое ежедневное испытание и живые дуэли 1 на 1. Без лишнего и без спешки. Только вы, змейка и следующее яблоко.';

  @override
  String get abInside => 'Что внутри';

  @override
  String get abYourStory => 'Ваша история';

  @override
  String get abNoGamesYet =>
      'Ваша история начнётся с первой игры. Вперёд, яблоко ждёт.';

  @override
  String get abStatGames => 'Игры';

  @override
  String get abStatBest => 'Рекорд';

  @override
  String get abStatFood => 'Съедено яблок';

  @override
  String get abStatTime => 'Время в игре';

  @override
  String abPlayingSince(String date) {
    return 'Играете с $date';
  }

  @override
  String get abMadeBy => 'Автор';

  @override
  String get abDevRole => 'Независимый разработчик';

  @override
  String get abDevNote =>
      'Привет, я Пранта. Я делаю Snake Classic один, и каждое обновление начинается с того, что пишут игроки. Если что-то не так или есть идея, буду рад её услышать.';

  @override
  String get abWebsite => 'Сайт';

  @override
  String get abFeedback => 'Написать отзыв';

  @override
  String get abFeedbackSub => 'Идеи, ошибки, что угодно';

  @override
  String get abThanks => 'Спасибо';

  @override
  String get abThanksBody =>
      'Всем, кто играет, ставит оценки и пишет: спасибо. Благодаря вам змейка продолжает расти.';

  @override
  String get crChipHowToPlay => 'Как играть';

  @override
  String get tuTitle => 'Новая тема открыта';

  @override
  String tuBody(String theme) {
    return 'Тема $theme твоя на ближайшие 24 часа. Попробуй её сейчас или выбери позже в настройках или в магазине.';
  }

  @override
  String get tuTry => 'Попробовать';

  @override
  String get tuLater => 'Позже';

  @override
  String get storeProOneTime =>
      'Хотите заплатить один раз? «Убрать рекламу» — разовая покупка.';

  @override
  String get storeProDownloads => 'Более 50 000 загрузок. Спасибо!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ в Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return 'КОРОЧЕ НА $count';
  }

  @override
  String get hintBonus => 'Золотая еда: 25 очков';

  @override
  String get hintSpecial => 'Звезда: 50 очков';

  @override
  String get hintGolden => 'Золотое яблоко: 100 очков!';

  @override
  String get hintBerry => 'Синяя ягода: вы короче на 3';

  @override
  String get hintSpeed => 'Ускорение: быстрее, и очки вдвойне';

  @override
  String get hintShield => 'Щит: проходите сквозь стены и себя';

  @override
  String get hintScore => 'Двойные очки за каждый кусочек';

  @override
  String get hintSlow => 'Замедление: больше времени на поворот';

  @override
  String get hintMagnet => 'Магнит: еда рядом сама летит к вам';

  @override
  String get hintRewind => 'Перемотка: следующий удар отменится';

  @override
  String lbLevelGift(String level) {
    return 'УР $level · БОНУСНОЕ УСИЛЕНИЕ';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'УСКОРЕНИЕ · ×2 · $secsс';
  }

  @override
  String get goTipTap =>
      'Совет: коснитесь поля с той стороны, куда нужно повернуть.';

  @override
  String get goTipWall => 'Совет: поворачивайте за несколько клеток до стены.';

  @override
  String get goTipTail => 'Совет: оставляйте место между головой и хвостом.';

  @override
  String goTryMode(String mode) {
    return 'ПОПРОБУЙТЕ $mode';
  }

  @override
  String get pfTitle => 'Расскажите, что не так';

  @override
  String get pfRowSubtitle => 'Сообщение придёт прямо разработчику';

  @override
  String get pfControls => 'Управление';

  @override
  String get pfAds => 'Реклама';

  @override
  String get pfPerformance => 'Тормозит или глючит';

  @override
  String get pfOther => 'Другое';

  @override
  String get pfMessage => 'Что случилось?';

  @override
  String get pfMessageOptional => 'Что случилось? (необязательно)';

  @override
  String get pfSentWith =>
      'Отправляется вместе с версией игры, моделью телефона и настройками управления.';

  @override
  String get pfFailed => 'Не удалось сохранить. Попробуйте ещё раз.';

  @override
  String get ccQuestion => 'Как вам управление?';

  @override
  String get ccGood => 'Хорошо';

  @override
  String get ccNotGreat => 'Не очень';

  @override
  String get ccPickTitle => 'Подберите удобное';

  @override
  String get ccPickBody =>
      'Нажмите на управление, чтобы сменить его. Сохраняется сразу.';

  @override
  String get ccPickDone => 'Готово';

  @override
  String get raceTitle => 'Гонка с рекордом';

  @override
  String get raceLine =>
      'Догоните прозрачную змейку своей лучшей игры. Та же еда, без бонусов.';

  @override
  String get raceSetPace => 'ЗАДАЙТЕ ТЕМП';

  @override
  String raceAhead(String gap) {
    return 'ВПЕРЕДИ НА $gap';
  }

  @override
  String raceBehind(String gap) {
    return 'ПОЗАДИ НА $gap';
  }

  @override
  String get raceEven => 'ВРОВЕНЬ';

  @override
  String get raceAgain => 'Ещё гонка';

  @override
  String get raceCourse => 'Трасса';

  @override
  String get raceRival => 'Соперник';

  @override
  String get raceRivalBest => 'Лучшая гонка';

  @override
  String get raceRivalLast => 'Последняя гонка';

  @override
  String get raceNoRun => 'гонок ещё нет';

  @override
  String get raceNewFood => 'Новый порядок еды на этой трассе';

  @override
  String get raceNewFoodConfirm =>
      'Ваш рекорд здесь будет стёрт. Нажмите ещё раз, чтобы подтвердить.';

  @override
  String get raceStart => 'Гонка';

  @override
  String get raceTookLead => 'ВЫ ВЫРВАЛИСЬ ВПЕРЁД';

  @override
  String get raceRivalDone => 'ПРОШЛАЯ ГОНКА ЗАКОНЧИЛАСЬ ЗДЕСЬ';

  @override
  String get raceNewBest => 'НОВЫЙ РЕКОРД! ПРОДОЛЖАЙТЕ';

  @override
  String raceWonBy(String n) {
    return 'ПОБЕДА: +$n';
  }

  @override
  String raceLostBy(String n) {
    return 'ПОРАЖЕНИЕ: −$n';
  }

  @override
  String get raceTied => 'НИЧЬЯ';

  @override
  String raceStreak(String n) {
    return 'ПОБЕД ПОДРЯД: $n';
  }

  @override
  String get raceYou => 'Вы';

  @override
  String get shareAppTitle => 'Поделиться Snake Classic';

  @override
  String get shareAppSub => 'Отправьте игру другу';

  @override
  String get shareAppText => 'Я играю в Snake Classic. Побей мой рекорд!';

  @override
  String get shareScoreLabel => 'Поделиться результатом';

  @override
  String shareScoreText(String score) {
    return 'Мой результат в Snake Classic: $score. Сможешь лучше?';
  }

  @override
  String get shareRoomLabel => 'Поделиться кодом комнаты';

  @override
  String shareRoomText(String code) {
    return 'Сыграй со мной в Snake Classic! Код моей комнаты: $code';
  }

  @override
  String get updCheckTitle => 'Проверить обновления';

  @override
  String updCheckVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get updCheckChecking => 'Проверяем…';

  @override
  String get updCheckUpToDate => 'У вас последняя версия';

  @override
  String get updCheckFailed => 'Не удалось проверить. Попробуйте позже.';

  @override
  String get notifBlockedTitle => 'Уведомления отключены';

  @override
  String get notifBlockedSub =>
      'Их блокирует телефон. Нажмите, чтобы включить.';

  @override
  String get updateFailedTitle => 'Обновление не завершилось';

  @override
  String get updateFailedBody =>
      'Ваш прогресс сохранён, можно играть дальше. Попробуйте ещё раз или обновите игру в Google Play.';

  @override
  String get updateOpenPlay => 'Открыть Google Play';

  @override
  String get continueRunTitle => 'Продолжить игру?';

  @override
  String continueRunBody(String score, String level) {
    return 'Счёт $score, уровень $level. Змейка там же, где вы её оставили.';
  }

  @override
  String get continueRunNew => 'НОВАЯ ИГРА';

  @override
  String get mazesTitle => 'Лабиринты';

  @override
  String get mazesHow =>
      '20 лабиринтов, в каждом 3 жизни. Сохраните все и получите 3 звезды.';

  @override
  String mazeName(String n) {
    return 'ЛАБИРИНТ $n';
  }

  @override
  String mazeGoal(String n) {
    return 'НУЖНО СЪЕСТЬ: $n';
  }

  @override
  String get mazeCleared => 'ЛАБИРИНТ ПРОЙДЕН';

  @override
  String get mazeNext => 'ДАЛЬШЕ';

  @override
  String get mazeAll => 'ВСЕ ЛАБИРИНТЫ';

  @override
  String mazeStars(String n) {
    return 'Звёзды: $n из 3';
  }

  @override
  String get mazeLocked => 'Сначала пройдите предыдущий лабиринт';

  @override
  String get stepTitle => 'Пошаговый режим';

  @override
  String get stepHow =>
      'Змейка движется, только когда ходите вы. Доберитесь до яблока, пока не кончились ходы.';

  @override
  String get stepStart => 'ОДИН СВАЙП ИЛИ КАСАНИЕ = ОДИН ХОД';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ХОДА',
      many: '$n ХОДОВ',
      few: '$n ХОДА',
      one: '$n ХОД',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'НЕТ ХОДОВ';

  @override
  String get stepOutLine => 'Ходы кончились. Яблоко ждало.';

  @override
  String get stepBoxedTitle => 'ТУПИК';

  @override
  String get stepBoxedLine => 'Змейка со всех сторон. И вся ваша.';

  @override
  String get goalsTitle => 'ПЕРВЫЕ ЦЕЛИ';

  @override
  String goalEat(int n) {
    return 'Съешьте $n яблок';
  }

  @override
  String goalScore(int n) {
    return 'Наберите $n очков за игру';
  }

  @override
  String get goalPowerUp => 'Поймайте усиление';

  @override
  String goalPlay(int n) {
    return 'Сыграйте $n игр';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Осталось $n',
      many: 'Осталось $n',
      few: 'Осталось $n',
      one: 'Последняя',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Цель выполнена! Осталось $n',
      many: 'Цель выполнена! Осталось $n',
      few: 'Цель выполнена! Осталось $n',
      one: 'Цель выполнена! Осталась последняя',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward =>
      'Выполните 6 первых целей и получите змейку «Росток»';

  @override
  String get goalsAllDone => 'Все первые цели выполнены';

  @override
  String get goalsEarned => 'Змейка «Росток» ваша';

  @override
  String get skinSprout => 'Змейка «Росток»';

  @override
  String get skinSproutDesc =>
      'Молодая зелёная змейка с двумя листиками на голове';

  @override
  String get streakForgiven => 'Один пропущенный день прощается';

  @override
  String goBestThenMode(String mode) {
    return 'Новый рекорд! Теперь попробуйте $mode';
  }

  @override
  String get practiceTitle => 'ПОВТОРИТЬ ЭТОТ МОМЕНТ';

  @override
  String get practiceHow => 'Тренировка. Здесь ничего не засчитывается.';

  @override
  String get practiceMadeIt => 'ПОЛУЧИЛОСЬ';

  @override
  String get practiceAgain => 'ЕЩЁ РАЗ';

  @override
  String get practiceBack => 'НАЗАД';

  @override
  String get dailyBoardTitle => 'Поле дня';

  @override
  String get dailyBoardHow =>
      'Одно поле и одна еда для всех. Засчитывается ваша лучшая игра.';

  @override
  String get dailyBoardToday => 'Сегодня';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n игрока',
      many: '$n игроков',
      few: '$n игрока',
      one: '$n игрок',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'ЛУЧШИЙ ЗА ДЕНЬ: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rank-е место из $total';
  }

  @override
  String get dailyBoardSee => 'Открыть рейтинг';

  @override
  String get dailyBoardNotPlayed => 'Здесь нет ваших игр';

  @override
  String get dailyBoardWaiting => 'Ваша лучшая игра ещё не отправлена';

  @override
  String get dailyBoardEmpty => 'На этом поле никто не играл';
}
