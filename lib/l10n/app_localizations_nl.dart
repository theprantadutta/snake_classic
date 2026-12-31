// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get settingsSectionLanguage => 'TAAL';

  @override
  String get languageSystemDefault => 'Systeemtaal';

  @override
  String get languageSystemDefaultSubtitle => 'Volg de taal van je apparaat';

  @override
  String get commonCancel => 'Annuleer';

  @override
  String get mpOpponent => 'Rivaal';

  @override
  String get mpTimeUpDraw => 'Tijd is om — gelijkspel!';

  @override
  String get mpTimeUpYouWon => 'Tijd is om — jij had de hoogste score.';

  @override
  String get mpTimeUpYouLost =>
      'Tijd is om — je tegenstander had de hoogste score.';

  @override
  String get mpMutualCrashDraw => 'Beide slangen gecrasht — gelijkspel!';

  @override
  String get mpMutualCrashYouWon =>
      'Beide slangen gecrasht — jouw score gaf de doorslag.';

  @override
  String get mpMutualCrashYouLost =>
      'Beide slangen gecrasht — de score van je tegenstander gaf de doorslag.';

  @override
  String get mpMatchCancelled => 'De match is geannuleerd.';

  @override
  String get mpLastSnakeStanding =>
      'Je tegenstander is gecrasht. Jij bent de laatste slang!';

  @override
  String get mpDeathWall => 'Je botste tegen de muur.';

  @override
  String get mpDeathSelf => 'Je botste tegen jezelf.';

  @override
  String get mpDeathOpponent => 'Je botste tegen je tegenstander.';

  @override
  String get mpDeathHeadOn => 'Frontale botsing!';

  @override
  String get mpDeathForfeit => 'Te lang geen verbinding — match verloren.';

  @override
  String get mpBetterLuck => 'Volgende keer beter!';

  @override
  String get mpRewardProcessing => 'Beloning verwerken…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count munten',
      one: '+$count munt',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Match verlaten?';

  @override
  String get mpLeaveGameBody =>
      'De match loopt door op de server — als je weggaat, verlies je.';

  @override
  String get mpLeave => 'Verlaat';

  @override
  String get mpReconnecting => 'OPNIEUW VERBINDEN…';

  @override
  String get mpReconnectingBody => 'De match loopt nog door op de server.';

  @override
  String get mpGetReady => 'MAAK JE KLAAR';

  @override
  String get mpDroppingIntoArena => 'Je gaat de arena in…';

  @override
  String get mpWaitingPlayer => 'Wachten…';

  @override
  String get mpOut => 'AF';

  @override
  String get mpLength => 'LENGTE';

  @override
  String get mpReconnectingInline => 'verbindt opnieuw…';

  @override
  String get puSpeedBoost => 'Snelheidsboost';

  @override
  String get puInvincibility => 'Onkwetsbaarheid';

  @override
  String get puScoreMultiplier => 'Scorevermenigvuldiger';

  @override
  String get puSlowMotion => 'Slow motion';

  @override
  String get homeNoAdReady =>
      'Er is nog geen reclame klaar — probeer het zo nog eens.';

  @override
  String get homeFreeSpeedBoostTitle => 'Gratis snelheidsboost';

  @override
  String get homeFreeSpeedBoostBody =>
      'Bekijk een korte reclame en krijg een gratis snelheidsboost in je uitrusting. Hij start 5 seconden na het begin van je volgende potje.';

  @override
  String get homeNotNow => 'Niet nu';

  @override
  String get homeWatchAd => 'Bekijk reclame';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Gratis snelheidsboost zit in je uitrusting!';

  @override
  String get homeAdNotFinished =>
      'Reclame niet afgekeken — kijk hem helemaal uit voor je beloning.';

  @override
  String get homeStartPlaying => 'BEGIN MET SPELEN';

  @override
  String get settingsSectionVisual => 'WEERGAVE';

  @override
  String get settingsSectionNotifications => 'MELDINGEN';

  @override
  String get settingsSectionUserProfile => 'PROFIEL';

  @override
  String get settingsSectionHelp => 'HULP & UITLEG';

  @override
  String get settingsSectionLegal => 'JURIDISCH';

  @override
  String get settingsSectionPremium => 'PREMIUMFUNCTIES';

  @override
  String get settingsSnapMovement => 'Per vakje bewegen';

  @override
  String get settingsSnapMovementSubtitle =>
      'Beweeg vakje voor vakje, net als vroeger. Bochten gaan in zodra je drukt.';

  @override
  String get gameTurnLeft => 'Links afslaan';

  @override
  String get gameTurnRight => 'Rechts afslaan';

  @override
  String get gameTurnControls => 'Draaiknoppen';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Duw om te sturen';

  @override
  String get wtControlOptionsTitle => 'Vegen niks voor jou?';

  @override
  String get wtControlOptionsMsg =>
      'Liever knoppen? Pauzeer en kies een D-pad, twee grote draaiknoppen of een zwevende joystick. Zet Per vakje bewegen aan als elke bocht direct moet ingaan zodra je drukt. Je vindt alles ook bij Instellingen → Besturing.';

  @override
  String get insTurnButtons => 'Draaiknoppen';

  @override
  String get insTurnButtonsDesc =>
      'Twee grote knoppen, één per hoek: links afslaan, rechts afslaan. Nooit achteruit';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Raak het besturingsvlak aan en schuif omhoog, omlaag, naar links of rechts';

  @override
  String get insSnap => 'Per vakje bewegen';

  @override
  String get insSnapDesc =>
      'Beweeg vakje voor vakje, net als vroeger, zodat bochten direct ingaan';

  @override
  String get settingsOnScreenControls => 'Knoppen op het scherm';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-pad, draaiknoppen of joystick — kies bij Knoppenindeling';

  @override
  String get settingsDPadPosition => 'Positie van D-pad';

  @override
  String get settingsDesktopControls => 'Besturing op desktop/web';

  @override
  String get settingsArrowKeys => 'Pijltjestoetsen';

  @override
  String get settingsWasdKeys => 'WASD-toetsen';

  @override
  String get settingsSpacebar => 'Spatiebalk';

  @override
  String get settingsMouseClick => 'Muisklik';

  @override
  String get settingsChangeDirection => 'Verander van richting';

  @override
  String get settingsPauseResume => 'Pauzeren/verder spelen';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Aanraakbesturing (indien beschikbaar)';

  @override
  String get settingsTouchControls => 'Aanraakbesturing';

  @override
  String get settingsSwipeGestures => 'Veeggebaren';

  @override
  String get settingsTapScreen => 'Tik op scherm';

  @override
  String get settingsSwipeUp => 'Veeg omhoog ↑';

  @override
  String get settingsSwipeDown => 'Veeg omlaag ↓';

  @override
  String get settingsSwipeLeft => 'Veeg naar links ←';

  @override
  String get settingsSwipeRight => 'Veeg naar rechts →';

  @override
  String get settingsMoveSnakeUp => 'Slang gaat omhoog';

  @override
  String get settingsMoveSnakeDown => 'Slang gaat omlaag';

  @override
  String get settingsMoveSnakeLeft => 'Slang gaat naar links';

  @override
  String get settingsMoveSnakeRight => 'Slang gaat naar rechts';

  @override
  String get settingsGameModeLocked =>
      'Maak eerst je potje af om van modus te wisselen';

  @override
  String get settingsEasyNote =>
      'Op Simpel tellen munten, XP en prestaties gewoon mee — alleen topscores en ranglijsten niet.';

  @override
  String get settingsDifficultyLocked =>
      'Maak eerst je potje af om het niveau te wijzigen.';

  @override
  String get settingsBoardSizeLocked =>
      'Maak eerst je potje af om een ander bord te kiezen';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Hoelang je de uitleg na een crash ziet';

  @override
  String get settingsScreenShake => 'Schermtrilling';

  @override
  String get settingsScreenShakeSubtitle =>
      'Laat het scherm schudden bij botsingen en acties';

  @override
  String get settingsBrowseThemes => 'BEKIJK THEMA\'S';

  @override
  String get settingsSnakeTrail => 'Spooreffecten';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Laat de slang een spoor van deeltjes achterlaten';

  @override
  String get settingsSectionDisplay => 'SCHERM';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'tot $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Scherm uitlezen…';

  @override
  String get settingsDisplayCurrentCaption =>
      'De verversingssnelheid van je scherm op dit moment.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Je telefoon houdt Snake Classic op $rate Hz. Wil je meer? Zet de verversingssnelheid dan op Hoog in de scherminstellingen van je telefoon.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Batterijbesparing staat aan. Je scherm blijft misschien op de standaardsnelheid tot je die uitzet.';

  @override
  String get settingsDisplayThermalNote =>
      'Je apparaat is warm. Het kan een tijdje op een lagere snelheid blijven om af te koelen. Dat is normaal.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Dit scherm heeft één vaste verversingssnelheid, dus hier valt niets te ontgrendelen. Het spel is op dit apparaat al zo vloeiend als het kan.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic draait op 60 Hz, tenzij je de hogere snelheid aanzet bij Geluid & gevoel. Een hogere snelheid oogt vloeiender en kost meer batterij. De energiebesparing van je apparaat gaat altijd voor.';

  @override
  String get settingsDisplaySupportedTitle => 'DIT SCHERM';

  @override
  String get settingsNotifDailyReminder => 'Dagelijkse herinnering';

  @override
  String get settingsNotifTournament => 'Toernooimeldingen';

  @override
  String get settingsNotifAchievement => 'Nieuwe prestaties';

  @override
  String get settingsNotifSocial => 'Nieuws van vrienden';

  @override
  String get settingsNotifSpecialEvents => 'Speciale events';

  @override
  String get settingsNotSet => 'Niet ingesteld';

  @override
  String get settingsUsername => 'Gebruikersnaam';

  @override
  String get settingsGuestAccount => 'Gastaccount';

  @override
  String get accountSwitchTitle => 'Inloggen op een bestaand account?';

  @override
  String get accountSwitchBody =>
      'Is er met dit account al Snake Classic gespeeld? Dan wordt die voortgang hersteld en speel je daarmee verder. Munten, scores en statistieken van dit apparaat gaan niet mee.\n\nWil je juist de voortgang van dit apparaat houden, gebruik dan een account waarmee je nog niet hebt gespeeld.';

  @override
  String get accountSwitchConfirm => 'Toch inloggen';

  @override
  String get settingsAuthenticatedAccount => 'Ingelogd account';

  @override
  String get accountNotBackedUpTitle => 'Geen back-up';

  @override
  String get accountNotBackedUpBody =>
      'Deze voortgang hoort bij deze installatie. Log in, dan krijg je hem terug na opnieuw installeren of op een nieuwe telefoon.';

  @override
  String get settingsChangeUsername => 'WIJZIG GEBRUIKERSNAAM';

  @override
  String get settingsGuestSignInHint =>
      'Log in om je voortgang te bewaren en met vrienden te spelen';

  @override
  String get settingsUsernameVisibleHint =>
      'Je gebruikersnaam is zichtbaar voor vrienden en op ranglijsten';

  @override
  String get settingsReplayTutorial => 'UITLEG HERHALEN';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Bekijk de rondleiding of de speluitleg opnieuw';

  @override
  String get settingsAboutCredits => 'OVER & CREDITS';

  @override
  String get settingsAboutCreditsSubtitle => 'Appversie, credits en links';

  @override
  String get settingsRateApp => 'BEOORDEEL HET SPEL';

  @override
  String get settingsRateAppSubtitleIos =>
      'Leuk spel? Laat een review achter in de App Store';

  @override
  String get settingsRateAppSubtitle => 'Leuk spel? Laat een review achter!';

  @override
  String get settingsAdPrivacy => 'PRIVACY & RECLAMEKEUZES';

  @override
  String get settingsAdPrivacySubtitle =>
      'Beheer toestemming voor gepersonaliseerde reclame';

  @override
  String get settingsAdPrivacyUnavailable =>
      'De privacyopties voor reclame zijn nu niet beschikbaar.';

  @override
  String get settingsReplayDialogTitle => 'Uitleg herhalen';

  @override
  String get settingsReplayDialogBody => 'Welke uitleg wil je opnieuw zien?';

  @override
  String get settingsHomeTour => 'Rondleiding';

  @override
  String get settingsGameTutorial => 'Speluitleg';

  @override
  String get settingsPrivacyPolicyTitle => 'Privacybeleid';

  @override
  String get settingsPrivacyPolicyButton => 'PRIVACYBELEID';

  @override
  String get settingsTermsTitle => 'Gebruiksvoorwaarden';

  @override
  String get settingsTermsButton => 'GEBRUIKSVOORWAARDEN';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'De betaling wordt bij bevestiging van de aankoop in rekening gebracht via je App Store-account. Het abonnement wordt automatisch verlengd voor dezelfde prijs en duur, tenzij het minstens 24 uur voor het einde van de lopende periode wordt opgezegd. Na aankoop kun je het op elk moment beheren of opzeggen in je accountinstellingen.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'De betaling wordt bij bevestiging van de aankoop in rekening gebracht via je Google Play-account. Het abonnement wordt automatisch verlengd voor dezelfde prijs en duur, tenzij het minstens 24 uur voor het einde van de lopende periode wordt opgezegd. Na aankoop kun je het op elk moment beheren of opzeggen in je abonnementsinstellingen van Google Play.';

  @override
  String get legalTermsEulaLink => 'Gebruiksvoorwaarden (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Gebruikersnaam wijzigen';

  @override
  String get settingsCurrentLabel => 'Huidig:';

  @override
  String get settingsUsernameDialogBody =>
      'Kies een unieke gebruikersnaam waarmee je in het spel te zien bent.';

  @override
  String get settingsEnterNewUsername => 'Voer een nieuwe gebruikersnaam in';

  @override
  String get settingsUsernameRules =>
      '• 3-20 tekens\n• Moet met een letter beginnen\n• Alleen letters, cijfers en underscores';

  @override
  String get settingsUsernameUpdateFailed =>
      'Gebruikersnaam wijzigen is mislukt';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Je gebruikersnaam is nu \"$name\"';
  }

  @override
  String get settingsUpdate => 'Wijzigen';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Premiumstatus';

  @override
  String get settingsActiveSubscription => 'Actief abonnement';

  @override
  String get settingsUnlockPremium => 'Ontgrendel premiumfuncties';

  @override
  String settingsRenews(String date) {
    return 'Verlengt op $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Neem Pro';

  @override
  String get settingsRestorePurchases => 'Aankopen herstellen';

  @override
  String get settingsPurchaseHistory => 'Aankoopgeschiedenis';

  @override
  String get settingsSnakeCosmetics => 'Looks voor je slang';

  @override
  String get settingsBattlePass => 'Battle Pass';

  @override
  String settingsTier(int tier) {
    return 'Tier $tier';
  }

  @override
  String get settingsRestoring => 'Aankopen herstellen...';

  @override
  String get settingsRestored => 'Je aankopen zijn hersteld!';

  @override
  String get settingsRestoreFailed =>
      'Aankopen herstellen is mislukt. Probeer het opnieuw.';

  @override
  String get settingsNoPurchases => 'Geen aankopen gevonden';

  @override
  String get settingsUnknown => 'Onbekend';

  @override
  String settingsStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Dag: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Aankoop #$number';
  }

  @override
  String get settingsDataParseError => 'Gegevens niet leesbaar';

  @override
  String get settingsClose => 'Sluiten';

  @override
  String get settingsHistoryLoadFailed =>
      'Aankoopgeschiedenis laden is mislukt';

  @override
  String get settingsUnknownDate => 'Datum onbekend';

  @override
  String get mpLobbyNoFriends =>
      'Nog geen vrienden — voeg ze toe via het scherm Vrienden!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Nodig iemand uit voor kamer $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 $name is uitgenodigd!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Uitnodiging niet verstuurd — probeer het opnieuw';

  @override
  String get mpLobbyOffline =>
      'Je bent offline. Voor multiplayer heb je internet nodig.';

  @override
  String get mpLobbyGo => 'START!';

  @override
  String get mpLobbyGetReady => 'Maak je klaar!';

  @override
  String get mpLobbyRoomCodeCopied => 'Kamercode gekopieerd!';

  @override
  String get mpLobbyFinding => 'ZOEKEN...';

  @override
  String get mpLobbySearching => 'SPELERS ZOEKEN...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spelers',
      one: '$count speler',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Plek in de wachtrij: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'VERBINDING WEG';

  @override
  String get mpLobbyConnectionLostBody =>
      'Je verbinding viel weg tijdens het zoeken.\nCheck je wifi of mobiele data en probeer het opnieuw.';

  @override
  String get mpLobbyTimedOutTitle => 'NOG GEEN MATCH';

  @override
  String get mpLobbyTimedOutBody =>
      'Het zoeken duurde langer dan normaal.\nProbeer het opnieuw — meestal heb je binnen een minuut een match.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Verbinding weg — wachten op nieuwe verbinding…';

  @override
  String get mpLobbyUnreachableTitle => 'GEEN CONTACT MET DE SERVER';

  @override
  String get mpLobbyUnreachableBody =>
      'We konden de server niet bereiken.\nCheck je verbinding en probeer het opnieuw.';

  @override
  String get mpLobbyGoBack => 'TERUG';

  @override
  String get mpLobbyTryAgain => 'PROBEER OPNIEUW';

  @override
  String get mpLobbyJoinRoom => 'NAAR DE KAMER';

  @override
  String get mpLobbyEnterRoomCode => 'Voer de kamercode in';

  @override
  String get mpLobbyWaitingForPlayer => 'Wachten op speler...';

  @override
  String get mpLobbyStartGame => 'START HET SPEL';

  @override
  String get mpLobbyWaitingForHost => 'Wachten tot de host start...';

  @override
  String get mpLobbyReadyDone => 'KLAAR!';

  @override
  String get mpModeClassicDesc => 'Een klassiek slangenduel';

  @override
  String get mpModeSpeedDesc => 'Het gaat steeds sneller';

  @override
  String get mpModeSurvivalDesc => 'De laatste slang wint';

  @override
  String get mpModePowerUpDesc => 'Overal power-ups!';

  @override
  String get mpStatusWaiting => 'Wacht';

  @override
  String get mpStatusReady => 'Klaar';

  @override
  String get mpStatusPlaying => 'Speelt';

  @override
  String get mpStatusCrashed => 'Gecrasht';

  @override
  String get mpStatusDisconnected => 'Weggevallen';

  @override
  String get goNoAdAvailable =>
      'Er is nu geen reclame, probeer het zo nog eens';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Munten verdubbeld — +$count bonusmunten!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count bonusmunten voor het kijken!';
  }

  @override
  String goClaimedTotal(Object count) {
    return '$count munten geclaimd uit daguitdagingen!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'TOERNOOISCORE INGESTUURD!';

  @override
  String get goRibbonTournamentFailed =>
      'SCORE NIET INGESTUURD — CHECK JE VERBINDING';

  @override
  String get goRibbonTournamentSubmitting => 'TOERNOOISCORE INSTUREN…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Korte reclame voor je volgende potje · +$count munten';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Voor je volgende potje komt een korte reclame';

  @override
  String get adBreakStarting => 'Reclame start…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Munten';

  @override
  String get storeTabThemes => 'Thema';

  @override
  String get storeTabSkins => 'Skins';

  @override
  String get storeTabTrails => 'Sporen';

  @override
  String get storeTabPowerUps => 'Power-ups';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '${multiplier}x BONUS';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Neem een abonnement voordat je gratis Pro afloopt';

  @override
  String get storeMonthly => 'Maand';

  @override
  String get storeYearly => 'Jaar';

  @override
  String get storePerMonth => '/maand';

  @override
  String get storePerYear => '/jaar';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days dagen gratis proberen';
  }

  @override
  String get storeStartFreeTrial => 'Start gratis proefperiode';

  @override
  String storePlanDisplayName(Object title) {
    return '$title-plan';
  }

  @override
  String get storeVerifyingEllipsis => 'Controleren…';

  @override
  String get storeYoureOnFreePro => 'Je hebt nu gratis Pro!';

  @override
  String get storeFreePro => 'Gratis Pro';

  @override
  String get storeProMonthly => 'Pro per maand';

  @override
  String get storeKeepPro => 'Houd Pro — neem abonnement';

  @override
  String get storePromoBadge => 'ACTIE';

  @override
  String get storeEndingSoon => 'Loopt bijna af';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Nog ${days}d ${hours}u';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Nog ${hours}u ${minutes}m';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Nog ${minutes}m';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Aankoop starten: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Abonnement niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get storePurchaseFailed => 'Aankoop mislukt. Probeer het opnieuw.';

  @override
  String get storePurchasePending =>
      'Betaling in behandeling. Je krijgt je aankoop zodra de store de betaling bevestigt.';

  @override
  String get storeBuyCoins => 'Koop Snake-munten';

  @override
  String get storeEarnFreeCoins => 'Verdien gratis munten';

  @override
  String get storeEarnPlay => 'Speel een potje';

  @override
  String get storeEarnPlayReward => '5 munten per potje';

  @override
  String get storeEarnDaily => 'Elke dag inloggen';

  @override
  String get storeEarnDailyReward => '10-50 munten per dag';

  @override
  String get storeEarnAchievements => 'Prestaties';

  @override
  String get storeEarnAchievementsReward => '25-100 munten';

  @override
  String get storeEarnTournaments => 'Toernooien';

  @override
  String get storeEarnTournamentsReward => '100+ munten';

  @override
  String get storePopularBadge => 'POPULAIR';

  @override
  String storeBuyItem(Object name) {
    return 'Koop $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '$coins kopen voor $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Koop - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Aankoop starten: $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Product niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get storeUnlockedWithPro => 'Ontgrendeld met Pro';

  @override
  String get storeIncludedWithPro => 'Inbegrepen bij Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Met je abonnement zijn alle thema\'s hier van jou.';

  @override
  String get storeProBannerThemesUpsell =>
      'Neem Pro en ontgrendel alle thema\'s hier — niets apart te kopen.';

  @override
  String get storeProBannerSkinsOwned =>
      'Met je abonnement zijn alle skins hier van jou.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Neem Pro en ontgrendel alle skins hier — niets apart te kopen.';

  @override
  String get storeProBannerTrailsOwned =>
      'Met je abonnement zijn alle sporen hier van jou.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Neem Pro en ontgrendel alle sporen hier — niets apart te kopen.';

  @override
  String get storePremiumThemes => 'Premiumthema\'s';

  @override
  String get storeFreeThemes => 'Gratis thema\'s';

  @override
  String get storeFreeThemesSubtitle =>
      'Altijd beschikbaar — wissel wanneer je wilt.';

  @override
  String get storeAllThemesBundle => 'Bundel met alle thema\'s';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Alle 6 premiumthema\'s · bespaar 33%';

  @override
  String get storeRemoveAdsTitle => 'Reclame verwijderen';

  @override
  String get storeRemoveAdsSubtitle =>
      'Eenmalig · geen banners of pop-upreclame. Bonusreclame blijft optioneel.';

  @override
  String get storeRemoveAdsOwned => 'RECLAME IS WEG';

  @override
  String get storePillVerifying => 'CONTROLEREN';

  @override
  String get storePillOwned => 'VAN JOU';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRATIS';

  @override
  String get storePillActive => 'ACTIEF';

  @override
  String get storePillApply => 'GEBRUIK';

  @override
  String get storeThemeDescClassic => 'De originele look';

  @override
  String get storeThemeDescModern => 'Strak en minimalistisch';

  @override
  String get storeThemeDescNeon => 'Gloeiende neonnachten';

  @override
  String get storeThemeDescRetro => 'Neonarcade uit de jaren 80';

  @override
  String get storeThemeDescSpace => 'Kosmische sterrenhemel';

  @override
  String get storeThemeDescOcean => 'Diepzeeblauw';

  @override
  String get storeThemeDescCyberpunk => 'Elektrisch cyaan & roze';

  @override
  String get storeThemeDescForest => 'Felgroene jungle';

  @override
  String get storeThemeDescDesert => 'Canyon en cactusgroen';

  @override
  String get storeThemeDescCrystal => 'IJzig kristalblauw';

  @override
  String get storeThemeDescMiamiNights =>
      'Neonlicht en palmbomen bij zonsondergang';

  @override
  String get promoMiamiTitle => 'NIEUW THEMA';

  @override
  String promoMiamiBody(String date) {
    return 'Bij de grootste gamerelease van het jaar hoort een zonsondergang. Miami Nights is er: neon, palmbomen en een roze slang. Gratis voor iedereen tot $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Zeker weten? Het kost nu niets en je speelt ermee tot $date. Daarna komt het in de verkoop.';
  }

  @override
  String get promoMiamiSureYes => 'Oké, proberen';

  @override
  String get promoMiamiSureNo => 'Nee, bedankt';

  @override
  String get promoMiamiTry => 'Probeer het gratis';

  @override
  String promoSleightherBody(String date) {
    return 'Sneeuw, dennenbomen en lichtjes op het bord. Sleighther is gratis voor iedereen tot en met $date, daarna is het weg.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Gratis voor iedereen tot $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return '$name ontgrendelen voor $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Aankoop controleren: $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Thema niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get storeItemNotAvailable =>
      'Item niet beschikbaar. Probeer het later opnieuw.';

  @override
  String storeEquippedToast(Object name) {
    return '$name is actief';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return '$name voorgoed ontgrendelen voor $coins munten?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name is nu van jou!';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Je komt $coins munten tekort.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Je nieuwste munten worden nog gesynchroniseerd. Probeer het zo nog eens.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Die prijs is net veranderd. Check de nieuwe prijs en probeer het opnieuw.';

  @override
  String get storeWeeklyPicks => 'Keuzes van deze week';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Voor iedereen dezelfde keuzes en prijzen. Nieuwe op $date.';
  }

  @override
  String get storeWeeklySale => 'DEAL';

  @override
  String get storeCoinLadder => 'Meer voor munten';

  @override
  String coinGoalAffordable(String item) {
    return 'Nu te koop voor jou: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$item: nog $coins¢';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Om met munten te kopen heb je internet nodig.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Je bent offline. Voor aankopen heb je internet nodig.';

  @override
  String get storeOfflineUsdNotice =>
      'Je bent offline, dus je ziet prijzen in Amerikaanse dollars. Die kunnen afwijken van je lokale prijs. Voor aankopen heb je internet nodig.';

  @override
  String get storeUsdPricesNotice =>
      'De storeprijzen zijn niet geladen, dus je ziet prijzen in Amerikaanse dollars. Die kunnen afwijken van je lokale prijs.';

  @override
  String get storePurchaseNeedsConnection =>
      'De store is nu niet bereikbaar. Check je internetverbinding en probeer het opnieuw.';

  @override
  String get storeCoinCosmeticBusy =>
      'Het is druk in de winkel. Er is niets afgeschreven, probeer het opnieuw.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Dit item is nu niet met munten te koop.';

  @override
  String get dbItemSpeedBoost => 'Snelheidsboost';

  @override
  String get dbItemXpBoost => '2× seizoens-XP · 24 u';

  @override
  String get dbItemThemeDay => 'Premiumthema · 1 dag';

  @override
  String get storeTrialStart => 'Probeer 1 dag · 2 reclames';

  @override
  String get storeTrialOneLeft => 'Probeer 1 dag · nog 1 reclame';

  @override
  String get storeTrialHalfToast =>
      'Nog één reclame en je hebt het een dag lang.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name is 24 uur lang van jou!';
  }

  @override
  String get storePreview => 'Voorbeeld';

  @override
  String get storePreviewTitle => 'Voorbeeld';

  @override
  String get storePreviewInGame => 'In spel';

  @override
  String get storePreviewHome => 'Home';

  @override
  String get storePreviewNote =>
      'Alleen om te kijken. Er verandert niets tot je het koopt of gebruikt.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Weer proberen over $days d';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Nog $hours u van jou · koop het om het te houden';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · nog $hours u';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Gratis snelheidsboost toegevoegd aan je voorraad!';

  @override
  String get storeWatchAdTitle => 'Bekijk reclame — gratis snelheidsboost';

  @override
  String get storeWatchAdReady => 'Zet 1 snelheidsboost in je uitrusting';

  @override
  String get storeWatchAdNotReady => 'Nu geen reclame beschikbaar';

  @override
  String get puSpeedBoostDesc =>
      'Snellere slang en 2× punten, 9 seconden lang (geen bonuspunten in toernooien).';

  @override
  String get puInvincibilityDesc =>
      'Ga 8 seconden dwars door muren en jezelf heen.';

  @override
  String get puScoreMultiplierDesc => '13 seconden dubbele punten.';

  @override
  String get puSlowMotionDesc =>
      'Vertraagt het spel, zodat je precies stuurt (10 seconden).';

  @override
  String get puMagnet => 'Magneet';

  @override
  String get puMagnetDesc =>
      'Trekt eten in de buurt naar je mond (10 seconden).';

  @override
  String get puRewind => 'Terugspoelen';

  @override
  String get puRewindDesc =>
      'Blijft klaarstaan tot je crasht en zet je dan 2 seconden terug. Eén keer per potje.';

  @override
  String get storePowerUpsInfo =>
      'Koop met munten en zet er voor je potje één klaar bij UITRUSTING op het scherm Nieuw potje — hij start na 5 seconden.';

  @override
  String get storePowerUps => 'Power-ups';

  @override
  String get storePowerUpBundles => 'Power-upbundels';

  @override
  String get storeBundlesSubtitle =>
      'Ontgrendel meerdere soorten power-ups met korting.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Niet genoeg munten!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return '1× $name kopen voor $cost munten?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Koop - $cost munten';
  }

  @override
  String get storePurchaseFailedRetry =>
      'Aankoop mislukt. Probeer het opnieuw.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name zit in je uitrusting!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count munten';
  }

  @override
  String get storeBuyUpper => 'KOOP';

  @override
  String get storeNeedCoins => 'TE WEINIG MUNTEN';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name is van jou!';
  }

  @override
  String get modeClassic => 'Klassiek';

  @override
  String get modeZen => 'Zenmodus';

  @override
  String get modeSpeedChallenge => 'Snelheidsproef';

  @override
  String get modeMultiFood => 'Volop eten';

  @override
  String get modeSurvival => 'Overleven';

  @override
  String get modeTimeAttack => 'Tijdrit';

  @override
  String get modePowerUpMadness => 'Power-upgekte';

  @override
  String get modePerfectGame => 'Perfect potje';

  @override
  String get modeClassicDesc => 'Het klassieke slangenspel met muren';

  @override
  String get modeZenDesc =>
      'Geen muren - je slang komt aan de andere kant terug';

  @override
  String get modeSpeedChallengeDesc =>
      'Het tempo stijgt razendsnel, voor de echte uitdaging';

  @override
  String get modeMultiFoodDesc => 'Meerdere hapjes tegelijk op het bord';

  @override
  String get modeSurvivalDesc =>
      'Houd het zo lang mogelijk vol met een paar levens';

  @override
  String get modeTimeAttackDesc => 'Scoor zo veel mogelijk binnen de tijd';

  @override
  String get modePowerUpMadnessDesc =>
      'Veel vaker power-ups op het bord — omarm de chaos';

  @override
  String get modePerfectGameDesc =>
      'Kruis nooit je eigen pad. Eén stap op een vakje waar je al was en het is voorbij.';

  @override
  String get diffEasy => 'Simpel';

  @override
  String get diffNormal => 'Normaal';

  @override
  String get diffHard => 'Moeilijk';

  @override
  String get diffEasyDesc =>
      'Een tragere slang om te beginnen. Scores komen niet op de ranglijsten.';

  @override
  String get diffNormalDesc => 'Het originele Snake Classic-tempo.';

  @override
  String get diffHardDesc => 'Begint snel en wordt alleen maar sneller.';

  @override
  String get themeClassic => 'Klassiek';

  @override
  String get themeModern => 'Modern';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Ruimte';

  @override
  String get themeOcean => 'Oceaan';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Bos';

  @override
  String get themeDesert => 'Woestijn';

  @override
  String get themeCrystal => 'Kristal';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Tijdelijk winterthema: vallende sneeuw en lichtjes';

  @override
  String get sleightherNotifTitle => 'Sleighther is er ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Een gratis winterthema, alleen tot en met $date. Tik om het te proberen.';
  }

  @override
  String get dpadLeft => 'Links';

  @override
  String get dpadCenter => 'Midden';

  @override
  String get dpadRight => 'Rechts';

  @override
  String get mpModeClassicBattle => 'Klassiek duel';

  @override
  String get mpModeSpeedRun => 'Snelheidsrace';

  @override
  String get mpModeSurvivalMode => 'Overleven';

  @override
  String get mpModePowerUpMadnessName => 'Power-upgekte';

  @override
  String get commonClose => 'Sluiten';

  @override
  String get commonRetry => 'Probeer opnieuw';

  @override
  String get pfSigningOut => 'Uitloggen...';

  @override
  String get pfStatistics => 'Statistieken';

  @override
  String get pfReplays => 'Replays';

  @override
  String get pfLoadingStats => 'Statistieken laden...';

  @override
  String get pfPowerUps => 'Power-ups';

  @override
  String get pfUpgradeTitle => 'Upgrade naar Google-account';

  @override
  String get pfUpgradeSubtitle =>
      'Bewaar je voortgang en synchroniseer al je apparaten';

  @override
  String get pfBenefitSync => 'Voortgang synchroniseren';

  @override
  String get pfBenefitSyncSub => 'op al je apparaten';

  @override
  String get pfBenefitLeaderboards => 'Wereldranglijsten';

  @override
  String get pfBenefitLeaderboardsSub => 'speel tegen de hele wereld';

  @override
  String get pfBenefitSocial => 'Vrienden & sociaal';

  @override
  String get pfBenefitSocialSub => 'speel met anderen';

  @override
  String get pfSignInGoogle => 'Inloggen met Google';

  @override
  String get pfSignInApple => 'Inloggen met Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replays bewaard',
      one: '$count replay bewaard',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Accountbeheer';

  @override
  String get pfSignOut => 'Uitloggen';

  @override
  String get pfDeleteAccount => 'Account verwijderen';

  @override
  String get pfDangerZone => 'GEVARENZONE';

  @override
  String get pfDangerZoneNote =>
      'Verwijdert je account en voortgang voorgoed. Dit kun je niet ongedaan maken.';

  @override
  String get pfAppleUpgradeSuccess => 'Je hebt nu een Apple-account! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Die Apple ID heeft al een account. Log uit en log daarna in met Apple.';

  @override
  String get pfUpgradeFailed =>
      'Account upgraden is mislukt. Probeer het opnieuw.';

  @override
  String get pfUpgradeError =>
      'Er ging iets mis bij het upgraden van je account.';

  @override
  String get pfGoogleUpgradeSuccess => 'Je hebt nu een Google-account! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Account verwijderen?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Dit verwijdert je account voorgoed, met alles wat erbij hoort:\n\n• Topscores en statistieken\n• Munten en gekochte items\n• Thema\'s, skins, sporen en power-ups\n• Voortgang in Battle Pass en uitdagingen\n• Plekken op ranglijsten en vrienden\n\nDit kun je niet ongedaan maken. Actieve abonnementen moet je apart opzeggen in je instellingen van $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'de appstore van je apparaat';

  @override
  String get pfAccountDeleted => 'Je account is voorgoed verwijderd.';

  @override
  String get pfDeleteFailed =>
      'Je account kon niet worden verwijderd. Check je verbinding en probeer het opnieuw.';

  @override
  String get pfDeleteForever => 'Voorgoed verwijderen';

  @override
  String get pfSignOutBody =>
      'Weet je zeker dat je wilt uitloggen?\n\nJe voortgang blijft bewaard als je bent ingelogd met Google.';

  @override
  String get pfSignedOut => 'Je bent uitgelogd 👋';

  @override
  String get stLoading => 'Statistieken laden...';

  @override
  String get stPerformanceOverview => 'Jouw spel in cijfers';

  @override
  String get stTotalGames => 'Totaal potjes';

  @override
  String get stWinStreak => 'Winreeks';

  @override
  String get stGameActivity => 'Spelactiviteit';

  @override
  String get stLongestGame => 'Langste potje';

  @override
  String get stHighestLevel => 'Hoogste level';

  @override
  String get stPerfectGames => 'Perfecte potjes';

  @override
  String get stFoodPowerUps => 'Eten & power-ups';

  @override
  String get stPowerUpsUsed => 'Power-ups gebruikt';

  @override
  String get stFavoriteFood => 'Lievelingseten';

  @override
  String get stFavoritePowerUp => 'Favoriete power-up';

  @override
  String get stPerformanceTrends => 'Hoe het gaat';

  @override
  String get stOverallTrend => 'Algemene trend';

  @override
  String get stRecentAverage => 'Recent gemiddelde';

  @override
  String get stBestRecent => 'Beste van de laatste tijd';

  @override
  String get stConsistency => 'Constantheid';

  @override
  String get stPlayPatterns => 'Speelpatroon (laatste 7 dagen)';

  @override
  String get stWeeklyTime => 'Tijd per week';

  @override
  String get stMostActiveDay => 'Actiefste dag';

  @override
  String get stDailyActivity => 'Activiteit per dag';

  @override
  String get stAchievementProgress => 'Voortgang prestaties';

  @override
  String get stResetStatistics => 'STATISTIEKEN WISSEN';

  @override
  String get stResetTitle => 'Statistieken wissen?';

  @override
  String get stResetBody =>
      'Dit wist al je spelstatistieken voorgoed. Je kunt het niet ongedaan maken.';

  @override
  String get stReset => 'Wissen';

  @override
  String get stNA => '–';

  @override
  String get stExcellent => 'Uitstekend';

  @override
  String get stGood => 'Goed';

  @override
  String get stFair => 'Redelijk';

  @override
  String get stPoor => 'Matig';

  @override
  String get stNone => 'Geen';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potjes',
      one: '$count potje',
    );
    return 'Voortgang (laatste $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent voltooid';
  }

  @override
  String get stInsights => 'Inzichten';

  @override
  String get stInsightPlayMore => 'Speel meer potjes om inzichten te krijgen!';

  @override
  String get stInsightImproving => 'Lekker bezig! Je scores gaan omhoog.';

  @override
  String get stInsightAboveAverage =>
      'Je laatste potjes liggen ver boven je gemiddelde.';

  @override
  String get stInsightDeclined =>
      'Het gaat de laatste tijd wat minder. Even extra oefenen?';

  @override
  String get stInsightPractice =>
      'Probeer botsingen te vermijden en je bochten vooruit te plannen.';

  @override
  String get stInsightStable =>
      'Je speelt stabiel. Daag jezelf uit om nog beter te worden!';

  @override
  String get stInsightPotential =>
      'Jij kunt hoge scores halen - werk aan je constantheid.';

  @override
  String get stInsightSolid => 'Je speelt je laatste potjes lekker constant.';

  @override
  String get frTitle => 'Vrienden';

  @override
  String get frBlockedUsers => 'Geblokkeerde spelers';

  @override
  String get frSearchHint => 'Zoek op naam of e-mail...';

  @override
  String get frSearching => 'Zoeken...';

  @override
  String get frSearchTitle => 'Zoek vrienden';

  @override
  String get frSearchSubtitle =>
      'Vul een naam of e-mailadres in om vrienden te vinden';

  @override
  String get frNoUsersFound => 'Geen spelers gevonden';

  @override
  String get frNoUsersFoundSub =>
      'Probeer een andere naam of ander e-mailadres';

  @override
  String get frRequests => 'Verzoeken';

  @override
  String get frSearch => 'Zoeken';

  @override
  String get frNoCacheYet => 'Nog niets opgeslagen';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Bijgewerkt: $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · vernieuwen mislukt, tik om het opnieuw te proberen';
  }

  @override
  String get frJustNow => 'zojuist';

  @override
  String frSecondsAgo(Object count) {
    return '${count}s terug';
  }

  @override
  String frMinutesAgo(Object count) {
    return '${count}m terug';
  }

  @override
  String frHoursAgo(Object count) {
    return '${count}u terug';
  }

  @override
  String frDaysAgo(Object count) {
    return '${count}d terug';
  }

  @override
  String get frLoadingFriends => 'Vrienden laden...';

  @override
  String get frNoFriendsYet => 'Nog geen vrienden';

  @override
  String get frNoFriendsSub => 'Zoek spelers en voeg ze toe als vriend!';

  @override
  String get frNoRequests => 'Geen vriendschapsverzoeken';

  @override
  String get frNoRequestsSub => 'Vriendschapsverzoeken verschijnen hier';

  @override
  String get frChallengeMenu => 'Uitdagen voor een match';

  @override
  String get frViewProfile => 'Bekijk profiel';

  @override
  String get frRemoveFriend => 'Vriend verwijderen';

  @override
  String get frBlockUser => 'Speler blokkeren';

  @override
  String frReceivedHeader(Object count) {
    return 'Ontvangen ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Verstuurd ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potjes',
      one: '$count potje',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Verstuurd $date';
  }

  @override
  String get frPending => 'Wacht nog';

  @override
  String get frCancelRequest => 'Verzoek intrekken';

  @override
  String get frReject => 'Weigeren';

  @override
  String get frAccept => 'Aannemen';

  @override
  String get frAlreadyFriends => '✓ Vriend';

  @override
  String get frAddFriend => 'Toevoegen';

  @override
  String get frSendRequestFailed =>
      'Verzoek kon niet worden verstuurd — check je verbinding en probeer het opnieuw';

  @override
  String get frAcceptFailed =>
      'Verzoek kon niet worden aangenomen — check je verbinding en probeer het opnieuw';

  @override
  String get frRejectFailed =>
      'Verzoek kon niet worden geweigerd — check je verbinding en probeer het opnieuw';

  @override
  String get frCancelFailed =>
      'Verzoek kon niet worden ingetrokken — check je verbinding en probeer het opnieuw';

  @override
  String get frBlockFailed =>
      'Speler kon niet worden geblokkeerd — check je verbinding en probeer het opnieuw';

  @override
  String get frSignInSocial =>
      'Log in om vrienden toe te voegen en samen te spelen';

  @override
  String get frRequestSent => 'Vriendschapsverzoek verstuurd!';

  @override
  String get frRequestAccepted => 'Vriendschapsverzoek geaccepteerd!';

  @override
  String get frRequestRejected => 'Vriendschapsverzoek geweigerd';

  @override
  String get frRequestCancelled => 'Vriendschapsverzoek ingetrokken';

  @override
  String frChallengeSent(Object name) {
    return '🎮 $name is uitgedaagd!';
  }

  @override
  String get frChallengeFailed =>
      'Uitdaging niet verstuurd — probeer het opnieuw';

  @override
  String frBlocked(Object name) {
    return '$name geblokkeerd';
  }

  @override
  String frUnblocked(Object name) {
    return '$name gedeblokkeerd';
  }

  @override
  String get frUnblockFailed => 'Deblokkeren mislukt — probeer het opnieuw';

  @override
  String frRemoved(Object name) {
    return '$name is geen vriend meer';
  }

  @override
  String frBlockTitle(Object name) {
    return '$name blokkeren?';
  }

  @override
  String get frBlockBody =>
      'Deze speler verdwijnt uit je vrienden en kan je geen verzoeken of uitdagingen meer sturen. De speler krijgt hier geen melding van.';

  @override
  String get frBlock => 'Blokkeren';

  @override
  String get frNoBlocked => 'Je hebt niemand geblokkeerd.';

  @override
  String get frUnblock => 'Deblokkeren';

  @override
  String frHighScoreLine(Object score) {
    return 'Topscore: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Totaal potjes: $count';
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
    return '$name uit je vriendenlijst verwijderen?';
  }

  @override
  String get frRemove => 'Haal weg';

  @override
  String get frLeaderboardSubtitle => 'Speel tegen je vrienden';

  @override
  String get frLoadingLeaderboard => 'Ranglijst laden...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Voeg vrienden toe voor jullie eigen ranglijst!';

  @override
  String get frAddFriends => 'Vrienden erbij';

  @override
  String get tnTitle => 'Toernooien';

  @override
  String get tnActive => 'Actief';

  @override
  String get tnHistory => 'Eerder';

  @override
  String get tnMyStats => 'Mijn statistieken';

  @override
  String get tnLoading => 'Toernooien laden...';

  @override
  String get tnNoActive => 'Geen actieve toernooien';

  @override
  String get tnNoActiveSub => 'Kom later terug voor nieuwe toernooien!';

  @override
  String get tnNoHistory => 'Nog geen toernooien gespeeld';

  @override
  String get tnNoHistorySub =>
      'Doe mee aan toernooien en zie hier je geschiedenis!';

  @override
  String get tnNoStats => 'Geen toernooistatistieken';

  @override
  String get tnNoStatsSub => 'Doe mee aan toernooien en volg je voortgang!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max spelers';
  }

  @override
  String get tnJoined => 'Je doet mee';

  @override
  String tnBestScoreChip(Object score) {
    return 'Beste: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Plek #$rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beloningen beschikbaar',
      one: '$count beloning beschikbaar',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Bekijk details →';

  @override
  String get tnOverviewCard => 'Toernooioverzicht';

  @override
  String get tnWins => 'Gewonnen';

  @override
  String get tnTopThree => 'Top 3-plekken';

  @override
  String get tnBestScore => 'Beste score';

  @override
  String get tnDetailedStats => 'Alle statistieken';

  @override
  String get tnTotalAttempts => 'Totaal pogingen';

  @override
  String get tnWinRate => 'Winstpercentage';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Gemiddeld';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Toernooi niet gevonden';

  @override
  String get tnLoadFailed => 'Toernooi laden is mislukt';

  @override
  String get tnLoadingTournament => 'Toernooi laden...';

  @override
  String get tnGoBack => 'Terug';

  @override
  String get tnParticipating => 'Je doet mee!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Beste score: $score • Pogingen: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Plek #$rank';
  }

  @override
  String get tnOverview => 'Overzicht';

  @override
  String get tnLeaderboard => 'Ranglijst';

  @override
  String get tnRules => 'Regels';

  @override
  String get tnLeaderboardFailed => 'Ranglijst laden is mislukt';

  @override
  String get tnCheckConnection => 'Check je verbinding en probeer het opnieuw.';

  @override
  String get tnNoParticipants => 'Nog geen deelnemers';

  @override
  String get tnBeFirst => 'Doe als eerste mee!';

  @override
  String get tnDescription => 'Over';

  @override
  String get tnRewards => 'Beloningen';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pogingen',
      one: '$count poging',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Toernooiregels';

  @override
  String get tnScoringSystem => 'Puntentelling';

  @override
  String get tnScoringBody =>
      'Je hoogste score tijdens het toernooi telt voor de eindstand. Je mag meerdere keren spelen om je score te verbeteren.';

  @override
  String get tnJoining => 'MEEDOEN…';

  @override
  String get tnJoin => 'DOE MEE AAN TOERNOOI';

  @override
  String get tnPlayNow => 'SPEEL NU';

  @override
  String get tnProUnlimited => 'Pro · onbeperkt meedoen';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Tickets over: $count';
  }

  @override
  String get tnNoEntries => 'Geen tickets — tik op DOE MEE om te kopen';

  @override
  String tnStarts(Object time) {
    return 'Start $time';
  }

  @override
  String get tnRule1 => 'Speel tijdens het toernooi, dan tellen je scores mee';

  @override
  String get tnRule2 => 'Je mag vaker spelen - alleen je hoogste score telt';

  @override
  String get tnRule3 => 'Je moet ingelogd zijn om mee te doen';

  @override
  String get tnRule4 =>
      'De eindstand wordt aan het eind van het toernooi bepaald';

  @override
  String get tnRuleSpeed => 'Het tempo stijgt snel, elke 10 punten';

  @override
  String get tnRuleSurvival =>
      'Je score hangt af van hoelang je overleeft, niet van wat je eet';

  @override
  String get tnRuleNoWalls =>
      'Geen muren: je slang komt aan de andere kant van het scherm terug';

  @override
  String get tnRulePowerUps => 'Elke 5 seconden verschijnt er een power-up';

  @override
  String get tnRulePerfect => 'Bij elke botsing is het potje meteen voorbij';

  @override
  String get tnRuleClassic => 'De gewone slangenregels gelden';

  @override
  String get tnJoinSuccess => 'Je doet mee aan het toernooi!';

  @override
  String get tnJoinFailed => 'Meedoen aan toernooi is mislukt';

  @override
  String get tnJoinError => 'Fout bij meedoen aan toernooi';

  @override
  String get tnTierBronze => 'Brons';

  @override
  String get tnTierSilver => 'Zilver';

  @override
  String get tnTierGold => 'Goud';

  @override
  String get tnEntryRequired => 'Ticket nodig';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Je hebt een ticket voor $tier nodig om mee te doen aan dit toernooi.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Jouw tickets $tier: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Met Pro doe je onbeperkt mee aan toernooien.';

  @override
  String get tnFreeBronzeAdded => '🎉 Gratis bronzen ticket ontvangen!';

  @override
  String get tnFreeEntryAd => 'Gratis ticket (reclame)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Koop ticket $tier - $price';
  }

  @override
  String get acLocked => 'Op slot';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% klaar';
  }

  @override
  String get acEmpty => 'Hier geen prestaties';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Recent';

  @override
  String get rpBest => 'Beste';

  @override
  String get rpCrashes => 'Crashes';

  @override
  String get rpLoading => 'Replays laden...';

  @override
  String get rpNoRecent => 'Geen recente replays';

  @override
  String get rpNoBest => 'Geen replays van topscores';

  @override
  String get rpNoCrashes => 'Geen replays van crashes';

  @override
  String get rpEmptySub => 'Speel een paar potjes en je replays komen hier!';

  @override
  String get rpScore => 'Score';

  @override
  String get rpDuration => 'Duur';

  @override
  String get rpFood => 'Eten';

  @override
  String get rpFrames => 'Frames';

  @override
  String get rpMaxLength => 'Grootste lengte';

  @override
  String get rpWatch => 'Bekijk';

  @override
  String get rpYesterday => 'Gisteren';

  @override
  String get rpDeleteTitle => 'Replay verwijderen';

  @override
  String rpDeleteBody(Object date) {
    return 'Replay van $date verwijderen?';
  }

  @override
  String get rpDelete => 'Verwijder';

  @override
  String get rpDeleted => 'Replay verwijderd';

  @override
  String get rpDeleteFailed => 'Replay verwijderen is mislukt';

  @override
  String get lbWeeklySub =>
      'Op volgorde van je beste potje deze week (reset op zondag)';

  @override
  String get lbLoadingGlobal => 'Wereldranglijst laden...';

  @override
  String get lbLoadingWeekly => 'Weekranglijst laden...';

  @override
  String get lbNoScores => 'Nog geen scores';

  @override
  String get lbNoWeekly => 'Nog geen scores deze week';

  @override
  String get lbPlayThisWeek => 'Speel deze week en je staat hier ook!';

  @override
  String get lbAnonymous => 'Anoniem';

  @override
  String get lbPts => 'ptn';

  @override
  String bpClaimedToast(Object name) {
    return '$name binnen!';
  }

  @override
  String get bpLoading => 'Battle Pass laden...';

  @override
  String get bpXpEarned => '+50 Battle Pass-XP verdiend!';

  @override
  String bpHoursLeft(Object hours) {
    return 'nog $hours u';
  }

  @override
  String get bpSeasonCompleteUpper => 'SEIZOEN VOLTOOID';

  @override
  String get bpSeasonCosmicSerpent => 'Seizoen van de Kosmische Slang';

  @override
  String get bpUnlockedEverything =>
      'Je hebt alle tiers van dit seizoen ontgrendeld.';

  @override
  String bpTierN(Object tier) {
    return 'Tier $tier';
  }

  @override
  String get bpUnlockWithPro => 'ONTGRENDEL MET PRO';

  @override
  String get bpAvailableNow => 'NU BESCHIKBAAR';

  @override
  String bpTierAbbrev(Object tier) {
    return 'T$tier';
  }

  @override
  String get bpClaim => 'CLAIM';

  @override
  String get bpPremiumWaiting => 'Er wachten premiumbeloningen op je';

  @override
  String get bpSubscribeToClaim => 'Neem Pro om ze te claimen.';

  @override
  String get bpHideTiers => 'Verberg tiers';

  @override
  String bpViewAllTiers(Object count) {
    return 'Bekijk alle $count tiers';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'TIER $tier';
  }

  @override
  String get bpUnlocked => 'Ontgrendeld';

  @override
  String bpReachTier(Object tier) {
    return 'Haal tier $tier om dit te ontgrendelen';
  }

  @override
  String get bpBetweenSeasons => 'Tussen twee seizoenen';

  @override
  String get bpNoSeasonBody =>
      'Er loopt nu geen Battle Pass — het volgende seizoen start vanzelf. Kom snel weer kijken.';

  @override
  String get bpCheckNewSeason => 'Check op nieuw seizoen';

  @override
  String get pbActiveSub => 'Je hebt toegang tot alle premiumfuncties';

  @override
  String get pbYourPlan => 'Je abonnement';

  @override
  String get pbPlanMonthly => 'Per maand';

  @override
  String get pbPlanYearly => 'Per jaar';

  @override
  String pbRenewsOn(Object date) {
    return 'Verlengt op $date';
  }

  @override
  String get pbSwitchToYearly => 'Naar per jaar';

  @override
  String get pbSwitchToMonthly => 'Naar per maand';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Gaat vandaag in. De rest van deze maand wordt verrekend en een jaar kost minder dan 12 maanden.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Gaat in als je betaalde jaar afloopt. Vandaag wordt niets afgeschreven.';

  @override
  String get pbManageSubscription => 'Abonnement beheren';

  @override
  String get pbManageBlurb => 'Opzeggen of betaling wijzigen in de store';

  @override
  String get pbSwitchedToYearly => 'Je betaalt nu per jaar';

  @override
  String get pbSwitchedToMonthly =>
      'Per maand gaat in als deze periode afloopt';

  @override
  String get pbAllUnlocked => 'Alles hieronder is van jou';

  @override
  String get pbFeatLucky => 'Geluksvogel — vaker speciaal eten';

  @override
  String get pbFeatLuckyDesc =>
      '+50% kans op het zeldzame speciale eten van 50 punten in elk potje';

  @override
  String get pbFeatPowerUps => 'Meer power-ups in het spel';

  @override
  String get pbFeatPowerUpsDesc =>
      '+30% vaker power-ups op het bord tijdens het spelen';

  @override
  String get pbFeatTournament => 'Toernooien';

  @override
  String get pbFeatTournamentDesc =>
      'Doe met Pro gratis mee aan elk toernooi en krijg elke factureringsperiode een ticket voor brons, zilver en goud — die houd je';

  @override
  String get pbNotAvailable => 'Premiumabonnement niet beschikbaar';

  @override
  String get eaTitleSignIn => 'Inloggen met e-mail';

  @override
  String get eaExplainer =>
      'Voeg een e-mailadres en wachtwoord toe aan je account. Dan kun je items kopen, alles herstellen na opnieuw installeren en op elk apparaat inloggen.';

  @override
  String get eaLinkExisting => 'Bestaand koppelen';

  @override
  String get eaSignIn => 'Inloggen';

  @override
  String get eaCreateAccount => 'Account maken';

  @override
  String get eaForgotPassword => 'Wachtwoord vergeten?';

  @override
  String get eaLinkToExisting => 'Koppelen aan bestaand account';

  @override
  String get eaMinChars => 'Minstens 8 tekens';

  @override
  String eaMinCharsN(Object count) {
    return 'Minstens $count tekens';
  }

  @override
  String get eaCreateAndLink => 'Account maken & koppelen';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'Vul je e-mailadres in';

  @override
  String get eaEmailInvalid => 'Vul een geldig adres in';

  @override
  String get eaPassword => 'Wachtwoord';

  @override
  String get eaPasswordRequired => 'Vul je wachtwoord in';

  @override
  String get eaForgotFirst =>
      'Vul eerst hierboven je e-mailadres in en tik dan op Wachtwoord vergeten.';

  @override
  String eaResetSent(Object email) {
    return 'E-mail voor nieuw wachtwoord verstuurd naar $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Dat e-mailadres is niet geldig.';

  @override
  String get eaErrDisabled => 'Dit account is uitgeschakeld.';

  @override
  String get eaErrNoAccount => 'Geen account gevonden met dat e-mailadres.';

  @override
  String get eaErrWrongCreds => 'E-mail of wachtwoord klopt niet.';

  @override
  String get eaErrEmailInUse =>
      'Er is al een account met dat e-mailadres. Probeer in te loggen.';

  @override
  String get eaErrWeakPassword =>
      'Wachtwoord is te zwak. Gebruik minstens 8 tekens.';

  @override
  String get eaErrNotEnabled =>
      'Inloggen met e-mail en wachtwoord staat niet aan. Neem contact op met support.';

  @override
  String get eaErrTooMany =>
      'Te veel pogingen. Wacht een paar minuten en probeer het opnieuw.';

  @override
  String get eaErrNetwork => 'Netwerkfout. Check je verbinding.';

  @override
  String get eaErrAlreadyLinked =>
      'Dit account is al gekoppeld aan een e-mailadres.';

  @override
  String get eaErrRecentLogin =>
      'Log voor de veiligheid opnieuw in voordat je koppelt.';

  @override
  String get eaErrGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get faChooseHow => 'Kies hoe je wilt spelen:';

  @override
  String get faSigningIn => 'Je wordt ingelogd...';

  @override
  String get faSignInEmail => 'Inloggen met e-mail';

  @override
  String get faContinueGuest => 'Doorgaan als gast';

  @override
  String get faReviewNote =>
      'Lees eerst ons Privacybeleid en onze Gebruiksvoorwaarden voordat je doorgaat';

  @override
  String get faAgreeCheckbox =>
      'Ik heb het Privacybeleid en de Gebruiksvoorwaarden gelezen en ga ermee akkoord';

  @override
  String get faContinueToSignIn => 'Verder naar inloggen';

  @override
  String get faAppleFailed =>
      'Inloggen met Apple is mislukt. Probeer het opnieuw.';

  @override
  String get faGoogleFailed =>
      'Inloggen met Google is mislukt. Probeer het opnieuw.';

  @override
  String get faUnexpected =>
      'Er ging onverwacht iets mis. Probeer het opnieuw.';

  @override
  String get faGuestFailed =>
      'Doorgaan als gast is mislukt. Probeer het opnieuw.';

  @override
  String get ldInitializing => 'Snake Classic opstarten...';

  @override
  String get ldStepCore => 'Spel opstarten...';

  @override
  String get ldStepProfile => 'Je spelersprofiel maken...';

  @override
  String get ldStepPrefs => 'Je voorkeuren laden...';

  @override
  String get ldStepCloud => 'Synchroniseren met de cloud...';

  @override
  String get ldStepGameData => 'Spelgegevens laden...';

  @override
  String get ldStepAudio => 'Geluid instellen...';

  @override
  String get ldStepAds => 'Beloningen opwarmen...';

  @override
  String get ldStepSetup => 'Instellingen checken...';

  @override
  String get ldWelcome => 'Welkom!';

  @override
  String get ldReady => 'Klaar om te spelen!';

  @override
  String ldInitFailed(Object error) {
    return 'Opstarten mislukt: $error';
  }

  @override
  String get ldRetrying => 'Opnieuw opstarten...';

  @override
  String get ldInitFailedUpper => 'OPSTARTEN MISLUKT';

  @override
  String get ldRetryUpper => 'PROBEER OPNIEUW';

  @override
  String get pgPreparing => 'ARENA KLAARMAKEN';

  @override
  String get pgTournamentMode => 'TOERNOOI';

  @override
  String get pgDPadControls => 'D-pad';

  @override
  String get pgSwipeControls => 'Vegen';

  @override
  String get pgLevel => 'LEVEL';

  @override
  String get pgBest => 'RECORD';

  @override
  String get pgGames => 'POTJES';

  @override
  String get pgTapToStart => 'TIK ERGENS OM TE BEGINNEN';

  @override
  String get wtWelcomeTitle => 'Welkom bij het spel!';

  @override
  String get wtWelcomeMsg =>
      'Zo speel je Snake Classic. Deze korte uitleg laat je de basis zien.';

  @override
  String get wtHudTitle => 'Spelinfo';

  @override
  String get wtHudMsg =>
      'Bovenaan zie je je score, level en topscore. Volg hoe je het doet terwijl je speelt!';

  @override
  String get wtControlsTitle => 'Sturen';

  @override
  String get wtControlsMsg =>
      'Verander van richting door over het bord te vegen, met een D-pad, draaiknoppen of joystick op het scherm, of met de pijltjestoetsen. Kies je stijl bij Instellingen → Besturing of in het pauzemenu.';

  @override
  String get wtPracticeRightTitle => 'Probeer het — ga naar RECHTS';

  @override
  String get wtPracticeRightMsg =>
      'Ga naar rechts om verder te gaan. Vegen, D-pad of pijltjestoetsen: alles werkt.';

  @override
  String get wtPracticeUpTitle => 'Goed zo — en nu OMHOOG';

  @override
  String get wtPracticeUpMsg => 'Ga omhoog om verder te gaan.';

  @override
  String get wtFoodTitle => 'Eet en groei';

  @override
  String get wtFoodMsg =>
      'Stuur je slang naar het eten op het bord. Van elk hapje wordt je slang langer!';

  @override
  String get wtComboTitle => 'Bouw een combo op';

  @override
  String get wtComboMsg =>
      'Eet door zonder te crashen en bouw een combo op. Bij 5 happen krijg je 1,5×, bij 10 krijg je 2× en bij 20 krijg je 3×. Het vuurtje bij je score wordt steeds heter.';

  @override
  String get wtPowerUpsTitle => 'Power-ups';

  @override
  String get wtPowerUpsMsg =>
      'Af en toe verschijnt er een fonkelend icoon — eet het op om het te activeren. De ring eromheen loopt leeg terwijl het effect afloopt. Pauzeer je, dan staat de timer stil.';

  @override
  String get wtWallsTitle => 'Pas op de muren!';

  @override
  String get wtWallsMsg =>
      'Raak de randen van het bord niet - bots je tegen een muur, dan is het game over!';

  @override
  String get wtSelfTitle => 'Raak jezelf niet!';

  @override
  String get wtSelfMsg =>
      'Je slang wordt steeds langer. Pas op dat je niet tegen je eigen lijf botst!';

  @override
  String get wtPauseTitle => 'Pauzeer wanneer je wilt';

  @override
  String get wtPauseMsg =>
      'Tik op het pauze-icoon om je potje stil te zetten. Daar kun je verdergaan, opnieuw beginnen, de spelgids openen, deze uitleg herhalen, je besturing wisselen of Per vakje bewegen aanzetten.';

  @override
  String get wtReadyTitle => 'Je kunt beginnen!';

  @override
  String get wtReadyMsg =>
      'Succes! In de spelgids in het pauzemenu lees je alles over combo\'s, power-ups, modi en crashes. In je profiel zie je welke prestaties je ontgrendelt.';

  @override
  String get wtStartPlaying => 'Begin met spelen!';

  @override
  String get wtSkipTutorial => 'Uitleg overslaan';

  @override
  String get wtSwipeRightUpper => 'GA NAAR RECHTS';

  @override
  String get wtSwipeLeftUpper => 'GA NAAR LINKS';

  @override
  String get wtSwipeUpUpper => 'GA OMHOOG';

  @override
  String get wtSwipeDownUpper => 'GA OMLAAG';

  @override
  String get wtSwipeAnywhereScreen => 'Vegen, D-pad of pijltjestoetsen';

  @override
  String get wtSwipeAnywhere => 'Jouw beurt!';

  @override
  String get wtGotIt => 'Snap ik!';

  @override
  String get wtNext => 'Volgende';

  @override
  String get wtSkip => 'Overslaan';

  @override
  String get wtWaiting => 'Wachten...';

  @override
  String get hwDailyTitle => 'Daguitdagingen';

  @override
  String get hwDailyMsg =>
      'Voltooi daguitdagingen voor bonusmunten en beloningen. Elke dag nieuwe uitdagingen!';

  @override
  String get hudTournamentBadge => 'TOERNOOI';

  @override
  String get poStore => 'Winkel';

  @override
  String get poSnapOn => 'PER VAK: AAN';

  @override
  String get poSnapOff => 'PER VAK: UIT';

  @override
  String get updateReadyTitle => 'Update staat klaar';

  @override
  String get updateReadyRestart => 'Herstarten';

  @override
  String get poUpdateReady => 'HERSTART OM TE UPDATEN';

  @override
  String get poHowToPlay => 'ZO SPEEL JE';

  @override
  String get poGameGuide => 'SPELGIDS';

  @override
  String get dcTitle => 'Daguitdagingen';

  @override
  String get dcNoChallenges => 'Geen uitdagingen beschikbaar';

  @override
  String get dcAllComplete => 'Alles voltooid!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'Het klassieke slangenspel, opnieuw bedacht.';

  @override
  String get crChipModes => 'Modi';

  @override
  String get crChipAchievements => 'Prestaties';

  @override
  String get crChipDaily => 'Dagelijks';

  @override
  String get crChipLeaderboards => 'Ranglijsten';

  @override
  String get crChipCosmetics => 'Looks';

  @override
  String get crCraftedBy => 'Gemaakt door';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Alle rechten voorbehouden';
  }

  @override
  String get gbSpeedNormal => 'Normaal';

  @override
  String get gbSpeedFast => 'Snel';

  @override
  String get gbSpeedFaster => 'Sneller';

  @override
  String get gbSpeedBlazing => 'Razend';

  @override
  String get gbSpeedInsane => 'Gestoord';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Lengte';

  @override
  String get gbSpeed => 'Snelheid';

  @override
  String get rarityCommon => 'Gewoon';

  @override
  String get rarityRare => 'Zeldzaam';

  @override
  String get rarityEpic => 'Episch';

  @override
  String get rarityLegendary => 'Legende';

  @override
  String get rarityDiamond => 'Diamant';

  @override
  String get achTitleFirstBite => 'Eerste hap';

  @override
  String get achDescFirstBite => 'Scoor je eerste punt';

  @override
  String get achTitleGettingStarted => 'Lekker op gang';

  @override
  String get achDescGettingStarted => 'Scoor 100 punten';

  @override
  String get achTitleHighScorer => 'Puntenpakker';

  @override
  String get achDescHighScorer => 'Scoor 500 punten in één potje';

  @override
  String get achTitleMasterScorer => 'Meesterscoorder';

  @override
  String get achDescMasterScorer => 'Scoor 1000 punten in één potje';

  @override
  String get achTitleLegendaryScorer => 'Legendarische scoorder';

  @override
  String get achDescLegendaryScorer => 'Scoor 2000 punten in één potje';

  @override
  String get achTitleFirstGame => 'Eerste potje';

  @override
  String get achDescFirstGame => 'Speel je eerste potje';

  @override
  String get achTitleRegularPlayer => 'Vaste speler';

  @override
  String get achDescRegularPlayer => 'Speel 10 potjes';

  @override
  String get achTitleDedicatedPlayer => 'Trouwe speler';

  @override
  String get achDescDedicatedPlayer => 'Speel 50 potjes';

  @override
  String get achTitleSnakeEnthusiast => 'Slangenliefhebber';

  @override
  String get achDescSnakeEnthusiast => 'Speel 100 potjes';

  @override
  String get achTitleSnakeAddict => 'Slangenverslaafde';

  @override
  String get achDescSnakeAddict => 'Speel 500 potjes';

  @override
  String get achTitleSurvivor => 'Overlever';

  @override
  String get achDescSurvivor => 'Overleef 60 seconden';

  @override
  String get achTitleEndurance => 'Lange adem';

  @override
  String get achDescEndurance => 'Overleef 2 minuten';

  @override
  String get achTitleMarathon => 'Marathon';

  @override
  String get achDescMarathon => 'Overleef 5 minuten';

  @override
  String get achTitleNoWalls => 'Muurontwijker';

  @override
  String get achDescNoWalls => 'Speel 5 potjes zonder een muur te raken';

  @override
  String get achTitleSpeedster => 'Snelheidsduivel';

  @override
  String get achDescSpeedster => 'Haal level 10 (maximale snelheid)';

  @override
  String get achTitlePerfectionist => 'Perfectionist';

  @override
  String get achDescPerfectionist => 'Speel een potje zonder jezelf te raken';

  @override
  String get achTitleAllFoodTypes => 'Fijnproever';

  @override
  String get achDescAllFoodTypes => 'Eet alle 3 soorten eten in één potje';

  @override
  String get achTitleHalfGrand => 'Vijf mille';

  @override
  String get achDescHalfGrand => 'Scoor 5.000 in één potje';

  @override
  String get achTitleScoreSniper => 'Scherpschutter';

  @override
  String get achDescScoreSniper => 'Scoor 10.000 in één potje';

  @override
  String get achTitleFiveDigitClub => 'Club van vijf cijfers';

  @override
  String get achDescFiveDigitClub => 'Scoor 25.000 in één potje';

  @override
  String get achTitleScoreTycoon => 'Puntenmagnaat';

  @override
  String get achDescScoreTycoon => 'Scoor 50.000 in één potje';

  @override
  String get achTitleScoreGod => 'Scoregod';

  @override
  String get achDescScoreGod => 'Scoor 100.000 in één potje';

  @override
  String get achTitlePointCollector => 'Puntenverzamelaar';

  @override
  String get achDescPointCollector => 'Verzamel in totaal 10.000 punten';

  @override
  String get achTitlePointHoarder => 'Puntenhamsteraar';

  @override
  String get achDescPointHoarder => 'Verzamel in totaal 100.000 punten';

  @override
  String get achTitleHalfMillionClub => 'Club van half miljoen';

  @override
  String get achDescHalfMillionClub => 'Verzamel in totaal 500.000 punten';

  @override
  String get achTitlePointMillionaire => 'Puntenmiljonair';

  @override
  String get achDescPointMillionaire => 'Verzamel in totaal 1.000.000 punten';

  @override
  String get achTitleDecamillionaire => 'Multimiljonair';

  @override
  String get achDescDecamillionaire => 'Verzamel in totaal 10.000.000 punten';

  @override
  String get achTitleSnakeVeteran => 'Slangenveteraan';

  @override
  String get achDescSnakeVeteran => 'Speel 1.000 potjes';

  @override
  String get achTitleSnakeLegend => 'Slangenlegende';

  @override
  String get achDescSnakeLegend => 'Speel 5.000 potjes';

  @override
  String get achTitleIronWill => 'IJzeren wil';

  @override
  String get achDescIronWill => 'Overleef 10 minuten in één potje';

  @override
  String get achTitleEternalSnake => 'Eeuwige slang';

  @override
  String get achDescEternalSnake => 'Overleef 20 minuten in één potje';

  @override
  String get achTitleTimeLord => 'Heer van de tijd';

  @override
  String get achDescTimeLord => 'Overleef 30 minuten in één potje';

  @override
  String get achTitleFirstBiteSnack => 'Tussendoortje';

  @override
  String get achDescFirstBiteSnack => 'Eet 5 hapjes in één potje';

  @override
  String get achTitleHungrySnake => 'Hongerige slang';

  @override
  String get achDescHungrySnake => 'Eet 20 hapjes in één potje';

  @override
  String get achTitleFamished => 'Uitgehongerd';

  @override
  String get achDescFamished => 'Eet 50 hapjes in één potje';

  @override
  String get achTitleRavenous => 'Vreetzak';

  @override
  String get achDescRavenous => 'Eet 100 hapjes in één potje';

  @override
  String get achTitleInsatiable => 'Bodemloos';

  @override
  String get achDescInsatiable => 'Eet 200 hapjes in één potje';

  @override
  String get achTitleBlackHoleStomach => 'Maag als een zwart gat';

  @override
  String get achDescBlackHoleStomach => 'Eet 500 hapjes in één potje';

  @override
  String get achTitleFoodieApprentice => 'Foodie in opleiding';

  @override
  String get achDescFoodieApprentice => 'Eet in totaal 100 hapjes';

  @override
  String get achTitleFoodiePro => 'Topfoodie';

  @override
  String get achDescFoodiePro => 'Eet in totaal 1.000 hapjes';

  @override
  String get achTitleFoodieMaster => 'Meesterfoodie';

  @override
  String get achDescFoodieMaster => 'Eet in totaal 10.000 hapjes';

  @override
  String get achTitleFoodieGod => 'Foodiegod';

  @override
  String get achDescFoodieGod => 'Eet in totaal 50.000 hapjes';

  @override
  String get achTitleQuickPlayer => 'Snelle speler';

  @override
  String get achDescQuickPlayer => 'Speel in totaal 1 uur';

  @override
  String get achTitleEngagedPlayer => 'Betrokken speler';

  @override
  String get achDescEngagedPlayer => 'Speel in totaal 10 uur';

  @override
  String get achTitleHardcorePlayer => 'Hardcore speler';

  @override
  String get achDescHardcorePlayer => 'Speel in totaal 50 uur';

  @override
  String get achTitleSnakeObsessed => 'Bezeten van slangen';

  @override
  String get achDescSnakeObsessed => 'Speel in totaal 100 uur';

  @override
  String get achTitleTouchGrass => 'Frisse neus';

  @override
  String get achDescTouchGrass =>
      'Speel in totaal 250 uur — misschien eens naar buiten?';

  @override
  String get achTitleLevel5 => 'Leerling';

  @override
  String get achDescLevel5 => 'Haal level 5';

  @override
  String get achTitleLevel10 => 'Gezel';

  @override
  String get achDescLevel10 => 'Haal level 10';

  @override
  String get achTitleLevel25 => 'Expert';

  @override
  String get achDescLevel25 => 'Haal level 25';

  @override
  String get achTitleLevel50 => 'Meester';

  @override
  String get achDescLevel50 => 'Haal level 50';

  @override
  String get achTitleLevel100 => 'Grootmeester';

  @override
  String get achDescLevel100 => 'Haal level 100';

  @override
  String get achTitleClassicInitiate => 'Klassieke starter';

  @override
  String get achDescClassicInitiate => 'Speel 10 potjes in Klassiek';

  @override
  String get achTitleClassicVeteran => 'Klassieke veteraan';

  @override
  String get achDescClassicVeteran => 'Speel 100 potjes in Klassiek';

  @override
  String get achTitleClassic1000 => 'Kenner van klassiek';

  @override
  String get achDescClassic1000 => 'Scoor 1.000 in Klassiek';

  @override
  String get achTitleClassic5000 => 'Klassieke maestro';

  @override
  String get achDescClassic5000 => 'Scoor 5.000 in Klassiek';

  @override
  String get achTitleZenInitiate => 'Zenstarter';

  @override
  String get achDescZenInitiate => 'Speel 10 potjes in Zenmodus';

  @override
  String get achTitleZenGarden => 'Zentuin';

  @override
  String get achDescZenGarden => 'Scoor 500 in Zenmodus';

  @override
  String get achTitleZenMaster => 'Zenmeester';

  @override
  String get achDescZenMaster => 'Scoor 5.000 in Zenmodus';

  @override
  String get achTitleSpeedInitiate => 'Plankgas';

  @override
  String get achDescSpeedInitiate => 'Speel 10 potjes in Snelheidsproef';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Scoor 500 in Snelheidsproef';

  @override
  String get achTitleLightning => 'Bliksem';

  @override
  String get achDescLightning => 'Scoor 2.000 in Snelheidsproef';

  @override
  String get achTitleMultifoodInitiate => 'Luilekkerland';

  @override
  String get achDescMultifoodInitiate => 'Speel 10 potjes in Volop eten';

  @override
  String get achTitleBuffet => 'Buffet';

  @override
  String get achDescBuffet => 'Scoor 1.000 in Volop eten';

  @override
  String get achTitleSmorgasbord => 'Feestmaal';

  @override
  String get achDescSmorgasbord => 'Scoor 5.000 in Volop eten';

  @override
  String get achTitleSurvivalInitiate => 'Beginnende overlever';

  @override
  String get achDescSurvivalInitiate => 'Speel 10 potjes in Overleven';

  @override
  String get achTitleSurvivalPro => 'Topoverlever';

  @override
  String get achDescSurvivalPro => 'Houd het 5 minuten vol in Overleven';

  @override
  String get achTitleLastSnakeStanding => 'De laatste slang';

  @override
  String get achDescLastSnakeStanding => 'Scoor 2.500 in Overleven';

  @override
  String get achTitleTimeattackInitiate => 'Tijdrijder';

  @override
  String get achDescTimeattackInitiate => 'Speel 10 potjes in Tijdrit';

  @override
  String get achTitleBeatTheClock => 'De klok verslagen';

  @override
  String get achDescBeatTheClock => 'Houd de volle 3 minuten van Tijdrit vol';

  @override
  String get achTitleTimeattackMaster => 'Tijdritmeester';

  @override
  String get achDescTimeattackMaster => 'Scoor 3.000 in Tijdrit';

  @override
  String get achTitleComboStarter => 'Combostarter';

  @override
  String get achDescComboStarter => 'Haal een 5x-combo in één potje';

  @override
  String get achTitleComboMaster => 'Combomeester';

  @override
  String get achDescComboMaster => 'Haal een 10x-combo in één potje';

  @override
  String get achTitleComboPro => 'Combotopper';

  @override
  String get achDescComboPro => 'Haal een 20x-combo in één potje';

  @override
  String get achTitleComboGod => 'Combogod';

  @override
  String get achDescComboGod => 'Haal een 50x-combo in één potje';

  @override
  String get achTitleComboLegend => 'Combolegende';

  @override
  String get achDescComboLegend => 'Haal een 100x-combo in één potje';

  @override
  String get achTitleGrowingSnake => 'Groeiende slang';

  @override
  String get achDescGrowingSnake => 'Laat je slang groeien tot lengte 20';

  @override
  String get achTitleBigSnake => 'Grote slang';

  @override
  String get achDescBigSnake => 'Laat je slang groeien tot lengte 50';

  @override
  String get achTitleHugeSnake => 'Enorme slang';

  @override
  String get achDescHugeSnake => 'Laat je slang groeien tot lengte 100';

  @override
  String get achTitleMassiveSnake => 'Gigantische slang';

  @override
  String get achDescMassiveSnake => 'Laat je slang groeien tot lengte 200';

  @override
  String get achTitleAnaconda => 'Anaconda';

  @override
  String get achDescAnaconda => 'Laat je slang groeien tot lengte 500';

  @override
  String get achTitleFirstPowerUp => 'Power-up!';

  @override
  String get achDescFirstPowerUp => 'Pak je eerste power-up';

  @override
  String get achTitlePowerPlayer => 'Powerspeler';

  @override
  String get achDescPowerPlayer => 'Pak in totaal 10 power-ups';

  @override
  String get achTitlePowerHungry => 'Machtsbelust';

  @override
  String get achDescPowerHungry => 'Pak in totaal 50 power-ups';

  @override
  String get achTitlePowerAddict => 'Powerverslaafde';

  @override
  String get achDescPowerAddict => 'Pak in totaal 200 power-ups';

  @override
  String get achTitlePowerMaster => 'Powermeester';

  @override
  String get achDescPowerMaster => 'Pak in totaal 1.000 power-ups';

  @override
  String get achTitleVarietyPack => 'Van alles wat';

  @override
  String get achDescVarietyPack =>
      'Pak elk van de 4 soorten power-ups minstens één keer';

  @override
  String get achTitleSpeedDemon => 'Wegpiraat';

  @override
  String get achDescSpeedDemon => 'Pak 25 keer Snelheidsboost';

  @override
  String get achTitleImmortalStreak => 'Onsterfelijke reeks';

  @override
  String get achDescImmortalStreak => 'Pak 25 keer Onkwetsbaarheid';

  @override
  String get achTitleSpecialDiet => 'Speciaal dieet';

  @override
  String get achDescSpecialDiet => 'Eet in totaal 50 speciale hapjes';

  @override
  String get achTitleBonusHunter => 'Bonusjager';

  @override
  String get achDescBonusHunter => 'Eet in totaal 100 bonushapjes';

  @override
  String get achTitleUntouchable5 => 'Ongrijpbaar';

  @override
  String get achDescUntouchable5 =>
      'Speel 5 perfecte potjes (geen botsing, 30s+)';

  @override
  String get achTitleUntouchable20 => 'Vlekkeloos';

  @override
  String get achDescUntouchable20 => 'Speel 20 perfecte potjes';

  @override
  String get achTitleUntouchable50 => 'Ongrijpbare legende';

  @override
  String get achDescUntouchable50 => 'Speel 50 perfecte potjes';

  @override
  String get achTitleHotStreak => 'Goed op dreef';

  @override
  String get achDescHotStreak => '5 potjes op rij met punten en minstens 30s';

  @override
  String get achTitleOnFire => 'In vuur';

  @override
  String get achDescOnFire => 'Reeks van 10 potjes (elk 30s+)';

  @override
  String get achTitleUnstoppable => 'Niet te stoppen';

  @override
  String get achDescUnstoppable => 'Reeks van 25 potjes (elk 30s+)';

  @override
  String get achTitleDailyThree => 'Dagelijkse speler';

  @override
  String get achDescDailyThree => 'Speel 3 dagen op rij';

  @override
  String get achTitleWeekWarrior => 'Weekstrijder';

  @override
  String get achDescWeekWarrior => 'Speel 7 dagen op rij';

  @override
  String get achTitleVelocity => 'Vaart';

  @override
  String get achDescVelocity => 'Haal level 15 in één potje';

  @override
  String get achTitleMachSpeed => 'Machsnelheid';

  @override
  String get achDescMachSpeed => 'Haal level 20 in één potje';

  @override
  String get achTitleCosmicSnake => 'Kosmische slang';

  @override
  String get achDescCosmicSnake => 'Haal level 25 in één potje';

  @override
  String get achTitleModeExplorer => 'Modusverkenner';

  @override
  String get achDescModeExplorer =>
      'Speel minstens één potje in 3 verschillende modi';

  @override
  String get achTitleAllModePlayer => 'Van alle markten thuis';

  @override
  String get achDescAllModePlayer =>
      'Speel minstens één potje in elke modus (8 modi)';

  @override
  String get achTitleNightOwl => 'Nachtuil';

  @override
  String get achDescNightOwl => 'Speel een potje uit tussen 0.00 en 5.00 uur';

  @override
  String get achTitleEarlyBird => 'Vroege vogel';

  @override
  String get achDescEarlyBird => 'Speel een potje uit tussen 5.00 en 8.00 uur';

  @override
  String get achTitleWeekendWarrior => 'Weekendstrijder';

  @override
  String get achDescWeekendWarrior => 'Speel 10 potjes in het weekend';

  @override
  String get ppuMegaSpeedBoost => 'Megasnelheidsboost';

  @override
  String get ppuMegaInvincibility => 'Megaonkwetsbaarheid';

  @override
  String get ppuMegaScoreMultiplier => 'Megascorevermenigvuldiger';

  @override
  String get ppuMegaSlowMotion => 'Mega slow motion';

  @override
  String get ppuTeleport => 'Teleport';

  @override
  String get ppuSizeReducer => 'Krimper';

  @override
  String get ppuScoreShield => 'Scoreschild';

  @override
  String get ppuComboMultiplier => 'Combovermenigvuldiger';

  @override
  String get ppuTimeWarp => 'Tijdsprong';

  @override
  String get ppuMagneticFood => 'Magnetisch eten';

  @override
  String get ppuGhostMode => 'Spookmodus';

  @override
  String get ppuDoubleTrouble => 'Dubbel feest';

  @override
  String get ppuLuckyCharm => 'Geluksbrenger';

  @override
  String get ppuPowerSurge => 'Powerstoot';

  @override
  String get bundleMegaPack => 'Megapowerpakket';

  @override
  String get bundleMegaPackDesc =>
      'Sterkere versies van de klassieke power-ups';

  @override
  String get skinClassic => 'Klassiek';

  @override
  String get skinGolden => 'Gouden slang';

  @override
  String get skinRainbow => 'Regenboogslang';

  @override
  String get skinGalaxy => 'Melkwegslang';

  @override
  String get skinDragon => 'Drakenslang';

  @override
  String get skinElectric => 'Elektrische slang';

  @override
  String get skinFire => 'Vuurslang';

  @override
  String get skinIce => 'IJsslang';

  @override
  String get skinShadow => 'Schaduwslang';

  @override
  String get skinNeon => 'Neonslang';

  @override
  String get skinCrystal => 'Kristalslang';

  @override
  String get skinCosmic => 'Kosmische slang';

  @override
  String get skinClassicDesc => 'De originele look van de slang';

  @override
  String get skinGoldenDesc =>
      'Blinkende gouden slang die bij elke beweging schittert';

  @override
  String get skinRainbowDesc =>
      'Een bonte slang in alle kleuren van de regenboog';

  @override
  String get skinGalaxyDesc => 'Kosmische slang met een sterrenpatroon';

  @override
  String get skinDragonDesc =>
      'Woeste slang met drakenschubben en mystieke krachten';

  @override
  String get skinElectricDesc => 'Knettert van de elektriciteit';

  @override
  String get skinFireDesc => 'Brandt fel met vurige patronen';

  @override
  String get skinIceDesc => 'Bevroren schoonheid met kristaleffecten';

  @override
  String get skinShadowDesc => 'Donkere en mysterieuze schaduwslang';

  @override
  String get skinNeonDesc => 'Gloeit in cyberpunk-neonlicht';

  @override
  String get skinCrystalDesc =>
      'Doorschijnende kristalslang die het licht breekt';

  @override
  String get skinCosmicDesc => 'Slang van sterrenstof en kosmische materie';

  @override
  String get trailNone => 'Geen spoor';

  @override
  String get trailParticle => 'Deeltjesspoor';

  @override
  String get trailGlow => 'Gloedspoor';

  @override
  String get trailRainbow => 'Regenboogspoor';

  @override
  String get trailFire => 'Vuurspoor';

  @override
  String get trailElectric => 'Elektrisch spoor';

  @override
  String get trailStar => 'Sterrenspoor';

  @override
  String get trailCosmic => 'Kosmisch spoor';

  @override
  String get trailNeon => 'Neonspoor';

  @override
  String get trailShadow => 'Schaduwspoor';

  @override
  String get trailCrystal => 'Kristalspoor';

  @override
  String get trailDragon => 'Drakenspoor';

  @override
  String get trailNoneDesc => 'Alleen de slang, zonder spooreffect';

  @override
  String get trailParticleDesc =>
      'Laat een spoor van fonkelende deeltjes achter';

  @override
  String get trailGlowDesc => 'Gloeiend spoor dat achter de slang vervaagt';

  @override
  String get trailRainbowDesc => 'Een spoor in regenboogkleuren';

  @override
  String get trailFireDesc => 'Laaiend vuurspoor met gloeiende vonken';

  @override
  String get trailElectricDesc =>
      'Knetterend elektrisch spoor met bliksemflitsen';

  @override
  String get trailStarDesc => 'Twinkelende sterren volgen de weg van de slang';

  @override
  String get trailCosmicDesc => 'Kosmisch stof en nevels';

  @override
  String get trailNeonDesc => 'Felle neongloed in cyberpunkstijl';

  @override
  String get trailShadowDesc => 'Donker schaduwspoor met rookeffecten';

  @override
  String get trailCrystalDesc => 'Kristalscherven die langzaam vervagen';

  @override
  String get trailDragonDesc => 'Mystiek spoor van drakenadem';

  @override
  String get coinPackSmall => 'Starterspakket';

  @override
  String get coinPackMedium => 'Voordeelpakket';

  @override
  String get coinPackLarge => 'Premiumpakket';

  @override
  String get coinPackMega => 'Ultiem pakket';

  @override
  String coinsAmount(Object coins) {
    return '$coins munten';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonus';
  }

  @override
  String get boardSmall => 'Klein';

  @override
  String get boardClassic => 'Klassiek';

  @override
  String get boardLarge => 'Groot';

  @override
  String get boardHuge => 'Enorm';

  @override
  String get boardEpic => 'Episch';

  @override
  String get boardMassive => 'Gigantisch';

  @override
  String get boardUltimate => 'Ultiem';

  @override
  String get boardSmallDesc => 'Snelle potjes, weinig ruimte';

  @override
  String get boardClassicDesc => 'De originele slangenervaring';

  @override
  String get boardLargeDesc => 'Meer ruimte om te groeien';

  @override
  String get boardHugeDesc => 'Volop ruimte en uitdaging';

  @override
  String get boardEpicDesc => 'Een groot bord voor ervaren spelers';

  @override
  String get boardMassiveDesc => 'Reusachtig bord voor epische potjes';

  @override
  String get boardUltimateDesc => 'Het grootste bord dat er is';

  @override
  String get crashLabelSkip => 'Overslaan';

  @override
  String get crashLabelUntilTap => 'Tot je tikt';

  @override
  String get tgmClassic => 'Klassiek';

  @override
  String get tgmSpeedRun => 'Snelheidsrace';

  @override
  String get tgmSurvival => 'Overleven';

  @override
  String get tgmNoWalls => 'Geen muren';

  @override
  String get tgmPowerUpMadness => 'Power-upgekte';

  @override
  String get tgmPerfectGame => 'Perfect potje';

  @override
  String get tgmClassicDesc => 'De gewone slangenregels';

  @override
  String get tgmSpeedRunDesc => 'Het tempo stijgt razendsnel';

  @override
  String get tgmSurvivalDesc => 'Houd het zo lang mogelijk vol';

  @override
  String get tgmNoWallsDesc => 'Je slang komt aan de andere kant terug';

  @override
  String get tgmPowerUpMadnessDesc => 'Heel vaak power-ups op het bord';

  @override
  String get tgmPerfectGameDesc =>
      'Geen fouten - één botsing en het is voorbij';

  @override
  String get ttDaily => 'Daguitdaging';

  @override
  String get ttWeekly => 'Weektoernooi';

  @override
  String get ttSpecial => 'Speciaal event';

  @override
  String get tsUpcoming => 'Binnenkort';

  @override
  String get tsActive => 'Actief';

  @override
  String get tsEnded => 'Voorbij';

  @override
  String get cdEasy => 'Simpel';

  @override
  String get cdMedium => 'Middel';

  @override
  String get cdHard => 'Moeilijk';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Speelt nu';

  @override
  String get bprXpBoost => 'XP-boost';

  @override
  String get bprCoins => 'Munten';

  @override
  String get bprTheme => 'Thema';

  @override
  String get bprSkin => 'Slangenskin';

  @override
  String get bprTrail => 'Spooreffect';

  @override
  String get bprPowerUp => 'Power-up';

  @override
  String get bprTournamentEntry => 'Toernooiticket';

  @override
  String get bprTitle => 'Spelerstitel';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Speciale beloning';

  @override
  String get bprnStarDust => 'Sterrenstof';

  @override
  String get bprnEnergyPack => 'Energiepakket';

  @override
  String get bprnBronzeEntry => 'Bronzen ticket';

  @override
  String get bprnSilverEntry => 'Zilveren ticket';

  @override
  String get bprnStargazer => 'Sterrenkijker';

  @override
  String get bprnVoyager => 'Reiziger';

  @override
  String get bprnNebulaTheme => 'Nevelthema';

  @override
  String get bprnStardustTrail => 'Sterrenstofspoor';

  @override
  String get bprnLegendaryCrate => 'Legendarische kist';

  @override
  String get bprnMegaXp => 'Mega-XP';

  @override
  String get bprnCosmicCharge => 'Kosmische lading';

  @override
  String get bprnNovaBurst => 'Novaknal';

  @override
  String get bprnGalaxySkin => 'Melkwegskin';

  @override
  String get bprnCrystalSerpent => 'Kristalslang';

  @override
  String get bprnPlasmaWake => 'Plasmaspoor';

  @override
  String get bprnCosmicAura => 'Kosmische aura';

  @override
  String get bprnCyberpunkTheme => 'Cyberpunkthema';

  @override
  String get bprnCrystalTheme => 'Kristalthema';

  @override
  String get bprnSeasonTrophy => 'Seizoenstrofee';

  @override
  String get bprnCosmicCrown => 'Kosmische kroon';

  @override
  String get bprnCosmicLegend => 'Kosmische legende';

  @override
  String get bprnStarCommander => 'Sterrencommandant';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity munten';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Gratis beloning: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Exclusieve premiumbeloning: $type';
  }

  @override
  String get insHowToPlay => 'ZO SPEEL JE';

  @override
  String get insObjective => 'DOEL';

  @override
  String get insObjectiveBody =>
      'Eet en groei. Een muur of je eigen lijf maakt een eind aan je potje, en hoe langer je het volhoudt, hoe sneller de slang gaat.';

  @override
  String get insControls => 'BESTURING';

  @override
  String get insSwipeUp => 'Veeg omhoog ↑';

  @override
  String get insSwipeUpDesc => 'Slang gaat omhoog';

  @override
  String get insSwipeDown => 'Veeg omlaag ↓';

  @override
  String get insSwipeDownDesc => 'Slang gaat omlaag';

  @override
  String get insSwipeLeft => 'Veeg naar links ←';

  @override
  String get insSwipeLeftDesc => 'Slang gaat naar links';

  @override
  String get insSwipeRight => 'Veeg naar rechts →';

  @override
  String get insSwipeRightDesc => 'Slang gaat naar rechts';

  @override
  String get insArrowKeys => 'Pijltjestoetsen';

  @override
  String get insArrowKeysDesc => 'Verander van richting';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Verander van richting';

  @override
  String get insSpacebar => 'Spatiebalk';

  @override
  String get insSpacebarDesc => 'Pauzeren/verder spelen';

  @override
  String get insFoodTypes => 'SOORTEN ETEN';

  @override
  String get insNormalFood => 'Gewoon eten';

  @override
  String get insBonusFood => 'Bonuseten';

  @override
  String get insSpecialFood => 'Speciaal eten';

  @override
  String get insRules => 'REGELS';

  @override
  String get insRule1 => 'Eet om te groeien en punten te scoren.';

  @override
  String get insRule2 =>
      'De slang gaat sneller als hij groeit en als je een level stijgt.';

  @override
  String get insRule3 =>
      'Raak je een muur of je eigen lijf, dan is je potje voorbij.';

  @override
  String get insRule4 => 'Niet omkeren: de slang kan niet terug in zichzelf.';

  @override
  String get insRule5 =>
      'Gecrasht? Met VERDER op het game-overscherm ga je door: bekijk een korte reclame of betaal munten voordat de tijd om is.';

  @override
  String get insProTips => 'TOPTIPS';

  @override
  String get insTip1 =>
      'Blijf in het begin langs de randen en houd het midden vrij.';

  @override
  String get insTip2 => 'Denk twee bochten vooruit, niet één.';

  @override
  String get insTip3 => 'Gebruik Slow motion om uit krappe hoekjes te komen.';

  @override
  String get insTip4 => 'Hap snel door: een ×3-combo verdrievoudigt elk hapje.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins munten en $xp XP geclaimd!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins munten geclaimd!';
  }

  @override
  String get dchWatchTo2x => 'KIJK VOOR 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Verdubbeld! +$coins bonusmunten!';
  }

  @override
  String get dchAllCompleteTitle => 'Alle uitdagingen voltooid!';

  @override
  String get dchBonusClaimed => 'Bonusbeloning geclaimd';

  @override
  String get dchBonusPending => 'Bonusbeloning wacht — claim een uitdaging';

  @override
  String get dchCheckBack => 'Kom later terug voor nieuwe daguitdagingen!';

  @override
  String get dchAbout => 'Over daguitdagingen';

  @override
  String get dchAbout1 => 'Elke nacht om 0.00 uur nieuwe uitdagingen';

  @override
  String get dchAbout2 => 'Voltooi uitdagingen en verdien munten';

  @override
  String get dchAbout3 => 'Verdien XP en stijg een level met je profiel';

  @override
  String get dchAbout4 => 'Voltooi ze alle 3 voor een bonusbeloning!';

  @override
  String get dchAllBonusTitle => 'Bonus voor alles';

  @override
  String get dchAllBonusDesc => 'Vandaag alle daguitdagingen voltooid.';

  @override
  String get wqNoQuests => 'Nog geen weekmissies — kom maandag terug';

  @override
  String get wqTitle => 'Weekmissies';

  @override
  String get rvNotFound => 'Replay niet gevonden';

  @override
  String get rvLoadFailed => 'Replay laden is mislukt';

  @override
  String get rvLoadingTitle => 'Replay laden...';

  @override
  String get rvLoading => 'Replay laden...';

  @override
  String get rvGoBack => 'Terug';

  @override
  String get rvScore => 'Score';

  @override
  String get rvLevel => 'Level';

  @override
  String get rvFrame => 'Frame';

  @override
  String get rvTime => 'Tijd';

  @override
  String get rvNoFrameData => 'Geen beelden';

  @override
  String get rvSpeedLabel => 'Snelheid: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Gegeten: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Power-up gepakt: $type';
  }

  @override
  String get unEmpty => 'Vul een gebruikersnaam in';

  @override
  String get unSetFailed => 'Gebruikersnaam instellen is mislukt';

  @override
  String get unPickTitle => 'Kies je gebruikersnaam';

  @override
  String get unPickBody =>
      'Zo sta je straks op de ranglijst. We hebben er alvast één gekozen — houd hem of verander hem.';

  @override
  String get unLabel => 'Gebruikersnaam';

  @override
  String get unSaving => 'OPSLAAN...';

  @override
  String get unContinue => 'DOORGAAN';

  @override
  String get unChangeAnytime => 'Je kunt dit altijd wijzigen bij Instellingen.';

  @override
  String unMinLength(Object min) {
    return 'Je gebruikersnaam moet minstens $min tekens lang zijn';
  }

  @override
  String unMaxLength(Object max) {
    return 'Je gebruikersnaam mag niet langer zijn dan $max tekens';
  }

  @override
  String get unPattern =>
      'Een gebruikersnaam begint met een letter en bevat alleen letters, cijfers en underscores';

  @override
  String get unReserved =>
      'Deze gebruikersnaam is gereserveerd en kun je niet gebruiken';

  @override
  String get unTaken => 'Deze gebruikersnaam is al bezet';

  @override
  String get unUpdateFailed => 'Gebruikersnaam wijzigen is mislukt';

  @override
  String pcVersionLine(Object version) {
    return 'Versie $version · lees en accepteer om verder te gaan';
  }

  @override
  String get pcTabPrivacy => 'Privacybeleid';

  @override
  String get pcTabTerms => 'Gebruiksvoorwaarden';

  @override
  String get pcAgree =>
      'Ik heb het bijgewerkte Privacybeleid en de bijgewerkte Gebruiksvoorwaarden gelezen en ga akkoord';

  @override
  String get pcContinue => 'Doorgaan';

  @override
  String lgAvailableAt(Object url) {
    return 'Je vindt dit document op $url.';
  }

  @override
  String get lgUnavailable =>
      'Dit document is nu niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get auTitle => 'Maak een account om te kopen';

  @override
  String get auBody =>
      'Als gast kun je spelen en je voortgang op dit apparaat bewaren, maar geen items of abonnement kopen. Koppel een account om aankopen te ontgrendelen — je munten, looks en topscores blijven gewoon van jou.';

  @override
  String get auSignInTitle => 'Bewaar je voortgang';

  @override
  String get auSignInBody =>
      'Koppel een account om je munten, looks en topscores veilig te bewaren en op elk apparaat te spelen. Je raakt niets kwijt van wat je nu hebt.';

  @override
  String get auApple => 'Doorgaan met Apple';

  @override
  String get auAppleSub =>
      'Log in met je Apple ID. Je e-mailadres kan privé blijven.';

  @override
  String get auGoogle => 'Doorgaan met Google';

  @override
  String get auGoogleSub => 'De snelste optie. Log in met je Google-account.';

  @override
  String get auLinked => 'Account gekoppeld. Je kunt nu aankopen doen.';

  @override
  String get auEmail => 'Maak een e-mailaccount';

  @override
  String get auEmailSub =>
      'Gebruik een e-mailadres en een zelfgekozen wachtwoord. Te herstellen op elk apparaat.';

  @override
  String get auNotNow => 'Niet nu';

  @override
  String get auErrCredentialInUse =>
      'Die inloggegevens horen al bij een ander account. Probeer daarmee in te loggen.';

  @override
  String get auErrAlreadyLinked => 'Dit account is al gekoppeld.';

  @override
  String get auErrRequiresRecentLogin =>
      'Log voor de veiligheid opnieuw in voordat je koppelt.';

  @override
  String get auErrNetwork => 'Netwerkfout. Check je verbinding.';

  @override
  String get auErrGeneric => 'Koppelen is mislukt. Probeer het opnieuw.';

  @override
  String get sroSettingUpTitle => 'Je account wordt klaargezet…';

  @override
  String get sroSettingUpBody =>
      'We maken alles klaar voor je eerste keer. Dit gebeurt maar één keer.';

  @override
  String get sroLoadingTitle => 'Je eerdere gegevens laden…';

  @override
  String get sroLoadingBody =>
      'We halen je statistieken, prestaties, munten en ontgrendelingen uit de cloud.';

  @override
  String get sroRestoringTitle => 'Je voortgang herstellen…';

  @override
  String get sroRestoringBody =>
      'We zetten alles op dit apparaat. Sluit de app niet.';

  @override
  String get sroDoneTitle => 'Alles klaar!';

  @override
  String get sroDoneBody => 'Je voortgang is hersteld.';

  @override
  String get sroFailedTitle => 'Je gegevens zijn niet hersteld';

  @override
  String get sroFailedBody =>
      'We konden de cloud net niet bereiken. Check je internetverbinding en probeer het opnieuw. Je kunt ook doorgaan zonder herstellen — we proberen het weer als je de app opnieuw opent.';

  @override
  String get sroTryAgain => 'Probeer opnieuw';

  @override
  String get sroContinueAnyway => 'Toch doorgaan';

  @override
  String get ssiOfflinePending =>
      'Offline - wijzigingen worden later gesynchroniseerd';

  @override
  String get ssiSyncing => 'Synchroniseren...';

  @override
  String get ssiAllSynced => 'Alles is gesynchroniseerd';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items niet gesynchroniseerd',
      one: '1 item niet gesynchroniseerd',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items wachten op synchronisatie',
      one: '1 item wacht op synchronisatie',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Reclame laden…';

  @override
  String get tbTimesUp => 'TIJD IS OM!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Ga door · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Bekijk reclame — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Potje stoppen';

  @override
  String get dbTitle => 'Dagbonus';

  @override
  String get dbClaimToday => 'Claim je beloning van vandaag!';

  @override
  String get dbComeBack => 'Kom morgen terug!';

  @override
  String dbDayChip(Object day) {
    return 'D$day';
  }

  @override
  String get dbTodaysReward => 'Voor vandaag';

  @override
  String get dbAlreadyClaimed => 'Vandaag al geclaimd';

  @override
  String get dbClaim => 'CLAIM BELONING';

  @override
  String get dbClaim2x => 'CLAIM 2× — BEKIJK RECLAME';

  @override
  String get npPrimerTitle => 'Mis niets!';

  @override
  String get npPrimerBody =>
      'We sturen maar een paar meldingen per dag — een herinnering aan je daguitdaging en speciale events.\n\nGeen spam, beloofd. 🐍';

  @override
  String get npMaybeLater => 'Misschien later';

  @override
  String get npAllSet => '🎉 Helemaal klaar!';

  @override
  String get npTurnOn => 'Zet aan';

  @override
  String get npSoftTitle => 'Op de hoogte blijven?';

  @override
  String get npSoftBody =>
      'Zet meldingen aan en we herinneren je aan je daguitdagingen en reeksen — en aan het grote nieuws, zoals GRATIS Premium-acties en speciale events.\n\nMaar een paar per dag, geen spam. 🐍';

  @override
  String get npNotNow => 'Niet nu';

  @override
  String get npEnable => 'Zet meldingen aan';

  @override
  String get aroUnlocked => 'PRESTATIE ONTGRENDELD';

  @override
  String get aroTapToContinue => 'Tik om door te gaan';

  @override
  String get aroSkip => 'OVERSLAAN';

  @override
  String aroSkipCount(Object count) {
    return 'OVERSLAAN ($count)';
  }

  @override
  String get luLevelUp => 'LEVEL OMHOOG!';

  @override
  String luReached(Object level) {
    return 'Je bent nu level $level';
  }

  @override
  String get luNice => 'MOOI';

  @override
  String get cfTapContinue => 'Tik ergens om door te gaan';

  @override
  String get cfTapSkip => 'Tik ergens om over te slaan';

  @override
  String get xgTitle => 'Spel verlaten?';

  @override
  String get xgBody =>
      'Weet je zeker dat je wilt stoppen? Je voortgang in dit potje gaat verloren.';

  @override
  String get xgExit => 'Stoppen';

  @override
  String get rgTitle => 'Opnieuw beginnen?';

  @override
  String get rgBody =>
      'Weet je zeker dat je opnieuw wilt beginnen? Je huidige potje telt dan niet.';

  @override
  String get rgRestart => 'Opnieuw';

  @override
  String get ccTitle => 'Hoe wil je spelen?';

  @override
  String get ccBody =>
      'Kies er één — je kunt altijd wisselen bij Instellingen → Besturing.';

  @override
  String get ccSwipe => 'Veeggebaren';

  @override
  String get ccSwipeSub => 'Veeg ergens over het bord om te sturen.';

  @override
  String get ccDpad => 'D-pad';

  @override
  String get ccDpadSub => 'Richtingsknoppen op het scherm.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins munten in je portemonnee!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Bekijk reclame — +$coins munten';
  }

  @override
  String get rcNoAd => 'Nu geen reclame beschikbaar';

  @override
  String get raOptIn => 'Jouw keuze — kijk en verdien';

  @override
  String get compassSemantics => 'Aanduiding van de veegrichting';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Dagbonus verdubbeld — +$coins bonusmunten!';
  }

  @override
  String get nsNewNotification => 'Je hebt een nieuwe melding';

  @override
  String get nsAchievementUnlocked => '🏆 Prestatie ontgrendeld!';

  @override
  String get nsDailyReminderTitle => '🐍 Tijd voor Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Voltooi je daguitdaging en klim op de ranglijst!';

  @override
  String get mpErrMatchmaking => 'Geen match gevonden. Probeer het opnieuw.';

  @override
  String get mpErrCreateFailed => 'Spel maken is mislukt';

  @override
  String get mpErrJoinFailed =>
      'Meedoen is mislukt. Het spel is misschien vol of bestaat niet.';

  @override
  String get mpErrReadyFailed => 'Klaarmelden is mislukt';

  @override
  String get mpErrStartFailed => 'Spel starten is mislukt';

  @override
  String get mpErrStartTimeout =>
      'Starten duurde te lang. Probeer het opnieuw.';

  @override
  String get mpErrReconnectFailed => 'Kon niet opnieuw verbinden met de match.';

  @override
  String get mpErrConnectionLost =>
      'Verbinding weg — de match kon niet verdergaan.';

  @override
  String get mpErrMatchEndedAway => 'De match eindigde terwijl je weg was.';

  @override
  String get mpErrWaitingReady => 'Wachten tot alle spelers klaar zijn';

  @override
  String get mpErrOnlyHost => 'Alleen de host kan het spel starten';

  @override
  String get mpErrSessionExpired =>
      'De spelsessie is verlopen. Maak een nieuw spel';

  @override
  String get mpErrAlreadyStarted => 'Dit spel is al begonnen';

  @override
  String get mpErrNeedTwoPlayers => 'Een match heeft precies 2 spelers nodig';

  @override
  String get mpErrSignIn => 'Log in om multiplayer te spelen';

  @override
  String get mpErrReconnectExpired => 'Te laat om te herverbinden';

  @override
  String get mpErrCheckInternet => 'Verbinding weg. Check je internet';

  @override
  String get mpErrUnableJoin => 'Je kon de kamer niet in. Probeer het opnieuw';

  @override
  String get mpErrGeneric => 'Er ging iets mis. Probeer het opnieuw';

  @override
  String stDurSeconds(Object s) {
    return '${s}s';
  }

  @override
  String stDurMinutes(Object m) {
    return '${m}m';
  }

  @override
  String stDurHours(Object h) {
    return '${h}u';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '${m}m ${s}s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '${h}u ${m}m';
  }

  @override
  String wqClaimable(Object count) {
    return '$count te claimen';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins munten, +$xp BP-XP';
  }

  @override
  String get insPoints10 => '10 punten';

  @override
  String get insPoints25 => '25 punten';

  @override
  String get insPoints50 => '50 punten';

  @override
  String get unRules =>
      '• 3-20 tekens\n• Moet met een letter beginnen\n• Alleen letters, cijfers en underscores';

  @override
  String get dcTitleScoreEasy => 'Beginnersscore';

  @override
  String get dcTitleScoreMedium => 'Ervaren speler';

  @override
  String get dcTitleScoreHard => 'Scoremeester';

  @override
  String get dcTitleFoodEasy => 'Hongerige slang';

  @override
  String get dcTitleFoodMedium => 'Schranspartij';

  @override
  String get dcTitleFoodHard => 'Bodemloos';

  @override
  String get dcTitleSurvivalEasy => 'Overlever';

  @override
  String get dcTitleSurvivalMedium => 'Lange adem';

  @override
  String get dcTitleSurvivalHard => 'Onsterfelijk';

  @override
  String get dcTitleGamesEasy => 'Relaxte speler';

  @override
  String get dcTitleGamesMedium => 'Trouw';

  @override
  String get dcTitleGamesHard => 'Slangenverslaafde';

  @override
  String get dcTitleModeEasy => 'Klassiekliefhebber';

  @override
  String get dcTitleModeMedium => 'Zenmeester';

  @override
  String get dcTitleModeHard => 'Snelheidsduivel';

  @override
  String dcDescScore(Object target) {
    return 'Scoor minstens $target punten in één potje';
  }

  @override
  String dcDescFood(Object target) {
    return 'Eet vandaag $target hapjes';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Overleef $target seconden in één potje';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Speel vandaag $target potjes',
      one: 'Speel vandaag 1 potje',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'bij je munten gezet · speel lekker door';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Speel $target potjes in $mode',
      one: 'Speel 1 potje in $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Warming-up van de week';

  @override
  String get wqTitleScoreMedium => 'Scherpe reflexen';

  @override
  String get wqTitleScoreHard => 'Scorekampioen';

  @override
  String get wqTitleFoodEasy => 'Snacker van de week';

  @override
  String get wqTitleFoodMedium => 'Veelvraat';

  @override
  String get wqTitleFoodHard => 'Holle maag';

  @override
  String get wqTitleGamesEasy => 'Vijf per week';

  @override
  String get wqTitleGamesMedium => 'Vaste gewoonte';

  @override
  String get wqTitleGamesHard => 'Marathonslang';

  @override
  String get wqTitleSurvivalEasy => 'Twee minuten kronkelen';

  @override
  String get wqTitleSurvivalMedium => 'Vijf minuten kronkelen';

  @override
  String get wqTitleSurvivalHard => 'Tien minuten kronkelen';

  @override
  String get wqTitleTournament => 'Vaste toernooigast';

  @override
  String get wqTitleDailyEasy => 'Elke dag raak';

  @override
  String get wqTitleDailyMedium => 'Dagtopper';

  @override
  String wqDescScore(Object target) {
    return 'Scoor $target in één potje';
  }

  @override
  String wqDescFood(Object target) {
    return 'Eet deze week $target hapjes';
  }

  @override
  String wqDescGames(Object target) {
    return 'Speel deze week $target potjes';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Overleef ${target}s in één potje';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Speel $target toernooipotjes',
      one: 'Speel 1 toernooipotje',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Voltooi deze week $target daguitdagingen';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Daguitdaging - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Weekkampioenschap - week $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Maandelijkse Grand Prix - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Ga voor de hoogste score in de 24-uursuitdaging van vandaag! De beste spelers winnen munten en eeuwige roem.';

  @override
  String get tnDescWeekly =>
      'De ultieme strijd van de week! Speel tegen de beste spelers voor enorme beloningen.';

  @override
  String get tnDescMonthly =>
      'Het grootste toernooi van de maand! Laat zien dat jij de ultieme slangenmeester bent.';

  @override
  String tnRewardRank(Object rank) {
    return 'Plek $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Munten voor plek $rank';
  }

  @override
  String get achTitleScore1500 => 'Op stoom';

  @override
  String get achDescScore1500 => 'Scoor 1.500 punten in één potje';

  @override
  String get achTitleScore3000 => 'Lekker bezig';

  @override
  String get achDescScore3000 => 'Scoor 3.000 punten in één potje';

  @override
  String get achTitleScore7500 => 'Meedogenloos';

  @override
  String get achDescScore7500 => 'Scoor 7.500 punten in één potje';

  @override
  String get achTitleScore15000 => 'Toproofdier';

  @override
  String get achDescScore15000 => 'Scoor 15.000 punten in één potje';

  @override
  String get achTitleScore35000 => 'Machinebrein';

  @override
  String get achDescScore35000 => 'Scoor 35.000 punten in één potje';

  @override
  String get achTitleScore75000 => 'Bovenmenselijk';

  @override
  String get achDescScore75000 => 'Scoor 75.000 punten in één potje';

  @override
  String get achTitleScore250000 => 'Kwart miljoen';

  @override
  String get achDescScore250000 => 'Scoor 250.000 punten in één potje';

  @override
  String get achTitleBeyondTime => 'Voorbij de tijd';

  @override
  String get achDescBeyondTime => 'Overleef 45 minuten in één potje';

  @override
  String get achTitleHourbound => 'Uurwerk';

  @override
  String get achDescHourbound => 'Overleef een vol uur in één potje';

  @override
  String get achTitleSnakeDevotee => 'Slangenfanaat';

  @override
  String get achDescSnakeDevotee => 'Speel 2.500 potjes';

  @override
  String get achTitleTenThousandClub => 'Club van tienduizend';

  @override
  String get achDescTenThousandClub => 'Speel 10.000 potjes';

  @override
  String get achTitleZenVeteran => 'Zenveteraan';

  @override
  String get achDescZenVeteran => 'Speel 100 potjes in Zenmodus';

  @override
  String get achTitleSpeedVeteran => 'Snelheidsveteraan';

  @override
  String get achDescSpeedVeteran => 'Speel 100 potjes in Snelheidsproef';

  @override
  String get achTitleMultifoodVeteran => 'Buffetveteraan';

  @override
  String get achDescMultifoodVeteran => 'Speel 100 potjes in Volop eten';

  @override
  String get achTitleTimeattackVeteran => 'Tijdritveteraan';

  @override
  String get achDescTimeattackVeteran => 'Speel 100 potjes in Tijdrit';

  @override
  String get achTitleSurvivalVeteran => 'Doorgewinterde overlever';

  @override
  String get achDescSurvivalVeteran => 'Speel 100 potjes in Overleven';

  @override
  String get achTitlePumInitiate => 'Beetje gek';

  @override
  String get achDescPumInitiate => 'Speel 10 potjes in Power-upgekte';

  @override
  String get achTitlePumVeteran => 'Helemaal gek';

  @override
  String get achDescPumVeteran => 'Speel 100 potjes in Power-upgekte';

  @override
  String get achTitlePerfectInitiate => 'Purist';

  @override
  String get achDescPerfectInitiate => 'Speel 10 keer Perfect potje';

  @override
  String get achTitlePerfectVeteran => 'Discipline';

  @override
  String get achDescPerfectVeteran => 'Speel 100 keer Perfect potje';

  @override
  String get achTitleZen10000 => 'Een en al zen';

  @override
  String get achDescZen10000 => 'Scoor 10.000 in Zenmodus';

  @override
  String get achTitleSpeed5000 => 'Flits';

  @override
  String get achDescSpeed5000 => 'Scoor 5.000 in Snelheidsproef';

  @override
  String get achTitleMultifood10000 => 'Eindeloos buffet';

  @override
  String get achDescMultifood10000 => 'Scoor 10.000 in Volop eten';

  @override
  String get achTitleTimeattack5000 => 'Race tegen de klok';

  @override
  String get achDescTimeattack5000 => 'Scoor 5.000 in Tijdrit';

  @override
  String get achTitlePum2000 => 'Opgeladen';

  @override
  String get achDescPum2000 => 'Scoor 2.000 in Power-upgekte';

  @override
  String get achTitlePerfect1000 => 'Zonder misstap';

  @override
  String get achDescPerfect1000 => 'Scoor 1.000 in Perfect potje';

  @override
  String get achTitleComboSingularity => 'Combosingulariteit';

  @override
  String get achDescComboSingularity => 'Haal een 200x-combo in één potje';

  @override
  String get achTitleWorldSerpent => 'Wereldslang';

  @override
  String get achDescWorldSerpent => 'Laat je slang groeien tot lengte 750';

  @override
  String get achTitleLightspeed => 'Lichtsnelheid';

  @override
  String get achDescLightspeed => 'Haal level 30 in één potje';

  @override
  String get achTitlePowerOverwhelming => 'Pure kracht';

  @override
  String get achDescPowerOverwhelming => 'Pak in totaal 5.000 power-ups';

  @override
  String get achTitleGreedIsGood => 'Hebzucht loont';

  @override
  String get achDescGreedIsGood => 'Pak 25 keer Scorevermenigvuldiger';

  @override
  String get achTitleTimeBender => 'Tijdbuiger';

  @override
  String get achDescTimeBender => 'Pak 25 keer Slow motion';

  @override
  String get achTitleGastronome => 'Gastronoom';

  @override
  String get achDescGastronome => 'Eet in totaal 100.000 hapjes';

  @override
  String get achTitleLivingLegend => 'Levende legende';

  @override
  String get achDescLivingLegend => 'Verzamel in totaal 50.000.000 punten';

  @override
  String get achTitlePerpetualMotion => 'Perpetuum mobile';

  @override
  String get achDescPerpetualMotion => 'Reeks van 50 potjes (elk 30s+)';

  @override
  String get achTitleImmaculate => 'Smetteloos';

  @override
  String get achDescImmaculate => 'Speel 100 perfecte potjes';

  @override
  String get achTitleFortnightFaithful => 'Twee weken trouw';

  @override
  String get achDescFortnightFaithful => 'Speel 14 dagen op rij';

  @override
  String get achTitleSteadySnake => 'Stabiele slang';

  @override
  String get achDescSteadySnake => 'Overleef 30+ seconden in 100 potjes';

  @override
  String get achTitleMarathonMonth => 'Marathongeest';

  @override
  String get achDescMarathonMonth => 'Overleef 30+ seconden in 1.000 potjes';

  @override
  String get achTitleLunchtimeLegend => 'Lunchpauzelegende';

  @override
  String get achDescLunchtimeLegend =>
      'Speel een potje uit tussen 12.00 en 14.00 uur';

  @override
  String get achTitleVersusFirstWin => 'Rivaal geschrokken';

  @override
  String get achDescVersusFirstWin => 'Win je eerste Versus-match';

  @override
  String get achTitleVersusWins10 => 'Vaste duellist';

  @override
  String get achDescVersusWins10 => 'Win 10 Versus-matches';

  @override
  String get achTitleVersusWins50 => 'Arenakampioen';

  @override
  String get achDescVersusWins50 => 'Win 50 Versus-matches';

  @override
  String get achTitleVersusHouse5 => 'Te gast';

  @override
  String get achDescVersusHouse5 => 'Versla de huisslang 5 keer';

  @override
  String get achTitleVersusBeatExpert => 'Baas in huis';

  @override
  String get achDescVersusBeatExpert => 'Versla de huisslang op volle sterkte';

  @override
  String get achTitleVersusHumanWin => 'Waardige rivaal';

  @override
  String get achDescVersusHumanWin => 'Versla een echte speler in Versus';

  @override
  String get achTitleVersusBlowout => 'Inmaken';

  @override
  String get achDescVersusBlowout =>
      'Win een Versus-match met 50 punten verschil of meer';

  @override
  String get achTitleCloseCall => 'Net op tijd';

  @override
  String get achDescCloseCall => 'Ontwijk een crash op het laatste moment';

  @override
  String get achTitleCloseCall25 => 'Katachtig';

  @override
  String get achDescCloseCall25 => 'Ontwijk 25 crashes op het laatste moment';

  @override
  String get achTitleCloseCall100 => 'Negen levens';

  @override
  String get achDescCloseCall100 => 'Ontwijk 100 crashes op het laatste moment';

  @override
  String get achTitleDoubleEscape => 'Dubbel ontsnapt';

  @override
  String get achDescDoubleEscape =>
      'Ontwijk 2 crashes op het laatste moment in één potje';

  @override
  String get achTitleThemeCollector3 => 'Binnenhuisarchitect';

  @override
  String get achDescThemeCollector3 => 'Heb 3 premiumthema\'s';

  @override
  String get achTitleThemeCollector6 => 'Galeriehouder';

  @override
  String get achDescThemeCollector6 => 'Heb 6 premiumthema\'s';

  @override
  String get achTitleDressedUp => 'Piekfijn';

  @override
  String get achDescDressedUp =>
      'Speel een potje uit met een skin en een spoor';

  @override
  String get achTitleSeasonalStyle => 'Seizoensstijl';

  @override
  String get achDescSeasonalStyle =>
      'Speel een potje uit in een tijdelijk thema';

  @override
  String get achTitleSeasonTier10 => 'Seizoensklimmer';

  @override
  String get achDescSeasonTier10 => 'Haal tier 10 in het seizoen';

  @override
  String get achTitleSeasonTier30 => 'Seizoenstop';

  @override
  String get achDescSeasonTier30 => 'Haal tier 30 in het seizoen';

  @override
  String get achTitleQuestSweep => 'Schoon schip';

  @override
  String get achDescQuestSweep => 'Voltooi alle weekmissies in één week';

  @override
  String get achTitleChristmasRun => 'Sneeuwpret';

  @override
  String get achDescChristmasRun => 'Speel een potje uit op eerste kerstdag';

  @override
  String get achTitleNewYearRun => 'Frisse start';

  @override
  String get achDescNewYearRun => 'Speel een potje uit op nieuwjaarsdag';

  @override
  String get legalNoticePrefix => 'Als je speelt, ga je akkoord met onze ';

  @override
  String get legalNoticeAnd => ' en ';

  @override
  String get dayOneReminderTitle => 'Je slang mist je 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Je record is $score. Kun je dat verslaan?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Snel een potje? Je eerste topscore wacht op je.';

  @override
  String get rvAteFoodUnknown => '🍎 Eten gegeten';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Power-up gepakt';

  @override
  String get boardTall => 'Hoog';

  @override
  String get boardTallDesc => 'Vult het hele telefoonscherm — meer ruimte';

  @override
  String get boardTallPlus => 'Hoog Plus';

  @override
  String get boardTallPlusDesc => 'Een grotere arena in telefoonvorm';

  @override
  String get mpErrReadyTimeout =>
      'Je match is niet begonnen — niet iedereen was klaar. Tik op Zoek match om het opnieuw te proberen.';

  @override
  String get mpErrHostDidNotStart =>
      'De host heeft de match niet gestart. Tik op Zoek match om het opnieuw te proberen.';

  @override
  String get mpErrNoResult =>
      'De match is voorbij, maar de uitslag kwam niet aan op dit apparaat.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Klaar? · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Wachten tot je tegenstander klaar is…';

  @override
  String get gameDirectionalPad => 'D-pad';

  @override
  String get gamePauseGame => 'Pauzeren';

  @override
  String get gameResumeGame => 'Verder spelen';

  @override
  String get gameLeaveMatch => 'Match verlaten';

  @override
  String get gameSteerUp => 'Stuur omhoog';

  @override
  String get gameSteerDown => 'Stuur omlaag';

  @override
  String get gameSteerLeft => 'Stuur naar links';

  @override
  String get gameSteerRight => 'Stuur naar rechts';

  @override
  String get mpTurnBlocked => 'Geblokkeerd';

  @override
  String get insHudPause => 'Pauzeknop';

  @override
  String get insHudPauseDesc => 'Pauzeren of verdergaan — rechtsboven in beeld';

  @override
  String get insDpad => 'D-pad op het scherm';

  @override
  String get insDpadDesc => 'Vier pijlknoppen, één per richting';

  @override
  String get insControlsNote =>
      'Kies je besturing en de grootte bij Instellingen → Besturing, of tijdens je potje in het pauzemenu.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => 'Online 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Klassieke regels, twee slangen, één bord, live';

  @override
  String get insVersusQuick => 'Snelle match';

  @override
  String get insVersusQuickDesc => 'Zoekt vanzelf een tegenstander voor je';

  @override
  String get insVersusRoom => 'Privékamer';

  @override
  String get insVersusRoomDesc =>
      'Maak een kamer en deel de code, of ga naar die van een vriend';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Klassiek · snelle match of nodig iemand uit';

  @override
  String get hwVersusTitle => 'Speel tegen een ander';

  @override
  String get hwVersusMsg =>
      'Versus is online 1v1 Klassiek. Snelle match zoekt een tegenstander voor je, of maak een privékamer en nodig een vriend uit.';

  @override
  String get hwHelpTitle => 'Nog iets anders?';

  @override
  String get hwHelpMsg =>
      'Instellingen, trofeeën, replays, toernooien, vrienden en de regels: je vindt alles achter dit tandwiel.';

  @override
  String get insOnPhone => 'Op dit apparaat';

  @override
  String get insOnKeyboard => 'Op toetsenbord';

  @override
  String get insSwipe => 'Vegen';

  @override
  String get insSwipeDesc =>
      'Veeg ergens op het scherm: omhoog, omlaag, naar links of rechts';

  @override
  String get insFoodNote =>
      'Eten verschijnt willekeurig. Hoe zeldzamer, hoe meer het waard is.';

  @override
  String get insGoldenApple => 'Gouden appel';

  @override
  String get insGoldenAppleDesc => '100 punten · zo weer weg';

  @override
  String get insDietBerry => 'Dieetbes';

  @override
  String get insDietBerryDesc => '5 punten · maakt je 3 korter';

  @override
  String get rvAteGoldenApple => '✨ Gouden appel!';

  @override
  String get rvAteDietBerry => '🫐 Dieetbes: 3 korter';

  @override
  String get insCombos => 'COMBO';

  @override
  String get insCombosBody =>
      'Blijf eten en bouw een combo op: 5 happen op rij geven ×1,5, 10 geven ×2, 20 geven ×3. Eet je zes seconden niets, dan begin je opnieuw (nooit in Zenmodus).';

  @override
  String get insPowerUps => 'POWER-UPS';

  @override
  String get insPowerUpsBody =>
      'Af en toe verschijnt er één op het bord. Ga eroverheen en hij werkt meteen.';

  @override
  String get insModes => 'SPELMODI';

  @override
  String get insModesNote =>
      'Allemaal gratis. Wissel van modus met ◀ ▶ op het homescherm.';

  @override
  String get settingsSectionYourGame => 'JOUW SPEL';

  @override
  String get settingsStatisticsSubtitle => 'Al je potjes, netjes opgeteld';

  @override
  String get settingsReplaysSubtitle => 'Kijk je bewaarde potjes terug';

  @override
  String get updateAvailableTitle => 'Update beschikbaar';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version staat in de App Store. Update voor de nieuwste functies en verbeteringen.';
  }

  @override
  String get updateRequiredTitle => 'Update nodig';

  @override
  String get updateRequiredBody =>
      'Deze versie van Snake Classic wordt niet meer ondersteund. Update via de App Store om verder te spelen.';

  @override
  String get updateActionUpdate => 'Updaten';

  @override
  String get updateActionLater => 'Later';

  @override
  String get updateOpenStoreFailed => 'Kon de App Store niet openen';

  @override
  String get updateRequiredBodyPlay =>
      'Deze versie van Snake Classic wordt niet meer ondersteund. Update via Google Play om verder te spelen.';

  @override
  String get updateOpenPlayFailed => 'Kon Google Play niet openen';

  @override
  String get lbHomeHint => 'STUUR EEN BLOK IN. OF TIK. WIJ OORDELEN NIET.';

  @override
  String get lbDailyAllFed => 'BUIKJE VOL. TOT MORGEN.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MODUS $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'JOUW RECORD';

  @override
  String get lbPlay => 'SPEEL';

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
    return 'VANDAAG $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'reset over $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SEIZOEN';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'nog $days dagen',
      one: 'nog 1 dag',
    );
    return 'Tier $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'RANGLIJST';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · stijgend';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Beste: $score';
  }

  @override
  String get lbHomeStore => 'WINKEL';

  @override
  String get lbHomeStoreSub => 'Skins, thema\'s, sporen';

  @override
  String get lbHomeProfile => 'PROFIEL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'TIP';

  @override
  String get lbTip1 => 'De muur beweegt niet. Jij wel.';

  @override
  String get lbTip2 => 'Na 6 seconden is je combo weg. Blijf kauwen.';

  @override
  String get lbTip3 => 'De Zenmodus heeft geen muren. Wel jezelf.';

  @override
  String get lbTip4 =>
      'Simpele potjes tellen niet voor de ranglijst. Geeft niks.';

  @override
  String get lbTip5 =>
      'Bonuseten is 25 waard. Speciaal eten 50. Hebzucht is gratis.';

  @override
  String get lbTip6 => 'Veeg op tijd. De slang houdt niet van plotseling.';

  @override
  String get lbTip7 =>
      'Perfect potje: kom nooit twee keer op hetzelfde vakje. Succes.';

  @override
  String get lbTip8 =>
      'Met Pro ga je gratis verder na een crash. We zeggen het maar.';

  @override
  String lbSplashStatus(String pct) {
    return 'APPELS OPWARMEN… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · GEEN SLANG RAAKTE GEWOND';
  }

  @override
  String get lbSetupTitle => 'NIEUW POTJE';

  @override
  String get lbSetupSubtitle =>
      'Kies maar uit. Elke modus is gratis. Voor altijd.';

  @override
  String get lbSetupMode => 'MODUS';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODI · 0 BETAALMUREN';
  }

  @override
  String get lbSetupBoard => 'BORD';

  @override
  String get lbSetupDifficulty => 'NIVEAU';

  @override
  String get lbSetupLoadout => 'UITRUSTING';

  @override
  String get lbSetupGet => 'KOOP';

  @override
  String get lbBoardTall => 'HOOG';

  @override
  String get lbModeLineClassic => 'Muren bijten.';

  @override
  String get lbModeLineZen => 'Geen muren. Gewoon relaxen.';

  @override
  String get lbModeLineSpeed => 'Snel. En dan sneller.';

  @override
  String get lbModeLineMultiFood => 'Het buffet is geopend.';

  @override
  String get lbModeLineSurvival => '3 levens. Wees zuinig.';

  @override
  String get lbModeLineTimeAttack => '3 minuten. Eet alles op.';

  @override
  String get lbModeLinePowerUp => 'Power-ups. Heel veel.';

  @override
  String get lbModeLinePerfect => 'Stap nooit dubbel.';

  @override
  String get lbDiffEasyLine => 'oefenen · telt niet mee';

  @override
  String get lbDiffNormalLine => 'het klassieke tempo';

  @override
  String get lbDiffHardLine => 'voor uitslovers';

  @override
  String lbComboWarm(String mult) {
    return '×$mult WARM';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult HEET · BLIJF ETEN';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult IN VUUR';
  }

  @override
  String get lbComboDecay => 'EET IETS. NU.';

  @override
  String get lbComboBroken => 'combo weg. kan gebeuren.';

  @override
  String lbLevelUp(String level) {
    return 'LV $level · NU SNELLER';
  }

  @override
  String lbLevelShort(String level) {
    return 'LV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'ONKWETSBAAR · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'muren zijn nu meer een suggestie';

  @override
  String lbPowerSpeed(String secs) {
    return 'SNELHEID · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'hou je vast';

  @override
  String lbPowerSlow(String secs) {
    return 'SLOW-MO · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'geniet ervan';

  @override
  String lbPowerScore(String secs) {
    return '2× SCORE · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNEET · ${secs}s';
  }

  @override
  String get lbRewindReady => '1× TERUGSPOELEN';

  @override
  String perkLevelReached(int level) {
    return 'Level $level gehaald';
  }

  @override
  String get perkPickTitle => 'KIES ER ÉÉN';

  @override
  String get perkShield => 'Nieuwe adem';

  @override
  String get perkShieldDesc => 'Bij je volgende crash ga je 2 seconden terug';

  @override
  String get perkSlow => 'Rustig aan';

  @override
  String get perkSlowDesc => '20 seconden slow motion';

  @override
  String get perkDouble => 'Dubbele punten';

  @override
  String get perkDoubleDesc => '20 seconden 2× punten';

  @override
  String get perkMagnetDesc =>
      'Trekt 20 seconden lang eten in de buurt naar je mond';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name STOPT · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SECONDEN. PANIEK MET BELEID.';

  @override
  String lbLifeLost(String left) {
    return '1 LEVEN KWIJT · NOG $left';
  }

  @override
  String lbHudLen(String len) {
    return 'LENGTE $len';
  }

  @override
  String get lbScoreLabel => 'SCORE';

  @override
  String get lbTurnLeft => 'LINKSAF';

  @override
  String get lbTurnRight => 'RECHTSAF';

  @override
  String get lbSwipeToSteer => 'VEEG OM TE STUREN';

  @override
  String get lbPauseTitle => 'PAUZE';

  @override
  String get lbPauseLine => 'De appel wacht wel. Denken we.';

  @override
  String get lbResume => 'VERDER';

  @override
  String get lbResumeSub => '3 · 2 · 1, EN DAN GAAN';

  @override
  String get lbRestart => 'OPNIEUW';

  @override
  String get lbRestartSub => 'zelfde modus';

  @override
  String get lbPauseSettings => 'INSTELLINGEN';

  @override
  String get lbPauseSettingsSub => 'besturing · geluid';

  @override
  String get lbQuit => 'NAAR HET MENU';

  @override
  String get lbQuitSub => 'je potje stopt hier';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'TOT NU · $score PTN · LENGTE $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'BONK!';

  @override
  String lbCrashWall1(String len) {
    return 'Je kuste de muur met lengte $len.';
  }

  @override
  String get lbCrashWall2 => 'De muur was er eerst.';

  @override
  String get lbCrashWall3 => 'Muren: al eeuwen ongeslagen.';

  @override
  String get lbCrashWallScore => 'MUUR: 1 · JIJ: 0';

  @override
  String get lbCrashSelfTitle => 'AU.';

  @override
  String get lbCrashSelf1 => 'Je beet jezelf. Waarom?';

  @override
  String get lbCrashSelf2 => 'Staart: kennelijk heerlijk.';

  @override
  String get lbCrashSelf3 => 'Je bent geen snack.';

  @override
  String get lbCrashTimeTitle => 'TIJD!';

  @override
  String get lbCrashTime1 => 'De tijd is om. De appels zijn ontsnapt.';

  @override
  String lbCrashTime2(String food) {
    return 'Drie minuten, $food appels. Respect.';
  }

  @override
  String get lbCrashStepTitle => 'MISSTAP.';

  @override
  String get lbCrashStep1 =>
      'Je kwam op je eigen pad. Perfect potje vergeeft niets.';

  @override
  String get lbCrashQuitTitle => 'GESTOPT.';

  @override
  String get lbCrashQuit1 => 'Je bent zelf gestopt. Wij zagen niks.';

  @override
  String get lbCrashGeneric => 'Game over.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'HERKANSING?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Houd lengte $len en alle $score punten.';
  }

  @override
  String get lbReviveWatch => 'BEKIJK RECLAME · GRATIS';

  @override
  String lbRevivePay(String cost) {
    return 'BETAAL $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'je hebt $coins';
  }

  @override
  String get lbReviveDecline => 'NEE, TOON MIJN SCORE';

  @override
  String get lbRevivePro => 'VERDER · GRATIS MET PRO';

  @override
  String get lbReviveProHint =>
      'Met Pro is je herkansing gratis. We zeggen het maar.';

  @override
  String get lbGoBest => 'RECORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'zo dichtbij. (niet echt.)';

  @override
  String get lbGoNewBest => 'NIEUW RECORD!';

  @override
  String get lbGoNewBestLine => 'Deze mag aan de muur.';

  @override
  String lbGoRun(String run) {
    return 'POTJE $run';
  }

  @override
  String get lbGoChartTitle => 'JE POTJE, UITGEROLD';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food HAPJES · PIEK ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 KOLOM = 1 HAPJE · HOGER = LEKKERDER';

  @override
  String get lbGoNoBites =>
      'Niets gegeten dit potje. De grafiek begint bij je eerste hap.';

  @override
  String get lbAgain => 'NOG EENS';

  @override
  String get lbGoContinue => 'DOORGAAN';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ of reclame · houd lengte $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratis met Pro · houd lengte $len';
  }

  @override
  String get lbGoRevive => 'VERDER';

  @override
  String get lbGoReviveWatchAd => 'BEKIJK RECLAME';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'of $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'TE LAAT';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ VERDIEND';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'vandaag $ready klaar · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'nog niets te claimen · speel lekker door';

  @override
  String get lbClaim => 'CLAIM';

  @override
  String get lbGoDoubleCoins => '2× MUNTEN · RECLAME';

  @override
  String get lbGoWatchReplay => 'BEKIJK REPLAY';

  @override
  String get lbHome => 'HOME';

  @override
  String get lbDailyTitle => 'VANDAAG';

  @override
  String get lbDailySubtitle => 'Drie snacks per dag. Op doktersadvies.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done VAN $total KLAAR';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'reeks: $days dagen',
      one: 'reeks: 1 dag',
    );
    return '$_temp0 · reset over $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'reset over $time';
  }

  @override
  String get lbClaimAll => 'CLAIM ALLES';

  @override
  String get lbClaimAllDouble => 'CLAIM ALLES ×2';

  @override
  String get lbClaimAllDoubleLine => 'één korte reclame, dubbele buit';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'WEEKMISSIES · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'zondag valt de grote buit';

  @override
  String get lbWeeklyTitle => 'DEZE WEEK';

  @override
  String get lbWeeklySubtitle =>
      'Grotere snacks. Zeven dagen om ze op te eten.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'SPEEL $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFEEËN';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked van $total. De andere $locked kijken je streng aan.';
  }

  @override
  String get lbFilterAll => 'ALLES';

  @override
  String lbFilterUnlocked(String count) {
    return 'BEHAALD $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'OP SLOT $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% KLAAR · $claimed GECLAIMD · $waiting TE CLAIMEN';
  }

  @override
  String get lbClaimed => 'GECLAIMD';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'SEIZOEN';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'nog $days dagen',
      one: 'nog 1 dag',
    );
    return '$season · $_temp0. Maak er wat van.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · seizoen voorbij. Er komt een nieuw.';
  }

  @override
  String get lbTier => 'TIER';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PRO-PAD';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP TOT TIER $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'HIERNA · TIER $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nog $n tiers. Eet sneller.',
      one: 'Nog 1 tier. Eet sneller.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TIERS',
      one: '1 TIER',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · BEKIJK RECLAME';
  }

  @override
  String get lbYouAreHere => 'JIJ BENT HIER';

  @override
  String get lbFree => 'GRATIS';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'RANGLIJST';

  @override
  String get lbRanksSubtitle => 'Op volgorde van je beste potje. Geen druk.';

  @override
  String get lbTabGlobal => 'WERELD';

  @override
  String get lbTabWeekly => 'WEEK';

  @override
  String get lbTabFriends => 'VRIENDEN';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · JIJ · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'JIJ · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$gap achter $leader. Snack harder.';
  }

  @override
  String get lbRanksLeader => 'Je staat #1. Iedereen jaagt op je.';

  @override
  String get lbRanksEasyOnly =>
      'Simpele potjes tellen niet mee. Normaal wacht op je.';

  @override
  String get lbRanksOffline =>
      'De ranglijst heeft internet nodig. Je slang niet.';

  @override
  String get lbRanksEmpty => 'Nog niemand hier. Wees de eerste.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n potjes',
      one: '1 potje',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIEL';

  @override
  String get lbProfileSubtitle => 'Je slang in cijfers.';

  @override
  String get lbFunFact => 'LEUK FEITJE';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies taarten',
      one: '1 taart',
    );
    return '$apples appels op. Dat is zo\'n $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '1 minuut',
    );
    return '$_temp0 gekronkeld. Drink wat.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups power-ups',
      one: '1 power-up',
    );
    return '$_temp0 gepakt. Gulzig, top.';
  }

  @override
  String get lbSynced => 'ALLES GESYNCHRONISEERD';

  @override
  String get lbSyncedLine => 'Offline? Speel gewoon. We werken het later bij.';

  @override
  String get lbSyncPending => 'SYNC IN WACHTRIJ';

  @override
  String get lbGuest => 'JE SPEELT ALS GAST';

  @override
  String get lbGuestLine =>
      'Koppel een account en houd deze slang voor altijd.';

  @override
  String lbSignedInWith(String provider) {
    return 'INGELOGD · $provider';
  }

  @override
  String get lbStatBest => 'RECORD';

  @override
  String get lbStatGames => 'POTJES';

  @override
  String get lbStatPlayTime => 'SPEELTIJD';

  @override
  String get lbStatAverage => 'GEM.';

  @override
  String get lbStatFood => 'HAPJES OP';

  @override
  String get lbStatPowerups => 'POWER-UPS';

  @override
  String get lbStats => 'STATISTIEKEN';

  @override
  String get lbReplays => 'REPLAYS';

  @override
  String get lbFriends => 'VRIENDEN';

  @override
  String get lbTrophies => 'TROFEEËN';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'WINKEL';

  @override
  String get lbStoreSubPro => 'Geen reclame. Alle looks. Jij kiest.';

  @override
  String get lbStoreSubCoins => 'Munten voor wie niet wil wachten.';

  @override
  String get lbStoreSubThemes => 'Nieuw bord, zelfde slechte gewoontes.';

  @override
  String get lbStoreSubSkins => 'Zelfde slang. Veel meer stijl.';

  @override
  String get lbStoreSubTrails => 'Trek je spoor.';

  @override
  String get lbStoreSubPowerups => 'Kleine cheats. Helemaal legaal.';

  @override
  String get lbSnakeCoins => 'SNAKE-MUNTEN';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRATIS';
  }

  @override
  String get lbFreeCoinsLine => 'bekijk een korte reclame';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Geen reclame. Niet één. Nooit.';

  @override
  String get lbProPerkRevive => 'Een gratis herkansing in elk potje';

  @override
  String lbProPerkThemes(String count) {
    return 'Speel in alle $count geschilderde werelden';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Draag elk van de $skins skins en $trails sporen';
  }

  @override
  String get lbProPerkCoins => 'Haal je muntendoelen twee keer zo snel';

  @override
  String get lbMonthly => 'MAAND';

  @override
  String get lbYearly => 'JAAR';

  @override
  String get lbPerMonth => 'per maand';

  @override
  String get lbGoPro => 'NEEM PRO';

  @override
  String get lbProActive => 'PRO IS AAN';

  @override
  String get lbProActiveLine => 'Bedankt dat je de slang steunt.';

  @override
  String get lbStoreFooter =>
      'Prijzen komen uit je appstore. Je kunt altijd opzeggen.';

  @override
  String get lbRestorePurchases => 'AANKOPEN HERSTELLEN';

  @override
  String get lbRestoreAccountHint =>
      'Heb je meer dan één account? Aankopen blijven bij het account waarmee je ze deed. Log daarmee in om ze te herstellen.';

  @override
  String get settingsRestoreSubtitle =>
      'Log in met het account waarmee je kocht';

  @override
  String get purchaseOtherAccountTitle => 'Gekocht met een ander account';

  @override
  String get purchaseOtherAccountBody =>
      'Deze aankoop is gedaan toen je was ingelogd met een ander Snake Classic-account en blijft bij dat account. Heb je meer dan één account, log dan in met het account waarmee je kocht.';

  @override
  String lbBuyPrice(String price) {
    return 'KOOP · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'KOOP · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'of gratis met Pro';

  @override
  String get lbEquipped => 'ACTIEF';

  @override
  String get lbEquip => 'GEBRUIK';

  @override
  String get lbSkinTagGolden => 'Rijk. Beroemd. Ietsje arrogant.';

  @override
  String get lbSkinTagFire => 'Pas op, heet.';

  @override
  String get lbSkinTagIce => 'IJskoud onder druk.';

  @override
  String get lbSkinTagElectric => 'Schokkend snel.';

  @override
  String get lbSkinTagRainbow => 'Allemaal. Tegelijk.';

  @override
  String get lbSkinTagNeon => 'Zichtbaar vanuit de ruimte.';

  @override
  String get lbSkinTagShadow => 'Nu zie je hem nog.';

  @override
  String get lbSkinTagGalaxy => 'Zit vol sterren.';

  @override
  String get lbSkinTagCrystal => 'Voorzichtig: breekbaar.';

  @override
  String get lbSkinTagCosmic => 'Groot als het heelal.';

  @override
  String get lbSkinTagDragon => 'Officieel geen draak.';

  @override
  String get lbSettingsTitle => 'INSTELLINGEN';

  @override
  String get lbSettingsSubtitle => 'Draai eraan tot het goed voelt.';

  @override
  String get lbControls => 'BESTURING';

  @override
  String get lbCtrlSwipe => 'VEGEN';

  @override
  String get lbCtrlSwipeSub => 'waar je wilt';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 pijlen';

  @override
  String get lbCtrlTurn => 'DRAAI';

  @override
  String get lbCtrlTurnSub => 'links · rechts';

  @override
  String get lbCtrlStick => 'STICK';

  @override
  String get lbCtrlStickSub => 'zwevend';

  @override
  String get lbCtrlTagSwipe => 'Klassiek';

  @override
  String get lbCtrlTagDpad => 'Precies';

  @override
  String get lbCtrlTagTurn => 'Relaxed';

  @override
  String get lbCtrlTagStick => 'Favoriet van de maker';

  @override
  String get gameJoystickHintDetail =>
      'Schuif omhoog, omlaag, naar links of rechts';

  @override
  String get lbGameplay => 'SPEL';

  @override
  String get lbMode => 'MODUS';

  @override
  String get lbBoard => 'BORD';

  @override
  String get lbDifficulty => 'NIVEAU';

  @override
  String get lbCrashReplay => 'CRASHHERHALING';

  @override
  String get lbCrashReplaySub => 'hoelang we het erin wrijven';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'HOGE VERVERSINGSSNELHEID';

  @override
  String get settingsHighRefreshUnavailable => 'niet beschikbaar op dit scherm';

  @override
  String get lbTheme => 'THEMA';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free GRATIS · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'GELUID & GEVOEL';

  @override
  String get lbSoundFx => 'GELUIDEN';

  @override
  String get lbSoundFxSub => 'knapperig, zoals het hoort';

  @override
  String get lbMusic => 'MUZIEK';

  @override
  String get lbHaptics => 'TRILLEN';

  @override
  String get lbHapticsSub => 'klein trilletje bij elke hap';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'zo soepel als boter (als je telefoon dat is)';

  @override
  String get lbReplayTutorial => 'UITLEG HERHALEN';

  @override
  String get lbPrivacy => 'PRIVACY';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle => 'Echte mensen. Echte slangen. Echt gedoe.';

  @override
  String get lbWins => 'GEWONNEN';

  @override
  String get lbLosses => 'VERLOREN';

  @override
  String get lbDraws => 'GELIJK';

  @override
  String get lbRating => 'RATING';

  @override
  String get lbQuickMatch => 'SNELLE MATCH';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klassiek. Binnen enkele seconden een rivaal.';

  @override
  String get lbFindMatch => 'ZOEK MATCH';

  @override
  String lbSearching(String secs) {
    return 'RIVAAL OPSNUFFELEN… ${secs}s';
  }

  @override
  String get lbCancel => 'ANNULEER';

  @override
  String get lbGotCode => 'HEB JE EEN CODE?';

  @override
  String get lbGotCodeLine =>
      'Zes letters. Hoofdletters maken niet uit. Vriendschap wel.';

  @override
  String get lbCreateRoom => 'MAAK EEN KAMER';

  @override
  String get lbCreateRoomLine => 'Nodig een vriend uit. Of je beste vijand.';

  @override
  String get lbHouseSnake =>
      'Niemand online die durft? Na 15s doet de huisslang mee. Die heeft geen grote mond.';

  @override
  String get lbTournamentsLive => 'TOERNOOIEN · LIVE';

  @override
  String get lbTournamentsLine => 'Brons gratis · tickets voor zilver & goud';

  @override
  String get lbRoomTitle => 'KAMER';

  @override
  String get lbRoomSubtitle => 'Deel de code. Wacht zenuwachtig af.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'SPELERS $count/$max';
  }

  @override
  String get lbYou => 'JIJ';

  @override
  String get lbRival => 'RIVAAL';

  @override
  String get lbWaitingYou => 'WACHT · tik op klaar, held';

  @override
  String get lbWaiting => 'WACHT';

  @override
  String get lbReadyThem => 'KLAAR · rekt zich dreigend uit';

  @override
  String get lbReadyYou => 'KLAAR · stalen zenuwen';

  @override
  String get lbReadyCheck => 'KLAAR?';

  @override
  String get lbReady => 'KLAAR';

  @override
  String get lbLeaveRoom => 'VERLAAT KAMER';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'LIVE';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival staat $gap punten voor. Onbeleefd.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Je staat $gap voor. Niet te bijdehand.';
  }

  @override
  String get lbMatchTied => 'Precies gelijk. Eet iets.';

  @override
  String get lbVictory => 'WINST';

  @override
  String lbVictoryLine(String rival) {
    return 'Je was $rival te slang af.';
  }

  @override
  String get lbDefeat => 'VERLIES';

  @override
  String lbDefeatLine(String rival) {
    return '$rival pakt deze.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Beide slangen gecrasht. De score van je rivaal gaf de doorslag.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival wordt nu onuitstaanbaar.';
  }

  @override
  String get lbDraw => 'GELIJK';

  @override
  String get lbDrawLine => 'Perfect in balans. Revanche?';

  @override
  String get lbVersusFooterVictory =>
      'Na elke winst wil iemand je titel afpakken.';

  @override
  String get lbVersusFooterDraw =>
      'Elk gelijkspel schreeuwt om een beslissing.';

  @override
  String get lbVersusFooterDefeat =>
      'Elk verlies is gewoon een revanche in wording.';

  @override
  String get lbFinal => 'EINDE';

  @override
  String get lbMatchOver => 'Match voorbij.';

  @override
  String get lbLength => 'LENGTE';

  @override
  String get lbSurvived => 'OVERLEEFD';

  @override
  String get lbRematch => 'REVANCHE';

  @override
  String get lbBackToLobby => 'NAAR DE LOBBY';

  @override
  String get lbAdBreak => 'RECLAME';

  @override
  String lbAdBreakLine(String coins) {
    return 'Nu komt er reclame. Helemaal kijken voor $coins munten?';
  }

  @override
  String get lbAdBreakLine2 => 'Of kies een korte zonder munten.';

  @override
  String lbAdStartsIn(String secs) {
    return 'START OVER $secs · OF KIES DE KORTE';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ NA AFLOOP';
  }

  @override
  String get lbWatchNow => 'KIJK NU';

  @override
  String get lbShortAd => 'KORTE RECLAME';

  @override
  String get lbAdBackHint =>
      'Met het teruggebaar kies je ook de korte reclame.';

  @override
  String get lbAdStarting => 'RECLAME START…';

  @override
  String get lbNoAdNow => 'Nu geen reclame. Probeer het zo nog eens.';

  @override
  String get lbServerDown =>
      'Onze servers deden even bonk. Je voortgang staat veilig op deze telefoon.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · echte rivalen';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'claim $count beloningen',
      one: 'claim 1 beloning',
    );
    return 'Tier $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Verdien XP in elk potje';

  @override
  String get lbMenuHowToPlay => 'ZO SPEEL JE';

  @override
  String get lbMenuTournaments => 'TOERNOOIEN';

  @override
  String get lbMenuAbout => 'OVER';

  @override
  String get lbMenuHowToPlaySub => 'Vegen, modi, power-ups';

  @override
  String get lbMenuAboutSub => 'versie, credits, juridisch';

  @override
  String get lbMenuFriendsSub => 'Voeg rivalen toe, zie wie er is';

  @override
  String get lbMenuTrophiesSub => 'Mijlpalen om te halen';

  @override
  String get lbLoadFailedTitle => 'Laden is mislukt';

  @override
  String get lbLoadFailedLine =>
      'Check je verbinding en probeer het opnieuw. Je voortgang staat veilig op deze telefoon.';

  @override
  String get lbSetupLoadoutNone => 'TIK OM KLAAR TE ZETTEN';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name KLAAR';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'KLAAR · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Als gast kun je spelen en je voortgang op dit apparaat bewaren, maar geen aankopen doen. Log in met Apple, Google of e-mail als je een abonnement of iets anders wilt kopen.';

  @override
  String get lbGuestNoteNoApple =>
      'Als gast kun je spelen en je voortgang op dit apparaat bewaren, maar geen aankopen doen. Log in met Google of e-mail als je een abonnement of iets anders wilt kopen.';

  @override
  String get lbAuthLegalTitle => 'PRIVACY + VOORWAARDEN';

  @override
  String get lbConsentTitle => 'NIEUWE VOORWAARDEN';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'BEWAAR VOORTGANG';

  @override
  String get lbUsernameTitle => 'JE NAAM';

  @override
  String get lbShowPassword => 'Toon wachtwoord';

  @override
  String get lbHidePassword => 'Verberg wachtwoord';

  @override
  String get lbSignedIn => 'INGELOGD';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Elk potje geteld. Ook de slechte.';

  @override
  String get lbTrendUp => 'STIJGT';

  @override
  String get lbTrendDown => 'DAALT';

  @override
  String get lbTrendFlat => 'STABIEL';

  @override
  String get lbReplaysSubtitle => 'Bewaard op dit apparaat. Nooit geüpload.';

  @override
  String get lbReplayTitle => 'REPLAY';

  @override
  String get lbReplayEnded => 'GESTOPT';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUZE';

  @override
  String get lbReplayPrevFrame => 'VORIG FRAME';

  @override
  String get lbReplayNextFrame => 'VOLGEND FRAME';

  @override
  String get lbFriendsSubtitle =>
      'Slangen die je kent. Rivalen die je verslaat.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}d ${h}u';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'REEKS: $days DAGEN',
      one: 'REEKS: 1 DAG',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PTN';
  }

  @override
  String get lbRefresh => 'VERVERS';

  @override
  String get lbRouteErrorTitle => 'SPOOR BIJSTER';

  @override
  String get lbRouteErrorBody =>
      'Dat scherm bestaat niet in deze versie van het spel.';

  @override
  String get lbRouteErrorHome => 'TERUG NAAR HOME';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GEBAREN & TOETSEN';

  @override
  String get lbCtrlReferenceSub => 'wat elk gebaar en elke toets doet';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, op slot';
  }

  @override
  String get lbLanguageRow => 'APPTAAL';

  @override
  String get lbPerYearBestValue => 'per jaar · voordeligst';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'per jaar\n$perMonth/maand';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PRO-ACTIE: $percent% KORTING';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Tot $date. Je abonnement wordt verlengd tegen de actieprijs.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return '$percent% korting op Pro';
  }

  @override
  String storeSavePercent(int percent) {
    return 'BESPAAR $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days dagen gratis, daarna $price$period. Zeg op voor het einde van de proefperiode en je betaalt niets.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, verlengt automatisch. Altijd opzegbaar.';
  }

  @override
  String get lbProAlsoIncluded => 'OOK INBEGREPEN';

  @override
  String get lbFreeTrack => 'GRATIS PAD';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Maak er wat van.';
  }

  @override
  String get lbEndsIn => 'EINDE OVER';

  @override
  String get lbStartsIn => 'START OVER';

  @override
  String get dfTitle => 'Hoe bevalt het spel?';

  @override
  String get dfBody => 'Geef een cijfer van 1 tot 5. Reactie is optioneel.';

  @override
  String get dfLow => 'Niet top';

  @override
  String get dfHigh => 'Geweldig';

  @override
  String dfRatingOption(int rating) {
    return '$rating van 5';
  }

  @override
  String get dfFixFirst => 'Wat moeten we eerst verbeteren? (optioneel)';

  @override
  String get dfTooHard => 'Te moeilijk';

  @override
  String get dfCommentLabel => 'Reactie (optioneel)';

  @override
  String get dfSend => 'Verstuur';

  @override
  String get dfNotNow => 'Niet nu';

  @override
  String get dfThanks => 'Bedankt — dat helpt echt.';

  @override
  String get lbHomeFreePowerUp => 'POWER-UP';

  @override
  String get lbHomeFreePowerUpSub => 'gratis · korte reclame';

  @override
  String get lbHomePowerUps => 'POWER-UPS';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count in bezit · kies er één';
  }

  @override
  String get controlsHintSwipe => 'Veeg om te sturen';

  @override
  String get controlsHintButtons => 'Tik op de pijlen om te sturen';

  @override
  String get controlsHintTurn => 'Tik links of rechts om te sturen';

  @override
  String get goNextUp => 'HIERNA';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Seizoen · tier $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Morgen · dag $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'De bonus van vandaag wacht op Home · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Herinner me morgen';

  @override
  String goRemindBody(Object score) {
    return 'Eén seintje om $score te verslaan. Meer niet.';
  }

  @override
  String get goRemindSet => 'Herinnering staat klaar voor morgen';

  @override
  String get settingsSectionMoreGames => 'MEER VAN ONS';

  @override
  String get moreGamesTitle => 'MEER GAMES';

  @override
  String get moreGamesSubtitle =>
      'Andere games van de makers van Snake Classic.';

  @override
  String get moreGamesMenuSub => 'puzzels, runners, shooters';

  @override
  String get moreGamesSpaceShooter =>
      'Retro ruimteshooter in pixels, zoals op je oude telefoon';

  @override
  String get moreGamesSpaceShooterMore =>
      'Groen scherm, dikke pixels en een eindbaas in elk level. Stuur met het toetsenblok, een joystick of gewoon je vinger.';

  @override
  String get moreGamesOurPick => 'ONZE KEUZE';

  @override
  String get moreGamesGet => 'GRATIS DOWNLOADEN';

  @override
  String get moreGamesOffline => 'Offline speelbaar';

  @override
  String moreGamesLevels(int count) {
    return '$count levels';
  }

  @override
  String moreGamesModes(int count) {
    return '$count modi';
  }

  @override
  String get moreGamesDaily => 'Elke dag een nieuwe uitdaging';

  @override
  String get moreGamesNoTimers => 'Geen tijdslimiet';

  @override
  String get moreGamesSolvable => 'Altijd oplosbaar';

  @override
  String get moreGamesWorldRanks => 'Wereldranglijst';

  @override
  String get moreGamesSunstone =>
      'Tempelrunner: veeg, spring en ontsnap aan jaguars';

  @override
  String get moreGamesPourfect => 'Relaxte ballensorteerpuzzel, ook offline';

  @override
  String get moreGamesScrewOut =>
      'Rustige puzzel: draai de bouten los, bevrijd elke plaat';

  @override
  String get moreGamesGridwell => 'Nonogram-puzzels: onthul het pixelplaatje';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitaire: combineer stenen, maak het bord leeg';

  @override
  String get moreGamesFeatherwell =>
      'Knusse vogelsorteerpuzzel: elke zwerm maakt het lied mooier';

  @override
  String get updatePlayOfferBody =>
      'Er staat een nieuwe versie van Snake Classic klaar. Updaten duurt ongeveer een minuut en daarna start het spel vanzelf opnieuw.';

  @override
  String get updateActionUpdateNow => 'Nu updaten';

  @override
  String get ctrlButtonSize => 'Knopgrootte';

  @override
  String get ctrlSizeSmall => 'Klein';

  @override
  String get ctrlSizeNormal => 'Normaal';

  @override
  String get ctrlSizeLarge => 'Groot';

  @override
  String get ctrlSizeExtraLarge => 'Enorm';

  @override
  String get ctrlSwipeSensitivity => 'Veeggevoeligheid';

  @override
  String get ctrlSensitivityLow => 'Laag';

  @override
  String get ctrlSensitivityNormal => 'Normaal';

  @override
  String get ctrlSensitivityHigh => 'Hoog';

  @override
  String get ctrlIntroTitle => 'Kies je besturing';

  @override
  String get ctrlIntroBody =>
      'Vegen, een D-pad, draaiknoppen of een stick: stuur zoals jij het fijnst vindt. Je kunt altijd wisselen.';

  @override
  String get ctrlIntroTune =>
      'Maak de knoppen groter, verplaats de D-pad of stel in hoe ver je moet vegen bij Instellingen → Besturing of in het pauzemenu.';

  @override
  String get ctrlIntroPlay => 'Speel';

  @override
  String get abTitle => 'Over';

  @override
  String get abSubtitle => 'Het spel, en wie het maakt.';

  @override
  String get abTheGame => 'Het spel';

  @override
  String get abGameStory =>
      'Snake Classic is de slang waarmee je bent opgegroeid, opnieuw gemaakt voor nu. Eén tik en je speelt: 8 modi, 11 geschilderde werelden, elke dag een nieuwe uitdaging en live 1v1 in Versus. Geen rommel, geen haast. Alleen jij, de slang en de volgende appel.';

  @override
  String get abInside => 'Wat zit erin';

  @override
  String get abYourStory => 'Jouw verhaal tot nu toe';

  @override
  String get abNoGamesYet =>
      'Jouw verhaal begint met je eerste potje. Toe maar, de appel wacht.';

  @override
  String get abStatGames => 'Potjes';

  @override
  String get abStatBest => 'Record';

  @override
  String get abStatFood => 'Appels gegeten';

  @override
  String get abStatTime => 'Speeltijd';

  @override
  String abPlayingSince(String date) {
    return 'Speelt sinds $date';
  }

  @override
  String get abMadeBy => 'Maker';

  @override
  String get abDevRole => 'Onafhankelijke ontwikkelaar';

  @override
  String get abDevNote =>
      'Hoi, ik ben Pranta. Ik maak Snake Classic in mijn eentje, en elke update begint met wat spelers me vertellen. Voelt er iets niet goed, of heb je een idee? Ik hoor het graag.';

  @override
  String get abWebsite => 'Website';

  @override
  String get abFeedback => 'Stuur feedback';

  @override
  String get abFeedbackSub => 'Ideeën, bugs, wat dan ook';

  @override
  String get abThanks => 'Bedankt';

  @override
  String get abThanksBody =>
      'Aan iedereen die speelt, een beoordeling geeft of iets schrijft: bedankt. Door jullie blijft de slang groeien.';

  @override
  String get crChipHowToPlay => 'Zo speel je';

  @override
  String get tuTitle => 'Nieuw thema vrij';

  @override
  String tuBody(String theme) {
    return '$theme is de komende 24 uur van jou. Probeer het nu, of kies het later bij Instellingen of in de Winkel.';
  }

  @override
  String get tuTry => 'Proberen';

  @override
  String get tuLater => 'Later';

  @override
  String get storeProOneTime =>
      'Liever één keer betalen? Reclame verwijderen is een eenmalige aankoop.';

  @override
  String get storeProDownloads => '50.000+ downloads. Bedankt!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ op Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '$count KORTER';
  }

  @override
  String get hintBonus => 'Gouden hapje: 25 punten';

  @override
  String get hintSpecial => 'Ster: 50 punten';

  @override
  String get hintGolden => 'Gouden appel: 100 punten!';

  @override
  String get hintBerry => 'Blauwe bes: je bent 3 korter';

  @override
  String get hintSpeed => 'Snelheid: sneller en dubbele punten';

  @override
  String get hintShield => 'Schild: ga door muren en jezelf heen';

  @override
  String get hintScore => 'Dubbele punten voor elke hap';

  @override
  String get hintSlow => 'Slow-mo: tijd om te sturen';

  @override
  String get hintMagnet => 'Magneet: eten komt naar je toe';

  @override
  String get hintRewind => 'Terugspoelen: volgende crash telt niet';

  @override
  String lbLevelGift(String level) {
    return 'LV $level · BONUS-POWER-UP';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'SNELHEID · 2× · ${secs}s';
  }

  @override
  String get goTipTap => 'Tip: tik op het bord aan de kant waar je heen wilt.';

  @override
  String get goTipWall => 'Tip: draai een paar vakjes vóór de muur.';

  @override
  String get goTipTail => 'Tip: laat wat ruimte tussen je kop en je staart.';

  @override
  String goTryMode(String mode) {
    return 'PROBEER $mode';
  }

  @override
  String get pfTitle => 'Vertel wat er mis is';

  @override
  String get pfRowSubtitle => 'Gaat direct naar de ontwikkelaar';

  @override
  String get pfControls => 'Besturing';

  @override
  String get pfAds => 'Reclame';

  @override
  String get pfPerformance => 'Traag of haperend';

  @override
  String get pfOther => 'Iets anders';

  @override
  String get pfMessage => 'Wat is er gebeurd?';

  @override
  String get pfMessageOptional => 'Wat is er gebeurd? (optioneel)';

  @override
  String get pfSentWith =>
      'Verstuurd met je spelversie, telefoonmodel en besturingsinstellingen.';

  @override
  String get pfFailed => 'Opslaan is mislukt. Probeer het opnieuw.';

  @override
  String get ccQuestion => 'Hoe voelt de besturing?';

  @override
  String get ccGood => 'Goed';

  @override
  String get ccNotGreat => 'Niet top';

  @override
  String get ccPickTitle => 'Vind wat beter past';

  @override
  String get ccPickBody =>
      'Tik op een besturing om te wisselen. Het wordt meteen bewaard.';

  @override
  String get ccPickDone => 'Klaar';

  @override
  String get raceTitle => 'Race tegen je record';

  @override
  String get raceLine =>
      'Achtervolg een doorzichtige slang van je beste potje. Zelfde eten, geen power-ups.';

  @override
  String get raceSetPace => 'BEPAAL HET TEMPO';

  @override
  String raceAhead(String gap) {
    return '$gap VOOR';
  }

  @override
  String raceBehind(String gap) {
    return '$gap ACHTER';
  }

  @override
  String get raceEven => 'NEK AAN NEK';

  @override
  String get raceAgain => 'Race opnieuw';

  @override
  String get raceCourse => 'Baan';

  @override
  String get raceRival => 'Race tegen';

  @override
  String get raceRivalBest => 'Je record';

  @override
  String get raceRivalLast => 'Laatste race';

  @override
  String get raceNoRun => 'nog geen race';

  @override
  String get raceNewFood => 'Nieuwe volgorde van eten voor deze baan';

  @override
  String get raceNewFoodConfirm =>
      'Dit wist je record op deze baan. Tik nog eens om het te doen.';

  @override
  String get raceStart => 'Race';

  @override
  String get raceTookLead => 'JIJ LIGT NU VOOR';

  @override
  String get raceRivalDone => 'HIER EINDIGDE JE OUDE RACE';

  @override
  String get raceNewBest => 'NIEUW RECORD! GA DOOR';

  @override
  String raceWonBy(String n) {
    return 'GEWONNEN MET $n';
  }

  @override
  String raceLostBy(String n) {
    return 'VERLOREN MET $n';
  }

  @override
  String get raceTied => 'GELIJK';

  @override
  String raceStreak(String n) {
    return 'WINREEKS: $n';
  }

  @override
  String get raceYou => 'Jij';

  @override
  String get shareAppTitle => 'Snake Classic delen';

  @override
  String get shareAppSub => 'Stuur de game naar een vriend';

  @override
  String get shareAppText => 'Ik speel Snake Classic. Kom mijn score verslaan!';

  @override
  String get shareScoreLabel => 'Mijn score delen';

  @override
  String shareScoreText(String score) {
    return 'Ik haalde $score punten in Snake Classic. Kun jij het beter?';
  }

  @override
  String get shareRoomLabel => 'Kamercode delen';

  @override
  String shareRoomText(String code) {
    return 'Speel tegen mij in Snake Classic! Mijn kamercode is $code';
  }

  @override
  String get updCheckTitle => 'Controleren op updates';

  @override
  String updCheckVersion(String version) {
    return 'Versie $version';
  }

  @override
  String get updCheckChecking => 'Controleren…';

  @override
  String get updCheckUpToDate => 'Je hebt de nieuwste versie';

  @override
  String get updCheckFailed => 'Controleren lukt niet. Probeer het later.';

  @override
  String get notifBlockedTitle => 'Meldingen staan uit';

  @override
  String get notifBlockedSub =>
      'Je telefoon blokkeert ze. Tik om ze aan te zetten.';

  @override
  String get updateFailedTitle => 'De update is niet afgerond';

  @override
  String get updateFailedBody =>
      'Je voortgang is veilig en je kunt verder spelen. Probeer het opnieuw of update via Google Play.';

  @override
  String get updateOpenPlay => 'Google Play openen';

  @override
  String get continueRunTitle => 'Verder met je spel?';

  @override
  String continueRunBody(String score, String level) {
    return 'Score $score, level $level. Je slang is precies waar je hem achterliet.';
  }

  @override
  String get continueRunNew => 'NIEUW SPEL';

  @override
  String get mazesTitle => 'Doolhoven';

  @override
  String get mazesHow =>
      '20 doolhoven met elk 3 levens. Houd ze alle 3 voor 3 sterren.';

  @override
  String mazeName(String n) {
    return 'DOOLHOF $n';
  }

  @override
  String mazeGoal(String n) {
    return 'EET ER $n OM TE WINNEN';
  }

  @override
  String get mazeCleared => 'DOOLHOF GEHAALD';

  @override
  String get mazeNext => 'VOLGENDE';

  @override
  String get mazeAll => 'ALLE DOOLHOVEN';

  @override
  String mazeStars(String n) {
    return '$n van 3 sterren';
  }

  @override
  String get mazeLocked => 'Haal eerst het vorige doolhof';

  @override
  String get stepTitle => 'Stappenmodus';

  @override
  String get stepHow =>
      'De slang beweegt alleen als jij dat doet. Bereik de appel voordat je zetten op zijn.';

  @override
  String get stepStart => 'ÉÉN VEEG OF TIK = ÉÉN ZET';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ZETTEN',
      one: '$n ZET',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'GEEN ZETTEN';

  @override
  String get stepOutLine => 'Geen zetten meer. De appel wachtte.';

  @override
  String get stepBoxedTitle => 'VAST';

  @override
  String get stepBoxedLine => 'Slang aan alle kanten. Allemaal van jou.';

  @override
  String get goalsTitle => 'EERSTE DOELEN';

  @override
  String goalEat(int n) {
    return 'Eet $n appels';
  }

  @override
  String goalScore(int n) {
    return 'Haal $n punten in één spel';
  }

  @override
  String get goalPowerUp => 'Pak een power-up';

  @override
  String goalPlay(int n) {
    return 'Speel $n spellen';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nog $n te gaan',
      one: 'De laatste',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Doel gehaald! Nog $n te gaan',
      one: 'Doel gehaald! Nog één',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Haal alle 6 eerste doelen voor de Spruitslang';

  @override
  String get goalsAllDone => 'Alle eerste doelen gehaald';

  @override
  String get goalsEarned => 'De Spruitslang is van jou';

  @override
  String get skinSprout => 'Spruitslang';

  @override
  String get skinSproutDesc =>
      'Een jonge groene slang met twee blaadjes op zijn kop';

  @override
  String get streakForgiven => 'Eén gemiste dag is vergeven';

  @override
  String goBestThenMode(String mode) {
    return 'Nieuw record! Probeer nu $mode';
  }

  @override
  String get practiceTitle => 'PROBEER DAT OPNIEUW';

  @override
  String get practiceHow => 'Oefening. Hier telt niets.';

  @override
  String get practiceMadeIt => 'GELUKT';

  @override
  String get practiceAgain => 'OPNIEUW';

  @override
  String get practiceBack => 'TERUG';

  @override
  String get dailyBoardTitle => 'Bord van de dag';

  @override
  String get dailyBoardHow =>
      'Hetzelfde bord en hetzelfde eten voor iedereen. Je beste potje telt.';

  @override
  String get dailyBoardToday => 'Vandaag';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n spelers',
      one: '$n speler',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'BESTE VANDAAG: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rank van $total';
  }

  @override
  String get dailyBoardSee => 'Bekijk de ranglijst';

  @override
  String get dailyBoardNotPlayed => 'Je hebt hier geen potje';

  @override
  String get dailyBoardWaiting => 'Je beste potje is nog niet verstuurd';

  @override
  String get dailyBoardEmpty => 'Niemand heeft dit bord gespeeld';
}
