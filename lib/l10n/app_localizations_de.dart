// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get settingsSectionLanguage => 'SPRACHE';

  @override
  String get languageSystemDefault => 'Systemstandard';

  @override
  String get languageSystemDefaultSubtitle => 'Wie die Sprache deines Geräts';

  @override
  String get commonCancel => 'Zurück';

  @override
  String get mpOpponent => 'Gegner';

  @override
  String get mpTimeUpDraw => 'Zeit abgelaufen — Gleichstand!';

  @override
  String get mpTimeUpYouWon => 'Zeit abgelaufen — du hattest mehr Punkte.';

  @override
  String get mpTimeUpYouLost =>
      'Zeit abgelaufen — dein Gegner hatte mehr Punkte.';

  @override
  String get mpMutualCrashDraw => 'Beide Schlangen gecrasht — unentschieden!';

  @override
  String get mpMutualCrashYouWon =>
      'Beide Schlangen gecrasht — du hattest mehr Punkte.';

  @override
  String get mpMutualCrashYouLost =>
      'Beide Schlangen gecrasht — dein Gegner hatte mehr Punkte.';

  @override
  String get mpMatchCancelled => 'Das Match wurde abgebrochen.';

  @override
  String get mpLastSnakeStanding =>
      'Dein Gegner ist gecrasht. Deine Schlange ist die letzte!';

  @override
  String get mpDeathWall => 'Du bist in die Wand gekracht.';

  @override
  String get mpDeathSelf => 'Du bist in dich selbst gekracht.';

  @override
  String get mpDeathOpponent => 'Du bist in deinen Gegner gekracht.';

  @override
  String get mpDeathHeadOn => 'Frontal gecrasht!';

  @override
  String get mpDeathForfeit => 'Zu lange getrennt — Match verloren.';

  @override
  String get mpBetterLuck => 'Nächstes Mal klappt’s!';

  @override
  String get mpRewardProcessing => 'Belohnung kommt gleich…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count Münzen',
      one: '+$count Münze',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Match verlassen?';

  @override
  String get mpLeaveGameBody =>
      'Das Match läuft auf dem Server weiter — wenn du gehst, verlierst du.';

  @override
  String get mpLeave => 'Gehen';

  @override
  String get mpReconnecting => 'VERBINDE NEU…';

  @override
  String get mpReconnectingBody => 'Das Match läuft auf dem Server noch.';

  @override
  String get mpGetReady => 'AUF DIE PLÄTZE';

  @override
  String get mpDroppingIntoArena => 'Ab in die Arena…';

  @override
  String get mpWaitingPlayer => 'Warten…';

  @override
  String get mpOut => 'RAUS';

  @override
  String get mpLength => 'LÄNGE';

  @override
  String get mpReconnectingInline => 'verbindet neu…';

  @override
  String get puSpeedBoost => 'Tempo-Boost';

  @override
  String get puInvincibility => 'Unbesiegbarkeit';

  @override
  String get puScoreMultiplier => 'Punkte-Multiplikator';

  @override
  String get puSlowMotion => 'Zeitlupe';

  @override
  String get homeNoAdReady =>
      'Noch keine Werbung bereit — versuch es in ein paar Sekunden erneut.';

  @override
  String get homeFreeSpeedBoostTitle => 'Gratis-Tempo-Boost';

  @override
  String get homeFreeSpeedBoostBody =>
      'Sieh dir eine kurze Werbung an und hol dir einen Gratis-Tempo-Boost für deine Ausrüstung. Er startet 5 Sekunden nach Beginn deiner nächsten Runde.';

  @override
  String get homeNotNow => 'Später';

  @override
  String get homeWatchAd => 'Werbung ansehen';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Gratis-Tempo-Boost ist in deiner Ausrüstung!';

  @override
  String get homeAdNotFinished =>
      'Werbung abgebrochen — sieh sie ganz an, um die Belohnung zu bekommen.';

  @override
  String get homeStartPlaying => 'JETZT SPIELEN';

  @override
  String get settingsSectionVisual => 'GRAFIK';

  @override
  String get settingsSectionNotifications => 'MITTEILUNGEN';

  @override
  String get settingsSectionUserProfile => 'PROFIL';

  @override
  String get settingsSectionHelp => 'HILFE & TUTORIAL';

  @override
  String get settingsSectionLegal => 'RECHTLICHES';

  @override
  String get settingsSectionPremium => 'PREMIUM-FUNKTIONEN';

  @override
  String get settingsSnapMovement => 'Rasterbewegung';

  @override
  String get settingsSnapMovementSubtitle =>
      'Feld für Feld wie im Original. Jeder Richtungswechsel sitzt sofort.';

  @override
  String get gameTurnLeft => 'Links abbiegen';

  @override
  String get gameTurnRight => 'Rechts abbiegen';

  @override
  String get gameTurnControls => 'Lenktasten';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Schieben zum Lenken';

  @override
  String get wtControlOptionsTitle => 'Wischen liegt dir nicht?';

  @override
  String get wtControlOptionsMsg =>
      'Lieber Tasten? Drück auf Pause und wähl ein D-Pad, zwei große Lenktasten oder einen schwebenden Joystick. Mit der Rasterbewegung sitzt jeder Richtungswechsel sofort. Alles findest du auch unter Optionen → Steuerung.';

  @override
  String get insTurnButtons => 'Lenktasten';

  @override
  String get insTurnButtonsDesc =>
      'Zwei große Tasten in den Ecken: links abbiegen, rechts abbiegen. Umkehren geht nicht';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Tippe irgendwo in den Steuerbereich und schieb nach oben, unten, links oder rechts';

  @override
  String get insSnap => 'Rasterbewegung';

  @override
  String get insSnapDesc =>
      'Feld für Feld wie im Original, damit jeder Richtungswechsel sofort sitzt';

  @override
  String get settingsOnScreenControls => 'Bildschirmtasten';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, Lenktasten oder Joystick — wähl sie bei der Tastenanordnung';

  @override
  String get settingsDPadPosition => 'D-Pad-Position';

  @override
  String get settingsDesktopControls => 'Desktop-/Web-Steuerung';

  @override
  String get settingsArrowKeys => 'Pfeiltasten';

  @override
  String get settingsWasdKeys => 'WASD-Tasten';

  @override
  String get settingsSpacebar => 'Leertaste';

  @override
  String get settingsMouseClick => 'Mausklick';

  @override
  String get settingsChangeDirection => 'Richtung ändern';

  @override
  String get settingsPauseResume => 'Pause/Weiter';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Touch-Steuerung (falls verfügbar)';

  @override
  String get settingsTouchControls => 'Touch-Steuerung';

  @override
  String get settingsSwipeGestures => 'Wischgesten';

  @override
  String get settingsTapScreen => 'Display antippen';

  @override
  String get settingsSwipeUp => 'Nach oben wischen ↑';

  @override
  String get settingsSwipeDown => 'Nach unten wischen ↓';

  @override
  String get settingsSwipeLeft => 'Nach links wischen ←';

  @override
  String get settingsSwipeRight => 'Nach rechts wischen →';

  @override
  String get settingsMoveSnakeUp => 'Schlange nach oben lenken';

  @override
  String get settingsMoveSnakeDown => 'Schlange nach unten lenken';

  @override
  String get settingsMoveSnakeLeft => 'Schlange nach links lenken';

  @override
  String get settingsMoveSnakeRight => 'Schlange nach rechts lenken';

  @override
  String get settingsGameModeLocked =>
      'Beende erst deine Runde, um den Modus zu ändern';

  @override
  String get settingsEasyNote =>
      'Münzen, XP und Erfolge zählen auch auf Leicht — nur Rekorde und Ranglisten pausieren.';

  @override
  String get settingsDifficultyLocked =>
      'Beende erst deine Runde, um den Härtegrad zu ändern.';

  @override
  String get settingsBoardSizeLocked =>
      'Beende erst deine Runde, um die Feldgröße zu ändern';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Wie lange der Crash erklärt wird';

  @override
  String get settingsScreenShake => 'Bildschirmwackeln';

  @override
  String get settingsScreenShakeSubtitle =>
      'Bild wackelt bei Crashs und besonderen Momenten';

  @override
  String get settingsBrowseThemes => 'THEMES ANSEHEN';

  @override
  String get settingsSnakeTrail => 'Spureffekte';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Zeigt eine Partikelspur hinter der Schlange';

  @override
  String get settingsSectionDisplay => 'DISPLAY';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'bis $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Display wird geprüft…';

  @override
  String get settingsDisplayCurrentCaption =>
      'So oft aktualisiert sich dein Display gerade.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Dein Handy hält Snake Classic bei $rate Hz. Für mehr stell die Bildwiederholrate in den Display-Einstellungen deines Handys auf „Hoch“.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Der Energiesparmodus ist an. Dein Display bleibt vielleicht bei der Standardrate, bis du ihn ausschaltest.';

  @override
  String get settingsDisplayThermalNote =>
      'Dein Gerät ist warm. Zum Abkühlen läuft es eventuell eine Weile mit niedrigerer Rate. Das ist normal.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Dieses Display hat nur eine feste Bildwiederholrate, hier gibt es also nichts freizuschalten. Flüssiger geht es auf diesem Gerät nicht.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic läuft mit 60 Hz, außer du schaltest unter „Sound & Gefühl“ die höhere Rate ein. Höhere Raten wirken flüssiger und brauchen mehr Akku. Die Energiesparfunktion deines Geräts hat immer Vorrang.';

  @override
  String get settingsDisplaySupportedTitle => 'DIESES DISPLAY';

  @override
  String get settingsNotifDailyReminder => 'Tägliche Erinnerung';

  @override
  String get settingsNotifTournament => 'Turnier-News';

  @override
  String get settingsNotifAchievement => 'Freigeschaltete Erfolge';

  @override
  String get settingsNotifSocial => 'Neues von Freunden';

  @override
  String get settingsNotifSpecialEvents => 'Sonderevents';

  @override
  String get settingsNotSet => 'Nicht gesetzt';

  @override
  String get settingsUsername => 'Nutzername';

  @override
  String get settingsGuestAccount => 'Gastkonto';

  @override
  String get accountSwitchTitle => 'Mit bestehendem Konto anmelden?';

  @override
  String get accountSwitchBody =>
      'Wurde mit diesem Konto schon Snake Classic gespielt, wird dessen Fortschritt wiederhergestellt und gilt ab dann für dich. Münzen, Punkte und Statistik von diesem Gerät werden nicht übernommen.\n\nWillst du den Fortschritt dieses Geräts behalten, nimm ein Konto, mit dem du noch nie gespielt hast.';

  @override
  String get accountSwitchConfirm => 'Trotzdem anmelden';

  @override
  String get settingsAuthenticatedAccount => 'Angemeldetes Konto';

  @override
  String get accountNotBackedUpTitle => 'Nicht gesichert';

  @override
  String get accountNotBackedUpBody =>
      'Dieser Fortschritt hängt an dieser Installation. Melde dich an, um ihn nach einer Neuinstallation oder auf einem neuen Handy zurückzubekommen.';

  @override
  String get settingsChangeUsername => 'NUTZERNAMEN ÄNDERN';

  @override
  String get settingsGuestSignInHint =>
      'Melde dich an: Fortschritt sichern und mit Freunden spielen';

  @override
  String get settingsUsernameVisibleHint =>
      'Freunde und Ranglisten zeigen deinen Nutzernamen';

  @override
  String get settingsReplayTutorial => 'TUTORIAL ZEIGEN';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Startseiten-Tour oder Spiel-Tutorial noch einmal ansehen';

  @override
  String get settingsAboutCredits => 'ÜBER & CREDITS';

  @override
  String get settingsAboutCreditsSubtitle => 'App-Version, Credits und Links';

  @override
  String get settingsRateApp => 'SPIEL BEWERTEN';

  @override
  String get settingsRateAppSubtitleIos =>
      'Macht’s Spaß? Schreib eine Bewertung im App Store';

  @override
  String get settingsRateAppSubtitle =>
      'Macht’s Spaß? Schreib uns eine Bewertung!';

  @override
  String get settingsAdPrivacy => 'DATENSCHUTZ & WERBEAUSWAHL';

  @override
  String get settingsAdPrivacySubtitle =>
      'Zustimmung zu personalisierter Werbung verwalten';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Die Datenschutzoptionen für Werbung sind gerade nicht verfügbar.';

  @override
  String get settingsReplayDialogTitle => 'Tutorial zeigen';

  @override
  String get settingsReplayDialogBody =>
      'Welches Tutorial willst du noch mal sehen?';

  @override
  String get settingsHomeTour => 'Startseiten-Tour';

  @override
  String get settingsGameTutorial => 'Spiel-Tutorial';

  @override
  String get settingsPrivacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String get settingsPrivacyPolicyButton => 'DATENSCHUTZERKLÄRUNG';

  @override
  String get settingsTermsTitle => 'Nutzungsbedingungen';

  @override
  String get settingsTermsButton => 'NUTZUNGSBEDINGUNGEN';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Die Zahlung wird bei Kaufbestätigung deinem App Store-Konto belastet. Das Abo verlängert sich automatisch zum gleichen Preis und um die gleiche Laufzeit, wenn es nicht mindestens 24 Stunden vor Ende des laufenden Zeitraums gekündigt wird. Nach dem Kauf kannst du es jederzeit in deinen Kontoeinstellungen verwalten oder kündigen.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Die Zahlung wird bei Kaufbestätigung deinem Google Play-Konto belastet. Das Abo verlängert sich automatisch zum gleichen Preis und um die gleiche Laufzeit, wenn es nicht mindestens 24 Stunden vor Ende des laufenden Zeitraums gekündigt wird. Nach dem Kauf kannst du es jederzeit in deinen Google Play-Aboeinstellungen verwalten oder kündigen.';

  @override
  String get legalTermsEulaLink => 'Nutzungsbedingungen (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Nutzernamen ändern';

  @override
  String get settingsCurrentLabel => 'Aktuell:';

  @override
  String get settingsUsernameDialogBody =>
      'Wähl einen einzigartigen Nutzernamen, der dich im Spiel vertritt.';

  @override
  String get settingsEnterNewUsername => 'Neuen Nutzernamen eingeben';

  @override
  String get settingsUsernameRules =>
      '• 3-20 Zeichen\n• Muss mit einem Buchstaben beginnen\n• Nur Buchstaben, Zahlen und Unterstriche';

  @override
  String get settingsUsernameUpdateFailed =>
      'Nutzername konnte nicht geändert werden';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nutzername geändert zu „$name“';
  }

  @override
  String get settingsUpdate => 'Ändern';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Premium-Status';

  @override
  String get settingsActiveSubscription => 'Aktives Abo';

  @override
  String get settingsUnlockPremium => 'Premium-Funktionen freischalten';

  @override
  String settingsRenews(String date) {
    return 'Verlängerung: $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Zu Pro wechseln';

  @override
  String get settingsRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get settingsPurchaseHistory => 'Kaufverlauf';

  @override
  String get settingsSnakeCosmetics => 'Schlangen-Looks';

  @override
  String get settingsBattlePass => 'Battle Pass';

  @override
  String settingsTier(int tier) {
    return 'Stufe $tier';
  }

  @override
  String get settingsRestoring => 'Stelle Käufe wieder her...';

  @override
  String get settingsRestored => 'Käufe wiederhergestellt!';

  @override
  String get settingsRestoreFailed =>
      'Wiederherstellen fehlgeschlagen. Bitte versuch es erneut.';

  @override
  String get settingsNoPurchases => 'Keine Käufe gefunden';

  @override
  String get settingsUnknown => 'Unbekannt';

  @override
  String settingsStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Datum: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Kauf #$number';
  }

  @override
  String get settingsDataParseError => 'Daten nicht lesbar';

  @override
  String get settingsClose => 'Zurück';

  @override
  String get settingsHistoryLoadFailed =>
      'Kaufverlauf konnte nicht geladen werden';

  @override
  String get settingsUnknownDate => 'Datum unbekannt';

  @override
  String get mpLobbyNoFriends =>
      'Noch keine Freunde — füg welche im Bereich Freunde hinzu!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'In Raum $code einladen';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 $name ist eingeladen!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Einladung nicht gesendet — versuch es erneut';

  @override
  String get mpLobbyOffline =>
      'Du bist offline. Für Versus brauchst du Internet.';

  @override
  String get mpLobbyGo => 'LOS!';

  @override
  String get mpLobbyGetReady => 'Auf die Plätze!';

  @override
  String get mpLobbyRoomCodeCopied => 'Raumcode kopiert!';

  @override
  String get mpLobbyFinding => 'SUCHE...';

  @override
  String get mpLobbySearching => 'SUCHE GEGNER...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spieler',
      one: '$count Spieler',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Warteschlange: Platz $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'VERBINDUNG WEG';

  @override
  String get mpLobbyConnectionLostBody =>
      'Während der Suche ist deine Verbindung abgebrochen.\nPrüf WLAN oder mobile Daten und versuch es erneut.';

  @override
  String get mpLobbyTimedOutTitle => 'NOCH KEIN MATCH';

  @override
  String get mpLobbyTimedOutBody =>
      'Diese Suche hat zu lange gedauert.\nVersuch es erneut — meist dauert es keine Minute.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Verbindung weg — warte auf Neuverbindung…';

  @override
  String get mpLobbyUnreachableTitle => 'GEGNERSUCHE NICHT ERREICHBAR';

  @override
  String get mpLobbyUnreachableBody =>
      'Wir konnten den Server nicht erreichen.\nPrüf deine Verbindung und versuch es erneut.';

  @override
  String get mpLobbyGoBack => 'ZURÜCK';

  @override
  String get mpLobbyTryAgain => 'ERNEUT VERSUCHEN';

  @override
  String get mpLobbyJoinRoom => 'RAUM BEITRETEN';

  @override
  String get mpLobbyEnterRoomCode => 'Raumcode eingeben';

  @override
  String get mpLobbyWaitingForPlayer => 'Warte auf Mitspieler...';

  @override
  String get mpLobbyStartGame => 'MATCH STARTEN';

  @override
  String get mpLobbyWaitingForHost => 'Warte, bis der Host startet...';

  @override
  String get mpLobbyReadyDone => 'BEREIT!';

  @override
  String get mpModeClassicDesc => 'Klassisches Schlangenduell';

  @override
  String get mpModeSpeedDesc => 'Wird mit der Zeit immer schneller';

  @override
  String get mpModeSurvivalDesc => 'Die letzte Schlange gewinnt';

  @override
  String get mpModePowerUpDesc => 'Überall Power-ups!';

  @override
  String get mpStatusWaiting => 'Wartet';

  @override
  String get mpStatusReady => 'Bereit';

  @override
  String get mpStatusPlaying => 'Spielt';

  @override
  String get mpStatusCrashed => 'Gecrasht';

  @override
  String get mpStatusDisconnected => 'Getrennt';

  @override
  String get goNoAdAvailable =>
      'Gerade keine Werbung verfügbar, versuch es gleich noch mal';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Verdoppelt — +$count Bonusmünzen!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count Bonusmünzen fürs Ansehen!';
  }

  @override
  String goClaimedTotal(Object count) {
    return '$count Münzen aus Tages-Challenges abgeholt!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'TURNIERPUNKTE GESENDET!';

  @override
  String get goRibbonTournamentFailed =>
      'PUNKTE NICHT GESENDET — VERBINDUNG PRÜFEN';

  @override
  String get goRibbonTournamentSubmitting => 'SENDE TURNIERPUNKTE…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Kurze Werbung vor der nächsten Runde · +$count Münzen';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Vor der nächsten Runde läuft kurz Werbung';

  @override
  String get adBreakStarting => 'Werbung startet…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Münzen';

  @override
  String get storeTabThemes => 'Themes';

  @override
  String get storeTabSkins => 'Skins';

  @override
  String get storeTabTrails => 'Spuren';

  @override
  String get storeTabPowerUps => 'Power-ups';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '${multiplier}x BONUS';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Hol dir das Abo, bevor dein Gratis-Pro endet';

  @override
  String get storeMonthly => '1 Monat';

  @override
  String get storeYearly => '1 Jahr';

  @override
  String get storePerMonth => '/Monat';

  @override
  String get storePerYear => '/Jahr';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days Tage gratis testen';
  }

  @override
  String get storeStartFreeTrial => 'Gratis testen';

  @override
  String storePlanDisplayName(Object title) {
    return 'Abo $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Wird geprüft…';

  @override
  String get storeYoureOnFreePro => 'Du hast gerade Gratis-Pro!';

  @override
  String get storeFreePro => 'Gratis-Pro';

  @override
  String get storeProMonthly => 'Pro monatlich';

  @override
  String get storeKeepPro => 'Pro behalten — Abo starten';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Endet bald';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Endet in $days T $hours h';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Endet in $hours h $minutes min';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Endet in $minutes min';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Kauf startet: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Abo nicht verfügbar. Bitte versuch es später erneut.';

  @override
  String get storePurchaseFailed => 'Kauf fehlgeschlagen. Versuch es erneut.';

  @override
  String get storePurchasePending =>
      'Zahlung steht aus. Dein Kauf wird freigeschaltet, sobald der Store sie bestätigt.';

  @override
  String get storeBuyCoins => 'Snake-Münzen kaufen';

  @override
  String get storeEarnFreeCoins => 'Gratis-Münzen verdienen';

  @override
  String get storeEarnPlay => 'Runde spielen';

  @override
  String get storeEarnPlayReward => '5 Münzen pro Runde';

  @override
  String get storeEarnDaily => 'Täglicher Login';

  @override
  String get storeEarnDailyReward => '10-50 Münzen täglich';

  @override
  String get storeEarnAchievements => 'Erfolge';

  @override
  String get storeEarnAchievementsReward => '25-100 Münzen';

  @override
  String get storeEarnTournaments => 'Turniere';

  @override
  String get storeEarnTournamentsReward => '100+ Münzen';

  @override
  String get storePopularBadge => 'BELIEBT';

  @override
  String storeBuyItem(Object name) {
    return '$name kaufen';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '$coins für $price kaufen?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Kaufen - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Kauf startet: $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Nicht verfügbar. Bitte versuch es später erneut.';

  @override
  String get storeUnlockedWithPro => 'Mit Pro freigeschaltet';

  @override
  String get storeIncludedWithPro => 'In Snake Classic Pro enthalten';

  @override
  String get storeProBannerThemesOwned =>
      'Mit deinem Abo gehören dir hier alle Themes.';

  @override
  String get storeProBannerThemesUpsell =>
      'Hol dir Pro und schalte hier alle Themes frei — ganz ohne Einzelkauf.';

  @override
  String get storeProBannerSkinsOwned =>
      'Mit deinem Abo gehören dir hier alle Skins.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Hol dir Pro und schalte hier alle Skins frei — ganz ohne Einzelkauf.';

  @override
  String get storeProBannerTrailsOwned =>
      'Mit deinem Abo gehören dir hier alle Spuren.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Hol dir Pro und schalte hier alle Spuren frei — ganz ohne Einzelkauf.';

  @override
  String get storePremiumThemes => 'Premium-Themes';

  @override
  String get storeFreeThemes => 'Gratis-Themes';

  @override
  String get storeFreeThemesSubtitle =>
      'Immer verfügbar — wechsle jederzeit zurück.';

  @override
  String get storeAllThemesBundle => 'Paket mit allen Themes';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Alle 6 Premium-Themes · 33% sparen';

  @override
  String get storeRemoveAdsTitle => 'Werbung entfernen';

  @override
  String get storeRemoveAdsSubtitle =>
      'Einmalkauf · keine Banner, keine Pop-up-Werbung. Bonuswerbung bleibt freiwillig.';

  @override
  String get storeRemoveAdsOwned => 'WERBUNG ENTFERNT';

  @override
  String get storePillVerifying => 'WIRD GEPRÜFT';

  @override
  String get storePillOwned => 'IM BESITZ';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRATIS';

  @override
  String get storePillActive => 'AKTIV';

  @override
  String get storePillApply => 'NUTZEN';

  @override
  String get storeThemeDescClassic => 'Der Original-Look';

  @override
  String get storeThemeDescModern => 'Klar und minimalistisch';

  @override
  String get storeThemeDescNeon => 'Leuchtende Neonnächte';

  @override
  String get storeThemeDescRetro => 'Neon-Arcade der 80er';

  @override
  String get storeThemeDescSpace => 'Kosmisches Sternenfeld';

  @override
  String get storeThemeDescOcean => 'Blau der Tiefsee';

  @override
  String get storeThemeDescCyberpunk => 'Grelles Cyan & Pink';

  @override
  String get storeThemeDescForest => 'Smaragdgrüner Dschungel';

  @override
  String get storeThemeDescDesert => 'Canyon + Kaktus-Türkis';

  @override
  String get storeThemeDescCrystal => 'Eisiges Kristallblau';

  @override
  String get storeThemeDescMiamiNights =>
      'Neon-Sonnenuntergang und Palmennächte';

  @override
  String get promoMiamiTitle => 'NEUES THEME';

  @override
  String promoMiamiBody(String date) {
    return 'Der größte Spielestart des Jahres verdient einen Sonnenuntergang. Miami Nights ist da: Neon, Palmen und eine pinke Schlange. Gratis für alle bis zum $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Sicher? Gerade kostet es nichts, und du kannst es bis zum $date spielen. Danach kommt es in den Verkauf.';
  }

  @override
  String get promoMiamiSureYes => 'OK, ausprobieren';

  @override
  String get promoMiamiSureNo => 'Nein danke';

  @override
  String get promoMiamiTry => 'Gratis ausprobieren';

  @override
  String promoSleightherBody(String date) {
    return 'Schnee, Tannen und Lichterketten auf dem Spielfeld. Sleighther ist bis zum $date gratis für alle, danach ist es weg.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Gratis für alle bis zum $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return '$name für $price freischalten?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Kauf wird geprüft: $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Theme nicht verfügbar. Versuch es später erneut.';

  @override
  String get storeItemNotAvailable =>
      'Nicht verfügbar. Bitte versuch es später erneut.';

  @override
  String storeEquippedToast(Object name) {
    return '$name angelegt';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return '$name dauerhaft für $coins Münzen freischalten?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name gehört dir!';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Dir fehlen noch $coins Münzen.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Deine neuesten Münzen werden noch abgeglichen. Versuch es gleich noch mal.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Der Preis hat sich gerade geändert. Prüf ihn und versuch es erneut.';

  @override
  String get storeWeeklyPicks => 'Auswahl der Woche';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Gleiche Auswahl und Preise für alle. Neue Auswahl am $date.';
  }

  @override
  String get storeWeeklySale => 'ANGEBOT';

  @override
  String get storeCoinLadder => 'Mehr für Münzen';

  @override
  String coinGoalAffordable(String item) {
    return 'Jetzt drin: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ bis $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Für Käufe mit Münzen brauchst du eine Internetverbindung.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Du bist offline. Für Käufe brauchst du eine Internetverbindung.';

  @override
  String get storeOfflineUsdNotice =>
      'Du bist offline. Die Preise sind deshalb in US-Dollar angegeben und können von deinem lokalen Preis abweichen. Für Käufe brauchst du eine Internetverbindung.';

  @override
  String get storeUsdPricesNotice =>
      'Die Store-Preise wurden nicht geladen. Die Preise sind deshalb in US-Dollar angegeben und können von deinem lokalen Preis abweichen.';

  @override
  String get storePurchaseNeedsConnection =>
      'Der Store ist gerade nicht erreichbar. Prüf deine Internetverbindung und versuch es erneut.';

  @override
  String get storeCoinCosmeticBusy =>
      'Der Shop ist ausgelastet. Nichts wurde abgebucht, versuch es erneut.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Das gibt es gerade nicht für Münzen.';

  @override
  String get dbItemSpeedBoost => 'Tempo-Boost';

  @override
  String get dbItemXpBoost => '2× Saison-XP · 24 h';

  @override
  String get dbItemThemeDay => 'Premium-Theme · 1 Tag';

  @override
  String get storeTrialStart => '1 Tag testen · 2× Werbung';

  @override
  String get storeTrialOneLeft => '1 Tag testen · noch 1× Werbung';

  @override
  String get storeTrialHalfToast =>
      'Noch einmal Werbung, dann hast du es einen Tag.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name: 24 Stunden lang deins!';
  }

  @override
  String get storePreview => 'Vorschau';

  @override
  String get storePreviewTitle => 'Vorschau';

  @override
  String get storePreviewInGame => 'Im Spiel';

  @override
  String get storePreviewHome => 'Home';

  @override
  String get storePreviewNote =>
      'Nur zum Anschauen. Es ändert sich nichts, bis du es kaufst oder nutzt.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Neuer Test in $days T';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Noch $hours h deins · kauf es, um es zu behalten';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · noch $hours h';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Gratis-Tempo-Boost ist in deinem Inventar!';

  @override
  String get storeWatchAdTitle => 'Werbung ansehen — Gratis-Tempo-Boost';

  @override
  String get storeWatchAdReady => 'Legt 1 Tempo-Boost in deine Ausrüstung';

  @override
  String get storeWatchAdNotReady => 'Gerade keine Werbung verfügbar';

  @override
  String get puSpeedBoostDesc =>
      'Schnellere Schlange und 2× Punkte für 9 Sekunden (in Turnieren ohne Extrapunkte).';

  @override
  String get puInvincibilityDesc =>
      '8 Sekunden lang durch Wände und dich selbst hindurch.';

  @override
  String get puScoreMultiplierDesc => '13 Sekunden doppelte Punkte.';

  @override
  String get puSlowMotionDesc =>
      'Bremst das Spiel für mehr Präzision (10 Sekunden).';

  @override
  String get puMagnet => 'Magnet';

  @override
  String get puMagnetDesc => 'Zieht Futter in der Nähe ins Maul (10 Sekunden).';

  @override
  String get puRewind => 'Rücklauf';

  @override
  String get puRewindDesc =>
      'Wartet bis zu deinem Crash und spult dann 2 Sekunden zurück. Einmal pro Runde.';

  @override
  String get storePowerUpsInfo =>
      'Mit Münzen kaufen, dann vor der Runde im Setup unter AUSRÜSTUNG eins wählen — es startet nach 5 s im Spiel.';

  @override
  String get storePowerUps => 'Power-ups';

  @override
  String get storePowerUpBundles => 'Power-up-Pakete';

  @override
  String get storeBundlesSubtitle =>
      'Mehrere Power-up-Arten zum Vorteilspreis.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Zu wenig Münzen!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return '1× $name für $cost Münzen kaufen?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Kaufen - $cost Münzen';
  }

  @override
  String get storePurchaseFailedRetry =>
      'Kauf fehlgeschlagen. Versuch es erneut.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name ist in deiner Ausrüstung!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count Münzen';
  }

  @override
  String get storeBuyUpper => 'KAUFEN';

  @override
  String get storeNeedCoins => 'MÜNZEN FEHLEN';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name ist frei!';
  }

  @override
  String get modeClassic => 'Klassik';

  @override
  String get modeZen => 'Zen-Modus';

  @override
  String get modeSpeedChallenge => 'Tempo-Challenge';

  @override
  String get modeMultiFood => 'Multi-Futter';

  @override
  String get modeSurvival => 'Überleben';

  @override
  String get modeTimeAttack => 'Zeitjagd';

  @override
  String get modePowerUpMadness => 'Power-up-Wahnsinn';

  @override
  String get modePerfectGame => 'Perfektes Spiel';

  @override
  String get modeClassicDesc => 'Das klassische Snake-Spiel mit Wänden';

  @override
  String get modeZenDesc => 'Keine Wände - raus am Rand, drüben wieder rein';

  @override
  String get modeSpeedChallengeDesc =>
      'Wird rasend schnell schneller: maximale Challenge';

  @override
  String get modeMultiFoodDesc => 'Mehrmals Futter gleichzeitig';

  @override
  String get modeSurvivalDesc =>
      'Halte mit begrenzten Leben so lange wie möglich durch';

  @override
  String get modeTimeAttackDesc =>
      'Hol in begrenzter Zeit so viele Punkte wie möglich';

  @override
  String get modePowerUpMadnessDesc =>
      'Power-ups tauchen viel öfter auf — stürz dich ins Chaos';

  @override
  String get modePerfectGameDesc =>
      'Kreuze nie deinen eigenen Weg. Ein Schritt auf ein besuchtes Feld beendet die Runde.';

  @override
  String get diffEasy => 'Leicht';

  @override
  String get diffNormal => 'Normal';

  @override
  String get diffHard => 'Schwer';

  @override
  String get diffEasyDesc =>
      'Eine langsamere Schlange zum Einstieg. Punkte zählen nicht für Ranglisten.';

  @override
  String get diffNormalDesc => 'Das Originaltempo von Snake Classic.';

  @override
  String get diffHardDesc => 'Startet schnell und wird noch schneller.';

  @override
  String get themeClassic => 'Klassik';

  @override
  String get themeModern => 'Modern';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Weltall';

  @override
  String get themeOcean => 'Ozean';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Wald';

  @override
  String get themeDesert => 'Wüste';

  @override
  String get themeCrystal => 'Kristall';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Zeitlich begrenztes Wintertheme: Schnee und Lichterketten';

  @override
  String get sleightherNotifTitle => 'Sleighther ist da ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Ein Gratis-Wintertheme, nur bis zum $date. Tippe, um es auszuprobieren.';
  }

  @override
  String get dpadLeft => 'Links';

  @override
  String get dpadCenter => 'Mitte';

  @override
  String get dpadRight => 'Rechts';

  @override
  String get mpModeClassicBattle => 'Klassik-Duell';

  @override
  String get mpModeSpeedRun => 'Speedrun';

  @override
  String get mpModeSurvivalMode => 'Überlebensmodus';

  @override
  String get mpModePowerUpMadnessName => 'Power-up-Wahnsinn';

  @override
  String get commonClose => 'Zurück';

  @override
  String get commonRetry => 'Nochmal';

  @override
  String get pfSigningOut => 'Wird abgemeldet...';

  @override
  String get pfStatistics => 'Statistik';

  @override
  String get pfReplays => 'Replays';

  @override
  String get pfLoadingStats => 'Statistik wird geladen...';

  @override
  String get pfPowerUps => 'Power-ups';

  @override
  String get pfUpgradeTitle => 'Mit Google-Konto sichern';

  @override
  String get pfUpgradeSubtitle =>
      'Fortschritt sichern und auf allen Geräten abgleichen';

  @override
  String get pfBenefitSync => 'Fortschritt abgleichen';

  @override
  String get pfBenefitSyncSub => 'auf allen Geräten';

  @override
  String get pfBenefitLeaderboards => 'Globale Ranglisten';

  @override
  String get pfBenefitLeaderboardsSub => 'miss dich weltweit';

  @override
  String get pfBenefitSocial => 'Freunde & Community';

  @override
  String get pfBenefitSocialSub => 'vernetz dich mit anderen';

  @override
  String get pfSignInGoogle => 'Mit Google anmelden';

  @override
  String get pfSignInApple => 'Mit Apple anmelden';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Replays gespeichert',
      one: '$count Replay gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Kontoverwaltung';

  @override
  String get pfSignOut => 'Abmelden';

  @override
  String get pfDeleteAccount => 'Konto löschen';

  @override
  String get pfDangerZone => 'GEFAHRENZONE';

  @override
  String get pfDangerZoneNote =>
      'Löscht dein Konto und deinen Fortschritt dauerhaft. Das ist endgültig.';

  @override
  String get pfAppleUpgradeSuccess => 'Mit deinem Apple-Konto verknüpft! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Zu dieser Apple-ID gibt es schon ein Konto. Melde dich ab und dann mit Apple an.';

  @override
  String get pfUpgradeFailed =>
      'Verknüpfen fehlgeschlagen. Bitte versuch es erneut.';

  @override
  String get pfUpgradeError =>
      'Beim Verknüpfen des Kontos ist ein Fehler aufgetreten.';

  @override
  String get pfGoogleUpgradeSuccess => 'Mit deinem Google-Konto verknüpft! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Konto löschen?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Dein Konto und alles, was dazugehört, wird dauerhaft gelöscht:\n\n• Rekorde und Statistik\n• Münzen und gekaufte Artikel\n• Themes, Skins, Spuren und Power-ups\n• Fortschritt bei Battle Pass und Challenges\n• Ranglisteneinträge und Freunde\n\nDas lässt sich nicht rückgängig machen. Aktive Abos musst du separat kündigen, in den Einstellungen: $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'App-Store deines Geräts';

  @override
  String get pfAccountDeleted => 'Dein Konto wurde dauerhaft gelöscht.';

  @override
  String get pfDeleteFailed =>
      'Dein Konto wurde nicht gelöscht. Prüf deine Verbindung und versuch es erneut.';

  @override
  String get pfDeleteForever => 'Endgültig löschen';

  @override
  String get pfSignOutBody =>
      'Willst du dich wirklich abmelden?\n\nDein Fortschritt bleibt gespeichert, wenn du mit Google angemeldet bist.';

  @override
  String get pfSignedOut => 'Du bist abgemeldet 👋';

  @override
  String get stLoading => 'Statistik wird geladen...';

  @override
  String get stPerformanceOverview => 'Leistung im Überblick';

  @override
  String get stTotalGames => 'Runden gesamt';

  @override
  String get stWinStreak => 'Siegesserie';

  @override
  String get stGameActivity => 'Spielaktivität';

  @override
  String get stLongestGame => 'Längste Runde';

  @override
  String get stHighestLevel => 'Höchstes Level';

  @override
  String get stPerfectGames => 'Perfekte Runden';

  @override
  String get stFoodPowerUps => 'Futter & Power-ups';

  @override
  String get stPowerUpsUsed => 'Power-ups genutzt';

  @override
  String get stFavoriteFood => 'Lieblingsfutter';

  @override
  String get stFavoritePowerUp => 'Lieblings-Power-up';

  @override
  String get stPerformanceTrends => 'Leistungstrends';

  @override
  String get stOverallTrend => 'Gesamttrend';

  @override
  String get stRecentAverage => 'Schnitt zuletzt';

  @override
  String get stBestRecent => 'Bestwert zuletzt';

  @override
  String get stConsistency => 'Konstanz';

  @override
  String get stPlayPatterns => 'Spielverhalten (letzte 7 Tage)';

  @override
  String get stWeeklyTime => 'Zeit pro Woche';

  @override
  String get stMostActiveDay => 'Aktivster Tag';

  @override
  String get stDailyActivity => 'Aktivität pro Tag';

  @override
  String get stAchievementProgress => 'Erfolge: Fortschritt';

  @override
  String get stResetStatistics => 'STATISTIK ZURÜCKSETZEN';

  @override
  String get stResetTitle => 'Statistik zurücksetzen?';

  @override
  String get stResetBody =>
      'Deine gesamte Spielstatistik wird dauerhaft gelöscht. Das lässt sich nicht rückgängig machen.';

  @override
  String get stReset => 'Zurücksetzen';

  @override
  String get stNA => '–';

  @override
  String get stExcellent => 'Exzellent';

  @override
  String get stGood => 'Gut';

  @override
  String get stFair => 'Mittel';

  @override
  String get stPoor => 'Mau';

  @override
  String get stNone => 'Keins';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'letzte $count Runden',
      one: 'letzte Runde',
    );
    return 'Verlauf ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent geschafft';
  }

  @override
  String get stInsights => 'Leistungsanalyse';

  @override
  String get stInsightPlayMore =>
      'Spiel mehr Runden, um deine Leistungsanalyse zu sehen!';

  @override
  String get stInsightImproving => 'Stark! Deine Leistung zeigt nach oben.';

  @override
  String get stInsightAboveAverage =>
      'Deine letzten Runden liegen klar über deinem Schnitt.';

  @override
  String get stInsightDeclined =>
      'Zuletzt lief es etwas schwächer. Ein bisschen Übung hilft.';

  @override
  String get stInsightPractice =>
      'Versuch, Crashs zu vermeiden und deine Züge vorauszuplanen.';

  @override
  String get stInsightStable =>
      'Deine Leistung ist stabil. Trau dich an mehr heran!';

  @override
  String get stInsightPotential =>
      'In dir stecken Rekorde - arbeite an deiner Konstanz.';

  @override
  String get stInsightSolid =>
      'Du lieferst in letzter Zeit konstant solide Runden ab.';

  @override
  String get frTitle => 'Freunde';

  @override
  String get frBlockedUsers => 'Blockierte Personen';

  @override
  String get frSearchHint => 'Name oder E-Mail suchen...';

  @override
  String get frSearching => 'Suche...';

  @override
  String get frSearchTitle => 'Freunde suchen';

  @override
  String get frSearchSubtitle => 'Gib einen Namen oder eine E-Mail ein';

  @override
  String get frNoUsersFound => 'Niemand gefunden';

  @override
  String get frNoUsersFoundSub => 'Probier einen anderen Namen oder E-Mail';

  @override
  String get frRequests => 'Anfragen';

  @override
  String get frSearch => 'Suchen';

  @override
  String get frNoCacheYet => 'Noch nichts geladen';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Stand: $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · nicht aktualisiert, tippe zum Wiederholen';
  }

  @override
  String get frJustNow => 'gerade eben';

  @override
  String frSecondsAgo(Object count) {
    return 'vor $count s';
  }

  @override
  String frMinutesAgo(Object count) {
    return 'vor $count min';
  }

  @override
  String frHoursAgo(Object count) {
    return 'vor $count h';
  }

  @override
  String frDaysAgo(Object count) {
    return 'vor $count Tg.';
  }

  @override
  String get frLoadingFriends => 'Freunde werden geladen...';

  @override
  String get frNoFriendsYet => 'Noch keine Freunde';

  @override
  String get frNoFriendsSub => 'Such nach Leuten und füg sie hinzu!';

  @override
  String get frNoRequests => 'Keine Freundschaftsanfragen';

  @override
  String get frNoRequestsSub => 'Freundschaftsanfragen erscheinen hier';

  @override
  String get frChallengeMenu => 'Zum Match herausfordern';

  @override
  String get frViewProfile => 'Profil ansehen';

  @override
  String get frRemoveFriend => 'Aus Liste löschen';

  @override
  String get frBlockUser => 'Person blockieren';

  @override
  String frReceivedHeader(Object count) {
    return 'Erhalten ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Gesendet ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden',
      one: '$count Runde',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Gesendet: $date';
  }

  @override
  String get frPending => 'Offen';

  @override
  String get frCancelRequest => 'Anfrage löschen';

  @override
  String get frReject => 'Ablehnen';

  @override
  String get frAccept => 'Annehmen';

  @override
  String get frAlreadyFriends => '✓ Freunde';

  @override
  String get frAddFriend => 'Hinzufügen';

  @override
  String get frSendRequestFailed =>
      'Anfrage nicht gesendet — prüf deine Verbindung und versuch es erneut';

  @override
  String get frAcceptFailed =>
      'Anfrage nicht angenommen — prüf deine Verbindung und versuch es erneut';

  @override
  String get frRejectFailed =>
      'Anfrage nicht abgelehnt — prüf deine Verbindung und versuch es erneut';

  @override
  String get frCancelFailed =>
      'Anfrage nicht gelöscht — prüf deine Verbindung und versuch es erneut';

  @override
  String get frBlockFailed =>
      'Blockieren fehlgeschlagen — prüf deine Verbindung und versuch es erneut';

  @override
  String get frSignInSocial =>
      'Melde dich an, um Freunde hinzuzufügen und Community-Funktionen zu nutzen';

  @override
  String get frRequestSent => 'Freundschaftsanfrage gesendet!';

  @override
  String get frRequestAccepted => 'Freundschaftsanfrage angenommen!';

  @override
  String get frRequestRejected => 'Freundschaftsanfrage abgelehnt';

  @override
  String get frRequestCancelled => 'Freundschaftsanfrage gelöscht';

  @override
  String frChallengeSent(Object name) {
    return '🎮 $name herausgefordert!';
  }

  @override
  String get frChallengeFailed =>
      'Herausfordern fehlgeschlagen — versuch es erneut';

  @override
  String frBlocked(Object name) {
    return '$name blockiert';
  }

  @override
  String frUnblocked(Object name) {
    return '$name entblockt';
  }

  @override
  String get frUnblockFailed => 'Entblocken fehlgeschlagen — versuch es erneut';

  @override
  String frRemoved(Object name) {
    return '$name aus Liste gelöscht';
  }

  @override
  String frBlockTitle(Object name) {
    return '$name blockieren?';
  }

  @override
  String get frBlockBody =>
      'Die Person wird aus deinen Freunden entfernt und kann dir keine Anfragen oder Herausforderungen mehr schicken. Sie erfährt nichts davon.';

  @override
  String get frBlock => 'Blockieren';

  @override
  String get frNoBlocked => 'Du hast niemanden blockiert.';

  @override
  String get frUnblock => 'Entblocken';

  @override
  String frHighScoreLine(Object score) {
    return 'Rekord: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Runden gesamt: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Level: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Status: „$status“';
  }

  @override
  String frRemoveBody(Object name) {
    return '$name aus deiner Freundesliste löschen?';
  }

  @override
  String get frRemove => 'Löschen';

  @override
  String get frLeaderboardSubtitle => 'Miss dich mit Freunden';

  @override
  String get frLoadingLeaderboard => 'Rangliste wird geladen...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Füg Freunde hinzu, um eure eigene Rangliste zu sehen!';

  @override
  String get frAddFriends => 'Freunde finden';

  @override
  String get tnTitle => 'Turniere';

  @override
  String get tnActive => 'Aktiv';

  @override
  String get tnHistory => 'Verlauf';

  @override
  String get tnMyStats => 'Meine Statistik';

  @override
  String get tnLoading => 'Turniere werden geladen...';

  @override
  String get tnNoActive => 'Keine aktiven Turniere';

  @override
  String get tnNoActiveSub => 'Schau später wieder vorbei!';

  @override
  String get tnNoHistory => 'Noch kein Turnierverlauf';

  @override
  String get tnNoHistorySub =>
      'Nimm an Turnieren teil, um deinen Verlauf zu sehen!';

  @override
  String get tnNoStats => 'Noch keine Turnierstatistik';

  @override
  String get tnNoStatsSub =>
      'Nimm an Turnieren teil, um deinen Fortschritt zu sehen!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max Spieler';
  }

  @override
  String get tnJoined => 'Dabei';

  @override
  String tnBestScoreChip(Object score) {
    return 'Rekord: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Platz $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Belohnungen verfügbar',
      one: '$count Belohnung verfügbar',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Details ansehen →';

  @override
  String get tnOverviewCard => 'Turnierüberblick';

  @override
  String get tnWins => 'Siege';

  @override
  String get tnTopThree => 'Top-3-Plätze';

  @override
  String get tnBestScore => 'Rekord';

  @override
  String get tnDetailedStats => 'Statistik im Detail';

  @override
  String get tnTotalAttempts => 'Versuche gesamt';

  @override
  String get tnWinRate => 'Siegquote';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Schnittleistung';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Turnier nicht gefunden';

  @override
  String get tnLoadFailed => 'Turnier konnte nicht laden';

  @override
  String get tnLoadingTournament => 'Turnier wird geladen...';

  @override
  String get tnGoBack => 'Zurück';

  @override
  String get tnParticipating => 'Du bist dabei!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Rekord: $score • Versuche: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Platz $rank';
  }

  @override
  String get tnOverview => 'Überblick';

  @override
  String get tnLeaderboard => 'Rangliste';

  @override
  String get tnRules => 'Regeln';

  @override
  String get tnLeaderboardFailed => 'Rangliste konnte nicht geladen werden';

  @override
  String get tnCheckConnection =>
      'Prüf deine Verbindung und versuch es erneut.';

  @override
  String get tnNoParticipants => 'Noch niemand dabei';

  @override
  String get tnBeFirst => 'Mach den Anfang!';

  @override
  String get tnDescription => 'Infos';

  @override
  String get tnRewards => 'Preise';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Versuche',
      one: '$count Versuch',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Turnierregeln';

  @override
  String get tnScoringSystem => 'Punktesystem';

  @override
  String get tnScoringBody =>
      'Für die Endwertung zählt deine höchste Punktzahl im Turnierzeitraum. Du kannst mehrmals spielen, um dein Ergebnis zu verbessern.';

  @override
  String get tnJoining => 'TRITT BEI…';

  @override
  String get tnJoin => 'TURNIER BEITRETEN';

  @override
  String get tnPlayNow => 'JETZT SPIELEN';

  @override
  String get tnProUnlimited => 'Pro · Unbegrenzt dabei';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Tickets übrig: $count';
  }

  @override
  String get tnNoEntries => 'Kein Ticket — über BEITRETEN eins kaufen';

  @override
  String tnStarts(Object time) {
    return 'Start in $time';
  }

  @override
  String get tnRule1 => 'Spiel im Turnierzeitraum, damit deine Punkte zählen';

  @override
  String get tnRule2 =>
      'Du kannst mehrmals spielen - nur deine höchste Punktzahl zählt';

  @override
  String get tnRule3 => 'Zum Mitmachen musst du angemeldet sein';

  @override
  String get tnRule4 => 'Die Endplatzierung steht mit dem Turnierende fest';

  @override
  String get tnRuleSpeed => 'Alle 10 Punkte wird das Spiel deutlich schneller';

  @override
  String get tnRuleSurvival => 'Es zählt die Überlebenszeit, nicht das Futter';

  @override
  String get tnRuleNoWalls =>
      'Die Schlange kommt am anderen Rand wieder rein, statt zu crashen';

  @override
  String get tnRulePowerUps => 'Alle 5 Sekunden taucht ein Power-up auf';

  @override
  String get tnRulePerfect => 'Jeder Crash beendet sofort die Runde';

  @override
  String get tnRuleClassic => 'Es gelten die normalen Snake-Regeln';

  @override
  String get tnJoinSuccess => 'Du bist beim Turnier dabei!';

  @override
  String get tnJoinFailed => 'Beitritt zum Turnier fehlgeschlagen';

  @override
  String get tnJoinError => 'Fehler beim Beitritt zum Turnier';

  @override
  String get tnTierBronze => 'Bronze';

  @override
  String get tnTierSilver => 'Silber';

  @override
  String get tnTierGold => 'Gold';

  @override
  String get tnEntryRequired => 'Ticket nötig';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Für dieses Turnier brauchst du ein $tier-Ticket.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Deine $tier-Tickets: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Mit Pro nimmst du unbegrenzt an Turnieren teil.';

  @override
  String get tnFreeBronzeAdded => '🎉 Gratis-Bronze-Ticket erhalten!';

  @override
  String get tnFreeEntryAd => 'Gratis-Ticket (Werbung)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return '$tier-Ticket kaufen - $price';
  }

  @override
  String get acLocked => 'Gesperrt';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% geschafft';
  }

  @override
  String get acEmpty => 'Hier sind keine Erfolge';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Neueste';

  @override
  String get rpBest => 'Beste';

  @override
  String get rpCrashes => 'Crashs';

  @override
  String get rpLoading => 'Replays werden geladen...';

  @override
  String get rpNoRecent => 'Keine neuen Replays';

  @override
  String get rpNoBest => 'Keine Rekord-Replays';

  @override
  String get rpNoCrashes => 'Keine Crash-Replays';

  @override
  String get rpEmptySub => 'Spiel ein paar Runden, dann gibt es Replays!';

  @override
  String get rpScore => 'Punkte';

  @override
  String get rpDuration => 'Dauer';

  @override
  String get rpFood => 'Futter';

  @override
  String get rpFrames => 'Frames';

  @override
  String get rpMaxLength => 'Max. Länge';

  @override
  String get rpWatch => 'Ansehen';

  @override
  String get rpYesterday => 'Gestern';

  @override
  String get rpDeleteTitle => 'Replay löschen';

  @override
  String rpDeleteBody(Object date) {
    return 'Dieses Replay löschen? ($date)';
  }

  @override
  String get rpDelete => 'Löschen';

  @override
  String get rpDeleted => 'Replay gelöscht';

  @override
  String get rpDeleteFailed => 'Replay konnte nicht gelöscht werden';

  @override
  String get lbWeeklySub =>
      'Es zählt deine beste Runde dieser Woche (Neustart am Sonntag)';

  @override
  String get lbLoadingGlobal => 'Globale Rangliste wird geladen...';

  @override
  String get lbLoadingWeekly => 'Wochenrangliste wird geladen...';

  @override
  String get lbNoScores => 'Noch keine Punkte';

  @override
  String get lbNoWeekly => 'Diese Woche noch keine Punkte';

  @override
  String get lbPlayThisWeek => 'Spiel diese Woche, um hier zu stehen!';

  @override
  String get lbAnonymous => 'Anonym';

  @override
  String get lbPts => 'Pkt.';

  @override
  String bpClaimedToast(Object name) {
    return '$name abgeholt!';
  }

  @override
  String get bpLoading => 'Battle Pass wird geladen...';

  @override
  String get bpXpEarned => '+50 Battle-Pass-XP verdient!';

  @override
  String bpHoursLeft(Object hours) {
    return 'noch $hours h';
  }

  @override
  String get bpSeasonCompleteUpper => 'SAISON GESCHAFFT';

  @override
  String get bpSeasonCosmicSerpent => 'Saison der Kosmosschlange';

  @override
  String get bpUnlockedEverything =>
      'Du hast alle Stufen dieser Saison freigeschaltet.';

  @override
  String bpTierN(Object tier) {
    return 'Stufe $tier';
  }

  @override
  String get bpUnlockWithPro => 'MIT PRO FREISCHALTEN';

  @override
  String get bpAvailableNow => 'JETZT VERFÜGBAR';

  @override
  String bpTierAbbrev(Object tier) {
    return 'S$tier';
  }

  @override
  String get bpClaim => 'ABHOLEN';

  @override
  String get bpPremiumWaiting => 'Premium-Belohnungen warten';

  @override
  String get bpSubscribeToClaim => 'Hol dir Pro, um sie abzuholen.';

  @override
  String get bpHideTiers => 'Stufen ausblenden';

  @override
  String bpViewAllTiers(Object count) {
    return 'Alle $count Stufen ansehen';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'STUFE $tier';
  }

  @override
  String get bpUnlocked => 'Erreicht';

  @override
  String bpReachTier(Object tier) {
    return 'Erreiche Stufe $tier zum Freischalten';
  }

  @override
  String get bpBetweenSeasons => 'Zwischen zwei Saisons';

  @override
  String get bpNoSeasonBody =>
      'Gerade läuft kein Battle Pass — die nächste Saison startet automatisch. Schau bald wieder vorbei.';

  @override
  String get bpCheckNewSeason => 'Nach neuer Saison sehen';

  @override
  String get pbActiveSub => 'Du hast Zugriff auf alle Premium-Funktionen';

  @override
  String get pbYourPlan => 'Dein Abo';

  @override
  String get pbPlanMonthly => 'Monatlich';

  @override
  String get pbPlanYearly => 'Jährlich';

  @override
  String pbRenewsOn(Object date) {
    return 'Verlängerung: $date';
  }

  @override
  String get pbSwitchToYearly => 'Zum Jahresabo';

  @override
  String get pbSwitchToMonthly => 'Zum Monatsabo';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Startet heute. Der Rest des Monats wird angerechnet, und ein Jahr kostet weniger als 12 Monate.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Startet, wenn dein bezahltes Jahr endet. Heute wird nichts abgebucht.';

  @override
  String get pbManageSubscription => 'Abo verwalten';

  @override
  String get pbManageBlurb => 'Im Store kündigen oder Zahlungsart ändern';

  @override
  String get pbSwitchedToYearly => 'Jahresabo ist aktiv';

  @override
  String get pbSwitchedToMonthly =>
      'Das Monatsabo startet nach diesem Zeitraum';

  @override
  String get pbAllUnlocked => 'Das alles gehört dir';

  @override
  String get pbFeatLucky => 'Glückspilz — mehr Spezialfutter';

  @override
  String get pbFeatLuckyDesc =>
      '+50% Chance auf das seltene Spezialfutter mit 50 Punkten in jeder Runde';

  @override
  String get pbFeatPowerUps => 'Mehr Power-ups im Spiel';

  @override
  String get pbFeatPowerUpsDesc =>
      'Power-ups tauchen auf dem Spielfeld 30% häufiger auf';

  @override
  String get pbFeatTournament => 'Turniere';

  @override
  String get pbFeatTournamentDesc =>
      'Mit Pro nimmst du an jedem Turnier gratis teil. Dazu gibt es pro Abrechnungszeitraum je ein Bronze-, Silber- und Gold-Ticket — die bleiben dir';

  @override
  String get pbNotAvailable => 'Premium-Abo nicht verfügbar';

  @override
  String get eaTitleSignIn => 'Anmeldung per E-Mail';

  @override
  String get eaExplainer =>
      'Verknüpf dein Konto mit E-Mail und Passwort. So kannst du Artikel kaufen, sie nach einer Neuinstallation wiederherstellen und dich auf jedem Gerät anmelden.';

  @override
  String get eaLinkExisting => 'Vorhandenes nutzen';

  @override
  String get eaSignIn => 'Anmelden';

  @override
  String get eaCreateAccount => 'Konto erstellen';

  @override
  String get eaForgotPassword => 'Passwort vergessen?';

  @override
  String get eaLinkToExisting => 'Mit bestehendem Konto verknüpfen';

  @override
  String get eaMinChars => 'Mindestens 8 Zeichen';

  @override
  String eaMinCharsN(Object count) {
    return 'Mindestens $count Zeichen';
  }

  @override
  String get eaCreateAndLink => 'Konto erstellen & verknüpfen';

  @override
  String get eaEmail => 'E-Mail';

  @override
  String get eaEmailRequired => 'Bitte E-Mail eingeben';

  @override
  String get eaEmailInvalid => 'Gib eine gültige E-Mail ein';

  @override
  String get eaPassword => 'Passwort';

  @override
  String get eaPasswordRequired => 'Bitte Passwort eingeben';

  @override
  String get eaForgotFirst =>
      'Gib zuerst oben deine E-Mail ein und tippe dann auf „Passwort vergessen?“.';

  @override
  String eaResetSent(Object email) {
    return 'E-Mail zum Zurücksetzen an $email gesendet.';
  }

  @override
  String get eaErrInvalidEmail => 'Diese E-Mail-Adresse ist ungültig.';

  @override
  String get eaErrDisabled => 'Dieses Konto wurde deaktiviert.';

  @override
  String get eaErrNoAccount => 'Zu dieser E-Mail gibt es kein Konto.';

  @override
  String get eaErrWrongCreds => 'E-Mail oder Passwort ist falsch.';

  @override
  String get eaErrEmailInUse =>
      'Zu dieser E-Mail gibt es schon ein Konto. Melde dich damit an.';

  @override
  String get eaErrWeakPassword =>
      'Das Passwort ist zu schwach. Nimm mindestens 8 Zeichen.';

  @override
  String get eaErrNotEnabled =>
      'Die Anmeldung per E-Mail/Passwort ist nicht aktiv. Wende dich an den Support.';

  @override
  String get eaErrTooMany =>
      'Zu viele Versuche. Warte ein paar Minuten und versuch es erneut.';

  @override
  String get eaErrNetwork => 'Netzwerkfehler. Prüf deine Verbindung.';

  @override
  String get eaErrAlreadyLinked =>
      'Das Konto ist schon mit E-Mail/Passwort verknüpft.';

  @override
  String get eaErrRecentLogin =>
      'Melde dich zur Sicherheit vor dem Verknüpfen erneut an.';

  @override
  String get eaErrGeneric => 'Etwas ist schiefgelaufen. Versuch es erneut.';

  @override
  String get faChooseHow => 'Wie möchtest du spielen?';

  @override
  String get faSigningIn => 'Du wirst angemeldet...';

  @override
  String get faSignInEmail => 'Mit E-Mail anmelden';

  @override
  String get faContinueGuest => 'Als Gast fortfahren';

  @override
  String get faReviewNote =>
      'Bitte lies unsere Datenschutzerklärung und die Nutzungsbedingungen, bevor du fortfährst';

  @override
  String get faAgreeCheckbox =>
      'Ich habe Datenschutzerklärung und Nutzungsbedingungen gelesen und stimme zu';

  @override
  String get faContinueToSignIn => 'Weiter zur Anmeldung';

  @override
  String get faAppleFailed =>
      'Anmeldung mit Apple fehlgeschlagen. Versuch es erneut.';

  @override
  String get faGoogleFailed =>
      'Anmeldung mit Google fehlgeschlagen. Versuch es erneut.';

  @override
  String get faUnexpected => 'Unerwarteter Fehler. Bitte versuch es erneut.';

  @override
  String get faGuestFailed =>
      'Gastzugang fehlgeschlagen. Bitte versuch es erneut.';

  @override
  String get ldInitializing => 'Snake Classic startet...';

  @override
  String get ldStepCore => 'Grundsysteme werden gestartet...';

  @override
  String get ldStepProfile => 'Dein Profil wird erstellt...';

  @override
  String get ldStepPrefs => 'Deine Optionen werden geladen...';

  @override
  String get ldStepCloud => 'Abgleich mit der Cloud...';

  @override
  String get ldStepGameData => 'Spieldaten werden geladen...';

  @override
  String get ldStepAudio => 'Sound wird eingerichtet...';

  @override
  String get ldStepAds => 'Belohnungen werden aufgewärmt...';

  @override
  String get ldStepSetup => 'Einrichtung wird geprüft...';

  @override
  String get ldWelcome => 'Willkommen!';

  @override
  String get ldReady => 'Bereit zum Spielen!';

  @override
  String ldInitFailed(Object error) {
    return 'Start fehlgeschlagen: $error';
  }

  @override
  String get ldRetrying => 'Neuer Startversuch...';

  @override
  String get ldInitFailedUpper => 'START FEHLGESCHLAGEN';

  @override
  String get ldRetryUpper => 'NOCHMAL';

  @override
  String get pgPreparing => 'ARENA WIRD GEBAUT';

  @override
  String get pgTournamentMode => 'TURNIERMODUS';

  @override
  String get pgDPadControls => 'D-Pad-Steuerung';

  @override
  String get pgSwipeControls => 'Wischsteuerung';

  @override
  String get pgLevel => 'LEVEL';

  @override
  String get pgBest => 'REKORD';

  @override
  String get pgGames => 'RUNDEN';

  @override
  String get pgTapToStart => 'TIPPE IRGENDWO ZUM STARTEN';

  @override
  String get wtWelcomeTitle => 'Willkommen im Spiel!';

  @override
  String get wtWelcomeMsg =>
      'Lern Snake Classic kennen. Dieses kurze Tutorial zeigt dir das Wichtigste.';

  @override
  String get wtHudTitle => 'Spielinfos';

  @override
  String get wtHudMsg =>
      'Die Leiste oben zeigt Punkte, Level und Rekord. So siehst du beim Spielen, wie gut du bist!';

  @override
  String get wtControlsTitle => 'Steuerung';

  @override
  String get wtControlsMsg =>
      'Ändere die Richtung per Wischen auf dem Spielfeld, mit D-Pad, Lenktasten oder Joystick auf dem Bildschirm oder mit den Pfeiltasten. Wähl deinen Stil unter Optionen → Steuerung oder im Pausenmenü.';

  @override
  String get wtPracticeRightTitle => 'Probier’s — nach RECHTS';

  @override
  String get wtPracticeRightMsg =>
      'Bieg rechts ab, dann geht’s weiter. Wischen, D-Pad oder Pfeiltasten, alles geht.';

  @override
  String get wtPracticeUpTitle => 'Super — jetzt nach OBEN';

  @override
  String get wtPracticeUpMsg => 'Bieg nach oben ab, um weiterzumachen.';

  @override
  String get wtFoodTitle => 'Fressen & wachsen';

  @override
  String get wtFoodMsg =>
      'Lenk deine Schlange zum Futter auf dem Spielfeld. Mit jedem Happen wird sie länger!';

  @override
  String get wtComboTitle => 'Bau eine Kombo auf';

  @override
  String get wtComboMsg =>
      'Friss, ohne zu crashen, und bau eine Kombo auf. Ab 5 Happen gibt es 1,5×, ab 10 gibt es 2×, ab 20 gibt es 3×. Die Flamme neben deinen Punkten wird heißer und pulsiert, je höher du kommst.';

  @override
  String get wtPowerUpsTitle => 'Power-ups';

  @override
  String get wtPowerUpsMsg =>
      'Ab und zu tauchen funkelnde Symbole auf — friss eins, um es zu aktivieren. Der Ring um das Symbol läuft ab, wenn die Wirkung endet. In der Pause steht die Zeit still.';

  @override
  String get wtWallsTitle => 'Meide die Wände!';

  @override
  String get wtWallsMsg =>
      'Fahr nicht an den Rand des Spielfelds - ein Crash in die Wand und es ist Game over!';

  @override
  String get wtSelfTitle => 'Beiß dich nicht selbst!';

  @override
  String get wtSelfMsg =>
      'Je länger deine Schlange wird, desto mehr musst du auf ihren Körper achten!';

  @override
  String get wtPauseTitle => 'Jederzeit Pause';

  @override
  String get wtPauseMsg =>
      'Tippe auf das Pause-Symbol, um die Runde anzuhalten. Dort kannst du weiterspielen, neu starten, den Spiel-Guide öffnen, dieses Tutorial zeigen, die Steuerung wechseln oder die Rasterbewegung einschalten.';

  @override
  String get wtReadyTitle => 'Du bist bereit!';

  @override
  String get wtReadyMsg =>
      'Viel Glück! Im Spiel-Guide im Pausenmenü liest du jederzeit alles über Kombos, Power-ups, Modi und Crashs nach. In deinem Profil siehst du, welche Erfolge du freischaltest.';

  @override
  String get wtStartPlaying => 'Los geht’s!';

  @override
  String get wtSkipTutorial => 'Ohne Tutorial';

  @override
  String get wtSwipeRightUpper => 'NACH RECHTS';

  @override
  String get wtSwipeLeftUpper => 'NACH LINKS';

  @override
  String get wtSwipeUpUpper => 'NACH OBEN';

  @override
  String get wtSwipeDownUpper => 'NACH UNTEN';

  @override
  String get wtSwipeAnywhereScreen => 'Wischen, D-Pad oder Pfeiltasten';

  @override
  String get wtSwipeAnywhere => 'Du bist dran!';

  @override
  String get wtGotIt => 'Alles klar!';

  @override
  String get wtNext => 'Weiter';

  @override
  String get wtSkip => 'Auslassen';

  @override
  String get wtWaiting => 'Warten...';

  @override
  String get hwDailyTitle => 'Tages-Challenges';

  @override
  String get hwDailyMsg =>
      'Schaff Tages-Challenges für Bonusmünzen und Belohnungen. Jeden Tag gibt es neue!';

  @override
  String get hudTournamentBadge => 'TURNIER';

  @override
  String get poStore => 'Shop';

  @override
  String get poSnapOn => 'RASTER: AN';

  @override
  String get poSnapOff => 'RASTER: AUS';

  @override
  String get updateReadyTitle => 'Update bereit';

  @override
  String get updateReadyRestart => 'Neu starten';

  @override
  String get poUpdateReady => 'NEUSTART FÜRS UPDATE';

  @override
  String get poHowToPlay => 'SO GEHT’S';

  @override
  String get poGameGuide => 'SPIEL-GUIDE';

  @override
  String get dcTitle => 'Tages-Challenges';

  @override
  String get dcNoChallenges => 'Keine Challenges verfügbar';

  @override
  String get dcAllComplete => 'Alles geschafft!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count Bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · Build $build';
  }

  @override
  String get crTagline => 'Der Snake-Klassiker, neu gedacht.';

  @override
  String get crChipModes => 'Modi';

  @override
  String get crChipAchievements => 'Erfolge';

  @override
  String get crChipDaily => 'Täglich';

  @override
  String get crChipLeaderboards => 'Ranglisten';

  @override
  String get crChipCosmetics => 'Looks';

  @override
  String get crCraftedBy => 'Entwickelt von';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Alle Rechte vorbehalten';
  }

  @override
  String get gbSpeedNormal => 'Normal';

  @override
  String get gbSpeedFast => 'Schnell';

  @override
  String get gbSpeedFaster => 'Schneller';

  @override
  String get gbSpeedBlazing => 'Rasant';

  @override
  String get gbSpeedInsane => 'Irre';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Länge';

  @override
  String get gbSpeed => 'Tempo';

  @override
  String get rarityCommon => 'Normal';

  @override
  String get rarityRare => 'Selten';

  @override
  String get rarityEpic => 'Episch';

  @override
  String get rarityLegendary => 'Legendär';

  @override
  String get rarityDiamond => 'Diamant';

  @override
  String get achTitleFirstBite => 'Erster Bissen';

  @override
  String get achDescFirstBite => 'Hol deinen ersten Punkt';

  @override
  String get achTitleGettingStarted => 'Guter Anfang';

  @override
  String get achDescGettingStarted => 'Hol 100 Punkte';

  @override
  String get achTitleHighScorer => 'Punktejagd';

  @override
  String get achDescHighScorer => 'Hol 500 Punkte in einer Runde';

  @override
  String get achTitleMasterScorer => 'Punktemeister';

  @override
  String get achDescMasterScorer => 'Hol 1000 Punkte in einer Runde';

  @override
  String get achTitleLegendaryScorer => 'Punktelegende';

  @override
  String get achDescLegendaryScorer => 'Hol 2000 Punkte in einer Runde';

  @override
  String get achTitleFirstGame => 'Erste Runde';

  @override
  String get achDescFirstGame => 'Spiel deine erste Runde';

  @override
  String get achTitleRegularPlayer => 'Stammgast';

  @override
  String get achDescRegularPlayer => 'Spiel 10 Runden';

  @override
  String get achTitleDedicatedPlayer => 'Voll dabei';

  @override
  String get achDescDedicatedPlayer => 'Spiel 50 Runden';

  @override
  String get achTitleSnakeEnthusiast => 'Schlangenfan';

  @override
  String get achDescSnakeEnthusiast => 'Spiel 100 Runden';

  @override
  String get achTitleSnakeAddict => 'Schlangensüchtig';

  @override
  String get achDescSnakeAddict => 'Spiel 500 Runden';

  @override
  String get achTitleSurvivor => 'Durchgehalten';

  @override
  String get achDescSurvivor => 'Überlebe 60 Sekunden';

  @override
  String get achTitleEndurance => 'Ausdauer';

  @override
  String get achDescEndurance => 'Überlebe 2 Minuten';

  @override
  String get achTitleMarathon => 'Marathon';

  @override
  String get achDescMarathon => 'Überlebe 5 Minuten';

  @override
  String get achTitleNoWalls => 'Wandscheu';

  @override
  String get achDescNoWalls => 'Spiel 5 Runden ohne Wandcrash';

  @override
  String get achTitleSpeedster => 'Flitzer';

  @override
  String get achDescSpeedster => 'Erreiche Level 10 (Höchsttempo)';

  @override
  String get achTitlePerfectionist => 'Perfektion';

  @override
  String get achDescPerfectionist =>
      'Schaff eine Runde, ohne dich selbst zu beißen';

  @override
  String get achTitleAllFoodTypes => 'Gourmet';

  @override
  String get achDescAllFoodTypes => 'Friss alle 3 Futterarten in einer Runde';

  @override
  String get achTitleHalfGrand => 'Fünftausend';

  @override
  String get achDescHalfGrand => 'Hol 5.000 Punkte in einer Runde';

  @override
  String get achTitleScoreSniper => 'Volltreffer';

  @override
  String get achDescScoreSniper => 'Hol 10.000 Punkte in einer Runde';

  @override
  String get achTitleFiveDigitClub => 'Fünfstelliger Club';

  @override
  String get achDescFiveDigitClub => 'Hol 25.000 Punkte in einer Runde';

  @override
  String get achTitleScoreTycoon => 'Punktemogul';

  @override
  String get achDescScoreTycoon => 'Hol 50.000 Punkte in einer Runde';

  @override
  String get achTitleScoreGod => 'Punktegott';

  @override
  String get achDescScoreGod => 'Hol 100.000 Punkte in einer Runde';

  @override
  String get achTitlePointCollector => 'Punktesammlung';

  @override
  String get achDescPointCollector => 'Sammle insgesamt 10.000 Punkte';

  @override
  String get achTitlePointHoarder => 'Punktehort';

  @override
  String get achDescPointHoarder => 'Sammle insgesamt 100.000 Punkte';

  @override
  String get achTitleHalfMillionClub => 'Halbe-Million-Club';

  @override
  String get achDescHalfMillionClub => 'Sammle insgesamt 500.000 Punkte';

  @override
  String get achTitlePointMillionaire => 'Punktemillionär';

  @override
  String get achDescPointMillionaire => 'Sammle insgesamt 1.000.000 Punkte';

  @override
  String get achTitleDecamillionaire => 'Multimillionär';

  @override
  String get achDescDecamillionaire => 'Sammle insgesamt 10.000.000 Punkte';

  @override
  String get achTitleSnakeVeteran => 'Schlangenveteran';

  @override
  String get achDescSnakeVeteran => 'Spiel 1.000 Runden';

  @override
  String get achTitleSnakeLegend => 'Schlangenlegende';

  @override
  String get achDescSnakeLegend => 'Spiel 5.000 Runden';

  @override
  String get achTitleIronWill => 'Eiserner Wille';

  @override
  String get achDescIronWill => 'Überlebe 10 Minuten in einer Runde';

  @override
  String get achTitleEternalSnake => 'Ewige Schlange';

  @override
  String get achDescEternalSnake => 'Überlebe 20 Minuten in einer Runde';

  @override
  String get achTitleTimeLord => 'Herr der Zeit';

  @override
  String get achDescTimeLord => 'Überlebe 30 Minuten in einer Runde';

  @override
  String get achTitleFirstBiteSnack => 'Kleiner Snack';

  @override
  String get achDescFirstBiteSnack => 'Friss 5 Häppchen in einer Runde';

  @override
  String get achTitleHungrySnake => 'Hungrige Schlange';

  @override
  String get achDescHungrySnake => 'Friss 20 Häppchen in einer Runde';

  @override
  String get achTitleFamished => 'Ausgehungert';

  @override
  String get achDescFamished => 'Friss 50 Häppchen in einer Runde';

  @override
  String get achTitleRavenous => 'Heißhunger';

  @override
  String get achDescRavenous => 'Friss 100 Häppchen in einer Runde';

  @override
  String get achTitleInsatiable => 'Nimmersatt';

  @override
  String get achDescInsatiable => 'Friss 200 Häppchen in einer Runde';

  @override
  String get achTitleBlackHoleStomach => 'Magen wie ein Loch';

  @override
  String get achDescBlackHoleStomach => 'Friss 500 Häppchen in einer Runde';

  @override
  String get achTitleFoodieApprentice => 'Schlemmer-Lehrling';

  @override
  String get achDescFoodieApprentice => 'Friss insgesamt 100 Häppchen';

  @override
  String get achTitleFoodiePro => 'Schlemmer-Profi';

  @override
  String get achDescFoodiePro => 'Friss insgesamt 1.000 Häppchen';

  @override
  String get achTitleFoodieMaster => 'Schlemmer-Meister';

  @override
  String get achDescFoodieMaster => 'Friss insgesamt 10.000 Häppchen';

  @override
  String get achTitleFoodieGod => 'Schlemmer-Gott';

  @override
  String get achDescFoodieGod => 'Friss insgesamt 50.000 Häppchen';

  @override
  String get achTitleQuickPlayer => 'Kurz mal rein';

  @override
  String get achDescQuickPlayer => 'Spiel insgesamt 1 Stunde';

  @override
  String get achTitleEngagedPlayer => 'Mit Leidenschaft';

  @override
  String get achDescEngagedPlayer => 'Spiel insgesamt 10 Stunden';

  @override
  String get achTitleHardcorePlayer => 'Hardcore';

  @override
  String get achDescHardcorePlayer => 'Spiel insgesamt 50 Stunden';

  @override
  String get achTitleSnakeObsessed => 'Schlangenbesessen';

  @override
  String get achDescSnakeObsessed => 'Spiel insgesamt 100 Stunden';

  @override
  String get achTitleTouchGrass => 'Geh mal raus';

  @override
  String get achDescTouchGrass =>
      'Spiel insgesamt 250 Stunden — vielleicht mal an die Luft?';

  @override
  String get achTitleLevel5 => 'Lehrling';

  @override
  String get achDescLevel5 => 'Erreiche Level 5';

  @override
  String get achTitleLevel10 => 'Geselle';

  @override
  String get achDescLevel10 => 'Erreiche Level 10';

  @override
  String get achTitleLevel25 => 'Experte';

  @override
  String get achDescLevel25 => 'Erreiche Level 25';

  @override
  String get achTitleLevel50 => 'Meister';

  @override
  String get achDescLevel50 => 'Erreiche Level 50';

  @override
  String get achTitleLevel100 => 'Großmeister';

  @override
  String get achDescLevel100 => 'Erreiche Level 100';

  @override
  String get achTitleClassicInitiate => 'Klassik-Neuling';

  @override
  String get achDescClassicInitiate => 'Beende 10 Klassik-Runden';

  @override
  String get achTitleClassicVeteran => 'Klassik-Veteran';

  @override
  String get achDescClassicVeteran => 'Beende 100 Klassik-Runden';

  @override
  String get achTitleClassic1000 => 'Klassik-Kenner';

  @override
  String get achDescClassic1000 => 'Hol 1.000 Punkte in Klassik';

  @override
  String get achTitleClassic5000 => 'Klassik-Maestro';

  @override
  String get achDescClassic5000 => 'Hol 5.000 Punkte in Klassik';

  @override
  String get achTitleZenInitiate => 'Zen-Neuling';

  @override
  String get achDescZenInitiate => 'Beende 10 Runden im Zen-Modus';

  @override
  String get achTitleZenGarden => 'Zen-Garten';

  @override
  String get achDescZenGarden => 'Hol 500 Punkte im Zen-Modus';

  @override
  String get achTitleZenMaster => 'Zen-Meister';

  @override
  String get achDescZenMaster => 'Hol 5.000 Punkte im Zen-Modus';

  @override
  String get achTitleSpeedInitiate => 'Temporausch';

  @override
  String get achDescSpeedInitiate => 'Beende 10 Runden Tempo-Challenge';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Hol 500 Punkte in Tempo-Challenge';

  @override
  String get achTitleLightning => 'Blitz';

  @override
  String get achDescLightning => 'Hol 2.000 Punkte in Tempo-Challenge';

  @override
  String get achTitleMultifoodInitiate => 'Futterparadies';

  @override
  String get achDescMultifoodInitiate => 'Beende 10 Runden Multi-Futter';

  @override
  String get achTitleBuffet => 'Buffet';

  @override
  String get achDescBuffet => 'Hol 1.000 Punkte in Multi-Futter';

  @override
  String get achTitleSmorgasbord => 'Festmahl';

  @override
  String get achDescSmorgasbord => 'Hol 5.000 Punkte in Multi-Futter';

  @override
  String get achTitleSurvivalInitiate => 'Überlebens-Neuling';

  @override
  String get achDescSurvivalInitiate => 'Beende 10 Runden Überleben';

  @override
  String get achTitleSurvivalPro => 'Überlebensprofi';

  @override
  String get achDescSurvivalPro => 'Überlebe 5 Minuten im Modus Überleben';

  @override
  String get achTitleLastSnakeStanding => 'Die letzte Schlange';

  @override
  String get achDescLastSnakeStanding => 'Hol 2.500 Punkte in Überleben';

  @override
  String get achTitleTimeattackInitiate => 'Zeitjäger';

  @override
  String get achDescTimeattackInitiate => 'Beende 10 Runden Zeitjagd';

  @override
  String get achTitleBeatTheClock => 'Uhr geschlagen';

  @override
  String get achDescBeatTheClock => 'Überlebe die vollen 3 Minuten in Zeitjagd';

  @override
  String get achTitleTimeattackMaster => 'Zeitjagd-Meister';

  @override
  String get achDescTimeattackMaster => 'Hol 3.000 Punkte in Zeitjagd';

  @override
  String get achTitleComboStarter => 'Kombo-Einstieg';

  @override
  String get achDescComboStarter => 'Schaff eine 5er-Kombo in einer Runde';

  @override
  String get achTitleComboMaster => 'Kombo-Meister';

  @override
  String get achDescComboMaster => 'Schaff eine 10er-Kombo in einer Runde';

  @override
  String get achTitleComboPro => 'Kombo-Profi';

  @override
  String get achDescComboPro => 'Schaff eine 20er-Kombo in einer Runde';

  @override
  String get achTitleComboGod => 'Kombo-Gott';

  @override
  String get achDescComboGod => 'Schaff eine 50er-Kombo in einer Runde';

  @override
  String get achTitleComboLegend => 'Kombo-Legende';

  @override
  String get achDescComboLegend => 'Schaff eine 100er-Kombo in einer Runde';

  @override
  String get achTitleGrowingSnake => 'Wachsende Schlange';

  @override
  String get achDescGrowingSnake => 'Bring deine Schlange auf Länge 20';

  @override
  String get achTitleBigSnake => 'Große Schlange';

  @override
  String get achDescBigSnake => 'Bring deine Schlange auf Länge 50';

  @override
  String get achTitleHugeSnake => 'Riesenschlange';

  @override
  String get achDescHugeSnake => 'Bring deine Schlange auf Länge 100';

  @override
  String get achTitleMassiveSnake => 'Gigantenschlange';

  @override
  String get achDescMassiveSnake => 'Bring deine Schlange auf Länge 200';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Bring deine Schlange auf Länge 500';

  @override
  String get achTitleFirstPowerUp => 'Power-up!';

  @override
  String get achDescFirstPowerUp => 'Sammle dein erstes Power-up';

  @override
  String get achTitlePowerPlayer => 'Voller Power';

  @override
  String get achDescPowerPlayer => 'Sammle insgesamt 10 Power-ups';

  @override
  String get achTitlePowerHungry => 'Machthunger';

  @override
  String get achDescPowerHungry => 'Sammle insgesamt 50 Power-ups';

  @override
  String get achTitlePowerAddict => 'Power-süchtig';

  @override
  String get achDescPowerAddict => 'Sammle insgesamt 200 Power-ups';

  @override
  String get achTitlePowerMaster => 'Power-Meister';

  @override
  String get achDescPowerMaster => 'Sammle insgesamt 1.000 Power-ups';

  @override
  String get achTitleVarietyPack => 'Bunte Mischung';

  @override
  String get achDescVarietyPack =>
      'Sammle jede der 4 Power-up-Arten mindestens einmal';

  @override
  String get achTitleSpeedDemon => 'Tempoteufel';

  @override
  String get achDescSpeedDemon => 'Sammle 25 Power-ups „Tempo-Boost“';

  @override
  String get achTitleImmortalStreak => 'Unsterblich';

  @override
  String get achDescImmortalStreak => 'Sammle 25 Power-ups „Unbesiegbarkeit“';

  @override
  String get achTitleSpecialDiet => 'Spezialdiät';

  @override
  String get achDescSpecialDiet => 'Friss insgesamt 50-mal Spezialfutter';

  @override
  String get achTitleBonusHunter => 'Bonusjagd';

  @override
  String get achDescBonusHunter => 'Friss insgesamt 100-mal Bonusfutter';

  @override
  String get achTitleUntouchable5 => 'Unantastbar';

  @override
  String get achDescUntouchable5 =>
      'Schaff 5 perfekte Runden (kein Crash, 30+ s)';

  @override
  String get achTitleUntouchable20 => 'Makellos';

  @override
  String get achDescUntouchable20 => 'Schaff 20 perfekte Runden';

  @override
  String get achTitleUntouchable50 => 'Unantastbare Legende';

  @override
  String get achDescUntouchable50 => 'Schaff 50 perfekte Runden';

  @override
  String get achTitleHotStreak => 'Guter Lauf';

  @override
  String get achDescHotStreak => '5 Runden in Folge mit Punkten und 30+ s';

  @override
  String get achTitleOnFire => 'In Flammen';

  @override
  String get achDescOnFire => '10 Runden in Folge (je 30+ s)';

  @override
  String get achTitleUnstoppable => 'Unaufhaltsam';

  @override
  String get achDescUnstoppable => '25 Runden in Folge (je 30+ s)';

  @override
  String get achTitleDailyThree => 'Jeden Tag dabei';

  @override
  String get achDescDailyThree => 'Spiel an 3 Tagen in Folge';

  @override
  String get achTitleWeekWarrior => 'Wochenheld';

  @override
  String get achDescWeekWarrior => 'Spiel an 7 Tagen in Folge';

  @override
  String get achTitleVelocity => 'Vollgas';

  @override
  String get achDescVelocity => 'Erreiche in einer Runde Spiellevel 15';

  @override
  String get achTitleMachSpeed => 'Mach-Tempo';

  @override
  String get achDescMachSpeed => 'Erreiche in einer Runde Spiellevel 20';

  @override
  String get achTitleCosmicSnake => 'Kosmosschlange';

  @override
  String get achDescCosmicSnake => 'Erreiche in einer Runde Spiellevel 25';

  @override
  String get achTitleModeExplorer => 'Modus-Entdecker';

  @override
  String get achDescModeExplorer =>
      'Spiel je eine Runde in 3 verschiedenen Modi';

  @override
  String get achTitleAllModePlayer => 'In allen Modi zu Hause';

  @override
  String get achDescAllModePlayer =>
      'Spiel in jedem Modus mindestens eine Runde (8 Modi)';

  @override
  String get achTitleNightOwl => 'Nachteule';

  @override
  String get achDescNightOwl => 'Beende eine Runde zwischen 0 und 5 Uhr';

  @override
  String get achTitleEarlyBird => 'Früher Vogel';

  @override
  String get achDescEarlyBird => 'Beende eine Runde zwischen 5 und 8 Uhr';

  @override
  String get achTitleWeekendWarrior => 'Wochenendheld';

  @override
  String get achDescWeekendWarrior => 'Beende 10 Runden am Wochenende';

  @override
  String get ppuMegaSpeedBoost => 'Mega-Tempo-Boost';

  @override
  String get ppuMegaInvincibility => 'Mega-Unbesiegbarkeit';

  @override
  String get ppuMegaScoreMultiplier => 'Mega-Punkte-Multiplikator';

  @override
  String get ppuMegaSlowMotion => 'Mega-Zeitlupe';

  @override
  String get ppuTeleport => 'Teleport';

  @override
  String get ppuSizeReducer => 'Schrumpfer';

  @override
  String get ppuScoreShield => 'Punkteschild';

  @override
  String get ppuComboMultiplier => 'Kombo-Multiplikator';

  @override
  String get ppuTimeWarp => 'Zeitkrümmung';

  @override
  String get ppuMagneticFood => 'Magnetfutter';

  @override
  String get ppuGhostMode => 'Geistermodus';

  @override
  String get ppuDoubleTrouble => 'Doppelpack';

  @override
  String get ppuLuckyCharm => 'Glücksbringer';

  @override
  String get ppuPowerSurge => 'Energieschub';

  @override
  String get bundleMegaPack => 'Mega-Power-Paket';

  @override
  String get bundleMegaPackDesc => 'Verstärkte Versionen klassischer Power-ups';

  @override
  String get skinClassic => 'Klassik';

  @override
  String get skinGolden => 'Gold-Schlange';

  @override
  String get skinRainbow => 'Regenbogen-Schlange';

  @override
  String get skinGalaxy => 'Galaxie-Schlange';

  @override
  String get skinDragon => 'Drachen-Schlange';

  @override
  String get skinElectric => 'Elektro-Schlange';

  @override
  String get skinFire => 'Feuer-Schlange';

  @override
  String get skinIce => 'Eis-Schlange';

  @override
  String get skinShadow => 'Schatten-Schlange';

  @override
  String get skinNeon => 'Neon-Schlange';

  @override
  String get skinCrystal => 'Kristall-Schlange';

  @override
  String get skinCosmic => 'Kosmos-Schlange';

  @override
  String get skinClassicDesc => 'Der ursprüngliche Schlangen-Look';

  @override
  String get skinGoldenDesc =>
      'Glänzendes Gold, das bei jeder Bewegung funkelt';

  @override
  String get skinRainbowDesc =>
      'Eine bunte Schlange in wechselnden Regenbogenfarben';

  @override
  String get skinGalaxyDesc => 'Kosmische Schlange mit Sternenmuster';

  @override
  String get skinDragonDesc =>
      'Wilde Schlange mit Drachenschuppen und mystischen Kräften';

  @override
  String get skinElectricDesc => 'Knistert vor elektrischer Energie';

  @override
  String get skinFireDesc => 'Lodert hell mit feurigem Muster';

  @override
  String get skinIceDesc => 'Frostige Schönheit mit Kristalleffekten';

  @override
  String get skinShadowDesc => 'Dunkle, geheimnisvolle Schattenschlange';

  @override
  String get skinNeonDesc => 'Leuchtet im Neonlicht des Cyberpunk';

  @override
  String get skinCrystalDesc =>
      'Durchscheinende Kristallschlange mit Prisma-Effekten';

  @override
  String get skinCosmicDesc =>
      'Schlange aus Sternenstaub und kosmischer Materie';

  @override
  String get trailNone => 'Ohne Spur';

  @override
  String get trailParticle => 'Partikelspur';

  @override
  String get trailGlow => 'Leuchtspur';

  @override
  String get trailRainbow => 'Regenbogenspur';

  @override
  String get trailFire => 'Feuerspur';

  @override
  String get trailElectric => 'Elektrospur';

  @override
  String get trailStar => 'Sternenspur';

  @override
  String get trailCosmic => 'Kosmosspur';

  @override
  String get trailNeon => 'Neonspur';

  @override
  String get trailShadow => 'Schattenspur';

  @override
  String get trailCrystal => 'Kristallspur';

  @override
  String get trailDragon => 'Drachenspur';

  @override
  String get trailNoneDesc => 'Schlange pur, ganz ohne Spureffekt';

  @override
  String get trailParticleDesc => 'Hinterlässt eine Spur funkelnder Partikel';

  @override
  String get trailGlowDesc =>
      'Leuchtende Spur, die hinter der Schlange verblasst';

  @override
  String get trailRainbowDesc => 'Bunter Regenbogeneffekt';

  @override
  String get trailFireDesc => 'Lodernde Feuerspur mit Funkenflug';

  @override
  String get trailElectricDesc => 'Knisternde Elektrospur mit Blitzeffekten';

  @override
  String get trailStarDesc => 'Funkelnde Sterne folgen dem Weg der Schlange';

  @override
  String get trailCosmicDesc => 'Kosmischer Staub und Nebeleffekte';

  @override
  String get trailNeonDesc => 'Helles Neonleuchten im Cyberpunk-Stil';

  @override
  String get trailShadowDesc => 'Dunkle Schattenspur mit Raucheffekten';

  @override
  String get trailCrystalDesc => 'Kristallsplitter, die langsam verblassen';

  @override
  String get trailDragonDesc => 'Mystische Spur aus Drachenatem';

  @override
  String get coinPackSmall => 'Starterpaket';

  @override
  String get coinPackMedium => 'Sparpaket';

  @override
  String get coinPackLarge => 'Premium-Paket';

  @override
  String get coinPackMega => 'Ultimatives Paket';

  @override
  String coinsAmount(Object coins) {
    return '$coins Münzen';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus Bonus';
  }

  @override
  String get boardSmall => 'Klein';

  @override
  String get boardClassic => 'Klassik';

  @override
  String get boardLarge => 'Groß';

  @override
  String get boardHuge => 'Riesig';

  @override
  String get boardEpic => 'Episch';

  @override
  String get boardMassive => 'Gigantisch';

  @override
  String get boardUltimate => 'Ultimativ';

  @override
  String get boardSmallDesc => 'Schnelle Runden auf engem Raum';

  @override
  String get boardClassicDesc => 'Snake wie im Original';

  @override
  String get boardLargeDesc => 'Mehr Platz zum Wachsen';

  @override
  String get boardHugeDesc => 'Viel Platz, viel Anspruch';

  @override
  String get boardEpicDesc => 'Ein großes Spielfeld für Fortgeschrittene';

  @override
  String get boardMassiveDesc => 'Enormes Spielfeld für epische Runden';

  @override
  String get boardUltimateDesc => 'Das größte Spielfeld überhaupt';

  @override
  String get crashLabelSkip => 'Auslassen';

  @override
  String get crashLabelUntilTap => 'Bis zum Antippen';

  @override
  String get tgmClassic => 'Klassik';

  @override
  String get tgmSpeedRun => 'Speedrun';

  @override
  String get tgmSurvival => 'Überleben';

  @override
  String get tgmNoWalls => 'Ohne Wände';

  @override
  String get tgmPowerUpMadness => 'Power-up-Wahnsinn';

  @override
  String get tgmPerfectGame => 'Perfektes Spiel';

  @override
  String get tgmClassicDesc => 'Die normalen Snake-Regeln';

  @override
  String get tgmSpeedRunDesc => 'Das Spiel wird rasch schneller';

  @override
  String get tgmSurvivalDesc => 'Halte so lange wie möglich durch';

  @override
  String get tgmNoWallsDesc =>
      'Raus am Rand, auf der anderen Seite wieder rein';

  @override
  String get tgmPowerUpMadnessDesc => 'Ständig neue Power-ups';

  @override
  String get tgmPerfectGameDesc =>
      'Keine Fehler erlaubt - ein Crash beendet die Runde';

  @override
  String get ttDaily => 'Tages-Challenge';

  @override
  String get ttWeekly => 'Wochenturnier';

  @override
  String get ttSpecial => 'Sonderevent';

  @override
  String get tsUpcoming => 'Demnächst';

  @override
  String get tsActive => 'Aktiv';

  @override
  String get tsEnded => 'Beendet';

  @override
  String get cdEasy => 'Leicht';

  @override
  String get cdMedium => 'Mittel';

  @override
  String get cdHard => 'Schwer';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Spielt';

  @override
  String get bprXpBoost => 'XP-Boost';

  @override
  String get bprCoins => 'Münzen';

  @override
  String get bprTheme => 'Theme';

  @override
  String get bprSkin => 'Schlangen-Skin';

  @override
  String get bprTrail => 'Spureffekt';

  @override
  String get bprPowerUp => 'Power-up';

  @override
  String get bprTournamentEntry => 'Turnierticket';

  @override
  String get bprTitle => 'Spielertitel';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Sonderbelohnung';

  @override
  String get bprnStarDust => 'Sternenstaub';

  @override
  String get bprnEnergyPack => 'Energiepaket';

  @override
  String get bprnBronzeEntry => 'Bronze-Ticket';

  @override
  String get bprnSilverEntry => 'Silber-Ticket';

  @override
  String get bprnStargazer => 'Sternengucker';

  @override
  String get bprnVoyager => 'Voyager';

  @override
  String get bprnNebulaTheme => 'Nebel-Theme';

  @override
  String get bprnStardustTrail => 'Sternenstaub-Spur';

  @override
  String get bprnLegendaryCrate => 'Legendäre Kiste';

  @override
  String get bprnMegaXp => 'Mega-XP';

  @override
  String get bprnCosmicCharge => 'Kosmische Ladung';

  @override
  String get bprnNovaBurst => 'Nova-Ausbruch';

  @override
  String get bprnGalaxySkin => 'Galaxie-Skin';

  @override
  String get bprnCrystalSerpent => 'Kristallschlange';

  @override
  String get bprnPlasmaWake => 'Plasmaspur';

  @override
  String get bprnCosmicAura => 'Kosmische Aura';

  @override
  String get bprnCyberpunkTheme => 'Cyberpunk-Theme';

  @override
  String get bprnCrystalTheme => 'Kristall-Theme';

  @override
  String get bprnSeasonTrophy => 'Saison-Trophäe';

  @override
  String get bprnCosmicCrown => 'Kosmische Krone';

  @override
  String get bprnCosmicLegend => 'Kosmische Legende';

  @override
  String get bprnStarCommander => 'Sternenkommandant';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Münzen';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Gratis-Belohnung: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Exklusiv mit Premium: $type';
  }

  @override
  String get insHowToPlay => 'SO GEHT’S';

  @override
  String get insObjective => 'ZIEL';

  @override
  String get insObjectiveBody =>
      'Friss und wachse. Eine Wand oder dein eigener Körper beendet die Runde, und die Schlange wird mit der Zeit immer schneller.';

  @override
  String get insControls => 'STEUERUNG';

  @override
  String get insSwipeUp => 'Nach oben wischen ↑';

  @override
  String get insSwipeUpDesc => 'Schlange nach oben lenken';

  @override
  String get insSwipeDown => 'Nach unten wischen ↓';

  @override
  String get insSwipeDownDesc => 'Schlange nach unten lenken';

  @override
  String get insSwipeLeft => 'Nach links wischen ←';

  @override
  String get insSwipeLeftDesc => 'Schlange nach links lenken';

  @override
  String get insSwipeRight => 'Nach rechts wischen →';

  @override
  String get insSwipeRightDesc => 'Schlange nach rechts lenken';

  @override
  String get insArrowKeys => 'Pfeiltasten';

  @override
  String get insArrowKeysDesc => 'Richtung ändern';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Richtung ändern';

  @override
  String get insSpacebar => 'Leertaste';

  @override
  String get insSpacebarDesc => 'Pause/Weiter';

  @override
  String get insFoodTypes => 'FUTTERARTEN';

  @override
  String get insNormalFood => 'Normales Futter';

  @override
  String get insBonusFood => 'Bonusfutter';

  @override
  String get insSpecialFood => 'Spezialfutter';

  @override
  String get insRules => 'REGELN';

  @override
  String get insRule1 => 'Friss Futter, um zu wachsen und zu punkten.';

  @override
  String get insRule2 =>
      'Je länger die Schlange und je höher dein Level, desto schneller.';

  @override
  String get insRule3 =>
      'Eine Wand oder dein eigener Körper beendet die Runde.';

  @override
  String get insRule4 =>
      'Keine Kehrtwende: Die Schlange kann nicht in sich selbst umdrehen.';

  @override
  String get insRule5 =>
      'Gecrasht? Mit RETTEN auf dem Game-over-Bildschirm geht es weiter: Sieh dir eine kurze Werbung an oder zahl mit Münzen, bevor die Zeit abläuft.';

  @override
  String get insProTips => 'PROFI-TIPPS';

  @override
  String get insTip1 => 'Bleib anfangs am Rand und halt die Mitte frei.';

  @override
  String get insTip2 => 'Denk zwei Kurven voraus, nicht eine.';

  @override
  String get insTip3 => 'Nutz die Zeitlupe, um aus engen Stellen rauszukommen.';

  @override
  String get insTip4 =>
      'Friss ohne Pause: Eine ×3-Kombo verdreifacht jedes Futter.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins Münzen und $xp XP abgeholt!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins Münzen abgeholt!';
  }

  @override
  String get dchWatchTo2x => '2× MIT WERBUNG';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Verdoppelt! +$coins Bonusmünzen!';
  }

  @override
  String get dchAllCompleteTitle => 'Alle Challenges geschafft!';

  @override
  String get dchBonusClaimed => 'Bonus abgeholt';

  @override
  String get dchBonusPending =>
      'Bonus wartet — hol eine Challenge-Belohnung ab';

  @override
  String get dchCheckBack => 'Schau später nach neuen Tages-Challenges!';

  @override
  String get dchAbout => 'Über die Tages-Challenges';

  @override
  String get dchAbout1 => 'Jeden Tag um Mitternacht neue Challenges';

  @override
  String get dchAbout2 => 'Schaff Challenges und verdien Münzen';

  @override
  String get dchAbout3 => 'Sammle XP für dein Profil-Level';

  @override
  String get dchAbout4 => 'Schaff alle 3 für einen Extrabonus!';

  @override
  String get dchAllBonusTitle => 'Bonus für alle Challenges';

  @override
  String get dchAllBonusDesc => 'Alle Tages-Challenges für heute geschafft.';

  @override
  String get wqNoQuests =>
      'Noch keine Wochenquests — schau am Montag wieder rein';

  @override
  String get wqTitle => 'Wochenquests';

  @override
  String get rvNotFound => 'Replay nicht gefunden';

  @override
  String get rvLoadFailed => 'Replay konnte nicht laden';

  @override
  String get rvLoadingTitle => 'Replay wird geladen...';

  @override
  String get rvLoading => 'Replay wird geladen...';

  @override
  String get rvGoBack => 'Zurück';

  @override
  String get rvScore => 'Punkte';

  @override
  String get rvLevel => 'Level';

  @override
  String get rvFrame => 'Frame';

  @override
  String get rvTime => 'Zeit';

  @override
  String get rvNoFrameData => 'Keine Frame-Daten';

  @override
  String get rvSpeedLabel => 'Tempo: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Futter gefressen: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Power-up geholt: $type';
  }

  @override
  String get unEmpty => 'Der Nutzername darf nicht leer sein';

  @override
  String get unSetFailed => 'Nutzername konnte nicht gesetzt werden';

  @override
  String get unPickTitle => 'Wähl deinen Nutzernamen';

  @override
  String get unPickBody =>
      'So erscheinst du in der Rangliste. Einen Vorschlag haben wir schon — behalt ihn oder ändere ihn.';

  @override
  String get unLabel => 'Nutzername';

  @override
  String get unSaving => 'SPEICHERN...';

  @override
  String get unContinue => 'WEITER';

  @override
  String get unChangeAnytime =>
      'Du kannst ihn jederzeit in den Optionen ändern.';

  @override
  String unMinLength(Object min) {
    return 'Der Nutzername braucht mindestens $min Zeichen';
  }

  @override
  String unMaxLength(Object max) {
    return 'Der Nutzername darf höchstens $max Zeichen haben';
  }

  @override
  String get unPattern =>
      'Der Nutzername muss mit einem Buchstaben beginnen und darf nur Buchstaben, Zahlen und Unterstriche enthalten';

  @override
  String get unReserved => 'Dieser Nutzername ist reserviert und nicht nutzbar';

  @override
  String get unTaken => 'Dieser Nutzername ist schon vergeben';

  @override
  String get unUpdateFailed => 'Nutzername konnte nicht geändert werden';

  @override
  String pcVersionLine(Object version) {
    return 'Version $version · bitte lesen und zustimmen';
  }

  @override
  String get pcTabPrivacy => 'Datenschutzerklärung';

  @override
  String get pcTabTerms => 'Nutzungsbedingungen';

  @override
  String get pcAgree =>
      'Ich habe die neue Datenschutzerklärung und die neuen Nutzungsbedingungen gelesen und stimme zu';

  @override
  String get pcContinue => 'Weiter';

  @override
  String lgAvailableAt(Object url) {
    return 'Du findest dieses Dokument unter $url.';
  }

  @override
  String get lgUnavailable =>
      'Dieses Dokument ist gerade nicht verfügbar. Bitte versuch es später erneut.';

  @override
  String get auTitle => 'Zum Kaufen bitte registrieren';

  @override
  String get auBody =>
      'Mit einem Gastkonto kannst du spielen und lokal speichern, aber nichts kaufen oder abonnieren. Verknüpf ein Konto, um Käufe freizuschalten — deine Münzen, Looks und Rekorde bleiben erhalten.';

  @override
  String get auSignInTitle => 'Sichere deinen Fortschritt';

  @override
  String get auSignInBody =>
      'Verknüpf ein Konto, damit Münzen, Looks und Rekorde sicher sind und du auf jedem Gerät spielen kannst. Nichts von dem, was du hast, geht verloren.';

  @override
  String get auApple => 'Weiter mit Apple';

  @override
  String get auAppleSub =>
      'Melde dich mit deiner Apple-ID an. Deine E-Mail kann privat bleiben.';

  @override
  String get auGoogle => 'Weiter mit Google';

  @override
  String get auGoogleSub =>
      'Geht am schnellsten. Melde dich mit deinem Google-Konto an.';

  @override
  String get auLinked => 'Konto verknüpft. Du kannst jetzt einkaufen.';

  @override
  String get auEmail => 'Konto mit E-Mail erstellen';

  @override
  String get auEmailSub =>
      'Nimm eine beliebige E-Mail und ein eigenes Passwort. Auf jedem Gerät wiederherstellbar.';

  @override
  String get auNotNow => 'Jetzt nicht';

  @override
  String get auErrCredentialInUse =>
      'Diese Anmeldedaten gehören schon zu einem anderen Konto. Melde dich stattdessen damit an.';

  @override
  String get auErrAlreadyLinked => 'Dieses Konto ist schon verknüpft.';

  @override
  String get auErrRequiresRecentLogin =>
      'Melde dich zur Sicherheit vor dem Verknüpfen erneut an.';

  @override
  String get auErrNetwork => 'Netzwerkfehler. Prüf deine Verbindung.';

  @override
  String get auErrGeneric => 'Verknüpfen fehlgeschlagen. Versuch es erneut.';

  @override
  String get sroSettingUpTitle => 'Dein Konto wird eingerichtet…';

  @override
  String get sroSettingUpBody =>
      'Wir bereiten alles für deine erste Runde vor. Das passiert nur einmal.';

  @override
  String get sroLoadingTitle => 'Deine bisherigen Daten werden geladen…';

  @override
  String get sroLoadingBody =>
      'Statistik, Erfolge, Münzen und Freigeschaltetes kommen aus der Cloud.';

  @override
  String get sroRestoringTitle => 'Fortschritt wird wiederhergestellt…';

  @override
  String get sroRestoringBody =>
      'Alles wird auf dieses Gerät übertragen. Schließ die App nicht.';

  @override
  String get sroDoneTitle => 'Alles bereit!';

  @override
  String get sroDoneBody => 'Dein Fortschritt ist wiederhergestellt.';

  @override
  String get sroFailedTitle => 'Wiederherstellen fehlgeschlagen';

  @override
  String get sroFailedBody =>
      'Die Cloud ist gerade nicht erreichbar. Prüf deine Internetverbindung und versuch es erneut. Du kannst auch ohne Wiederherstellung weitermachen — beim nächsten Öffnen der App versuchen wir es noch mal.';

  @override
  String get sroTryAgain => 'Erneut versuchen';

  @override
  String get sroContinueAnyway => 'Trotzdem weiter';

  @override
  String get ssiOfflinePending =>
      'Offline - Abgleich folgt, sobald du verbunden bist';

  @override
  String get ssiSyncing => 'Wird abgeglichen...';

  @override
  String get ssiAllSynced => 'Alles abgeglichen';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge nicht abgeglichen',
      one: '1 Eintrag nicht abgeglichen',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge warten auf Abgleich',
      one: '1 Eintrag wartet auf Abgleich',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Werbung wird geladen…';

  @override
  String get tbTimesUp => 'ZEIT ABGELAUFEN!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Weiter geht’s · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Werbung ansehen — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Runde beenden';

  @override
  String get dbTitle => 'Tagesbonus';

  @override
  String get dbClaimToday => 'Hol dir deine Tagesbelohnung!';

  @override
  String get dbComeBack => 'Komm morgen wieder!';

  @override
  String dbDayChip(Object day) {
    return 'T$day';
  }

  @override
  String get dbTodaysReward => 'Heutiger Bonus';

  @override
  String get dbAlreadyClaimed => 'Heute schon abgeholt';

  @override
  String get dbClaim => 'BELOHNUNG ABHOLEN';

  @override
  String get dbClaim2x => '2× ABHOLEN — WERBUNG ANSEHEN';

  @override
  String get npPrimerTitle => 'Verpass nichts!';

  @override
  String get npPrimerBody =>
      'Wir schicken nur ein paar Mitteilungen am Tag — die Erinnerung an deine Tages-Challenge und Sonderevents.\n\nKein Spam, versprochen. 🐍';

  @override
  String get npMaybeLater => 'Vielleicht später';

  @override
  String get npAllSet => '🎉 Alles bereit!';

  @override
  String get npTurnOn => 'Ja, gern';

  @override
  String get npSoftTitle => 'Auf dem Laufenden bleiben?';

  @override
  String get npSoftBody =>
      'Schalte Mitteilungen ein und wir erinnern dich an deine Tages-Challenges und Serien — und an die großen Dinge wie GRATIS-Premium-Aktionen und Sonderevents.\n\nNur ein paar am Tag, kein Spam. 🐍';

  @override
  String get npNotNow => 'Jetzt nicht';

  @override
  String get npEnable => 'Mitteilungen einschalten';

  @override
  String get aroUnlocked => 'ERFOLG FREIGESCHALTET';

  @override
  String get aroTapToContinue => 'Tippen zum Fortfahren';

  @override
  String get aroSkip => 'WEITER';

  @override
  String aroSkipCount(Object count) {
    return 'WEITER ($count)';
  }

  @override
  String get luLevelUp => 'LEVEL-UP!';

  @override
  String luReached(Object level) {
    return 'Du hast Level $level erreicht';
  }

  @override
  String get luNice => 'SUPER';

  @override
  String get cfTapContinue => 'Tippe irgendwo, um fortzufahren';

  @override
  String get cfTapSkip => 'Tippe irgendwo zum Überspringen';

  @override
  String get xgTitle => 'Runde beenden?';

  @override
  String get xgBody =>
      'Willst du wirklich aufhören? Der Fortschritt dieser Runde geht verloren.';

  @override
  String get xgExit => 'Beenden';

  @override
  String get rgTitle => 'Runde neu starten?';

  @override
  String get rgBody =>
      'Willst du wirklich von vorn anfangen? Die aktuelle Runde ist dann weg.';

  @override
  String get rgRestart => 'Neu starten';

  @override
  String get ccTitle => 'Wie möchtest du steuern?';

  @override
  String get ccBody =>
      'Wähl eine Art — unter Optionen → Steuerung kannst du jederzeit wechseln.';

  @override
  String get ccSwipe => 'Wischgesten';

  @override
  String get ccSwipeSub => 'Wisch irgendwo auf dem Spielfeld zum Abbiegen.';

  @override
  String get ccDpad => 'D-Pad-Steuerung';

  @override
  String get ccDpadSub => 'Richtungstasten auf dem Bildschirm.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins Münzen für dich!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Werbung ansehen — +$coins Münzen';
  }

  @override
  String get rcNoAd => 'Gerade keine Werbung verfügbar';

  @override
  String get raOptIn => 'Freiwillig — ansehen und verdienen';

  @override
  String get compassSemantics => 'Anzeige der Wischrichtung';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Tagesbonus verdoppelt — +$coins Bonusmünzen!';
  }

  @override
  String get nsNewNotification => 'Du hast eine neue Mitteilung';

  @override
  String get nsAchievementUnlocked => '🏆 Erfolg freigeschaltet!';

  @override
  String get nsDailyReminderTitle => '🐍 Zeit für Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Schaff deine Tages-Challenge und kletter in der Rangliste!';

  @override
  String get mpErrMatchmaking =>
      'Gegnersuche fehlgeschlagen. Versuch es erneut.';

  @override
  String get mpErrCreateFailed => 'Match nicht erstellt';

  @override
  String get mpErrJoinFailed =>
      'Beitritt fehlgeschlagen. Das Match ist voll oder existiert nicht.';

  @override
  String get mpErrReadyFailed => 'Bereit-Status konnte nicht geändert werden';

  @override
  String get mpErrStartFailed => 'Match konnte nicht starten';

  @override
  String get mpErrStartTimeout =>
      'Der Start hat zu lange gedauert. Versuch es erneut.';

  @override
  String get mpErrReconnectFailed => 'Neuverbindung zum Match fehlgeschlagen.';

  @override
  String get mpErrConnectionLost =>
      'Verbindung weg — das Match ließ sich nicht fortsetzen.';

  @override
  String get mpErrMatchEndedAway => 'Das Match endete, während du weg warst.';

  @override
  String get mpErrWaitingReady => 'Warte, bis alle bereit sind';

  @override
  String get mpErrOnlyHost => 'Nur der Host kann das Match starten';

  @override
  String get mpErrSessionExpired => 'Match abgelaufen. Bitte erstell ein neues';

  @override
  String get mpErrAlreadyStarted => 'Das Match läuft schon';

  @override
  String get mpErrNeedTwoPlayers => 'Für ein Match braucht es genau 2 Spieler';

  @override
  String get mpErrSignIn => 'Melde dich an, um Versus zu spielen';

  @override
  String get mpErrReconnectExpired => 'Zeit zum Neuverbinden abgelaufen';

  @override
  String get mpErrCheckInternet => 'Verbindung weg. Prüf dein Internet';

  @override
  String get mpErrUnableJoin =>
      'Beitritt zum Raum fehlgeschlagen. Versuch es erneut';

  @override
  String get mpErrGeneric => 'Etwas ist schiefgelaufen. Versuch es erneut';

  @override
  String stDurSeconds(Object s) {
    return '$s s';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m min';
  }

  @override
  String stDurHours(Object h) {
    return '$h h';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m min $s s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h h $m min';
  }

  @override
  String wqClaimable(Object count) {
    return '$count abholbar';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins Münzen, +$xp BP-XP';
  }

  @override
  String get insPoints10 => '10 Punkte';

  @override
  String get insPoints25 => '25 Punkte';

  @override
  String get insPoints50 => '50 Punkte';

  @override
  String get unRules =>
      '• 3-20 Zeichen\n• Muss mit einem Buchstaben beginnen\n• Nur Buchstaben, Zahlen und Unterstriche';

  @override
  String get dcTitleScoreEasy => 'Einstiegspunkte';

  @override
  String get dcTitleScoreMedium => 'Mit Können';

  @override
  String get dcTitleScoreHard => 'Punktemeister';

  @override
  String get dcTitleFoodEasy => 'Hungrige Schlange';

  @override
  String get dcTitleFoodMedium => 'Festschmaus';

  @override
  String get dcTitleFoodHard => 'Nimmersatt';

  @override
  String get dcTitleSurvivalEasy => 'Durchgehalten';

  @override
  String get dcTitleSurvivalMedium => 'Ausdauer';

  @override
  String get dcTitleSurvivalHard => 'Unsterblich';

  @override
  String get dcTitleGamesEasy => 'Kurz mal rein';

  @override
  String get dcTitleGamesMedium => 'Am Ball';

  @override
  String get dcTitleGamesHard => 'Schlangensüchtig';

  @override
  String get dcTitleModeEasy => 'Klassikfan';

  @override
  String get dcTitleModeMedium => 'Zen-Meister';

  @override
  String get dcTitleModeHard => 'Tempoteufel';

  @override
  String dcDescScore(Object target) {
    return 'Hol mindestens $target Punkte in einer Runde';
  }

  @override
  String dcDescFood(Object target) {
    return 'Friss heute $target Häppchen';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Überlebe $target Sekunden in einer Runde';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Spiel heute $target Runden',
      one: 'Spiel heute 1 Runde',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'zu deinen Münzen dazu · spiel weiter';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Spiel $target Runden: $mode',
      one: 'Spiel 1 Runde: $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Wochen-Warm-up';

  @override
  String get wqTitleScoreMedium => 'Schnelle Reflexe';

  @override
  String get wqTitleScoreHard => 'Punkte-Champion';

  @override
  String get wqTitleFoodEasy => 'Wochensnack';

  @override
  String get wqTitleFoodMedium => 'Gefräßig';

  @override
  String get wqTitleFoodHard => 'Bodenlos';

  @override
  String get wqTitleGamesEasy => 'Fünf pro Woche';

  @override
  String get wqTitleGamesMedium => 'Routine geschlüpft';

  @override
  String get wqTitleGamesHard => 'Marathonbrut';

  @override
  String get wqTitleSurvivalEasy => 'Zwei Minuten schlängeln';

  @override
  String get wqTitleSurvivalMedium => 'Fünf Minuten schlängeln';

  @override
  String get wqTitleSurvivalHard => 'Zehn Minuten schlängeln';

  @override
  String get wqTitleTournament => 'Turnier-Stammgast';

  @override
  String get wqTitleDailyEasy => 'Tag für Tag';

  @override
  String get wqTitleDailyMedium => 'Tagesprofi';

  @override
  String wqDescScore(Object target) {
    return 'Hol $target Punkte in einer Runde';
  }

  @override
  String wqDescFood(Object target) {
    return 'Friss diese Woche $target Häppchen';
  }

  @override
  String wqDescGames(Object target) {
    return 'Spiel diese Woche $target Runden';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Überlebe $target s in einer Runde';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Spiel $target Turnierrunden',
      one: 'Spiel 1 Turnierrunde',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Schaff diese Woche $target Tages-Challenges';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Tages-Challenge - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Wochenmeisterschaft - Woche $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Monats-Grand-Prix - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Kämpf in der heutigen 24-Stunden-Challenge um die höchste Punktzahl! Den Besten winken Münzen und Ruhm.';

  @override
  String get tnDescWeekly =>
      'Der große Showdown der Woche! Tritt gegen die Besten an und hol dir fette Belohnungen.';

  @override
  String get tnDescMonthly =>
      'Das größte Turnier des Monats! Zeig, dass dir in Snake niemand was vormacht.';

  @override
  String tnRewardRank(Object rank) {
    return 'Platz $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Münzen für Platz $rank';
  }

  @override
  String get achTitleScore1500 => 'Schwung';

  @override
  String get achDescScore1500 => 'Hol 1.500 Punkte in einer Runde';

  @override
  String get achTitleScore3000 => 'Nicht zu halten';

  @override
  String get achDescScore3000 => 'Hol 3.000 Punkte in einer Runde';

  @override
  String get achTitleScore7500 => 'Unerbittlich';

  @override
  String get achDescScore7500 => 'Hol 7.500 Punkte in einer Runde';

  @override
  String get achTitleScore15000 => 'Spitzenjäger';

  @override
  String get achDescScore15000 => 'Hol 15.000 Punkte in einer Runde';

  @override
  String get achTitleScore35000 => 'Maschinenhirn';

  @override
  String get achDescScore35000 => 'Hol 35.000 Punkte in einer Runde';

  @override
  String get achTitleScore75000 => 'Übermenschlich';

  @override
  String get achDescScore75000 => 'Hol 75.000 Punkte in einer Runde';

  @override
  String get achTitleScore250000 => 'Viertelmillion';

  @override
  String get achDescScore250000 => 'Hol 250.000 Punkte in einer Runde';

  @override
  String get achTitleBeyondTime => 'Jenseits der Zeit';

  @override
  String get achDescBeyondTime => 'Überlebe 45 Minuten in einer Runde';

  @override
  String get achTitleHourbound => 'Volle Stunde';

  @override
  String get achDescHourbound => 'Überlebe eine ganze Stunde in einer Runde';

  @override
  String get achTitleSnakeDevotee => 'Der Schlange treu';

  @override
  String get achDescSnakeDevotee => 'Spiel 2.500 Runden';

  @override
  String get achTitleTenThousandClub => 'Zehntausender-Club';

  @override
  String get achDescTenThousandClub => 'Spiel 10.000 Runden';

  @override
  String get achTitleZenVeteran => 'Zen-Veteran';

  @override
  String get achDescZenVeteran => 'Beende 100 Runden im Zen-Modus';

  @override
  String get achTitleSpeedVeteran => 'Tempo-Veteran';

  @override
  String get achDescSpeedVeteran => 'Beende 100 Runden Tempo-Challenge';

  @override
  String get achTitleMultifoodVeteran => 'Multi-Futter-Veteran';

  @override
  String get achDescMultifoodVeteran => 'Beende 100 Runden Multi-Futter';

  @override
  String get achTitleTimeattackVeteran => 'Zeitjagd-Veteran';

  @override
  String get achDescTimeattackVeteran => 'Beende 100 Runden Zeitjagd';

  @override
  String get achTitleSurvivalVeteran => 'Überlebens-Veteran';

  @override
  String get achDescSurvivalVeteran => 'Beende 100 Runden Überleben';

  @override
  String get achTitlePumInitiate => 'Wahnsinns-Neuling';

  @override
  String get achDescPumInitiate => 'Beende 10 Runden Power-up-Wahnsinn';

  @override
  String get achTitlePumVeteran => 'Wahnsinns-Veteran';

  @override
  String get achDescPumVeteran => 'Beende 100 Runden Power-up-Wahnsinn';

  @override
  String get achTitlePerfectInitiate => 'Purist';

  @override
  String get achDescPerfectInitiate => 'Beende 10 Runden Perfektes Spiel';

  @override
  String get achTitlePerfectVeteran => 'Disziplin';

  @override
  String get achDescPerfectVeteran => 'Beende 100 Runden Perfektes Spiel';

  @override
  String get achTitleZen10000 => 'Zen im Überfluss';

  @override
  String get achDescZen10000 => 'Hol 10.000 Punkte im Zen-Modus';

  @override
  String get achTitleSpeed5000 => 'Verwischt';

  @override
  String get achDescSpeed5000 => 'Hol 5.000 Punkte in Tempo-Challenge';

  @override
  String get achTitleMultifood10000 => 'Endloses Buffet';

  @override
  String get achDescMultifood10000 => 'Hol 10.000 Punkte in Multi-Futter';

  @override
  String get achTitleTimeattack5000 => 'Gegen die Uhr';

  @override
  String get achDescTimeattack5000 => 'Hol 5.000 Punkte in Zeitjagd';

  @override
  String get achTitlePum2000 => 'Aufgeladen';

  @override
  String get achDescPum2000 => 'Hol 2.000 Punkte in Power-up-Wahnsinn';

  @override
  String get achTitlePerfect1000 => 'Makellose Runde';

  @override
  String get achDescPerfect1000 => 'Hol 1.000 Punkte in Perfektes Spiel';

  @override
  String get achTitleComboSingularity => 'Kombo-Singularität';

  @override
  String get achDescComboSingularity =>
      'Schaff eine 200er-Kombo in einer Runde';

  @override
  String get achTitleWorldSerpent => 'Weltenschlange';

  @override
  String get achDescWorldSerpent => 'Bring deine Schlange auf Länge 750';

  @override
  String get achTitleLightspeed => 'Lichttempo';

  @override
  String get achDescLightspeed => 'Erreiche in einer Runde Spiellevel 30';

  @override
  String get achTitlePowerOverwhelming => 'Pure Übermacht';

  @override
  String get achDescPowerOverwhelming => 'Sammle insgesamt 5.000 Power-ups';

  @override
  String get achTitleGreedIsGood => 'Gier ist gut';

  @override
  String get achDescGreedIsGood => 'Sammle 25 Power-ups „Punkte-Multiplikator“';

  @override
  String get achTitleTimeBender => 'Zeitbieger';

  @override
  String get achDescTimeBender => 'Sammle 25 Power-ups „Zeitlupe“';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Friss insgesamt 100.000 Häppchen';

  @override
  String get achTitleLivingLegend => 'Lebende Legende';

  @override
  String get achDescLivingLegend => 'Sammle insgesamt 50.000.000 Punkte';

  @override
  String get achTitlePerpetualMotion => 'Perpetuum mobile';

  @override
  String get achDescPerpetualMotion => '50 Runden in Folge (je 30+ s)';

  @override
  String get achTitleImmaculate => 'Blütenrein';

  @override
  String get achDescImmaculate => 'Schaff 100 perfekte Runden';

  @override
  String get achTitleFortnightFaithful => 'Zwei Wochen treu';

  @override
  String get achDescFortnightFaithful => 'Spiel an 14 Tagen in Folge';

  @override
  String get achTitleSteadySnake => 'Stetige Schlange';

  @override
  String get achDescSteadySnake => 'Überlebe in 100 Runden 30+ Sekunden';

  @override
  String get achTitleMarathonMonth => 'Marathongeist';

  @override
  String get achDescMarathonMonth => 'Überlebe in 1.000 Runden 30+ Sekunden';

  @override
  String get achTitleLunchtimeLegend => 'Mittagslegende';

  @override
  String get achDescLunchtimeLegend =>
      'Beende eine Runde zwischen 12 und 14 Uhr';

  @override
  String get achTitleVersusFirstWin => 'Gegner geschockt';

  @override
  String get achDescVersusFirstWin => 'Gewinn dein erstes Versus-Match';

  @override
  String get achTitleVersusWins10 => 'Duell-Stammgast';

  @override
  String get achDescVersusWins10 => 'Gewinn 10 Versus-Matches';

  @override
  String get achTitleVersusWins50 => 'Arena-Champion';

  @override
  String get achDescVersusWins50 => 'Gewinn 50 Versus-Matches';

  @override
  String get achTitleVersusHouse5 => 'Hausbesuch';

  @override
  String get achDescVersusHouse5 => 'Besieg die Hausschlange 5-mal';

  @override
  String get achTitleVersusBeatExpert => 'Hausrecht';

  @override
  String get achDescVersusBeatExpert => 'Besieg die Hausschlange in Bestform';

  @override
  String get achTitleVersusHumanWin => 'Ebenbürtig';

  @override
  String get achDescVersusHumanWin => 'Besieg in Versus einen echten Gegner';

  @override
  String get achTitleVersusBlowout => 'Abfuhr';

  @override
  String get achDescVersusBlowout =>
      'Gewinn ein Versus-Match mit 50+ Punkten Vorsprung';

  @override
  String get achTitleCloseCall => 'Knapp!';

  @override
  String get achDescCloseCall => 'Weich einem Crash im letzten Moment aus';

  @override
  String get achTitleCloseCall25 => 'Katzenreflexe';

  @override
  String get achDescCloseCall25 => 'Weich 25 Crashs im letzten Moment aus';

  @override
  String get achTitleCloseCall100 => 'Neun Leben';

  @override
  String get achDescCloseCall100 => 'Weich 100 Crashs im letzten Moment aus';

  @override
  String get achTitleDoubleEscape => 'Doppelt entwischt';

  @override
  String get achDescDoubleEscape =>
      'Weich in einer Runde 2 Crashs im letzten Moment aus';

  @override
  String get achTitleThemeCollector3 => 'Raumgestaltung';

  @override
  String get achDescThemeCollector3 => 'Besitz 3 Premium-Themes';

  @override
  String get achTitleThemeCollector6 => 'Eigene Galerie';

  @override
  String get achDescThemeCollector6 => 'Besitz 6 Premium-Themes';

  @override
  String get achTitleDressedUp => 'Rausgeputzt';

  @override
  String get achDescDressedUp => 'Beende eine Runde mit Skin und Spur';

  @override
  String get achTitleSeasonalStyle => 'Mode der Saison';

  @override
  String get achDescSeasonalStyle =>
      'Beende eine Runde in einem zeitlich begrenzten Theme';

  @override
  String get achTitleSeasonTier10 => 'Saisonaufstieg';

  @override
  String get achDescSeasonTier10 => 'Erreiche Saison-Stufe 10';

  @override
  String get achTitleSeasonTier30 => 'Saisongipfel';

  @override
  String get achDescSeasonTier30 => 'Erreiche Saison-Stufe 30';

  @override
  String get achTitleQuestSweep => 'Abgeräumt';

  @override
  String get achDescQuestSweep => 'Schaff alle Wochenquests in einer Woche';

  @override
  String get achTitleChristmasRun => 'Schneetag';

  @override
  String get achDescChristmasRun => 'Beende eine Runde am 25. Dezember';

  @override
  String get achTitleNewYearRun => 'Neuanfang';

  @override
  String get achDescNewYearRun => 'Beende eine Runde an Neujahr';

  @override
  String get legalNoticePrefix => 'Mit dem Spielen akzeptierst du: ';

  @override
  String get legalNoticeAnd => ' und ';

  @override
  String get dayOneReminderTitle => 'Deine Schlange vermisst dich 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Dein Rekord ist $score. Schaffst du mehr?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Schnelle Runde? Dein erster Rekord wartet.';

  @override
  String get rvAteFoodUnknown => '🍎 Futter gefressen';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Power-up geholt';

  @override
  String get boardTall => 'Hoch';

  @override
  String get boardTallDesc =>
      'Füllt das Handydisplay — mehr Platz zum Schlängeln';

  @override
  String get boardTallPlus => 'Hoch Plus';

  @override
  String get boardTallPlusDesc => 'Eine größere Arena im Handyformat';

  @override
  String get mpErrReadyTimeout =>
      'Dein Match ist nicht gestartet — nicht alle waren bereit. Tippe auf „Gegner suchen“, um es erneut zu versuchen.';

  @override
  String get mpErrHostDidNotStart =>
      'Der Host hat das Match nicht gestartet. Tippe erneut auf „Gegner suchen“.';

  @override
  String get mpErrNoResult =>
      'Das Match ist vorbei, aber das Ergebnis kam hier nicht an.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Bereit-Check · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Warte, bis dein Gegner bereit ist…';

  @override
  String get gameDirectionalPad => 'D-Pad';

  @override
  String get gamePauseGame => 'Pause';

  @override
  String get gameResumeGame => 'Weiterspielen';

  @override
  String get gameLeaveMatch => 'Match verlassen';

  @override
  String get gameSteerUp => 'Nach oben lenken';

  @override
  String get gameSteerDown => 'Nach unten lenken';

  @override
  String get gameSteerLeft => 'Nach links lenken';

  @override
  String get gameSteerRight => 'Nach rechts lenken';

  @override
  String get mpTurnBlocked => 'Blockiert';

  @override
  String get insHudPause => 'Pause-Taste';

  @override
  String get insHudPauseDesc => 'Pause oder weiter — oben rechts im Spiel';

  @override
  String get insDpad => 'D-Pad auf dem Bildschirm';

  @override
  String get insDpadDesc => 'Vier Pfeiltasten, eine pro Richtung';

  @override
  String get insControlsNote =>
      'Wähl Steuerung und Größe unter Optionen → Steuerung oder während der Runde im Pausenmenü.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => '1v1 online';

  @override
  String get insVersusOnlineDesc =>
      'Klassik-Regeln, zwei Schlangen, ein Spielfeld, in Echtzeit';

  @override
  String get insVersusQuick => 'Schnelles Match';

  @override
  String get insVersusQuickDesc => 'Findet automatisch einen Gegner für dich';

  @override
  String get insVersusRoom => 'Privater Raum';

  @override
  String get insVersusRoomDesc =>
      'Erstell einen Raum und teil den Code oder tritt einem bei';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Klassik · Schnelles Match oder Freunde einladen';

  @override
  String get hwVersusTitle => 'Spiel gegen andere';

  @override
  String get hwVersusMsg =>
      'Versus ist 1v1 Klassik online. „Schnelles Match“ findet einen Gegner, oder du erstellst einen privaten Raum und lädst Freunde ein.';

  @override
  String get hwHelpTitle => 'Sonst noch was?';

  @override
  String get hwHelpMsg =>
      'Optionen, Trophäen, Replays, Turniere, Freunde und die Regeln: alles hinter diesem Zahnrad.';

  @override
  String get insOnPhone => 'Auf diesem Gerät';

  @override
  String get insOnKeyboard => 'Mit Tastatur';

  @override
  String get insSwipe => 'Wischen';

  @override
  String get insSwipeDesc =>
      'Wisch irgendwo auf dem Bildschirm: nach oben, unten, links oder rechts';

  @override
  String get insFoodNote =>
      'Futter erscheint zufällig. Je seltener, desto mehr Punkte.';

  @override
  String get insGoldenApple => 'Goldapfel';

  @override
  String get insGoldenAppleDesc => '100 Punkte · nach Sekunden weg';

  @override
  String get insDietBerry => 'Diätbeere';

  @override
  String get insDietBerryDesc => '5 Punkte · macht dich 3 kürzer';

  @override
  String get rvAteGoldenApple => '✨ Goldapfel!';

  @override
  String get rvAteDietBerry => '🫐 Diätbeere: 3 kürzer';

  @override
  String get insCombos => 'KOMBOS';

  @override
  String get insCombosBody =>
      'Friss weiter und bau eine Kombo auf: 5 Happen in Folge geben ×1,5, 10 geben ×2, 20 geben ×3. Nach sechs Sekunden ohne Futter ist sie weg (nur nicht im Zen-Modus).';

  @override
  String get insPowerUps => 'POWER-UPS';

  @override
  String get insPowerUpsBody =>
      'Ab und zu taucht eins auf dem Spielfeld auf. Schlängel drüber und es wirkt sofort.';

  @override
  String get insModes => 'SPIELMODI';

  @override
  String get insModesNote =>
      'Alle gratis. Mit ◀ ▶ auf der Startseite wechselst du den Modus.';

  @override
  String get settingsSectionYourGame => 'DEIN SPIEL';

  @override
  String get settingsStatisticsSubtitle => 'Alle deine Runden, zusammengezählt';

  @override
  String get settingsReplaysSubtitle => 'Sieh dir gespeicherte Runden an';

  @override
  String get updateAvailableTitle => 'Update verfügbar';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version ist im App Store. Aktualisiere für die neuesten Funktionen und Fehlerbehebungen.';
  }

  @override
  String get updateRequiredTitle => 'Update nötig';

  @override
  String get updateRequiredBody =>
      'Diese Version von Snake Classic wird nicht mehr unterstützt. Bitte aktualisiere im App Store, um weiterzuspielen.';

  @override
  String get updateActionUpdate => 'Aktualisieren';

  @override
  String get updateActionLater => 'Später';

  @override
  String get updateOpenStoreFailed => 'App Store ließ sich nicht öffnen';

  @override
  String get updateRequiredBodyPlay =>
      'Diese Version von Snake Classic wird nicht mehr unterstützt. Bitte aktualisiere bei Google Play, um weiterzuspielen.';

  @override
  String get updateOpenPlayFailed => 'Google Play ließ sich nicht öffnen';

  @override
  String get lbHomeHint => 'LENK IN EINEN BLOCK. ODER TIPP. WIR SAGEN NICHTS.';

  @override
  String get lbDailyAllFed => 'ALLE SATT. BIS MORGEN!';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MODUS $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'DEIN REKORD';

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
    return '1v1 · Wertung $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'TÄGLICH $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'neu in $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SAISON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'noch $days Tage',
      one: 'noch 1 Tag',
    );
    return 'Stufe $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'RANGLISTE';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · im Aufstieg';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Rekord: $score';
  }

  @override
  String get lbHomeStore => 'SHOP';

  @override
  String get lbHomeStoreSub => 'Skins, Themes, Spuren';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENÜ';

  @override
  String get lbTipLabel => 'TIPP';

  @override
  String get lbTip1 => 'Die Wand bewegt sich nicht. Du schon.';

  @override
  String get lbTip2 => 'Kombos verfallen nach 6 Sekunden. Kau weiter.';

  @override
  String get lbTip3 => 'Zen hat keine Wände. Aber immer noch dich.';

  @override
  String get lbTip4 =>
      'Leichte Runden zählen nicht für die Rangliste. Macht nichts.';

  @override
  String get lbTip5 =>
      'Bonusfutter bringt 25, Spezialfutter 50. Gier ist gratis.';

  @override
  String get lbTip6 => 'Wisch früh. Plötzlich kann die Schlange nicht.';

  @override
  String get lbTip7 =>
      'Perfektes Spiel: nie zweimal auf dasselbe Feld. Viel Glück.';

  @override
  String get lbTip8 => 'Mit Pro ist die Rettung gratis. Nur so am Rande.';

  @override
  String lbSplashStatus(String pct) {
    return 'ÄPFEL WERDEN AUFGEWÄRMT… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · KEINE SCHLANGE KAM ZU SCHADEN';
  }

  @override
  String get lbSetupTitle => 'SETUP';

  @override
  String get lbSetupSubtitle =>
      'Du hast die Wahl. Jeder Modus ist gratis. Für immer.';

  @override
  String get lbSetupMode => 'MODUS';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODI · 0 BEZAHLSCHRANKEN';
  }

  @override
  String get lbSetupBoard => 'SPIELFELD';

  @override
  String get lbSetupDifficulty => 'HÄRTEGRAD';

  @override
  String get lbSetupLoadout => 'AUSRÜSTUNG';

  @override
  String get lbSetupGet => 'HOLEN';

  @override
  String get lbBoardTall => 'HOCH';

  @override
  String get lbModeLineClassic => 'Wände beißen.';

  @override
  String get lbModeLineZen => 'Keine Wände. Nur Ruhe.';

  @override
  String get lbModeLineSpeed => 'Schnell. Dann schneller.';

  @override
  String get lbModeLineMultiFood => 'Das Buffet ist offen.';

  @override
  String get lbModeLineSurvival => '3 Leben. Nutz sie gut.';

  @override
  String get lbModeLineTimeAttack => '3 Minuten. Friss alles.';

  @override
  String get lbModeLinePowerUp => 'Power-ups. Ganz viele.';

  @override
  String get lbModeLinePerfect => 'Nie zweimal aufs Feld.';

  @override
  String get lbDiffEasyLine => 'zum Üben · ohne Rangliste';

  @override
  String get lbDiffNormalLine => 'das klassische Tempo';

  @override
  String get lbDiffHardLine => 'zum Angeben';

  @override
  String lbComboWarm(String mult) {
    return '×$mult WARM';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult HEISS · FRISS WEITER';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult IN FLAMMEN';
  }

  @override
  String get lbComboDecay => 'FRISS WAS. SOFORT.';

  @override
  String get lbComboBroken => 'Kombo weg. Kommt vor.';

  @override
  String lbLevelUp(String level) {
    return 'LV $level · JETZT SCHNELLER';
  }

  @override
  String lbLevelShort(String level) {
    return 'LV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'UNBESIEGBAR · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'Wände sind jetzt nur ein Vorschlag';

  @override
  String lbPowerSpeed(String secs) {
    return 'TEMPO · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'halt dich fest';

  @override
  String lbPowerSlow(String secs) {
    return 'ZEITLUPE · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'genieß es';

  @override
  String lbPowerScore(String secs) {
    return '2× PUNKTE · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNET · ${secs}s';
  }

  @override
  String get lbRewindReady => 'RÜCKLAUF BEREIT';

  @override
  String perkLevelReached(int level) {
    return 'Level $level erreicht';
  }

  @override
  String get perkPickTitle => 'WÄHL EINS';

  @override
  String get perkShield => 'Zweite Luft';

  @override
  String get perkShieldDesc =>
      'Dein nächster Crash spult stattdessen 2 Sekunden zurück';

  @override
  String get perkSlow => 'Abbremsen';

  @override
  String get perkSlowDesc => 'Zeitlupe für 20 Sekunden';

  @override
  String get perkDouble => 'Doppelt punkten';

  @override
  String get perkDoubleDesc => '2× Punkte für 20 Sekunden';

  @override
  String get perkMagnetDesc =>
      'Zieht 20 Sekunden lang Futter in der Nähe ins Maul';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name ENDET · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SEKUNDEN. PANIK, ABER MIT STIL.';

  @override
  String lbLifeLost(String left) {
    return '1 LEBEN WENIGER · NOCH $left';
  }

  @override
  String lbHudLen(String len) {
    return 'LÄNGE $len';
  }

  @override
  String get lbScoreLabel => 'PUNKTE';

  @override
  String get lbTurnLeft => 'NACH LINKS';

  @override
  String get lbTurnRight => 'NACH RECHTS';

  @override
  String get lbSwipeToSteer => 'WISCHEN ZUM LENKEN';

  @override
  String get lbPauseTitle => 'PAUSE';

  @override
  String get lbPauseLine => 'Der Apfel wartet. Wahrscheinlich.';

  @override
  String get lbResume => 'WEITER';

  @override
  String get lbResumeSub => '3 · 2 · 1, UND LOS';

  @override
  String get lbRestart => 'NEU STARTEN';

  @override
  String get lbRestartSub => 'gleicher Modus';

  @override
  String get lbPauseSettings => 'OPTIONEN';

  @override
  String get lbPauseSettingsSub => 'Steuerung · Sound';

  @override
  String get lbQuit => 'ZUM MENÜ';

  @override
  String get lbQuitSub => 'Runde endet hier';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'BISHER · $score PKT · LÄNGE $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'RUMMS!';

  @override
  String lbCrashWall1(String len) {
    return 'Du hast bei Länge $len die Wand geküsst.';
  }

  @override
  String get lbCrashWall2 => 'Die Wand war zuerst da.';

  @override
  String get lbCrashWall3 => 'Wände: seit jeher ungeschlagen.';

  @override
  String get lbCrashWallScore => 'DIE WAND: 1 · DU: 0';

  @override
  String get lbCrashSelfTitle => 'AUA.';

  @override
  String get lbCrashSelf1 => 'Du hast dich selbst gebissen. Wieso?';

  @override
  String get lbCrashSelf2 => 'Dein Schwanz: offenbar lecker.';

  @override
  String get lbCrashSelf3 => 'Selbst-Snack erkannt.';

  @override
  String get lbCrashTimeTitle => 'ZEIT UM!';

  @override
  String get lbCrashTime1 => 'Die Zeit ist um. Die Äpfel sind entkommen.';

  @override
  String lbCrashTime2(String food) {
    return 'Drei Minuten, $food Äpfel. Respekt.';
  }

  @override
  String get lbCrashStepTitle => 'REINGETAPPT.';

  @override
  String get lbCrashStep1 =>
      'Du hast deinen eigenen Weg gekreuzt. Perfektes Spiel verzeiht nichts.';

  @override
  String get lbCrashQuitTitle => 'GETÜRMT.';

  @override
  String get lbCrashQuit1 => 'Runde von dir beendet. Wir haben nichts gesehen.';

  @override
  String get lbCrashGeneric => 'Game over.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'ZWEITE CHANCE?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Behalt Länge $len und alle $score Punkte.';
  }

  @override
  String get lbReviveWatch => 'WERBUNG ANSEHEN · GRATIS';

  @override
  String lbRevivePay(String cost) {
    return '$cost¢ ZAHLEN';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'du hast $coins';
  }

  @override
  String get lbReviveDecline => 'NÖ, ZEIG MIR MEINE PUNKTE';

  @override
  String get lbRevivePro => 'RETTEN · GRATIS MIT PRO';

  @override
  String get lbReviveProHint =>
      'Mit Pro ist die Rettung gratis. Nur so am Rande.';

  @override
  String get lbGoBest => 'REKORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'so knapp. (nicht wirklich.)';

  @override
  String get lbGoNewBest => 'NEUER REKORD!';

  @override
  String get lbGoNewBestLine => 'Rahm das ein.';

  @override
  String lbGoRun(String run) {
    return 'RUNDE $run';
  }

  @override
  String get lbGoChartTitle => 'DEINE RUNDE, ENTROLLT';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food× FUTTER · MAX. ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 SÄULE = 1 HÄPPCHEN · HÖHER = LECKERER';

  @override
  String get lbGoNoBites =>
      'Kein Futter in dieser Runde. Die Grafik beginnt beim ersten Happen.';

  @override
  String get lbAgain => 'NOCHMAL';

  @override
  String get lbGoContinue => 'WEITER';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ oder Werbung · Länge $len bleibt';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratis mit Pro · Länge $len bleibt';
  }

  @override
  String get lbGoRevive => 'RETTEN';

  @override
  String get lbGoReviveWatchAd => 'WERBUNG ANSEHEN';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'für $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'ZU SPÄT';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ VERDIENT';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready× Challenge fertig · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'noch nichts abzuholen · spiel weiter';

  @override
  String get lbClaim => 'ABHOLEN';

  @override
  String get lbGoDoubleCoins => '2× MÜNZEN · WERBUNG';

  @override
  String get lbGoWatchReplay => 'REPLAY ANSEHEN';

  @override
  String get lbHome => 'HOME';

  @override
  String get lbDailyTitle => 'TÄGLICH';

  @override
  String get lbDailySubtitle => 'Drei Snacks am Tag. Ärztlich verordnet.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done VON $total FERTIG';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Serie: $days Tage',
      one: 'Serie: 1 Tag',
    );
    return '$_temp0 · neu in $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'neu in $time';
  }

  @override
  String get lbClaimAll => 'ALLES ABHOLEN';

  @override
  String get lbClaimAllDouble => 'ALLES ABHOLEN ×2';

  @override
  String get lbClaimAllDoubleLine => 'einmal kurz Werbung, doppelte Beute';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'WOCHENQUESTS · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'die fette Beute gibt’s am Sonntag';

  @override
  String get lbWeeklyTitle => 'WOCHENQUESTS';

  @override
  String get lbWeeklySubtitle => 'Größere Snacks. Sieben Tage Zeit dafür.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return '$mode SPIELEN';
  }

  @override
  String get lbTrophiesTitle => 'TROPHÄEN';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked von $total. Die anderen $locked schauen streng.';
  }

  @override
  String get lbFilterAll => 'ALLE';

  @override
  String lbFilterUnlocked(String count) {
    return 'ERREICHT $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'GESPERRT $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% GESCHAFFT · $claimed ABGEHOLT · $waiting OFFEN';
  }

  @override
  String get lbClaimed => 'ABGEHOLT';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'SAISON';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'noch $days Tage',
      one: 'noch 1 Tag',
    );
    return '$season · $_temp0. Mach was draus.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · Saison vorbei. Bald kommt eine neue.';
  }

  @override
  String get lbTier => 'STUFE';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PRO-PFAD';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP BIS STUFE $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'ALS NÄCHSTES · STUFE $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch $n Stufen. Friss schneller.',
      one: 'Noch 1 Stufe. Friss schneller.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n STUFEN',
      one: '1 STUFE',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · WERBUNG ANSEHEN';
  }

  @override
  String get lbYouAreHere => 'DU BIST HIER';

  @override
  String get lbFree => 'GRATIS';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'RANGLISTE';

  @override
  String get lbRanksSubtitle => 'Es zählt deine beste Runde. Kein Druck.';

  @override
  String get lbTabGlobal => 'GLOBAL';

  @override
  String get lbTabWeekly => 'WOCHE';

  @override
  String get lbTabFriends => 'FREUNDE';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · DU · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'DU · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$gap hinter $leader. Friss mehr.';
  }

  @override
  String get lbRanksLeader => 'Du bist #1. Alle jagen dich.';

  @override
  String get lbRanksEasyOnly =>
      'Leichte Runden zählen hier nicht. Normal wartet.';

  @override
  String get lbRanksOffline =>
      'Die Rangliste braucht Internet. Deine Schlange nicht.';

  @override
  String get lbRanksEmpty => 'Noch niemand hier. Mach den Anfang.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Runden',
      one: '1 Runde',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Deine Schlange in Zahlen.';

  @override
  String get lbFunFact => 'FUN FACT';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies Apfelkuchen',
      one: '1 Apfelkuchen',
    );
    return '$apples Äpfel gefressen. Das sind etwa $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0 geschlängelt. Trink was.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups Power-ups',
      one: '1 Power-up',
    );
    return '$_temp0 geschnappt. Gierig, gefällt uns.';
  }

  @override
  String get lbSynced => 'FORTSCHRITT GESICHERT';

  @override
  String get lbSyncedLine => 'Offline? Spiel ruhig. Wir gleichen später ab.';

  @override
  String get lbSyncPending => 'ABGLEICH STEHT AUS';

  @override
  String get lbGuest => 'DU SPIELST ALS GAST';

  @override
  String get lbGuestLine =>
      'Verknüpf ein Konto und behalt diese Schlange für immer.';

  @override
  String lbSignedInWith(String provider) {
    return 'ANGEMELDET · $provider';
  }

  @override
  String get lbStatBest => 'REKORD';

  @override
  String get lbStatGames => 'RUNDEN';

  @override
  String get lbStatPlayTime => 'SPIELZEIT';

  @override
  String get lbStatAverage => 'SCHNITT';

  @override
  String get lbStatFood => 'GEFRESSEN';

  @override
  String get lbStatPowerups => 'POWER-UPS';

  @override
  String get lbStats => 'STATISTIK';

  @override
  String get lbReplays => 'REPLAYS';

  @override
  String get lbFriends => 'FREUNDE';

  @override
  String get lbTrophies => 'TROPHÄEN';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'SHOP';

  @override
  String get lbStoreSubPro => 'Keine Werbung. Alle Looks. Deine Wahl.';

  @override
  String get lbStoreSubCoins => 'Münzen für Ungeduldige.';

  @override
  String get lbStoreSubThemes => 'Neues Spielfeld, alte Unarten.';

  @override
  String get lbStoreSubSkins => 'Gleiche Schlange. Viel mehr Style.';

  @override
  String get lbStoreSubTrails => 'Hinterlass Spuren.';

  @override
  String get lbStoreSubPowerups => 'Kleine Cheats. Völlig legal.';

  @override
  String get lbSnakeCoins => 'SNAKE-MÜNZEN';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRATIS';
  }

  @override
  String get lbFreeCoinsLine => 'für kurze Werbung';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Keine Werbung. Gar keine. Nie.';

  @override
  String get lbProPerkRevive => 'Eine Gratis-Rettung in jeder Runde';

  @override
  String lbProPerkThemes(String count) {
    return 'Spiel in allen $count gemalten Welten';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Trag jeden der $skins Skins und jede der $trails Spuren';
  }

  @override
  String get lbProPerkCoins =>
      'Erreich deine Münzziele im Shop doppelt so schnell';

  @override
  String get lbMonthly => '1 MONAT';

  @override
  String get lbYearly => '1 JAHR';

  @override
  String get lbPerMonth => 'pro Monat';

  @override
  String get lbGoPro => 'PRO HOLEN';

  @override
  String get lbProActive => 'PRO IST AN';

  @override
  String get lbProActiveLine => 'Danke, dass du die Schlange fütterst.';

  @override
  String get lbStoreFooter =>
      'Die Preise kommen aus deinem App-Store. Jederzeit kündbar.';

  @override
  String get lbRestorePurchases => 'KÄUFE WIEDERHERSTELLEN';

  @override
  String get lbRestoreAccountHint =>
      'Mehr als ein Konto? Käufe bleiben bei dem Konto, mit dem du sie gemacht hast. Melde dich damit an, um sie wiederherzustellen.';

  @override
  String get settingsRestoreSubtitle =>
      'Melde dich mit dem Konto an, das gekauft hat';

  @override
  String get purchaseOtherAccountTitle => 'Mit anderem Konto gekauft';

  @override
  String get purchaseOtherAccountBody =>
      'Bei diesem Kauf warst du mit einem anderen Snake Classic-Konto angemeldet, und er bleibt bei diesem Konto. Hast du mehrere Konten, melde dich mit dem an, mit dem du gekauft hast.';

  @override
  String lbBuyPrice(String price) {
    return 'KAUFEN · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'KAUFEN · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'oder gratis mit Pro';

  @override
  String get lbEquipped => 'ANGELEGT';

  @override
  String get lbEquip => 'ANLEGEN';

  @override
  String get lbSkinTagGolden => 'Reich. Berühmt. Leicht eingebildet.';

  @override
  String get lbSkinTagFire => 'Nicht anfassen.';

  @override
  String get lbSkinTagIce => 'Eiskalt unter Druck.';

  @override
  String get lbSkinTagElectric => 'Schockierend schnell.';

  @override
  String get lbSkinTagRainbow => 'Alle Farben. Auf einmal.';

  @override
  String get lbSkinTagNeon => 'Sichtbar aus dem All.';

  @override
  String get lbSkinTagShadow => 'Eben war sie noch da.';

  @override
  String get lbSkinTagGalaxy => 'Steckt voller Welten.';

  @override
  String get lbSkinTagCrystal => 'Vorsicht, zerbrechlich.';

  @override
  String get lbSkinTagCosmic => 'Ganz großes Universum.';

  @override
  String get lbSkinTagDragon => 'Offiziell kein Drache.';

  @override
  String get lbSettingsTitle => 'OPTIONEN';

  @override
  String get lbSettingsSubtitle => 'Dreh dran, bis es sich gut anfühlt.';

  @override
  String get lbControls => 'STEUERUNG';

  @override
  String get lbCtrlSwipe => 'WISCHEN';

  @override
  String get lbCtrlSwipeSub => 'überall';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 Pfeile';

  @override
  String get lbCtrlTurn => 'LENKEN';

  @override
  String get lbCtrlTurnSub => 'links · rechts';

  @override
  String get lbCtrlStick => 'STICK';

  @override
  String get lbCtrlStickSub => 'schwebend';

  @override
  String get lbCtrlTagSwipe => 'Klassisch';

  @override
  String get lbCtrlTagDpad => 'Präzise';

  @override
  String get lbCtrlTagTurn => 'Entspannt';

  @override
  String get lbCtrlTagStick => 'Entwickler-Favorit';

  @override
  String get gameJoystickHintDetail =>
      'Schieb nach oben, unten, links oder rechts';

  @override
  String get lbGameplay => 'SPIEL';

  @override
  String get lbMode => 'MODUS';

  @override
  String get lbBoard => 'SPIELFELD';

  @override
  String get lbDifficulty => 'HÄRTEGRAD';

  @override
  String get lbCrashReplay => 'CRASH-REPLAY';

  @override
  String get lbCrashReplaySub => 'wie lange wir’s dir unter die Nase reiben';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'HOHE BILDWIEDERHOLRATE';

  @override
  String get settingsHighRefreshUnavailable =>
      'auf diesem Display nicht verfügbar';

  @override
  String get lbTheme => 'THEME';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free GRATIS · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'SOUND & GEFÜHL';

  @override
  String get lbSoundFx => 'SOUNDEFFEKTE';

  @override
  String get lbSoundFxSub => 'knackig, wie es sein soll';

  @override
  String get lbMusic => 'MUSIK';

  @override
  String get lbHaptics => 'VIBRATION';

  @override
  String get lbHapticsSub => 'ein kleines Brummen pro Happen';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'butterweich (wenn dein Handy mitmacht)';

  @override
  String get lbReplayTutorial => 'TUTORIAL ZEIGEN';

  @override
  String get lbPrivacy => 'DATENSCHUTZ';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle => 'Echte Leute. Echte Schlangen. Echter Zoff.';

  @override
  String get lbWins => 'SIEGE';

  @override
  String get lbLosses => 'VERLOREN';

  @override
  String get lbDraws => 'REMIS';

  @override
  String get lbRating => 'WERTUNG';

  @override
  String get lbQuickMatch => 'SCHNELLES MATCH';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klassik. Wir finden in Sekunden einen Gegner.';

  @override
  String get lbFindMatch => 'GEGNER SUCHEN';

  @override
  String lbSearching(String secs) {
    return 'WITTERE GEGNER… ${secs}s';
  }

  @override
  String get lbCancel => 'ABBRUCH';

  @override
  String get lbGotCode => 'CODE ERHALTEN?';

  @override
  String get lbGotCodeLine =>
      'Sechs Buchstaben. Groß oder klein ist egal. Freundschaft nicht.';

  @override
  String get lbCreateRoom => 'RAUM ERSTELLEN';

  @override
  String get lbCreateRoomLine => 'Lad Freunde ein. Oder Lieblingsfeinde.';

  @override
  String get lbHouseSnake =>
      'Traut sich online niemand? Nach 15 s kommt die Hausschlange dazu. Sie pöbelt auch nicht.';

  @override
  String get lbTournamentsLive => 'TURNIERE · LIVE';

  @override
  String get lbTournamentsLine => 'Bronze gratis · Tickets für Silber & Gold';

  @override
  String get lbRoomTitle => 'RAUM';

  @override
  String get lbRoomSubtitle => 'Teil den Code. Warte nervös.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'SPIELER $count/$max';
  }

  @override
  String get lbYou => 'DU';

  @override
  String get lbRival => 'GEGNER';

  @override
  String get lbWaitingYou => 'WARTET · tippe auf BEREIT';

  @override
  String get lbWaiting => 'WARTET';

  @override
  String get lbReadyThem => 'BEREIT · dehnt sich bedrohlich';

  @override
  String get lbReadyYou => 'BEREIT · Nerven aus Stahl';

  @override
  String get lbReadyCheck => 'BEREIT-CHECK';

  @override
  String get lbReady => 'BEREIT';

  @override
  String get lbLeaveRoom => 'RAUM VERLASSEN';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'LIVE';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival führt mit $gap Punkten. Frechheit.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Du führst mit $gap. Bleib auf dem Teppich.';
  }

  @override
  String get lbMatchTied => 'Gleichstand. Friss was.';

  @override
  String get lbVictory => 'SIEG';

  @override
  String lbVictoryLine(String rival) {
    return 'Du hast $rival ausgeschlängelt.';
  }

  @override
  String get lbDefeat => 'VERLOREN';

  @override
  String lbDefeatLine(String rival) {
    return '$rival holt sich das.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Beide Schlangen gecrasht. Dein Gegner hatte mehr Punkte.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival wird jetzt unausstehlich.';
  }

  @override
  String get lbDraw => 'REMIS';

  @override
  String get lbDrawLine => 'Perfekt ausgeglichen. Revanche?';

  @override
  String get lbVersusFooterVictory =>
      'Jeder Sieg ist nur eine Titelverteidigung im Wartestand.';

  @override
  String get lbVersusFooterDraw =>
      'Jedes Remis ist nur ein Entscheidungsmatch im Wartestand.';

  @override
  String get lbVersusFooterDefeat =>
      'Jede Niederlage ist nur eine Revanche im Wartestand.';

  @override
  String get lbFinal => 'ENDE';

  @override
  String get lbMatchOver => 'Match vorbei.';

  @override
  String get lbLength => 'LÄNGE';

  @override
  String get lbSurvived => 'ÜBERLEBT';

  @override
  String get lbRematch => 'REVANCHE';

  @override
  String get lbBackToLobby => 'ZUR LOBBY';

  @override
  String get lbAdBreak => 'WERBEPAUSE';

  @override
  String lbAdBreakLine(String coins) {
    return 'Gleich läuft Werbung. Ganz ansehen für $coins Münzen?';
  }

  @override
  String get lbAdBreakLine2 => 'Oder nimm eine kurze, ohne Münzen.';

  @override
  String lbAdStartsIn(String secs) {
    return 'START IN $secs · ODER KURZE WERBUNG';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ AM ENDE';
  }

  @override
  String get lbWatchNow => 'JETZT ANSEHEN';

  @override
  String get lbShortAd => 'KURZE WERBUNG';

  @override
  String get lbAdBackHint => 'Auch die Zurück-Geste wählt die kurze Werbung.';

  @override
  String get lbAdStarting => 'WERBUNG STARTET…';

  @override
  String get lbNoAdNow => 'Gerade keine Werbung. Versuch es gleich noch mal.';

  @override
  String get lbServerDown =>
      'Unsere Server sind gegen die Wand. Dein Fortschritt ist auf diesem Handy sicher.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · echte Gegner';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Belohnungen abholen',
      one: '1 Belohnung abholen',
    );
    return 'Stufe $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'XP in jeder Runde';

  @override
  String get lbMenuHowToPlay => 'SO GEHT’S';

  @override
  String get lbMenuTournaments => 'TURNIERE';

  @override
  String get lbMenuAbout => 'ÜBER';

  @override
  String get lbMenuHowToPlaySub => 'Wischen, Modi, Power-ups';

  @override
  String get lbMenuAboutSub => 'Version, Credits, Rechtliches';

  @override
  String get lbMenuFriendsSub => 'Finde Gegner, sieh, wer da ist';

  @override
  String get lbMenuTrophiesSub => 'Ziele zum Freischalten';

  @override
  String get lbLoadFailedTitle => 'Laden fehlgeschlagen';

  @override
  String get lbLoadFailedLine =>
      'Prüf deine Verbindung und versuch es erneut. Dein Fortschritt ist auf diesem Handy sicher.';

  @override
  String get lbSetupLoadoutNone => 'ANTIPPEN ZUM AUSRÜSTEN';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name BEREIT';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'BEREIT · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Als Gast kannst du spielen und lokal speichern, aber nichts kaufen. Melde dich mit Apple, Google oder E-Mail an, wenn du etwas kaufen oder abonnieren willst.';

  @override
  String get lbGuestNoteNoApple =>
      'Als Gast kannst du spielen und lokal speichern, aber nichts kaufen. Melde dich mit Google oder E-Mail an, wenn du etwas kaufen oder abonnieren willst.';

  @override
  String get lbAuthLegalTitle => 'DATENSCHUTZ + BEDINGUNGEN';

  @override
  String get lbConsentTitle => 'NEUE BEDINGUNGEN';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'SPIEL SICHERN';

  @override
  String get lbUsernameTitle => 'NUTZERNAME';

  @override
  String get lbShowPassword => 'Passwort anzeigen';

  @override
  String get lbHidePassword => 'Passwort verbergen';

  @override
  String get lbSignedIn => 'ANGEMELDET';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Jede Runde zählt. Auch die schlechten.';

  @override
  String get lbTrendUp => 'STEIGT';

  @override
  String get lbTrendDown => 'FÄLLT';

  @override
  String get lbTrendFlat => 'STABIL';

  @override
  String get lbReplaysSubtitle => 'Bleiben auf diesem Gerät. Nie hochgeladen.';

  @override
  String get lbReplayTitle => 'REPLAY';

  @override
  String get lbReplayEnded => 'BEENDET';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUSE';

  @override
  String get lbReplayPrevFrame => 'VORIGER FRAME';

  @override
  String get lbReplayNextFrame => 'NÄCHSTER FRAME';

  @override
  String get lbFriendsSubtitle =>
      'Schlangen, die du kennst. Gegner, die du schlägst.';

  @override
  String lbDurDayHour(String d, String h) {
    return '$d T $h h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days TAGE IN FOLGE',
      one: '1 TAG IN FOLGE',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PKT';
  }

  @override
  String get lbRefresh => 'NEU LADEN';

  @override
  String get lbRouteErrorTitle => 'SPUR VERLOREN';

  @override
  String get lbRouteErrorBody =>
      'Diesen Bildschirm gibt es in dieser Version nicht.';

  @override
  String get lbRouteErrorHome => 'ZUR STARTSEITE';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTEN & TASTEN';

  @override
  String get lbCtrlReferenceSub => 'was jede Geste und Taste macht';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, gesperrt';
  }

  @override
  String get lbLanguageRow => 'APP-SPRACHE';

  @override
  String get lbPerYearBestValue => 'pro Jahr · größte Ersparnis';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'pro Jahr\n$perMonth/Monat';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PRO-ANGEBOT: $percent% RABATT';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Endet am $date. Dein Abo verlängert sich zum Angebotspreis.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro: $percent% Rabatt';
  }

  @override
  String storeSavePercent(int percent) {
    return '$percent% SPAREN';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days Tage gratis, danach $price$period. Kündige vor Ende des Testzeitraums und es wird nichts abgebucht.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, verlängert sich automatisch. Jederzeit kündbar.';
  }

  @override
  String get lbProAlsoIncluded => 'AUCH ENTHALTEN';

  @override
  String get lbFreeTrack => 'GRATIS-PFAD';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Mach was draus.';
  }

  @override
  String get lbEndsIn => 'ENDET IN';

  @override
  String get lbStartsIn => 'START IN';

  @override
  String get dfTitle => 'Wie fühlt sich das Spiel an?';

  @override
  String get dfBody => 'Bewerte es von 1 bis 5. Kommentar freiwillig.';

  @override
  String get dfLow => 'Nicht so gut';

  @override
  String get dfHigh => 'Liebe es';

  @override
  String dfRatingOption(int rating) {
    return '$rating von 5';
  }

  @override
  String get dfFixFirst => 'Was sollen wir zuerst verbessern? (optional)';

  @override
  String get dfTooHard => 'Zu schwer';

  @override
  String get dfCommentLabel => 'Kommentar (freiwillig)';

  @override
  String get dfSend => 'Senden';

  @override
  String get dfNotNow => 'Später';

  @override
  String get dfThanks => 'Danke — das hilft uns sehr.';

  @override
  String get lbHomeFreePowerUp => 'POWER-UP';

  @override
  String get lbHomeFreePowerUpSub => 'gratis · kurze Werbung';

  @override
  String get lbHomePowerUps => 'POWER-UPS';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count da · rüste eins aus';
  }

  @override
  String get controlsHintSwipe => 'Wischen zum Abbiegen';

  @override
  String get controlsHintButtons => 'Tippe zum Abbiegen auf die Pfeile';

  @override
  String get controlsHintTurn => 'Tippe zum Abbiegen auf links oder rechts';

  @override
  String get goNextUp => 'ALS NÄCHSTES';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Saison · Stufe $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Morgen · Tag $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Dein Tagesbonus wartet auf der Startseite · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Morgen erinnern';

  @override
  String goRemindBody(Object score) {
    return 'Ein Stups, um $score zu knacken. Mehr nicht.';
  }

  @override
  String get goRemindSet => 'Erinnerung für morgen steht';

  @override
  String get settingsSectionMoreGames => 'MEHR SPIELE VON UNS';

  @override
  String get moreGamesTitle => 'MEHR SPIELE';

  @override
  String get moreGamesSubtitle =>
      'Weitere Spiele der Macher von Snake Classic.';

  @override
  String get moreGamesMenuSub => 'Puzzles, Runner, Shooter';

  @override
  String get moreGamesSpaceShooter =>
      'Retro-Weltraum-Shooter in Pixeln, wie auf deinem alten Handy';

  @override
  String get moreGamesSpaceShooterMore =>
      'Grünes Display, dicke Pixel und ein Boss am Ende jedes Levels. Steuere mit Tastenfeld, Joystick oder einfach mit dem Finger.';

  @override
  String get moreGamesOurPick => 'UNSER TIPP';

  @override
  String get moreGamesGet => 'GRATIS HOLEN';

  @override
  String get moreGamesOffline => 'Offline spielbar';

  @override
  String moreGamesLevels(int count) {
    return '$count Level';
  }

  @override
  String moreGamesModes(int count) {
    return '$count Modi';
  }

  @override
  String get moreGamesDaily => 'Täglich neue Aufgabe';

  @override
  String get moreGamesNoTimers => 'Ohne Zeitlimit';

  @override
  String get moreGamesSolvable => 'Immer lösbar';

  @override
  String get moreGamesWorldRanks => 'Weltrangliste';

  @override
  String get moreGamesSunstone =>
      'Tempel-Runner: wische, spring und entkomm den Jaguaren';

  @override
  String get moreGamesPourfect =>
      'Entspanntes Kugel-Sortierpuzzle, auch offline';

  @override
  String get moreGamesScrewOut =>
      'Ruhiges Puzzle: Schrauben raus, alle Platten befreien';

  @override
  String get moreGamesGridwell =>
      'Nonogramm-Logikrätsel: Leg das Pixelbild frei';

  @override
  String get moreGamesJadewell =>
      'Mahjong-Solitär: Finde Paare, räum das Brett leer';

  @override
  String get moreGamesFeatherwell =>
      'Gemütliches Vogel-Sortierpuzzle: Jeder Schwarm singt mit';

  @override
  String get updatePlayOfferBody =>
      'Eine neue Version von Snake Classic ist da. Das Update dauert etwa eine Minute, danach startet das Spiel von selbst neu.';

  @override
  String get updateActionUpdateNow => 'Jetzt updaten';

  @override
  String get ctrlButtonSize => 'Tastengröße';

  @override
  String get ctrlSizeSmall => 'Klein';

  @override
  String get ctrlSizeNormal => 'Normal';

  @override
  String get ctrlSizeLarge => 'Groß';

  @override
  String get ctrlSizeExtraLarge => 'Riesig';

  @override
  String get ctrlSwipeSensitivity => 'Wisch-Empfindlichkeit';

  @override
  String get ctrlSensitivityLow => 'Gering';

  @override
  String get ctrlSensitivityNormal => 'Normal';

  @override
  String get ctrlSensitivityHigh => 'Hoch';

  @override
  String get ctrlIntroTitle => 'Wähl deine Steuerung';

  @override
  String get ctrlIntroBody =>
      'Wischen, D-Pad, Lenktasten oder Stick: Lenk so, wie es sich für dich am besten anfühlt. Du kannst jederzeit wechseln.';

  @override
  String get ctrlIntroTune =>
      'Mach die Tasten größer, verschieb das D-Pad oder stell die Wischlänge ein: unter Optionen → Steuerung oder im Pausenmenü.';

  @override
  String get ctrlIntroPlay => 'Los';

  @override
  String get abTitle => 'Über';

  @override
  String get abSubtitle => 'Das Spiel und wer dahintersteckt.';

  @override
  String get abTheGame => 'Spiel';

  @override
  String get abGameStory =>
      'Snake Classic ist das Snake, mit dem du groß geworden bist, neu gebaut für heute. Einmal tippen und du spielst: 8 Modi, 11 gemalte Welten, jeden Tag eine neue Challenge und Versus live im 1v1. Kein Ballast, keine Eile. Nur du, die Schlange und der nächste Apfel.';

  @override
  String get abInside => 'Das steckt drin';

  @override
  String get abYourStory => 'Deine Geschichte bisher';

  @override
  String get abNoGamesYet =>
      'Deine Geschichte beginnt mit deiner ersten Runde. Los, der Apfel wartet.';

  @override
  String get abStatGames => 'Runden';

  @override
  String get abStatBest => 'Rekord';

  @override
  String get abStatFood => 'Äpfel gefressen';

  @override
  String get abStatTime => 'Spielzeit';

  @override
  String abPlayingSince(String date) {
    return 'Dabei seit $date';
  }

  @override
  String get abMadeBy => 'Von';

  @override
  String get abDevRole => 'Indie-Entwicklung';

  @override
  String get abDevNote =>
      'Hi, ich bin Pranta. Ich mache Snake Classic ganz allein, und jedes Update beginnt mit dem, was ihr mir schreibt. Wenn etwas hakt oder du eine Idee hast, freue ich mich über deine Nachricht.';

  @override
  String get abWebsite => 'Website';

  @override
  String get abFeedback => 'Feedback senden';

  @override
  String get abFeedbackSub => 'Ideen, Fehler, einfach alles';

  @override
  String get abThanks => 'Danke';

  @override
  String get abThanksBody =>
      'An alle, die spielen, bewerten und schreiben: danke. Wegen euch wächst die Schlange immer weiter.';

  @override
  String get crChipHowToPlay => 'So geht’s';

  @override
  String get tuTitle => 'Neues Theme frei';

  @override
  String tuBody(String theme) {
    return '$theme gehört dir für die nächsten 24 Stunden. Probier es jetzt aus oder wähl es später in den Optionen oder im Shop.';
  }

  @override
  String get tuTry => 'Ausprobieren';

  @override
  String get tuLater => 'Später';

  @override
  String get storeProOneTime =>
      'Lieber einmal zahlen? „Werbung entfernen“ ist ein Einmalkauf.';

  @override
  String get storeProDownloads => 'Über 50.000 Downloads. Danke!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ bei Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '$count KÜRZER';
  }

  @override
  String get hintBonus => 'Goldfutter: 25 Punkte';

  @override
  String get hintSpecial => 'Stern: 50 Punkte';

  @override
  String get hintGolden => 'Goldapfel: 100 Punkte!';

  @override
  String get hintBerry => 'Diätbeere: Du bist 3 kürzer';

  @override
  String get hintSpeed => 'Tempo: schneller und doppelte Punkte';

  @override
  String get hintShield => 'Unbesiegbar: durch Wände und dich selbst';

  @override
  String get hintScore => 'Doppelte Punkte pro Happen';

  @override
  String get hintSlow => 'Zeitlupe: mehr Zeit zum Lenken';

  @override
  String get hintMagnet => 'Magnet: Futter kommt zu dir';

  @override
  String get hintRewind => 'Rücklauf: macht den nächsten Crash weg';

  @override
  String lbLevelGift(String level) {
    return 'LV $level · BONUS-POWER-UP';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'TEMPO · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Tipp: Tippe auf die Seite des Spielfelds, zu der du abbiegen willst.';

  @override
  String get goTipWall => 'Tipp: Bieg ein paar Felder vor der Wand ab.';

  @override
  String get goTipTail => 'Tipp: Lass etwas Platz zwischen Kopf und Schwanz.';

  @override
  String goTryMode(String mode) {
    return '$mode TESTEN';
  }

  @override
  String get pfTitle => 'Sag uns, was nicht passt';

  @override
  String get pfRowSubtitle => 'Geht direkt an die Entwicklung';

  @override
  String get pfControls => 'Steuerung';

  @override
  String get pfAds => 'Werbung';

  @override
  String get pfPerformance => 'Ruckler oder Fehler';

  @override
  String get pfOther => 'Etwas anderes';

  @override
  String get pfMessage => 'Was ist passiert?';

  @override
  String get pfMessageOptional => 'Was ist passiert? (freiwillig)';

  @override
  String get pfSentWith =>
      'Wird mit Spielversion, Handymodell und Steuerungsoptionen gesendet.';

  @override
  String get pfFailed => 'Nicht gespeichert. Bitte versuch es erneut.';

  @override
  String get ccQuestion => 'Wie ist die Steuerung für dich?';

  @override
  String get ccGood => 'Gut';

  @override
  String get ccNotGreat => 'Nicht so toll';

  @override
  String get ccPickTitle => 'Finde, was besser passt';

  @override
  String get ccPickBody =>
      'Tippe auf eine Steuerung. Sie wird sofort gespeichert.';

  @override
  String get ccPickDone => 'Fertig';

  @override
  String get raceTitle => 'Schlag deine Bestleistung';

  @override
  String get raceLine =>
      'Jag die durchsichtige Schlange deiner besten Runde. Gleiches Futter, keine Power-ups.';

  @override
  String get raceSetPace => 'GIB TEMPO VOR';

  @override
  String raceAhead(String gap) {
    return '$gap VORSPRUNG';
  }

  @override
  String raceBehind(String gap) {
    return '$gap RÜCKSTAND';
  }

  @override
  String get raceEven => 'KOPF AN KOPF';

  @override
  String get raceAgain => 'Neues Rennen';

  @override
  String get raceCourse => 'Strecke';

  @override
  String get raceRival => 'Gegen wen?';

  @override
  String get raceRivalBest => 'Dein Rekord';

  @override
  String get raceRivalLast => 'Letztes Rennen';

  @override
  String get raceNoRun => 'noch kein Rennen';

  @override
  String get raceNewFood => 'Neue Futterfolge für diese Strecke';

  @override
  String get raceNewFoodConfirm =>
      'Das löscht hier deinen Rekord. Tippe zum Bestätigen noch mal.';

  @override
  String get raceStart => 'Rennen';

  @override
  String get raceTookLead => 'DU LIEGST VORN';

  @override
  String get raceRivalDone => 'HIER ENDETE DEINE ALTE RUNDE';

  @override
  String get raceNewBest => 'NEUER REKORD! WEITER SO';

  @override
  String raceWonBy(String n) {
    return 'GEWONNEN MIT +$n';
  }

  @override
  String raceLostBy(String n) {
    return 'VERLOREN MIT −$n';
  }

  @override
  String get raceTied => 'REMIS';

  @override
  String raceStreak(String n) {
    return 'SIEGESSERIE: $n';
  }

  @override
  String get raceYou => 'Du';

  @override
  String get shareAppTitle => 'Snake Classic teilen';

  @override
  String get shareAppSub => 'Schick das Spiel an Freunde';

  @override
  String get shareAppText => 'Ich spiele Snake Classic. Schlag meinen Rekord!';

  @override
  String get shareScoreLabel => 'Mein Ergebnis teilen';

  @override
  String shareScoreText(String score) {
    return 'Ich habe $score Punkte in Snake Classic. Schaffst du mehr?';
  }

  @override
  String get shareRoomLabel => 'Raumcode teilen';

  @override
  String shareRoomText(String code) {
    return 'Spiel gegen mich in Snake Classic! Mein Raumcode: $code';
  }

  @override
  String get updCheckTitle => 'Nach Updates suchen';

  @override
  String updCheckVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updCheckChecking => 'Wird geprüft …';

  @override
  String get updCheckUpToDate => 'Du hast die neueste Version';

  @override
  String get updCheckFailed =>
      'Prüfung fehlgeschlagen. Versuch es später noch mal.';

  @override
  String get notifBlockedTitle => 'Mitteilungen sind aus';

  @override
  String get notifBlockedSub =>
      'Dein Handy blockiert sie. Tippe, um sie einzuschalten.';

  @override
  String get updateFailedTitle => 'Das Update wurde nicht fertig';

  @override
  String get updateFailedBody =>
      'Dein Fortschritt ist sicher und du kannst weiterspielen. Versuch es erneut oder aktualisiere über Google Play.';

  @override
  String get updateOpenPlay => 'Google Play öffnen';

  @override
  String get continueRunTitle => 'Spiel fortsetzen?';

  @override
  String continueRunBody(String score, String level) {
    return '$score Punkte, Level $level. Deine Schlange ist noch genau da, wo du aufgehört hast.';
  }

  @override
  String get continueRunNew => 'NEUES SPIEL';

  @override
  String get mazesTitle => 'Labyrinthe';

  @override
  String get mazesHow =>
      '20 Labyrinthe, je 3 Leben. Behalte alle 3 für 3 Sterne.';

  @override
  String mazeName(String n) {
    return 'LABYRINTH $n';
  }

  @override
  String mazeGoal(String n) {
    return 'FRISS $n, UM ES ZU SCHAFFEN';
  }

  @override
  String get mazeCleared => 'LABYRINTH GESCHAFFT';

  @override
  String get mazeNext => 'WEITER';

  @override
  String get mazeAll => 'ALLE LABYRINTHE';

  @override
  String mazeStars(String n) {
    return '$n von 3 Sternen';
  }

  @override
  String get mazeLocked => 'Schaffe zuerst das vorige Labyrinth';

  @override
  String get stepTitle => 'Schritt-Modus';

  @override
  String get stepHow =>
      'Die Schlange bewegt sich nur, wenn du es tust. Erreiche den Apfel, bevor dir die Züge ausgehen.';

  @override
  String get stepStart => 'EIN WISCH ODER TIPP = EIN ZUG';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ZÜGE',
      one: '$n ZUG',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'KEINE ZÜGE';

  @override
  String get stepOutLine => 'Keine Züge mehr. Der Apfel hat gewartet.';

  @override
  String get stepBoxedTitle => 'FESTGEFAHREN';

  @override
  String get stepBoxedLine => 'Schlange auf allen Seiten. Alles deine.';

  @override
  String get goalsTitle => 'ERSTE ZIELE';

  @override
  String goalEat(int n) {
    return 'Iss $n Äpfel';
  }

  @override
  String goalScore(int n) {
    return 'Hol $n Punkte in einem Spiel';
  }

  @override
  String get goalPowerUp => 'Schnapp dir ein Power-up';

  @override
  String goalPlay(int n) {
    return 'Spiele $n Runden';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Noch $n',
      one: 'Das letzte',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ziel geschafft! Noch $n',
      one: 'Ziel geschafft! Nur noch eins',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward =>
      'Schaffe alle 6 ersten Ziele für die Spross-Schlange';

  @override
  String get goalsAllDone => 'Alle ersten Ziele geschafft';

  @override
  String get goalsEarned => 'Die Spross-Schlange gehört dir';

  @override
  String get skinSprout => 'Spross-Schlange';

  @override
  String get skinSproutDesc =>
      'Eine junge grüne Schlange mit zwei Blättern auf dem Kopf';

  @override
  String get streakForgiven => 'Ein verpasster Tag ist verziehen';

  @override
  String goBestThenMode(String mode) {
    return 'Neuer Rekord! Jetzt $mode testen';
  }

  @override
  String get practiceTitle => 'NOCH MAL VERSUCHEN';

  @override
  String get practiceHow => 'Übung. Hier zählt nichts.';

  @override
  String get practiceMadeIt => 'GESCHAFFT';

  @override
  String get practiceAgain => 'NOCH MAL';

  @override
  String get practiceBack => 'ZURÜCK';

  @override
  String get dailyBoardTitle => 'Tagesbrett';

  @override
  String get dailyBoardHow =>
      'Gleiches Brett und gleiches Futter für alle. Dein bester Lauf zählt.';

  @override
  String get dailyBoardToday => 'Heute';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Spieler',
      one: '1 Spieler',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'HEUTE AM BESTEN: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return 'Platz $rank von $total';
  }

  @override
  String get dailyBoardSee => 'Rangliste ansehen';

  @override
  String get dailyBoardNotPlayed => 'Hier hast du keinen Lauf';

  @override
  String get dailyBoardWaiting => 'Dein bester Lauf wurde noch nicht gesendet';

  @override
  String get dailyBoardEmpty => 'Dieses Brett hat niemand gespielt';
}
