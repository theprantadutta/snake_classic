// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get settingsSectionLanguage => 'NYELV';

  @override
  String get languageSystemDefault => 'Rendszer szerint';

  @override
  String get languageSystemDefaultSubtitle => 'A készülék nyelvét követi';

  @override
  String get commonCancel => 'Mégse';

  @override
  String get mpOpponent => 'Ellenfél';

  @override
  String get mpTimeUpDraw => 'Lejárt az idő – hajszálra döntetlen!';

  @override
  String get mpTimeUpYouWon => 'Lejárt az idő – neked volt több pontod.';

  @override
  String get mpTimeUpYouLost =>
      'Lejárt az idő – az ellenfélnek volt több pontja.';

  @override
  String get mpMutualCrashDraw => 'Mindkét kígyó ütközött – döntetlen!';

  @override
  String get mpMutualCrashYouWon =>
      'Mindkét kígyó ütközött – a te pontszámod döntött.';

  @override
  String get mpMutualCrashYouLost =>
      'Mindkét kígyó ütközött – az ellenfél pontszáma döntött.';

  @override
  String get mpMatchCancelled => 'A meccs elmaradt.';

  @override
  String get mpLastSnakeStanding =>
      'Az ellenfeled ütközött. Te maradtál talpon!';

  @override
  String get mpDeathWall => 'Falnak ütköztél.';

  @override
  String get mpDeathSelf => 'Magadba ütköztél.';

  @override
  String get mpDeathOpponent => 'Az ellenfeledbe ütköztél.';

  @override
  String get mpDeathHeadOn => 'Frontális ütközés!';

  @override
  String get mpDeathForfeit => 'Túl sokáig voltál offline – feladott meccs.';

  @override
  String get mpBetterLuck => 'Legközelebb sikerül!';

  @override
  String get mpRewardProcessing => 'Jutalmak feldolgozása…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count érme',
      one: '+$count érme',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Kilépsz a játékból?';

  @override
  String get mpLeaveGameBody =>
      'A meccs tovább fut a szerveren – ha kilépsz, feladod.';

  @override
  String get mpLeave => 'Kilépés';

  @override
  String get mpReconnecting => 'ÚJRACSATLAKOZÁS…';

  @override
  String get mpReconnectingBody => 'A meccs tovább fut a szerveren.';

  @override
  String get mpGetReady => 'KÉSZÜLJ!';

  @override
  String get mpDroppingIntoArena => 'Irány az aréna…';

  @override
  String get mpWaitingPlayer => 'Várunk…';

  @override
  String get mpOut => 'VÉGE';

  @override
  String get mpLength => 'HOSSZ';

  @override
  String get mpReconnectingInline => 'újracsatlakozás…';

  @override
  String get puSpeedBoost => 'Gyorsítás';

  @override
  String get puInvincibility => 'Sebezhetetlenség';

  @override
  String get puScoreMultiplier => 'Pontszorzó';

  @override
  String get puSlowMotion => 'Lassítás';

  @override
  String get homeNoAdReady =>
      'Még nincs kész reklám – próbáld újra pár másodperc múlva.';

  @override
  String get homeFreeSpeedBoostTitle => 'Ingyen Gyorsítás';

  @override
  String get homeFreeSpeedBoostBody =>
      'Nézz meg egy rövid reklámot, és kapsz egy ingyen Gyorsítás erősítőt a felszerelésedbe. A következő játékod 5. másodpercében kapcsol be.';

  @override
  String get homeNotNow => 'Most nem';

  @override
  String get homeWatchAd => 'Reklám megnézése';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Az ingyen Gyorsítás bekerült a felszerelésedbe!';

  @override
  String get homeAdNotFinished =>
      'A reklám félbeszakadt – a jutalomhoz nézd végig.';

  @override
  String get homeStartPlaying => 'JÁTÉK INDÍTÁSA';

  @override
  String get settingsSectionVisual => 'LÁTVÁNY';

  @override
  String get settingsSectionNotifications => 'ÉRTESÍTÉSEK';

  @override
  String get settingsSectionUserProfile => 'PROFIL';

  @override
  String get settingsSectionHelp => 'SÚGÓ ÉS BEMUTATÓ';

  @override
  String get settingsSectionLegal => 'JOGI TUDNIVALÓK';

  @override
  String get settingsSectionPremium => 'PRÉMIUM FUNKCIÓK';

  @override
  String get settingsSnapMovement => 'Kockánkénti mozgás';

  @override
  String get settingsSnapMovementSubtitle =>
      'Kockáról kockára lép, mint az eredeti. Gombnyomásra azonnal fordul.';

  @override
  String get gameTurnLeft => 'Fordulás balra';

  @override
  String get gameTurnRight => 'Fordulás jobbra';

  @override
  String get gameTurnControls => 'Fordulógombok';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Told az irányításhoz';

  @override
  String get wtControlOptionsTitle => 'Nem jön be a húzás?';

  @override
  String get wtControlOptionsMsg =>
      'Inkább gombokat szeretnél? Állítsd meg a játékot, és válassz D-padot, két nagy fordulógombot vagy lebegő joysticket. Ha azonnali fordulást szeretnél, kapcsold be a Kockánkénti mozgást. Mindent megtalálsz a Beállítások → Irányítás alatt is.';

  @override
  String get insTurnButtons => 'Fordulógombok';

  @override
  String get insTurnButtonsDesc =>
      'Két nagy gomb a két sarokban: balra és jobbra fordít. Sosem fordul vissza';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Érintsd meg bárhol az irányítóterületet, és csúsztasd fel, le, balra vagy jobbra';

  @override
  String get insSnap => 'Kockánkénti mozgás';

  @override
  String get insSnapDesc =>
      'Kockáról kockára lép, mint az eredeti, így gombnyomásra azonnal fordul';

  @override
  String get settingsOnScreenControls => 'Képernyőgombok';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-pad, fordulógombok vagy joystick – a Gombelrendezésnél választhatsz';

  @override
  String get settingsDPadPosition => 'D-pad helye';

  @override
  String get settingsDesktopControls => 'Irányítás gépen/weben';

  @override
  String get settingsArrowKeys => 'Nyílbillentyűk';

  @override
  String get settingsWasdKeys => 'WASD-gombok';

  @override
  String get settingsSpacebar => 'Szóköz';

  @override
  String get settingsMouseClick => 'Egérkattintás';

  @override
  String get settingsChangeDirection => 'Irányváltás';

  @override
  String get settingsPauseResume => 'Szünet/folytatás';

  @override
  String get settingsTouchControlsIfAvailable => 'Érintéses irányítás (ha van)';

  @override
  String get settingsTouchControls => 'Érintéses irányítás';

  @override
  String get settingsSwipeGestures => 'Húzás';

  @override
  String get settingsTapScreen => 'Koppintás';

  @override
  String get settingsSwipeUp => 'Húzás felfelé ↑';

  @override
  String get settingsSwipeDown => 'Húzás lefelé ↓';

  @override
  String get settingsSwipeLeft => 'Húzás balra ←';

  @override
  String get settingsSwipeRight => 'Húzás jobbra →';

  @override
  String get settingsMoveSnakeUp => 'A kígyó felfelé megy';

  @override
  String get settingsMoveSnakeDown => 'A kígyó lefelé megy';

  @override
  String get settingsMoveSnakeLeft => 'A kígyó balra megy';

  @override
  String get settingsMoveSnakeRight => 'A kígyó jobbra megy';

  @override
  String get settingsGameModeLocked =>
      'Játékmódot a mostani játék után válthatsz';

  @override
  String get settingsEasyNote =>
      'Könnyű fokozaton is jár az érme, az XP és a trófea – csak a rekordok és a ranglisták szünetelnek.';

  @override
  String get settingsDifficultyLocked =>
      'Nehézséget a mostani játék után válthatsz.';

  @override
  String get settingsBoardSizeLocked =>
      'Pályaméretet a mostani játék után válthatsz';

  @override
  String get settingsCrashFeedbackSubtitle => 'Meddig látsszon az ütközés oka';

  @override
  String get settingsScreenShake => 'Képernyőrázkódás';

  @override
  String get settingsScreenShakeSubtitle =>
      'Rázkódik a kép ütközéskor és játékeseményeknél';

  @override
  String get settingsBrowseThemes => 'TÉMÁK BÖNGÉSZÉSE';

  @override
  String get settingsSnakeTrail => 'Csóvaeffektek';

  @override
  String get settingsSnakeTrailSubtitle => 'Részecskecsóva a kígyó mögött';

  @override
  String get settingsSectionDisplay => 'KIJELZŐ';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'max. $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Kijelző vizsgálata…';

  @override
  String get settingsDisplayCurrentCaption =>
      'A képernyőd most ilyen gyakran frissül.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'A telefonod $rate Hz-en tartja a Snake Classicot. Ha többet szeretnél, állítsd a telefon kijelzőbeállításaiban magasra a képfrissítési gyakoriságot.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Be van kapcsolva az energiatakarékos mód, ezért a kijelző alapértéken maradhat, amíg ki nem kapcsolod.';

  @override
  String get settingsDisplayThermalNote =>
      'A készüléked felmelegedett. Egy ideig lassabban frissíthet, hogy lehűljön – ez normális.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Ez a képernyő egyetlen képfrissítési gyakoriságot tud, így itt nincs mit feloldani. A játék már most a lehető legsimábban fut ezen a készüléken.';

  @override
  String get settingsDisplayFooter =>
      'A Snake Classic 60 Hz-en fut, hacsak be nem kapcsolod a magasabb értéket a Hang és érzet résznél. A magasabb érték simább képet ad, de több energiát fogyaszt, és a készülék energiatakarékossága mindig elsőbbséget élvez.';

  @override
  String get settingsDisplaySupportedTitle => 'EZ A KIJELZŐ';

  @override
  String get settingsNotifDailyReminder => 'Napi emlékeztető';

  @override
  String get settingsNotifTournament => 'Versenyértesítések';

  @override
  String get settingsNotifAchievement => 'Új trófeák';

  @override
  String get settingsNotifSocial => 'Baráti hírek';

  @override
  String get settingsNotifSpecialEvents => 'Különleges események';

  @override
  String get settingsNotSet => 'Nincs megadva';

  @override
  String get settingsUsername => 'Felhasználónév';

  @override
  String get settingsGuestAccount => 'Vendégfiók';

  @override
  String get accountSwitchTitle => 'Belépsz egy meglévő fiókba?';

  @override
  String get accountSwitchBody =>
      'Ha ezzel a fiókkal már játszottál a Snake Classickal, az ott elért haladásod áll vissza, és az marad meg. Az ezen a készüléken szerzett érmék, pontszámok és statisztikák nem kerülnek át.\n\nHa inkább ennek a készüléknek a haladását tartanád meg, olyan fiókot válassz, amellyel még nem játszottál.';

  @override
  String get accountSwitchConfirm => 'Belépek így is';

  @override
  String get settingsAuthenticatedAccount => 'Hitelesített fiók';

  @override
  String get accountNotBackedUpTitle => 'Nincs mentve';

  @override
  String get accountNotBackedUpBody =>
      'A haladásod ehhez a telepítéshez kötődik. Jelentkezz be, hogy újratelepítés után vagy új telefonon is visszakapd.';

  @override
  String get settingsChangeUsername => 'FELHASZNÁLÓNÉV MÓDOSÍTÁSA';

  @override
  String get settingsGuestSignInHint =>
      'Lépj be, hogy megmaradjon a haladásod, és barátokkal játszhass';

  @override
  String get settingsUsernameVisibleHint =>
      'A nevedet a barátaid és a ranglisták nézői látják';

  @override
  String get settingsReplayTutorial => 'BEMUTATÓ ÚJRA';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Nézd meg újra a kezdőlap vagy a játék bemutatóját';

  @override
  String get settingsAboutCredits => 'NÉVJEGY';

  @override
  String get settingsAboutCreditsSubtitle => 'Verzió, készítők és linkek';

  @override
  String get settingsRateApp => 'ÉRTÉKELD A JÁTÉKOT';

  @override
  String get settingsRateAppSubtitleIos =>
      'Tetszik a játék? Írj róla értékelést az App Store-ban';

  @override
  String get settingsRateAppSubtitle => 'Tetszik a játék? Írj róla értékelést!';

  @override
  String get settingsAdPrivacy => 'ADATVÉDELEM ÉS REKLÁMOK';

  @override
  String get settingsAdPrivacySubtitle =>
      'Hozzájárulás a személyre szabott reklámokhoz';

  @override
  String get settingsAdPrivacyUnavailable =>
      'A reklámok adatvédelmi beállításai most nem érhetők el.';

  @override
  String get settingsReplayDialogTitle => 'Bemutató újra';

  @override
  String get settingsReplayDialogBody => 'Melyik bemutatót nézed meg újra?';

  @override
  String get settingsHomeTour => 'Kezdőlap';

  @override
  String get settingsGameTutorial => 'Játék';

  @override
  String get settingsPrivacyPolicyTitle => 'Adatvédelmi szabályzat';

  @override
  String get settingsPrivacyPolicyButton => 'ADATVÉDELMI SZABÁLYZAT';

  @override
  String get settingsTermsTitle => 'Felhasználási feltételek';

  @override
  String get settingsTermsButton => 'FELHASZNÁLÁSI FELTÉTELEK';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'A vételárat a vásárlás megerősítésekor az App Store-fiókodra terheljük. Az előfizetés automatikusan megújul ugyanazon az áron és ugyanarra az időtartamra, kivéve, ha legalább 24 órával az aktuális időszak vége előtt lemondod. Vásárlás után a fiókbeállításaidban bármikor kezelheted vagy lemondhatod.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'A vételárat a vásárlás megerősítésekor a Google Play-fiókodra terheljük. Az előfizetés automatikusan megújul ugyanazon az áron és ugyanarra az időtartamra, kivéve, ha legalább 24 órával az aktuális időszak vége előtt lemondod. Vásárlás után a Google Play előfizetési beállításaiban bármikor kezelheted vagy lemondhatod.';

  @override
  String get legalTermsEulaLink => 'Felhasználási feltételek (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Felhasználónév módosítása';

  @override
  String get settingsCurrentLabel => 'Mostani:';

  @override
  String get settingsUsernameDialogBody =>
      'Válassz egyedi felhasználónevet, amely téged képvisel a játékban.';

  @override
  String get settingsEnterNewUsername => 'Írd be az új felhasználónevet';

  @override
  String get settingsUsernameRules =>
      '• 3–20 karakter\n• Betűvel kell kezdődnie\n• Csak betű, szám és aláhúzásjel lehet benne';

  @override
  String get settingsUsernameUpdateFailed =>
      'Nem sikerült módosítani a felhasználónevet';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Az új felhasználóneved: „$name”';
  }

  @override
  String get settingsUpdate => 'Módosítás';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Prémium állapot';

  @override
  String get settingsActiveSubscription => 'Aktív előfizetés';

  @override
  String get settingsUnlockPremium => 'Oldd fel a prémium funkciókat';

  @override
  String settingsRenews(String date) {
    return 'Megújul: $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Legyél Pro!';

  @override
  String get settingsRestorePurchases => 'Vételek visszaállítása';

  @override
  String get settingsPurchaseHistory => 'Vásárlási előzmények';

  @override
  String get settingsSnakeCosmetics => 'Kígyókinézetek';

  @override
  String get settingsBattlePass => 'Szezonbérlet';

  @override
  String settingsTier(int tier) {
    return '$tier. fok';
  }

  @override
  String get settingsRestoring => 'Vételek visszaállítása...';

  @override
  String get settingsRestored => 'Sikerült visszaállítani a vételeket!';

  @override
  String get settingsRestoreFailed =>
      'Nem sikerült visszaállítani a vételeket. Próbáld újra.';

  @override
  String get settingsNoPurchases => 'Nincs korábbi vásárlás';

  @override
  String get settingsUnknown => 'Ismeretlen';

  @override
  String settingsStatusLine(String status) {
    return 'Állapot: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Dátum: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return '$number. vásárlás';
  }

  @override
  String get settingsDataParseError => 'Adatfeldolgozási hiba';

  @override
  String get settingsClose => 'Bezárás';

  @override
  String get settingsHistoryLoadFailed =>
      'Nem sikerült betölteni az előzményeket';

  @override
  String get settingsUnknownDate => 'Ismeretlen dátum';

  @override
  String get mpLobbyNoFriends =>
      'Még nincs barátod itt – vegyél fel párat a Barátok képernyőn!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Barát meghívása · szoba: $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Meghívó elküldve: $name!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Nem sikerült elküldeni a meghívót – próbáld újra';

  @override
  String get mpLobbyOffline =>
      'Offline vagy. A többjátékos módhoz internet kell.';

  @override
  String get mpLobbyGo => 'RAJT!';

  @override
  String get mpLobbyGetReady => 'Készülj!';

  @override
  String get mpLobbyRoomCodeCopied => 'Szobakód kimásolva!';

  @override
  String get mpLobbyFinding => 'KERESÉS...';

  @override
  String get mpLobbySearching => 'JÁTÉKOSOK KERESÉSE...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count játékos',
      one: '$count játékos',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Helyed a sorban: $position.';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'NINCS KAPCSOLAT';

  @override
  String get mpLobbyConnectionLostBody =>
      'Keresés közben megszakadt a kapcsolat.\nNézd meg a wifit vagy a mobilnetet, és próbáld újra.';

  @override
  String get mpLobbyTimedOutTitle => 'MÉG NINCS ELLENFÉL';

  @override
  String get mpLobbyTimedOutBody =>
      'A keresés a szokásosnál tovább tartott.\nPróbáld újra – általában egy percen belül lesz meccs.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Megszakadt a kapcsolat – várunk az újracsatlakozásra…';

  @override
  String get mpLobbyUnreachableTitle => 'NEM ÉRHETŐ EL A MECCSKERESŐ';

  @override
  String get mpLobbyUnreachableBody =>
      'Nem értük el a szervert.\nNézd meg a kapcsolatot, és próbáld újra.';

  @override
  String get mpLobbyGoBack => 'VISSZA';

  @override
  String get mpLobbyTryAgain => 'PRÓBÁLD ÚJRA';

  @override
  String get mpLobbyJoinRoom => 'BELÉPÉS A SZOBÁBA';

  @override
  String get mpLobbyEnterRoomCode => 'Írd be a szobakódot';

  @override
  String get mpLobbyWaitingForPlayer => 'Várunk egy játékosra...';

  @override
  String get mpLobbyStartGame => 'JÁTÉK INDÍTÁSA';

  @override
  String get mpLobbyWaitingForHost => 'Várunk, hogy a házigazda indítson...';

  @override
  String get mpLobbyReadyDone => 'KÉSZ!';

  @override
  String get mpModeClassicDesc => 'Hagyományos kígyócsata';

  @override
  String get mpModeSpeedDesc => 'A tempó egyre nő';

  @override
  String get mpModeSurvivalDesc => 'Az utolsó talpon maradó kígyó nyer';

  @override
  String get mpModePowerUpDesc => 'Erősítők mindenhol!';

  @override
  String get mpStatusWaiting => 'Várakozik';

  @override
  String get mpStatusReady => 'Kész';

  @override
  String get mpStatusPlaying => 'Játszik';

  @override
  String get mpStatusCrashed => 'Ütközött';

  @override
  String get mpStatusDisconnected => 'Megszakadt';

  @override
  String get goNoAdAvailable =>
      'Most nincs elérhető reklám, próbáld újra kicsit később';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Duplázott érmék – +$count bónusz érme!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count bónusz érme a reklámért!';
  }

  @override
  String goClaimedTotal(Object count) {
    return '$count érme átvéve a napi kihívásokért!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'VERSENYEREDMÉNY ELKÜLDVE!';

  @override
  String get goRibbonTournamentFailed =>
      'NEM MENT EL AZ EREDMÉNY – NÉZD MEG A NETET';

  @override
  String get goRibbonTournamentSubmitting => 'VERSENYEREDMÉNY KÜLDÉSE…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Rövid reklám a következő játék előtt · +$count érme';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Rövid reklám jön a következő játék előtt';

  @override
  String get adBreakStarting => 'Indul a reklám…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Érmék';

  @override
  String get storeTabThemes => 'Témák';

  @override
  String get storeTabSkins => 'Kinézet';

  @override
  String get storeTabTrails => 'Csóvák';

  @override
  String get storeTabPowerUps => 'Erősítők';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '${multiplier}x PLUSZ';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Fizess elő, mielőtt lejár az ingyen Pro';

  @override
  String get storeMonthly => 'Havi';

  @override
  String get storeYearly => 'Éves';

  @override
  String get storePerMonth => '/hó';

  @override
  String get storePerYear => '/év';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days nap ingyenes próba';
  }

  @override
  String get storeStartFreeTrial => 'Ingyenes próba indítása';

  @override
  String storePlanDisplayName(Object title) {
    return '$title csomag';
  }

  @override
  String get storeVerifyingEllipsis => 'Ellenőrzés…';

  @override
  String get storeYoureOnFreePro => 'Most ingyen Pro vagy!';

  @override
  String get storeFreePro => 'Ingyen Pro';

  @override
  String get storeProMonthly => 'Havi Pro';

  @override
  String get storeKeepPro => 'Maradjon a Pro – Előfizetek';

  @override
  String get storePromoBadge => 'AKCIÓ';

  @override
  String get storeEndingSoon => 'Hamarosan vége';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Még $days nap $hours óra';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Még $hours óra $minutes perc';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Még $minutes perc';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Vásárlás indítása: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Az előfizetés most nem érhető el. Próbáld újra később.';

  @override
  String get storePurchaseFailed => 'A vásárlás nem sikerült. Próbáld újra.';

  @override
  String get storePurchasePending =>
      'Függőben lévő fizetés. Amint az áruház jóváhagyja, megkapod, amit vettél.';

  @override
  String get storeBuyCoins => 'Kígyóérmék vásárlása';

  @override
  String get storeEarnFreeCoins => 'Szerezz ingyen érméket';

  @override
  String get storeEarnPlay => 'Játssz egyet';

  @override
  String get storeEarnPlayReward => '5 érme játékonként';

  @override
  String get storeEarnDaily => 'Napi belépés';

  @override
  String get storeEarnDailyReward => 'napi 10–50 érme';

  @override
  String get storeEarnAchievements => 'Trófeák';

  @override
  String get storeEarnAchievementsReward => '25–100 érme';

  @override
  String get storeEarnTournaments => 'Versenyek';

  @override
  String get storeEarnTournamentsReward => '100+ érme';

  @override
  String get storePopularBadge => 'NÉPSZERŰ';

  @override
  String storeBuyItem(Object name) {
    return '$name vétele';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Megveszed? $coins – $price';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Vétel – $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Vásárlás indítása: $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'A termék most nem érhető el. Próbáld újra később.';

  @override
  String get storeUnlockedWithPro => 'A Pro feloldotta';

  @override
  String get storeIncludedWithPro => 'A Snake Classic Pro része';

  @override
  String get storeProBannerThemesOwned =>
      'Az előfizetéseddel itt minden téma a tiéd.';

  @override
  String get storeProBannerThemesUpsell =>
      'Fizess elő a Pro csomagra, és itt minden téma a tiéd – külön vásárlás nélkül.';

  @override
  String get storeProBannerSkinsOwned =>
      'Az előfizetéseddel itt minden kinézet a tiéd.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Fizess elő a Pro csomagra, és itt minden kinézet a tiéd – külön vásárlás nélkül.';

  @override
  String get storeProBannerTrailsOwned =>
      'Az előfizetéseddel itt minden csóva a tiéd.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Fizess elő a Pro csomagra, és itt minden csóva a tiéd – külön vásárlás nélkül.';

  @override
  String get storePremiumThemes => 'Prémium témák';

  @override
  String get storeFreeThemes => 'Ingyenes témák';

  @override
  String get storeFreeThemesSubtitle =>
      'Mindig elérhetők – bármikor visszaválthatsz.';

  @override
  String get storeAllThemesBundle => 'Minden téma csomag';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Mind a 6 prémium téma · 33% megtakarítás';

  @override
  String get storeRemoveAdsTitle => 'Reklámmentesítés';

  @override
  String get storeRemoveAdsSubtitle =>
      'Egyszeri vétel · nincs több reklámcsík és felugró reklám. A jutalomreklám választható marad.';

  @override
  String get storeRemoveAdsOwned => 'REKLÁMOK KI';

  @override
  String get storePillVerifying => 'ELLENŐRZÉS';

  @override
  String get storePillOwned => 'MEGVAN';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'INGYENES';

  @override
  String get storePillActive => 'AKTÍV';

  @override
  String get storePillApply => 'BEÁLLÍT';

  @override
  String get storeThemeDescClassic => 'Az eredeti külső';

  @override
  String get storeThemeDescModern => 'Letisztult és egyszerű';

  @override
  String get storeThemeDescNeon => 'Izzó neonéjszakák';

  @override
  String get storeThemeDescRetro => 'Neonos játékterem, ’80-as évek';

  @override
  String get storeThemeDescSpace => 'Végtelen csillagmező';

  @override
  String get storeThemeDescOcean => 'Mélytengeri kékek';

  @override
  String get storeThemeDescCyberpunk => 'Elektromos cián és pink';

  @override
  String get storeThemeDescForest => 'Smaragdzöld dzsungel';

  @override
  String get storeThemeDescDesert => 'Kanyon és kaktuszzöld';

  @override
  String get storeThemeDescCrystal => 'Jeges kristálykék';

  @override
  String get storeThemeDescMiamiNights =>
      'Naplementés neon és pálmafás éjszakák';

  @override
  String get promoMiamiTitle => 'ÚJ TÉMA';

  @override
  String promoMiamiBody(String date) {
    return 'Az év legnagyobb játékmegjelenéséhez naplemente dukál. Itt a Miami Nights: neon, pálmafák és egy rózsaszín kígyó. Mindenkinek ingyenes eddig: $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Biztos? Most semmibe sem kerül, és játszhatsz vele eddig: $date. Utána fizetős lesz.';
  }

  @override
  String get promoMiamiSureYes => 'Jó, kipróbálom';

  @override
  String get promoMiamiSureNo => 'Kösz, nem';

  @override
  String get promoMiamiTry => 'Kipróbálom ingyen';

  @override
  String promoSleightherBody(String date) {
    return 'Hó, fenyők és fényfüzérek a pályán. A Sleighther mindenkinek ingyenes eddig: $date. Utána eltűnik.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Mindenkinek ingyen eddig: $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Feloldod? $name – $price';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Vásárlás ellenőrzése: $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Ez a téma most nem érhető el. Próbáld később.';

  @override
  String get storeItemNotAvailable =>
      'Ez most nem érhető el. Próbáld újra később.';

  @override
  String storeEquippedToast(Object name) {
    return 'Beállítva: $name';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Feloldod végleg $coins érméért? $name';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return 'A tiéd, be is állítva: $name';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Még $coins érme hiányzik.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'A legújabb érméid még szinkronizálódnak. Próbáld újra egy pillanat múlva.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Épp megváltozott az ár. Nézd meg az újat, és próbáld újra.';

  @override
  String get storeWeeklyPicks => 'A hét ajánlatai';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Mindenkinek ugyanaz a kínálat és ár. Új ajánlatok: $date.';
  }

  @override
  String get storeWeeklySale => 'AKCIÓ';

  @override
  String get storeCoinLadder => 'Még több érméért';

  @override
  String coinGoalAffordable(String item) {
    return 'Már futja rá: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$item: még $coins¢';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Az érmés vásárláshoz internetkapcsolat kell.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Offline vagy. A vásárláshoz internetkapcsolat kell.';

  @override
  String get storeOfflineUsdNotice =>
      'Offline vagy, ezért az árak USA-dollárban látszanak, és eltérhetnek a helyi ártól. A vásárláshoz internetkapcsolat kell.';

  @override
  String get storeUsdPricesNotice =>
      'Nem töltődtek be az áruház árai, ezért USA-dollárban látszanak, és eltérhetnek a helyi ártól.';

  @override
  String get storePurchaseNeedsConnection =>
      'Az áruház most nem érhető el. Nézd meg az internetkapcsolatot, és próbáld újra.';

  @override
  String get storeCoinCosmeticBusy =>
      'Az áruház túlterhelt. Nem vontunk le semmit, próbáld újra.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Ezt most nem lehet érméért megvenni.';

  @override
  String get dbItemSpeedBoost => 'Gyorsítás';

  @override
  String get dbItemXpBoost => '2× szezon-XP · 24 óra';

  @override
  String get dbItemThemeDay => 'Prémium téma · 1 nap';

  @override
  String get storeTrialStart => 'Próba 1 napra · 2 reklám';

  @override
  String get storeTrialOneLeft => 'Próba 1 napra · még 1 reklám';

  @override
  String get storeTrialHalfToast => 'Még egy reklám, és egy napig a tiéd.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '24 órán át a tiéd: $name!';
  }

  @override
  String get storePreview => 'Előnézet';

  @override
  String get storePreviewTitle => 'Előnézet';

  @override
  String get storePreviewInGame => 'Játékban';

  @override
  String get storePreviewHome => 'Főoldal';

  @override
  String get storePreviewNote =>
      'Csak nézelődsz. Amíg meg nem veszed vagy be nem állítod, semmi sem változik.';

  @override
  String storeTrialAgainIn(int days) {
    return '$days nap múlva újra';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Még $hours óráig a tiéd · vedd meg, ha kell';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · még $hours óra';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Az ingyen Gyorsítás bekerült a készletedbe!';

  @override
  String get storeWatchAdTitle => 'Nézz reklámot – ingyen Gyorsítás';

  @override
  String get storeWatchAdReady => '1 Gyorsítást ad a felszerelésedhez';

  @override
  String get storeWatchAdNotReady => 'Most nincs elérhető reklám';

  @override
  String get puSpeedBoostDesc =>
      'Gyorsabb kígyó és 2× pont 9 másodpercig (versenyen nincs pluszpont).';

  @override
  String get puInvincibilityDesc =>
      '8 másodpercig átmész a falon és önmagadon.';

  @override
  String get puScoreMultiplierDesc => 'Dupla pont 13 másodpercig.';

  @override
  String get puSlowMotionDesc => 'Lelassítja a játékot a pontossághoz (10 mp).';

  @override
  String get puMagnet => 'Mágnes';

  @override
  String get puMagnetDesc => 'A közeli falatokat a szádba húzza (10 mp).';

  @override
  String get puRewind => 'Visszatekerés';

  @override
  String get puRewindDesc =>
      'Ütközésig nálad marad, akkor 2 másodperccel visszavisz. Körönként egyszer.';

  @override
  String get storePowerUpsInfo =>
      'Vedd meg érméért, majd élesíts egyet a kör előtt az Előkészület képernyőn, a FELSZERELÉS résznél – 5 mp után kapcsol be.';

  @override
  String get storePowerUps => 'Erősítők';

  @override
  String get storePowerUpBundles => 'Erősítőcsomagok';

  @override
  String get storeBundlesSubtitle =>
      'Többféle erősítő egyszerre, kedvezménnyel.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Nincs elég érméd!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Veszel egyet $cost érméért? $name';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Vétel – $cost érme';
  }

  @override
  String get storePurchaseFailedRetry =>
      'A vásárlás nem sikerült. Próbáld újra.';

  @override
  String storeAddedToLoadout(Object name) {
    return 'Bekerült a felszerelésedbe: $name!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count érme';
  }

  @override
  String get storeBuyUpper => 'VÉTEL';

  @override
  String get storeNeedCoins => 'KEVÉS AZ ÉRME';

  @override
  String storeBundleUnlocked(Object name) {
    return 'Feloldva: $name!';
  }

  @override
  String get modeClassic => 'Classic';

  @override
  String get modeZen => 'Zen mód';

  @override
  String get modeSpeedChallenge => 'Gyorsasági kihívás';

  @override
  String get modeMultiFood => 'Falatözön';

  @override
  String get modeSurvival => 'Túlélés';

  @override
  String get modeTimeAttack => 'Időfutam';

  @override
  String get modePowerUpMadness => 'Erősítő-őrület';

  @override
  String get modePerfectGame => 'Tökéletes játék';

  @override
  String get modeClassicDesc => 'A klasszikus kígyós játék, falakkal';

  @override
  String get modeZenDesc => 'Nincs fal – a kígyó a túloldalon bukkan elő';

  @override
  String get modeSpeedChallengeDesc =>
      'Gyorsan nő a tempó, hogy igazi kihívás legyen';

  @override
  String get modeMultiFoodDesc => 'Egyszerre több falat jelenik meg';

  @override
  String get modeSurvivalDesc => 'Bírd minél tovább korlátozott számú élettel';

  @override
  String get modeTimeAttackDesc =>
      'Szerezz minél több pontot a megadott idő alatt';

  @override
  String get modePowerUpMadnessDesc =>
      'Sokkal több az erősítő – élvezd a káoszt';

  @override
  String get modePerfectGameDesc =>
      'Soha ne keresztezd a saját utadat. Egy lépés egy már bejárt kockára, és vége a körnek.';

  @override
  String get diffEasy => 'Könnyű';

  @override
  String get diffNormal => 'Normál';

  @override
  String get diffHard => 'Nehéz';

  @override
  String get diffEasyDesc =>
      'Kezdésnek lassabb kígyó. A pontok nem kerülnek fel a ranglistákra.';

  @override
  String get diffNormalDesc => 'A Snake Classic eredeti tempója.';

  @override
  String get diffHardDesc => 'Gyorsan indul, és csak gyorsul.';

  @override
  String get themeClassic => 'Classic';

  @override
  String get themeModern => 'Modern';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retró';

  @override
  String get themeSpace => 'Világűr';

  @override
  String get themeOcean => 'Óceán';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Erdő';

  @override
  String get themeDesert => 'Sivatag';

  @override
  String get themeCrystal => 'Kristály';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Limitált téli téma: hóesés és fényfüzérek';

  @override
  String get sleightherNotifTitle => 'Itt a Sleighther ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Ingyenes téli téma, csak eddig: $date. Koppints, és próbáld ki.';
  }

  @override
  String get dpadLeft => 'Balra';

  @override
  String get dpadCenter => 'Középen';

  @override
  String get dpadRight => 'Jobbra';

  @override
  String get mpModeClassicBattle => 'Classic csata';

  @override
  String get mpModeSpeedRun => 'Gyorsasági futam';

  @override
  String get mpModeSurvivalMode => 'Túlélés mód';

  @override
  String get mpModePowerUpMadnessName => 'Erősítő-őrület';

  @override
  String get commonClose => 'Bezárás';

  @override
  String get commonRetry => 'Újra';

  @override
  String get pfSigningOut => 'Kijelentkezés...';

  @override
  String get pfStatistics => 'Statisztika';

  @override
  String get pfReplays => 'Ismétlések';

  @override
  String get pfLoadingStats => 'Statisztika betöltése...';

  @override
  String get pfPowerUps => 'Erősítők';

  @override
  String get pfUpgradeTitle => 'Váltás Google-fiókra';

  @override
  String get pfUpgradeSubtitle =>
      'Mentsd a haladásod, és vidd át bármelyik készülékre';

  @override
  String get pfBenefitSync => 'Haladás szinkronizálása';

  @override
  String get pfBenefitSyncSub => 'minden készüléken';

  @override
  String get pfBenefitLeaderboards => 'Globális ranglisták';

  @override
  String get pfBenefitLeaderboardsSub => 'versenyezz a világgal';

  @override
  String get pfBenefitSocial => 'Barátok és közösség';

  @override
  String get pfBenefitSocialSub => 'kapcsolódj másokhoz';

  @override
  String get pfSignInGoogle => 'Belépés Google-fiókkal';

  @override
  String get pfSignInApple => 'Belépés Apple-fiókkal';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentett ismétlés',
      one: '$count mentett ismétlés',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Fiókkezelés';

  @override
  String get pfSignOut => 'Kijelentkezés';

  @override
  String get pfDeleteAccount => 'Fiók törlése';

  @override
  String get pfDangerZone => 'VESZÉLYZÓNA';

  @override
  String get pfDangerZoneNote =>
      'Véglegesen törli a fiókodat és a haladásodat. Nem vonható vissza.';

  @override
  String get pfAppleUpgradeSuccess => 'Sikerült átváltani Apple-fiókra! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Ehhez az Apple ID-hoz már tartozik fiók. Jelentkezz ki, majd lépj be az Apple-fiókoddal.';

  @override
  String get pfUpgradeFailed => 'Nem sikerült a fiókváltás. Próbáld újra.';

  @override
  String get pfUpgradeError => 'Hiba történt a fiókváltás közben.';

  @override
  String get pfGoogleUpgradeSuccess => 'Sikerült átváltani Google-fiókra! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Törlöd a fiókodat?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Ez véglegesen törli a fiókodat és mindent, ami hozzá tartozik:\n\n• Rekordok és statisztikák\n• Érmék és megvásárolt tételek\n• Témák, kinézetek, csóvák és erősítők\n• Szezonbérlet és kihívások állása\n• Ranglistás eredmények és barátok\n\nNem vonható vissza. Az aktív előfizetést külön kell lemondanod itt: $storeName, beállítások.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'a készülék alkalmazásáruháza';

  @override
  String get pfAccountDeleted => 'A fiókodat véglegesen töröltük.';

  @override
  String get pfDeleteFailed =>
      'Nem sikerült törölni a fiókodat. Nézd meg a kapcsolatot, és próbáld újra.';

  @override
  String get pfDeleteForever => 'Végleges törlés';

  @override
  String get pfSignOutBody =>
      'Biztosan kijelentkezel?\n\nA haladásod megmarad, ha Google-fiókkal vagy bejelentkezve.';

  @override
  String get pfSignedOut => 'Sikeresen kijelentkeztél 👋';

  @override
  String get stLoading => 'Statisztika betöltése...';

  @override
  String get stPerformanceOverview => 'Teljesítmény';

  @override
  String get stTotalGames => 'Összes játék';

  @override
  String get stWinStreak => 'Győzelmi sorozat';

  @override
  String get stGameActivity => 'Játékaktivitás';

  @override
  String get stLongestGame => 'Leghosszabb játék';

  @override
  String get stHighestLevel => 'Legmagasabb szint';

  @override
  String get stPerfectGames => 'Tökéletes játékok';

  @override
  String get stFoodPowerUps => 'Falatok és erősítők';

  @override
  String get stPowerUpsUsed => 'Használt erősítők';

  @override
  String get stFavoriteFood => 'Kedvenc falat';

  @override
  String get stFavoritePowerUp => 'Kedvenc erősítő';

  @override
  String get stPerformanceTrends => 'Teljesítménytrendek';

  @override
  String get stOverallTrend => 'Általános trend';

  @override
  String get stRecentAverage => 'Friss átlag';

  @override
  String get stBestRecent => 'Legjobb mostanában';

  @override
  String get stConsistency => 'Állandóság';

  @override
  String get stPlayPatterns => 'Játékszokások (elmúlt 7 nap)';

  @override
  String get stWeeklyTime => 'Heti játékidő';

  @override
  String get stMostActiveDay => 'Legaktívabb nap';

  @override
  String get stDailyActivity => 'Napi aktivitás';

  @override
  String get stAchievementProgress => 'Trófeák állása';

  @override
  String get stResetStatistics => 'STATISZTIKA NULLÁZÁSA';

  @override
  String get stResetTitle => 'Nullázod a statisztikát?';

  @override
  String get stResetBody =>
      'Ez véglegesen törli az összes játékstatisztikádat. Nem vonható vissza.';

  @override
  String get stReset => 'Nullázás';

  @override
  String get stNA => '–';

  @override
  String get stExcellent => 'Kiváló';

  @override
  String get stGood => 'Jó';

  @override
  String get stFair => 'Közepes';

  @override
  String get stPoor => 'Gyenge';

  @override
  String get stNone => 'Nincs';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count játék',
      one: '$count játék',
    );
    return 'Haladás (utolsó $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent kész';
  }

  @override
  String get stInsights => 'Teljesítményelemzés';

  @override
  String get stInsightPlayMore =>
      'Játssz még többet, hogy elemzést kapj a játékodról!';

  @override
  String get stInsightImproving => 'Szép munka! Egyre jobban teljesítesz.';

  @override
  String get stInsightAboveAverage =>
      'A legutóbbi játékaid jóval az átlagod felett vannak.';

  @override
  String get stInsightDeclined =>
      'Mostanában gyengébben megy. Érdemes gyakorolni egy kicsit.';

  @override
  String get stInsightPractice =>
      'Próbáld kerülni az ütközéseket, és tervezd meg előre a lépéseidet.';

  @override
  String get stInsightStable =>
      'Egyenletesen teljesítesz. Jöhet a következő lépcső!';

  @override
  String get stInsightPotential =>
      'Benned van a rekord – dolgozz az állandóságon.';

  @override
  String get stInsightSolid =>
      'Stabilan hozod a formád a legutóbbi játékokban.';

  @override
  String get frTitle => 'Barátok';

  @override
  String get frBlockedUsers => 'Letiltott felhasználók';

  @override
  String get frSearchHint => 'Keresés név vagy e-mail alapján...';

  @override
  String get frSearching => 'Keresés...';

  @override
  String get frSearchTitle => 'Barátok keresése';

  @override
  String get frSearchSubtitle => 'Írj be egy nevet vagy e-mail-címet';

  @override
  String get frNoUsersFound => 'Nincs találat';

  @override
  String get frNoUsersFoundSub => 'Próbálj másik nevet vagy e-mail-címet';

  @override
  String get frRequests => 'Kérések';

  @override
  String get frSearch => 'Keresés';

  @override
  String get frNoCacheYet => 'Nincs mentett adat';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Frissítve: $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · nem frissült, koppints az újrához';
  }

  @override
  String get frJustNow => 'épp most';

  @override
  String frSecondsAgo(Object count) {
    return '$count mp-e';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count perce';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count órája';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count napja';
  }

  @override
  String get frLoadingFriends => 'Barátok betöltése...';

  @override
  String get frNoFriendsYet => 'Még nincs barátod';

  @override
  String get frNoFriendsSub => 'Keress játékosokat, és vedd fel őket!';

  @override
  String get frNoRequests => 'Nincs barátkérés';

  @override
  String get frNoRequestsSub => 'Itt jelennek meg a barátkérések';

  @override
  String get frChallengeMenu => 'Kihívás meccsre';

  @override
  String get frViewProfile => 'Profil';

  @override
  String get frRemoveFriend => 'Barát törlése';

  @override
  String get frBlockUser => 'Felhasználó letiltása';

  @override
  String frReceivedHeader(Object count) {
    return 'Kapott ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Elküldött ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count játék',
      one: '$count játék',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Küldve: $date';
  }

  @override
  String get frPending => 'Függőben';

  @override
  String get frCancelRequest => 'Kérés visszavonása';

  @override
  String get frReject => 'Elutasít';

  @override
  String get frAccept => 'Elfogad';

  @override
  String get frAlreadyFriends => '✓ Barát';

  @override
  String get frAddFriend => 'Felveszem';

  @override
  String get frSendRequestFailed =>
      'Nem ment el a barátkérés – nézd meg a kapcsolatot, és próbáld újra';

  @override
  String get frAcceptFailed =>
      'Nem sikerült elfogadni a kérést – nézd meg a kapcsolatot, és próbáld újra';

  @override
  String get frRejectFailed =>
      'Nem sikerült elutasítani a kérést – nézd meg a kapcsolatot, és próbáld újra';

  @override
  String get frCancelFailed =>
      'Nem sikerült visszavonni a kérést – nézd meg a kapcsolatot, és próbáld újra';

  @override
  String get frBlockFailed =>
      'Nem sikerült a letiltás – nézd meg a kapcsolatot, és próbáld újra';

  @override
  String get frSignInSocial =>
      'Lépj be, hogy barátokat vehess fel, és elérd a közösségi funkciókat';

  @override
  String get frRequestSent => 'Barátkérés elküldve!';

  @override
  String get frRequestAccepted => 'Barátkérés elfogadva!';

  @override
  String get frRequestRejected => 'Barátkérés elutasítva';

  @override
  String get frRequestCancelled => 'Barátkérés visszavonva';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Kihívás elküldve: $name!';
  }

  @override
  String get frChallengeFailed =>
      'Nem sikerült elküldeni a kihívást – próbáld újra';

  @override
  String frBlocked(Object name) {
    return 'Letiltva: $name';
  }

  @override
  String frUnblocked(Object name) {
    return 'Feloldva: $name';
  }

  @override
  String get frUnblockFailed => 'Nem sikerült feloldani – próbáld újra';

  @override
  String frRemoved(Object name) {
    return 'Törölve a barátok közül: $name';
  }

  @override
  String frBlockTitle(Object name) {
    return '$name: letiltod?';
  }

  @override
  String get frBlockBody =>
      'Törlődik a barátaid közül, és nem küldhet neked barátkérést vagy kihívást. Erről nem kap értesítést.';

  @override
  String get frBlock => 'Letiltás';

  @override
  String get frNoBlocked => 'Senkit sem tiltottál le.';

  @override
  String get frUnblock => 'Feloldás';

  @override
  String frHighScoreLine(Object score) {
    return 'Rekord: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Összes játék: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Szint: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Állapot: „$status”';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Törlöd a barátaid közül? $name';
  }

  @override
  String get frRemove => 'Törlés';

  @override
  String get frLeaderboardSubtitle => 'Versenyezz a barátaiddal';

  @override
  String get frLoadingLeaderboard => 'Ranglista betöltése...';

  @override
  String frRankBadge(Object rank) {
    return '$rank.';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Vegyél fel barátokat, és lesz saját ranglistátok!';

  @override
  String get frAddFriends => 'Barátok felvétele';

  @override
  String get tnTitle => 'Versenyek';

  @override
  String get tnActive => 'Aktív';

  @override
  String get tnHistory => 'Korábbiak';

  @override
  String get tnMyStats => 'Statisztikám';

  @override
  String get tnLoading => 'Versenyek betöltése...';

  @override
  String get tnNoActive => 'Nincs aktív verseny';

  @override
  String get tnNoActiveSub => 'Nézz vissza később az új versenyekért!';

  @override
  String get tnNoHistory => 'Nincs korábbi verseny';

  @override
  String get tnNoHistorySub => 'Indulj versenyeken, és itt látod majd őket!';

  @override
  String get tnNoStats => 'Nincs versenystatisztika';

  @override
  String get tnNoStatsSub => 'Nevezz versenyekre, és kövesd a fejlődésed!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max játékos';
  }

  @override
  String get tnJoined => 'Neveztél';

  @override
  String tnBestScoreChip(Object score) {
    return 'Rekord: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return '$rank. hely – $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count átvehető jutalom',
      one: '$count átvehető jutalom',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Részletek →';

  @override
  String get tnOverviewCard => 'Versenyek áttekintése';

  @override
  String get tnWins => 'Győzelem';

  @override
  String get tnTopThree => 'Dobogós helyek';

  @override
  String get tnBestScore => 'Legjobb pont';

  @override
  String get tnDetailedStats => 'Részletes statisztika';

  @override
  String get tnTotalAttempts => 'Összes próbálkozás';

  @override
  String get tnWinRate => 'Győzelmi arány';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Átlagos eredmény';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Nincs ilyen verseny';

  @override
  String get tnLoadFailed => 'Nem töltődött be a verseny';

  @override
  String get tnLoadingTournament => 'Verseny betöltése...';

  @override
  String get tnGoBack => 'Vissza';

  @override
  String get tnParticipating => 'Részt veszel!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Legjobb: $score • Próbálkozás: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return '$rank. hely';
  }

  @override
  String get tnOverview => 'Áttekintés';

  @override
  String get tnLeaderboard => 'Ranglista';

  @override
  String get tnRules => 'Szabály';

  @override
  String get tnLeaderboardFailed => 'Nem töltődött be a ranglista';

  @override
  String get tnCheckConnection => 'Nézd meg a kapcsolatot, és próbáld újra.';

  @override
  String get tnNoParticipants => 'Még nincs résztvevő';

  @override
  String get tnBeFirst => 'Nevezz elsőként!';

  @override
  String get tnDescription => 'Leírás';

  @override
  String get tnRewards => 'Jutalmak';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count próba',
      one: '$count próba',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Versenyszabályok';

  @override
  String get tnScoringSystem => 'Pontozás';

  @override
  String get tnScoringBody =>
      'A verseny ideje alatt elért legmagasabb pontszámod számít a végső rangsorban. Többször is játszhatsz, hogy javíts rajta.';

  @override
  String get tnJoining => 'NEVEZÉS…';

  @override
  String get tnJoin => 'NEVEZEK A VERSENYRE';

  @override
  String get tnPlayNow => 'JÁTSSZ MOST';

  @override
  String get tnProUnlimited => 'Pro · Korlátlan nevezés';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Maradt nevezés: $count';
  }

  @override
  String get tnNoEntries => 'Nincs nevezésed – a NEVEZEK gombbal vehetsz';

  @override
  String tnStarts(Object time) {
    return 'Kezdés: $time';
  }

  @override
  String get tnRule1 => 'Csak a verseny ideje alatt elért pontszám számít';

  @override
  String get tnRule2 =>
      'Többször is játszhatsz – csak a legjobb pontszámod számít';

  @override
  String get tnRule3 => 'A részvételhez be kell jelentkezni';

  @override
  String get tnRule4 => 'A végső sorrend a verseny végén alakul ki';

  @override
  String get tnRuleSpeed => '10 pontonként gyorsan nő a tempó';

  @override
  String get tnRuleSurvival =>
      'A pontszám a túlélt időtől függ, nem a falatoktól';

  @override
  String get tnRuleNoWalls =>
      'A kígyó nem ütközik falnak, hanem a túloldalon bukkan elő';

  @override
  String get tnRulePowerUps => '5 másodpercenként jön egy erősítő';

  @override
  String get tnRulePerfect => 'Bármilyen ütközés azonnal véget vet a játéknak';

  @override
  String get tnRuleClassic => 'A szokásos kígyós szabályok érvényesek';

  @override
  String get tnJoinSuccess => 'Sikeresen neveztél a versenyre!';

  @override
  String get tnJoinFailed => 'Nem sikerült a nevezés';

  @override
  String get tnJoinError => 'Hiba történt a nevezéskor';

  @override
  String get tnTierBronze => 'Bronz';

  @override
  String get tnTierSilver => 'Ezüst';

  @override
  String get tnTierGold => 'Arany';

  @override
  String get tnEntryRequired => 'Nevezés kell';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Ehhez a versenyhez ilyen nevezés kell: $tier.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Nevezéseid ($tier): $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'A Pro előfizetők korlátlanul indulhatnak a versenyeken.';

  @override
  String get tnFreeBronzeAdded => '🎉 Kaptál egy ingyen Bronz nevezést!';

  @override
  String get tnFreeEntryAd => 'Ingyen nevezés (reklám)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return '$tier nevezés vétele – $price';
  }

  @override
  String get acLocked => 'Zárolt';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% kész';
  }

  @override
  String get acEmpty => 'Itt nincs trófea';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Friss';

  @override
  String get rpBest => 'Legjobb';

  @override
  String get rpCrashes => 'Ütközések';

  @override
  String get rpLoading => 'Ismétlések betöltése...';

  @override
  String get rpNoRecent => 'Nincs friss ismétlés';

  @override
  String get rpNoBest => 'Nincs rekordos ismétlés';

  @override
  String get rpNoCrashes => 'Nincs ütközéses ismétlés';

  @override
  String get rpEmptySub => 'Játssz párat, és itt lesznek az ismétlések!';

  @override
  String get rpScore => 'Pontszám';

  @override
  String get rpDuration => 'Időtartam';

  @override
  String get rpFood => 'Falat';

  @override
  String get rpFrames => 'Képkocka';

  @override
  String get rpMaxLength => 'Legnagyobb hossz';

  @override
  String get rpWatch => 'Megnézem';

  @override
  String get rpYesterday => 'Tegnap';

  @override
  String get rpDeleteTitle => 'Ismétlés törlése';

  @override
  String rpDeleteBody(Object date) {
    return 'Törlöd ezt az ismétlést? $date';
  }

  @override
  String get rpDelete => 'Törlés';

  @override
  String get rpDeleted => 'Ismétlés törölve';

  @override
  String get rpDeleteFailed => 'Nem sikerült törölni az ismétlést';

  @override
  String get lbWeeklySub =>
      'A hét legjobb egyjátékos pontszáma szerint (vasárnap nullázódik)';

  @override
  String get lbLoadingGlobal => 'Globális ranglista betöltése...';

  @override
  String get lbLoadingWeekly => 'Heti ranglista betöltése...';

  @override
  String get lbNoScores => 'Még nincs eredmény';

  @override
  String get lbNoWeekly => 'Még nincs heti eredmény';

  @override
  String get lbPlayThisWeek => 'Játssz ezen a héten, és felkerülsz ide!';

  @override
  String get lbAnonymous => 'Névtelen';

  @override
  String get lbPts => 'pont';

  @override
  String bpClaimedToast(Object name) {
    return 'Átvéve: $name!';
  }

  @override
  String get bpLoading => 'Szezonbérlet betöltése...';

  @override
  String get bpXpEarned => '+50 szezon-XP a tiéd!';

  @override
  String bpHoursLeft(Object hours) {
    return 'még $hours óra';
  }

  @override
  String get bpSeasonCompleteUpper => 'SZEZON TELJESÍTVE';

  @override
  String get bpSeasonCosmicSerpent => 'A kozmikus kígyó szezonja';

  @override
  String get bpUnlockedEverything =>
      'Ebben a szezonban minden fokot feloldottál.';

  @override
  String bpTierN(Object tier) {
    return '$tier. fok';
  }

  @override
  String get bpUnlockWithPro => 'PRO KELL HOZZÁ';

  @override
  String get bpAvailableNow => 'MOST ELÉRHETŐ';

  @override
  String bpTierAbbrev(Object tier) {
    return '$tier.';
  }

  @override
  String get bpClaim => 'ÁTVESZEM';

  @override
  String get bpPremiumWaiting => 'Prémium jutalmak várnak';

  @override
  String get bpSubscribeToClaim => 'Pro előfizetéssel átveheted őket.';

  @override
  String get bpHideTiers => 'Fokok elrejtése';

  @override
  String bpViewAllTiers(Object count) {
    return 'Összes fok ($count)';
  }

  @override
  String bpTierUpperN(Object tier) {
    return '$tier. FOK';
  }

  @override
  String get bpUnlocked => 'Feloldva';

  @override
  String bpReachTier(Object tier) {
    return 'Feloldás: $tier. fok';
  }

  @override
  String get bpBetweenSeasons => 'Szezonszünet';

  @override
  String get bpNoSeasonBody =>
      'Most nem fut szezonbérlet – a következő szezon magától elindul. Nézz vissza hamarosan.';

  @override
  String get bpCheckNewSeason => 'Van már új szezon?';

  @override
  String get pbActiveSub => 'Minden prémium funkciót elérsz';

  @override
  String get pbYourPlan => 'A csomagod';

  @override
  String get pbPlanMonthly => 'Havi';

  @override
  String get pbPlanYearly => 'Éves';

  @override
  String pbRenewsOn(Object date) {
    return 'Megújul: $date';
  }

  @override
  String get pbSwitchToYearly => 'Váltás évesre';

  @override
  String get pbSwitchToMonthly => 'Váltás havira';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Ma kezdődik. A hónap hátralévő részét jóváírjuk, és egy év olcsóbb, mint 12 hónap.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'A kifizetett év végén kezdődik. Ma nem terhelünk semmit.';

  @override
  String get pbManageSubscription => 'Előfizetés kezelése';

  @override
  String get pbManageBlurb => 'Lemondás vagy fizetési mód az áruházban';

  @override
  String get pbSwitchedToYearly => 'Átváltva évesre';

  @override
  String get pbSwitchedToMonthly => 'A havi csomag az időszak végén indul';

  @override
  String get pbAllUnlocked => 'Minden a tiéd, ami lent van';

  @override
  String get pbFeatLucky => 'Szerencsés falánk – több különleges falat';

  @override
  String get pbFeatLuckyDesc =>
      '+50% esély a ritka, 50 pontos különleges falatra minden játékban';

  @override
  String get pbFeatPowerUps => 'Több erősítő a pályán';

  @override
  String get pbFeatPowerUpsDesc =>
      '30%-kal gyakrabban jön erősítő játék közben';

  @override
  String get pbFeatTournament => 'Versenyek';

  @override
  String get pbFeatTournamentDesc =>
      'Amíg Pro vagy, minden versenyre ingyen nevezhetsz, és minden számlázási időszakban kapsz egy Bronz, egy Ezüst és egy Arany nevezést – ezek nálad maradnak';

  @override
  String get pbNotAvailable => 'A prémium előfizetés nem érhető el';

  @override
  String get eaTitleSignIn => 'E-mailes belépés';

  @override
  String get eaExplainer =>
      'Adj e-mail-címet és jelszót a fiókodhoz, hogy vásárolhass, újratelepítéskor visszaállíthass, és bármelyik készülékről beléphess.';

  @override
  String get eaLinkExisting => 'Meglévő csatolása';

  @override
  String get eaSignIn => 'Belépés';

  @override
  String get eaCreateAccount => 'Új fiók';

  @override
  String get eaForgotPassword => 'Elfelejtett jelszó?';

  @override
  String get eaLinkToExisting => 'Csatolás meglévő fiókhoz';

  @override
  String get eaMinChars => 'Legalább 8 karakter';

  @override
  String eaMinCharsN(Object count) {
    return 'Legalább $count karakter';
  }

  @override
  String get eaCreateAndLink => 'Fiók létrehozása és csatolása';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'Add meg az e-mail-címed';

  @override
  String get eaEmailInvalid => 'Érvényes e-mail-címet írj be';

  @override
  String get eaPassword => 'Jelszó';

  @override
  String get eaPasswordRequired => 'Add meg a jelszavad';

  @override
  String get eaForgotFirst =>
      'Előbb írd be fent az e-mail-címed, majd koppints az Elfelejtett jelszóra.';

  @override
  String eaResetSent(Object email) {
    return 'Jelszó-visszaállító e-mail elküldve: $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Ez az e-mail-cím nem érvényes.';

  @override
  String get eaErrDisabled => 'Ezt a fiókot letiltottuk.';

  @override
  String get eaErrNoAccount => 'Ezzel az e-mail-címmel nincs fiók.';

  @override
  String get eaErrWrongCreds => 'Hibás e-mail-cím vagy jelszó.';

  @override
  String get eaErrEmailInUse =>
      'Ezzel az e-mail-címmel már van fiók. Próbálj inkább belépni.';

  @override
  String get eaErrWeakPassword =>
      'Túl gyenge a jelszó. Legalább 8 karakter kell.';

  @override
  String get eaErrNotEnabled =>
      'Az e-mailes belépés nincs engedélyezve. Írj az ügyfélszolgálatnak.';

  @override
  String get eaErrTooMany =>
      'Túl sok próbálkozás. Várj néhány percet, és próbáld újra.';

  @override
  String get eaErrNetwork => 'Hálózati hiba. Nézd meg a kapcsolatot.';

  @override
  String get eaErrAlreadyLinked =>
      'Ehhez a fiókhoz már tartozik e-mail és jelszó.';

  @override
  String get eaErrRecentLogin =>
      'A biztonság érdekében csatolás előtt lépj be újra.';

  @override
  String get eaErrGeneric => 'Valami nem sikerült. Próbáld újra.';

  @override
  String get faChooseHow => 'Hogyan szeretnél játszani?';

  @override
  String get faSigningIn => 'Beléptetünk...';

  @override
  String get faSignInEmail => 'Belépés e-maillel';

  @override
  String get faContinueGuest => 'Folytatás vendégként';

  @override
  String get faReviewNote =>
      'Folytatás előtt nézd át az Adatvédelmi szabályzatot és a Felhasználási feltételeket';

  @override
  String get faAgreeCheckbox =>
      'Elolvastam és elfogadom az Adatvédelmi szabályzatot és a Felhasználási feltételeket';

  @override
  String get faContinueToSignIn => 'Tovább a belépéshez';

  @override
  String get faAppleFailed =>
      'Nem sikerült belépni az Apple-fiókkal. Próbáld újra.';

  @override
  String get faGoogleFailed =>
      'Nem sikerült belépni a Google-fiókkal. Próbáld újra.';

  @override
  String get faUnexpected => 'Váratlan hiba történt. Próbáld újra.';

  @override
  String get faGuestFailed =>
      'Nem sikerült vendégként folytatni. Próbáld újra.';

  @override
  String get ldInitializing => 'A Snake Classic indítása...';

  @override
  String get ldStepCore => 'Alaprendszerek indítása...';

  @override
  String get ldStepProfile => 'Játékosprofil létrehozása...';

  @override
  String get ldStepPrefs => 'Beállítások betöltése...';

  @override
  String get ldStepCloud => 'Szinkronizálás a felhővel...';

  @override
  String get ldStepGameData => 'Játékadatok betöltése...';

  @override
  String get ldStepAudio => 'Hangrendszer beállítása...';

  @override
  String get ldStepAds => 'Jutalmak bemelegítése...';

  @override
  String get ldStepSetup => 'Beállítások ellenőrzése...';

  @override
  String get ldWelcome => 'Üdv!';

  @override
  String get ldReady => 'Kezdhetjük!';

  @override
  String ldInitFailed(Object error) {
    return 'Nem sikerült elindulni: $error';
  }

  @override
  String get ldRetrying => 'Újrapróbáljuk az indítást...';

  @override
  String get ldInitFailedUpper => 'NEM SIKERÜLT ELINDULNI';

  @override
  String get ldRetryUpper => 'ÚJRA';

  @override
  String get pgPreparing => 'ARÉNA ELŐKÉSZÍTÉSE';

  @override
  String get pgTournamentMode => 'VERSENYMÓD';

  @override
  String get pgDPadControls => 'D-pad';

  @override
  String get pgSwipeControls => 'Irányítás húzással';

  @override
  String get pgLevel => 'SZINT';

  @override
  String get pgBest => 'REKORD';

  @override
  String get pgGames => 'JÁTÉK';

  @override
  String get pgTapToStart => 'KOPPINTS BÁRHOVÁ A KEZDÉSHEZ';

  @override
  String get wtWelcomeTitle => 'Üdv a játékban!';

  @override
  String get wtWelcomeMsg =>
      'Tanuljuk meg a Snake Classicot! Ez a rövid bemutató megmutatja az alapokat.';

  @override
  String get wtHudTitle => 'Játékinfó';

  @override
  String get wtHudMsg =>
      'A felső sávban a pontszámod, a szinted és a rekordod látszik. Kövesd játék közben!';

  @override
  String get wtControlsTitle => 'Irányítás';

  @override
  String get wtControlsMsg =>
      'Irányt válthatsz a pályán húzva, a képernyőn lévő D-paddal, fordulógombokkal vagy joystickkal, illetve a nyílbillentyűkkel. A neked tetszőt a Beállítások → Irányítás alatt vagy a szünet menüben választhatod ki.';

  @override
  String get wtPracticeRightTitle => 'Próbáld ki – fordulj JOBBRA';

  @override
  String get wtPracticeRightMsg =>
      'Fordulj jobbra a folytatáshoz. Húzás, D-pad vagy nyílbillentyű, mind jó.';

  @override
  String get wtPracticeUpTitle => 'Szép – most fordulj FELFELÉ';

  @override
  String get wtPracticeUpMsg => 'Fordulj felfelé a folytatáshoz.';

  @override
  String get wtFoodTitle => 'Egyél és nőj';

  @override
  String get wtFoodMsg =>
      'Vezesd a kígyódat a pályán megjelenő falatokhoz. Minden falattól hosszabb lesz!';

  @override
  String get wtComboTitle => 'Építs kombót';

  @override
  String get wtComboMsg =>
      'Egyél ütközés nélkül, és épül a kombó. 5 falatnál 1,5×, 10-nél 2×, 20-nál 3× pont jár. A pontszámod melletti tüzes jelzés egyre jobban izzik és lüktet, ahogy haladsz.';

  @override
  String get wtPowerUpsTitle => 'Erősítők';

  @override
  String get wtPowerUpsMsg =>
      'Időnként csillogó ikonok bukkannak fel – edd meg őket, és bekapcsolnak. Az ikon körüli gyűrű a hatás végéig fogy, szünetben pedig megáll az idő.';

  @override
  String get wtWallsTitle => 'Kerüld a falakat!';

  @override
  String get wtWallsMsg =>
      'Ne menj neki a pálya szélének – ha falnak ütközöl, vége a játéknak!';

  @override
  String get wtSelfTitle => 'Ne ütközz magadba!';

  @override
  String get wtSelfMsg =>
      'Ahogy nő a kígyód, vigyázz, nehogy a saját testébe ütközz!';

  @override
  String get wtPauseTitle => 'Szünet bármikor';

  @override
  String get wtPauseMsg =>
      'Koppints a szünet ikonra, és megáll a kör. Onnan folytathatod, újrakezdheted, megnyithatod a Játékútmutatót, újranézheted ezt a bemutatót, irányítást válthatsz, vagy bekapcsolhatod a Kockánkénti mozgást.';

  @override
  String get wtReadyTitle => 'Készen állsz!';

  @override
  String get wtReadyMsg =>
      'Sok sikert! A szünet menü Játékútmutatójában bármikor olvashatsz a kombókról, erősítőkről, módokról és az ütközések okáról. A Profilodban látod, ahogy a célok elérésével sorra feloldod a trófeákat.';

  @override
  String get wtStartPlaying => 'Játsszunk!';

  @override
  String get wtSkipTutorial => 'Bemutató kihagyása';

  @override
  String get wtSwipeRightUpper => 'FORDULJ JOBBRA';

  @override
  String get wtSwipeLeftUpper => 'FORDULJ BALRA';

  @override
  String get wtSwipeUpUpper => 'FORDULJ FELFELÉ';

  @override
  String get wtSwipeDownUpper => 'FORDULJ LEFELÉ';

  @override
  String get wtSwipeAnywhereScreen => 'Húzás, D-pad vagy nyílbillentyűk';

  @override
  String get wtSwipeAnywhere => 'Te jössz!';

  @override
  String get wtGotIt => 'Értem!';

  @override
  String get wtNext => 'Tovább';

  @override
  String get wtSkip => 'Kihagyom';

  @override
  String get wtWaiting => 'Várunk...';

  @override
  String get hwDailyTitle => 'Napi kihívások';

  @override
  String get hwDailyMsg =>
      'Teljesítsd a napi kihívásokat bónusz érmékért és jutalmakért. Minden nap újak jönnek!';

  @override
  String get hudTournamentBadge => 'VERSENY';

  @override
  String get poStore => 'Bolt';

  @override
  String get poSnapOn => 'KOCKA: BE';

  @override
  String get poSnapOff => 'KOCKA: KI';

  @override
  String get updateReadyTitle => 'Kész a frissítés';

  @override
  String get updateReadyRestart => 'Újraindítás';

  @override
  String get poUpdateReady => 'ÚJRAINDÍTÁS A FRISSÍTÉSHEZ';

  @override
  String get poHowToPlay => 'ÍGY JÁTSSZ';

  @override
  String get poGameGuide => 'JÁTÉKÚTMUTATÓ';

  @override
  String get dcTitle => 'Napi kihívások';

  @override
  String get dcNoChallenges => 'Nincs elérhető kihívás';

  @override
  String get dcAllComplete => 'Mind kész!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bónusz';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'A klasszikus kígyós játék, újragondolva.';

  @override
  String get crChipModes => 'Módok';

  @override
  String get crChipAchievements => 'Trófeák';

  @override
  String get crChipDaily => 'Napi';

  @override
  String get crChipLeaderboards => 'Ranglisták';

  @override
  String get crChipCosmetics => 'Kinézetek';

  @override
  String get crCraftedBy => 'Készítette';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Minden jog fenntartva';
  }

  @override
  String get gbSpeedNormal => 'Normál';

  @override
  String get gbSpeedFast => 'Gyors';

  @override
  String get gbSpeedFaster => 'Gyorsabb';

  @override
  String get gbSpeedBlazing => 'Száguldó';

  @override
  String get gbSpeedInsane => 'Őrületes';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Hossz';

  @override
  String get gbSpeed => 'Sebesség';

  @override
  String get rarityCommon => 'Gyakori';

  @override
  String get rarityRare => 'Ritka';

  @override
  String get rarityEpic => 'Epikus';

  @override
  String get rarityLegendary => 'Legendás';

  @override
  String get rarityDiamond => 'Gyémánt';

  @override
  String get achTitleFirstBite => 'Első harapás';

  @override
  String get achDescFirstBite => 'Szerezd meg az első pontod';

  @override
  String get achTitleGettingStarted => 'Bemelegítés';

  @override
  String get achDescGettingStarted => 'Szerezz 100 pontot';

  @override
  String get achTitleHighScorer => 'Pontgyáros';

  @override
  String get achDescHighScorer => 'Szerezz 500 pontot egy játékban';

  @override
  String get achTitleMasterScorer => 'Pontmester';

  @override
  String get achDescMasterScorer => 'Szerezz 1000 pontot egy játékban';

  @override
  String get achTitleLegendaryScorer => 'Pontlegenda';

  @override
  String get achDescLegendaryScorer => 'Szerezz 2000 pontot egy játékban';

  @override
  String get achTitleFirstGame => 'Első játék';

  @override
  String get achDescFirstGame => 'Játszd le az első játékod';

  @override
  String get achTitleRegularPlayer => 'Törzsjátékos';

  @override
  String get achDescRegularPlayer => 'Játssz 10 játékot';

  @override
  String get achTitleDedicatedPlayer => 'Elkötelezett';

  @override
  String get achDescDedicatedPlayer => 'Játssz 50 játékot';

  @override
  String get achTitleSnakeEnthusiast => 'Kígyórajongó';

  @override
  String get achDescSnakeEnthusiast => 'Játssz 100 játékot';

  @override
  String get achTitleSnakeAddict => 'Kígyófüggő';

  @override
  String get achDescSnakeAddict => 'Játssz 500 játékot';

  @override
  String get achTitleSurvivor => 'Túlélő';

  @override
  String get achDescSurvivor => 'Éld túl 60 másodpercig';

  @override
  String get achTitleEndurance => 'Kitartás';

  @override
  String get achDescEndurance => 'Éld túl 2 percig';

  @override
  String get achTitleMarathon => 'Maraton';

  @override
  String get achDescMarathon => 'Éld túl 5 percig';

  @override
  String get achTitleNoWalls => 'Falkerülő';

  @override
  String get achDescNoWalls => 'Játssz 5 játékot falnak ütközés nélkül';

  @override
  String get achTitleSpeedster => 'Gyorsulási bajnok';

  @override
  String get achDescSpeedster => 'Érd el a 10. szintet (csúcssebesség)';

  @override
  String get achTitlePerfectionist => 'Maximalista';

  @override
  String get achDescPerfectionist =>
      'Fejezz be egy játékot úgy, hogy nem ütközöl magadba';

  @override
  String get achTitleAllFoodTypes => 'Ínyenc';

  @override
  String get achDescAllFoodTypes => 'Edd meg mind a 3 falatfajtát egy játékban';

  @override
  String get achTitleHalfGrand => 'Félúton';

  @override
  String get achDescHalfGrand => 'Szerezz 5000 pontot egy játékban';

  @override
  String get achTitleScoreSniper => 'Pontvadász';

  @override
  String get achDescScoreSniper => 'Szerezz 10 000 pontot egy játékban';

  @override
  String get achTitleFiveDigitClub => 'Ötszámjegyűek klubja';

  @override
  String get achDescFiveDigitClub => 'Szerezz 25 000 pontot egy játékban';

  @override
  String get achTitleScoreTycoon => 'Pontmágnás';

  @override
  String get achDescScoreTycoon => 'Szerezz 50 000 pontot egy játékban';

  @override
  String get achTitleScoreGod => 'Pontisten';

  @override
  String get achDescScoreGod => 'Szerezz 100 000 pontot egy játékban';

  @override
  String get achTitlePointCollector => 'Pontgyűjtő';

  @override
  String get achDescPointCollector => 'Gyűjts összesen 10 000 pontot';

  @override
  String get achTitlePointHoarder => 'Ponthalmozó';

  @override
  String get achDescPointHoarder => 'Gyűjts összesen 100 000 pontot';

  @override
  String get achTitleHalfMillionClub => 'Félmilliósok klubja';

  @override
  String get achDescHalfMillionClub => 'Gyűjts összesen 500 000 pontot';

  @override
  String get achTitlePointMillionaire => 'Pontmilliomos';

  @override
  String get achDescPointMillionaire => 'Gyűjts összesen 1 000 000 pontot';

  @override
  String get achTitleDecamillionaire => 'Tízmilliós';

  @override
  String get achDescDecamillionaire => 'Gyűjts összesen 10 000 000 pontot';

  @override
  String get achTitleSnakeVeteran => 'Kígyóveterán';

  @override
  String get achDescSnakeVeteran => 'Játssz 1000 játékot';

  @override
  String get achTitleSnakeLegend => 'Kígyólegenda';

  @override
  String get achDescSnakeLegend => 'Játssz 5000 játékot';

  @override
  String get achTitleIronWill => 'Vasakarat';

  @override
  String get achDescIronWill => 'Élj túl 10 percet egy játékban';

  @override
  String get achTitleEternalSnake => 'Örök kígyó';

  @override
  String get achDescEternalSnake => 'Élj túl 20 percet egy játékban';

  @override
  String get achTitleTimeLord => 'Az idő ura';

  @override
  String get achDescTimeLord => 'Élj túl 30 percet egy játékban';

  @override
  String get achTitleFirstBiteSnack => 'Gyors nasi';

  @override
  String get achDescFirstBiteSnack => 'Egyél meg 5 falatot egy játékban';

  @override
  String get achTitleHungrySnake => 'Éhes kígyó';

  @override
  String get achDescHungrySnake => 'Egyél meg 20 falatot egy játékban';

  @override
  String get achTitleFamished => 'Kiéhezett';

  @override
  String get achDescFamished => 'Egyél meg 50 falatot egy játékban';

  @override
  String get achTitleRavenous => 'Farkaséhes';

  @override
  String get achDescRavenous => 'Egyél meg 100 falatot egy játékban';

  @override
  String get achTitleInsatiable => 'Telhetetlen';

  @override
  String get achDescInsatiable => 'Egyél meg 200 falatot egy játékban';

  @override
  String get achTitleBlackHoleStomach => 'Feneketlen gyomor';

  @override
  String get achDescBlackHoleStomach => 'Egyél meg 500 falatot egy játékban';

  @override
  String get achTitleFoodieApprentice => 'Kezdő ínyenc';

  @override
  String get achDescFoodieApprentice => 'Egyél meg összesen 100 falatot';

  @override
  String get achTitleFoodiePro => 'Profi ínyenc';

  @override
  String get achDescFoodiePro => 'Egyél meg összesen 1000 falatot';

  @override
  String get achTitleFoodieMaster => 'Ínyencmester';

  @override
  String get achDescFoodieMaster => 'Egyél meg összesen 10 000 falatot';

  @override
  String get achTitleFoodieGod => 'Ínyencisten';

  @override
  String get achDescFoodieGod => 'Egyél meg összesen 50 000 falatot';

  @override
  String get achTitleQuickPlayer => 'Egy gyors kör';

  @override
  String get achDescQuickPlayer => 'Játssz összesen 1 órát';

  @override
  String get achTitleEngagedPlayer => 'Lelkes játékos';

  @override
  String get achDescEngagedPlayer => 'Játssz összesen 10 órát';

  @override
  String get achTitleHardcorePlayer => 'Hardcore játékos';

  @override
  String get achDescHardcorePlayer => 'Játssz összesen 50 órát';

  @override
  String get achTitleSnakeObsessed => 'Kígyómániás';

  @override
  String get achDescSnakeObsessed => 'Játssz összesen 100 órát';

  @override
  String get achTitleTouchGrass => 'Irány a szabad!';

  @override
  String get achDescTouchGrass =>
      'Játssz összesen 250 órát – nem mész ki egy kicsit?';

  @override
  String get achTitleLevel5 => 'Tanonc';

  @override
  String get achDescLevel5 => 'Érd el az 5. szintet';

  @override
  String get achTitleLevel10 => 'Haladó';

  @override
  String get achDescLevel10 => 'Érd el a 10. szintet';

  @override
  String get achTitleLevel25 => 'Szakértő';

  @override
  String get achDescLevel25 => 'Érd el a 25. szintet';

  @override
  String get achTitleLevel50 => 'Mester';

  @override
  String get achDescLevel50 => 'Érd el az 50. szintet';

  @override
  String get achTitleLevel100 => 'Nagymester';

  @override
  String get achDescLevel100 => 'Érd el a 100. szintet';

  @override
  String get achTitleClassicInitiate => 'Classic újonc';

  @override
  String get achDescClassicInitiate => 'Fejezz be 10 játékot Classic módban';

  @override
  String get achTitleClassicVeteran => 'Classic veterán';

  @override
  String get achDescClassicVeteran => 'Fejezz be 100 játékot Classic módban';

  @override
  String get achTitleClassic1000 => 'Classic szakértő';

  @override
  String get achDescClassic1000 => 'Szerezz 1000 pontot Classic módban';

  @override
  String get achTitleClassic5000 => 'Classic nagymester';

  @override
  String get achDescClassic5000 => 'Szerezz 5000 pontot Classic módban';

  @override
  String get achTitleZenInitiate => 'Zen újonc';

  @override
  String get achDescZenInitiate => 'Fejezz be 10 játékot Zen módban';

  @override
  String get achTitleZenGarden => 'Zenkert';

  @override
  String get achDescZenGarden => 'Szerezz 500 pontot Zen módban';

  @override
  String get achTitleZenMaster => 'Zen mester';

  @override
  String get achDescZenMaster => 'Szerezz 5000 pontot Zen módban';

  @override
  String get achTitleSpeedInitiate => 'Sebességmámor';

  @override
  String get achDescSpeedInitiate => 'Fejezz be 10 Gyorsasági kihívást';

  @override
  String get achTitleSpeedrunner => 'Sprinter';

  @override
  String get achDescSpeedrunner => 'Gyorsasági kihívás: szerezz 500 pontot';

  @override
  String get achTitleLightning => 'Villám';

  @override
  String get achDescLightning => 'Gyorsasági kihívás: szerezz 2000 pontot';

  @override
  String get achTitleMultifoodInitiate => 'Terülj, asztalkám';

  @override
  String get achDescMultifoodInitiate => 'Falatözön: fejezz be 10 játékot';

  @override
  String get achTitleBuffet => 'Büfé';

  @override
  String get achDescBuffet => 'Falatözön: szerezz 1000 pontot';

  @override
  String get achTitleSmorgasbord => 'Svédasztal';

  @override
  String get achDescSmorgasbord => 'Falatözön: szerezz 5000 pontot';

  @override
  String get achTitleSurvivalInitiate => 'Túlélő újonc';

  @override
  String get achDescSurvivalInitiate => 'Túlélés: fejezz be 10 játékot';

  @override
  String get achTitleSurvivalPro => 'Túlélőprofi';

  @override
  String get achDescSurvivalPro => 'Élj túl 5 percet Túlélés módban';

  @override
  String get achTitleLastSnakeStanding => 'Az utolsó kígyó';

  @override
  String get achDescLastSnakeStanding => 'Túlélés: szerezz 2500 pontot';

  @override
  String get achTitleTimeattackInitiate => 'Időfutamos';

  @override
  String get achDescTimeattackInitiate => 'Fejezz be 10 Időfutamot';

  @override
  String get achTitleBeatTheClock => 'Legyőzött óra';

  @override
  String get achDescBeatTheClock => 'Éld túl az Időfutam teljes 3 percét';

  @override
  String get achTitleTimeattackMaster => 'Időfutammester';

  @override
  String get achDescTimeattackMaster => 'Időfutam: szerezz 3000 pontot';

  @override
  String get achTitleComboStarter => 'Kombókezdő';

  @override
  String get achDescComboStarter => 'Érj el 5-ös kombót egy játékban';

  @override
  String get achTitleComboMaster => 'Kombómester';

  @override
  String get achDescComboMaster => 'Érj el 10-es kombót egy játékban';

  @override
  String get achTitleComboPro => 'Kombóprofi';

  @override
  String get achDescComboPro => 'Érj el 20-as kombót egy játékban';

  @override
  String get achTitleComboGod => 'Kombóisten';

  @override
  String get achDescComboGod => 'Érj el 50-es kombót egy játékban';

  @override
  String get achTitleComboLegend => 'Kombólegenda';

  @override
  String get achDescComboLegend => 'Érj el 100-as kombót egy játékban';

  @override
  String get achTitleGrowingSnake => 'Növekvő kígyó';

  @override
  String get achDescGrowingSnake => 'Növeld a kígyót 20 hosszúra';

  @override
  String get achTitleBigSnake => 'Nagy kígyó';

  @override
  String get achDescBigSnake => 'Növeld a kígyót 50 hosszúra';

  @override
  String get achTitleHugeSnake => 'Óriáskígyó';

  @override
  String get achDescHugeSnake => 'Növeld a kígyót 100 hosszúra';

  @override
  String get achTitleMassiveSnake => 'Gigakígyó';

  @override
  String get achDescMassiveSnake => 'Növeld a kígyót 200 hosszúra';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Növeld a kígyót 500 hosszúra';

  @override
  String get achTitleFirstPowerUp => 'Erőre fel!';

  @override
  String get achDescFirstPowerUp => 'Szedd fel az első erősítődet';

  @override
  String get achTitlePowerPlayer => 'Erőjátékos';

  @override
  String get achDescPowerPlayer => 'Szedj fel összesen 10 erősítőt';

  @override
  String get achTitlePowerHungry => 'Erőre éhes';

  @override
  String get achDescPowerHungry => 'Szedj fel összesen 50 erősítőt';

  @override
  String get achTitlePowerAddict => 'Erősítőfüggő';

  @override
  String get achDescPowerAddict => 'Szedj fel összesen 200 erősítőt';

  @override
  String get achTitlePowerMaster => 'Erősítőmester';

  @override
  String get achDescPowerMaster => 'Szedj fel összesen 1000 erősítőt';

  @override
  String get achTitleVarietyPack => 'Vegyes válogatás';

  @override
  String get achDescVarietyPack =>
      'Szedd fel mind a 4 erősítőfajtát legalább egyszer';

  @override
  String get achTitleSpeedDemon => 'Sebességőrült';

  @override
  String get achDescSpeedDemon => 'Szedj fel 25 Gyorsítás erősítőt';

  @override
  String get achTitleImmortalStreak => 'Halhatatlan sorozat';

  @override
  String get achDescImmortalStreak => 'Szedj fel 25 Sebezhetetlenség erősítőt';

  @override
  String get achTitleSpecialDiet => 'Speciális diéta';

  @override
  String get achDescSpecialDiet => 'Egyél meg összesen 50 különleges falatot';

  @override
  String get achTitleBonusHunter => 'Bónuszvadász';

  @override
  String get achDescBonusHunter => 'Egyél meg összesen 100 bónusz falatot';

  @override
  String get achTitleUntouchable5 => 'Érinthetetlen';

  @override
  String get achDescUntouchable5 =>
      'Játssz 5 tökéletes játékot (ütközés nélkül, 30+ mp)';

  @override
  String get achTitleUntouchable20 => 'Hibátlan';

  @override
  String get achDescUntouchable20 => 'Játssz 20 tökéletes játékot';

  @override
  String get achTitleUntouchable50 => 'Érinthetetlen legenda';

  @override
  String get achDescUntouchable50 => 'Játssz 50 tökéletes játékot';

  @override
  String get achTitleHotStreak => 'Forró sorozat';

  @override
  String get achDescHotStreak =>
      '5 játék egymás után, 0-nál több ponttal, 30+ mp';

  @override
  String get achTitleOnFire => 'Lángolsz';

  @override
  String get achDescOnFire => '10 játékos sorozat (egyenként 30+ mp)';

  @override
  String get achTitleUnstoppable => 'Megállíthatatlan';

  @override
  String get achDescUnstoppable => '25 játékos sorozat (egyenként 30+ mp)';

  @override
  String get achTitleDailyThree => 'Mindennapos játékos';

  @override
  String get achDescDailyThree => 'Játssz 3 egymást követő napon';

  @override
  String get achTitleWeekWarrior => 'A hét harcosa';

  @override
  String get achDescWeekWarrior => 'Játssz 7 egymást követő napon';

  @override
  String get achTitleVelocity => 'Lendület';

  @override
  String get achDescVelocity => 'Érd el a 15. szintet egy játékon belül';

  @override
  String get achTitleMachSpeed => 'Hangsebesség';

  @override
  String get achDescMachSpeed => 'Érd el a 20. szintet egy játékon belül';

  @override
  String get achTitleCosmicSnake => 'Kozmikus kígyó';

  @override
  String get achDescCosmicSnake => 'Érd el a 25. szintet egy játékon belül';

  @override
  String get achTitleModeExplorer => 'Módfelfedező';

  @override
  String get achDescModeExplorer =>
      'Játssz legalább egyszer 3 különböző módban';

  @override
  String get achTitleAllModePlayer => 'Minden mód mestere';

  @override
  String get achDescAllModePlayer =>
      'Játssz legalább egyszer minden módban (8 mód)';

  @override
  String get achTitleNightOwl => 'Éjjeli bagoly';

  @override
  String get achDescNightOwl =>
      'Fejezz be egy játékot éjfél és hajnali 5 között';

  @override
  String get achTitleEarlyBird => 'Korán kelő';

  @override
  String get achDescEarlyBird => 'Fejezz be egy játékot reggel 5 és 8 között';

  @override
  String get achTitleWeekendWarrior => 'Hétvégi harcos';

  @override
  String get achDescWeekendWarrior => 'Fejezz be 10 játékot hétvégén';

  @override
  String get ppuMegaSpeedBoost => 'Mega Gyorsítás';

  @override
  String get ppuMegaInvincibility => 'Mega Sebezhetetlenség';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Pontszorzó';

  @override
  String get ppuMegaSlowMotion => 'Mega Lassítás';

  @override
  String get ppuTeleport => 'Teleport';

  @override
  String get ppuSizeReducer => 'Méretcsökkentő';

  @override
  String get ppuScoreShield => 'Pontpajzs';

  @override
  String get ppuComboMultiplier => 'Kombószorzó';

  @override
  String get ppuTimeWarp => 'Időhurok';

  @override
  String get ppuMagneticFood => 'Mágneses falat';

  @override
  String get ppuGhostMode => 'Szellem mód';

  @override
  String get ppuDoubleTrouble => 'Dupla baj';

  @override
  String get ppuLuckyCharm => 'Szerencsehozó';

  @override
  String get ppuPowerSurge => 'Erőhullám';

  @override
  String get bundleMegaPack => 'Mega erősítőcsomag';

  @override
  String get bundleMegaPackDesc =>
      'Klasszikus erősítők feltuningolt változatai';

  @override
  String get skinClassic => 'Classic';

  @override
  String get skinGolden => 'Aranykígyó';

  @override
  String get skinRainbow => 'Szivárványkígyó';

  @override
  String get skinGalaxy => 'Galaxiskígyó';

  @override
  String get skinDragon => 'Sárkánykígyó';

  @override
  String get skinElectric => 'Elektromos kígyó';

  @override
  String get skinFire => 'Tűzkígyó';

  @override
  String get skinIce => 'Jégkígyó';

  @override
  String get skinShadow => 'Árnykígyó';

  @override
  String get skinNeon => 'Neonkígyó';

  @override
  String get skinCrystal => 'Kristálykígyó';

  @override
  String get skinCosmic => 'Kozmikus kígyó';

  @override
  String get skinClassicDesc => 'Az eredeti kígyó';

  @override
  String get skinGoldenDesc =>
      'Fénylő aranykígyó, amely minden mozdulatra megcsillan';

  @override
  String get skinRainbowDesc =>
      'Színes kígyó, amely a szivárvány színeiben játszik';

  @override
  String get skinGalaxyDesc => 'Kozmikus kígyó csillagos mintával';

  @override
  String get skinDragonDesc => 'Vad, sárkánypikkelyes kígyó misztikus erőkkel';

  @override
  String get skinElectricDesc => 'Csak úgy szikrázik az energiától';

  @override
  String get skinFireDesc => 'Fényesen lángol, tüzes mintákkal';

  @override
  String get skinIceDesc => 'Fagyos szépség kristályos hatásokkal';

  @override
  String get skinShadowDesc => 'Sötét és titokzatos árnykígyó';

  @override
  String get skinNeonDesc => 'Cyberpunk neonfényekben ragyog';

  @override
  String get skinCrystalDesc => 'Áttetsző kristálykígyó prizmahatásokkal';

  @override
  String get skinCosmicDesc =>
      'Csillagporból és kozmikus anyagból készült kígyó';

  @override
  String get trailNone => 'Nincs csóva';

  @override
  String get trailParticle => 'Részecskecsóva';

  @override
  String get trailGlow => 'Fénycsóva';

  @override
  String get trailRainbow => 'Szivárványcsóva';

  @override
  String get trailFire => 'Tűzcsóva';

  @override
  String get trailElectric => 'Elektromos csóva';

  @override
  String get trailStar => 'Csillagcsóva';

  @override
  String get trailCosmic => 'Kozmikus csóva';

  @override
  String get trailNeon => 'Neoncsóva';

  @override
  String get trailShadow => 'Árnycsóva';

  @override
  String get trailCrystal => 'Kristálycsóva';

  @override
  String get trailDragon => 'Sárkánycsóva';

  @override
  String get trailNoneDesc => 'Letisztult kígyó, csóva nélkül';

  @override
  String get trailParticleDesc => 'Csillogó részecskéket hagy maga után';

  @override
  String get trailGlowDesc => 'Izzó csóva, amely elhalványul a kígyó mögött';

  @override
  String get trailRainbowDesc => 'Színes szivárványcsóva';

  @override
  String get trailFireDesc => 'Lángoló csóva szálló parázzsal';

  @override
  String get trailElectricDesc => 'Szikrázó csóva villámokkal';

  @override
  String get trailStarDesc => 'Pislákoló csillagok követik a kígyó útját';

  @override
  String get trailCosmicDesc => 'Kozmikus por és ködfátyol';

  @override
  String get trailNeonDesc => 'Ragyogó neonfény cyberpunk stílusban';

  @override
  String get trailShadowDesc => 'Sötét árnycsóva füstös hatásokkal';

  @override
  String get trailCrystalDesc => 'Elhalványuló kristályszilánkok';

  @override
  String get trailDragonDesc => 'Misztikus sárkánylehelet';

  @override
  String get coinPackSmall => 'Kezdőcsomag';

  @override
  String get coinPackMedium => 'Előnyös csomag';

  @override
  String get coinPackLarge => 'Prémium csomag';

  @override
  String get coinPackMega => 'Óriáscsomag';

  @override
  String coinsAmount(Object coins) {
    return '$coins érme';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bónusz';
  }

  @override
  String get boardSmall => 'Kicsi';

  @override
  String get boardClassic => 'Classic';

  @override
  String get boardLarge => 'Nagy';

  @override
  String get boardHuge => 'Óriási';

  @override
  String get boardEpic => 'Epikus';

  @override
  String get boardMassive => 'Gigantikus';

  @override
  String get boardUltimate => 'Végső';

  @override
  String get boardSmallDesc => 'Gyors játékok, szűk helyek';

  @override
  String get boardClassicDesc => 'Az eredeti kígyós élmény';

  @override
  String get boardLargeDesc => 'Több hely a növekedéshez';

  @override
  String get boardHugeDesc => 'Rengeteg hely, nagy kihívás';

  @override
  String get boardEpicDesc => 'Nagy pálya haladó játékosoknak';

  @override
  String get boardMassiveDesc => 'Hatalmas pálya epikus játékokhoz';

  @override
  String get boardUltimateDesc => 'A lehető legnagyobb pálya';

  @override
  String get crashLabelSkip => 'Kihagyás';

  @override
  String get crashLabelUntilTap => 'Koppintásig';

  @override
  String get tgmClassic => 'Classic';

  @override
  String get tgmSpeedRun => 'Gyorsasági futam';

  @override
  String get tgmSurvival => 'Túlélés';

  @override
  String get tgmNoWalls => 'Nincs fal';

  @override
  String get tgmPowerUpMadness => 'Erősítő-őrület';

  @override
  String get tgmPerfectGame => 'Tökéletes játék';

  @override
  String get tgmClassicDesc => 'Szokásos kígyós szabályok';

  @override
  String get tgmSpeedRunDesc => 'Gyorsan nő a játék tempója';

  @override
  String get tgmSurvivalDesc => 'Bírd ki, ameddig csak tudod';

  @override
  String get tgmNoWallsDesc => 'A kígyó a pálya túloldalán bukkan elő';

  @override
  String get tgmPowerUpMadnessDesc => 'Gyakran jönnek erősítők';

  @override
  String get tgmPerfectGameDesc =>
      'Nincs hibázás – egy ütközés, és vége a játéknak';

  @override
  String get ttDaily => 'Napi kihívás';

  @override
  String get ttWeekly => 'Heti verseny';

  @override
  String get ttSpecial => 'Különleges esemény';

  @override
  String get tsUpcoming => 'Hamarosan';

  @override
  String get tsActive => 'Aktív';

  @override
  String get tsEnded => 'Véget ért';

  @override
  String get cdEasy => 'Könnyű';

  @override
  String get cdMedium => 'Közép';

  @override
  String get cdHard => 'Nehéz';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Játszik';

  @override
  String get bprXpBoost => 'XP-növelő';

  @override
  String get bprCoins => 'Érme';

  @override
  String get bprTheme => 'Téma';

  @override
  String get bprSkin => 'Kígyókinézet';

  @override
  String get bprTrail => 'Csóva';

  @override
  String get bprPowerUp => 'Erősítő';

  @override
  String get bprTournamentEntry => 'Versenynevezés';

  @override
  String get bprTitle => 'Játékoscím';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Különleges jutalom';

  @override
  String get bprnStarDust => 'Csillagpor';

  @override
  String get bprnEnergyPack => 'Energiacsomag';

  @override
  String get bprnBronzeEntry => 'Bronz nevezés';

  @override
  String get bprnSilverEntry => 'Ezüst nevezés';

  @override
  String get bprnStargazer => 'Csillagnéző';

  @override
  String get bprnVoyager => 'Utazó';

  @override
  String get bprnNebulaTheme => 'Csillagköd téma';

  @override
  String get bprnStardustTrail => 'Csillagporcsóva';

  @override
  String get bprnLegendaryCrate => 'Legendás láda';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Kozmikus töltet';

  @override
  String get bprnNovaBurst => 'Nóvarobbanás';

  @override
  String get bprnGalaxySkin => 'Galaxiskinézet';

  @override
  String get bprnCrystalSerpent => 'Kristálykígyó';

  @override
  String get bprnPlasmaWake => 'Plazmaörvény';

  @override
  String get bprnCosmicAura => 'Kozmikus aura';

  @override
  String get bprnCyberpunkTheme => 'Cyberpunk téma';

  @override
  String get bprnCrystalTheme => 'Kristály téma';

  @override
  String get bprnSeasonTrophy => 'Szezontrófea';

  @override
  String get bprnCosmicCrown => 'Kozmikus korona';

  @override
  String get bprnCosmicLegend => 'Kozmikus legenda';

  @override
  String get bprnStarCommander => 'Csillagparancsnok';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity érme';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Ingyenes jutalom: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Exkluzív prémium jutalom: $type';
  }

  @override
  String get insHowToPlay => 'ÍGY JÁTSSZ';

  @override
  String get insObjective => 'CÉL';

  @override
  String get insObjectiveBody =>
      'Egyél, hogy nőj. A fal vagy a saját tested véget vet a körnek, és minél tovább bírod, annál gyorsabb a kígyó.';

  @override
  String get insControls => 'IRÁNYÍTÁS';

  @override
  String get insSwipeUp => 'Húzás felfelé ↑';

  @override
  String get insSwipeUpDesc => 'A kígyó felfelé megy';

  @override
  String get insSwipeDown => 'Húzás lefelé ↓';

  @override
  String get insSwipeDownDesc => 'A kígyó lefelé megy';

  @override
  String get insSwipeLeft => 'Húzás balra ←';

  @override
  String get insSwipeLeftDesc => 'A kígyó balra megy';

  @override
  String get insSwipeRight => 'Húzás jobbra →';

  @override
  String get insSwipeRightDesc => 'A kígyó jobbra megy';

  @override
  String get insArrowKeys => 'Nyílbillentyűk';

  @override
  String get insArrowKeysDesc => 'Irányváltás';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Irányváltás';

  @override
  String get insSpacebar => 'Szóköz';

  @override
  String get insSpacebarDesc => 'Szünet/folytatás';

  @override
  String get insFoodTypes => 'FALATFAJTÁK';

  @override
  String get insNormalFood => 'Normál falat';

  @override
  String get insBonusFood => 'Bónusz falat';

  @override
  String get insSpecialFood => 'Különleges falat';

  @override
  String get insRules => 'SZABÁLY';

  @override
  String get insRule1 => 'Egyél, hogy nőj és pontot szerezz.';

  @override
  String get insRule2 => 'A kígyó gyorsul, ahogy nő, és ahogy szintet lépsz.';

  @override
  String get insRule3 => 'Ha falnak vagy magadba ütközöl, vége a körnek.';

  @override
  String get insRule4 => 'Nincs visszafordulás: a kígyó nem mehet önmagába.';

  @override
  String get insRule5 =>
      'Ütköztél? A játék végén a +1 ÉLET visszahoz: nézz meg egy rövid reklámot, vagy fizess érmével, mielőtt lejár az idő.';

  @override
  String get insProTips => 'PROFI TIPPEK';

  @override
  String get insTip1 =>
      'Az elején maradj a szélén, és hagyd szabadon a közepét.';

  @override
  String get insTip2 => 'Két fordulással gondolkodj előre, ne eggyel.';

  @override
  String get insTip3 => 'Szűk helyzetből a Lassítás segít kijutni.';

  @override
  String get insTip4 =>
      'Fűzd össze a falatokat: a ×3-as kombó mindet triplázza.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Átvéve: $coins érme és $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Átvéve: $coins érme!';
  }

  @override
  String get dchWatchTo2x => 'REKLÁMÉRT 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Duplázva! +$coins bónusz érme!';
  }

  @override
  String get dchAllCompleteTitle => 'Minden kihívás teljesítve!';

  @override
  String get dchBonusClaimed => 'Bónusz jutalom átvéve';

  @override
  String get dchBonusPending =>
      'Bónusz jutalom vár – vedd át bármelyik kihívást';

  @override
  String get dchCheckBack => 'Nézz vissza később az új napi kihívásokért!';

  @override
  String get dchAbout => 'A napi kihívásokról';

  @override
  String get dchAbout1 => 'Minden nap éjfélkor új kihívások';

  @override
  String get dchAbout2 => 'Teljesítsd őket, és érméket kapsz';

  @override
  String get dchAbout3 => 'Szerezz XP-t, és léptesd a profilod';

  @override
  String get dchAbout4 => 'Mind a 3 teljesítéséért bónusz jár!';

  @override
  String get dchAllBonusTitle => 'Bónusz az összesért';

  @override
  String get dchAllBonusDesc => 'Ma minden napi kihívást teljesítettél.';

  @override
  String get wqNoQuests => 'Még nincsenek heti küldetések – nézz vissza hétfőn';

  @override
  String get wqTitle => 'Heti küldetések';

  @override
  String get rvNotFound => 'Nincs meg az ismétlés';

  @override
  String get rvLoadFailed => 'Nem töltődött be az ismétlés';

  @override
  String get rvLoadingTitle => 'Ismétlés betöltése...';

  @override
  String get rvLoading => 'Ismétlés betöltése...';

  @override
  String get rvGoBack => 'Vissza';

  @override
  String get rvScore => 'Pont';

  @override
  String get rvLevel => 'Szint';

  @override
  String get rvFrame => 'Képkocka';

  @override
  String get rvTime => 'Idő';

  @override
  String get rvNoFrameData => 'Nincs képkockaadat';

  @override
  String get rvSpeedLabel => 'Sebesség: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Falat: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Erősítő: $type';
  }

  @override
  String get unEmpty => 'A felhasználónév nem lehet üres';

  @override
  String get unSetFailed => 'Nem sikerült beállítani a nevet';

  @override
  String get unPickTitle => 'Válassz felhasználónevet';

  @override
  String get unPickBody =>
      'Így látszol majd a ranglistán. Választottunk neked egyet – tartsd meg, vagy írd át.';

  @override
  String get unLabel => 'Felhasználónév';

  @override
  String get unSaving => 'MENTÉS...';

  @override
  String get unContinue => 'TOVÁBB';

  @override
  String get unChangeAnytime => 'Bármikor módosíthatod a Beállításokban.';

  @override
  String unMinLength(Object min) {
    return 'A felhasználónév legalább $min karakter legyen';
  }

  @override
  String unMaxLength(Object max) {
    return 'A felhasználónév legfeljebb $max karakter lehet';
  }

  @override
  String get unPattern =>
      'A felhasználónév betűvel kezdődjön, és csak betű, szám és aláhúzásjel legyen benne';

  @override
  String get unReserved => 'Ez a felhasználónév foglalt, nem használható';

  @override
  String get unTaken => 'Ezt a nevet már használja valaki';

  @override
  String get unUpdateFailed => 'Nem sikerült módosítani a felhasználónevet';

  @override
  String pcVersionLine(Object version) {
    return 'Verzió: $version · nézd át, és fogadd el a folytatáshoz';
  }

  @override
  String get pcTabPrivacy => 'Adatvédelmi szabályzat';

  @override
  String get pcTabTerms => 'Felhasználási feltételek';

  @override
  String get pcAgree =>
      'Elolvastam és elfogadom a frissített Adatvédelmi szabályzatot és Felhasználási feltételeket';

  @override
  String get pcContinue => 'Tovább';

  @override
  String lgAvailableAt(Object url) {
    return 'A dokumentum itt érhető el: $url.';
  }

  @override
  String get lgUnavailable =>
      'Ez a dokumentum most nem érhető el. Próbáld újra később.';

  @override
  String get auTitle => 'Regisztrálj a vásárláshoz';

  @override
  String get auBody =>
      'Vendégfiókkal játszhatsz és helyben mentheted a haladásod, de vásárolni vagy előfizetni nem tudsz. A vásárláshoz csatolj egy fiókot – a mostani érméid, kinézeteid és rekordjaid megmaradnak.';

  @override
  String get auSignInTitle => 'Mentsd a haladásod';

  @override
  String get auSignInBody =>
      'Csatolj egy fiókot, hogy biztonságban legyenek az érméid, kinézeteid és rekordjaid, és bármelyik készüléken játszhass. Semmi sem vész el.';

  @override
  String get auApple => 'Tovább Apple-fiókkal';

  @override
  String get auAppleSub =>
      'Lépj be az Apple ID-ddal. Az e-mail-címed rejtve maradhat.';

  @override
  String get auGoogle => 'Tovább Google-fiókkal';

  @override
  String get auGoogleSub => 'Ez a leggyorsabb. Lépj be a Google-fiókoddal.';

  @override
  String get auLinked => 'Fiók csatolva. Most már vásárolhatsz.';

  @override
  String get auEmail => 'Új e-mailes fiók';

  @override
  String get auEmailSub =>
      'Bármilyen e-mail-cím és egy általad választott jelszó. Bármelyik készüléken visszaállítható.';

  @override
  String get auNotNow => 'Most nem';

  @override
  String get auErrCredentialInUse =>
      'Ez a belépési adat már egy másik fiókhoz tartozik. Próbálj inkább azzal belépni.';

  @override
  String get auErrAlreadyLinked => 'Ez a fiók már csatolva van.';

  @override
  String get auErrRequiresRecentLogin =>
      'A biztonság érdekében csatolás előtt lépj be újra.';

  @override
  String get auErrNetwork => 'Hálózati hiba. Nézd meg a kapcsolatot.';

  @override
  String get auErrGeneric => 'Nem sikerült a csatolás. Próbáld újra.';

  @override
  String get sroSettingUpTitle => 'A fiókod beállítása…';

  @override
  String get sroSettingUpBody =>
      'Mindent előkészítünk az első játékodhoz. Ez csak egyszer történik meg.';

  @override
  String get sroLoadingTitle => 'Korábbi adataid betöltése…';

  @override
  String get sroLoadingBody =>
      'Lekérjük a felhőből a statisztikáidat, trófeáidat, érméidet és feloldásaidat.';

  @override
  String get sroRestoringTitle => 'Haladásod visszaállítása…';

  @override
  String get sroRestoringBody =>
      'Mindent átviszünk erre a készülékre. Ne zárd be az appot.';

  @override
  String get sroDoneTitle => 'Minden kész!';

  @override
  String get sroDoneBody => 'A haladásod visszaállt.';

  @override
  String get sroFailedTitle => 'Nem sikerült visszaállítani az adatokat';

  @override
  String get sroFailedBody =>
      'Most nem értük el a felhőt. Nézd meg az internetkapcsolatot, és próbáld újra. Visszaállítás nélkül is folytathatod – az app következő megnyitásakor újra megpróbáljuk.';

  @override
  String get sroTryAgain => 'Próbáld újra';

  @override
  String get sroContinueAnyway => 'Folytatás így is';

  @override
  String get ssiOfflinePending =>
      'Offline – a változások kapcsolódáskor szinkronizálódnak';

  @override
  String get ssiSyncing => 'Szinkronizálás...';

  @override
  String get ssiAllSynced => 'Minden adat szinkronizálva';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem nem szinkronizálódott',
      one: '$count elem nem szinkronizálódott',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elem szinkronra vár',
      one: '$count elem szinkronra vár',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Reklám betöltése…';

  @override
  String get tbTimesUp => 'LEJÁRT AZ IDŐ!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Folytasd · $seconds mp';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Reklám – +$seconds mp';
  }

  @override
  String get tbEndRun => 'Kör befejezése';

  @override
  String get dbTitle => 'Napi bónusz';

  @override
  String get dbClaimToday => 'Vedd át a napi jutalmad!';

  @override
  String get dbComeBack => 'Gyere vissza holnap!';

  @override
  String dbDayChip(Object day) {
    return '$day.';
  }

  @override
  String get dbTodaysReward => 'Mai jutalom';

  @override
  String get dbAlreadyClaimed => 'A mai már a tiéd';

  @override
  String get dbClaim => 'JUTALOM ÁTVÉTELE';

  @override
  String get dbClaim2x => 'ÁTVÉTEL 2× – REKLÁMMAL';

  @override
  String get npPrimerTitle => 'Ne maradj le!';

  @override
  String get npPrimerBody =>
      'Naponta csak pár értesítést küldünk – emlékeztetőt a napi kihívásodról és a különleges eseményekről.\n\nNincs spam, ígérjük. 🐍';

  @override
  String get npMaybeLater => 'Talán később';

  @override
  String get npAllSet => '🎉 Minden kész!';

  @override
  String get npTurnOn => 'Kérem';

  @override
  String get npSoftTitle => 'Szóljunk az újdonságokról?';

  @override
  String get npSoftBody =>
      'Kapcsold be az értesítéseket, és emlékeztetünk a napi kihívásaidra és a sorozataidra – meg a nagy dolgokra, például INGYENES Prémium ajándékokra és különleges eseményekre.\n\nNaponta csak pár, spam nélkül. 🐍';

  @override
  String get npNotNow => 'Most nem';

  @override
  String get npEnable => 'Értesítések bekapcsolása';

  @override
  String get aroUnlocked => 'TRÓFEA FELOLDVA';

  @override
  String get aroTapToContinue => 'Koppints a folytatáshoz';

  @override
  String get aroSkip => 'KIHAGYOM';

  @override
  String aroSkipCount(Object count) {
    return 'KIHAGYOM ($count)';
  }

  @override
  String get luLevelUp => 'SZINTLÉPÉS!';

  @override
  String luReached(Object level) {
    return 'Elért szint: $level';
  }

  @override
  String get luNice => 'SZÉP!';

  @override
  String get cfTapContinue => 'Koppints bárhová a folytatáshoz';

  @override
  String get cfTapSkip => 'Koppints bárhová az átugráshoz';

  @override
  String get xgTitle => 'Kilépsz a játékból?';

  @override
  String get xgBody => 'Biztosan kilépsz? A mostani kör állása elvész.';

  @override
  String get xgExit => 'Kilépés';

  @override
  String get rgTitle => 'Újrakezded a játékot?';

  @override
  String get rgBody => 'Biztosan elölről kezded? A mostani kör elvész.';

  @override
  String get rgRestart => 'Újrakezdés';

  @override
  String get ccTitle => 'Hogyan szeretnél játszani?';

  @override
  String get ccBody =>
      'Válassz egyet – a Beállítások → Irányítás alatt bármikor válthatsz.';

  @override
  String get ccSwipe => 'Húzás';

  @override
  String get ccSwipeSub => 'Húzz bárhol a pályán a forduláshoz.';

  @override
  String get ccDpad => 'D-pad';

  @override
  String get ccDpadSub => 'Iránygombok a képernyőn.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins érme bekerült a tárcádba!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Nézz reklámot – +$coins érme';
  }

  @override
  String get rcNoAd => 'Most nincs elérhető reklám';

  @override
  String get raOptIn => 'Te döntesz – nézd meg, és jutalmat kapsz';

  @override
  String get compassSemantics => 'Húzási irány jelzője';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Napi bónusz duplázva – +$coins bónusz érme!';
  }

  @override
  String get nsNewNotification => 'Új értesítésed érkezett';

  @override
  String get nsAchievementUnlocked => '🏆 Trófea feloldva!';

  @override
  String get nsDailyReminderTitle => '🐍 Ideje játszani a Snake Classickal!';

  @override
  String get nsDailyReminderBody =>
      'Teljesítsd a napi kihívást, és törj előre a ranglistán!';

  @override
  String get mpErrMatchmaking =>
      'Nem sikerült ellenfelet keresni. Próbáld újra.';

  @override
  String get mpErrCreateFailed => 'Nem sikerült játékot létrehozni';

  @override
  String get mpErrJoinFailed =>
      'Nem sikerült csatlakozni. Lehet, hogy a játék megtelt vagy nem létezik.';

  @override
  String get mpErrReadyFailed => 'Nem sikerült jelezni, hogy kész vagy';

  @override
  String get mpErrStartFailed => 'Nem sikerült elindítani a játékot';

  @override
  String get mpErrStartTimeout =>
      'Túl sokáig tartott az indítás. Próbáld újra.';

  @override
  String get mpErrReconnectFailed =>
      'Nem sikerült visszacsatlakozni a meccshez.';

  @override
  String get mpErrConnectionLost =>
      'Megszakadt a kapcsolat – a meccs nem folytatható.';

  @override
  String get mpErrMatchEndedAway => 'A meccs véget ért, amíg távol voltál.';

  @override
  String get mpErrWaitingReady => 'Várunk, hogy mindenki készen álljon';

  @override
  String get mpErrOnlyHost => 'Csak a házigazda indíthatja a játékot';

  @override
  String get mpErrSessionExpired => 'Lejárt a játék ideje. Hozz létre egy újat';

  @override
  String get mpErrAlreadyStarted => 'Ez a játék már elkezdődött';

  @override
  String get mpErrNeedTwoPlayers => 'Egy meccshez pontosan 2 játékos kell';

  @override
  String get mpErrSignIn => 'A többjátékos módhoz jelentkezz be';

  @override
  String get mpErrReconnectExpired => 'Lejárt a visszacsatlakozási idő';

  @override
  String get mpErrCheckInternet => 'Megszakadt a kapcsolat. Nézd meg a netet';

  @override
  String get mpErrUnableJoin => 'Nem sikerült belépni a szobába. Próbáld újra';

  @override
  String get mpErrGeneric => 'Valami nem sikerült. Próbáld újra';

  @override
  String stDurSeconds(Object s) {
    return '${s}mp';
  }

  @override
  String stDurMinutes(Object m) {
    return '${m}p';
  }

  @override
  String stDurHours(Object h) {
    return '$hó';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '${m}p ${s}mp';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$hó ${m}p';
  }

  @override
  String wqClaimable(Object count) {
    return '$count átvehető';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins érme, +$xp szezon-XP';
  }

  @override
  String get insPoints10 => '10 pont';

  @override
  String get insPoints25 => '25 pont';

  @override
  String get insPoints50 => '50 pont';

  @override
  String get unRules =>
      '• 3–20 karakter\n• Betűvel kell kezdődnie\n• Csak betű, szám és aláhúzásjel lehet benne';

  @override
  String get dcTitleScoreEasy => 'Kezdő pontszerző';

  @override
  String get dcTitleScoreMedium => 'Ügyes játékos';

  @override
  String get dcTitleScoreHard => 'Pontmester';

  @override
  String get dcTitleFoodEasy => 'Éhes kígyó';

  @override
  String get dcTitleFoodMedium => 'Lakoma';

  @override
  String get dcTitleFoodHard => 'Telhetetlen';

  @override
  String get dcTitleSurvivalEasy => 'Túlélő';

  @override
  String get dcTitleSurvivalMedium => 'Kitartás';

  @override
  String get dcTitleSurvivalHard => 'Halhatatlan';

  @override
  String get dcTitleGamesEasy => 'Alkalmi játékos';

  @override
  String get dcTitleGamesMedium => 'Kitartó';

  @override
  String get dcTitleGamesHard => 'Kígyófüggő';

  @override
  String get dcTitleModeEasy => 'Classic-rajongó';

  @override
  String get dcTitleModeMedium => 'Zen mester';

  @override
  String get dcTitleModeHard => 'Sebességőrült';

  @override
  String dcDescScore(Object target) {
    return 'Szerezz legalább $target pontot egy játékban';
  }

  @override
  String dcDescFood(Object target) {
    return 'Egyél meg ma $target falatot';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Élj túl $target másodpercet egy játékban';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Játssz ma $target játékot',
      one: 'Játssz ma $target játékot',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'az érméid között van · játssz tovább';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Játssz $target játékot: $mode',
      one: 'Játssz $target játékot: $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Heti bemelegítés';

  @override
  String get wqTitleScoreMedium => 'Élesebb reflexek';

  @override
  String get wqTitleScoreHard => 'Pontbajnok';

  @override
  String get wqTitleFoodEasy => 'Heti nasi';

  @override
  String get wqTitleFoodMedium => 'Falánk';

  @override
  String get wqTitleFoodHard => 'Feneketlen';

  @override
  String get wqTitleGamesEasy => 'Heti öt';

  @override
  String get wqTitleGamesMedium => 'Kikelt a rutin';

  @override
  String get wqTitleGamesHard => 'Maratonfutó';

  @override
  String get wqTitleSurvivalEasy => 'Kétperces siklás';

  @override
  String get wqTitleSurvivalMedium => 'Ötperces siklás';

  @override
  String get wqTitleSurvivalHard => 'Tízperces siklás';

  @override
  String get wqTitleTournament => 'Versenyek törzsvendége';

  @override
  String get wqTitleDailyEasy => 'Napi szorgalom';

  @override
  String get wqTitleDailyMedium => 'Napi mester';

  @override
  String wqDescScore(Object target) {
    return 'Szerezz $target pontot egy játékban';
  }

  @override
  String wqDescFood(Object target) {
    return 'Egyél meg $target falatot a héten';
  }

  @override
  String wqDescGames(Object target) {
    return 'Játssz $target játékot a héten';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Élj túl $target mp-et egy játékban';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Játssz $target versenyjátékot',
      one: 'Játssz $target versenyjátékot',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Teljesíts $target napi kihívást a héten';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Napi kihívás – $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Heti bajnokság – $week. hét';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Havi nagydíj – $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Küzdj a legmagasabb pontszámért a mai 24 órás kihívásban! A legjobbak érméket és dicsőséget nyernek.';

  @override
  String get tnDescWeekly =>
      'A hét nagy összecsapása! Mérkőzz meg a legjobb játékosokkal óriási jutalmakért.';

  @override
  String get tnDescMonthly =>
      'A hónap legnagyobb versenye! Mutasd meg, hogy te vagy a kígyók igazi mestere.';

  @override
  String tnRewardRank(Object rank) {
    return '$rank. hely';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Érmejutalom: $rank. hely';
  }

  @override
  String get achTitleScore1500 => 'Lendület';

  @override
  String get achDescScore1500 => 'Szerezz 1500 pontot egy játékban';

  @override
  String get achTitleScore3000 => 'Jó széria';

  @override
  String get achDescScore3000 => 'Szerezz 3000 pontot egy játékban';

  @override
  String get achTitleScore7500 => 'Könyörtelen';

  @override
  String get achDescScore7500 => 'Szerezz 7500 pontot egy játékban';

  @override
  String get achTitleScore15000 => 'Csúcsragadozó';

  @override
  String get achDescScore15000 => 'Szerezz 15 000 pontot egy játékban';

  @override
  String get achTitleScore35000 => 'Gépi elme';

  @override
  String get achDescScore35000 => 'Szerezz 35 000 pontot egy játékban';

  @override
  String get achTitleScore75000 => 'Emberfeletti';

  @override
  String get achDescScore75000 => 'Szerezz 75 000 pontot egy játékban';

  @override
  String get achTitleScore250000 => 'Negyedmillió';

  @override
  String get achDescScore250000 => 'Szerezz 250 000 pontot egy játékban';

  @override
  String get achTitleBeyondTime => 'Az időn túl';

  @override
  String get achDescBeyondTime => 'Élj túl 45 percet egy játékban';

  @override
  String get achTitleHourbound => 'Egyórás';

  @override
  String get achDescHourbound => 'Élj túl egy teljes órát egy játékban';

  @override
  String get achTitleSnakeDevotee => 'A kígyó híve';

  @override
  String get achDescSnakeDevotee => 'Játssz 2500 játékot';

  @override
  String get achTitleTenThousandClub => 'Tízezresek klubja';

  @override
  String get achDescTenThousandClub => 'Játssz 10 000 játékot';

  @override
  String get achTitleZenVeteran => 'Zen veterán';

  @override
  String get achDescZenVeteran => 'Fejezz be 100 játékot Zen módban';

  @override
  String get achTitleSpeedVeteran => 'Sebességveterán';

  @override
  String get achDescSpeedVeteran => 'Fejezz be 100 Gyorsasági kihívást';

  @override
  String get achTitleMultifoodVeteran => 'Falatözön-veterán';

  @override
  String get achDescMultifoodVeteran => 'Falatözön: fejezz be 100 játékot';

  @override
  String get achTitleTimeattackVeteran => 'Időfutam-veterán';

  @override
  String get achDescTimeattackVeteran => 'Fejezz be 100 Időfutamot';

  @override
  String get achTitleSurvivalVeteran => 'Túlélő veterán';

  @override
  String get achDescSurvivalVeteran => 'Túlélés: fejezz be 100 játékot';

  @override
  String get achTitlePumInitiate => 'Őrületújonc';

  @override
  String get achDescPumInitiate => 'Erősítő-őrület: fejezz be 10 játékot';

  @override
  String get achTitlePumVeteran => 'Őrületveterán';

  @override
  String get achDescPumVeteran => 'Erősítő-őrület: fejezz be 100 játékot';

  @override
  String get achTitlePerfectInitiate => 'Purista';

  @override
  String get achDescPerfectInitiate => 'Tökéletes játék: fejezz be 10 kört';

  @override
  String get achTitlePerfectVeteran => 'Fegyelem';

  @override
  String get achDescPerfectVeteran => 'Tökéletes játék: fejezz be 100 kört';

  @override
  String get achTitleZen10000 => 'Túlcsorduló zen';

  @override
  String get achDescZen10000 => 'Szerezz 10 000 pontot Zen módban';

  @override
  String get achTitleSpeed5000 => 'Elmosódva';

  @override
  String get achDescSpeed5000 => 'Gyorsasági kihívás: szerezz 5000 pontot';

  @override
  String get achTitleMultifood10000 => 'Végtelen büfé';

  @override
  String get achDescMultifood10000 => 'Falatözön: szerezz 10 000 pontot';

  @override
  String get achTitleTimeattack5000 => 'Harc az idővel';

  @override
  String get achDescTimeattack5000 => 'Időfutam: szerezz 5000 pontot';

  @override
  String get achTitlePum2000 => 'Feltöltve';

  @override
  String get achDescPum2000 => 'Erősítő-őrület: szerezz 2000 pontot';

  @override
  String get achTitlePerfect1000 => 'Hibátlan kör';

  @override
  String get achDescPerfect1000 => 'Tökéletes játék: szerezz 1000 pontot';

  @override
  String get achTitleComboSingularity => 'Kombószingularitás';

  @override
  String get achDescComboSingularity => 'Érj el 200-as kombót egy játékban';

  @override
  String get achTitleWorldSerpent => 'Világkígyó';

  @override
  String get achDescWorldSerpent => 'Növeld a kígyót 750 hosszúra';

  @override
  String get achTitleLightspeed => 'Fénysebesség';

  @override
  String get achDescLightspeed => 'Érd el a 30. szintet egy játékon belül';

  @override
  String get achTitlePowerOverwhelming => 'Elsöprő erő';

  @override
  String get achDescPowerOverwhelming => 'Szedj fel összesen 5000 erősítőt';

  @override
  String get achTitleGreedIsGood => 'A kapzsiság jó';

  @override
  String get achDescGreedIsGood => 'Szedj fel 25 Pontszorzó erősítőt';

  @override
  String get achTitleTimeBender => 'Időhajlító';

  @override
  String get achDescTimeBender => 'Szedj fel 25 Lassítás erősítőt';

  @override
  String get achTitleGastronome => 'Gasztronóm';

  @override
  String get achDescGastronome => 'Egyél meg összesen 100 000 falatot';

  @override
  String get achTitleLivingLegend => 'Élő legenda';

  @override
  String get achDescLivingLegend => 'Gyűjts összesen 50 000 000 pontot';

  @override
  String get achTitlePerpetualMotion => 'Örökmozgó';

  @override
  String get achDescPerpetualMotion => '50 játékos sorozat (egyenként 30+ mp)';

  @override
  String get achTitleImmaculate => 'Makulátlan';

  @override
  String get achDescImmaculate => 'Játssz 100 tökéletes játékot';

  @override
  String get achTitleFortnightFaithful => 'Kéthetes hűség';

  @override
  String get achDescFortnightFaithful => 'Játssz 14 egymást követő napon';

  @override
  String get achTitleSteadySnake => 'Megbízható kígyó';

  @override
  String get achDescSteadySnake => 'Élj túl 30+ másodpercet 100 játékban';

  @override
  String get achTitleMarathonMonth => 'Maratoni szellem';

  @override
  String get achDescMarathonMonth => 'Élj túl 30+ másodpercet 1000 játékban';

  @override
  String get achTitleLunchtimeLegend => 'Ebédszünet hőse';

  @override
  String get achDescLunchtimeLegend =>
      'Fejezz be egy játékot dél és 14 óra között';

  @override
  String get achTitleVersusFirstWin => 'Megrendült rivális';

  @override
  String get achDescVersusFirstWin => 'Nyerd meg az első Párbajod';

  @override
  String get achTitleVersusWins10 => 'Rutinos párbajozó';

  @override
  String get achDescVersusWins10 => 'Nyerj meg 10 Párbajt';

  @override
  String get achTitleVersusWins50 => 'Az aréna bajnoka';

  @override
  String get achDescVersusWins50 => 'Nyerj meg 50 Párbajt';

  @override
  String get achTitleVersusHouse5 => 'Házi vendég';

  @override
  String get achDescVersusHouse5 => 'Győzd le a házi kígyót 5-ször';

  @override
  String get achTitleVersusBeatExpert => 'Házirend';

  @override
  String get achDescVersusBeatExpert => 'Győzd le a teljes erejű házi kígyót';

  @override
  String get achTitleVersusHumanWin => 'Méltó ellenfél';

  @override
  String get achDescVersusHumanWin => 'Győzz le egy igazi játékost Párbajban';

  @override
  String get achTitleVersusBlowout => 'Kiütés';

  @override
  String get achDescVersusBlowout =>
      'Nyerj meg egy Párbajt legalább 50 pont előnnyel';

  @override
  String get achTitleCloseCall => 'Hajszál híján';

  @override
  String get achDescCloseCall =>
      'Fordulj el az ütközés elől az utolsó pillanatban';

  @override
  String get achTitleCloseCall25 => 'Macskareflex';

  @override
  String get achDescCloseCall25 =>
      'Kerülj el 25 ütközést az utolsó pillanatban';

  @override
  String get achTitleCloseCall100 => 'Kilenc élet';

  @override
  String get achDescCloseCall100 =>
      'Kerülj el 100 ütközést az utolsó pillanatban';

  @override
  String get achTitleDoubleEscape => 'Dupla menekülés';

  @override
  String get achDescDoubleEscape =>
      'Kerülj el 2 ütközést az utolsó pillanatban egy játékban';

  @override
  String get achTitleThemeCollector3 => 'Lakberendező';

  @override
  String get achDescThemeCollector3 => 'Legyen 3 prémium témád';

  @override
  String get achTitleThemeCollector6 => 'Galériatulajdonos';

  @override
  String get achDescThemeCollector6 => 'Legyen 6 prémium témád';

  @override
  String get achTitleDressedUp => 'Kiöltözve';

  @override
  String get achDescDressedUp =>
      'Fejezz be egy játékot egyedi kinézettel és csóvával';

  @override
  String get achTitleSeasonalStyle => 'Szezonális stílus';

  @override
  String get achDescSeasonalStyle =>
      'Fejezz be egy játékot limitált idejű témával';

  @override
  String get achTitleSeasonTier10 => 'Szezonmászó';

  @override
  String get achDescSeasonTier10 => 'Érd el a szezon 10. fokát';

  @override
  String get achTitleSeasonTier30 => 'A szezon csúcsa';

  @override
  String get achDescSeasonTier30 => 'Érd el a szezon 30. fokát';

  @override
  String get achTitleQuestSweep => 'Mind megvan';

  @override
  String get achDescQuestSweep => 'Teljesítsd egy hét összes heti küldetését';

  @override
  String get achTitleChristmasRun => 'Hószünet';

  @override
  String get achDescChristmasRun => 'Fejezz be egy játékot karácsony napján';

  @override
  String get achTitleNewYearRun => 'Tiszta lap';

  @override
  String get achDescNewYearRun => 'Fejezz be egy játékot újév napján';

  @override
  String get legalNoticePrefix => 'A játékkal elfogadod: ';

  @override
  String get legalNoticeAnd => ' és ';

  @override
  String get dayOneReminderTitle => 'Hiányzol a kígyódnak 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'A rekordod $score pont. Meg tudod dönteni?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Egy gyors kör? Vár az első rekordod.';

  @override
  String get rvAteFoodUnknown => '🍎 Megevett falat';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Felszedett erősítő';

  @override
  String get boardTall => 'Magas';

  @override
  String get boardTallDesc =>
      'Kitölti a telefon képernyőjét – több hely a sikláshoz';

  @override
  String get boardTallPlus => 'Magas plusz';

  @override
  String get boardTallPlusDesc => 'Nagyobb, telefon alakú aréna';

  @override
  String get mpErrReadyTimeout =>
      'A meccs nem indult el – nem volt mindenki kész. Koppints az ELLENFELET KEREK gombra az újabb próbához.';

  @override
  String get mpErrHostDidNotStart =>
      'A házigazda nem indította el a meccset. Koppints újra az ELLENFELET KEREK gombra.';

  @override
  String get mpErrNoResult =>
      'A meccs véget ért, de az eredmény nem érkezett meg erre a készülékre.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Készen állsz? · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Várunk, hogy az ellenfeled is kész legyen…';

  @override
  String get gameDirectionalPad => 'Iránygombok';

  @override
  String get gamePauseGame => 'Szünet';

  @override
  String get gameResumeGame => 'Játék folytatása';

  @override
  String get gameLeaveMatch => 'Kilépés a meccsből';

  @override
  String get gameSteerUp => 'Irány felfelé';

  @override
  String get gameSteerDown => 'Irány lefelé';

  @override
  String get gameSteerLeft => 'Irány balra';

  @override
  String get gameSteerRight => 'Irány jobbra';

  @override
  String get mpTurnBlocked => 'Nem lehet';

  @override
  String get insHudPause => 'Szünet gomb';

  @override
  String get insHudPauseDesc =>
      'Szünet vagy folytatás – a játékképernyő jobb felső sarkában';

  @override
  String get insDpad => 'D-pad a képernyőn';

  @override
  String get insDpadDesc => 'Négy nyílgomb, irányonként egy';

  @override
  String get insControlsNote =>
      'Az irányítást és a méretét a Beállítások → Irányítás alatt, vagy kör közben a szünet menüben választhatod ki.';

  @override
  String get insVersus => 'Párbaj';

  @override
  String get insVersusOnline => 'Online 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Classic szabályok, két kígyó, egy pálya, valós időben';

  @override
  String get insVersusQuick => 'Gyors meccs';

  @override
  String get insVersusQuickDesc => 'Automatikusan keres neked ellenfelet';

  @override
  String get insVersusRoom => 'Privát szoba';

  @override
  String get insVersusRoomDesc =>
      'Nyiss szobát, és oszd meg a kódot, vagy lépj be egy barátodéba';

  @override
  String get homeVersusCta => 'PÁRBAJ';

  @override
  String get homeVersusSubtitle =>
      '1v1 Classic · Gyors meccs vagy hívd meg egy barátod';

  @override
  String get hwVersusTitle => 'Játssz más ellen';

  @override
  String get hwVersusMsg =>
      'A Párbaj online 1v1 Classic játék. A Gyors meccs ellenfelet keres neked, vagy nyiss privát szobát, és hívd meg egy barátodat.';

  @override
  String get hwHelpTitle => 'Valami még?';

  @override
  String get hwHelpMsg =>
      'Beállítások, trófeák, ismétlések, versenyek, barátok és a szabályok: mind e mögött a fogaskerék mögött van.';

  @override
  String get insOnPhone => 'Ezen a készüléken';

  @override
  String get insOnKeyboard => 'Billentyűzeten';

  @override
  String get insSwipe => 'Húzás';

  @override
  String get insSwipeDesc =>
      'Húzz bárhol a képernyőn: fel, le, balra vagy jobbra';

  @override
  String get insFoodNote =>
      'A falatok véletlenszerűen jelennek meg. Minél ritkább, annál többet ér.';

  @override
  String get insGoldenApple => 'Aranyalma';

  @override
  String get insGoldenAppleDesc => '100 pont · pár másodperc, és eltűnik';

  @override
  String get insDietBerry => 'Diétás bogyó';

  @override
  String get insDietBerryDesc => '5 pont · 3-mal rövidebb leszel';

  @override
  String get rvAteGoldenApple => '✨ Aranyalma!';

  @override
  String get rvAteDietBerry => '🫐 Diétás bogyó: −3 hossz';

  @override
  String get insCombos => 'KOMBÓK';

  @override
  String get insCombosBody =>
      'Egyél folyamatosan, és épül a kombó: 5 falat egymás után ×1,5, 10 falat ×2, 20 falat ×3 pontot ér. Hat másodperc falat nélkül lenullázza (Zen módban soha).';

  @override
  String get insPowerUps => 'ERŐSÍTŐK';

  @override
  String get insPowerUpsBody =>
      'Időnként megjelenik egy a pályán. Menj át rajta, és azonnal működik.';

  @override
  String get insModes => 'JÁTÉKMÓDOK';

  @override
  String get insModesNote =>
      'Mind ingyenes. A kezdőképernyőn a ◀ ▶ gombokkal válthatsz módot.';

  @override
  String get settingsSectionYourGame => 'A JÁTÉKOD';

  @override
  String get settingsStatisticsSubtitle => 'Minden eddigi köröd, összesítve';

  @override
  String get settingsReplaysSubtitle => 'Nézd vissza a mentett köreidet';

  @override
  String get updateAvailableTitle => 'Frissítés érhető el';

  @override
  String updateAvailableBody(String version) {
    return 'Az App Store-ban már elérhető a Snake Classic $version. Frissíts a legújabb funkciókért és javításokért.';
  }

  @override
  String get updateRequiredTitle => 'Frissítés szükséges';

  @override
  String get updateRequiredBody =>
      'A Snake Classic ezen verzióját már nem támogatjuk. A további játékhoz frissíts az App Store-ban.';

  @override
  String get updateActionUpdate => 'Frissítés';

  @override
  String get updateActionLater => 'Később';

  @override
  String get updateOpenStoreFailed => 'Nem sikerült megnyitni az App Store-t';

  @override
  String get updateRequiredBodyPlay =>
      'A Snake Classic ezen verzióját már nem támogatjuk. A további játékhoz frissíts a Google Playen.';

  @override
  String get updateOpenPlayFailed => 'Nem sikerült megnyitni a Google Playt';

  @override
  String get lbHomeHint =>
      'MENJ BELE EGY BLOKKBA. VAGY KOPPINTS. NEM ÍTÉLÜNK EL.';

  @override
  String get lbDailyAllFed => 'MIND JÓLLAKOTT. VÁRUNK HOLNAP.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MÓD $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'A REKORDOD';

  @override
  String get lbPlay => 'JÁTÉK';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'PÁRBAJ';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · értékszám $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'NAPI $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'új: $time múlva · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SZEZON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'még $days nap',
      one: 'még $days nap',
    );
    return '$tier. fok · $_temp0';
  }

  @override
  String get lbHomeRanks => 'RANGLISTA';

  @override
  String lbHomeRanksSub(String rank) {
    return '$rank. hely · felfelé';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Legjobb kör: $score';
  }

  @override
  String get lbHomeStore => 'BOLT';

  @override
  String get lbHomeStoreSub => 'Kinézetek, témák, csóvák';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENÜ';

  @override
  String get lbTipLabel => 'TIPP';

  @override
  String get lbTip1 => 'A fal nem mozdul. Te igen.';

  @override
  String get lbTip2 => 'A kombó 6 másodperc után elszáll. Rágj tovább.';

  @override
  String get lbTip3 => 'Zen módban nincs fal. Te viszont ott vagy.';

  @override
  String get lbTip4 => 'A Könnyű körök nem kerülnek ranglistára. Semmi gáz.';

  @override
  String get lbTip5 =>
      'A bónusz falat 25-öt ér. A különleges 50-et. A mohóság ingyen van.';

  @override
  String get lbTip6 => 'Húzz időben. A kígyó nem bírja a hirtelent.';

  @override
  String get lbTip7 =>
      'Tökéletes játék: soha ne lépj kétszer ugyanoda. Sok sikert.';

  @override
  String get lbTip8 => 'A Pro játékosok ingyen élednek újra. Csak mondjuk.';

  @override
  String lbSplashStatus(String pct) {
    return 'ALMÁK MELEGÍTÉSE… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · EGY KÍGYÓNAK SEM ESETT BAJA';
  }

  @override
  String get lbSetupTitle => 'ELŐKÉSZÜLET';

  @override
  String get lbSetupSubtitle => 'Válassz mérget. Minden mód ingyenes. Örökre.';

  @override
  String get lbSetupMode => 'MÓD';

  @override
  String lbSetupModesAside(String count) {
    return '$count MÓD · 0 FIZETŐFAL';
  }

  @override
  String get lbSetupBoard => 'PÁLYA';

  @override
  String get lbSetupDifficulty => 'NEHÉZSÉG';

  @override
  String get lbSetupLoadout => 'FELSZERELÉS';

  @override
  String get lbSetupGet => 'SZERZEK';

  @override
  String get lbBoardTall => 'MAGAS';

  @override
  String get lbModeLineClassic => 'A falak harapnak.';

  @override
  String get lbModeLineZen => 'Nincs fal. Csak nyugi.';

  @override
  String get lbModeLineSpeed => 'Gyors. Aztán gyorsabb.';

  @override
  String get lbModeLineMultiFood => 'Nyitva a büfé.';

  @override
  String get lbModeLineSurvival => '3 élet. Oszd be jól.';

  @override
  String get lbModeLineTimeAttack => '3 perc. Edd meg mindet.';

  @override
  String get lbModeLinePowerUp => 'Erősítők. Rengeteg.';

  @override
  String get lbModeLinePerfect => 'Soha kétszer ugyanoda.';

  @override
  String get lbDiffEasyLine => 'gyakorlás · nincs ranglista';

  @override
  String get lbDiffNormalLine => 'a klasszikus tempó';

  @override
  String get lbDiffHardLine => 'menőzőknek';

  @override
  String lbComboWarm(String mult) {
    return '×$mult MELEG';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult FORRÓ · EGYÉL TOVÁBB';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult LÁNGOLSZ';
  }

  @override
  String get lbComboDecay => 'EGYÉL VALAMIT. MOST.';

  @override
  String get lbComboBroken => 'elszállt a kombó. van ilyen.';

  @override
  String lbLevelUp(String level) {
    return 'LV $level · MÁR GYORSABB';
  }

  @override
  String lbLevelShort(String level) {
    return 'LV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'SEBEZHETETLEN · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'a fal most inkább csak javaslat';

  @override
  String lbPowerSpeed(String secs) {
    return 'GYORS · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'kapaszkodj';

  @override
  String lbPowerSlow(String secs) {
    return 'LASSÍTÁS · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'élvezd ki';

  @override
  String lbPowerScore(String secs) {
    return '2× PONT · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MÁGNES · ${secs}s';
  }

  @override
  String get lbRewindReady => 'VISSZATEKERÉS OK';

  @override
  String perkLevelReached(int level) {
    return 'Elért szint: $level';
  }

  @override
  String get perkPickTitle => 'VÁLASSZ EGYET';

  @override
  String get perkShield => 'Második esély';

  @override
  String get perkShieldDesc =>
      'A következő ütközéskor inkább 2 másodperccel visszaugrasz';

  @override
  String get perkSlow => 'Lassítás';

  @override
  String get perkSlowDesc => 'Lassítás 20 másodpercig';

  @override
  String get perkDouble => 'Dupla pont';

  @override
  String get perkDoubleDesc => '2× pont 20 másodpercig';

  @override
  String get perkMagnetDesc =>
      '20 másodpercig a szádba húzza a közeli falatokat';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name LEJÁR · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 MÁSODPERC. PÁNIKOLJ FELELŐSEN.';

  @override
  String lbLifeLost(String left) {
    return '1 ÉLET ELMENT · MARADT: $left';
  }

  @override
  String lbHudLen(String len) {
    return 'HOSSZ $len';
  }

  @override
  String get lbScoreLabel => 'PONT';

  @override
  String get lbTurnLeft => 'BALRA';

  @override
  String get lbTurnRight => 'JOBBRA';

  @override
  String get lbSwipeToSteer => 'HÚZZ A FORDULÁSHOZ';

  @override
  String get lbPauseTitle => 'SZÜNET';

  @override
  String get lbPauseLine => 'Az alma megvár. Valószínűleg.';

  @override
  String get lbResume => 'FOLYTATÁS';

  @override
  String get lbResumeSub => '3 · 2 · 1, ÉS INDULÁS';

  @override
  String get lbRestart => 'ÚJRAKEZDÉS';

  @override
  String get lbRestartSub => 'ugyanez a mód';

  @override
  String get lbPauseSettings => 'BEÁLLÍTÁSOK';

  @override
  String get lbPauseSettingsSub => 'irányítás · hang';

  @override
  String get lbQuit => 'KI A MENÜBE';

  @override
  String get lbQuitSub => 'a kör itt véget ér';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'EDDIG · $score PONT · HOSSZ $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'BUMM!';

  @override
  String lbCrashWall1(String len) {
    return 'Megcsókoltad a falat. Hosszod: $len.';
  }

  @override
  String get lbCrashWall2 => 'A fal volt ott előbb.';

  @override
  String get lbCrashWall3 => 'A falak ősidők óta veretlenek.';

  @override
  String get lbCrashWallScore => 'A FAL: 1 · TE: 0';

  @override
  String get lbCrashSelfTitle => 'AÚ!';

  @override
  String get lbCrashSelf1 => 'Megharaptad magad. De miért?';

  @override
  String get lbCrashSelf2 => 'A farkad ezek szerint finom.';

  @override
  String get lbCrashSelf3 => 'Önfalatozás észlelve.';

  @override
  String get lbCrashTimeTitle => 'LEJÁRT!';

  @override
  String get lbCrashTime1 => 'Elfogyott az idő. Az almák megszöktek.';

  @override
  String lbCrashTime2(String food) {
    return 'Három perc, $food alma. Le a kalappal.';
  }

  @override
  String get lbCrashStepTitle => 'RÁLÉPTÉL.';

  @override
  String get lbCrashStep1 =>
      'A saját nyomodba léptél. A Tökéletes játék nem bocsát meg.';

  @override
  String get lbCrashQuitTitle => 'FELADTAD.';

  @override
  String get lbCrashQuit1 =>
      'Te vetettél véget a körnek. Mi nem láttunk semmit.';

  @override
  String get lbCrashGeneric => 'Vége a játéknak.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'MÁSODIK ESÉLY?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Megmarad a hosszod ($len) és a pontjaid ($score).';
  }

  @override
  String get lbReviveWatch => 'NÉZZ REKLÁMOT · INGYEN';

  @override
  String lbRevivePay(String cost) {
    return 'FIZETEK $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'van $coins';
  }

  @override
  String get lbReviveDecline => 'NEM, MUTASD A PONTOKAT';

  @override
  String get lbRevivePro => '+1 ÉLET · INGYEN A PRO RÉSZE';

  @override
  String get lbReviveProHint =>
      'A Pro játékosok ingyen élednek újra. Csak mondjuk.';

  @override
  String get lbGoBest => 'REKORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'majdnem. (nem igazán.)';

  @override
  String get lbGoNewBest => 'ÚJ REKORD!';

  @override
  String get lbGoNewBestLine => 'Ezt keretezd be.';

  @override
  String lbGoRun(String run) {
    return '$run. KÖR';
  }

  @override
  String get lbGoChartTitle => 'A KÖRÖD KITEKEREDVE';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food FALAT · CSÚCS ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 OSZLOP = 1 FALAT · MAGASABB = FINOMABB';

  @override
  String get lbGoNoBites =>
      'Ebben a körben nem ettél. A grafikon az első harapással indul.';

  @override
  String get lbAgain => 'ÚJRA';

  @override
  String get lbGoContinue => 'TOVÁBB';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ vagy reklám · hossz marad: $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'Pro: ingyen · hossz marad: $len';
  }

  @override
  String get lbGoRevive => '+1 ÉLET';

  @override
  String get lbGoReviveWatchAd => 'REKLÁMMAL';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'v. $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'INGYEN · PRO';

  @override
  String get lbGoReviveTimedOut => 'LEJÁRT';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ A TIÉD';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready napi kész · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'még nincs mit átvenni · játssz tovább';

  @override
  String get lbClaim => 'ÁTVESZEM';

  @override
  String get lbGoDoubleCoins => '2× ÉRME · REKLÁM';

  @override
  String get lbGoWatchReplay => 'ISMÉTLÉS';

  @override
  String get lbHome => 'FŐOLDAL';

  @override
  String get lbDailyTitle => 'NAPI';

  @override
  String get lbDailySubtitle => 'Napi három nasi. Orvosi javaslatra.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done/$total KÉSZ';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'sorozat: $days nap',
      one: 'sorozat: $days nap',
    );
    return '$_temp0 · új: $time múlva';
  }

  @override
  String lbResetsIn(String time) {
    return 'új: $time múlva';
  }

  @override
  String get lbClaimAll => 'MIND ÁTVESZEM';

  @override
  String get lbClaimAllDouble => 'MIND ÁTVESZEM ×2';

  @override
  String get lbClaimAllDoubleLine => 'egy rövid reklám, dupla zsákmány';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'HETI KÜLDETÉSEK · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'vasárnap jön a nagy zsákmány';

  @override
  String get lbWeeklyTitle => 'HETI';

  @override
  String get lbWeeklySubtitle => 'Nagyobb falatok. Hét napod van rájuk.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'JÁTÉK: $mode';
  }

  @override
  String get lbTrophiesTitle => 'TRÓFEÁK';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked / $total. A többi $locked rosszallóan néz rád.';
  }

  @override
  String get lbFilterAll => 'MIND';

  @override
  String lbFilterUnlocked(String count) {
    return 'MEGVAN $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'ZÁROLT $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% KÉSZ · $claimed ÁTVÉVE · $waiting VÁR';
  }

  @override
  String get lbClaimed => 'ÁTVÉVE';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'SZEZON';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'még $days nap',
      one: 'még $days nap',
    );
    return '$season · $_temp0. Használd ki.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · vége a szezonnak. Jön az új.';
  }

  @override
  String get lbTier => 'FOK';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PRO SÁV';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP · KÖVETKEZŐ FOK: $tier.';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'KÖVETKEZŐ · $tier. FOK · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Még $n fok. Egyél gyorsabban.',
      one: 'Még $n fok. Egyél gyorsabban.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n FOK',
      one: '$n FOK',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · REKLÁMÉRT';
  }

  @override
  String get lbYouAreHere => 'ITT TARTASZ';

  @override
  String get lbFree => 'INGYENES';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'RANGLISTA';

  @override
  String get lbRanksSubtitle => 'A legjobb köröd számít. Semmi nyomás.';

  @override
  String get lbTabGlobal => 'GLOBÁL';

  @override
  String get lbTabWeekly => 'HETI';

  @override
  String get lbTabFriends => 'BARÁTOK';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '$rank. · TE · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'TE · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$leader vezet $gap ponttal. Nasizz jobban.';
  }

  @override
  String get lbRanksLeader => 'Te vagy az 1. Mindenki téged üldöz.';

  @override
  String get lbRanksEasyOnly =>
      'A Könnyű körök nem számítanak. A Normál már vár.';

  @override
  String get lbRanksOffline => 'A ranglistához net kell. A kígyódhoz nem.';

  @override
  String get lbRanksEmpty => 'Még nincs itt senki. Legyél te az első.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kör',
      one: '$n kör',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'A kígyód számokban.';

  @override
  String get lbFunFact => 'TUDTAD?';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies pite',
      one: '$pies pite',
    );
    return '$apples megevett alma. Ez nagyjából $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes perc',
      one: '$minutes perc',
    );
    return '$_temp0 siklás. Igyál vizet.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups erősítő',
      one: '$powerups erősítő',
    );
    return '$_temp0 felszedve. Kapzsi, imádjuk.';
  }

  @override
  String get lbSynced => 'HALADÁS MENTVE';

  @override
  String get lbSyncedLine => 'Offline? Játssz nyugodtan. Később bepótoljuk.';

  @override
  String get lbSyncPending => 'SZINKRONRA VÁR';

  @override
  String get lbGuest => 'VENDÉGKÉNT JÁTSZOL';

  @override
  String get lbGuestLine =>
      'Csatolj egy fiókot, hogy örökre meglegyen ez a kígyó.';

  @override
  String lbSignedInWith(String provider) {
    return 'BELÉPVE · $provider';
  }

  @override
  String get lbStatBest => 'REKORD';

  @override
  String get lbStatGames => 'JÁTÉK';

  @override
  String get lbStatPlayTime => 'JÁTÉKIDŐ';

  @override
  String get lbStatAverage => 'ÁTLAG';

  @override
  String get lbStatFood => 'MEGEVETT';

  @override
  String get lbStatPowerups => 'ERŐSÍTŐK';

  @override
  String get lbStats => 'STATISZTIKA';

  @override
  String get lbReplays => 'ISMÉTLÉSEK';

  @override
  String get lbFriends => 'BARÁTOK';

  @override
  String get lbTrophies => 'TRÓFEÁK';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'BOLT';

  @override
  String get lbStoreSubPro => 'Semmi reklám. Minden cucc. Te döntesz.';

  @override
  String get lbStoreSubCoins => 'Érmék türelmetleneknek.';

  @override
  String get lbStoreSubThemes => 'Új pálya, ugyanazok a rossz szokások.';

  @override
  String get lbStoreSubSkins => 'Ugyanaz a kígyó. Sokkal menőbben.';

  @override
  String get lbStoreSubTrails => 'Hagyj nyomot.';

  @override
  String get lbStoreSubPowerups => 'Apró csalások. Teljesen legálisan.';

  @override
  String get lbSnakeCoins => 'KÍGYÓÉRMÉK';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ INGYEN';
  }

  @override
  String get lbFreeCoinsLine => 'nézz egy rövid reklámot';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Nincs reklám. Egy se. Soha.';

  @override
  String get lbProPerkRevive => 'Minden körben egy ingyen újraéledés';

  @override
  String lbProPerkThemes(String count) {
    return '$count festett világ, mindben játszhatsz';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Bármelyik kinézet ($skins) és csóva ($trails) a tiéd';
  }

  @override
  String get lbProPerkCoins => 'Kétszer gyorsabban eléred a bolti érmecélokat';

  @override
  String get lbMonthly => 'HAVI';

  @override
  String get lbYearly => 'ÉVES';

  @override
  String get lbPerMonth => 'havonta';

  @override
  String get lbGoPro => 'LEGYÉL PRO';

  @override
  String get lbProActive => 'PRO AKTÍV';

  @override
  String get lbProActiveLine => 'Kösz, hogy támogatod a kígyót.';

  @override
  String get lbStoreFooter =>
      'Az árak az alkalmazásáruházadból jönnek. Bármikor lemondhatod.';

  @override
  String get lbRestorePurchases => 'VÉTELEK VISSZAÁLLÍTÁSA';

  @override
  String get lbRestoreAccountHint =>
      'Több fiókod van? A vásárlás annál a fióknál marad, amelyikkel vetted. A visszaállításhoz azzal lépj be.';

  @override
  String get settingsRestoreSubtitle =>
      'Azzal a fiókkal lépj be, amelyikkel vásároltál';

  @override
  String get purchaseOtherAccountTitle => 'Másik fiókkal vásároltad';

  @override
  String get purchaseOtherAccountBody =>
      'Ezt a vásárlást egy másik Snake Classic-fiókba bejelentkezve végezted, és annál a fióknál marad. Ha több fiókod van, azzal lépj be, amelyikkel vetted.';

  @override
  String lbBuyPrice(String price) {
    return 'VÉTEL · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'VÉTEL · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'vagy a Pro része';

  @override
  String get lbEquipped => 'AKTÍV';

  @override
  String get lbEquip => 'FELVESZ';

  @override
  String get lbSkinTagGolden => 'Gazdag. Híres. Kicsit beképzelt.';

  @override
  String get lbSkinTagFire => 'Éget, ha hozzáérsz.';

  @override
  String get lbSkinTagIce => 'Nyomás alatt is hűvös.';

  @override
  String get lbSkinTagElectric => 'Sokkolóan gyors.';

  @override
  String get lbSkinTagRainbow => 'Mindegyik szín. Egyszerre.';

  @override
  String get lbSkinTagNeon => 'Az űrből is látszik.';

  @override
  String get lbSkinTagShadow => 'Most még látod.';

  @override
  String get lbSkinTagGalaxy => 'Egy világ van benne.';

  @override
  String get lbSkinTagCrystal => 'Óvatosan, törékeny.';

  @override
  String get lbSkinTagCosmic => 'Univerzum méretű energia.';

  @override
  String get lbSkinTagDragon => 'Jogilag nem sárkány.';

  @override
  String get lbSettingsTitle => 'BEÁLLÍTÁSOK';

  @override
  String get lbSettingsSubtitle => 'Állítgasd, amíg jó nem lesz.';

  @override
  String get lbControls => 'IRÁNYÍTÁS';

  @override
  String get lbCtrlSwipe => 'HÚZÁS';

  @override
  String get lbCtrlSwipeSub => 'bárhol';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 nyíl';

  @override
  String get lbCtrlTurn => 'FORDULÓ';

  @override
  String get lbCtrlTurnSub => 'bal · jobb';

  @override
  String get lbCtrlStick => 'JOYSTICK';

  @override
  String get lbCtrlStickSub => 'lebegő';

  @override
  String get lbCtrlTagSwipe => 'Alap';

  @override
  String get lbCtrlTagDpad => 'Pontos';

  @override
  String get lbCtrlTagTurn => 'Laza';

  @override
  String get lbCtrlTagStick => 'A készítő kedvence';

  @override
  String get gameJoystickHintDetail => 'Csúsztasd fel, le, balra vagy jobbra';

  @override
  String get lbGameplay => 'JÁTÉKMENET';

  @override
  String get lbMode => 'MÓD';

  @override
  String get lbBoard => 'PÁLYA';

  @override
  String get lbDifficulty => 'NEHÉZSÉG';

  @override
  String get lbCrashReplay => 'ÜTKÖZÉS VISSZANÉZÉSE';

  @override
  String get lbCrashReplaySub => 'meddig dörgöljük az orrod alá';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'MAGAS KÉPFRISSÍTÉS';

  @override
  String get settingsHighRefreshUnavailable => 'ezen a képernyőn nem elérhető';

  @override
  String get lbTheme => 'TÉMA';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free INGYENES · $premium PRÉMIUM';
  }

  @override
  String get lbSoundFeel => 'HANG ÉS ÉRZET';

  @override
  String get lbSoundFx => 'HANGHATÁSOK';

  @override
  String get lbSoundFxSub => 'ropogós, ahogy kell';

  @override
  String get lbMusic => 'ZENE';

  @override
  String get lbHaptics => 'REZGÉS';

  @override
  String get lbHapticsSub => 'pici rezgés minden falatnál';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'sima, mint a vaj (ha a telefonod is az)';

  @override
  String get lbReplayTutorial => 'BEMUTATÓ ÚJRA';

  @override
  String get lbPrivacy => 'ADATVÉDELEM';

  @override
  String get lbVersusTitle => 'PÁRBAJ';

  @override
  String get lbVersusSubtitle => 'Igazi emberek. Igazi kígyók. Igazi balhé.';

  @override
  String get lbWins => 'GYŐZELEM';

  @override
  String get lbLosses => 'VERESÉG';

  @override
  String get lbDraws => 'EGÁL';

  @override
  String get lbRating => 'ÉRTÉK';

  @override
  String get lbQuickMatch => 'GYORS MECCS';

  @override
  String get lbQuickMatchLine =>
      '1v1 Classic. Másodpercek alatt találunk ellenfelet.';

  @override
  String get lbFindMatch => 'ELLENFELET KEREK';

  @override
  String lbSearching(String secs) {
    return 'RIVÁLIS SZIMATOLÁSA… ${secs}s';
  }

  @override
  String get lbCancel => 'MÉGSE';

  @override
  String get lbGotCode => 'VAN KÓDOD?';

  @override
  String get lbGotCodeLine =>
      'Hat betű. Kis- vagy nagybetű mindegy. A barátság talán nem.';

  @override
  String get lbCreateRoom => 'SZOBA NYITÁSA';

  @override
  String get lbCreateRoomLine => 'Hívj meg egy barátot. Vagy egy riválist.';

  @override
  String get lbHouseSnake =>
      'Nincs online bátor ellenfél? 15 mp után beszáll a házi kígyó. Ő nem szólogat be.';

  @override
  String get lbTournamentsLive => 'VERSENYEK · ÉLŐ';

  @override
  String get lbTournamentsLine => 'Bronz ingyen · Ezüst és Arany nevezéssel';

  @override
  String get lbRoomTitle => 'SZOBA';

  @override
  String get lbRoomSubtitle => 'Oszd meg a kódot. Várj idegesen.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'JÁTÉKOS $count/$max';
  }

  @override
  String get lbYou => 'TE';

  @override
  String get lbRival => 'RIVÁLIS';

  @override
  String get lbWaitingYou => 'VÁRUNK · koppints a KÉSZ-re, hős';

  @override
  String get lbWaiting => 'VÁRAKOZIK';

  @override
  String get lbReadyThem => 'KÉSZ · fenyegetően nyújt';

  @override
  String get lbReadyYou => 'KÉSZ · acélidegek';

  @override
  String get lbReadyCheck => 'KÉSZEN ÁLLSZ?';

  @override
  String get lbReady => 'KÉSZ';

  @override
  String get lbLeaveRoom => 'KI A SZOBÁBÓL';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'ÉLŐ';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival $gap ponttal vezet. Pimaszság.';
  }

  @override
  String lbMatchAhead(String gap) {
    return '$gap ponttal vezetsz. Ne bízd el magad.';
  }

  @override
  String get lbMatchTied => 'Hajszálra egál. Egyél valamit.';

  @override
  String get lbVictory => 'GYŐZELEM';

  @override
  String lbVictoryLine(String rival) {
    return 'Legyőzött kígyó: $rival.';
  }

  @override
  String get lbDefeat => 'VERESÉG';

  @override
  String lbDefeatLine(String rival) {
    return 'Most nyert: $rival.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Mindkét kígyó ütközött. Az ellenfél pontszáma döntött.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival most elviselhetetlen lesz.';
  }

  @override
  String get lbDraw => 'EGÁL';

  @override
  String get lbDrawLine => 'Tökéletes egyensúly. Visszavágó?';

  @override
  String get lbVersusFooterVictory =>
      'Minden győzelem csak egy címvédés, ami még hátravan.';

  @override
  String get lbVersusFooterDraw =>
      'Minden döntetlen csak egy döntő kör, ami még hátravan.';

  @override
  String get lbVersusFooterDefeat =>
      'Minden vereség csak egy visszavágó, ami még hátravan.';

  @override
  String get lbFinal => 'VÉGE';

  @override
  String get lbMatchOver => 'Vége a meccsnek.';

  @override
  String get lbLength => 'HOSSZ';

  @override
  String get lbSurvived => 'TÚLÉLT IDŐ';

  @override
  String get lbRematch => 'ÚJ MECCS';

  @override
  String get lbBackToLobby => 'VISSZA A LOBBIBA';

  @override
  String get lbAdBreak => 'REKLÁMSZÜNET';

  @override
  String lbAdBreakLine(String coins) {
    return 'Most reklám jön. Végignézed $coins érméért?';
  }

  @override
  String get lbAdBreakLine2 => 'Vagy nézz egy rövidet, érme nélkül.';

  @override
  String lbAdStartsIn(String secs) {
    return 'INDUL: $secs · VAGY VÁLASZD A RÖVIDET';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢, HA VÉGET ÉR';
  }

  @override
  String get lbWatchNow => 'MEGNÉZEM';

  @override
  String get lbShortAd => 'RÖVID REKLÁM';

  @override
  String get lbAdBackHint => 'A vissza mozdulat is a rövid reklámot választja.';

  @override
  String get lbAdStarting => 'INDUL A REKLÁM…';

  @override
  String get lbNoAdNow => 'Most nincs reklám. Próbáld újra kicsit később.';

  @override
  String get lbServerDown =>
      'A szervereink lefejelték a falat. A haladásod biztonságban van ezen a telefonon.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · igazi riválisok';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jutalom vár',
      one: '$count jutalom vár',
    );
    return '$tier. fok · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Minden kör XP-t ér';

  @override
  String get lbMenuHowToPlay => 'ÍGY JÁTSSZ';

  @override
  String get lbMenuTournaments => 'VERSENYEK';

  @override
  String get lbMenuAbout => 'NÉVJEGY';

  @override
  String get lbMenuHowToPlaySub => 'Húzás, módok, erősítők';

  @override
  String get lbMenuAboutSub => 'verzió, készítők, jogi infók';

  @override
  String get lbMenuFriendsSub => 'Vegyél fel riválisokat, lásd, ki van itt';

  @override
  String get lbMenuTrophiesSub => 'Feloldható mérföldkövek';

  @override
  String get lbLoadFailedTitle => 'Nem sikerült betölteni';

  @override
  String get lbLoadFailedLine =>
      'Nézd meg a kapcsolatot, és próbáld újra. A haladásod biztonságban van ezen a telefonon.';

  @override
  String get lbSetupLoadoutNone => 'KOPPINTS, ÉS ÉLESÍTS';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'ÉLES: $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ÉLES · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Vendégként játszhatsz és helyben mentheted a haladásod, de vásárolni nem tudsz. Ha előfizetnél vagy vennél valamit, lépj be Apple-, Google-fiókkal vagy e-maillel.';

  @override
  String get lbGuestNoteNoApple =>
      'Vendégként játszhatsz és helyben mentheted a haladásod, de vásárolni nem tudsz. Ha előfizetnél vagy vennél valamit, lépj be Google-fiókkal vagy e-maillel.';

  @override
  String get lbAuthLegalTitle => 'ADATVÉDELEM + FELTÉTELEK';

  @override
  String get lbConsentTitle => 'FRISSÜLT FELTÉTELEK';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'HALADÁS MENTÉSE';

  @override
  String get lbUsernameTitle => 'JÁTÉKOSNÉV';

  @override
  String get lbShowPassword => 'Jelszó megjelenítése';

  @override
  String get lbHidePassword => 'Jelszó elrejtése';

  @override
  String get lbSignedIn => 'BELÉPVE';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Minden kör számít. A rosszak is.';

  @override
  String get lbTrendUp => 'JAVUL';

  @override
  String get lbTrendDown => 'ROMLIK';

  @override
  String get lbTrendFlat => 'STABIL';

  @override
  String get lbReplaysSubtitle =>
      'Ezen a készüléken maradnak. Sosem töltjük fel őket.';

  @override
  String get lbReplayTitle => 'ISMÉTLÉS';

  @override
  String get lbReplayEnded => 'VÉGE';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'SZÜNET';

  @override
  String get lbReplayPrevFrame => 'ELŐZŐ KÉPKOCKA';

  @override
  String get lbReplayNextFrame => 'KÖVETKEZŐ KÉPKOCKA';

  @override
  String get lbFriendsSubtitle =>
      'Kígyók, akiket ismersz. Riválisok, akiket legyőzöl.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}n $hó';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days NAPOS SOROZAT',
      one: '$days NAPOS SOROZAT',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PONT';
  }

  @override
  String get lbRefresh => 'FRISSÍTÉS';

  @override
  String get lbRouteErrorTitle => 'ELTÉVEDTÉL';

  @override
  String get lbRouteErrorBody =>
      'Ez a képernyő nem létezik a játék ezen verziójában.';

  @override
  String get lbRouteErrorHome => 'VISSZA A FŐOLDALRA';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'HÚZÁSOK ÉS GOMBOK';

  @override
  String get lbCtrlReferenceSub => 'melyik húzás és gomb mit csinál';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, zárolva';
  }

  @override
  String get lbLanguageRow => 'ALKALMAZÁS NYELVE';

  @override
  String get lbPerYearBestValue => 'évente · legjobban megéri';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'évente\n$perMonth/hó';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PRO AKCIÓ: $percent% KEDVEZMÉNY';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Vége: $date. A csomagod az akciós áron újul meg.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro: $percent% kedvezmény';
  }

  @override
  String storeSavePercent(int percent) {
    return '$percent% SPÓROLÁS';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days nap ingyen, utána $price$period. Ha a próba vége előtt lemondod, nem terhelünk semmit.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, automatikusan megújul. Bármikor lemondható.';
  }

  @override
  String get lbProAlsoIncluded => 'EZ IS JÁR HOZZÁ';

  @override
  String get lbFreeTrack => 'INGYENES SÁV';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Használd ki.';
  }

  @override
  String get lbEndsIn => 'HÁTRAVAN';

  @override
  String get lbStartsIn => 'KEZDÉSIG';

  @override
  String get dfTitle => 'Milyen érzés a játék?';

  @override
  String get dfBody => 'Értékeld 1-től 5-ig. Megjegyzést nem kötelező írni.';

  @override
  String get dfLow => 'Nem jó';

  @override
  String get dfHigh => 'Imádom';

  @override
  String dfRatingOption(int rating) {
    return '$rating / 5';
  }

  @override
  String get dfFixFirst => 'Mit javítsunk először? (nem kötelező)';

  @override
  String get dfTooHard => 'Túl nehéz';

  @override
  String get dfCommentLabel => 'Megjegyzés (nem kötelező)';

  @override
  String get dfSend => 'Küldés';

  @override
  String get dfNotNow => 'Most nem';

  @override
  String get dfThanks => 'Köszönjük – sokat segítesz.';

  @override
  String get lbHomeFreePowerUp => 'ERŐSÍTŐ';

  @override
  String get lbHomeFreePowerUpSub => 'ingyen · rövid reklám';

  @override
  String get lbHomePowerUps => 'ERŐSÍTŐK';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count van · élesíts egyet';
  }

  @override
  String get controlsHintSwipe => 'Húzz a forduláshoz';

  @override
  String get controlsHintButtons => 'Koppints a nyilakra a forduláshoz';

  @override
  String get controlsHintTurn => 'Koppints balra vagy jobbra a forduláshoz';

  @override
  String get goNextUp => 'KÖVETKEZŐ';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Szezon · $tier. fok';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Holnap · $day. nap · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'A mai bónusz a főoldalon vár · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Szólj holnap';

  @override
  String goRemindBody(Object score) {
    return 'Egyetlen emlékeztető, ennyi. Cél: $score.';
  }

  @override
  String get goRemindSet => 'Emlékeztető beállítva holnapra';

  @override
  String get settingsSectionMoreGames => 'TOVÁBBI JÁTÉKAINK';

  @override
  String get moreGamesTitle => 'JÁTÉKAINK';

  @override
  String get moreGamesSubtitle =>
      'A Snake Classic készítőinek további játékai.';

  @override
  String get moreGamesMenuSub => 'logikai, futós, lövöldözős';

  @override
  String get moreGamesSpaceShooter =>
      'Retró pixeles űrlövölde, mint a régi telefonodon';

  @override
  String get moreGamesSpaceShooterMore =>
      'Zöld kijelző, nagy pixelek és egy főellenség minden szint végén. Irányítsd számbillentyűkkel, joystickkal vagy csak az ujjaddal.';

  @override
  String get moreGamesOurPick => 'A MI AJÁNLATUNK';

  @override
  String get moreGamesGet => 'INGYEN LETÖLTÖM';

  @override
  String get moreGamesOffline => 'Offline is játszható';

  @override
  String moreGamesLevels(int count) {
    return '$count szint';
  }

  @override
  String moreGamesModes(int count) {
    return '$count játékmód';
  }

  @override
  String get moreGamesDaily => 'Naponta új kihívás';

  @override
  String get moreGamesNoTimers => 'Nincs időkorlát';

  @override
  String get moreGamesSolvable => 'Mindig megoldható';

  @override
  String get moreGamesWorldRanks => 'Világranglista';

  @override
  String get moreGamesSunstone =>
      'Templomi futás: húzz, ugorj, és hagyd le a jaguárokat';

  @override
  String get moreGamesPourfect => 'Nyugis golyórendező, offline is játszható';

  @override
  String get moreGamesScrewOut =>
      'Nyugis fejtörő: csavard ki a csavarokat, szabadítsd ki a lapokat';

  @override
  String get moreGamesGridwell =>
      'Nonogram logikai rejtvények: fedd fel a pixelképet';

  @override
  String get moreGamesJadewell =>
      'Mahjong pasziánsz: párosíts, és ürítsd ki a táblát';

  @override
  String get moreGamesFeatherwell =>
      'Hangulatos madárrendező: minden raj hozzátesz a dalhoz';

  @override
  String get updatePlayOfferBody =>
      'Kész a Snake Classic új verziója. A frissítés körülbelül egy perc, és a végén a játék magától újraindul.';

  @override
  String get updateActionUpdateNow => 'Frissítés most';

  @override
  String get ctrlButtonSize => 'Gombméret';

  @override
  String get ctrlSizeSmall => 'Kicsi';

  @override
  String get ctrlSizeNormal => 'Normál';

  @override
  String get ctrlSizeLarge => 'Nagy';

  @override
  String get ctrlSizeExtraLarge => 'Óriási';

  @override
  String get ctrlSwipeSensitivity => 'Húzásérzékenység';

  @override
  String get ctrlSensitivityLow => 'Kicsi';

  @override
  String get ctrlSensitivityNormal => 'Normál';

  @override
  String get ctrlSensitivityHigh => 'Nagy';

  @override
  String get ctrlIntroTitle => 'Válassz irányítást';

  @override
  String get ctrlIntroBody =>
      'Húzás, D-pad, fordulógombok vagy joystick: irányíts úgy, ahogy neked a legjobb. Bármikor válthatsz.';

  @override
  String get ctrlIntroTune =>
      'Nagyíthatod a gombokat, áthelyezheted a D-padot, és beállíthatod a húzás hosszát a Beállítások → Irányítás alatt vagy a szünet menüben.';

  @override
  String get ctrlIntroPlay => 'Játék';

  @override
  String get abTitle => 'Névjegy';

  @override
  String get abSubtitle => 'A játék, és aki készíti.';

  @override
  String get abTheGame => 'A játék';

  @override
  String get abGameStory =>
      'A Snake Classic az a kígyó, amellyel felnőttél, mai köntösben. Egy koppintás, és már játszol is: 8 mód, 11 festett világ, naponta friss kihívás és élő 1v1 Párbaj. Semmi felesleg, semmi rohanás. Csak te, a kígyó és a következő alma.';

  @override
  String get abInside => 'Mi van benne';

  @override
  String get abYourStory => 'Az eddigi történeted';

  @override
  String get abNoGamesYet =>
      'A történeted az első játékoddal kezdődik. Gyerünk, vár az alma.';

  @override
  String get abStatGames => 'Játék';

  @override
  String get abStatBest => 'Rekord';

  @override
  String get abStatFood => 'Megevett alma';

  @override
  String get abStatTime => 'Játékidő';

  @override
  String abPlayingSince(String date) {
    return 'Mióta játszol: $date';
  }

  @override
  String get abMadeBy => 'Készítő';

  @override
  String get abDevRole => 'Független fejlesztő';

  @override
  String get abDevNote =>
      'Szia, Pranta vagyok. Egyedül készítem a Snake Classicot, és minden frissítés azzal kezdődik, amit a játékosok mondanak. Ha valami nem az igazi, vagy van egy ötleted, szívesen meghallgatom.';

  @override
  String get abWebsite => 'Webhely';

  @override
  String get abFeedback => 'Visszajelzés';

  @override
  String get abFeedbackSub => 'Ötlet, hiba, bármi';

  @override
  String get abThanks => 'Köszönöm';

  @override
  String get abThanksBody =>
      'Mindenkinek, aki játszik, értékel és ír: köszönöm. Miattatok nő tovább a kígyó.';

  @override
  String get crChipHowToPlay => 'Így játssz';

  @override
  String get tuTitle => 'Új téma feloldva';

  @override
  String tuBody(String theme) {
    return 'A következő 24 órában a tiéd: $theme. Próbáld ki most, vagy válaszd ki később a Beállításokban vagy a Boltban.';
  }

  @override
  String get tuTry => 'Kipróbálom';

  @override
  String get tuLater => 'Később';

  @override
  String get storeProOneTime =>
      'Inkább egyszer fizetnél? A Reklámmentesítés egyszeri vásárlás.';

  @override
  String get storeProDownloads => 'Több mint 50 000 letöltés. Köszönjük!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ a Google Playen';
  }

  @override
  String lbPopShorter(int count) {
    return '−$count HOSSZ';
  }

  @override
  String get hintBonus => 'Arany falat: 25 pont';

  @override
  String get hintSpecial => 'Csillag: 50 pont';

  @override
  String get hintGolden => 'Aranyalma: 100 pont!';

  @override
  String get hintBerry => 'Kék bogyó: 3-mal rövidebb lettél';

  @override
  String get hintSpeed => 'Gyorsítás: gyorsabb, és dupla pont';

  @override
  String get hintShield => 'Pajzs: átmész a falon és magadon';

  @override
  String get hintScore => 'Dupla pont minden falatért';

  @override
  String get hintSlow => 'Lassítás: van időd irányítani';

  @override
  String get hintMagnet => 'Mágnes: a közeli falatok hozzád jönnek';

  @override
  String get hintRewind => 'Visszatekerés: eltöröl egy ütközést';

  @override
  String lbLevelGift(String level) {
    return 'LV $level · AJÁNDÉK ERŐSÍTŐ';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'GYORS · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Tipp: koppints a pályára azon az oldalon, amerre fordulnál.';

  @override
  String get goTipWall => 'Tipp: fordulj el néhány mezővel a fal előtt.';

  @override
  String get goTipTail =>
      'Tipp: hagyj egy kis helyet a fejed és a farkad között.';

  @override
  String goTryMode(String mode) {
    return 'PRÓBA: $mode';
  }

  @override
  String get pfTitle => 'Mondd el, mi a baj';

  @override
  String get pfRowSubtitle => 'Egyenesen a fejlesztőhöz megy';

  @override
  String get pfControls => 'Irányítás';

  @override
  String get pfAds => 'Reklámok';

  @override
  String get pfPerformance => 'Lassú vagy akadozik';

  @override
  String get pfOther => 'Valami más';

  @override
  String get pfMessage => 'Mi történt?';

  @override
  String get pfMessageOptional => 'Mi történt? (nem kötelező)';

  @override
  String get pfSentWith =>
      'A játék verziójával, a telefon típusával és az irányítás beállításaival küldjük.';

  @override
  String get pfFailed => 'Nem sikerült menteni. Próbáld újra.';

  @override
  String get ccQuestion => 'Milyen az irányítás?';

  @override
  String get ccGood => 'Jó';

  @override
  String get ccNotGreat => 'Nem az igazi';

  @override
  String get ccPickTitle => 'Keress kényelmesebbet';

  @override
  String get ccPickBody =>
      'Koppints egy irányításra a váltáshoz. Azonnal mentjük.';

  @override
  String get ccPickDone => 'Kész';

  @override
  String get raceTitle => 'Döntsd meg a rekordod';

  @override
  String get raceLine =>
      'Üldözd a legjobb köröd áttetsző kígyóját. Ugyanazok a falatok, erősítők nélkül.';

  @override
  String get raceSetPace => 'DIKTÁLD A TEMPÓT';

  @override
  String raceAhead(String gap) {
    return 'ELŐNY: $gap';
  }

  @override
  String raceBehind(String gap) {
    return 'HÁTRÁNY: $gap';
  }

  @override
  String get raceEven => 'SZOROS ÁLLÁS';

  @override
  String get raceAgain => 'Új futam';

  @override
  String get raceCourse => 'Pálya';

  @override
  String get raceRival => 'Kivel futsz';

  @override
  String get raceRivalBest => 'A rekordod';

  @override
  String get raceRivalLast => 'Utolsó futam';

  @override
  String get raceNoRun => 'még nincs futam';

  @override
  String get raceNewFood => 'Új falatsorrend ezen a pályán';

  @override
  String get raceNewFoodConfirm =>
      'Ez törli az itteni rekordodat. Koppints újra, ha mehet.';

  @override
  String get raceStart => 'Rajt';

  @override
  String get raceTookLead => 'ÁTVETTED A VEZETÉST';

  @override
  String get raceRivalDone => 'A RÉGI KÖRÖD ITT ÉRT VÉGET';

  @override
  String get raceNewBest => 'ÚJ REKORD! CSAK ÍGY TOVÁBB';

  @override
  String raceWonBy(String n) {
    return 'GYŐZTÉL: +$n';
  }

  @override
  String raceLostBy(String n) {
    return 'KIKAPTÁL: −$n';
  }

  @override
  String get raceTied => 'EGÁL';

  @override
  String raceStreak(String n) {
    return 'GYŐZELMI SOROZAT: $n';
  }

  @override
  String get raceYou => 'Te';

  @override
  String get shareAppTitle => 'Snake Classic megosztása';

  @override
  String get shareAppSub => 'Küldd el a játékot egy barátodnak';

  @override
  String get shareAppText =>
      'Snake Classicot játszom. Gyere, döntsd meg a rekordomat!';

  @override
  String get shareScoreLabel => 'Pontszámom megosztása';

  @override
  String shareScoreText(String score) {
    return '$score pontot értem el a Snake Classicban. Túl tudod szárnyalni?';
  }

  @override
  String get shareRoomLabel => 'Szobakód megosztása';

  @override
  String shareRoomText(String code) {
    return 'Játssz ellenem a Snake Classicban! A szobakódom: $code';
  }

  @override
  String get updCheckTitle => 'Frissítés keresése';

  @override
  String updCheckVersion(String version) {
    return 'Verzió: $version';
  }

  @override
  String get updCheckChecking => 'Ellenőrzés…';

  @override
  String get updCheckUpToDate => 'A legújabb verziód van';

  @override
  String get updCheckFailed => 'Nem sikerült ellenőrizni. Próbáld később.';

  @override
  String get notifBlockedTitle => 'Az értesítések ki vannak kapcsolva';

  @override
  String get notifBlockedSub =>
      'A telefonod letiltja őket. Koppints a bekapcsoláshoz.';

  @override
  String get updateFailedTitle => 'A frissítés nem fejeződött be';

  @override
  String get updateFailedBody =>
      'Az eredményeid megvannak, és játszhatsz tovább. Próbáld újra, vagy frissíts a Google Playből.';

  @override
  String get updateOpenPlay => 'Google Play megnyitása';

  @override
  String get continueRunTitle => 'Folytatod a játékot?';

  @override
  String continueRunBody(String score, String level) {
    return 'Pontszám: $score, szint: $level. A kígyód pontosan ott van, ahol hagytad.';
  }

  @override
  String get continueRunNew => 'ÚJ JÁTÉK';

  @override
  String get mazesTitle => 'Labirintusok';

  @override
  String get mazesHow =>
      '20 labirintus, mindegyikben 3 élet. Őrizd meg mindet a 3 csillagért.';

  @override
  String mazeName(String n) {
    return '$n. LABIRINTUS';
  }

  @override
  String mazeGoal(String n) {
    return 'EGYÉL MEG $n FALATOT';
  }

  @override
  String get mazeCleared => 'LABIRINTUS KÉSZ';

  @override
  String get mazeNext => 'TOVÁBB';

  @override
  String get mazeAll => 'LABIRINTUSOK';

  @override
  String mazeStars(String n) {
    return 'Csillagok: $n a 3-ból';
  }

  @override
  String get mazeLocked => 'Előbb teljesítsd az előző labirintust';

  @override
  String get stepTitle => 'Lépés mód';

  @override
  String get stepHow =>
      'A kígyó csak akkor mozdul, ha te is. Érd el az almát, mielőtt elfogynak a lépéseid.';

  @override
  String get stepStart => 'EGY HÚZÁS VAGY KOPPINTÁS = EGY LÉPÉS';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n LÉPÉS',
      one: '$n LÉPÉS',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'NINCS LÉPÉS';

  @override
  String get stepOutLine => 'Elfogytak a lépések. Az alma várt.';

  @override
  String get stepBoxedTitle => 'BESZORULT';

  @override
  String get stepBoxedLine => 'Kígyó minden oldalon. Mind a tiéd.';

  @override
  String get goalsTitle => 'ELSŐ CÉLOK';

  @override
  String goalEat(int n) {
    return 'Egyél meg $n almát';
  }

  @override
  String goalScore(int n) {
    return 'Szerezz $n pontot egy játékban';
  }

  @override
  String get goalPowerUp => 'Szerezz egy bónuszt';

  @override
  String goalPlay(int n) {
    return 'Játssz $n játékot';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Még $n van hátra',
      one: 'Az utolsó',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cél teljesítve! Még $n van hátra',
      one: 'Cél teljesítve! Már csak egy',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Teljesítsd mind a 6 első célt a Hajtás kígyóért';

  @override
  String get goalsAllDone => 'Minden első cél teljesítve';

  @override
  String get goalsEarned => 'A Hajtás kígyó a tiéd';

  @override
  String get skinSprout => 'Hajtás kígyó';

  @override
  String get skinSproutDesc => 'Fiatal zöld kígyó két levéllel a fején';

  @override
  String get streakForgiven => 'Egy kihagyott nap belefér';

  @override
  String goBestThenMode(String mode) {
    return 'Új rekord! Most próbáld ki: $mode';
  }

  @override
  String get practiceTitle => 'PRÓBÁLD ÚJRA';

  @override
  String get practiceHow => 'Gyakorlás. Itt semmi sem számít.';

  @override
  String get practiceMadeIt => 'SIKERÜLT';

  @override
  String get practiceAgain => 'ÚJRA';

  @override
  String get practiceBack => 'VISSZA';

  @override
  String get dailyBoardTitle => 'Napi tábla';

  @override
  String get dailyBoardHow =>
      'Mindenkinek ugyanaz a tábla és ugyanaz az étel. A legjobb köröd számít.';

  @override
  String get dailyBoardToday => 'Ma';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n játékos',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'MAI LEGJOBB: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rank. a $total közül';
  }

  @override
  String get dailyBoardSee => 'Ranglista megnyitása';

  @override
  String get dailyBoardNotPlayed => 'Itt nincs köröd';

  @override
  String get dailyBoardWaiting => 'A legjobb köröd még nincs elküldve';

  @override
  String get dailyBoardEmpty => 'Ezt a táblát senki sem játszotta';
}
