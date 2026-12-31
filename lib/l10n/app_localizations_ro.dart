// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get settingsSectionLanguage => 'LIMBĂ';

  @override
  String get languageSystemDefault => 'Limba sistemului';

  @override
  String get languageSystemDefaultSubtitle => 'Folosește limba dispozitivului';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get mpOpponent => 'Adversar';

  @override
  String get mpTimeUpDraw => 'Timpul a expirat — egalitate!';

  @override
  String get mpTimeUpYouWon => 'Timpul a expirat — ai avut scorul mai mare.';

  @override
  String get mpTimeUpYouLost =>
      'Timpul a expirat — adversarul a avut scorul mai mare.';

  @override
  String get mpMutualCrashDraw => 'Ambii șerpi s-au izbit — egalitate!';

  @override
  String get mpMutualCrashYouWon =>
      'Ambii șerpi s-au izbit — scorul tău a decis.';

  @override
  String get mpMutualCrashYouLost =>
      'Ambii șerpi s-au izbit — scorul adversarului a decis.';

  @override
  String get mpMatchCancelled => 'Meciul a fost anulat.';

  @override
  String get mpLastSnakeStanding =>
      'Adversarul s-a izbit. Ești ultimul șarpe rămas!';

  @override
  String get mpDeathWall => 'Te-ai izbit de perete.';

  @override
  String get mpDeathSelf => 'Te-ai izbit de tine.';

  @override
  String get mpDeathOpponent => 'Te-ai izbit de adversar.';

  @override
  String get mpDeathHeadOn => 'Izbitură cap în cap!';

  @override
  String get mpDeathForfeit => 'Prea mult timp fără conexiune — meci pierdut.';

  @override
  String get mpBetterLuck => 'Mai mult noroc data viitoare!';

  @override
  String get mpRewardProcessing => 'Vin recompensele…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Monede: +$count',
      few: 'Monede: +$count',
      one: 'Monede: +$count',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Ieși din meci?';

  @override
  String get mpLeaveGameBody =>
      'Meciul continuă pe server — dacă ieși, îl pierzi.';

  @override
  String get mpLeave => 'Ieși';

  @override
  String get mpReconnecting => 'RECONECTARE…';

  @override
  String get mpReconnectingBody => 'Meciul continuă pe server.';

  @override
  String get mpGetReady => 'PREGĂTEȘTE-TE';

  @override
  String get mpDroppingIntoArena => 'Intri în arenă…';

  @override
  String get mpWaitingPlayer => 'Așteptăm…';

  @override
  String get mpOut => 'AFARĂ';

  @override
  String get mpLength => 'LUNGIME';

  @override
  String get mpReconnectingInline => 'se reconectează…';

  @override
  String get puSpeedBoost => 'Impuls de viteză';

  @override
  String get puInvincibility => 'Invincibilitate';

  @override
  String get puScoreMultiplier => 'Multiplicator de scor';

  @override
  String get puSlowMotion => 'Încetinire';

  @override
  String get homeNoAdReady =>
      'Nicio reclamă disponibilă încă — reîncearcă în câteva secunde.';

  @override
  String get homeFreeSpeedBoostTitle => 'Impuls de viteză gratis';

  @override
  String get homeFreeSpeedBoostBody =>
      'Vezi o reclamă scurtă și primești gratis un Impuls de viteză în echipament. Se activează la 5 secunde după începutul următoarei partide.';

  @override
  String get homeNotNow => 'Nu acum';

  @override
  String get homeWatchAd => 'Vezi reclama';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Impuls de viteză gratis adăugat în echipament!';

  @override
  String get homeAdNotFinished =>
      'Reclama nu s-a terminat — vezi-o până la capăt ca să primești recompensa.';

  @override
  String get homeStartPlaying => 'HAI LA JOC';

  @override
  String get settingsSectionVisual => 'ASPECT';

  @override
  String get settingsSectionNotifications => 'NOTIFICĂRI';

  @override
  String get settingsSectionUserProfile => 'PROFIL';

  @override
  String get settingsSectionHelp => 'AJUTOR ȘI TUTORIAL';

  @override
  String get settingsSectionLegal => 'INFORMAȚII LEGALE';

  @override
  String get settingsSectionPremium => 'FUNCȚII PREMIUM';

  @override
  String get settingsSnapMovement => 'Mișcare în pași';

  @override
  String get settingsSnapMovementSubtitle =>
      'Mergi pătrățel cu pătrățel, ca în original. Virezi în clipa în care apeși.';

  @override
  String get gameTurnLeft => 'Virează la stânga';

  @override
  String get gameTurnRight => 'Virează la dreapta';

  @override
  String get gameTurnControls => 'Butoane de viraj';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Împinge ca să virezi';

  @override
  String get wtControlOptionsTitle => 'Nu-ți place să glisezi?';

  @override
  String get wtControlOptionsMsg =>
      'Preferi butoanele? Pune pauză și alege un D-Pad, două butoane mari de viraj sau un Joystick flotant. Pornește Mișcarea în pași dacă vrei să virezi în clipa în care apeși. Le găsești pe toate și în Setări → Comenzi.';

  @override
  String get insTurnButtons => 'Butoane de viraj';

  @override
  String get insTurnButtonsDesc =>
      'Două butoane mari, câte unul în fiecare colț: stânga și dreapta. Nu te întorci niciodată pe loc';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Atinge oriunde în zona de comenzi și glisează în sus, în jos, la stânga sau la dreapta';

  @override
  String get insSnap => 'Mișcare în pași';

  @override
  String get insSnapDesc =>
      'Mergi pătrățel cu pătrățel, ca în original, și virezi în clipa în care apeși';

  @override
  String get settingsOnScreenControls => 'Comenzi pe ecran';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, butoane de viraj sau Joystick — le alegi la Comenzi';

  @override
  String get settingsDPadPosition => 'Poziția D-Pad-ului';

  @override
  String get settingsDesktopControls => 'Comenzi pe computer/web';

  @override
  String get settingsArrowKeys => 'Tastele săgeți';

  @override
  String get settingsWasdKeys => 'Tastele WASD';

  @override
  String get settingsSpacebar => 'Bara de spațiu';

  @override
  String get settingsMouseClick => 'Clic de mouse';

  @override
  String get settingsChangeDirection => 'Schimbă direcția';

  @override
  String get settingsPauseResume => 'Pune pauză/Continuă';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Comenzi tactile (dacă există)';

  @override
  String get settingsTouchControls => 'Comenzi tactile';

  @override
  String get settingsSwipeGestures => 'Gesturi de glisare';

  @override
  String get settingsTapScreen => 'Atinge ecranul';

  @override
  String get settingsSwipeUp => 'Glisează în sus ↑';

  @override
  String get settingsSwipeDown => 'Glisează în jos ↓';

  @override
  String get settingsSwipeLeft => 'Glisează la stânga ←';

  @override
  String get settingsSwipeRight => 'Glisează la dreapta →';

  @override
  String get settingsMoveSnakeUp => 'Șarpele merge în sus';

  @override
  String get settingsMoveSnakeDown => 'Șarpele merge în jos';

  @override
  String get settingsMoveSnakeLeft => 'Șarpele merge la stânga';

  @override
  String get settingsMoveSnakeRight => 'Șarpele merge la dreapta';

  @override
  String get settingsGameModeLocked =>
      'Termină partida ca să schimbi modul de joc';

  @override
  String get settingsEasyNote =>
      'Pe Ușor primești în continuare monede, XP și realizări — doar recordurile și clasamentele sunt pe pauză.';

  @override
  String get settingsDifficultyLocked =>
      'Termină partida curentă ca să schimbi dificultatea.';

  @override
  String get settingsBoardSizeLocked =>
      'Termină partida ca să schimbi mărimea tablei';

  @override
  String get settingsCrashFeedbackSubtitle => 'Cât timp vezi de ce te-ai izbit';

  @override
  String get settingsScreenShake => 'Vibrația ecranului';

  @override
  String get settingsScreenShakeSubtitle =>
      'Ecranul tremură la izbituri și la momente din joc';

  @override
  String get settingsBrowseThemes => 'VEZI TEMELE';

  @override
  String get settingsSnakeTrail => 'Dâra șarpelui';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Arată o dâră de particule în urma șarpelui';

  @override
  String get settingsSectionDisplay => 'ECRAN';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'max. $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Citim datele ecranului…';

  @override
  String get settingsDisplayCurrentCaption =>
      'Rata de reîmprospătare a ecranului tău în acest moment.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Telefonul tău ține Snake Classic la $rate Hz. Ca să permiți mai mult, alege o rată de reîmprospătare mare în setările de ecran ale telefonului.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Economisirea bateriei e pornită, așa că ecranul poate rămâne la rata standard până o oprești.';

  @override
  String get settingsDisplayThermalNote =>
      'Dispozitivul s-a încălzit. Poate ține o vreme o rată mai mică, ca să se răcească. E normal.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Ecranul ăsta are o singură rată de reîmprospătare, deci nu e nimic de deblocat aici. Jocul e deja cât se poate de fluid pe acest dispozitiv.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic rulează la 60 Hz dacă nu pornești rata mai mare din Sunet și vibrații. Ratele mai mari arată mai fluid și consumă mai multă baterie, iar economisirea energiei de pe dispozitiv are mereu prioritate.';

  @override
  String get settingsDisplaySupportedTitle => 'ACEST ECRAN';

  @override
  String get settingsNotifDailyReminder => 'Memento zilnic';

  @override
  String get settingsNotifTournament => 'Alerte de turneu';

  @override
  String get settingsNotifAchievement => 'Realizări deblocate';

  @override
  String get settingsNotifSocial => 'Noutăți de la prieteni';

  @override
  String get settingsNotifSpecialEvents => 'Evenimente speciale';

  @override
  String get settingsNotSet => 'Nesetat';

  @override
  String get settingsUsername => 'Nume de jucător';

  @override
  String get settingsGuestAccount => 'Cont de invitat';

  @override
  String get accountSwitchTitle => 'Te conectezi la un cont existent?';

  @override
  String get accountSwitchBody =>
      'Dacă ai mai jucat Snake Classic cu acest cont, progresul lui este restaurat și devine cel pe care îl păstrezi. Monedele, scorurile și statisticile de pe acest dispozitiv nu se transferă.\n\nCa să păstrezi progresul de pe acest dispozitiv, folosește un cont cu care nu ai mai jucat.';

  @override
  String get accountSwitchConfirm => 'Conectează-te oricum';

  @override
  String get settingsAuthenticatedAccount => 'Cont conectat';

  @override
  String get accountNotBackedUpTitle => 'Fără copie de rezervă';

  @override
  String get accountNotBackedUpBody =>
      'Progresul ține de această instalare. Conectează-te ca să îl poți recupera după reinstalare sau pe un telefon nou.';

  @override
  String get settingsChangeUsername => 'SCHIMBĂ NUMELE DE JUCĂTOR';

  @override
  String get settingsGuestSignInHint =>
      'Conectează-te ca să păstrezi progresul și să joci cu prietenii';

  @override
  String get settingsUsernameVisibleHint =>
      'Numele tău de jucător apare la prieteni și în clasamente';

  @override
  String get settingsReplayTutorial => 'REIA TUTORIALUL';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Vezi din nou turul de start sau tutorialul jocului';

  @override
  String get settingsAboutCredits => 'DESPRE ȘI CREDITE';

  @override
  String get settingsAboutCreditsSubtitle => 'Versiune, credite și linkuri';

  @override
  String get settingsRateApp => 'EVALUEAZĂ JOCUL';

  @override
  String get settingsRateAppSubtitleIos =>
      'Îți place jocul? Lasă o recenzie în App Store';

  @override
  String get settingsRateAppSubtitle => 'Îți place jocul? Lasă-ne o recenzie!';

  @override
  String get settingsAdPrivacy => 'CONFIDENȚIALITATE ȘI RECLAME';

  @override
  String get settingsAdPrivacySubtitle =>
      'Gestionează acordul pentru reclame personalizate';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Opțiunile de confidențialitate pentru reclame nu sunt disponibile acum.';

  @override
  String get settingsReplayDialogTitle => 'Reia tutorialul';

  @override
  String get settingsReplayDialogBody => 'Ce tutorial vrei să revezi?';

  @override
  String get settingsHomeTour => 'Turul de start';

  @override
  String get settingsGameTutorial => 'Tutorialul jocului';

  @override
  String get settingsPrivacyPolicyTitle => 'Politica de confidențialitate';

  @override
  String get settingsPrivacyPolicyButton => 'POLITICA DE CONFIDENȚIALITATE';

  @override
  String get settingsTermsTitle => 'Termeni de utilizare';

  @override
  String get settingsTermsButton => 'TERMENI DE UTILIZARE';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Plata se percepe din contul tău App Store la confirmarea achiziției. Abonamentul se reînnoiește automat la același preț și pe aceeași durată, dacă nu este anulat cu cel puțin 24 de ore înainte de sfârșitul perioadei curente. Îl poți gestiona sau anula oricând din setările contului, după achiziție.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Plata se percepe din contul tău Google Play la confirmarea achiziției. Abonamentul se reînnoiește automat la același preț și pe aceeași durată, dacă nu este anulat cu cel puțin 24 de ore înainte de sfârșitul perioadei curente. Îl poți gestiona sau anula oricând din setările abonamentelor Google Play, după achiziție.';

  @override
  String get legalTermsEulaLink => 'Termeni de utilizare (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Schimbă numele de jucător';

  @override
  String get settingsCurrentLabel => 'Actual:';

  @override
  String get settingsUsernameDialogBody =>
      'Alege un nume unic, care să te reprezinte în joc.';

  @override
  String get settingsEnterNewUsername => 'Scrie noul nume de jucător';

  @override
  String get settingsUsernameRules =>
      '• 3-20 de caractere\n• Trebuie să înceapă cu o literă\n• Doar litere, cifre și liniuțe de subliniere';

  @override
  String get settingsUsernameUpdateFailed => 'Numele nu a putut fi schimbat';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Numele tău este acum „$name”';
  }

  @override
  String get settingsUpdate => 'Actualizează';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Stare Premium';

  @override
  String get settingsActiveSubscription => 'Abonament activ';

  @override
  String get settingsUnlockPremium => 'Deblochează funcțiile premium';

  @override
  String settingsRenews(String date) {
    return 'Se reînnoiește: $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Treci la Pro';

  @override
  String get settingsRestorePurchases => 'Restaurează achiziții';

  @override
  String get settingsPurchaseHistory => 'Istoric achiziții';

  @override
  String get settingsSnakeCosmetics => 'Aspectul șarpelui';

  @override
  String get settingsBattlePass => 'Battle Pass';

  @override
  String settingsTier(int tier) {
    return 'Treapta $tier';
  }

  @override
  String get settingsRestoring => 'Restaurăm achizițiile...';

  @override
  String get settingsRestored => 'Achizițiile au fost restaurate!';

  @override
  String get settingsRestoreFailed =>
      'Achizițiile nu au putut fi restaurate. Încearcă din nou.';

  @override
  String get settingsNoPurchases => 'Nicio achiziție găsită';

  @override
  String get settingsUnknown => 'Necunoscut';

  @override
  String settingsStatusLine(String status) {
    return 'Stare: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Data: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Achiziția $number';
  }

  @override
  String get settingsDataParseError => 'Eroare la citirea datelor';

  @override
  String get settingsClose => 'Închide';

  @override
  String get settingsHistoryLoadFailed =>
      'Istoricul achizițiilor nu s-a încărcat';

  @override
  String get settingsUnknownDate => 'Dată necunoscută';

  @override
  String get mpLobbyNoFriends =>
      'Încă nu ai prieteni aici — adaugă câțiva din ecranul Amici!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Invită un prieten în camera $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Invitație trimisă: $name!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Invitația nu a fost trimisă — încearcă din nou';

  @override
  String get mpLobbyOffline =>
      'Ești offline. Modul multiplayer are nevoie de internet.';

  @override
  String get mpLobbyGo => 'START!';

  @override
  String get mpLobbyGetReady => 'Pregătește-te!';

  @override
  String get mpLobbyRoomCodeCopied => 'Codul camerei e copiat!';

  @override
  String get mpLobbyFinding => 'CĂUTĂM...';

  @override
  String get mpLobbySearching => 'CĂUTĂM JUCĂTORI...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de juc.',
      few: '$count jucători',
      one: '$count jucător',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Locul la rând: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'CONEXIUNE PIERDUTĂ';

  @override
  String get mpLobbyConnectionLostBody =>
      'Conexiunea a căzut în timp ce căutam.\nVerifică rețeaua Wi-Fi sau datele mobile și încearcă din nou.';

  @override
  String get mpLobbyTimedOutTitle => 'ÎNCĂ NICIUN MECI';

  @override
  String get mpLobbyTimedOutBody =>
      'Căutarea a durat mai mult decât trebuia.\nÎncearcă din nou — de obicei găsim un meci în mai puțin de un minut.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Conexiune pierdută — așteptăm reconectarea…';

  @override
  String get mpLobbyUnreachableTitle => 'NU GĂSIM SERVERUL DE MECIURI';

  @override
  String get mpLobbyUnreachableBody =>
      'Nu am putut contacta serverul.\nVerifică conexiunea și încearcă din nou.';

  @override
  String get mpLobbyGoBack => 'ÎNAPOI';

  @override
  String get mpLobbyTryAgain => 'ÎNCEARCĂ IAR';

  @override
  String get mpLobbyJoinRoom => 'INTRĂ ÎN CAMERĂ';

  @override
  String get mpLobbyEnterRoomCode => 'Scrie codul camerei';

  @override
  String get mpLobbyWaitingForPlayer => 'Așteptăm un jucător...';

  @override
  String get mpLobbyStartGame => 'ÎNCEPE MECIUL';

  @override
  String get mpLobbyWaitingForHost => 'Așteptăm ca gazda să înceapă...';

  @override
  String get mpLobbyReadyDone => 'GATA!';

  @override
  String get mpModeClassicDesc => 'Bătălie Snake tradițională';

  @override
  String get mpModeSpeedDesc => 'Viteza crește pe parcurs';

  @override
  String get mpModeSurvivalDesc => 'Câștigă ultimul șarpe rămas';

  @override
  String get mpModePowerUpDesc => 'Puteri peste tot!';

  @override
  String get mpStatusWaiting => 'Așteaptă';

  @override
  String get mpStatusReady => 'Gata';

  @override
  String get mpStatusPlaying => 'Joacă';

  @override
  String get mpStatusCrashed => 'S-a izbit';

  @override
  String get mpStatusDisconnected => 'Deconectat';

  @override
  String get goNoAdAvailable =>
      'Nicio reclamă disponibilă acum, încearcă puțin mai târziu';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Monede dublate — bonus: +$count!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 Monede bonus pentru vizionare: +$count!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Monede primite din provocările zilnice: $count!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'SCOR DE TURNEU TRIMIS!';

  @override
  String get goRibbonTournamentFailed => 'SCOR NETRIMIS — VERIFICĂ CONEXIUNEA';

  @override
  String get goRibbonTournamentSubmitting => 'TRIMITEM SCORUL DE TURNEU…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Reclamă scurtă înainte de următoarea partidă · monede: +$count';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Urmează o reclamă scurtă înainte de partidă';

  @override
  String get adBreakStarting => 'Începe reclama…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Monede';

  @override
  String get storeTabThemes => 'Teme';

  @override
  String get storeTabSkins => 'Skinuri';

  @override
  String get storeTabTrails => 'Dâre';

  @override
  String get storeTabPowerUps => 'Puteri';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'BONUS ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Abonează-te înainte să se termine Pro gratuit';

  @override
  String get storeMonthly => 'Lunar';

  @override
  String get storeYearly => 'Anual';

  @override
  String get storePerMonth => '/lună';

  @override
  String get storePerYear => '/an';

  @override
  String storeFreeTrialBadge(Object days) {
    return 'Probă gratuită: $days zile';
  }

  @override
  String get storeStartFreeTrial => 'Începe proba gratuită';

  @override
  String storePlanDisplayName(Object title) {
    return 'Plan $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Se verifică…';

  @override
  String get storeYoureOnFreePro => 'Ai Pro gratuit!';

  @override
  String get storeFreePro => 'Pro gratuit';

  @override
  String get storeProMonthly => 'Pro lunar';

  @override
  String get storeKeepPro => 'Păstrează Pro — Abonează-te';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Se încheie curând';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Se încheie în ${days}z ${hours}h';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Se încheie în ${hours}h ${minutes}m';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Se încheie în ${minutes}m';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Începe achiziția: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Abonament indisponibil. Încearcă din nou mai târziu.';

  @override
  String get storePurchaseFailed => 'Achiziția a eșuat. Încearcă din nou.';

  @override
  String get storePurchasePending =>
      'Plată în așteptare. Achiziția se deblochează imediat ce o confirmă magazinul.';

  @override
  String get storeBuyCoins => 'Cumpără Snake Coins';

  @override
  String get storeEarnFreeCoins => 'Câștigă monede gratis';

  @override
  String get storeEarnPlay => 'Joacă o partidă';

  @override
  String get storeEarnPlayReward => '5 monede pe partidă';

  @override
  String get storeEarnDaily => 'Bonus zilnic';

  @override
  String get storeEarnDailyReward => '10-50 de monede pe zi';

  @override
  String get storeEarnAchievements => 'Realizări';

  @override
  String get storeEarnAchievementsReward => 'Monede: 25-100';

  @override
  String get storeEarnTournaments => 'Turnee';

  @override
  String get storeEarnTournamentsReward => 'Monede: 100+';

  @override
  String get storePopularBadge => 'POPULAR';

  @override
  String storeBuyItem(Object name) {
    return 'Cumpără $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '$coins · $price. Cumperi?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Ia - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Începe achiziția pentru $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Produs indisponibil. Încearcă din nou mai târziu.';

  @override
  String get storeUnlockedWithPro => 'Deblocat cu Pro';

  @override
  String get storeIncludedWithPro => 'Inclus în Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Toate temele de aici sunt ale tale cu abonamentul.';

  @override
  String get storeProBannerThemesUpsell =>
      'Abonează-te la Pro și deblochezi toate temele de aici — fără achiziții separate.';

  @override
  String get storeProBannerSkinsOwned =>
      'Toate skinurile de aici sunt ale tale cu abonamentul.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Abonează-te la Pro și deblochezi toate skinurile de aici — fără achiziții separate.';

  @override
  String get storeProBannerTrailsOwned =>
      'Toate dârele de aici sunt ale tale cu abonamentul.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Abonează-te la Pro și deblochezi toate dârele de aici — fără achiziții separate.';

  @override
  String get storePremiumThemes => 'Teme premium';

  @override
  String get storeFreeThemes => 'Teme gratuite';

  @override
  String get storeFreeThemesSubtitle =>
      'Mereu disponibile — revino la ele oricând.';

  @override
  String get storeAllThemesBundle => 'Pachet cu toate temele';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Toate cele 6 teme premium · economie 33%';

  @override
  String get storeRemoveAdsTitle => 'Fără reclame';

  @override
  String get storeRemoveAdsSubtitle =>
      'O singură plată · fără bannere sau reclame pop-up. Reclamele bonus rămân opționale.';

  @override
  String get storeRemoveAdsOwned => 'RECLAME ELIMINATE';

  @override
  String get storePillVerifying => 'SE VERIFICĂ';

  @override
  String get storePillOwned => 'DEȚINUT';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRATIS';

  @override
  String get storePillActive => 'ACTIV';

  @override
  String get storePillApply => 'APLICĂ';

  @override
  String get storeThemeDescClassic => 'Aspectul original';

  @override
  String get storeThemeDescModern => 'Simplu și minimalist';

  @override
  String get storeThemeDescNeon => 'Nopți cu lumini de neon';

  @override
  String get storeThemeDescRetro => 'Arcade neon din anii \'80';

  @override
  String get storeThemeDescSpace => 'Cer cosmic plin de stele';

  @override
  String get storeThemeDescOcean => 'Albastru de adânc';

  @override
  String get storeThemeDescCyberpunk => 'Cyan electric și roz';

  @override
  String get storeThemeDescForest => 'Junglă de smarald';

  @override
  String get storeThemeDescDesert => 'Canion + verde de cactus';

  @override
  String get storeThemeDescCrystal => 'Albastru de gheață';

  @override
  String get storeThemeDescMiamiNights => 'Apus de neon și nopți cu palmieri';

  @override
  String get promoMiamiTitle => 'TEMĂ NOUĂ';

  @override
  String promoMiamiBody(String date) {
    return 'Cea mai mare lansare de joc a anului merită un apus. Miami Nights a sosit: neon, palmieri și un șarpe roz. Gratis pentru toți până pe $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Sigur? Acum nu costă nimic și te joci cu ea până pe $date. După aceea se vinde.';
  }

  @override
  String get promoMiamiSureYes => 'Bine, o încerc';

  @override
  String get promoMiamiSureNo => 'Nu, mersi';

  @override
  String get promoMiamiTry => 'Încearc-o gratis';

  @override
  String promoSleightherBody(String date) {
    return 'Zăpadă, brazi și luminițe pe tablă. Sleighther e gratis pentru toți până pe $date, apoi dispare.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Gratis pentru toți până pe $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Deblochezi $name cu $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Verificăm achiziția: $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Tema nu e disponibilă. Încearcă mai târziu.';

  @override
  String get storeItemNotAvailable =>
      'Articol indisponibil. Încearcă mai târziu.';

  @override
  String storeEquippedToast(Object name) {
    return 'Ai ales $name';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Deblochezi $name definitiv? Preț în monede: $coins';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name: al tău și activ!';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Monede care îți lipsesc: $coins';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Ultimele tale monede încă se sincronizează. Încearcă din nou imediat.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Prețul tocmai s-a schimbat. Verifică noul preț și încearcă din nou.';

  @override
  String get storeWeeklyPicks => 'Alegerile săptămânii';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Aceleași articole și prețuri pentru toți. Altele noi pe $date.';
  }

  @override
  String get storeWeeklySale => 'OFERTĂ';

  @override
  String get storeCoinLadder => 'Mai multe pe monede';

  @override
  String coinGoalAffordable(String item) {
    return 'Îți permiți acum: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ → $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Cumpărăturile cu monede au nevoie de internet.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Ești offline. Achizițiile au nevoie de conexiune la internet.';

  @override
  String get storeOfflineUsdNotice =>
      'Ești offline, așa că prețurile apar în dolari americani și pot diferi de prețul local. Achizițiile au nevoie de conexiune la internet.';

  @override
  String get storeUsdPricesNotice =>
      'Prețurile din magazin nu s-au încărcat, așa că apar în dolari americani și pot diferi de prețul local.';

  @override
  String get storePurchaseNeedsConnection =>
      'Magazinul nu poate fi accesat acum. Verifică conexiunea la internet și încearcă din nou.';

  @override
  String get storeCoinCosmeticBusy =>
      'Magazinul e ocupat. Nu ți s-a luat nimic, încearcă din nou.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Articolul nu poate fi cumpărat cu monede acum.';

  @override
  String get dbItemSpeedBoost => 'Impuls de viteză';

  @override
  String get dbItemXpBoost => '2× XP de sezon · 24 h';

  @override
  String get dbItemThemeDay => 'Temă premium · 1 zi';

  @override
  String get storeTrialStart => 'Probează 1 zi · 2 reclame';

  @override
  String get storeTrialOneLeft => 'Probează 1 zi · încă 1 reclamă';

  @override
  String get storeTrialHalfToast => 'Încă o reclamă și e al tău pentru o zi.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name: al tău pentru 24 de ore!';
  }

  @override
  String get storePreview => 'Previzualizare';

  @override
  String get storePreviewTitle => 'Previzualizare';

  @override
  String get storePreviewInGame => 'În joc';

  @override
  String get storePreviewHome => 'Acasă';

  @override
  String get storePreviewNote =>
      'Doar o privire. Nimic nu se schimbă până nu cumperi sau aplici.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Din nou peste $days z';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Al tău încă $hours h · cumpără ca să păstrezi';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · încă $hours h';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Impuls de viteză gratis adăugat în inventar!';

  @override
  String get storeWatchAdTitle => 'Vezi o reclamă — Impuls de viteză gratis';

  @override
  String get storeWatchAdReady => 'Adaugă 1 Impuls de viteză în echipament';

  @override
  String get storeWatchAdNotReady => 'Nicio reclamă disponibilă acum';

  @override
  String get puSpeedBoostDesc =>
      'Șarpe mai rapid și puncte 2× timp de 9 secunde (fără puncte bonus în turnee).';

  @override
  String get puInvincibilityDesc =>
      'Treci prin pereți și prin tine timp de 8 secunde.';

  @override
  String get puScoreMultiplierDesc => 'Puncte duble timp de 13 secunde.';

  @override
  String get puSlowMotionDesc =>
      'Încetinește jocul pentru precizie (10 secunde).';

  @override
  String get puMagnet => 'Magnet';

  @override
  String get puMagnetDesc =>
      'Îți trage mâncarea din apropiere în gură (10 secunde).';

  @override
  String get puRewind => 'Derulare înapoi';

  @override
  String get puRewindDesc =>
      'Așteaptă până te izbești, apoi te duce 2 secunde înapoi. O dată pe partidă.';

  @override
  String get storePowerUpsInfo =>
      'Cumpără cu monede, apoi pune una în ECHIPAMENT, pe ecranul Pregătire, înainte de partidă — se activează la 5 s de la start.';

  @override
  String get storePowerUps => 'Puteri';

  @override
  String get storePowerUpBundles => 'Pachete de puteri';

  @override
  String get storeBundlesSubtitle =>
      'Deblochează mai multe tipuri de puteri la preț redus.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Prea puține monede!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Cumperi 1 $name? Monede: $cost';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Cumpără - monede: $cost';
  }

  @override
  String get storePurchaseFailedRetry => 'Achiziția a eșuat. Încearcă din nou.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name e în echipamentul tău!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return 'Monede: $count';
  }

  @override
  String get storeBuyUpper => 'CUMPĂRĂ';

  @override
  String get storeNeedCoins => 'LIPSESC MONEDE';

  @override
  String storeBundleUnlocked(Object name) {
    return 'Ai deblocat $name!';
  }

  @override
  String get modeClassic => 'Clasic';

  @override
  String get modeZen => 'Modul Zen';

  @override
  String get modeSpeedChallenge => 'Proba de viteză';

  @override
  String get modeMultiFood => 'Festin';

  @override
  String get modeSurvival => 'Supraviețuire';

  @override
  String get modeTimeAttack => 'Contra timpului';

  @override
  String get modePowerUpMadness => 'Nebunia puterilor';

  @override
  String get modePerfectGame => 'Joc perfect';

  @override
  String get modeClassicDesc => 'Jocul Snake clasic, cu pereți';

  @override
  String get modeZenDesc =>
      'Fără pereți - ieși printr-o parte, intri prin alta';

  @override
  String get modeSpeedChallengeDesc =>
      'Viteza crește rapid, pentru o provocare maximă';

  @override
  String get modeMultiFoodDesc => 'Mai multe gustări apar deodată pe tablă';

  @override
  String get modeSurvivalDesc => 'Rezistă cât mai mult, cu vieți limitate';

  @override
  String get modeTimeAttackDesc => 'Fă cât mai multe puncte în timp limitat';

  @override
  String get modePowerUpMadnessDesc =>
      'Puterile apar mult mai des — bucură-te de haos';

  @override
  String get modePerfectGameDesc =>
      'Nu-ți traversa niciodată urma. Un pas pe un pătrățel deja vizitat încheie partida.';

  @override
  String get diffEasy => 'Ușor';

  @override
  String get diffNormal => 'Normal';

  @override
  String get diffHard => 'Greu';

  @override
  String get diffEasyDesc =>
      'Un șarpe mai lent, de început. Scorurile nu intră în clasamente.';

  @override
  String get diffNormalDesc => 'Ritmul original Snake Classic.';

  @override
  String get diffHardDesc => 'Pornește repede și tot accelerează.';

  @override
  String get themeClassic => 'Clasic';

  @override
  String get themeModern => 'Modern';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Spațiu';

  @override
  String get themeOcean => 'Ocean';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Pădure';

  @override
  String get themeDesert => 'Deșert';

  @override
  String get themeCrystal => 'Cristal';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Temă de iarnă limitată: ninsoare și luminițe';

  @override
  String get sleightherNotifTitle => 'Sleighther a sosit ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'O temă de iarnă gratuită, doar până pe $date. Atinge ca s-o încerci.';
  }

  @override
  String get dpadLeft => 'Stânga';

  @override
  String get dpadCenter => 'Centru';

  @override
  String get dpadRight => 'Dreapta';

  @override
  String get mpModeClassicBattle => 'Bătălie clasică';

  @override
  String get mpModeSpeedRun => 'Cursă de viteză';

  @override
  String get mpModeSurvivalMode => 'Supraviețuire';

  @override
  String get mpModePowerUpMadnessName => 'Nebunia puterilor';

  @override
  String get commonClose => 'Închide';

  @override
  String get commonRetry => 'Încearcă iar';

  @override
  String get pfSigningOut => 'Te deconectăm...';

  @override
  String get pfStatistics => 'Statistici';

  @override
  String get pfReplays => 'Reluări';

  @override
  String get pfLoadingStats => 'Se încarcă statisticile...';

  @override
  String get pfPowerUps => 'Puteri';

  @override
  String get pfUpgradeTitle => 'Treci la un cont Google';

  @override
  String get pfUpgradeSubtitle =>
      'Salvează progresul și sincronizează-l între dispozitive';

  @override
  String get pfBenefitSync => 'Progres sincronizat';

  @override
  String get pfBenefitSyncSub => 'între dispozitive';

  @override
  String get pfBenefitLeaderboards => 'Clasamente globale';

  @override
  String get pfBenefitLeaderboardsSub => 'joacă împotriva lumii';

  @override
  String get pfBenefitSocial => 'Prieteni și social';

  @override
  String get pfBenefitSocialSub => 'ține legătura cu alții';

  @override
  String get pfSignInGoogle => 'Conectează-te cu Google';

  @override
  String get pfSignInApple => 'Conectează-te cu Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de reluări salvate',
      few: '$count reluări salvate',
      one: '$count reluare salvată',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Gestionarea contului';

  @override
  String get pfSignOut => 'Deconectare';

  @override
  String get pfDeleteAccount => 'Șterge contul';

  @override
  String get pfDangerZone => 'ZONĂ PERICULOASĂ';

  @override
  String get pfDangerZoneNote =>
      'Îți șterge definitiv contul și progresul. Nu poate fi anulat.';

  @override
  String get pfAppleUpgradeSuccess => 'Ai trecut la un cont Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Acest Apple ID are deja un cont. Deconectează-te, apoi conectează-te cu Apple.';

  @override
  String get pfUpgradeFailed =>
      'Trecerea la noul cont a eșuat. Încearcă din nou.';

  @override
  String get pfUpgradeError => 'A apărut o eroare la trecerea la noul cont.';

  @override
  String get pfGoogleUpgradeSuccess => 'Ai trecut la un cont Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Ștergi contul?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Contul tău și tot ce ține de el se șterg definitiv:\n\n• Recorduri și statistici\n• Monede și articole cumpărate\n• Teme, skinuri, dâre și puteri\n• Progresul din Battle Pass și provocări\n• Locurile din clasamente și prietenii\n\nAcțiunea nu poate fi anulată. Abonamentele active trebuie anulate separat, din setările $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'magazinului de aplicații al dispozitivului';

  @override
  String get pfAccountDeleted => 'Contul tău a fost șters definitiv.';

  @override
  String get pfDeleteFailed =>
      'Contul nu a putut fi șters. Verifică conexiunea și încearcă din nou.';

  @override
  String get pfDeleteForever => 'Șterge definitiv';

  @override
  String get pfSignOutBody =>
      'Sigur vrei să te deconectezi?\n\nProgresul rămâne salvat dacă te-ai conectat cu Google.';

  @override
  String get pfSignedOut => 'Te-ai deconectat 👋';

  @override
  String get stLoading => 'Se încarcă statisticile...';

  @override
  String get stPerformanceOverview => 'Rezultate pe scurt';

  @override
  String get stTotalGames => 'Total partide';

  @override
  String get stWinStreak => 'Serie de victorii';

  @override
  String get stGameActivity => 'Activitate';

  @override
  String get stLongestGame => 'Cea mai lungă partidă';

  @override
  String get stHighestLevel => 'Nivel maxim';

  @override
  String get stPerfectGames => 'Partide perfecte';

  @override
  String get stFoodPowerUps => 'Mâncare și puteri';

  @override
  String get stPowerUpsUsed => 'Puteri folosite';

  @override
  String get stFavoriteFood => 'Mâncare favorită';

  @override
  String get stFavoritePowerUp => 'Putere favorită';

  @override
  String get stPerformanceTrends => 'Evoluția rezultatelor';

  @override
  String get stOverallTrend => 'Tendință generală';

  @override
  String get stRecentAverage => 'Media recentă';

  @override
  String get stBestRecent => 'Cel mai bun recent';

  @override
  String get stConsistency => 'Constanță';

  @override
  String get stPlayPatterns => 'Cum joci (ultimele 7 zile)';

  @override
  String get stWeeklyTime => 'Timp săptămânal';

  @override
  String get stMostActiveDay => 'Cea mai activă zi';

  @override
  String get stDailyActivity => 'Activitate zilnică';

  @override
  String get stAchievementProgress => 'Progresul realizărilor';

  @override
  String get stResetStatistics => 'RESETEAZĂ STATISTICILE';

  @override
  String get stResetTitle => 'Resetezi statisticile?';

  @override
  String get stResetBody =>
      'Toate statisticile tale din joc se șterg definitiv. Acțiunea nu poate fi anulată.';

  @override
  String get stReset => 'Resetează';

  @override
  String get stNA => 'N/A';

  @override
  String get stExcellent => 'Excelent';

  @override
  String get stGood => 'Bine';

  @override
  String get stFair => 'Acceptabil';

  @override
  String get stPoor => 'Slab';

  @override
  String get stNone => 'Nimic';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ultimele $count de partide',
      few: 'ultimele $count partide',
      one: 'ultima partidă',
    );
    return 'Progres ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent gata';
  }

  @override
  String get stInsights => 'Sfaturi pentru tine';

  @override
  String get stInsightPlayMore =>
      'Joacă mai multe partide ca să primești sfaturi pe măsură!';

  @override
  String get stInsightImproving => 'Bravo! Rezultatele tale sunt în creștere.';

  @override
  String get stInsightAboveAverage =>
      'Partidele tale recente sunt mult peste media ta.';

  @override
  String get stInsightDeclined =>
      'Rezultatele au scăzut în ultima vreme. Puțin antrenament ajută.';

  @override
  String get stInsightPractice =>
      'Încearcă să eviți izbiturile și să-ți plănuiești mișcările din timp.';

  @override
  String get stInsightStable =>
      'Rezultatele tale sunt stabile. Provoacă-te să crești!';

  @override
  String get stInsightPotential =>
      'Ai potențial de recorduri - lucrează la constanță.';

  @override
  String get stInsightSolid => 'Ai rezultate solide în partidele recente.';

  @override
  String get frTitle => 'Amici';

  @override
  String get frBlockedUsers => 'Utilizatori blocați';

  @override
  String get frSearchHint => 'Caută după nume sau e-mail...';

  @override
  String get frSearching => 'Căutăm...';

  @override
  String get frSearchTitle => 'Caută prieteni';

  @override
  String get frSearchSubtitle =>
      'Scrie un nume sau un e-mail ca să găsești prieteni';

  @override
  String get frNoUsersFound => 'Niciun utilizator găsit';

  @override
  String get frNoUsersFoundSub => 'Încearcă alt nume sau alt e-mail';

  @override
  String get frRequests => 'Cereri';

  @override
  String get frSearch => 'Caută';

  @override
  String get frNoCacheYet => 'Încă nesalvat aici';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Actualizat $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · actualizarea a eșuat, atinge ca să reîncerci';
  }

  @override
  String get frJustNow => 'chiar acum';

  @override
  String frSecondsAgo(Object count) {
    return 'acum ${count}s';
  }

  @override
  String frMinutesAgo(Object count) {
    return 'acum ${count}m';
  }

  @override
  String frHoursAgo(Object count) {
    return 'acum ${count}h';
  }

  @override
  String frDaysAgo(Object count) {
    return 'acum ${count}z';
  }

  @override
  String get frLoadingFriends => 'Se încarcă prietenii...';

  @override
  String get frNoFriendsYet => 'Niciun prieten încă';

  @override
  String get frNoFriendsSub => 'Caută jucători și adaugă-i ca prieteni!';

  @override
  String get frNoRequests => 'Nicio cerere de prietenie';

  @override
  String get frNoRequestsSub => 'Cererile de prietenie vor apărea aici';

  @override
  String get frChallengeMenu => 'Provoacă la un meci';

  @override
  String get frViewProfile => 'Vezi profilul';

  @override
  String get frRemoveFriend => 'Elimină prietenul';

  @override
  String get frBlockUser => 'Blochează';

  @override
  String frReceivedHeader(Object count) {
    return 'Primite ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Trimise ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Partide: $count',
      few: 'Partide: $count',
      one: 'Partide: $count',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Trimisă $date';
  }

  @override
  String get frPending => 'Așteaptă';

  @override
  String get frCancelRequest => 'Anulează cererea';

  @override
  String get frReject => 'Refuză';

  @override
  String get frAccept => 'Acceptă';

  @override
  String get frAlreadyFriends => '✓ Amici';

  @override
  String get frAddFriend => 'Adaugă';

  @override
  String get frSendRequestFailed =>
      'Cererea nu a fost trimisă — verifică conexiunea și încearcă din nou';

  @override
  String get frAcceptFailed =>
      'Cererea nu a fost acceptată — verifică conexiunea și încearcă din nou';

  @override
  String get frRejectFailed =>
      'Cererea nu a fost refuzată — verifică conexiunea și încearcă din nou';

  @override
  String get frCancelFailed =>
      'Cererea nu a fost anulată — verifică conexiunea și încearcă din nou';

  @override
  String get frBlockFailed =>
      'Utilizatorul nu a fost blocat — verifică conexiunea și încearcă din nou';

  @override
  String get frSignInSocial =>
      'Conectează-te ca să adaugi prieteni și să folosești funcțiile sociale';

  @override
  String get frRequestSent => 'Cerere de prietenie trimisă!';

  @override
  String get frRequestAccepted => 'Cerere de prietenie acceptată!';

  @override
  String get frRequestRejected => 'Cerere de prietenie refuzată';

  @override
  String get frRequestCancelled => 'Cerere de prietenie anulată';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Provocare trimisă: $name!';
  }

  @override
  String get frChallengeFailed =>
      'Provocarea nu a fost trimisă — încearcă din nou';

  @override
  String frBlocked(Object name) {
    return '$name: blocat';
  }

  @override
  String frUnblocked(Object name) {
    return '$name: deblocat';
  }

  @override
  String get frUnblockFailed => 'Deblocarea a eșuat — încearcă din nou';

  @override
  String frRemoved(Object name) {
    return '$name nu mai e la prieteni';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Blochezi $name?';
  }

  @override
  String get frBlockBody =>
      'Va dispărea din lista ta de prieteni și nu îți va mai putea trimite cereri de prietenie sau provocări la meci. Nu va primi nicio notificare.';

  @override
  String get frBlock => 'Blochează';

  @override
  String get frNoBlocked => 'Nu ai blocat pe nimeni.';

  @override
  String get frUnblock => 'Deblochează';

  @override
  String frHighScoreLine(Object score) {
    return 'Record: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Total partide: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Nivel: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Stare: „$status”';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Elimini $name din lista de prieteni?';
  }

  @override
  String get frRemove => 'Elimină';

  @override
  String get frLeaderboardSubtitle => 'Întrece-te cu prietenii';

  @override
  String get frLoadingLeaderboard => 'Se încarcă clasamentul...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Adaugă prieteni ca să vezi clasamentul vostru privat!';

  @override
  String get frAddFriends => 'Adaugă prieteni';

  @override
  String get tnTitle => 'Turnee';

  @override
  String get tnActive => 'Active';

  @override
  String get tnHistory => 'Istoric';

  @override
  String get tnMyStats => 'Statisticile mele';

  @override
  String get tnLoading => 'Se încarcă turneele...';

  @override
  String get tnNoActive => 'Niciun turneu activ';

  @override
  String get tnNoActiveSub => 'Revino mai târziu pentru turnee noi!';

  @override
  String get tnNoHistory => 'Niciun turneu în istoric';

  @override
  String get tnNoHistorySub => 'Participă la turnee ca să-ți vezi istoricul!';

  @override
  String get tnNoStats => 'Nicio statistică de turneu';

  @override
  String get tnNoStatsSub => 'Intră în turnee ca să-ți urmărești progresul!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return 'Jucători: $current/$max';
  }

  @override
  String get tnJoined => 'Participi';

  @override
  String tnBestScoreChip(Object score) {
    return 'Record: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Locul $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recompense disponibile: $count',
      few: 'Recompense disponibile: $count',
      one: '$count recompensă disponibilă',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Vezi detaliile →';

  @override
  String get tnOverviewCard => 'Rezumatul turneelor';

  @override
  String get tnWins => 'Victorii';

  @override
  String get tnTopThree => 'Clasări în top 3';

  @override
  String get tnBestScore => 'Cel mai bun scor';

  @override
  String get tnDetailedStats => 'Statistici detaliate';

  @override
  String get tnTotalAttempts => 'Total încercări';

  @override
  String get tnWinRate => 'Rată de victorie';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Rezultat mediu';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Turneul nu a fost găsit';

  @override
  String get tnLoadFailed => 'Turneul nu s-a încărcat';

  @override
  String get tnLoadingTournament => 'Se încarcă turneul...';

  @override
  String get tnGoBack => 'Înapoi';

  @override
  String get tnParticipating => 'Participi!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Record: $score • Încercări: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Locul $rank';
  }

  @override
  String get tnOverview => 'Rezumat';

  @override
  String get tnLeaderboard => 'Clasament';

  @override
  String get tnRules => 'Reguli';

  @override
  String get tnLeaderboardFailed => 'Clasamentul nu s-a încărcat';

  @override
  String get tnCheckConnection => 'Verifică conexiunea și încearcă din nou.';

  @override
  String get tnNoParticipants => 'Niciun participant încă';

  @override
  String get tnBeFirst => 'Intră înaintea tuturor!';

  @override
  String get tnDescription => 'Descriere';

  @override
  String get tnRewards => 'Recompense';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Încercări: $count',
      few: '$count încercări',
      one: '$count încercare',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Regulile turneului';

  @override
  String get tnScoringSystem => 'Sistem de punctaj';

  @override
  String get tnScoringBody =>
      'Cel mai mare scor al tău din perioada turneului contează pentru clasamentul final. Poți juca de mai multe ori ca să-ți îmbunătățești scorul.';

  @override
  String get tnJoining => 'INTRI…';

  @override
  String get tnJoin => 'INTRĂ ÎN TURNEU';

  @override
  String get tnPlayNow => 'JOACĂ ACUM';

  @override
  String get tnProUnlimited => 'Pro · Intrări nelimitate';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Intrări rămase: $count';
  }

  @override
  String get tnNoEntries => 'Fără intrări — atinge INTRĂ ca să cumperi';

  @override
  String tnStarts(Object time) {
    return 'Începe: $time';
  }

  @override
  String get tnRule1 =>
      'Joacă în perioada turneului ca scorurile să fie luate în calcul';

  @override
  String get tnRule2 =>
      'Poți juca de mai multe ori - contează doar cel mai mare scor';

  @override
  String get tnRule3 => 'Trebuie să te conectezi ca să participi';

  @override
  String get tnRule4 =>
      'Clasamentul final se stabilește la sfârșitul turneului';

  @override
  String get tnRuleSpeed => 'Viteza crește rapid la fiecare 10 puncte';

  @override
  String get tnRuleSurvival => 'Scorul ține de cât reziști, nu de cât mănânci';

  @override
  String get tnRuleNoWalls =>
      'Șarpele iese printr-o margine și intră prin cealaltă, fără să se izbească';

  @override
  String get tnRulePowerUps => 'Puterile apar la fiecare 5 secunde';

  @override
  String get tnRulePerfect => 'Orice izbitură încheie imediat partida';

  @override
  String get tnRuleClassic => 'Se aplică regulile Snake standard';

  @override
  String get tnJoinSuccess => 'Ai intrat în turneu!';

  @override
  String get tnJoinFailed => 'Nu ai putut intra în turneu';

  @override
  String get tnJoinError => 'Eroare la intrarea în turneu';

  @override
  String get tnTierBronze => 'Bronz';

  @override
  String get tnTierSilver => 'Argint';

  @override
  String get tnTierGold => 'Aur';

  @override
  String get tnEntryRequired => 'Intrare necesară';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Ai nevoie de o intrare de $tier pentru acest turneu.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Intrări de $tier: $count';
  }

  @override
  String get tnProUnlimitedNote => 'Abonații Pro au acces nelimitat la turnee.';

  @override
  String get tnFreeBronzeAdded => '🎉 Ai primit o intrare de Bronz gratis!';

  @override
  String get tnFreeEntryAd => 'Intrare gratis (reclamă)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Ia o intrare de $tier - $price';
  }

  @override
  String get acLocked => 'Blocat';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% gata';
  }

  @override
  String get acEmpty => 'Nicio realizare aici';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Recente';

  @override
  String get rpBest => 'Top';

  @override
  String get rpCrashes => 'Izbituri';

  @override
  String get rpLoading => 'Se încarcă reluările...';

  @override
  String get rpNoRecent => 'Nicio reluare recentă';

  @override
  String get rpNoBest => 'Nicio reluare cu record';

  @override
  String get rpNoCrashes => 'Nicio reluare cu izbituri';

  @override
  String get rpEmptySub => 'Joacă vreo câteva partide și apar reluările!';

  @override
  String get rpScore => 'Scor';

  @override
  String get rpDuration => 'Durată';

  @override
  String get rpFood => 'Mâncare';

  @override
  String get rpFrames => 'Cadre';

  @override
  String get rpMaxLength => 'Lungime maximă';

  @override
  String get rpWatch => 'Vezi';

  @override
  String get rpYesterday => 'Ieri';

  @override
  String get rpDeleteTitle => 'Șterge reluarea';

  @override
  String rpDeleteBody(Object date) {
    return 'Ștergi reluarea din $date?';
  }

  @override
  String get rpDelete => 'Șterge';

  @override
  String get rpDeleted => 'Reluare ștearsă';

  @override
  String get rpDeleteFailed => 'Reluarea nu a putut fi ștearsă';

  @override
  String get lbWeeklySub =>
      'După cel mai bun scor dintr-o partidă din săptămâna asta (se resetează duminică)';

  @override
  String get lbLoadingGlobal => 'Se încarcă clasamentul global...';

  @override
  String get lbLoadingWeekly => 'Se încarcă clasamentul săptămânal...';

  @override
  String get lbNoScores => 'Niciun scor încă';

  @override
  String get lbNoWeekly => 'Niciun scor săptămâna asta';

  @override
  String get lbPlayThisWeek => 'Joacă săptămâna asta ca să apari aici!';

  @override
  String get lbAnonymous => 'Anonim';

  @override
  String get lbPts => 'pct.';

  @override
  String bpClaimedToast(Object name) {
    return '$name: primit!';
  }

  @override
  String get bpLoading => 'Se încarcă Battle Pass...';

  @override
  String get bpXpEarned => '+50 XP pentru Battle Pass!';

  @override
  String bpHoursLeft(Object hours) {
    return 'încă ${hours}h';
  }

  @override
  String get bpSeasonCompleteUpper => 'SEZON ÎNCHEIAT';

  @override
  String get bpSeasonCosmicSerpent => 'Sezonul Șarpelui Cosmic';

  @override
  String get bpUnlockedEverything =>
      'Ai deblocat toate treptele acestui sezon.';

  @override
  String bpTierN(Object tier) {
    return 'Treapta $tier';
  }

  @override
  String get bpUnlockWithPro => 'DEBLOCHEAZĂ CU PRO';

  @override
  String get bpAvailableNow => 'DISPONIBIL ACUM';

  @override
  String bpTierAbbrev(Object tier) {
    return 'T$tier';
  }

  @override
  String get bpClaim => 'REVENDICĂ';

  @override
  String get bpPremiumWaiting => 'Te așteaptă recompense premium';

  @override
  String get bpSubscribeToClaim => 'Abonează-te la Pro și sunt ale tale.';

  @override
  String get bpHideTiers => 'Ascunde treptele';

  @override
  String bpViewAllTiers(Object count) {
    return 'Vezi toate treptele ($count)';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'TREAPTA $tier';
  }

  @override
  String get bpUnlocked => 'Deblocat';

  @override
  String bpReachTier(Object tier) {
    return 'Ajungi la treapta $tier și deblochezi';
  }

  @override
  String get bpBetweenSeasons => 'Între sezoane';

  @override
  String get bpNoSeasonBody =>
      'Acum nu e niciun Battle Pass activ — următorul sezon începe automat. Revino în curând.';

  @override
  String get bpCheckNewSeason => 'Caută un sezon nou';

  @override
  String get pbActiveSub => 'Ai acces la toate funcțiile premium';

  @override
  String get pbYourPlan => 'Planul tău';

  @override
  String get pbPlanMonthly => 'Lunar';

  @override
  String get pbPlanYearly => 'Anual';

  @override
  String pbRenewsOn(Object date) {
    return 'Se reînnoiește: $date';
  }

  @override
  String get pbSwitchToYearly => 'Treci la anual';

  @override
  String get pbSwitchToMonthly => 'Treci la lunar';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Începe azi. Restul lunii se scade din preț, iar un an costă mai puțin decât 12 luni.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Începe când se termină anul plătit. Azi nu plătești nimic.';

  @override
  String get pbManageSubscription => 'Gestionează abonament';

  @override
  String get pbManageBlurb => 'Anulează sau schimbă plata în magazin';

  @override
  String get pbSwitchedToYearly => 'Ai trecut la anual';

  @override
  String get pbSwitchedToMonthly => 'Planul lunar începe la finalul perioadei';

  @override
  String get pbAllUnlocked => 'Totul de mai jos e al tău';

  @override
  String get pbFeatLucky => 'Nas norocos — mai multă mâncare specială';

  @override
  String get pbFeatLuckyDesc =>
      '+50% șanse să apară mâncarea specială rară, de 50 de puncte, în fiecare partidă';

  @override
  String get pbFeatPowerUps => 'Mai multe puteri în joc';

  @override
  String get pbFeatPowerUpsDesc => 'Puterile apar pe tablă cu 30% mai des';

  @override
  String get pbFeatTournament => 'Turnee';

  @override
  String get pbFeatTournamentDesc =>
      'Intri gratis în toate turneele cât ai Pro, plus câte o intrare de Bronz, Argint și Aur în fiecare perioadă de facturare — rămân ale tale';

  @override
  String get pbNotAvailable => 'Abonament premium indisponibil';

  @override
  String get eaTitleSignIn => 'Conectare cu e-mail';

  @override
  String get eaExplainer =>
      'Adaugă la cont un e-mail și o parolă ca să poți cumpăra articole, să restaurezi după reinstalare și să te conectezi de pe orice dispozitiv.';

  @override
  String get eaLinkExisting => 'Asociază existent';

  @override
  String get eaSignIn => 'Conectare';

  @override
  String get eaCreateAccount => 'Creează cont';

  @override
  String get eaForgotPassword => 'Ai uitat parola?';

  @override
  String get eaLinkToExisting => 'Asociază cu un cont existent';

  @override
  String get eaMinChars => 'Cel puțin 8 caractere';

  @override
  String eaMinCharsN(Object count) {
    return 'Minimum de caractere: $count';
  }

  @override
  String get eaCreateAndLink => 'Creează și asociază contul';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'E-mailul e obligatoriu';

  @override
  String get eaEmailInvalid => 'Scrie un e-mail valid';

  @override
  String get eaPassword => 'Parolă';

  @override
  String get eaPasswordRequired => 'Parola e obligatorie';

  @override
  String get eaForgotFirst =>
      'Scrie mai întâi e-mailul mai sus, apoi atinge „Ai uitat parola?”.';

  @override
  String eaResetSent(Object email) {
    return 'Am trimis e-mailul de resetare a parolei la $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Adresa de e-mail nu este validă.';

  @override
  String get eaErrDisabled => 'Acest cont a fost dezactivat.';

  @override
  String get eaErrNoAccount => 'Niciun cont găsit cu acest e-mail.';

  @override
  String get eaErrWrongCreds => 'E-mail sau parolă greșită.';

  @override
  String get eaErrEmailInUse =>
      'Există deja un cont cu acest e-mail. Încearcă să te conectezi.';

  @override
  String get eaErrWeakPassword =>
      'Parola e prea slabă. Folosește cel puțin 8 caractere.';

  @override
  String get eaErrNotEnabled =>
      'Conectarea cu e-mail și parolă nu e activată. Contactează asistența.';

  @override
  String get eaErrTooMany =>
      'Prea multe încercări. Așteaptă câteva minute și încearcă din nou.';

  @override
  String get eaErrNetwork => 'Eroare de rețea. Verifică conexiunea.';

  @override
  String get eaErrAlreadyLinked =>
      'Contul e deja asociat cu un e-mail și o parolă.';

  @override
  String get eaErrRecentLogin =>
      'Pentru siguranță, conectează-te din nou înainte de asociere.';

  @override
  String get eaErrGeneric => 'Ceva nu a mers bine. Încearcă din nou.';

  @override
  String get faChooseHow => 'Alege cum vrei să joci:';

  @override
  String get faSigningIn => 'Te conectăm...';

  @override
  String get faSignInEmail => 'Conectează-te cu e-mail';

  @override
  String get faContinueGuest => 'Continuă ca invitat';

  @override
  String get faReviewNote =>
      'Citește Politica de confidențialitate și Termenii de utilizare înainte să continui';

  @override
  String get faAgreeCheckbox =>
      'Am citit și accept Politica de confidențialitate și Termenii de utilizare';

  @override
  String get faContinueToSignIn => 'Continuă la conectare';

  @override
  String get faAppleFailed => 'Conectarea cu Apple a eșuat. Încearcă din nou.';

  @override
  String get faGoogleFailed =>
      'Conectarea cu Google a eșuat. Încearcă din nou.';

  @override
  String get faUnexpected => 'A apărut o eroare neașteptată. Încearcă din nou.';

  @override
  String get faGuestFailed =>
      'Nu ai putut continua ca invitat. Încearcă din nou.';

  @override
  String get ldInitializing => 'Pornim Snake Classic...';

  @override
  String get ldStepCore => 'Pornim sistemele de bază...';

  @override
  String get ldStepProfile => 'Îți creăm profilul de jucător...';

  @override
  String get ldStepPrefs => 'Se încarcă preferințele...';

  @override
  String get ldStepCloud => 'Sincronizăm cu cloudul...';

  @override
  String get ldStepGameData => 'Se încarcă datele jocului...';

  @override
  String get ldStepAudio => 'Pregătim sunetul...';

  @override
  String get ldStepAds => 'Încălzim recompensele...';

  @override
  String get ldStepSetup => 'Verificăm configurarea...';

  @override
  String get ldWelcome => 'Bun venit!';

  @override
  String get ldReady => 'Gata de joc!';

  @override
  String ldInitFailed(Object error) {
    return 'Pornirea a eșuat: $error';
  }

  @override
  String get ldRetrying => 'Încercăm din nou pornirea...';

  @override
  String get ldInitFailedUpper => 'PORNIREA A EȘUAT';

  @override
  String get ldRetryUpper => 'ÎNCEARCĂ IAR';

  @override
  String get pgPreparing => 'PREGĂTIM ARENA';

  @override
  String get pgTournamentMode => 'MOD TURNEU';

  @override
  String get pgDPadControls => 'Comenzi D-Pad';

  @override
  String get pgSwipeControls => 'Comenzi prin glisare';

  @override
  String get pgLevel => 'NIVEL';

  @override
  String get pgBest => 'RECORD';

  @override
  String get pgGames => 'PARTIDE';

  @override
  String get pgTapToStart => 'ATINGE ORIUNDE CA SĂ ÎNCEPI';

  @override
  String get wtWelcomeTitle => 'Bun venit în joc!';

  @override
  String get wtWelcomeMsg =>
      'Hai să învățăm Snake Classic. Tutorialul ăsta scurt îți arată ce e de bază.';

  @override
  String get wtHudTitle => 'Informații din joc';

  @override
  String get wtHudMsg =>
      'Bara de sus îți arată scorul, nivelul și recordul. Urmărește-ți progresul în timp ce joci!';

  @override
  String get wtControlsTitle => 'Direcția';

  @override
  String get wtControlsMsg =>
      'Schimbă direcția glisând pe tablă, cu un D-Pad pe ecran, cu butoane de viraj sau Joystick ori cu tastele săgeți. Alege-ți stilul în Setări → Comenzi sau din meniul de pauză.';

  @override
  String get wtPracticeRightTitle => 'Încearcă — virează la DREAPTA';

  @override
  String get wtPracticeRightMsg =>
      'Virează la dreapta ca să continui. Merge cu glisare, D-Pad sau tastele săgeți.';

  @override
  String get wtPracticeUpTitle => 'Bravo — acum virează în SUS';

  @override
  String get wtPracticeUpMsg => 'Virează în sus ca să continui.';

  @override
  String get wtFoodTitle => 'Mănâncă și crești';

  @override
  String get wtFoodMsg =>
      'Du șarpele la mâncarea care apare pe tablă. Fiecare gustare îl face mai lung!';

  @override
  String get wtComboTitle => 'Fă un combo';

  @override
  String get wtComboMsg =>
      'Mănâncă fără să mori ca să faci un combo. La 5 îmbucături ai 1.5×, la 10 ai 2×, la 20 ai 3×. Flacăra de lângă scor se încinge și pulsează pe măsură ce urci.';

  @override
  String get wtPowerUpsTitle => 'Puteri';

  @override
  String get wtPowerUpsMsg =>
      'Din când în când apar iconițe sclipitoare — mănâncă una ca s-o activezi. Inelul din jurul ei se golește pe măsură ce efectul trece, iar timpul îngheață dacă pui pauză.';

  @override
  String get wtWallsTitle => 'Evită pereții!';

  @override
  String get wtWallsMsg =>
      'Nu atinge marginile tablei - dacă te izbești de perete, partida s-a terminat!';

  @override
  String get wtSelfTitle => 'Nu te lovi de tine!';

  @override
  String get wtSelfMsg =>
      'Pe măsură ce șarpele crește, ai grijă să nu te izbești de propriul corp!';

  @override
  String get wtPauseTitle => 'Pauză oricând';

  @override
  String get wtPauseMsg =>
      'Atinge iconița de pauză ca să oprești partida. De acolo poți continua, o poți lua de la capăt, deschizi Ghidul jocului, revezi tutorialul, schimbi comenzile sau pornești Mișcarea în pași.';

  @override
  String get wtReadyTitle => 'Gata de joc!';

  @override
  String get wtReadyMsg =>
      'Succes! Deschide oricând Ghidul jocului din meniul de pauză ca să afli despre combouri, puteri, moduri și izbituri. În Profil vezi realizările pe care le deblochezi când atingi obiective.';

  @override
  String get wtStartPlaying => 'Hai la joc!';

  @override
  String get wtSkipTutorial => 'Sari peste tutorial';

  @override
  String get wtSwipeRightUpper => 'VIREAZĂ LA DREAPTA';

  @override
  String get wtSwipeLeftUpper => 'VIREAZĂ LA STÂNGA';

  @override
  String get wtSwipeUpUpper => 'VIREAZĂ ÎN SUS';

  @override
  String get wtSwipeDownUpper => 'VIREAZĂ ÎN JOS';

  @override
  String get wtSwipeAnywhereScreen => 'Glisare, D-Pad sau tastele săgeți';

  @override
  String get wtSwipeAnywhere => 'E rândul tău!';

  @override
  String get wtGotIt => 'Am înțeles';

  @override
  String get wtNext => 'Înainte';

  @override
  String get wtSkip => 'Sari peste';

  @override
  String get wtWaiting => 'Așteptăm...';

  @override
  String get hwDailyTitle => 'Provocări zilnice';

  @override
  String get hwDailyMsg =>
      'Termină provocările zilnice pentru monede și recompense bonus. Provocări noi în fiecare zi!';

  @override
  String get hudTournamentBadge => 'TURNEU';

  @override
  String get poStore => 'Magazin';

  @override
  String get poSnapOn => 'PAȘI: PORNIT';

  @override
  String get poSnapOff => 'PAȘI: OPRIT';

  @override
  String get updateReadyTitle => 'Actualizare gata';

  @override
  String get updateReadyRestart => 'Repornește';

  @override
  String get poUpdateReady => 'REPORNEȘTE ȘI ACTUALIZEAZĂ';

  @override
  String get poHowToPlay => 'CUM SE JOACĂ';

  @override
  String get poGameGuide => 'GHIDUL JOCULUI';

  @override
  String get dcTitle => 'Provocări zilnice';

  @override
  String get dcNoChallenges => 'Nicio provocare disponibilă';

  @override
  String get dcAllComplete => 'Toate gata!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'Jocul clasic cu șarpele, reinventat.';

  @override
  String get crChipModes => 'Moduri';

  @override
  String get crChipAchievements => 'Realizări';

  @override
  String get crChipDaily => 'Zilnic';

  @override
  String get crChipLeaderboards => 'Clasamente';

  @override
  String get crChipCosmetics => 'Aspect';

  @override
  String get crCraftedBy => 'Creat de';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Toate drepturile rezervate';
  }

  @override
  String get gbSpeedNormal => 'Normală';

  @override
  String get gbSpeedFast => 'Rapidă';

  @override
  String get gbSpeedFaster => 'Mai rapidă';

  @override
  String get gbSpeedBlazing => 'Fulger';

  @override
  String get gbSpeedInsane => 'Nebună';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Lungime';

  @override
  String get gbSpeed => 'Viteză';

  @override
  String get rarityCommon => 'Comună';

  @override
  String get rarityRare => 'Rară';

  @override
  String get rarityEpic => 'Epică';

  @override
  String get rarityLegendary => 'Legendară';

  @override
  String get rarityDiamond => 'Diamant';

  @override
  String get achTitleFirstBite => 'Prima mușcătură';

  @override
  String get achDescFirstBite => 'Fă primul tău punct';

  @override
  String get achTitleGettingStarted => 'Primii pași';

  @override
  String get achDescGettingStarted => 'Fă 100 de puncte';

  @override
  String get achTitleHighScorer => 'Scor frumos';

  @override
  String get achDescHighScorer => 'Fă 500 de puncte într-o partidă';

  @override
  String get achTitleMasterScorer => 'Scor de maestru';

  @override
  String get achDescMasterScorer => 'Fă 1.000 de puncte într-o partidă';

  @override
  String get achTitleLegendaryScorer => 'Scor legendar';

  @override
  String get achDescLegendaryScorer => 'Fă 2.000 de puncte într-o partidă';

  @override
  String get achTitleFirstGame => 'Prima partidă';

  @override
  String get achDescFirstGame => 'Joacă prima ta partidă';

  @override
  String get achTitleRegularPlayer => 'De-al casei';

  @override
  String get achDescRegularPlayer => 'Joacă 10 partide';

  @override
  String get achTitleDedicatedPlayer => 'Cu dedicare';

  @override
  String get achDescDedicatedPlayer => 'Fă 50 de partide';

  @override
  String get achTitleSnakeEnthusiast => 'Drag de șerpi';

  @override
  String get achDescSnakeEnthusiast => 'Fă 100 de partide';

  @override
  String get achTitleSnakeAddict => 'Dependență de Snake';

  @override
  String get achDescSnakeAddict => 'Fă 500 de partide';

  @override
  String get achTitleSurvivor => 'Supraviețuitor';

  @override
  String get achDescSurvivor => 'Rezistă 60 de secunde';

  @override
  String get achTitleEndurance => 'Rezistență';

  @override
  String get achDescEndurance => 'Rezistă 2 minute';

  @override
  String get achTitleMarathon => 'Maraton';

  @override
  String get achDescMarathon => 'Rezistă 5 minute';

  @override
  String get achTitleNoWalls => 'Ferit de pereți';

  @override
  String get achDescNoWalls => 'Joacă 5 partide fără să lovești pereții';

  @override
  String get achTitleSpeedster => 'Vitezoman';

  @override
  String get achDescSpeedster => 'Atinge nivelul 10 (viteză maximă)';

  @override
  String get achTitlePerfectionist => 'Perfecționist';

  @override
  String get achDescPerfectionist =>
      'Termină o partidă fără să te lovești de tine';

  @override
  String get achTitleAllFoodTypes => 'Gurmand';

  @override
  String get achDescAllFoodTypes =>
      'Mănâncă toate cele 3 tipuri de mâncare într-o partidă';

  @override
  String get achTitleHalfGrand => 'Cinci mii';

  @override
  String get achDescHalfGrand => 'Fă 5.000 de puncte într-o partidă';

  @override
  String get achTitleScoreSniper => 'Lunetist de puncte';

  @override
  String get achDescScoreSniper => 'Fă 10.000 de puncte într-o partidă';

  @override
  String get achTitleFiveDigitClub => 'Clubul celor cinci cifre';

  @override
  String get achDescFiveDigitClub => 'Fă 25.000 de puncte într-o partidă';

  @override
  String get achTitleScoreTycoon => 'Magnat al scorului';

  @override
  String get achDescScoreTycoon => 'Fă 50.000 de puncte într-o partidă';

  @override
  String get achTitleScoreGod => 'Zeul scorului';

  @override
  String get achDescScoreGod => 'Fă 100.000 de puncte într-o partidă';

  @override
  String get achTitlePointCollector => 'Colecționar de puncte';

  @override
  String get achDescPointCollector => 'Adună 10.000 de puncte în total';

  @override
  String get achTitlePointHoarder => 'Munte de puncte';

  @override
  String get achDescPointHoarder => 'Adună 100.000 de puncte în total';

  @override
  String get achTitleHalfMillionClub => 'Jumătate de milion';

  @override
  String get achDescHalfMillionClub => 'Adună 500.000 de puncte în total';

  @override
  String get achTitlePointMillionaire => 'Milionar în puncte';

  @override
  String get achDescPointMillionaire => 'Adună 1.000.000 de puncte în total';

  @override
  String get achTitleDecamillionaire => 'Multimilionar';

  @override
  String get achDescDecamillionaire => 'Adună 10.000.000 de puncte în total';

  @override
  String get achTitleSnakeVeteran => 'Veteran Snake';

  @override
  String get achDescSnakeVeteran => 'Joacă 1.000 de partide';

  @override
  String get achTitleSnakeLegend => 'Legendă Snake';

  @override
  String get achDescSnakeLegend => 'Joacă 5.000 de partide';

  @override
  String get achTitleIronWill => 'Voință de fier';

  @override
  String get achDescIronWill => 'Rezistă 10 minute într-o partidă';

  @override
  String get achTitleEternalSnake => 'Șarpe etern';

  @override
  String get achDescEternalSnake => 'Rezistă 20 de minute într-o partidă';

  @override
  String get achTitleTimeLord => 'Stăpânul timpului';

  @override
  String get achDescTimeLord => 'Rezistă 30 de minute într-o partidă';

  @override
  String get achTitleFirstBiteSnack => 'Prima gustare';

  @override
  String get achDescFirstBiteSnack => 'Mănâncă 5 gustări într-o partidă';

  @override
  String get achTitleHungrySnake => 'Șarpe flămând';

  @override
  String get achDescHungrySnake => 'Mănâncă 20 de gustări într-o partidă';

  @override
  String get achTitleFamished => 'Foame de lup';

  @override
  String get achDescFamished => 'Mănâncă 50 de gustări într-o partidă';

  @override
  String get achTitleRavenous => 'Hămesit';

  @override
  String get achDescRavenous => 'Mănâncă 100 de gustări într-o partidă';

  @override
  String get achTitleInsatiable => 'Nesătul';

  @override
  String get achDescInsatiable => 'Mănâncă 200 de gustări într-o partidă';

  @override
  String get achTitleBlackHoleStomach => 'Stomac fără fund';

  @override
  String get achDescBlackHoleStomach => 'Mănâncă 500 de gustări într-o partidă';

  @override
  String get achTitleFoodieApprentice => 'Pofticios începător';

  @override
  String get achDescFoodieApprentice => 'Mănâncă 100 de gustări în total';

  @override
  String get achTitleFoodiePro => 'Pofticios profesionist';

  @override
  String get achDescFoodiePro => 'Mănâncă 1.000 de gustări în total';

  @override
  String get achTitleFoodieMaster => 'Maestru pofticios';

  @override
  String get achDescFoodieMaster => 'Mănâncă 10.000 de gustări în total';

  @override
  String get achTitleFoodieGod => 'Zeul gustărilor';

  @override
  String get achDescFoodieGod => 'Mănâncă 50.000 de gustări în total';

  @override
  String get achTitleQuickPlayer => 'Joc rapid';

  @override
  String get achDescQuickPlayer => 'Joacă o oră în total';

  @override
  String get achTitleEngagedPlayer => 'Prins în joc';

  @override
  String get achDescEngagedPlayer => 'Joacă 10 ore în total';

  @override
  String get achTitleHardcorePlayer => 'Jucător hardcore';

  @override
  String get achDescHardcorePlayer => 'Joacă 50 de ore în total';

  @override
  String get achTitleSnakeObsessed => 'Obsesie Snake';

  @override
  String get achDescSnakeObsessed => 'Joacă 100 de ore în total';

  @override
  String get achTitleTouchGrass => 'Ieși la aer';

  @override
  String get achDescTouchGrass =>
      'Joacă 250 de ore în total — poate mai ieși și afară?';

  @override
  String get achTitleLevel5 => 'Ucenic';

  @override
  String get achDescLevel5 => 'Atinge nivelul 5';

  @override
  String get achTitleLevel10 => 'Calfă';

  @override
  String get achDescLevel10 => 'Atinge nivelul 10';

  @override
  String get achTitleLevel25 => 'Expert';

  @override
  String get achDescLevel25 => 'Atinge nivelul 25';

  @override
  String get achTitleLevel50 => 'Maestru';

  @override
  String get achDescLevel50 => 'Atinge nivelul 50';

  @override
  String get achTitleLevel100 => 'Mare maestru';

  @override
  String get achDescLevel100 => 'Atinge nivelul 100';

  @override
  String get achTitleClassicInitiate => 'Inițiere Clasic';

  @override
  String get achDescClassicInitiate => 'Termină 10 partide în modul Clasic';

  @override
  String get achTitleClassicVeteran => 'Veteran Clasic';

  @override
  String get achDescClassicVeteran => 'Termină 100 de partide în modul Clasic';

  @override
  String get achTitleClassic1000 => 'Cunoscător Clasic';

  @override
  String get achDescClassic1000 => 'Fă 1.000 de puncte în modul Clasic';

  @override
  String get achTitleClassic5000 => 'Maestru Clasic';

  @override
  String get achDescClassic5000 => 'Fă 5.000 de puncte în modul Clasic';

  @override
  String get achTitleZenInitiate => 'Inițiere Zen';

  @override
  String get achDescZenInitiate => 'Termină 10 partide în modul Zen';

  @override
  String get achTitleZenGarden => 'Grădină Zen';

  @override
  String get achDescZenGarden => 'Fă 500 de puncte în modul Zen';

  @override
  String get achTitleZenMaster => 'Maestru Zen';

  @override
  String get achDescZenMaster => 'Fă 5.000 de puncte în modul Zen';

  @override
  String get achTitleSpeedInitiate => 'Setea de viteză';

  @override
  String get achDescSpeedInitiate => 'Termină 10 partide la Proba de viteză';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Fă 500 de puncte la Proba de viteză';

  @override
  String get achTitleLightning => 'Fulger';

  @override
  String get achDescLightning => 'Fă 2.000 de puncte la Proba de viteză';

  @override
  String get achTitleMultifoodInitiate => 'Poftă bună';

  @override
  String get achDescMultifoodInitiate => 'Termină 10 partide la Festin';

  @override
  String get achTitleBuffet => 'Bufet';

  @override
  String get achDescBuffet => 'Fă 1.000 de puncte la Festin';

  @override
  String get achTitleSmorgasbord => 'Masă regală';

  @override
  String get achDescSmorgasbord => 'Fă 5.000 de puncte la Festin';

  @override
  String get achTitleSurvivalInitiate => 'Inițiere în supraviețuire';

  @override
  String get achDescSurvivalInitiate => 'Termină 10 partide la Supraviețuire';

  @override
  String get achTitleSurvivalPro => 'Profesionist în supraviețuire';

  @override
  String get achDescSurvivalPro => 'Rezistă 5 minute în modul Supraviețuire';

  @override
  String get achTitleLastSnakeStanding => 'Ultimul șarpe rămas';

  @override
  String get achDescLastSnakeStanding => 'Scor 2.500 la Supraviețuire';

  @override
  String get achTitleTimeattackInitiate => 'Cu ochii pe ceas';

  @override
  String get achDescTimeattackInitiate =>
      'Termină 10 partide la Contra timpului';

  @override
  String get achTitleBeatTheClock => 'Învinge ceasul';

  @override
  String get achDescBeatTheClock =>
      'Rezistă toate cele 3 minute la Contra timpului';

  @override
  String get achTitleTimeattackMaster => 'Maestru Contra timpului';

  @override
  String get achDescTimeattackMaster => 'Fă 3.000 de puncte la Contra timpului';

  @override
  String get achTitleComboStarter => 'Primul combo';

  @override
  String get achDescComboStarter => 'Fă un combo de 5x într-o partidă';

  @override
  String get achTitleComboMaster => 'Maestru combo';

  @override
  String get achDescComboMaster => 'Fă un combo de 10x într-o partidă';

  @override
  String get achTitleComboPro => 'Profesionist combo';

  @override
  String get achDescComboPro => 'Fă un combo de 20x într-o partidă';

  @override
  String get achTitleComboGod => 'Zeul comboului';

  @override
  String get achDescComboGod => 'Fă un combo de 50x într-o partidă';

  @override
  String get achTitleComboLegend => 'Legenda comboului';

  @override
  String get achDescComboLegend => 'Fă un combo de 100x într-o partidă';

  @override
  String get achTitleGrowingSnake => 'Șarpe în creștere';

  @override
  String get achDescGrowingSnake => 'Crește-ți șarpele până la lungimea 20';

  @override
  String get achTitleBigSnake => 'Șarpe mare';

  @override
  String get achDescBigSnake => 'Crește-ți șarpele până la lungimea 50';

  @override
  String get achTitleHugeSnake => 'Șarpe uriaș';

  @override
  String get achDescHugeSnake => 'Crește-ți șarpele până la lungimea 100';

  @override
  String get achTitleMassiveSnake => 'Șarpe masiv';

  @override
  String get achDescMassiveSnake => 'Crește-ți șarpele până la lungimea 200';

  @override
  String get achTitleAnaconda => 'Anaconda';

  @override
  String get achDescAnaconda => 'Crește-ți șarpele până la lungimea 500';

  @override
  String get achTitleFirstPowerUp => 'Prima putere!';

  @override
  String get achDescFirstPowerUp => 'Culege prima ta putere';

  @override
  String get achTitlePowerPlayer => 'Joc în forță';

  @override
  String get achDescPowerPlayer => 'Culege 10 puteri în total';

  @override
  String get achTitlePowerHungry => 'Sete de putere';

  @override
  String get achDescPowerHungry => 'Culege 50 de puteri în total';

  @override
  String get achTitlePowerAddict => 'Dependență de putere';

  @override
  String get achDescPowerAddict => 'Culege 200 de puteri în total';

  @override
  String get achTitlePowerMaster => 'Maestrul puterilor';

  @override
  String get achDescPowerMaster => 'Culege 1.000 de puteri în total';

  @override
  String get achTitleVarietyPack => 'Câte puțin din toate';

  @override
  String get achDescVarietyPack =>
      'Culege fiecare dintre cele 4 tipuri de puteri măcar o dată';

  @override
  String get achTitleSpeedDemon => 'Demonul vitezei';

  @override
  String get achDescSpeedDemon => 'Culege 25 de Impulsuri de viteză';

  @override
  String get achTitleImmortalStreak => 'Serie nemuritoare';

  @override
  String get achDescImmortalStreak => 'Culege de 25 de ori Invincibilitate';

  @override
  String get achTitleSpecialDiet => 'Dietă specială';

  @override
  String get achDescSpecialDiet => 'Mănâncă 50 de gustări speciale în total';

  @override
  String get achTitleBonusHunter => 'Vânător de bonusuri';

  @override
  String get achDescBonusHunter => 'Mănâncă 100 de gustări bonus în total';

  @override
  String get achTitleUntouchable5 => 'De neatins';

  @override
  String get achDescUntouchable5 =>
      'Termină 5 partide perfecte (fără lovituri, 30 s+)';

  @override
  String get achTitleUntouchable20 => 'Fără cusur';

  @override
  String get achDescUntouchable20 => 'Termină 20 de partide perfecte';

  @override
  String get achTitleUntouchable50 => 'Legendă de neatins';

  @override
  String get achDescUntouchable50 => 'Termină 50 de partide perfecte';

  @override
  String get achTitleHotStreak => 'Serie fierbinte';

  @override
  String get achDescHotStreak => '5 partide la rând cu scor >0 și peste 30 s';

  @override
  String get achTitleOnFire => 'În flăcări';

  @override
  String get achDescOnFire => 'Serie de 10 partide (30 s+ fiecare)';

  @override
  String get achTitleUnstoppable => 'De neoprit';

  @override
  String get achDescUnstoppable => 'Serie de 25 de partide (30 s+ fiecare)';

  @override
  String get achTitleDailyThree => 'Zi de zi';

  @override
  String get achDescDailyThree => 'Joacă 3 zile la rând';

  @override
  String get achTitleWeekWarrior => 'Săptămână de luptă';

  @override
  String get achDescWeekWarrior => 'Joacă 7 zile la rând';

  @override
  String get achTitleVelocity => 'Velocitate';

  @override
  String get achDescVelocity => 'Atinge nivelul 15 într-o partidă';

  @override
  String get achTitleMachSpeed => 'Viteză Mach';

  @override
  String get achDescMachSpeed => 'Atinge nivelul 20 într-o partidă';

  @override
  String get achTitleCosmicSnake => 'Șarpe cosmic';

  @override
  String get achDescCosmicSnake => 'Atinge nivelul 25 într-o partidă';

  @override
  String get achTitleModeExplorer => 'Explorator de moduri';

  @override
  String get achDescModeExplorer =>
      'Joacă măcar o partidă în 3 moduri diferite';

  @override
  String get achTitleAllModePlayer => 'Toate modurile';

  @override
  String get achDescAllModePlayer =>
      'Joacă măcar o partidă în fiecare mod (8 moduri)';

  @override
  String get achTitleNightOwl => 'Bufnița nopții';

  @override
  String get achDescNightOwl =>
      'Termină o partidă între miezul nopții și ora 5';

  @override
  String get achTitleEarlyBird => 'Matinal';

  @override
  String get achDescEarlyBird =>
      'Termină o partidă între orele 5 și 8 dimineața';

  @override
  String get achTitleWeekendWarrior => 'Luptător de weekend';

  @override
  String get achDescWeekendWarrior => 'Termină 10 partide în weekend';

  @override
  String get ppuMegaSpeedBoost => 'Mega-impuls viteză';

  @override
  String get ppuMegaInvincibility => 'Mega-invincibilitate';

  @override
  String get ppuMegaScoreMultiplier => 'Mega-multiplicator de scor';

  @override
  String get ppuMegaSlowMotion => 'Mega-încetinire';

  @override
  String get ppuTeleport => 'Teleportare';

  @override
  String get ppuSizeReducer => 'Micșorare';

  @override
  String get ppuScoreShield => 'Scut de scor';

  @override
  String get ppuComboMultiplier => 'Multiplicator de combo';

  @override
  String get ppuTimeWarp => 'Distorsiune temporală';

  @override
  String get ppuMagneticFood => 'Mâncare magnetică';

  @override
  String get ppuGhostMode => 'Mod fantomă';

  @override
  String get ppuDoubleTrouble => 'Bucluc dublu';

  @override
  String get ppuLuckyCharm => 'Talisman norocos';

  @override
  String get ppuPowerSurge => 'Val de putere';

  @override
  String get bundleMegaPack => 'Mega-pachet de puteri';

  @override
  String get bundleMegaPackDesc =>
      'Versiuni îmbunătățite ale puterilor clasice';

  @override
  String get skinClassic => 'Clasic';

  @override
  String get skinGolden => 'Șarpe de aur';

  @override
  String get skinRainbow => 'Șarpe curcubeu';

  @override
  String get skinGalaxy => 'Șarpe galaxie';

  @override
  String get skinDragon => 'Șarpe dragon';

  @override
  String get skinElectric => 'Șarpe electric';

  @override
  String get skinFire => 'Șarpe de foc';

  @override
  String get skinIce => 'Șarpe de gheață';

  @override
  String get skinShadow => 'Șarpe de umbră';

  @override
  String get skinNeon => 'Șarpe neon';

  @override
  String get skinCrystal => 'Șarpe de cristal';

  @override
  String get skinCosmic => 'Șarpe cosmic';

  @override
  String get skinClassicDesc => 'Aspectul original al șarpelui';

  @override
  String get skinGoldenDesc =>
      'Șarpe de aur care strălucește la fiecare mișcare';

  @override
  String get skinRainbowDesc =>
      'Un șarpe colorat, cu toate nuanțele curcubeului';

  @override
  String get skinGalaxyDesc => 'Șarpe cosmic cu model înstelat';

  @override
  String get skinDragonDesc =>
      'Șarpe fioros, cu solzi de dragon și puteri mistice';

  @override
  String get skinElectricDesc => 'Trosnește de energie electrică';

  @override
  String get skinFireDesc => 'Arde puternic, cu modele de flăcări';

  @override
  String get skinIceDesc => 'Frumusețe înghețată cu efecte de cristal';

  @override
  String get skinShadowDesc => 'Șarpe de umbră, întunecat și misterios';

  @override
  String get skinNeonDesc => 'Strălucește în lumini de neon cyberpunk';

  @override
  String get skinCrystalDesc =>
      'Șarpe de cristal translucid cu efecte prismatice';

  @override
  String get skinCosmicDesc => 'Șarpe din praf de stele și materie cosmică';

  @override
  String get trailNone => 'Fără dâră';

  @override
  String get trailParticle => 'Dâră de particule';

  @override
  String get trailGlow => 'Dâră luminoasă';

  @override
  String get trailRainbow => 'Dâră curcubeu';

  @override
  String get trailFire => 'Dâră de foc';

  @override
  String get trailElectric => 'Dâră electrică';

  @override
  String get trailStar => 'Dâră de stele';

  @override
  String get trailCosmic => 'Dâră cosmică';

  @override
  String get trailNeon => 'Dâră neon';

  @override
  String get trailShadow => 'Dâră de umbră';

  @override
  String get trailCrystal => 'Dâră de cristal';

  @override
  String get trailDragon => 'Dâră de dragon';

  @override
  String get trailNoneDesc => 'Șarpe simplu, fără dâră';

  @override
  String get trailParticleDesc => 'Lasă o dâră de particule sclipitoare';

  @override
  String get trailGlowDesc => 'Dâră luminoasă care se stinge în urma șarpelui';

  @override
  String get trailRainbowDesc => 'Dâră în culorile curcubeului';

  @override
  String get trailFireDesc => 'Dâră de foc cu scântei de jar';

  @override
  String get trailElectricDesc =>
      'Dâră electrică trosnitoare, cu efecte de fulger';

  @override
  String get trailStarDesc => 'Stele sclipitoare urmează drumul șarpelui';

  @override
  String get trailCosmicDesc => 'Praf cosmic și efecte de nebuloasă';

  @override
  String get trailNeonDesc => 'Neon strălucitor în stil cyberpunk';

  @override
  String get trailShadowDesc => 'Dâră de umbră cu efecte de fum';

  @override
  String get trailCrystalDesc => 'Cioburi de cristal care se sting încet';

  @override
  String get trailDragonDesc => 'Dâră mistică de suflu de dragon';

  @override
  String get coinPackSmall => 'Pachet de început';

  @override
  String get coinPackMedium => 'Pachet avantajos';

  @override
  String get coinPackLarge => 'Pachet premium';

  @override
  String get coinPackMega => 'Pachet suprem';

  @override
  String coinsAmount(Object coins) {
    return 'Monede: $coins';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonus';
  }

  @override
  String get boardSmall => 'Mică';

  @override
  String get boardClassic => 'Clasică';

  @override
  String get boardLarge => 'Mare';

  @override
  String get boardHuge => 'Uriașă';

  @override
  String get boardEpic => 'Epică';

  @override
  String get boardMassive => 'Masivă';

  @override
  String get boardUltimate => 'Supremă';

  @override
  String get boardSmallDesc => 'Partide rapide, spațiu strâmt';

  @override
  String get boardClassicDesc => 'Experiența Snake originală';

  @override
  String get boardLargeDesc => 'Mai mult loc de crescut';

  @override
  String get boardHugeDesc => 'Provocare și spațiu la maximum';

  @override
  String get boardEpicDesc => 'O tablă mare pentru jucători avansați';

  @override
  String get boardMassiveDesc => 'Tablă enormă pentru partide epice';

  @override
  String get boardUltimateDesc => 'Cea mai mare tablă posibilă';

  @override
  String get crashLabelSkip => 'Sari peste';

  @override
  String get crashLabelUntilTap => 'Până la atingere';

  @override
  String get tgmClassic => 'Clasic';

  @override
  String get tgmSpeedRun => 'Cursă de viteză';

  @override
  String get tgmSurvival => 'Supraviețuire';

  @override
  String get tgmNoWalls => 'Fără pereți';

  @override
  String get tgmPowerUpMadness => 'Nebunia puterilor';

  @override
  String get tgmPerfectGame => 'Joc perfect';

  @override
  String get tgmClassicDesc => 'Regulile Snake standard';

  @override
  String get tgmSpeedRunDesc => 'Viteza jocului crește rapid';

  @override
  String get tgmSurvivalDesc => 'Rezistă cât mai mult';

  @override
  String get tgmNoWallsDesc => 'Șarpele trece dintr-o margine în cealaltă';

  @override
  String get tgmPowerUpMadnessDesc => 'Puterile apar des';

  @override
  String get tgmPerfectGameDesc => 'Fără greșeli - o lovitură încheie partida';

  @override
  String get ttDaily => 'Provocare zilnică';

  @override
  String get ttWeekly => 'Turneu săptămânal';

  @override
  String get ttSpecial => 'Eveniment special';

  @override
  String get tsUpcoming => 'Urmează';

  @override
  String get tsActive => 'Activ';

  @override
  String get tsEnded => 'Încheiat';

  @override
  String get cdEasy => 'Ușor';

  @override
  String get cdMedium => 'Mediu';

  @override
  String get cdHard => 'Greu';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Joacă';

  @override
  String get bprXpBoost => 'Impuls XP';

  @override
  String get bprCoins => 'Monede';

  @override
  String get bprTheme => 'Temă';

  @override
  String get bprSkin => 'Skin de șarpe';

  @override
  String get bprTrail => 'Dâră';

  @override
  String get bprPowerUp => 'Putere';

  @override
  String get bprTournamentEntry => 'Intrare la turneu';

  @override
  String get bprTitle => 'Titlu de jucător';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Recompensă specială';

  @override
  String get bprnStarDust => 'Praf de stele';

  @override
  String get bprnEnergyPack => 'Pachet de energie';

  @override
  String get bprnBronzeEntry => 'Intrare de Bronz';

  @override
  String get bprnSilverEntry => 'Intrare de Argint';

  @override
  String get bprnStargazer => 'Privitor la stele';

  @override
  String get bprnVoyager => 'Călător';

  @override
  String get bprnNebulaTheme => 'Temă Nebuloasă';

  @override
  String get bprnStardustTrail => 'Dâră de praf de stele';

  @override
  String get bprnLegendaryCrate => 'Cufăr legendar';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Energie cosmică';

  @override
  String get bprnNovaBurst => 'Explozie nova';

  @override
  String get bprnGalaxySkin => 'Skin Galaxie';

  @override
  String get bprnCrystalSerpent => 'Șarpe de cristal';

  @override
  String get bprnPlasmaWake => 'Urmă de plasmă';

  @override
  String get bprnCosmicAura => 'Aură cosmică';

  @override
  String get bprnCyberpunkTheme => 'Temă Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Temă Cristal';

  @override
  String get bprnSeasonTrophy => 'Trofeul sezonului';

  @override
  String get bprnCosmicCrown => 'Coroană cosmică';

  @override
  String get bprnCosmicLegend => 'Legendă cosmică';

  @override
  String get bprnStarCommander => 'Comandant stelar';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return 'Monede: $quantity';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Recompensă gratuită: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Recompensă premium exclusivă: $type';
  }

  @override
  String get insHowToPlay => 'CUM SE JOACĂ';

  @override
  String get insObjective => 'SCOP';

  @override
  String get insObjectiveBody =>
      'Mănâncă și crești. Un perete sau propriul corp încheie partida, iar șarpele merge tot mai repede cu cât reziști mai mult.';

  @override
  String get insControls => 'COMENZI';

  @override
  String get insSwipeUp => 'Glisează în sus ↑';

  @override
  String get insSwipeUpDesc => 'Șarpele merge în sus';

  @override
  String get insSwipeDown => 'Glisează în jos ↓';

  @override
  String get insSwipeDownDesc => 'Șarpele merge în jos';

  @override
  String get insSwipeLeft => 'Glisează la stânga ←';

  @override
  String get insSwipeLeftDesc => 'Șarpele merge la stânga';

  @override
  String get insSwipeRight => 'Glisează la dreapta →';

  @override
  String get insSwipeRightDesc => 'Șarpele merge la dreapta';

  @override
  String get insArrowKeys => 'Tastele săgeți';

  @override
  String get insArrowKeysDesc => 'Schimbă direcția';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Schimbă direcția';

  @override
  String get insSpacebar => 'Bara de spațiu';

  @override
  String get insSpacebarDesc => 'Pune pauză/Continuă';

  @override
  String get insFoodTypes => 'TIPURI DE MÂNCARE';

  @override
  String get insNormalFood => 'Mâncare normală';

  @override
  String get insBonusFood => 'Mâncare bonus';

  @override
  String get insSpecialFood => 'Mâncare specială';

  @override
  String get insRules => 'REGULI';

  @override
  String get insRule1 => 'Mănâncă și crești, și faci puncte.';

  @override
  String get insRule2 =>
      'Șarpele accelerează când crește și când urci în nivel.';

  @override
  String get insRule3 =>
      'Dacă lovești un perete sau propriul corp, partida se încheie.';

  @override
  String get insRule4 =>
      'Fără întoarceri pe loc: șarpele nu poate da înapoi peste el.';

  @override
  String get insRule5 =>
      'Te-ai izbit? REÎNVIE de pe ecranul de final te aduce înapoi: vezi o reclamă scurtă sau plătești monede până expiră timpul.';

  @override
  String get insProTips => 'PONTURI';

  @override
  String get insTip1 =>
      'La început, stai pe lângă margini și ține mijlocul liber.';

  @override
  String get insTip2 => 'Gândește două viraje înainte, nu unul.';

  @override
  String get insTip3 => 'Folosește Încetinire ca să ieși din locuri strâmte.';

  @override
  String get insTip4 =>
      'Leagă îmbucăturile: un combo ×3 triplează orice mâncare.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Ai primit monede: $coins și $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Monede primite: $coins!';
  }

  @override
  String get dchWatchTo2x => 'RECLAMĂ PENTRU 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Dublat! Monede bonus: +$coins!';
  }

  @override
  String get dchAllCompleteTitle => 'Toate provocările gata!';

  @override
  String get dchBonusClaimed => 'Recompensă bonus primită';

  @override
  String get dchBonusPending => 'Bonus în așteptare — revendică o provocare';

  @override
  String get dchCheckBack => 'Revino mai târziu pentru noi provocări zilnice!';

  @override
  String get dchAbout => 'Despre provocările zilnice';

  @override
  String get dchAbout1 => 'Provocări noi zilnic, la miezul nopții';

  @override
  String get dchAbout2 => 'Termină provocări ca să câștigi monede';

  @override
  String get dchAbout3 => 'Adună XP ca să urci în nivel';

  @override
  String get dchAbout4 => 'Termină-le pe toate 3 pentru un bonus!';

  @override
  String get dchAllBonusTitle => 'Bonus pentru toate';

  @override
  String get dchAllBonusDesc => 'Ai terminat toate provocările zilnice de azi.';

  @override
  String get wqNoQuests => 'Nicio misiune săptămânală încă — revino luni';

  @override
  String get wqTitle => 'Misiuni săptămânale';

  @override
  String get rvNotFound => 'Reluarea nu a fost găsită';

  @override
  String get rvLoadFailed => 'Reluarea nu s-a încărcat';

  @override
  String get rvLoadingTitle => 'Se încarcă reluarea...';

  @override
  String get rvLoading => 'Se încarcă reluarea...';

  @override
  String get rvGoBack => 'Înapoi';

  @override
  String get rvScore => 'Scor';

  @override
  String get rvLevel => 'Nivel';

  @override
  String get rvFrame => 'Cadru';

  @override
  String get rvTime => 'Timp';

  @override
  String get rvNoFrameData => 'Fără date de cadre';

  @override
  String get rvSpeedLabel => 'Viteză: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 A mâncat: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Putere culeasă: $type';
  }

  @override
  String get unEmpty => 'Numele de jucător nu poate fi gol';

  @override
  String get unSetFailed => 'Numele de jucător nu a putut fi salvat';

  @override
  String get unPickTitle => 'Alege-ți numele de jucător';

  @override
  String get unPickBody =>
      'Așa vei apărea în clasament. Ți-am ales noi unul — păstrează-l sau schimbă-l.';

  @override
  String get unLabel => 'Nume de jucător';

  @override
  String get unSaving => 'SE SALVEAZĂ...';

  @override
  String get unContinue => 'CONTINUĂ';

  @override
  String get unChangeAnytime => 'Îl poți schimba oricând din Setări.';

  @override
  String unMinLength(Object min) {
    return 'Numele e prea scurt. Minimum de caractere: $min';
  }

  @override
  String unMaxLength(Object max) {
    return 'Numele e prea lung. Maximum de caractere: $max';
  }

  @override
  String get unPattern =>
      'Numele trebuie să înceapă cu o literă și să conțină doar litere, cifre și liniuțe de subliniere';

  @override
  String get unReserved => 'Numele acesta este rezervat și nu poate fi folosit';

  @override
  String get unTaken => 'Numele acesta este deja luat';

  @override
  String get unUpdateFailed => 'Numele de jucător nu a putut fi schimbat';

  @override
  String pcVersionLine(Object version) {
    return 'Versiunea $version · citește și acceptă ca să continui';
  }

  @override
  String get pcTabPrivacy => 'Politica de confidențialitate';

  @override
  String get pcTabTerms => 'Termeni de utilizare';

  @override
  String get pcAgree =>
      'Am citit și accept versiunile actualizate ale Politicii de confidențialitate și Termenilor de utilizare';

  @override
  String get pcContinue => 'Continuă';

  @override
  String lgAvailableAt(Object url) {
    return 'Documentul este disponibil la $url.';
  }

  @override
  String get lgUnavailable =>
      'Documentul nu este disponibil momentan. Încearcă din nou mai târziu.';

  @override
  String get auTitle => 'Creează-ți cont ca să cumperi';

  @override
  String get auBody =>
      'Conturile de invitat pot juca și salva progresul local, dar nu pot cumpăra articole și nu se pot abona. Asociază un cont ca să deblochezi achizițiile — monedele, elementele de aspect și recordurile tale rămân.';

  @override
  String get auSignInTitle => 'Salvează-ți progresul';

  @override
  String get auSignInBody =>
      'Asociază un cont ca să-ți păstrezi în siguranță monedele, aspectul și recordurile și să joci pe orice dispozitiv. Nu pierzi nimic din ce ai acum.';

  @override
  String get auApple => 'Continuă cu Apple';

  @override
  String get auAppleSub =>
      'Conectează-te cu Apple ID. E-mailul tău poate rămâne privat.';

  @override
  String get auGoogle => 'Continuă cu Google';

  @override
  String get auGoogleSub =>
      'Cea mai rapidă opțiune. Conectează-te cu contul tău Google.';

  @override
  String get auLinked => 'Cont asociat. Acum poți face achiziții.';

  @override
  String get auEmail => 'Creează cont cu e-mail';

  @override
  String get auEmailSub =>
      'Folosește orice e-mail și o parolă la alegere. Restaurezi pe orice dispozitiv.';

  @override
  String get auNotNow => 'Nu acum';

  @override
  String get auErrCredentialInUse =>
      'Aceste date sunt deja asociate cu alt cont. Încearcă să te conectezi cu ele.';

  @override
  String get auErrAlreadyLinked => 'Contul este deja asociat.';

  @override
  String get auErrRequiresRecentLogin =>
      'Pentru siguranță, conectează-te din nou înainte de asociere.';

  @override
  String get auErrNetwork => 'Eroare de rețea. Verifică conexiunea.';

  @override
  String get auErrGeneric => 'Asocierea a eșuat. Încearcă din nou.';

  @override
  String get sroSettingUpTitle => 'Îți pregătim contul…';

  @override
  String get sroSettingUpBody =>
      'Pregătim totul pentru prima ta sesiune. Se întâmplă o singură dată.';

  @override
  String get sroLoadingTitle => 'Se încarcă datele tale de dinainte…';

  @override
  String get sroLoadingBody =>
      'Aducem din cloud statisticile, realizările, monedele și ce ai deblocat.';

  @override
  String get sroRestoringTitle => 'Îți restaurăm progresul…';

  @override
  String get sroRestoringBody =>
      'Aplicăm totul pe acest dispozitiv. Nu închide aplicația.';

  @override
  String get sroDoneTitle => 'Totul e gata!';

  @override
  String get sroDoneBody => 'Progresul tău a fost restaurat.';

  @override
  String get sroFailedTitle => 'Datele tale nu au putut fi restaurate';

  @override
  String get sroFailedBody =>
      'Nu am putut contacta cloudul acum. Verifică conexiunea la internet și încearcă din nou. Poți continua și fără restaurare — reîncercăm la următoarea deschidere a aplicației.';

  @override
  String get sroTryAgain => 'Încearcă din nou';

  @override
  String get sroContinueAnyway => 'Continuă oricum';

  @override
  String get ssiOfflinePending =>
      'Offline - Modificările se sincronizează când revine conexiunea';

  @override
  String get ssiSyncing => 'Se sincronizează...';

  @override
  String get ssiAllSynced => 'Toate datele sunt sincronizate';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente nu s-au sincronizat',
      few: '$count elemente nu s-au sincronizat',
      one: '1 element nu s-a sincronizat',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de elemente de sincronizat',
      few: '$count elemente de sincronizat',
      one: '1 element de sincronizat',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Se încarcă reclama…';

  @override
  String get tbTimesUp => 'GATA TIMPUL!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Continuă · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Vezi reclama — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Încheie partida';

  @override
  String get dbTitle => 'Bonus zilnic';

  @override
  String get dbClaimToday => 'Ia-ți recompensa zilnică!';

  @override
  String get dbComeBack => 'Revino mâine!';

  @override
  String dbDayChip(Object day) {
    return 'Z$day';
  }

  @override
  String get dbTodaysReward => 'Recompensa de azi';

  @override
  String get dbAlreadyClaimed => 'Deja primită azi';

  @override
  String get dbClaim => 'IA RECOMPENSA';

  @override
  String get dbClaim2x => 'IA 2× — VEZI RECLAMA';

  @override
  String get npPrimerTitle => 'Nu rata nimic!';

  @override
  String get npPrimerBody =>
      'Trimitem doar vreo două notificări pe zi — mementoul pentru provocarea zilnică și evenimentele speciale.\n\nFără spam, promitem. 🐍';

  @override
  String get npMaybeLater => 'Poate mai târziu';

  @override
  String get npAllSet => '🎉 Totul e gata!';

  @override
  String get npTurnOn => 'Pornește';

  @override
  String get npSoftTitle => 'Rămânem în legătură?';

  @override
  String get npSoftBody =>
      'Pornește notificările și îți amintim de provocările zilnice și de serii — plus lucrurile mari, cum ar fi Premium oferit GRATIS și evenimentele speciale.\n\nDoar vreo două pe zi, fără spam. 🐍';

  @override
  String get npNotNow => 'Nu acum';

  @override
  String get npEnable => 'Activează notificările';

  @override
  String get aroUnlocked => 'REALIZARE DEBLOCATĂ';

  @override
  String get aroTapToContinue => 'Atinge ca să continui';

  @override
  String get aroSkip => 'SARI PESTE';

  @override
  String aroSkipCount(Object count) {
    return 'SARI ($count)';
  }

  @override
  String get luLevelUp => 'NIVEL NOU!';

  @override
  String luReached(Object level) {
    return 'Ai atins nivelul $level';
  }

  @override
  String get luNice => 'SUPER';

  @override
  String get cfTapContinue => 'Atinge oriunde ca să continui';

  @override
  String get cfTapSkip => 'Atinge oriunde ca să sari peste';

  @override
  String get xgTitle => 'Ieși din joc?';

  @override
  String get xgBody =>
      'Sigur vrei să ieși? Progresul din partida asta se pierde.';

  @override
  String get xgExit => 'Ieși';

  @override
  String get rgTitle => 'O iei de la capăt?';

  @override
  String get rgBody =>
      'Sigur vrei să începi din nou? Partida curentă se pierde.';

  @override
  String get rgRestart => 'Repornește';

  @override
  String get ccTitle => 'Cum vrei să joci?';

  @override
  String get ccBody =>
      'Alege una — o poți schimba oricând în Setări → Comenzi.';

  @override
  String get ccSwipe => 'Gesturi de glisare';

  @override
  String get ccSwipeSub => 'Glisează oriunde pe tablă ca să virezi.';

  @override
  String get ccDpad => 'Comenzi D-Pad';

  @override
  String get ccDpadSub => 'Butoane de direcție pe ecran.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 Monede adăugate în portofel: +$coins!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Vezi o reclamă — monede: +$coins';
  }

  @override
  String get rcNoAd => 'Nicio reclamă disponibilă acum';

  @override
  String get raOptIn => 'La alegere — vezi și câștigi';

  @override
  String get compassSemantics => 'Indicator pentru direcția de glisare';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Bonus zilnic dublat — monede bonus: +$coins!';
  }

  @override
  String get nsNewNotification => 'Ai o notificare nouă';

  @override
  String get nsAchievementUnlocked => '🏆 Realizare deblocată!';

  @override
  String get nsDailyReminderTitle => '🐍 E timpul pentru Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Termină provocarea zilnică și urcă în clasament!';

  @override
  String get mpErrMatchmaking => 'Nu am găsit un meci. Încearcă din nou.';

  @override
  String get mpErrCreateFailed => 'Meciul nu a putut fi creat';

  @override
  String get mpErrJoinFailed =>
      'Nu ai putut intra în meci. Poate e plin sau nu există.';

  @override
  String get mpErrReadyFailed => 'Confirmarea „Gata” nu a fost trimisă';

  @override
  String get mpErrStartFailed => 'Meciul nu a putut începe';

  @override
  String get mpErrStartTimeout =>
      'Pornirea meciului a durat prea mult. Încearcă din nou.';

  @override
  String get mpErrReconnectFailed => 'Reconectarea la meci nu a reușit.';

  @override
  String get mpErrConnectionLost =>
      'Conexiune pierdută — meciul nu a putut fi reluat.';

  @override
  String get mpErrMatchEndedAway => 'Meciul s-a încheiat cât ai lipsit.';

  @override
  String get mpErrWaitingReady => 'Așteptăm ca toți jucătorii să fie gata';

  @override
  String get mpErrOnlyHost => 'Doar gazda poate începe meciul';

  @override
  String get mpErrSessionExpired =>
      'Sesiunea de joc a expirat. Creează un meci nou';

  @override
  String get mpErrAlreadyStarted => 'Meciul a început deja';

  @override
  String get mpErrNeedTwoPlayers => 'Un meci are nevoie de exact 2 jucători';

  @override
  String get mpErrSignIn => 'Conectează-te ca să joci multiplayer';

  @override
  String get mpErrReconnectExpired => 'Timpul de reconectare a expirat';

  @override
  String get mpErrCheckInternet => 'Conexiune pierdută. Verifică internetul';

  @override
  String get mpErrUnableJoin => 'Nu ai putut intra în cameră. Încearcă din nou';

  @override
  String get mpErrGeneric => 'Ceva nu a mers bine. Încearcă din nou';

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
    return '${h}h';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '${m}m ${s}s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '${h}h ${m}m';
  }

  @override
  String wqClaimable(Object count) {
    return 'de revendicat: $count';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return 'Monede: +$coins, BP XP: +$xp';
  }

  @override
  String get insPoints10 => '10 pct.';

  @override
  String get insPoints25 => '25 pct.';

  @override
  String get insPoints50 => '50 pct.';

  @override
  String get unRules =>
      '• 3-20 de caractere\n• Trebuie să înceapă cu o literă\n• Doar litere, cifre și liniuțe de subliniere';

  @override
  String get dcTitleScoreEasy => 'Scor de început';

  @override
  String get dcTitleScoreMedium => 'Mână sigură';

  @override
  String get dcTitleScoreHard => 'Maestrul scorului';

  @override
  String get dcTitleFoodEasy => 'Șarpe flămând';

  @override
  String get dcTitleFoodMedium => 'Poftă mare';

  @override
  String get dcTitleFoodHard => 'Nesătul';

  @override
  String get dcTitleSurvivalEasy => 'Supraviețuitor';

  @override
  String get dcTitleSurvivalMedium => 'Rezistență';

  @override
  String get dcTitleSurvivalHard => 'Nemuritor';

  @override
  String get dcTitleGamesEasy => 'Joc de relaxare';

  @override
  String get dcTitleGamesMedium => 'Dedicare';

  @override
  String get dcTitleGamesHard => 'Dependență de Snake';

  @override
  String get dcTitleModeEasy => 'Drag de Clasic';

  @override
  String get dcTitleModeMedium => 'Maestru Zen';

  @override
  String get dcTitleModeHard => 'Demonul vitezei';

  @override
  String dcDescScore(Object target) {
    return 'Fă un scor de cel puțin $target într-o partidă';
  }

  @override
  String dcDescFood(Object target) {
    return 'Gustări de mâncat azi: $target';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Rezistă $target s într-o partidă';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Joacă $target de partide azi',
      few: 'Joacă $target partide azi',
      one: 'Joacă o partidă azi',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'adăugate la monedele tale · mai joacă';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Joacă $target de partide: $mode',
      few: 'Joacă $target partide: $mode',
      one: 'Joacă o partidă: $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Încălzire săptămânală';

  @override
  String get wqTitleScoreMedium => 'Reflexe ascuțite';

  @override
  String get wqTitleScoreHard => 'Campion la scor';

  @override
  String get wqTitleFoodEasy => 'Gustarea săptămânii';

  @override
  String get wqTitleFoodMedium => 'Lacom';

  @override
  String get wqTitleFoodHard => 'Fără fund';

  @override
  String get wqTitleGamesEasy => 'Cinci pe săptămână';

  @override
  String get wqTitleGamesMedium => 'Rutină clocită';

  @override
  String get wqTitleGamesHard => 'Pui de maratonist';

  @override
  String get wqTitleSurvivalEasy => 'Șerpuială de două minute';

  @override
  String get wqTitleSurvivalMedium => 'Șerpuială de cinci minute';

  @override
  String get wqTitleSurvivalHard => 'Șerpuială de zece minute';

  @override
  String get wqTitleTournament => 'Obișnuit al turneelor';

  @override
  String get wqTitleDailyEasy => 'Harnic zi de zi';

  @override
  String get wqTitleDailyMedium => 'As al zilnicelor';

  @override
  String wqDescScore(Object target) {
    return 'Fă un scor de $target într-o partidă';
  }

  @override
  String wqDescFood(Object target) {
    return 'Gustări de mâncat săptămâna asta: $target';
  }

  @override
  String wqDescGames(Object target) {
    return 'Partide săptămâna asta: $target';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Rezistă $target s într-o partidă';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Joacă $target de partide în turnee',
      few: 'Joacă $target partide în turnee',
      one: 'Joacă o partidă în turnee',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Provocări zilnice de terminat săptămâna asta: $target';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Provocarea zilei - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Campionatul săptămânal - Săptămâna $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Marele Premiu lunar - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Luptă pentru cel mai mare scor în provocarea de 24 de ore de azi! Cei mai buni câștigă monede și glorie.';

  @override
  String get tnDescWeekly =>
      'Marea confruntare a săptămânii! Joacă împotriva celor mai buni pentru recompense uriașe.';

  @override
  String get tnDescMonthly =>
      'Cel mai mare turneu al lunii! Arată că Snake n-are secrete pentru tine.';

  @override
  String tnRewardRank(Object rank) {
    return 'Locul $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Recompensă în monede pentru locul $rank';
  }

  @override
  String get achTitleScore1500 => 'Elan';

  @override
  String get achDescScore1500 => 'Fă 1.500 de puncte într-o partidă';

  @override
  String get achTitleScore3000 => 'În vervă';

  @override
  String get achDescScore3000 => 'Fă 3.000 de puncte într-o partidă';

  @override
  String get achTitleScore7500 => 'Neobosit';

  @override
  String get achDescScore7500 => 'Fă 7.500 de puncte într-o partidă';

  @override
  String get achTitleScore15000 => 'Prădător de top';

  @override
  String get achDescScore15000 => 'Fă 15.000 de puncte într-o partidă';

  @override
  String get achTitleScore35000 => 'Minte de mașină';

  @override
  String get achDescScore35000 => 'Fă 35.000 de puncte într-o partidă';

  @override
  String get achTitleScore75000 => 'Mai presus de muritori';

  @override
  String get achDescScore75000 => 'Fă 75.000 de puncte într-o partidă';

  @override
  String get achTitleScore250000 => 'Sfert de milion';

  @override
  String get achDescScore250000 => 'Fă 250.000 de puncte într-o partidă';

  @override
  String get achTitleBeyondTime => 'Dincolo de timp';

  @override
  String get achDescBeyondTime => 'Rezistă 45 de minute într-o partidă';

  @override
  String get achTitleHourbound => 'Ora plină';

  @override
  String get achDescHourbound => 'Rezistă o oră întreagă într-o partidă';

  @override
  String get achTitleSnakeDevotee => 'Devotament Snake';

  @override
  String get achDescSnakeDevotee => 'Joacă 2.500 de partide';

  @override
  String get achTitleTenThousandClub => 'Clubul celor zece mii';

  @override
  String get achDescTenThousandClub => 'Joacă 10.000 de partide';

  @override
  String get achTitleZenVeteran => 'Veteran Zen';

  @override
  String get achDescZenVeteran => 'Termină 100 de partide în modul Zen';

  @override
  String get achTitleSpeedVeteran => 'Veteran al vitezei';

  @override
  String get achDescSpeedVeteran => 'Termină 100 de partide la Proba de viteză';

  @override
  String get achTitleMultifoodVeteran => 'Veteran al festinului';

  @override
  String get achDescMultifoodVeteran => 'Termină 100 de partide la Festin';

  @override
  String get achTitleTimeattackVeteran => 'Veteran Contra timpului';

  @override
  String get achDescTimeattackVeteran =>
      'Termină 100 de partide la Contra timpului';

  @override
  String get achTitleSurvivalVeteran => 'Veteran al supraviețuirii';

  @override
  String get achDescSurvivalVeteran =>
      'Termină 100 de partide la Supraviețuire';

  @override
  String get achTitlePumInitiate => 'Inițiere în nebunie';

  @override
  String get achDescPumInitiate => 'Termină 10 partide la Nebunia puterilor';

  @override
  String get achTitlePumVeteran => 'Veteran al nebuniei';

  @override
  String get achDescPumVeteran => 'Termină 100 de partide la Nebunia puterilor';

  @override
  String get achTitlePerfectInitiate => 'Purist';

  @override
  String get achDescPerfectInitiate => 'Termină 10 partide la Joc perfect';

  @override
  String get achTitlePerfectVeteran => 'Disciplină';

  @override
  String get achDescPerfectVeteran => 'Termină 100 de partide la Joc perfect';

  @override
  String get achTitleZen10000 => 'Zen din plin';

  @override
  String get achDescZen10000 => 'Fă 10.000 de puncte în modul Zen';

  @override
  String get achTitleSpeed5000 => 'Ca vântul';

  @override
  String get achDescSpeed5000 => 'Fă 5.000 de puncte la Proba de viteză';

  @override
  String get achTitleMultifood10000 => 'Bufet nesfârșit';

  @override
  String get achDescMultifood10000 => 'Fă 10.000 de puncte la Festin';

  @override
  String get achTitleTimeattack5000 => 'Întrecere cu ceasul';

  @override
  String get achDescTimeattack5000 => 'Fă 5.000 de puncte la Contra timpului';

  @override
  String get achTitlePum2000 => 'Încărcat la max';

  @override
  String get achDescPum2000 => 'Fă 2.000 de puncte la Nebunia puterilor';

  @override
  String get achTitlePerfect1000 => 'Partidă fără cusur';

  @override
  String get achDescPerfect1000 => 'Fă 1.000 de puncte la Joc perfect';

  @override
  String get achTitleComboSingularity => 'Singularitate combo';

  @override
  String get achDescComboSingularity => 'Fă un combo de 200x într-o partidă';

  @override
  String get achTitleWorldSerpent => 'Șarpele lumii';

  @override
  String get achDescWorldSerpent => 'Crește-ți șarpele până la lungimea 750';

  @override
  String get achTitleLightspeed => 'Viteza luminii';

  @override
  String get achDescLightspeed => 'Atinge nivelul 30 într-o partidă';

  @override
  String get achTitlePowerOverwhelming => 'Putere copleșitoare';

  @override
  String get achDescPowerOverwhelming => 'Culege 5.000 de puteri în total';

  @override
  String get achTitleGreedIsGood => 'Lăcomia e bună';

  @override
  String get achDescGreedIsGood => 'Culege 25 de Multiplicatoare de scor';

  @override
  String get achTitleTimeBender => 'Îmblânzitorul timpului';

  @override
  String get achDescTimeBender => 'Culege de 25 de ori Încetinire';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Mănâncă 100.000 de gustări în total';

  @override
  String get achTitleLivingLegend => 'Legendă vie';

  @override
  String get achDescLivingLegend => 'Adună 50.000.000 de puncte în total';

  @override
  String get achTitlePerpetualMotion => 'Perpetuum mobile';

  @override
  String get achDescPerpetualMotion => 'Serie de 50 de partide (30 s+ fiecare)';

  @override
  String get achTitleImmaculate => 'Imaculat';

  @override
  String get achDescImmaculate => 'Termină 100 de partide perfecte';

  @override
  String get achTitleFortnightFaithful => 'Două săptămâni fidele';

  @override
  String get achDescFortnightFaithful => 'Joacă 14 zile la rând';

  @override
  String get achTitleSteadySnake => 'Șarpe de nădejde';

  @override
  String get achDescSteadySnake => 'Rezistă 30 s+ în 100 de partide';

  @override
  String get achTitleMarathonMonth => 'Spirit de maraton';

  @override
  String get achDescMarathonMonth => 'Rezistă 30 s+ în 1.000 de partide';

  @override
  String get achTitleLunchtimeLegend => 'Legenda prânzului';

  @override
  String get achDescLunchtimeLegend => 'Termină o partidă între orele 12 și 14';

  @override
  String get achTitleVersusFirstWin => 'Rival zdruncinat';

  @override
  String get achDescVersusFirstWin => 'Câștigă primul tău meci Versus';

  @override
  String get achTitleVersusWins10 => 'Obișnuit al duelurilor';

  @override
  String get achDescVersusWins10 => 'Câștigă 10 meciuri Versus';

  @override
  String get achTitleVersusWins50 => 'Campionul arenei';

  @override
  String get achDescVersusWins50 => 'Câștigă 50 de meciuri Versus';

  @override
  String get achTitleVersusHouse5 => 'Oaspetele casei';

  @override
  String get achDescVersusHouse5 => 'Învinge de 5 ori șarpele casei';

  @override
  String get achTitleVersusBeatExpert => 'Regulile casei';

  @override
  String get achDescVersusBeatExpert =>
      'Învinge șarpele casei la putere maximă';

  @override
  String get achTitleVersusHumanWin => 'Adversar pe măsură';

  @override
  String get achDescVersusHumanWin => 'Învinge un jucător real în Versus';

  @override
  String get achTitleVersusBlowout => 'Măcel';

  @override
  String get achDescVersusBlowout =>
      'Câștigă un meci Versus la 50 de puncte sau mai mult';

  @override
  String get achTitleCloseCall => 'La mustață';

  @override
  String get achDescCloseCall => 'Ferește-te de o izbitură în ultima clipă';

  @override
  String get achTitleCloseCall25 => 'Reflexe de pisică';

  @override
  String get achDescCloseCall25 => 'Scapă de 25 de izbituri în ultima clipă';

  @override
  String get achTitleCloseCall100 => 'Nouă vieți';

  @override
  String get achDescCloseCall100 => 'Scapă de 100 de izbituri în ultima clipă';

  @override
  String get achTitleDoubleEscape => 'Scăpare dublă';

  @override
  String get achDescDoubleEscape =>
      'Scapă de 2 izbituri în ultima clipă într-o partidă';

  @override
  String get achTitleThemeCollector3 => 'Designer de interior';

  @override
  String get achDescThemeCollector3 => 'Deține 3 teme premium';

  @override
  String get achTitleThemeCollector6 => 'Galerie proprie';

  @override
  String get achDescThemeCollector6 => 'Deține 6 teme premium';

  @override
  String get achTitleDressedUp => 'La patru ace';

  @override
  String get achDescDressedUp => 'Termină o partidă cu un skin și o dâră';

  @override
  String get achTitleSeasonalStyle => 'Stil de sezon';

  @override
  String get achDescSeasonalStyle =>
      'Termină o partidă cu o temă disponibilă limitat';

  @override
  String get achTitleSeasonTier10 => 'Urcușul sezonului';

  @override
  String get achDescSeasonTier10 => 'Ajungi la treapta 10 a sezonului';

  @override
  String get achTitleSeasonTier30 => 'Vârful sezonului';

  @override
  String get achDescSeasonTier30 => 'Ajungi la treapta 30 a sezonului';

  @override
  String get achTitleQuestSweep => 'Curat lună';

  @override
  String get achDescQuestSweep =>
      'Termină toate misiunile săptămânale într-o săptămână';

  @override
  String get achTitleChristmasRun => 'Zi cu zăpadă';

  @override
  String get achDescChristmasRun => 'Termină o partidă în ziua de Crăciun';

  @override
  String get achTitleNewYearRun => 'Nou început';

  @override
  String get achDescNewYearRun => 'Termină o partidă în ziua de Anul Nou';

  @override
  String get legalNoticePrefix => 'Dacă joci, accepți: ';

  @override
  String get legalNoticeAnd => ' și ';

  @override
  String get dayOneReminderTitle => 'Șarpelui tău îi e dor de tine 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Recordul tău e $score. Crezi că îl poți bate?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'O partidă rapidă? Te așteaptă primul tău record.';

  @override
  String get rvAteFoodUnknown => '🍎 A mâncat';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ A cules o putere';

  @override
  String get boardTall => 'Înaltă';

  @override
  String get boardTallDesc =>
      'Umple ecranul telefonului — mai mult loc de mers';

  @override
  String get boardTallPlus => 'Înaltă Plus';

  @override
  String get boardTallPlusDesc => 'O arenă mai mare, cât un telefon';

  @override
  String get mpErrReadyTimeout =>
      'Meciul nu a început — nu toți au fost gata. Atinge „Caută meci” ca să încerci din nou.';

  @override
  String get mpErrHostDidNotStart =>
      'Gazda nu a început meciul. Atinge „Caută meci” ca să încerci din nou.';

  @override
  String get mpErrNoResult =>
      'Meciul s-a încheiat, dar rezultatul nu a ajuns pe acest dispozitiv.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Confirmă · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Așteptăm ca adversarul să fie gata…';

  @override
  String get gameDirectionalPad => 'Pad direcțional';

  @override
  String get gamePauseGame => 'Pune pauză';

  @override
  String get gameResumeGame => 'Continuă partida';

  @override
  String get gameLeaveMatch => 'Ieși din meci';

  @override
  String get gameSteerUp => 'Virează în sus';

  @override
  String get gameSteerDown => 'Virează în jos';

  @override
  String get gameSteerLeft => 'Virează la stânga';

  @override
  String get gameSteerRight => 'Virează la dreapta';

  @override
  String get mpTurnBlocked => 'Blocat';

  @override
  String get insHudPause => 'Buton de pauză';

  @override
  String get insHudPauseDesc =>
      'Pauză sau continuă — dreapta sus, pe ecranul de joc';

  @override
  String get insDpad => 'D-Pad pe ecran';

  @override
  String get insDpadDesc => 'Patru butoane săgeată, câte unul pe direcție';

  @override
  String get insControlsNote =>
      'Alege comenzile și mărimea lor în Setări → Comenzi sau din meniul de pauză, în timpul partidei.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => '1v1 online';

  @override
  String get insVersusOnlineDesc =>
      'Reguli clasice, doi șerpi, o tablă, în timp real';

  @override
  String get insVersusQuick => 'Meci rapid';

  @override
  String get insVersusQuickDesc => 'Îți găsește automat un adversar';

  @override
  String get insVersusRoom => 'Cameră privată';

  @override
  String get insVersusRoomDesc =>
      'Creează o cameră și trimite codul sau intră în camera unui prieten';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Clasic · Meci rapid sau invită un prieten';

  @override
  String get hwVersusTitle => 'Joacă împotriva cuiva';

  @override
  String get hwVersusMsg =>
      'Versus e modul Clasic 1v1, online. Meci rapid îți găsește un adversar sau creezi o cameră privată și inviți un prieten.';

  @override
  String get hwHelpTitle => 'Altceva?';

  @override
  String get hwHelpMsg =>
      'Setări, trofee, reluări, turnee, prieteni și reguli: toate sunt în spatele acestei rotițe.';

  @override
  String get insOnPhone => 'Pe acest dispozitiv';

  @override
  String get insOnKeyboard => 'Pe tastatură';

  @override
  String get insSwipe => 'Glisare';

  @override
  String get insSwipeDesc =>
      'Glisează oriunde pe ecran: în sus, în jos, la stânga sau la dreapta';

  @override
  String get insFoodNote =>
      'Mâncarea apare la întâmplare. Cu cât e mai rară, cu atât valorează mai mult.';

  @override
  String get insGoldenApple => 'Măr de aur';

  @override
  String get insGoldenAppleDesc => '100 de puncte · dispare în câteva clipe';

  @override
  String get insDietBerry => 'Afină light';

  @override
  String get insDietBerryDesc => '5 puncte · te scurtează cu 3';

  @override
  String get rvAteGoldenApple => '✨ Măr de aur!';

  @override
  String get rvAteDietBerry => '🫐 Afină light: −3 lungime';

  @override
  String get insCombos => 'COMBO';

  @override
  String get insCombosBody =>
      'Mănâncă fără oprire ca să faci un combo: 5 îmbucături la rând dau ×1,5, 10 dau ×2, 20 dau ×3. Șase secunde fără mâncare îl resetează (niciodată în modul Zen).';

  @override
  String get insPowerUps => 'PUTERI';

  @override
  String get insPowerUpsBody =>
      'Din când în când apare câte una pe tablă. Treci peste ea și își face efectul imediat.';

  @override
  String get insModes => 'MODURI DE JOC';

  @override
  String get insModesNote =>
      'Toate gratuite. Schimbă modul cu ◀ ▶ pe ecranul principal.';

  @override
  String get settingsSectionYourGame => 'JOCUL TĂU';

  @override
  String get settingsStatisticsSubtitle =>
      'Toate partidele tale, puse în cifre';

  @override
  String get settingsReplaysSubtitle => 'Revezi partidele salvate';

  @override
  String get updateAvailableTitle => 'Actualizare disponibilă';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version e în App Store. Actualizează pentru cele mai noi funcții și remedieri.';
  }

  @override
  String get updateRequiredTitle => 'Actualizare necesară';

  @override
  String get updateRequiredBody =>
      'Această versiune de Snake Classic nu mai este acceptată. Actualizează din App Store ca să joci în continuare.';

  @override
  String get updateActionUpdate => 'Actualizează';

  @override
  String get updateActionLater => 'Altă dată';

  @override
  String get updateOpenStoreFailed => 'App Store nu a putut fi deschis';

  @override
  String get updateRequiredBodyPlay =>
      'Această versiune de Snake Classic nu mai este acceptată. Actualizează din Google Play ca să joci în continuare.';

  @override
  String get updateOpenPlayFailed => 'Google Play nu a putut fi deschis';

  @override
  String get lbHomeHint => 'DU ȘARPELE ÎNTR-UN BLOC. SAU ATINGE-L. NU JUDECĂM.';

  @override
  String get lbDailyAllFed => 'TOȚI SĂTUI. REVINO MÂINE.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MOD $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'RECORDUL TĂU';

  @override
  String get lbPlay => 'JOACĂ';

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
    return 'ZILNIC $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'resetare în $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SEZON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'încă $days de zile',
      few: 'încă $days zile',
      one: 'încă 1 zi',
    );
    return 'Treapta $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'CLASAMENT';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · în urcare';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Record: $score';
  }

  @override
  String get lbHomeStore => 'MAGAZIN';

  @override
  String get lbHomeStoreSub => 'Skinuri, teme, dâre';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENIU';

  @override
  String get lbTipLabel => 'PONT';

  @override
  String get lbTip1 => 'Peretele nu se mișcă. Tu, da.';

  @override
  String get lbTip2 =>
      'Comboul se stinge după 6 secunde. Mestecă în continuare.';

  @override
  String get lbTip3 => 'Modul Zen nu are pereți. Dar te are pe tine.';

  @override
  String get lbTip4 => 'Partidele pe Ușor nu intră în clasament. Nicio rușine.';

  @override
  String get lbTip5 =>
      'Mâncarea bonus face 25. Cea specială, 50. Lăcomia e gratis.';

  @override
  String get lbTip6 => 'Glisează din timp. Șarpele nu știe „brusc”.';

  @override
  String get lbTip7 =>
      'Joc perfect: nu călca de două ori pe același pătrățel. Succes.';

  @override
  String get lbTip8 => 'Cei cu Pro reînvie gratis. Zicem și noi.';

  @override
  String lbSplashStatus(String pct) {
    return 'SE ÎNCĂLZESC MERELE… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · NICIUN ȘARPE N-A PĂȚIT NIMIC';
  }

  @override
  String get lbSetupTitle => 'PREGĂTIRE';

  @override
  String get lbSetupSubtitle =>
      'Alege-ți aventura. Toate modurile sunt gratuite. Pentru totdeauna.';

  @override
  String get lbSetupMode => 'MOD';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODURI · 0 PLĂȚI';
  }

  @override
  String get lbSetupBoard => 'TABLĂ';

  @override
  String get lbSetupDifficulty => 'DIFICULTATE';

  @override
  String get lbSetupLoadout => 'ECHIPAMENT';

  @override
  String get lbSetupGet => 'IA UNA';

  @override
  String get lbBoardTall => 'ÎNALTĂ';

  @override
  String get lbModeLineClassic => 'Pereții mușcă.';

  @override
  String get lbModeLineZen => 'Fără pereți. Doar relaxare.';

  @override
  String get lbModeLineSpeed => 'Repede. Apoi și mai repede.';

  @override
  String get lbModeLineMultiFood => 'Bufetul e deschis.';

  @override
  String get lbModeLineSurvival => '3 vieți. Ai grijă de ele.';

  @override
  String get lbModeLineTimeAttack => '3 minute. Mănâncă tot.';

  @override
  String get lbModeLinePowerUp => 'Puteri. O grămadă.';

  @override
  String get lbModeLinePerfect => 'Nu călca de două ori.';

  @override
  String get lbDiffEasyLine => 'antrenament · fără clasament';

  @override
  String get lbDiffNormalLine => 'ritmul clasic';

  @override
  String get lbDiffHardLine => 'pentru lăudăroși';

  @override
  String lbComboWarm(String mult) {
    return '×$mult CALD';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult FIERBINTE · MAI MĂNÂNCĂ';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult ÎN FLĂCĂRI';
  }

  @override
  String get lbComboDecay => 'MĂNÂNCĂ CEVA. ACUM.';

  @override
  String get lbComboBroken => 'combo pierdut. se întâmplă.';

  @override
  String lbLevelUp(String level) {
    return 'NIV $level · MAI REPEDE ACUM';
  }

  @override
  String lbLevelShort(String level) {
    return 'NIV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'INVINCIBIL · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'pereții sunt doar o sugestie';

  @override
  String lbPowerSpeed(String secs) {
    return 'VITEZĂ · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'ține-te bine';

  @override
  String lbPowerSlow(String secs) {
    return 'ÎNCETINIRE · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'savurează';

  @override
  String lbPowerScore(String secs) {
    return 'SCOR 2× · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNET · ${secs}s';
  }

  @override
  String get lbRewindReady => 'DERULARE GATA';

  @override
  String perkLevelReached(int level) {
    return 'Nivelul $level atins';
  }

  @override
  String get perkPickTitle => 'ALEGE UNUL';

  @override
  String get perkShield => 'Suflu nou';

  @override
  String get perkShieldDesc =>
      'Următoarea izbitură te duce cu 2 secunde înapoi';

  @override
  String get perkSlow => 'Încetinire';

  @override
  String get perkSlowDesc => 'Încetinește timp de 20 de secunde';

  @override
  String get perkDouble => 'Puncte duble';

  @override
  String get perkDoubleDesc => 'Puncte 2× timp de 20 de secunde';

  @override
  String get perkMagnetDesc =>
      'Îți trage mâncarea din apropiere în gură timp de 20 de secunde';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name EXPIRĂ · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SECUNDE. INTRĂ ÎN PANICĂ RESPONSABIL.';

  @override
  String lbLifeLost(String left) {
    return 'O VIAȚĂ PIERDUTĂ · RĂMASE: $left';
  }

  @override
  String lbHudLen(String len) {
    return 'LUNG $len';
  }

  @override
  String get lbScoreLabel => 'SCOR';

  @override
  String get lbTurnLeft => 'LA STÂNGA';

  @override
  String get lbTurnRight => 'LA DREAPTA';

  @override
  String get lbSwipeToSteer => 'GLISEAZĂ ȘI VIREAZĂ';

  @override
  String get lbPauseTitle => 'PAUZĂ';

  @override
  String get lbPauseLine => 'Mărul te așteaptă. Probabil.';

  @override
  String get lbResume => 'CONTINUĂ';

  @override
  String get lbResumeSub => '3 · 2 · 1, APOI START';

  @override
  String get lbRestart => 'REPORNEȘTE';

  @override
  String get lbRestartSub => 'același mod';

  @override
  String get lbPauseSettings => 'SETĂRI';

  @override
  String get lbPauseSettingsSub => 'comenzi · sunet';

  @override
  String get lbQuit => 'IEȘI ÎN MENIU';

  @override
  String get lbQuitSub => 'partida se încheie aici';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'PÂNĂ ACUM · $score PCT. · LUNG $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'BONC!';

  @override
  String lbCrashWall1(String len) {
    return 'Ai pupat peretele la lungimea $len.';
  }

  @override
  String get lbCrashWall2 => 'Peretele era acolo primul.';

  @override
  String get lbCrashWall3 => 'Pereții: neînvinși dintotdeauna.';

  @override
  String get lbCrashWallScore => 'PERETELE: 1 · TU: 0';

  @override
  String get lbCrashSelfTitle => 'AU.';

  @override
  String get lbCrashSelf1 => 'Te-ai mușcat pe tine. De ce?';

  @override
  String get lbCrashSelf2 => 'Coada: delicioasă, se pare.';

  @override
  String get lbCrashSelf3 => 'Autogustare detectată.';

  @override
  String get lbCrashTimeTitle => 'TIMPUL!';

  @override
  String get lbCrashTime1 => 'Timpul a expirat. Merele au scăpat.';

  @override
  String lbCrashTime2(String food) {
    return 'Mere în trei minute: $food. Respect.';
  }

  @override
  String get lbCrashStepTitle => 'AI CĂLCAT.';

  @override
  String get lbCrashStep1 =>
      'Ai trecut peste propriul drum. Modul Joc perfect nu iartă.';

  @override
  String get lbCrashQuitTitle => 'AI FUGIT.';

  @override
  String get lbCrashQuit1 => 'Ai încheiat partida. Noi n-am văzut nimic.';

  @override
  String get lbCrashGeneric => 'Sfârșit de partidă.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'A DOUA ȘANSĂ?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Păstrezi lungimea $len și tot scorul: $score.';
  }

  @override
  String get lbReviveWatch => 'VEZI RECLAMA · GRATIS';

  @override
  String lbRevivePay(String cost) {
    return 'PLĂTEȘTE $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'ai $coins';
  }

  @override
  String get lbReviveDecline => 'NU, ARATĂ-MI SCORUL';

  @override
  String get lbRevivePro => 'REÎNVIE · GRATIS CU PRO';

  @override
  String get lbReviveProHint => 'Cei cu Pro reînvie gratis. Zicem și noi.';

  @override
  String get lbGoBest => 'RECORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'atât de aproape. (nu prea.)';

  @override
  String get lbGoNewBest => 'RECORD NOU!';

  @override
  String get lbGoNewBestLine => 'Ăsta merită înrămat.';

  @override
  String lbGoRun(String run) {
    return 'PARTIDA $run';
  }

  @override
  String get lbGoChartTitle => 'PARTIDA TA, DESFĂȘURATĂ';

  @override
  String lbGoChartStats(String food, String combo) {
    return 'GUSTĂRI: $food · VÂRF ×$combo';
  }

  @override
  String get lbGoChartCaption =>
      '1 COLOANĂ = 1 GUSTARE · MAI ÎNALTĂ = MAI GUSTOASĂ';

  @override
  String get lbGoNoBites =>
      'N-ai mâncat nimic în partida asta. Graficul începe la prima îmbucătură.';

  @override
  String get lbAgain => 'DIN NOU';

  @override
  String get lbGoContinue => 'CONTINUĂ';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ sau reclamă · cu lungimea $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratis cu Pro · cu lungimea $len';
  }

  @override
  String get lbGoRevive => 'REÎNVIE';

  @override
  String get lbGoReviveWatchAd => 'VEZI RECLAMA';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'sau $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'A EXPIRAT';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ PRIMITE';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'zilnice gata: $ready · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'nimic de revendicat încă · mai joacă';

  @override
  String get lbClaim => 'REVENDICĂ';

  @override
  String get lbGoDoubleCoins => '2× MONEDE · RECLAMĂ';

  @override
  String get lbGoWatchReplay => 'VEZI RELUAREA';

  @override
  String get lbHome => 'ACASĂ';

  @override
  String get lbDailyTitle => 'ZILNIC';

  @override
  String get lbDailySubtitle => 'Trei gustări pe zi. Așa a zis doctorul.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done DIN $total GATA';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'serie: $days de zile',
      few: 'serie: $days zile',
      one: 'serie: 1 zi',
    );
    return '$_temp0 · resetare în $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'resetare în $time';
  }

  @override
  String get lbClaimAll => 'REVENDICĂ TOT';

  @override
  String get lbClaimAllDouble => 'REVENDICĂ TOT ×2';

  @override
  String get lbClaimAllDoubleLine => 'o reclamă scurtă, pradă dublă';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'MISIUNI SĂPTĂMÂNALE · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'prada cea mare vine duminică';

  @override
  String get lbWeeklyTitle => 'SĂPTĂMÂNAL';

  @override
  String get lbWeeklySubtitle =>
      'Gustări mai mari. Șapte zile ca să le termini.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'JOACĂ $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFEE';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked din $total. Celelalte $locked te judecă.';
  }

  @override
  String get lbFilterAll => 'TOATE';

  @override
  String lbFilterUnlocked(String count) {
    return 'DEBLOCATE $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'BLOCATE $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% GATA · PRIMITE: $claimed · ÎN AȘTEPTARE: $waiting';
  }

  @override
  String get lbClaimed => 'PRIMIT';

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
      other: 'încă $days de zile',
      few: 'încă $days zile',
      one: 'încă 1 zi',
    );
    return '$season · $_temp0. Profită la maximum.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · sezon încheiat. Vine altul nou.';
  }

  @override
  String get lbTier => 'TREAPTA';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'TRASEU PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP PÂNĂ LA TREAPTA $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'URMEAZĂ · TREAPTA $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Încă $n de trepte. Mănâncă mai repede.',
      few: 'Încă $n trepte. Mănâncă mai repede.',
      one: 'Încă o treaptă. Mănâncă mai repede.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n DE TREPTE',
      few: '$n TREPTE',
      one: '1 TREAPTĂ',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · VEZI RECLAMA';
  }

  @override
  String get lbYouAreHere => 'EȘTI AICI';

  @override
  String get lbFree => 'GRATIS';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'CLASAMENT';

  @override
  String get lbRanksSubtitle =>
      'După cea mai bună partidă a ta. Fără presiune.';

  @override
  String get lbTabGlobal => 'GLOBAL';

  @override
  String get lbTabWeekly => 'SĂPTĂMÂNAL';

  @override
  String get lbTabFriends => 'AMICI';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · TU · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'TU · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return 'Până la $leader: $gap. Ronțăie mai tare.';
  }

  @override
  String get lbRanksLeader => 'Ești pe locul 1. Toți aleargă după tine.';

  @override
  String get lbRanksEasyOnly =>
      'Partidele pe Ușor nu intră în clasament. Normal te așteaptă.';

  @override
  String get lbRanksOffline =>
      'Clasamentul are nevoie de internet. Șarpele tău, nu.';

  @override
  String get lbRanksEmpty => 'Nimeni aici încă. Începe tu.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'partide: $n',
      few: '$n partide',
      one: 'o partidă',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Șarpele tău, în cifre.';

  @override
  String get lbFunFact => 'ȘTIAI CĂ?';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies de plăcinte',
      few: '$pies plăcinte',
      one: 'o plăcintă',
    );
    return 'Mere mâncate: $apples. Cam $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes de minute',
      few: '$minutes minute',
      one: 'Un minut',
    );
    return '$_temp0 de șerpuit. Hidratează-te.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups de puteri culese',
      few: '$powerups puteri culese',
      one: 'O putere culeasă',
    );
    return '$_temp0. Ce lăcomie, ne place.';
  }

  @override
  String get lbSynced => 'PROGRES SINCRONIZAT';

  @override
  String get lbSyncedLine => 'Offline? Joacă oricum. Recuperăm mai târziu.';

  @override
  String get lbSyncPending => 'DE SINCRONIZAT';

  @override
  String get lbGuest => 'JOCI CA INVITAT';

  @override
  String get lbGuestLine =>
      'Asociază un cont ca să păstrezi șarpele pentru totdeauna.';

  @override
  String lbSignedInWith(String provider) {
    return 'CONECTAT · $provider';
  }

  @override
  String get lbStatBest => 'RECORD';

  @override
  String get lbStatGames => 'PARTIDE';

  @override
  String get lbStatPlayTime => 'TIMP DE JOC';

  @override
  String get lbStatAverage => 'MEDIE';

  @override
  String get lbStatFood => 'GUSTĂRI';

  @override
  String get lbStatPowerups => 'PUTERI';

  @override
  String get lbStats => 'STATISTICI';

  @override
  String get lbReplays => 'RELUĂRI';

  @override
  String get lbFriends => 'AMICI';

  @override
  String get lbTrophies => 'TROFEE';

  @override
  String lbFriendsOn(String count) {
    return '$count ON';
  }

  @override
  String get lbStoreTitle => 'MAGAZIN';

  @override
  String get lbStoreSubPro => 'Fără reclame. Tot stilul. Tu decizi.';

  @override
  String get lbStoreSubCoins => 'Monede pentru nerăbdători.';

  @override
  String get lbStoreSubThemes => 'Tablă nouă, aceleași năravuri.';

  @override
  String get lbStoreSubSkins => 'Același șarpe. Mult mai mult stil.';

  @override
  String get lbStoreSubTrails => 'Lasă-ți amprenta.';

  @override
  String get lbStoreSubPowerups => 'Mici trucuri. Perfect legale.';

  @override
  String get lbSnakeCoins => 'SNAKE COINS';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRATIS';
  }

  @override
  String get lbFreeCoinsLine => 'vezi o reclamă scurtă';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Fără reclame. Niciuna. Niciodată.';

  @override
  String get lbProPerkRevive => 'O reînviere gratuită în fiecare partidă';

  @override
  String lbProPerkThemes(String count) {
    return 'Joacă în toate lumile pictate ($count)';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Poartă orice skin din $skins și orice dâră din $trails';
  }

  @override
  String get lbProPerkCoins =>
      'Strângi de două ori mai repede monede pentru magazin';

  @override
  String get lbMonthly => 'LUNAR';

  @override
  String get lbYearly => 'ANUAL';

  @override
  String get lbPerMonth => 'pe lună';

  @override
  String get lbGoPro => 'TRECI LA PRO';

  @override
  String get lbProActive => 'PRO E ACTIV';

  @override
  String get lbProActiveLine => 'Mersi că susții șarpele.';

  @override
  String get lbStoreFooter =>
      'Prețurile vin din magazinul tău de aplicații. Anulezi oricând.';

  @override
  String get lbRestorePurchases => 'RESTAUREAZĂ ACHIZIȚII';

  @override
  String get lbRestoreAccountHint =>
      'Ai mai multe conturi? Achizițiile rămân la contul cu care le-ai cumpărat. Conectează-te cu acela ca să le restaurezi.';

  @override
  String get settingsRestoreSubtitle =>
      'Conectează-te cu contul cu care ai cumpărat';

  @override
  String get purchaseOtherAccountTitle => 'Cumpărat cu alt cont';

  @override
  String get purchaseOtherAccountBody =>
      'Achiziția a fost făcută cât erai pe alt cont Snake Classic și rămâne la acel cont. Dacă ai mai multe conturi, conectează-te cu cel folosit la cumpărare.';

  @override
  String lbBuyPrice(String price) {
    return 'CUMPĂRĂ · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'CUMPĂRĂ · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'sau gratis cu Pro';

  @override
  String get lbEquipped => 'ACTIV';

  @override
  String get lbEquip => 'ALEGE';

  @override
  String get lbSkinTagGolden => 'Bogat. Celebru. Cam înfumurat.';

  @override
  String get lbSkinTagFire => 'Frige la atingere.';

  @override
  String get lbSkinTagIce => 'Rece sub presiune.';

  @override
  String get lbSkinTagElectric => 'Șocant de rapid.';

  @override
  String get lbSkinTagRainbow => 'Toate culorile. Deodată.';

  @override
  String get lbSkinTagNeon => 'Se vede din spațiu.';

  @override
  String get lbSkinTagShadow => 'Acum îl vezi.';

  @override
  String get lbSkinTagGalaxy => 'Are lumi întregi în el.';

  @override
  String get lbSkinTagCrystal => 'A se mânui cu grijă.';

  @override
  String get lbSkinTagCosmic => 'Energie cât universul.';

  @override
  String get lbSkinTagDragon => 'Legal vorbind, nu e dragon.';

  @override
  String get lbSettingsTitle => 'SETĂRI';

  @override
  String get lbSettingsSubtitle => 'Reglează până îți vine bine.';

  @override
  String get lbControls => 'COMENZI';

  @override
  String get lbCtrlSwipe => 'GLISARE';

  @override
  String get lbCtrlSwipeSub => 'oriunde';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 săgeți';

  @override
  String get lbCtrlTurn => 'VIRAJ';

  @override
  String get lbCtrlTurnSub => 'stânga · dreapta';

  @override
  String get lbCtrlStick => 'STICK';

  @override
  String get lbCtrlStickSub => 'flotant';

  @override
  String get lbCtrlTagSwipe => 'Clasic';

  @override
  String get lbCtrlTagDpad => 'Precis';

  @override
  String get lbCtrlTagTurn => 'Relaxat';

  @override
  String get lbCtrlTagStick => 'Favoritul creatorului';

  @override
  String get gameJoystickHintDetail =>
      'Glisează în sus, în jos, la stânga sau la dreapta';

  @override
  String get lbGameplay => 'JOC';

  @override
  String get lbMode => 'MOD';

  @override
  String get lbBoard => 'TABLĂ';

  @override
  String get lbDifficulty => 'DIFICULTATE';

  @override
  String get lbCrashReplay => 'RELUAREA IZBITURII';

  @override
  String get lbCrashReplaySub => 'cât timp punem sare pe rană';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'RATĂ DE REÎMPROSPĂTARE MARE';

  @override
  String get settingsHighRefreshUnavailable => 'indisponibilă pe acest ecran';

  @override
  String get lbTheme => 'TEMĂ';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · GRATIS: $free · PREMIUM: $premium';
  }

  @override
  String get lbSoundFeel => 'SUNET ȘI VIBRAȚII';

  @override
  String get lbSoundFx => 'EFECTE SONORE';

  @override
  String get lbSoundFxSub => 'crocante, cum trebuie';

  @override
  String get lbMusic => 'MUZICĂ';

  @override
  String get lbHaptics => 'VIBRAȚII';

  @override
  String get lbHapticsSub => 'un mic bâzâit la fiecare îmbucătură';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'merge ca uns (dacă poate și telefonul)';

  @override
  String get lbReplayTutorial => 'REIA TUTORIALUL';

  @override
  String get lbPrivacy => 'DATE PERSONALE';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle => 'Oameni reali. Șerpi reali. Rivalități reale.';

  @override
  String get lbWins => 'CÂȘTIGATE';

  @override
  String get lbLosses => 'PIERDUTE';

  @override
  String get lbDraws => 'EGALE';

  @override
  String get lbRating => 'RATING';

  @override
  String get lbQuickMatch => 'MECI RAPID';

  @override
  String get lbQuickMatchLine =>
      '1v1 Clasic. Îți găsim un rival în câteva secunde.';

  @override
  String get lbFindMatch => 'CAUTĂ MECI';

  @override
  String lbSearching(String secs) {
    return 'ADULMECĂM UN RIVAL… ${secs}s';
  }

  @override
  String get lbCancel => 'ANULEAZĂ';

  @override
  String get lbGotCode => 'AI UN COD?';

  @override
  String get lbGotCodeLine =>
      'Șase litere. Mari sau mici, nu contează. Prietenia, poate.';

  @override
  String get lbCreateRoom => 'CREEAZĂ CAMERĂ';

  @override
  String get lbCreateRoomLine => 'Invită un prieten. Sau un amic-rival.';

  @override
  String get lbHouseSnake =>
      'Niciun curajos online? Șarpele casei intră după 15 s. Nu te ia peste picior.';

  @override
  String get lbTournamentsLive => 'TURNEE · LIVE';

  @override
  String get lbTournamentsLine => 'Bronz gratis · intrări de Argint și Aur';

  @override
  String get lbRoomTitle => 'CAMERĂ';

  @override
  String get lbRoomSubtitle => 'Trimite codul. Așteaptă cu emoții.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'JUCĂTORI $count/$max';
  }

  @override
  String get lbYou => 'TU';

  @override
  String get lbRival => 'RIVAL';

  @override
  String get lbWaitingYou => 'AȘTEPTĂM · atinge GATA, legendă';

  @override
  String get lbWaiting => 'AȘTEAPTĂ';

  @override
  String get lbReadyThem => 'GATA · se întinde amenințător';

  @override
  String get lbReadyYou => 'GATA · nervi de oțel';

  @override
  String get lbReadyCheck => 'EȘTI GATA?';

  @override
  String get lbReady => 'GATA';

  @override
  String get lbLeaveRoom => 'IEȘI DIN CAMERĂ';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'LIVE';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival conduce cu $gap. Ce tupeu.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Conduci cu $gap. Nu te umfla în pene.';
  }

  @override
  String get lbMatchTied => 'Egalitate. Mănâncă ceva.';

  @override
  String get lbVictory => 'VICTORIE';

  @override
  String lbVictoryLine(String rival) {
    return 'Ai șerpuit mai bine ca $rival.';
  }

  @override
  String get lbDefeat => 'PIERDUT';

  @override
  String lbDefeatLine(String rival) {
    return '$rival ia meciul ăsta.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Ambii șerpi s-au izbit. Scorul adversarului a decis.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival o să fie de nesuportat acum.';
  }

  @override
  String get lbDraw => 'EGAL';

  @override
  String get lbDrawLine => 'Echilibru perfect. Revanșă?';

  @override
  String get lbVersusFooterVictory =>
      'Orice victorie e un titlu care abia așteaptă să fie apărat.';

  @override
  String get lbVersusFooterDraw =>
      'Orice egal e o departajare care își așteaptă momentul.';

  @override
  String get lbVersusFooterDefeat =>
      'Orice înfrângere e o revanșă care își așteaptă momentul.';

  @override
  String get lbFinal => 'FINAL';

  @override
  String get lbMatchOver => 'Meci încheiat.';

  @override
  String get lbLength => 'LUNGIME';

  @override
  String get lbSurvived => 'AI REZISTAT';

  @override
  String get lbRematch => 'REVANȘĂ';

  @override
  String get lbBackToLobby => 'ÎNAPOI ÎN LOBBY';

  @override
  String get lbAdBreak => 'PAUZĂ DE RECLAMĂ';

  @override
  String lbAdBreakLine(String coins) {
    return 'Urmează o reclamă. O vezi pe toată pentru monede? +$coins';
  }

  @override
  String get lbAdBreakLine2 => 'Sau alege una scurtă, fără monede.';

  @override
  String lbAdStartsIn(String secs) {
    return 'ÎNCEPE ÎN $secs · SAU ALEGE RECLAMA SCURTĂ';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ LA FINAL';
  }

  @override
  String get lbWatchNow => 'VEZI ACUM';

  @override
  String get lbShortAd => 'RECLAMĂ SCURTĂ';

  @override
  String get lbAdBackHint => 'Și gestul Înapoi alege reclama scurtă.';

  @override
  String get lbAdStarting => 'ÎNCEPE RECLAMA…';

  @override
  String get lbNoAdNow => 'Nicio reclamă acum. Reîncearcă în câteva clipe.';

  @override
  String get lbServerDown =>
      'Serverele noastre s-au izbit de ceva. Progresul tău e în siguranță pe acest telefon.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · rivali reali';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de recompense gata',
      few: '$count recompense gata',
      one: '1 recompensă gata',
    );
    return 'Treapta $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Primești XP la fiecare partidă';

  @override
  String get lbMenuHowToPlay => 'CUM SE JOACĂ';

  @override
  String get lbMenuTournaments => 'TURNEE';

  @override
  String get lbMenuAbout => 'DESPRE';

  @override
  String get lbMenuHowToPlaySub => 'Glisări, moduri, puteri';

  @override
  String get lbMenuAboutSub => 'versiune, credite, legal';

  @override
  String get lbMenuFriendsSub => 'Adaugă rivali, vezi cine e online';

  @override
  String get lbMenuTrophiesSub => 'Borne de deblocat';

  @override
  String get lbLoadFailedTitle => 'Nu s-a încărcat';

  @override
  String get lbLoadFailedLine =>
      'Verifică conexiunea, apoi încearcă din nou. Progresul tău e în siguranță pe acest telefon.';

  @override
  String get lbSetupLoadoutNone => 'ATINGE UNA CA S-O ECHIPEZI';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'ECHIPAT: $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ECHIPAT · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Ca invitat poți juca și salva progresul local, dar nu poți face achiziții. Conectează-te cu Apple, Google sau e-mail când vrei să te abonezi sau să cumperi.';

  @override
  String get lbGuestNoteNoApple =>
      'Ca invitat poți juca și salva progresul local, dar nu poți face achiziții. Conectează-te cu Google sau e-mail când vrei să te abonezi sau să cumperi.';

  @override
  String get lbAuthLegalTitle => 'CONFIDENȚIALITATE + TERMENI';

  @override
  String get lbConsentTitle => 'TERMENI ACTUALIZAȚI';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'SALVEAZĂ PROGRESUL';

  @override
  String get lbUsernameTitle => 'NUMELE TĂU';

  @override
  String get lbShowPassword => 'Arată parola';

  @override
  String get lbHidePassword => 'Ascunde parola';

  @override
  String get lbSignedIn => 'CONT CONECTAT';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Toate partidele, numărate. Și cele proaste.';

  @override
  String get lbTrendUp => 'URCĂ';

  @override
  String get lbTrendDown => 'COBOARĂ';

  @override
  String get lbTrendFlat => 'STABIL';

  @override
  String get lbReplaysSubtitle =>
      'Rămân pe acest dispozitiv. Nu ajung niciodată online.';

  @override
  String get lbReplayTitle => 'RELUARE';

  @override
  String get lbReplayEnded => 'ÎNCHEIATĂ';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUZĂ';

  @override
  String get lbReplayPrevFrame => 'CADRUL ANTERIOR';

  @override
  String get lbReplayNextFrame => 'CADRUL URMĂTOR';

  @override
  String get lbFriendsSubtitle =>
      'Șerpi cunoscuți. Rivali pe care îi vei bate.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}z ${h}h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days DE ZILE LA RÂND',
      few: '$days ZILE LA RÂND',
      one: '1 ZI LA RÂND',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PCT.';
  }

  @override
  String get lbRefresh => 'REÎNCARCĂ';

  @override
  String get lbRouteErrorTitle => 'DÂRĂ PIERDUTĂ';

  @override
  String get lbRouteErrorBody =>
      'Ecranul acela nu există în această versiune a jocului.';

  @override
  String get lbRouteErrorHome => 'ÎNAPOI ACASĂ';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTURI ȘI TASTE';

  @override
  String get lbCtrlReferenceSub => 'ce face fiecare glisare și tastă';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, blocată';
  }

  @override
  String get lbLanguageRow => 'LIMBA APLICAȚIEI';

  @override
  String get lbPerYearBestValue => 'pe an · cel mai avantajos';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'pe an\n$perMonth/lună';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'OFERTĂ PRO: REDUCERE $percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Până pe $date. Planul se reînnoiește la prețul redus.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro are reducere $percent%';
  }

  @override
  String storeSavePercent(int percent) {
    return 'ECONOMIE $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days zile gratis, apoi $price$period. Anulează înainte să se termine proba și nu plătești nimic.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, cu reînnoire automată. Anulezi oricând.';
  }

  @override
  String get lbProAlsoIncluded => 'MAI INCLUDE';

  @override
  String get lbFreeTrack => 'TRASEU GRATUIT';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Profită acum.';
  }

  @override
  String get lbEndsIn => 'FINAL ÎN';

  @override
  String get lbStartsIn => 'ÎNCEPE ÎN';

  @override
  String get dfTitle => 'Cum ți se pare jocul?';

  @override
  String get dfBody => 'Dă o notă de la 1 la 5. Comentariul e opțional.';

  @override
  String get dfLow => 'Nu prea';

  @override
  String get dfHigh => 'Îl ador';

  @override
  String dfRatingOption(int rating) {
    return '$rating din 5';
  }

  @override
  String get dfFixFirst => 'Ce să reparăm mai întâi? (opțional)';

  @override
  String get dfTooHard => 'Prea greu';

  @override
  String get dfCommentLabel => 'Comentariu (opțional)';

  @override
  String get dfSend => 'Trimite';

  @override
  String get dfNotNow => 'Nu acum';

  @override
  String get dfThanks => 'Mulțumim — chiar ne ajută.';

  @override
  String get lbHomeFreePowerUp => 'PUTERE';

  @override
  String get lbHomeFreePowerUpSub => 'gratis · reclamă scurtă';

  @override
  String get lbHomePowerUps => 'PUTERI';

  @override
  String lbHomePowerUpsSub(String count) {
    return 'gata: $count · echipează una';
  }

  @override
  String get controlsHintSwipe => 'Glisează ca să virezi';

  @override
  String get controlsHintButtons => 'Atinge săgețile ca să virezi';

  @override
  String get controlsHintTurn => 'Atinge stânga sau dreapta ca să virezi';

  @override
  String get goNextUp => 'URMEAZĂ';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Sezon · treapta $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Mâine · ziua $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Bonusul de azi te așteaptă Acasă · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Amintește-mi mâine';

  @override
  String goRemindBody(Object score) {
    return 'Un singur ghiont ca să bați $score. Atât.';
  }

  @override
  String get goRemindSet => 'Memento setat pentru mâine';

  @override
  String get settingsSectionMoreGames => 'JOCURILE NOASTRE';

  @override
  String get moreGamesTitle => 'ALTE JOCURI';

  @override
  String get moreGamesSubtitle => 'Alte jocuri de la creatorii Snake Classic.';

  @override
  String get moreGamesMenuSub => 'puzzle, alergare, shootere';

  @override
  String get moreGamesSpaceShooter =>
      'Shooter spațial retro în pixeli, ca pe telefonul tău vechi';

  @override
  String get moreGamesSpaceShooterMore =>
      'Ecran verde, pixeli mari și un boss la finalul fiecărui nivel. Controlezi cu tastatura numerică, joystickul sau doar cu degetul.';

  @override
  String get moreGamesOurPick => 'ALEGEREA NOASTRĂ';

  @override
  String get moreGamesGet => 'DESCARCĂ GRATUIT';

  @override
  String get moreGamesOffline => 'Merge offline';

  @override
  String moreGamesLevels(int count) {
    return '$count de niveluri';
  }

  @override
  String moreGamesModes(int count) {
    return '$count moduri';
  }

  @override
  String get moreGamesDaily => 'Zilnic o provocare nouă';

  @override
  String get moreGamesNoTimers => 'Fără cronometru';

  @override
  String get moreGamesSolvable => 'Mereu rezolvabil';

  @override
  String get moreGamesWorldRanks => 'Clasament mondial';

  @override
  String get moreGamesSunstone =>
      'Alergare prin templu: glisează, sari și scapă de jaguari';

  @override
  String get moreGamesPourfect =>
      'Puzzle relaxant de sortat bile, merge offline';

  @override
  String get moreGamesScrewOut =>
      'Puzzle calm: desfă șuruburile, eliberează plăcile';

  @override
  String get moreGamesGridwell =>
      'Puzzle logic nonogram: descoperă imaginea din pixeli';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitaire: potrivește piesele, golește tabla';

  @override
  String get moreGamesFeatherwell =>
      'Puzzle tihnit de sortat păsări: fiecare stol completează cântecul';

  @override
  String get updatePlayOfferBody =>
      'O nouă versiune Snake Classic e gata. Actualizarea durează cam un minut, iar jocul repornește singur la final.';

  @override
  String get updateActionUpdateNow => 'Actualizează acum';

  @override
  String get ctrlButtonSize => 'Mărime butoane';

  @override
  String get ctrlSizeSmall => 'Mică';

  @override
  String get ctrlSizeNormal => 'Normală';

  @override
  String get ctrlSizeLarge => 'Mare';

  @override
  String get ctrlSizeExtraLarge => 'Uriașă';

  @override
  String get ctrlSwipeSensitivity => 'Sensibilitatea glisării';

  @override
  String get ctrlSensitivityLow => 'Mică';

  @override
  String get ctrlSensitivityNormal => 'Normală';

  @override
  String get ctrlSensitivityHigh => 'Mare';

  @override
  String get ctrlIntroTitle => 'Alege-ți comenzile';

  @override
  String get ctrlIntroBody =>
      'Glisare, D-Pad, butoane de viraj sau stick: virează cum îți vine cel mai bine. Poți schimba oricând.';

  @override
  String get ctrlIntroTune =>
      'Mărește butoanele, mută D-Pad-ul sau schimbă cât de departe glisezi în Setări → Comenzi sau din meniul de pauză.';

  @override
  String get ctrlIntroPlay => 'Joacă';

  @override
  String get abTitle => 'Despre';

  @override
  String get abSubtitle => 'Jocul și omul din spatele lui.';

  @override
  String get abTheGame => 'Jocul';

  @override
  String get abGameStory =>
      'Snake Classic e șarpele cu care ai crescut, refăcut pentru ziua de azi. O atingere și joci: 8 moduri, 11 lumi pictate, o provocare nouă în fiecare zi și Versus 1v1 live. Fără aglomerație, fără grabă. Doar tu, șarpele și următorul măr.';

  @override
  String get abInside => 'Ce găsești aici';

  @override
  String get abYourStory => 'Povestea ta de până acum';

  @override
  String get abNoGamesYet =>
      'Povestea ta începe cu prima partidă. Haide, mărul te așteaptă.';

  @override
  String get abStatGames => 'Partide';

  @override
  String get abStatBest => 'Record';

  @override
  String get abStatFood => 'Mere mâncate';

  @override
  String get abStatTime => 'Timp de joc';

  @override
  String abPlayingSince(String date) {
    return 'Joci din $date';
  }

  @override
  String get abMadeBy => 'Creat de';

  @override
  String get abDevRole => 'Dezvoltator independent';

  @override
  String get abDevNote =>
      'Salut, sunt Pranta. Fac Snake Classic pe cont propriu și fiecare actualizare pornește de la ce îmi spun jucătorii. Dacă ceva nu e în regulă sau ai o idee, mi-ar plăcea să aflu.';

  @override
  String get abWebsite => 'Site web';

  @override
  String get abFeedback => 'Trimite feedback';

  @override
  String get abFeedbackSub => 'Idei, buguri, orice';

  @override
  String get abThanks => 'Mulțumesc';

  @override
  String get abThanksBody =>
      'Tuturor celor care joacă, dau note și scriu: mulțumesc. Datorită vouă crește șarpele.';

  @override
  String get crChipHowToPlay => 'Cum se joacă';

  @override
  String get tuTitle => 'Temă nouă deblocată';

  @override
  String tuBody(String theme) {
    return '$theme e a ta în următoarele 24 de ore. Încearc-o acum sau alege-o mai târziu din Setări ori din Magazin.';
  }

  @override
  String get tuTry => 'Încearc-o';

  @override
  String get tuLater => 'Altă dată';

  @override
  String get storeProOneTime =>
      'Preferi să plătești o dată? „Fără reclame” e o achiziție unică.';

  @override
  String get storeProDownloads => '50.000+ de descărcări. Mulțumim!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ pe Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '−$count LUNGIME';
  }

  @override
  String get hintBonus => 'Mâncare aurie: 25 de puncte';

  @override
  String get hintSpecial => 'Stea: 50 de puncte';

  @override
  String get hintGolden => 'Măr de aur: 100 de puncte!';

  @override
  String get hintBerry => 'Afină light: −3 la lungime';

  @override
  String get hintSpeed => 'Viteză: mai rapid, cu puncte duble';

  @override
  String get hintShield => 'Scut: treci prin pereți și prin tine';

  @override
  String get hintScore => 'Puncte duble la orice îmbucătură';

  @override
  String get hintSlow => 'Încetinire: ai timp să virezi';

  @override
  String get hintMagnet => 'Magnet: mâncarea din jur vine la tine';

  @override
  String get hintRewind => 'Derulare: anulează următoarea izbitură';

  @override
  String lbLevelGift(String level) {
    return 'NIV $level · PUTERE BONUS';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'VITEZĂ · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Sfat: atinge tabla pe partea spre care vrei să cotești.';

  @override
  String get goTipWall => 'Sfat: cotește cu câteva pătrate înainte de perete.';

  @override
  String get goTipTail => 'Sfat: lasă puțin loc între cap și coadă.';

  @override
  String goTryMode(String mode) {
    return 'ÎNCEARCĂ $mode';
  }

  @override
  String get pfTitle => 'Spune-ne ce nu merge';

  @override
  String get pfRowSubtitle => 'Ajunge direct la dezvoltator';

  @override
  String get pfControls => 'Comenzi';

  @override
  String get pfAds => 'Reclame';

  @override
  String get pfPerformance => 'Lent sau cu erori';

  @override
  String get pfOther => 'Altceva';

  @override
  String get pfMessage => 'Ce s-a întâmplat?';

  @override
  String get pfMessageOptional => 'Ce s-a întâmplat? (opțional)';

  @override
  String get pfSentWith =>
      'Se trimite cu versiunea jocului, modelul telefonului și setările comenzilor.';

  @override
  String get pfFailed => 'Nu s-a putut salva. Încearcă din nou.';

  @override
  String get ccQuestion => 'Cum ți se par comenzile?';

  @override
  String get ccGood => 'Bune';

  @override
  String get ccNotGreat => 'Nu prea bune';

  @override
  String get ccPickTitle => 'Găsește ce ți se potrivește';

  @override
  String get ccPickBody =>
      'Atinge un tip de comenzi ca să schimbi. Se salvează imediat.';

  @override
  String get ccPickDone => 'Gata';

  @override
  String get raceTitle => 'Întrece-ți recordul';

  @override
  String get raceLine =>
      'Aleargă după șarpele transparent al celei mai bune partide. Aceeași mâncare, fără puteri.';

  @override
  String get raceSetPace => 'DĂ TONUL';

  @override
  String raceAhead(String gap) {
    return '$gap ÎN FAȚĂ';
  }

  @override
  String raceBehind(String gap) {
    return '$gap ÎN URMĂ';
  }

  @override
  String get raceEven => 'CAP LA CAP';

  @override
  String get raceAgain => 'Încă o cursă';

  @override
  String get raceCourse => 'Traseu';

  @override
  String get raceRival => 'Adversar';

  @override
  String get raceRivalBest => 'Recordul tău';

  @override
  String get raceRivalLast => 'Ultima cursă';

  @override
  String get raceNoRun => 'nicio cursă încă';

  @override
  String get raceNewFood => 'Altă ordine a mâncării pe acest traseu';

  @override
  String get raceNewFoodConfirm =>
      'Îți șterge recordul de aici. Atinge din nou ca să confirmi.';

  @override
  String get raceStart => 'Start';

  @override
  String get raceTookLead => 'AI TRECUT ÎN FAȚĂ';

  @override
  String get raceRivalDone => 'AICI S-A OPRIT PARTIDA VECHE';

  @override
  String get raceNewBest => 'RECORD NOU! CONTINUĂ';

  @override
  String raceWonBy(String n) {
    return 'AI CÂȘTIGAT CU $n';
  }

  @override
  String raceLostBy(String n) {
    return 'AI PIERDUT CU $n';
  }

  @override
  String get raceTied => 'EGAL';

  @override
  String raceStreak(String n) {
    return 'SERIE DE VICTORII: $n';
  }

  @override
  String get raceYou => 'Tu';

  @override
  String get shareAppTitle => 'Distribuie Snake Classic';

  @override
  String get shareAppSub => 'Trimite jocul unui prieten';

  @override
  String get shareAppText => 'Joc Snake Classic. Hai să-mi bați recordul!';

  @override
  String get shareScoreLabel => 'Distribuie scorul meu';

  @override
  String shareScoreText(String score) {
    return 'Scorul meu în Snake Classic: $score. Poți mai mult?';
  }

  @override
  String get shareRoomLabel => 'Distribuie codul camerei';

  @override
  String shareRoomText(String code) {
    return 'Joacă împotriva mea în Snake Classic! Codul camerei: $code';
  }

  @override
  String get updCheckTitle => 'Caută actualizări';

  @override
  String updCheckVersion(String version) {
    return 'Versiunea $version';
  }

  @override
  String get updCheckChecking => 'Se verifică…';

  @override
  String get updCheckUpToDate => 'Ai cea mai nouă versiune';

  @override
  String get updCheckFailed => 'Verificarea nu a reușit. Încearcă mai târziu.';

  @override
  String get notifBlockedTitle => 'Notificările sunt oprite';

  @override
  String get notifBlockedSub =>
      'Telefonul le blochează. Atinge ca să le pornești.';

  @override
  String get updateFailedTitle => 'Actualizarea nu s-a încheiat';

  @override
  String get updateFailedBody =>
      'Progresul tău e în siguranță și poți juca în continuare. Încearcă din nou sau actualizează din Google Play.';

  @override
  String get updateOpenPlay => 'Deschide Google Play';

  @override
  String get continueRunTitle => 'Continui jocul?';

  @override
  String continueRunBody(String score, String level) {
    return 'Scor $score, nivelul $level. Șarpele tău e exact unde l-ai lăsat.';
  }

  @override
  String get continueRunNew => 'JOC NOU';

  @override
  String get mazesTitle => 'Labirinturi';

  @override
  String get mazesHow =>
      '20 de labirinturi, câte 3 vieți. Păstrează-le pe toate pentru 3 stele.';

  @override
  String mazeName(String n) {
    return 'LABIRINTUL $n';
  }

  @override
  String mazeGoal(String n) {
    return 'MĂNÂNCĂ $n CA SĂ-L TERMINI';
  }

  @override
  String get mazeCleared => 'LABIRINT TERMINAT';

  @override
  String get mazeNext => 'URMĂTORUL';

  @override
  String get mazeAll => 'LABIRINTURI';

  @override
  String mazeStars(String n) {
    return 'Stele: $n din 3';
  }

  @override
  String get mazeLocked => 'Termină mai întâi labirintul anterior';

  @override
  String get stepTitle => 'Modul Pași';

  @override
  String get stepHow =>
      'Șarpele se mișcă doar când te miști tu. Ajungi la măr înainte să rămâi fără mutări.';

  @override
  String get stepStart => 'O GLISARE SAU O ATINGERE = O MUTARE';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n DE MUTĂRI',
      few: '$n MUTĂRI',
      one: '$n MUTARE',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'FĂRĂ MUTĂRI';

  @override
  String get stepOutLine => 'Fără mutări. Mărul a așteptat.';

  @override
  String get stepBoxedTitle => 'BLOCAT';

  @override
  String get stepBoxedLine => 'Șarpe în toate părțile. Tot al tău.';

  @override
  String get goalsTitle => 'PRIMELE OBIECTIVE';

  @override
  String goalEat(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mănâncă $n de mere',
      few: 'Mănâncă $n mere',
      one: 'Mănâncă $n măr',
    );
    return '$_temp0';
  }

  @override
  String goalScore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Fă $n de puncte într-un joc',
      few: 'Fă $n puncte într-un joc',
      one: 'Fă $n punct într-un joc',
    );
    return '$_temp0';
  }

  @override
  String get goalPowerUp => 'Prinde un power-up';

  @override
  String goalPlay(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Joacă $n de jocuri',
      few: 'Joacă $n jocuri',
      one: 'Joacă $n joc',
    );
    return '$_temp0';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Încă $n',
      few: 'Încă $n',
      one: 'Ultimul',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Obiectiv atins! Încă $n',
      few: 'Obiectiv atins! Încă $n',
      one: 'Obiectiv atins! Mai e unul',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Termină cele 6 obiective pentru șarpele Vlăstar';

  @override
  String get goalsAllDone => 'Primele obiective sunt gata';

  @override
  String get goalsEarned => 'Șarpele Vlăstar e al tău';

  @override
  String get skinSprout => 'Șarpele Vlăstar';

  @override
  String get skinSproutDesc => 'Un șarpe verde tânăr cu două frunze pe cap';

  @override
  String get streakForgiven => 'O zi ratată se iartă';

  @override
  String goBestThenMode(String mode) {
    return 'Record nou! Acum încearcă $mode';
  }

  @override
  String get practiceTitle => 'ÎNCEARCĂ DIN NOU MOMENTUL';

  @override
  String get practiceHow => 'Antrenament. Aici nu contează nimic.';

  @override
  String get practiceMadeIt => 'AI REUȘIT';

  @override
  String get practiceAgain => 'DIN NOU';

  @override
  String get practiceBack => 'ÎNAPOI';

  @override
  String get dailyBoardTitle => 'Tabla zilei';

  @override
  String get dailyBoardHow =>
      'Aceeași tablă și aceeași mâncare pentru toți. Contează cel mai bun joc al tău.';

  @override
  String get dailyBoardToday => 'Azi';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de jucători',
      few: '$n jucători',
      one: '$n jucător',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'CEL MAI BUN AZI: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return 'Locul $rank din $total';
  }

  @override
  String get dailyBoardSee => 'Vezi clasamentul';

  @override
  String get dailyBoardNotPlayed => 'Nu ai niciun joc aici';

  @override
  String get dailyBoardWaiting =>
      'Cel mai bun joc al tău nu a fost trimis încă';

  @override
  String get dailyBoardEmpty => 'Nimeni nu a jucat tabla asta';
}
