// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get settingsSectionLanguage => 'JAZYK';

  @override
  String get languageSystemDefault => 'Podle systému';

  @override
  String get languageSystemDefaultSubtitle => 'Řídí se jazykem zařízení';

  @override
  String get commonCancel => 'Zrušit';

  @override
  String get mpOpponent => 'Soupeř';

  @override
  String get mpTimeUpDraw => 'Čas vypršel — je to remíza!';

  @override
  String get mpTimeUpYouWon => 'Čas vypršel — máš vyšší skóre.';

  @override
  String get mpTimeUpYouLost => 'Čas vypršel — soupeř má vyšší skóre.';

  @override
  String get mpMutualCrashDraw => 'Narazili oba hadi — je to remíza!';

  @override
  String get mpMutualCrashYouWon => 'Narazili oba hadi — rozhodlo tvoje skóre.';

  @override
  String get mpMutualCrashYouLost =>
      'Narazili oba hadi — rozhodlo skóre soupeře.';

  @override
  String get mpMatchCancelled => 'Zápas byl zrušen.';

  @override
  String get mpLastSnakeStanding => 'Soupeř narazil. Zbyl jen tvůj had!';

  @override
  String get mpDeathWall => 'Náraz do zdi.';

  @override
  String get mpDeathSelf => 'Náraz do vlastního těla.';

  @override
  String get mpDeathOpponent => 'Náraz do soupeře.';

  @override
  String get mpDeathHeadOn => 'Čelní srážka!';

  @override
  String get mpDeathForfeit => 'Příliš dlouhé odpojení — zápas je prohraný.';

  @override
  String get mpBetterLuck => 'Příště to vyjde!';

  @override
  String get mpRewardProcessing => 'Připisujeme odměny…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count mincí',
      many: '+$count mince',
      few: '+$count mince',
      one: '+$count mince',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Odejít ze hry?';

  @override
  String get mpLeaveGameBody =>
      'Zápas na serveru běží dál — když odejdeš, prohraješ ho.';

  @override
  String get mpLeave => 'Odejít';

  @override
  String get mpReconnecting => 'PŘIPOJOVÁNÍ…';

  @override
  String get mpReconnectingBody => 'Zápas na serveru pořád běží.';

  @override
  String get mpGetReady => 'PŘIPRAV SE';

  @override
  String get mpDroppingIntoArena => 'Vstupuješ do arény…';

  @override
  String get mpWaitingPlayer => 'Čekání…';

  @override
  String get mpOut => 'KONEC';

  @override
  String get mpLength => 'DÉLKA';

  @override
  String get mpReconnectingInline => 'připojuje se…';

  @override
  String get puSpeedBoost => 'Zrychlení';

  @override
  String get puInvincibility => 'Nezranitelnost';

  @override
  String get puScoreMultiplier => 'Násobič skóre';

  @override
  String get puSlowMotion => 'Zpomalení';

  @override
  String get homeNoAdReady =>
      'Reklama ještě není připravená — zkus to za pár sekund.';

  @override
  String get homeFreeSpeedBoostTitle => 'Zrychlení zdarma';

  @override
  String get homeFreeSpeedBoostBody =>
      'Podívej se na krátkou reklamu a přidej si do výbavy Zrychlení zdarma. Aktivuje se 5 sekund po začátku příští hry.';

  @override
  String get homeNotNow => 'Teď ne';

  @override
  String get homeWatchAd => 'Pustit reklamu';

  @override
  String get homeFreeSpeedBoostAdded => 'Zrychlení zdarma máš ve výbavě!';

  @override
  String get homeAdNotFinished =>
      'Reklama neskončila — odměna je až za celou reklamu.';

  @override
  String get homeStartPlaying => 'ZAČÍT HRÁT';

  @override
  String get settingsSectionVisual => 'VZHLED';

  @override
  String get settingsSectionNotifications => 'OZNÁMENÍ';

  @override
  String get settingsSectionUserProfile => 'PROFIL HRÁČE';

  @override
  String get settingsSectionHelp => 'NÁPOVĚDA A NÁVOD';

  @override
  String get settingsSectionLegal => 'PRÁVNÍ INFORMACE';

  @override
  String get settingsSectionPremium => 'PRÉMIOVÉ FUNKCE';

  @override
  String get settingsSnapMovement => 'Skokový pohyb';

  @override
  String get settingsSnapMovementSubtitle =>
      'Pohyb po políčkách jako v originále. Had zatočí hned, jak zmáčkneš směr.';

  @override
  String get gameTurnLeft => 'Zatočit doleva';

  @override
  String get gameTurnRight => 'Zatočit doprava';

  @override
  String get gameTurnControls => 'Tlačítka zatáčení';

  @override
  String get gameJoystick => 'Páčka';

  @override
  String get gameJoystickHint => 'Řiď posunutím';

  @override
  String get wtControlOptionsTitle => 'Tahy ti nesedí?';

  @override
  String get wtControlOptionsMsg =>
      'Radši tlačítka? Pozastav hru a vyber si D-pad, dvě velká tlačítka zatáčení nebo plovoucí páčku. Se Skokovým pohybem had zatočí hned, jak zmáčkneš směr. Všechno najdeš i v Nastavení → Ovládání.';

  @override
  String get insTurnButtons => 'Tlačítka zatáčení';

  @override
  String get insTurnButtonsDesc =>
      'Dvě velká tlačítka v rozích: doleva a doprava. Had se nikdy neotočí do protisměru';

  @override
  String get insJoystick => 'Páčka';

  @override
  String get insJoystickDesc =>
      'Dotkni se kdekoli v oblasti ovládání a táhni nahoru, dolů, doleva nebo doprava';

  @override
  String get insSnap => 'Skokový pohyb';

  @override
  String get insSnapDesc =>
      'Pohyb po políčkách jako v originále, had zatočí hned, jak zmáčkneš směr';

  @override
  String get settingsOnScreenControls => 'Ovládání na displeji';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-pad, tlačítka zatáčení nebo páčka — vyber v Rozložení tlačítek';

  @override
  String get settingsDPadPosition => 'Umístění D-padu';

  @override
  String get settingsDesktopControls => 'Ovládání na počítači/webu';

  @override
  String get settingsArrowKeys => 'Šipky';

  @override
  String get settingsWasdKeys => 'Klávesy WASD';

  @override
  String get settingsSpacebar => 'Mezerník';

  @override
  String get settingsMouseClick => 'Kliknutí myší';

  @override
  String get settingsChangeDirection => 'Změna směru';

  @override
  String get settingsPauseResume => 'Pauza/pokračování';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Dotykové ovládání (pokud je dostupné)';

  @override
  String get settingsTouchControls => 'Dotykové ovládání';

  @override
  String get settingsSwipeGestures => 'Tahy prstem';

  @override
  String get settingsTapScreen => 'Klepnutí';

  @override
  String get settingsSwipeUp => 'Tah nahoru ↑';

  @override
  String get settingsSwipeDown => 'Tah dolů ↓';

  @override
  String get settingsSwipeLeft => 'Tah doleva ←';

  @override
  String get settingsSwipeRight => 'Tah doprava →';

  @override
  String get settingsMoveSnakeUp => 'Had míří nahoru';

  @override
  String get settingsMoveSnakeDown => 'Had míří dolů';

  @override
  String get settingsMoveSnakeLeft => 'Had míří doleva';

  @override
  String get settingsMoveSnakeRight => 'Had míří doprava';

  @override
  String get settingsGameModeLocked => 'Režim můžeš změnit po dohrání této hry';

  @override
  String get settingsEasyNote =>
      'Mince, XP a úspěchy se na Lehkou počítají dál — jen rekordy a žebříčky ne.';

  @override
  String get settingsDifficultyLocked =>
      'Obtížnost můžeš změnit po dohrání této hry.';

  @override
  String get settingsBoardSizeLocked =>
      'Velikost pole můžeš změnit po dohrání této hry';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Jak dlouho ukazovat vysvětlení nárazu';

  @override
  String get settingsScreenShake => 'Otřesy obrazovky';

  @override
  String get settingsScreenShakeSubtitle =>
      'Obrazovka se otřese při nárazech a událostech ve hře';

  @override
  String get settingsBrowseThemes => 'PROHLÉDNOUT MOTIVY';

  @override
  String get settingsSnakeTrail => 'Efekty hadí stopy';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Had za sebou nechává stopu z částic';

  @override
  String get settingsSectionDisplay => 'DISPLEJ';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'až $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Zjišťujeme displej…';

  @override
  String get settingsDisplayCurrentCaption =>
      'Aktuální obnovovací frekvence tvého displeje.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Telefon drží Snake Classic na $rate Hz. Pokud chceš víc, nastav v telefonu vysokou obnovovací frekvenci displeje.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Zapnutý spořič baterie může držet displej na standardní frekvenci, dokud ho nevypneš.';

  @override
  String get settingsDisplayThermalNote =>
      'Zařízení je zahřáté. Než vychladne, může chvíli držet nižší frekvenci. To je normální.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Tenhle displej má jen jednu obnovovací frekvenci, takže tu není co odemykat. Hra už na tomhle zařízení běží tak plynule, jak to jde.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic běží na 60 Hz, dokud v sekci Zvuk a odezva nezapneš vyšší frekvenci. Vyšší frekvence je plynulejší a spotřebuje víc baterie. Úsporný režim zařízení má vždy přednost.';

  @override
  String get settingsDisplaySupportedTitle => 'TENTO DISPLEJ';

  @override
  String get settingsNotifDailyReminder => 'Denní připomínka';

  @override
  String get settingsNotifTournament => 'Turnaje';

  @override
  String get settingsNotifAchievement => 'Odemčené úspěchy';

  @override
  String get settingsNotifSocial => 'Novinky od přátel';

  @override
  String get settingsNotifSpecialEvents => 'Speciální akce';

  @override
  String get settingsNotSet => 'Nenastaveno';

  @override
  String get settingsUsername => 'Přezdívka';

  @override
  String get settingsGuestAccount => 'Účet hosta';

  @override
  String get accountSwitchTitle => 'Přihlásit se k existujícímu účtu?';

  @override
  String get accountSwitchBody =>
      'Pokud se na tomhle účtu už Snake Classic hrál, obnoví se jeho postup a zůstane ti ten. Mince, skóre a statistiky z tohoto zařízení se nepřenesou.\n\nPokud si chceš nechat postup z tohoto zařízení, použij účet, na kterém se ještě nehrálo.';

  @override
  String get accountSwitchConfirm => 'Přesto se přihlásit';

  @override
  String get settingsAuthenticatedAccount => 'Ověřený účet';

  @override
  String get accountNotBackedUpTitle => 'Bez zálohy';

  @override
  String get accountNotBackedUpBody =>
      'Tenhle postup existuje jen v této instalaci. Přihlas se, ať o něj nepřijdeš po přeinstalaci nebo na novém telefonu.';

  @override
  String get settingsChangeUsername => 'ZMĚNIT PŘEZDÍVKU';

  @override
  String get settingsGuestSignInHint =>
      'Přihlas se, ulož si postup a hraj s přáteli';

  @override
  String get settingsUsernameVisibleHint =>
      'Tvou přezdívku vidí přátelé a je v žebříčcích';

  @override
  String get settingsReplayTutorial => 'PŘEHRÁT NÁVOD';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Pusť si znovu prohlídku menu nebo návod ke hře';

  @override
  String get settingsAboutCredits => 'O HŘE A AUTOŘI';

  @override
  String get settingsAboutCreditsSubtitle => 'Verze aplikace, autoři a odkazy';

  @override
  String get settingsRateApp => 'OHODNOTIT HRU';

  @override
  String get settingsRateAppSubtitleIos =>
      'Baví tě hra? Napiš recenzi na App Store';

  @override
  String get settingsRateAppSubtitle => 'Baví tě hra? Napiš nám recenzi!';

  @override
  String get settingsAdPrivacy => 'SOUKROMÍ A REKLAMY';

  @override
  String get settingsAdPrivacySubtitle => 'Souhlas s personalizovanou reklamou';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Nastavení soukromí reklam teď není dostupné.';

  @override
  String get settingsReplayDialogTitle => 'Přehrát návod';

  @override
  String get settingsReplayDialogBody => 'Který návod si chceš přehrát?';

  @override
  String get settingsHomeTour => 'Prohlídka menu';

  @override
  String get settingsGameTutorial => 'Návod ke hře';

  @override
  String get settingsPrivacyPolicyTitle => 'Zásady ochrany soukromí';

  @override
  String get settingsPrivacyPolicyButton => 'ZÁSADY OCHRANY SOUKROMÍ';

  @override
  String get settingsTermsTitle => 'Podmínky použití';

  @override
  String get settingsTermsButton => 'PODMÍNKY POUŽITÍ';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Platba bude při potvrzení nákupu účtována na vrub tvého účtu App Store. Předplatné se automaticky obnovuje za stejnou cenu a na stejně dlouhé období, pokud ho nezrušíš alespoň 24 hodin před koncem aktuálního období. Po nákupu ho můžeš kdykoli spravovat nebo zrušit v nastavení svého účtu.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Platba bude při potvrzení nákupu účtována na vrub tvého účtu Google Play. Předplatné se automaticky obnovuje za stejnou cenu a na stejně dlouhé období, pokud ho nezrušíš alespoň 24 hodin před koncem aktuálního období. Po nákupu ho můžeš kdykoli spravovat nebo zrušit v nastavení předplatných na Google Play.';

  @override
  String get legalTermsEulaLink => 'Podmínky použití (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Změnit přezdívku';

  @override
  String get settingsCurrentLabel => 'Teď:';

  @override
  String get settingsUsernameDialogBody =>
      'Vyber si jedinečnou přezdívku, pod kterou budeš hrát.';

  @override
  String get settingsEnterNewUsername => 'Zadej novou přezdívku';

  @override
  String get settingsUsernameRules =>
      '• 3–20 znaků\n• Musí začínat písmenem\n• Jen písmena, číslice a podtržítka';

  @override
  String get settingsUsernameUpdateFailed => 'Přezdívku se nepodařilo změnit';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nová přezdívka: „$name“';
  }

  @override
  String get settingsUpdate => 'Změnit';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Stav Premium';

  @override
  String get settingsActiveSubscription => 'Aktivní předplatné';

  @override
  String get settingsUnlockPremium => 'Odemkni prémiové funkce';

  @override
  String settingsRenews(String date) {
    return 'Obnoví se $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Přejít na Pro';

  @override
  String get settingsRestorePurchases => 'Obnovit nákupy';

  @override
  String get settingsPurchaseHistory => 'Historie nákupů';

  @override
  String get settingsSnakeCosmetics => 'Vzhled hada';

  @override
  String get settingsBattlePass => 'Battle Pass';

  @override
  String settingsTier(int tier) {
    return 'Stupeň $tier';
  }

  @override
  String get settingsRestoring => 'Obnovujeme nákupy...';

  @override
  String get settingsRestored => 'Nákupy jsou obnovené!';

  @override
  String get settingsRestoreFailed =>
      'Nákupy se nepodařilo obnovit. Zkus to znovu.';

  @override
  String get settingsNoPurchases => 'Žádné nákupy';

  @override
  String get settingsUnknown => 'Neznámé';

  @override
  String settingsStatusLine(String status) {
    return 'Stav: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Datum: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Nákup č. $number';
  }

  @override
  String get settingsDataParseError => 'Chyba při čtení dat';

  @override
  String get settingsClose => 'Zavřít';

  @override
  String get settingsHistoryLoadFailed =>
      'Historii nákupů se nepodařilo načíst';

  @override
  String get settingsUnknownDate => 'Neznámé datum';

  @override
  String get mpLobbyNoFriends =>
      'Zatím tu nejsou přátelé — přidej si je v sekci Přátelé!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Pozvi přátele do místnosti $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Pozvánka odeslána: $name!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Pozvánku se nepodařilo odeslat — zkus to znovu';

  @override
  String get mpLobbyOffline =>
      'Jsi offline. Hra pro více hráčů potřebuje internet.';

  @override
  String get mpLobbyGo => 'TEĎ!';

  @override
  String get mpLobbyGetReady => 'Připrav se!';

  @override
  String get mpLobbyRoomCodeCopied => 'Kód místnosti zkopírován!';

  @override
  String get mpLobbyFinding => 'HLEDÁME...';

  @override
  String get mpLobbySearching => 'HLEDÁME HRÁČE...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hráčů',
      many: '$count hráče',
      few: '$count hráči',
      one: '$count hráč',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Pořadí ve frontě: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'SPOJENÍ PŘERUŠENO';

  @override
  String get mpLobbyConnectionLostBody =>
      'Během hledání vypadlo připojení.\nZkontroluj Wi-Fi nebo mobilní data a zkus to znovu.';

  @override
  String get mpLobbyTimedOutTitle => 'ZATÍM BEZ SOUPEŘE';

  @override
  String get mpLobbyTimedOutBody =>
      'Hledání trvalo déle, než mělo.\nZkus to znovu — zápas se většinou najde do minuty.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Spojení přerušeno — čekáme na připojení…';

  @override
  String get mpLobbyUnreachableTitle => 'SERVER ZÁPASŮ NEODPOVÍDÁ';

  @override
  String get mpLobbyUnreachableBody =>
      'Nedaří se nám spojit se serverem.\nZkontroluj připojení a zkus to znovu.';

  @override
  String get mpLobbyGoBack => 'ZPĚT';

  @override
  String get mpLobbyTryAgain => 'ZKUSIT ZNOVU';

  @override
  String get mpLobbyJoinRoom => 'VSTOUPIT';

  @override
  String get mpLobbyEnterRoomCode => 'Zadej kód místnosti';

  @override
  String get mpLobbyWaitingForPlayer => 'Čekáme na hráče...';

  @override
  String get mpLobbyStartGame => 'ZAČÍT HRU';

  @override
  String get mpLobbyWaitingForHost => 'Čekáme, až hostitel spustí hru...';

  @override
  String get mpLobbyReadyDone => 'HOTOVO!';

  @override
  String get mpModeClassicDesc => 'Tradiční hadí souboj';

  @override
  String get mpModeSpeedDesc => 'Rychlost postupně roste';

  @override
  String get mpModeSurvivalDesc => 'Vyhrává poslední živý had';

  @override
  String get mpModePowerUpDesc => 'Vylepšení na každém kroku!';

  @override
  String get mpStatusWaiting => 'Čeká';

  @override
  String get mpStatusReady => 'Hotovo';

  @override
  String get mpStatusPlaying => 'Hraje';

  @override
  String get mpStatusCrashed => 'Po nárazu';

  @override
  String get mpStatusDisconnected => 'Odpojeno';

  @override
  String get goNoAdAvailable => 'Teď není žádná reklama, zkus to za chvíli';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Dvojnásobek mincí — bonus +$count!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 Bonus za zhlédnutí: +$count mincí!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Mince z denních výzev: +$count!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'SKÓRE DO TURNAJE ODESLÁNO!';

  @override
  String get goRibbonTournamentFailed =>
      'SKÓRE NEODESLÁNO — ZKONTROLUJ PŘIPOJENÍ';

  @override
  String get goRibbonTournamentSubmitting => 'ODESÍLÁME SKÓRE DO TURNAJE…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Před další hrou krátká reklama · +$count mincí';
  }

  @override
  String get goAdNoticeInterstitial => 'Před další hrou poběží krátká reklama';

  @override
  String get adBreakStarting => 'Reklama začíná…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Mince';

  @override
  String get storeTabThemes => 'Motivy';

  @override
  String get storeTabSkins => 'Skiny';

  @override
  String get storeTabTrails => 'Stopy';

  @override
  String get storeTabPowerUps => 'Vylepšení';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '$multiplier× BONUS';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Předplať si Pro, než ti skončí Pro zdarma';

  @override
  String get storeMonthly => 'Měsíční';

  @override
  String get storeYearly => 'Roční';

  @override
  String get storePerMonth => '/měsíc';

  @override
  String get storePerYear => '/rok';

  @override
  String storeFreeTrialBadge(Object days) {
    return '${days}denní zkouška zdarma';
  }

  @override
  String get storeStartFreeTrial => 'Vyzkoušet zdarma';

  @override
  String storePlanDisplayName(Object title) {
    return '$title plán';
  }

  @override
  String get storeVerifyingEllipsis => 'Ověřujeme…';

  @override
  String get storeYoureOnFreePro => 'Máš Pro zdarma!';

  @override
  String get storeFreePro => 'Pro zdarma';

  @override
  String get storeProMonthly => 'Pro (měsíční)';

  @override
  String get storeKeepPro => 'Nech si Pro — předplatit';

  @override
  String get storePromoBadge => 'AKCE';

  @override
  String get storeEndingSoon => 'Brzy končí';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Končí za $days d $hours h';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Končí za $hours h $minutes min';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Končí za $minutes min';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Zahajujeme nákup: $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Předplatné není dostupné. Zkus to později.';

  @override
  String get storePurchaseFailed => 'Nákup se nezdařil. Zkus to znovu.';

  @override
  String get storePurchasePending =>
      'Platba se zpracovává. Nákup se odemkne, jakmile ho obchod potvrdí.';

  @override
  String get storeBuyCoins => 'Koupit mince';

  @override
  String get storeEarnFreeCoins => 'Získej mince zdarma';

  @override
  String get storeEarnPlay => 'Zahraj si hru';

  @override
  String get storeEarnPlayReward => '5 mincí za hru';

  @override
  String get storeEarnDaily => 'Denní přihlášení';

  @override
  String get storeEarnDailyReward => '10–50 mincí denně';

  @override
  String get storeEarnAchievements => 'Úspěchy';

  @override
  String get storeEarnAchievementsReward => '25–100 mincí';

  @override
  String get storeEarnTournaments => 'Turnaje';

  @override
  String get storeEarnTournamentsReward => '100+ mincí';

  @override
  String get storePopularBadge => 'OBLÍBENÉ';

  @override
  String storeBuyItem(Object name) {
    return 'Koupit $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Koupit $coins za $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Koupit – $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Zahajujeme nákup: $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Produkt není dostupný. Zkus to později.';

  @override
  String get storeUnlockedWithPro => 'Odemčeno s Pro';

  @override
  String get storeIncludedWithPro => 'Součást Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'S předplatným máš všechny motivy, co tu vidíš.';

  @override
  String get storeProBannerThemesUpsell =>
      'Předplať si Pro a odemkni všechny motivy — nic dalšího kupovat nemusíš.';

  @override
  String get storeProBannerSkinsOwned =>
      'S předplatným máš všechny skiny, co tu vidíš.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Předplať si Pro a odemkni všechny skiny — nic dalšího kupovat nemusíš.';

  @override
  String get storeProBannerTrailsOwned =>
      'S předplatným máš všechny stopy, co tu vidíš.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Předplať si Pro a odemkni všechny stopy — nic dalšího kupovat nemusíš.';

  @override
  String get storePremiumThemes => 'Prémiové motivy';

  @override
  String get storeFreeThemes => 'Motivy zdarma';

  @override
  String get storeFreeThemesSubtitle =>
      'Vždy k dispozici — vrať se k nim, kdy chceš.';

  @override
  String get storeAllThemesBundle => 'Balíček všech motivů';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Všech 6 prémiových motivů · ušetři 33 %';

  @override
  String get storeRemoveAdsTitle => 'Odstranit reklamy';

  @override
  String get storeRemoveAdsSubtitle =>
      'Jednorázově · bez bannerů a vyskakovacích reklam. Bonusové reklamy zůstanou dobrovolné.';

  @override
  String get storeRemoveAdsOwned => 'BEZ REKLAM';

  @override
  String get storePillVerifying => 'OVĚŘUJEME';

  @override
  String get storePillOwned => 'TVOJE';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'ZDARMA';

  @override
  String get storePillActive => 'AKTIVNÍ';

  @override
  String get storePillApply => 'POUŽÍT';

  @override
  String get storeThemeDescClassic => 'Původní vzhled';

  @override
  String get storeThemeDescModern => 'Čistý a jednoduchý';

  @override
  String get storeThemeDescNeon => 'Zářivé neonové noci';

  @override
  String get storeThemeDescRetro => 'Neonová herna 80. let';

  @override
  String get storeThemeDescSpace => 'Hvězdy a hluboký vesmír';

  @override
  String get storeThemeDescOcean => 'Modř mořských hlubin';

  @override
  String get storeThemeDescCyberpunk => 'Elektrická modrá a růžová';

  @override
  String get storeThemeDescForest => 'Smaragdově zelená džungle';

  @override
  String get storeThemeDescDesert => 'Kaňon a tyrkysové kaktusy';

  @override
  String get storeThemeDescCrystal => 'Ledově křišťálová modř';

  @override
  String get storeThemeDescMiamiNights =>
      'Neony, západ slunce a noci pod palmami';

  @override
  String get promoMiamiTitle => 'NOVÝ MOTIV';

  @override
  String promoMiamiBody(String date) {
    return 'Největší herní premiéra roku si zaslouží západ slunce. Miami Nights je tady: neony, palmy a růžový had. Pro všechny zdarma do $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Opravdu ne? Teď nestojí nic a hrát s ním můžeš do $date. Potom půjde do prodeje.';
  }

  @override
  String get promoMiamiSureYes => 'Dobře, zkusím to';

  @override
  String get promoMiamiSureNo => 'Ne, díky';

  @override
  String get promoMiamiTry => 'Vyzkoušet zdarma';

  @override
  String promoSleightherBody(String date) {
    return 'Sníh, borovice a světýlka na herním poli. Sleighther je pro všechny zdarma do $date, pak zmizí.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Pro všechny zdarma do $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Odemknout $name za $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Ověřujeme nákup: $name…';
  }

  @override
  String get storeThemeNotAvailable => 'Motiv není dostupný. Zkus to později.';

  @override
  String get storeItemNotAvailable => 'Položka není dostupná. Zkus to později.';

  @override
  String storeEquippedToast(Object name) {
    return 'Nasazeno: $name';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Odemknout $name natrvalo za $coins mincí?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name — a je to tvoje!';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Chybí ti ještě $coins mincí.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Tvoje poslední mince se ještě synchronizují. Zkus to za chvilku.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Cena se právě změnila. Podívej se na novou a zkus to znovu.';

  @override
  String get storeWeeklyPicks => 'Výběr týdne';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Stejný výběr i ceny pro všechny. Nový výběr $date.';
  }

  @override
  String get storeWeeklySale => 'SLEVA';

  @override
  String get storeCoinLadder => 'Další za mince';

  @override
  String coinGoalAffordable(String item) {
    return 'Už na to máš: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ na: $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Nákup za mince potřebuje připojení k internetu.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Jsi offline. Nákupy potřebují připojení k internetu.';

  @override
  String get storeOfflineUsdNotice =>
      'Jsi offline, takže ceny ukazujeme v amerických dolarech a mohou se lišit od místních cen. Nákupy potřebují připojení k internetu.';

  @override
  String get storeUsdPricesNotice =>
      'Ceny z obchodu se nenačetly, takže je ukazujeme v amerických dolarech a mohou se lišit od místních cen.';

  @override
  String get storePurchaseNeedsConnection =>
      'Obchod teď není dostupný. Zkontroluj připojení k internetu a zkus to znovu.';

  @override
  String get storeCoinCosmeticBusy =>
      'Obchod je přetížený. Nic se neodečetlo, zkus to znovu.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Tuhle položku teď za mince koupit nejde.';

  @override
  String get dbItemSpeedBoost => 'Zrychlení';

  @override
  String get dbItemXpBoost => '2× XP sezóny · 24 h';

  @override
  String get dbItemThemeDay => 'Prémiový motiv · 1 den';

  @override
  String get storeTrialStart => 'Zkusit na 1 den · 2 reklamy';

  @override
  String get storeTrialOneLeft => 'Zkusit na 1 den · ještě 1 reklama';

  @override
  String get storeTrialHalfToast => 'Ještě jedna reklama a máš to na celý den.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name: na 24 hodin je to tvoje!';
  }

  @override
  String get storePreview => 'Náhled';

  @override
  String get storePreviewTitle => 'Náhled';

  @override
  String get storePreviewInGame => 'Ve hře';

  @override
  String get storePreviewHome => 'Menu';

  @override
  String get storePreviewNote =>
      'Jen ukázka. Nic se nezmění, dokud motiv nekoupíš nebo nepoužiješ.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Další zkouška za $days d';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Máš to ještě $hours h · kup si to natrvalo';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · zbývá $hours h';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Zrychlení zdarma máš v inventáři!';

  @override
  String get storeWatchAdTitle => 'Pusť reklamu — Zrychlení zdarma';

  @override
  String get storeWatchAdReady => 'Přidá ti do výbavy 1 Zrychlení';

  @override
  String get storeWatchAdNotReady => 'Teď není žádná reklama';

  @override
  String get puSpeedBoostDesc =>
      'Rychlejší had a 2× body na 9 sekund (v turnajích bez bonusových bodů).';

  @override
  String get puInvincibilityDesc => '8 sekund procházíš zdmi i vlastním tělem.';

  @override
  String get puScoreMultiplierDesc => 'Dvojnásobné body na 13 sekund.';

  @override
  String get puSlowMotionDesc => 'Zpomalí hru, ať řídíš přesně (10 sekund).';

  @override
  String get puMagnet => 'Magnet';

  @override
  String get puMagnetDesc =>
      'Přitahuje okolní jídlo rovnou do tlamy (10 sekund).';

  @override
  String get puRewind => 'Přetočení';

  @override
  String get puRewindDesc =>
      'Čeká, dokud nenarazíš, a pak tě vrátí o 2 sekundy. Jednou za hru.';

  @override
  String get storePowerUpsInfo =>
      'Kup je za mince a před hrou jedno nabij ve VÝBAVĚ na obrazovce příprav — aktivuje se 5 s po začátku.';

  @override
  String get storePowerUps => 'Vylepšení';

  @override
  String get storePowerUpBundles => 'Balíčky vylepšení';

  @override
  String get storeBundlesSubtitle =>
      'Odemkni několik typů vylepšení se slevou.';

  @override
  String storeOwnedCountBadge(Object count) {
    return '×$count';
  }

  @override
  String get storeInsufficientCoins => 'Nedostatek mincí!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Koupit 1× $name za $cost mincí?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Koupit – $cost mincí';
  }

  @override
  String get storePurchaseFailedRetry => 'Nákup se nezdařil. Zkus to znovu.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name máš ve výbavě!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count mincí';
  }

  @override
  String get storeBuyUpper => 'KOUPIT';

  @override
  String get storeNeedCoins => 'MÁLO MINCÍ';

  @override
  String storeBundleUnlocked(Object name) {
    return 'Odemčeno: $name!';
  }

  @override
  String get modeClassic => 'Klasika';

  @override
  String get modeZen => 'Zen';

  @override
  String get modeSpeedChallenge => 'Rychlostní výzva';

  @override
  String get modeMultiFood => 'Hromada jídla';

  @override
  String get modeSurvival => 'Přežití';

  @override
  String get modeTimeAttack => 'Časovka';

  @override
  String get modePowerUpMadness => 'Šílená vylepšení';

  @override
  String get modePerfectGame => 'Dokonalá hra';

  @override
  String get modeClassicDesc => 'Klasický had se zdmi';

  @override
  String get modeZenDesc => 'Žádné zdi – had projede na druhou stranu';

  @override
  String get modeSpeedChallengeDesc =>
      'Rychlost rychle roste, výzva je maximální';

  @override
  String get modeMultiFoodDesc => 'Na poli je víc jídla najednou';

  @override
  String get modeSurvivalDesc => 'Vydrž co nejdéle s omezeným počtem životů';

  @override
  String get modeTimeAttackDesc => 'Nasbírej co nejvíc bodů v časovém limitu';

  @override
  String get modePowerUpMadnessDesc =>
      'Vylepšení se objevují mnohem častěji — užij si ten chaos';

  @override
  String get modePerfectGameDesc =>
      'Nikdy nevstup na vlastní cestu. Jeden krok na projeté políčko a je konec.';

  @override
  String get diffEasy => 'Lehká';

  @override
  String get diffNormal => 'Normální';

  @override
  String get diffHard => 'Těžká';

  @override
  String get diffEasyDesc =>
      'Pomalejší had na začátek. Skóre se nepočítá do žebříčků.';

  @override
  String get diffNormalDesc => 'Původní tempo Snake Classic.';

  @override
  String get diffHardDesc => 'Začíná rychle a jen zrychluje.';

  @override
  String get themeClassic => 'Klasika';

  @override
  String get themeModern => 'Moderna';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Vesmír';

  @override
  String get themeOcean => 'Oceán';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Les';

  @override
  String get themeDesert => 'Poušť';

  @override
  String get themeCrystal => 'Křišťál';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Limitovaný zimní motiv: padající sníh a světýlka';

  @override
  String get sleightherNotifTitle => 'Sleighther je tady ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Zimní motiv zdarma, jen do $date. Klepni a vyzkoušej ho.';
  }

  @override
  String get dpadLeft => 'Vlevo';

  @override
  String get dpadCenter => 'Uprostřed';

  @override
  String get dpadRight => 'Vpravo';

  @override
  String get mpModeClassicBattle => 'Klasický souboj';

  @override
  String get mpModeSpeedRun => 'Rychlá jízda';

  @override
  String get mpModeSurvivalMode => 'Přežití';

  @override
  String get mpModePowerUpMadnessName => 'Šílená vylepšení';

  @override
  String get commonClose => 'Zavřít';

  @override
  String get commonRetry => 'Zkusit znovu';

  @override
  String get pfSigningOut => 'Odhlašování...';

  @override
  String get pfStatistics => 'Statistiky';

  @override
  String get pfReplays => 'Záznamy';

  @override
  String get pfLoadingStats => 'Načítáme statistiky...';

  @override
  String get pfPowerUps => 'Vylepšení';

  @override
  String get pfUpgradeTitle => 'Přejít na účet Google';

  @override
  String get pfUpgradeSubtitle =>
      'Ulož si postup a synchronizuj ho mezi zařízeními';

  @override
  String get pfBenefitSync => 'Synchronizace postupu';

  @override
  String get pfBenefitSyncSub => 'mezi zařízeními';

  @override
  String get pfBenefitLeaderboards => 'Světové žebříčky';

  @override
  String get pfBenefitLeaderboardsSub => 'soupeř s celým světem';

  @override
  String get pfBenefitSocial => 'Přátelé';

  @override
  String get pfBenefitSocialSub => 'buď ve spojení s ostatními';

  @override
  String get pfSignInGoogle => 'Přihlásit se přes Google';

  @override
  String get pfSignInApple => 'Přihlásit se přes Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uložených záznamů',
      many: '$count uloženého záznamu',
      few: '$count uložené záznamy',
      one: '$count uložený záznam',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Správa účtu';

  @override
  String get pfSignOut => 'Odhlásit se';

  @override
  String get pfDeleteAccount => 'Smazat účet';

  @override
  String get pfDangerZone => 'NEBEZPEČNÁ ZÓNA';

  @override
  String get pfDangerZoneNote =>
      'Trvale smaže tvůj účet i postup. Nejde to vzít zpět.';

  @override
  String get pfAppleUpgradeSuccess => 'Hotovo, máš účet Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Tohle Apple ID už účet má. Odhlas se a pak se přihlas přes Apple.';

  @override
  String get pfUpgradeFailed => 'Účet se nepodařilo převést. Zkus to znovu.';

  @override
  String get pfUpgradeError => 'Při převodu účtu došlo k chybě.';

  @override
  String get pfGoogleUpgradeSuccess => 'Hotovo, máš účet Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Smazat účet?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Tímto trvale smažeš svůj účet a všechno, co k němu patří:\n\n• Rekordy a statistiky\n• Mince a zakoupené položky\n• Motivy, skiny, stopy a vylepšení\n• Postup v Battle Passu a výzvách\n• Místa v žebříčcích a přátele\n\nNejde to vzít zpět. Aktivní předplatné je potřeba zrušit zvlášť v nastavení: $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'obchod s aplikacemi v zařízení';

  @override
  String get pfAccountDeleted => 'Tvůj účet byl trvale smazán.';

  @override
  String get pfDeleteFailed =>
      'Účet se nepodařilo smazat. Zkontroluj připojení a zkus to znovu.';

  @override
  String get pfDeleteForever => 'Smazat navždy';

  @override
  String get pfSignOutBody =>
      'Opravdu se chceš odhlásit?\n\nTvůj postup zůstane uložený, pokud používáš přihlášení přes Google.';

  @override
  String get pfSignedOut => 'Odhlášení proběhlo 👋';

  @override
  String get stLoading => 'Načítáme statistiky...';

  @override
  String get stPerformanceOverview => 'Přehled výkonu';

  @override
  String get stTotalGames => 'Her celkem';

  @override
  String get stWinStreak => 'Série výher';

  @override
  String get stGameActivity => 'Herní aktivita';

  @override
  String get stLongestGame => 'Nejdelší hra';

  @override
  String get stHighestLevel => 'Nejvyšší úroveň';

  @override
  String get stPerfectGames => 'Dokonalé hry';

  @override
  String get stFoodPowerUps => 'Jídlo a vylepšení';

  @override
  String get stPowerUpsUsed => 'Použitá vylepšení';

  @override
  String get stFavoriteFood => 'Oblíbené jídlo';

  @override
  String get stFavoritePowerUp => 'Oblíbené vylepšení';

  @override
  String get stPerformanceTrends => 'Vývoj výkonu';

  @override
  String get stOverallTrend => 'Celkový vývoj';

  @override
  String get stRecentAverage => 'Nedávný průměr';

  @override
  String get stBestRecent => 'Nedávné maximum';

  @override
  String get stConsistency => 'Stálost';

  @override
  String get stPlayPatterns => 'Herní návyky (posledních 7 dní)';

  @override
  String get stWeeklyTime => 'Čas za týden';

  @override
  String get stMostActiveDay => 'Nejaktivnější den';

  @override
  String get stDailyActivity => 'Denní aktivita';

  @override
  String get stAchievementProgress => 'Postup v úspěších';

  @override
  String get stResetStatistics => 'VYNULOVAT STATISTIKY';

  @override
  String get stResetTitle => 'Vynulovat statistiky?';

  @override
  String get stResetBody =>
      'Tímto trvale smažeš všechny svoje herní statistiky. Nejde to vzít zpět.';

  @override
  String get stReset => 'Vynulovat';

  @override
  String get stNA => '–';

  @override
  String get stExcellent => 'Skvělé';

  @override
  String get stGood => 'Dobré';

  @override
  String get stFair => 'Průměrné';

  @override
  String get stPoor => 'Slabé';

  @override
  String get stNone => 'Žádné';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'posledních $count her',
      many: 'posledních $count hry',
      few: 'poslední $count hry',
      one: 'poslední $count hra',
    );
    return 'Postup ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return 'Hotovo $percent';
  }

  @override
  String get stInsights => 'Rozbor výkonu';

  @override
  String get stInsightPlayMore => 'Hraj víc a dostaneš rozbor svého výkonu!';

  @override
  String get stInsightImproving => 'Skvělá práce! Tvůj výkon jde nahoru.';

  @override
  String get stInsightAboveAverage =>
      'Tvoje poslední hry jsou vysoko nad tvým průměrem.';

  @override
  String get stInsightDeclined =>
      'Tvůj výkon v poslední době klesl. Zkus víc trénovat.';

  @override
  String get stInsightPractice =>
      'Zaměř se na vyhýbání nárazům a plánuj tahy dopředu.';

  @override
  String get stInsightStable => 'Tvůj výkon je stabilní. Zkus se posunout dál!';

  @override
  String get stInsightPotential =>
      'Máš na vysoké skóre – zapracuj na stálosti.';

  @override
  String get stInsightSolid => 'V posledních hrách si držíš solidní výkon.';

  @override
  String get frTitle => 'Přátelé';

  @override
  String get frBlockedUsers => 'Blokovaní hráči';

  @override
  String get frSearchHint => 'Hledej podle jména či e-mailu...';

  @override
  String get frSearching => 'Hledáme...';

  @override
  String get frSearchTitle => 'Najdi přátele';

  @override
  String get frSearchSubtitle => 'Zadej jméno nebo e-mail a najdi přátele';

  @override
  String get frNoUsersFound => 'Nikdo nenalezen';

  @override
  String get frNoUsersFoundSub => 'Zkus jiné jméno nebo e-mail';

  @override
  String get frRequests => 'Žádosti';

  @override
  String get frSearch => 'Hledat';

  @override
  String get frNoCacheYet => 'Zatím nic uloženého';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Aktuální $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · obnovení selhalo, zkus to klepnutím znovu';
  }

  @override
  String get frJustNow => 'právě teď';

  @override
  String frSecondsAgo(Object count) {
    return 'před $count s';
  }

  @override
  String frMinutesAgo(Object count) {
    return 'před $count min';
  }

  @override
  String frHoursAgo(Object count) {
    return 'před $count h';
  }

  @override
  String frDaysAgo(Object count) {
    return 'před $count d';
  }

  @override
  String get frLoadingFriends => 'Načítáme přátele...';

  @override
  String get frNoFriendsYet => 'Zatím bez přátel';

  @override
  String get frNoFriendsSub => 'Vyhledej hráče a přidej si je do přátel!';

  @override
  String get frNoRequests => 'Žádné žádosti o přátelství';

  @override
  String get frNoRequestsSub => 'Žádosti o přátelství se objeví tady';

  @override
  String get frChallengeMenu => 'Vyzvat na zápas';

  @override
  String get frViewProfile => 'Zobrazit profil';

  @override
  String get frRemoveFriend => 'Odebrat z přátel';

  @override
  String get frBlockUser => 'Zablokovat hráče';

  @override
  String frReceivedHeader(Object count) {
    return 'Přijaté ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Odeslané ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count her',
      many: '$count hry',
      few: '$count hry',
      one: '$count hra',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Odesláno $date';
  }

  @override
  String get frPending => 'Čeká';

  @override
  String get frCancelRequest => 'Zrušit žádost';

  @override
  String get frReject => 'Odmítnout';

  @override
  String get frAccept => 'Přijmout';

  @override
  String get frAlreadyFriends => '✓ Přátelé';

  @override
  String get frAddFriend => 'Přidat';

  @override
  String get frSendRequestFailed =>
      'Žádost o přátelství se nepodařilo odeslat — zkontroluj připojení';

  @override
  String get frAcceptFailed =>
      'Žádost se nepodařilo přijmout — zkontroluj připojení a zkus to znovu';

  @override
  String get frRejectFailed =>
      'Žádost se nepodařilo odmítnout — zkontroluj připojení a zkus to znovu';

  @override
  String get frCancelFailed =>
      'Žádost se nepodařilo zrušit — zkontroluj připojení a zkus to znovu';

  @override
  String get frBlockFailed =>
      'Hráče se nepodařilo zablokovat — zkontroluj připojení a zkus to znovu';

  @override
  String get frSignInSocial => 'Přihlas se, přidávej si přátele a hrajte spolu';

  @override
  String get frRequestSent => 'Žádost o přátelství odeslána!';

  @override
  String get frRequestAccepted => 'Žádost o přátelství přijata!';

  @override
  String get frRequestRejected => 'Žádost o přátelství odmítnuta';

  @override
  String get frRequestCancelled => 'Žádost o přátelství zrušena';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Výzva odeslána: $name!';
  }

  @override
  String get frChallengeFailed => 'Výzvu se nepodařilo odeslat — zkus to znovu';

  @override
  String frBlocked(Object name) {
    return 'Blokováno: $name';
  }

  @override
  String frUnblocked(Object name) {
    return 'Odblokováno: $name';
  }

  @override
  String get frUnblockFailed => 'Odblokování se nezdařilo — zkus to znovu';

  @override
  String frRemoved(Object name) {
    return 'Odebráno z přátel: $name';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Zablokovat: $name?';
  }

  @override
  String get frBlockBody =>
      'Zmizí z tvých přátel a nebude ti moct posílat žádosti o přátelství ani výzvy na zápas. O zablokování se nedozví.';

  @override
  String get frBlock => 'Zablokovat';

  @override
  String get frNoBlocked => 'Nikoho neblokuješ.';

  @override
  String get frUnblock => 'Odblokovat';

  @override
  String frHighScoreLine(Object score) {
    return 'Rekord: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Her celkem: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Úr.: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Stav: „$status“';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Odebrat hráče $name z přátel?';
  }

  @override
  String get frRemove => 'Odebrat';

  @override
  String get frLeaderboardSubtitle => 'Soupeř s přáteli';

  @override
  String get frLoadingLeaderboard => 'Načítáme žebříček...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Přidej si přátele a uvidíš svůj soukromý žebříček!';

  @override
  String get frAddFriends => 'Přidat přátele';

  @override
  String get tnTitle => 'Turnaje';

  @override
  String get tnActive => 'Aktivní';

  @override
  String get tnHistory => 'Historie';

  @override
  String get tnMyStats => 'Moje statistiky';

  @override
  String get tnLoading => 'Načítáme turnaje...';

  @override
  String get tnNoActive => 'Žádné aktivní turnaje';

  @override
  String get tnNoActiveSub => 'Koukni později, nové turnaje přibudou!';

  @override
  String get tnNoHistory => 'Žádná historie turnajů';

  @override
  String get tnNoHistorySub => 'Zapoj se do turnajů a uvidíš tu svou historii!';

  @override
  String get tnNoStats => 'Žádné turnajové statistiky';

  @override
  String get tnNoStatsSub => 'Hraj turnaje a sleduj, jak se zlepšuješ!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return 'Hráči: $current/$max';
  }

  @override
  String get tnJoined => 'Účastníš se';

  @override
  String tnBestScoreChip(Object score) {
    return 'Rekord: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return '$rank. místo – $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odměn k vyzvednutí',
      many: '$count odměny k vyzvednutí',
      few: '$count odměny k vyzvednutí',
      one: '$count odměna k vyzvednutí',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Zobrazit více →';

  @override
  String get tnOverviewCard => 'Přehled turnajů';

  @override
  String get tnWins => 'Výhry';

  @override
  String get tnTopThree => 'Umístění v top 3';

  @override
  String get tnBestScore => 'Nejlepší skóre';

  @override
  String get tnDetailedStats => 'Podrobné statistiky';

  @override
  String get tnTotalAttempts => 'Pokusů celkem';

  @override
  String get tnWinRate => 'Úspěšnost';

  @override
  String tnPercentValue(Object value) {
    return '$value %';
  }

  @override
  String get tnAvgPerformance => 'Průměrný výkon';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent %';
  }

  @override
  String get tnNotFound => 'Turnaj nenalezen';

  @override
  String get tnLoadFailed => 'Turnaj se nepodařilo načíst';

  @override
  String get tnLoadingTournament => 'Načítáme turnaj...';

  @override
  String get tnGoBack => 'Zpět';

  @override
  String get tnParticipating => 'Jsi ve hře!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Nejlepší skóre: $score • Pokusy: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return '$rank. místo';
  }

  @override
  String get tnOverview => 'Přehled';

  @override
  String get tnLeaderboard => 'Žebříček';

  @override
  String get tnRules => 'Pravidla';

  @override
  String get tnLeaderboardFailed => 'Žebříček se nepodařilo načíst';

  @override
  String get tnCheckConnection => 'Zkontroluj připojení a zkus to znovu.';

  @override
  String get tnNoParticipants => 'Zatím bez účastníků';

  @override
  String get tnBeFirst => 'Zapoj se jako první!';

  @override
  String get tnDescription => 'Popis';

  @override
  String get tnRewards => 'Odměny';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pokusů',
      many: '$count pokusu',
      few: '$count pokusy',
      one: '$count pokus',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Pravidla turnaje';

  @override
  String get tnScoringSystem => 'Bodování';

  @override
  String get tnScoringBody =>
      'Do konečného pořadí se počítá tvoje nejvyšší skóre za dobu turnaje. Hrát můžeš víckrát a skóre si vylepšit.';

  @override
  String get tnJoining => 'PŘIPOJUJEME…';

  @override
  String get tnJoin => 'VSTOUPIT DO TURNAJE';

  @override
  String get tnPlayNow => 'HRÁT';

  @override
  String get tnProUnlimited => 'Pro · Neomezené vstupy';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Zbývající vstupy: $count';
  }

  @override
  String get tnNoEntries => 'Nemáš vstup — koupíš ho klepnutím na VSTOUPIT';

  @override
  String tnStarts(Object time) {
    return 'Začne $time';
  }

  @override
  String get tnRule1 => 'Skóre se počítá jen z her odehraných během turnaje';

  @override
  String get tnRule2 =>
      'Hrát můžeš víckrát – počítá se jen tvoje nejvyšší skóre';

  @override
  String get tnRule3 => 'K účasti je potřeba se přihlásit';

  @override
  String get tnRule4 => 'O konečném pořadí se rozhodne na konci turnaje';

  @override
  String get tnRuleSpeed => 'Hra každých 10 bodů prudce zrychlí';

  @override
  String get tnRuleSurvival =>
      'Skóre se počítá z času přežití, ne ze snědeného jídla';

  @override
  String get tnRuleNoWalls =>
      'Had nenarazí do zdi, ale projede na druhou stranu';

  @override
  String get tnRulePowerUps => 'Vylepšení se objevují každých 5 sekund';

  @override
  String get tnRulePerfect => 'Jakýkoli náraz hru hned ukončí';

  @override
  String get tnRuleClassic => 'Platí běžná pravidla hada';

  @override
  String get tnJoinSuccess => 'Jsi v turnaji!';

  @override
  String get tnJoinFailed => 'Vstup do turnaje se nezdařil';

  @override
  String get tnJoinError => 'Chyba při vstupu do turnaje';

  @override
  String get tnTierBronze => 'Bronz';

  @override
  String get tnTierSilver => 'Stříbro';

  @override
  String get tnTierGold => 'Zlato';

  @override
  String get tnEntryRequired => 'Je potřeba vstup';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Do tohoto turnaje potřebuješ vstup: $tier.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Vstupy $tier: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'S předplatným Pro máš neomezený přístup k turnajům.';

  @override
  String get tnFreeBronzeAdded => '🎉 Máš bronzový vstup do turnaje zdarma!';

  @override
  String get tnFreeEntryAd => 'Vstup zdarma (reklama)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Koupit vstup $tier – $price';
  }

  @override
  String get acLocked => 'Zamčeno';

  @override
  String acPercentComplete(Object percent) {
    return 'Hotovo $percent %';
  }

  @override
  String get acEmpty => 'Žádné úspěchy';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Nedávné';

  @override
  String get rpBest => 'Nejlepší';

  @override
  String get rpCrashes => 'Nárazy';

  @override
  String get rpLoading => 'Načítáme záznamy...';

  @override
  String get rpNoRecent => 'Žádné nedávné záznamy';

  @override
  String get rpNoBest => 'Žádné rekordní záznamy';

  @override
  String get rpNoCrashes => 'Žádné záznamy nárazů';

  @override
  String get rpEmptySub => 'Zahraj si a záznamy se tu objeví!';

  @override
  String get rpScore => 'Skóre';

  @override
  String get rpDuration => 'Délka hry';

  @override
  String get rpFood => 'Jídlo';

  @override
  String get rpFrames => 'Snímky';

  @override
  String get rpMaxLength => 'Max. délka';

  @override
  String get rpWatch => 'Přehrát';

  @override
  String get rpYesterday => 'Včera';

  @override
  String get rpDeleteTitle => 'Smazat záznam';

  @override
  String rpDeleteBody(Object date) {
    return 'Smazat záznam z $date?';
  }

  @override
  String get rpDelete => 'Smazat';

  @override
  String get rpDeleted => 'Záznam smazán';

  @override
  String get rpDeleteFailed => 'Záznam se nepodařilo smazat';

  @override
  String get lbWeeklySub =>
      'Podle nejlepšího skóre z jedné hry tento týden (nuluje se v neděli)';

  @override
  String get lbLoadingGlobal => 'Načítáme světový žebříček...';

  @override
  String get lbLoadingWeekly => 'Načítáme týdenní žebříček...';

  @override
  String get lbNoScores => 'Zatím žádné skóre';

  @override
  String get lbNoWeekly => 'Tento týden zatím žádné skóre';

  @override
  String get lbPlayThisWeek => 'Zahraj si tento týden a budeš tu!';

  @override
  String get lbAnonymous => 'Anonym';

  @override
  String get lbPts => 'b.';

  @override
  String bpClaimedToast(Object name) {
    return 'Máš: $name!';
  }

  @override
  String get bpLoading => 'Načítáme Battle Pass...';

  @override
  String get bpXpEarned => '+50 XP do Battle Passu!';

  @override
  String bpHoursLeft(Object hours) {
    return 'zbývá $hours h';
  }

  @override
  String get bpSeasonCompleteUpper => 'SEZÓNA DOKONČENA';

  @override
  String get bpSeasonCosmicSerpent => 'Sezóna kosmického hada';

  @override
  String get bpUnlockedEverything => 'Máš odemčené všechny stupně této sezóny.';

  @override
  String bpTierN(Object tier) {
    return 'Stupeň $tier';
  }

  @override
  String get bpUnlockWithPro => 'ODEMKNOUT S PRO';

  @override
  String get bpAvailableNow => 'K DISPOZICI';

  @override
  String bpTierAbbrev(Object tier) {
    return 'S$tier';
  }

  @override
  String get bpClaim => 'VZÍT SI';

  @override
  String get bpPremiumWaiting => 'Čekají na tebe prémiové odměny';

  @override
  String get bpSubscribeToClaim => 'Předplať si Pro a jsou tvoje.';

  @override
  String get bpHideTiers => 'Skrýt stupně';

  @override
  String bpViewAllTiers(Object count) {
    return 'Všechny stupně ($count)';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'STUPEŇ $tier';
  }

  @override
  String get bpUnlocked => 'Odemčeno';

  @override
  String bpReachTier(Object tier) {
    return 'Odemkne se na stupni $tier';
  }

  @override
  String get bpBetweenSeasons => 'Mezi sezónami';

  @override
  String get bpNoSeasonBody =>
      'Teď žádný Battle Pass neběží — další sezóna začne automaticky. Brzy se vrať.';

  @override
  String get bpCheckNewSeason => 'Zjistit novou sezónu';

  @override
  String get pbActiveSub => 'Máš přístup ke všem prémiovým funkcím';

  @override
  String get pbYourPlan => 'Tvůj plán';

  @override
  String get pbPlanMonthly => 'Měsíční';

  @override
  String get pbPlanYearly => 'Roční';

  @override
  String pbRenewsOn(Object date) {
    return 'Obnoví se $date';
  }

  @override
  String get pbSwitchToYearly => 'Přejít na roční';

  @override
  String get pbSwitchToMonthly => 'Přejít na měsíční';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Začne dnes. Zbytek tohoto měsíce ti započítáme a rok vyjde levněji než 12 měsíců.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Začne, až skončí tvůj zaplacený rok. Dnes nic neplatíš.';

  @override
  String get pbManageSubscription => 'Spravovat předplatné';

  @override
  String get pbManageBlurb => 'Zrušení nebo změna platby v obchodě';

  @override
  String get pbSwitchedToYearly => 'Teď máš roční plán';

  @override
  String get pbSwitchedToMonthly =>
      'Měsíční plán začne po skončení tohoto období';

  @override
  String get pbAllUnlocked => 'Všechno níže je tvoje';

  @override
  String get pbFeatLucky => 'Šťastná ruka — víc speciálního jídla';

  @override
  String get pbFeatLuckyDesc =>
      '+50 % šance na vzácné speciální jídlo za 50 bodů v každé hře';

  @override
  String get pbFeatPowerUps => 'Víc vylepšení ve hře';

  @override
  String get pbFeatPowerUpsDesc => 'O 30 % častější vylepšení na herním poli';

  @override
  String get pbFeatTournament => 'Turnaje';

  @override
  String get pbFeatTournamentDesc =>
      'S Pro máš vstup do všech turnajů zdarma a navíc každé zúčtovací období bronzový, stříbrný a zlatý vstup — ty ti zůstanou';

  @override
  String get pbNotAvailable => 'Prémiové předplatné není dostupné';

  @override
  String get eaTitleSignIn => 'Přihlášení e-mailem';

  @override
  String get eaExplainer =>
      'Přidej si k účtu e-mail a heslo. Pak můžeš nakupovat, obnovit vše po přeinstalaci a přihlásit se z jakéhokoli zařízení.';

  @override
  String get eaLinkExisting => 'Propojit existující';

  @override
  String get eaSignIn => 'Přihlásit se';

  @override
  String get eaCreateAccount => 'Vytvořit účet';

  @override
  String get eaForgotPassword => 'Zapomenuté heslo?';

  @override
  String get eaLinkToExisting => 'Propojit s existujícím účtem';

  @override
  String get eaMinChars => 'Alespoň 8 znaků';

  @override
  String eaMinCharsN(Object count) {
    return 'Minimální počet znaků: $count';
  }

  @override
  String get eaCreateAndLink => 'Vytvořit a propojit účet';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'Zadej e-mail';

  @override
  String get eaEmailInvalid => 'Zadej platný e-mail';

  @override
  String get eaPassword => 'Heslo';

  @override
  String get eaPasswordRequired => 'Zadej heslo';

  @override
  String get eaForgotFirst =>
      'Nejdřív nahoře zadej e-mail, pak klepni na Zapomenuté heslo.';

  @override
  String eaResetSent(Object email) {
    return 'E-mail pro obnovení hesla odeslán na $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Tahle e-mailová adresa není platná.';

  @override
  String get eaErrDisabled => 'Tento účet byl deaktivován.';

  @override
  String get eaErrNoAccount => 'K tomuto e-mailu neexistuje žádný účet.';

  @override
  String get eaErrWrongCreds => 'Špatný e-mail nebo heslo.';

  @override
  String get eaErrEmailInUse =>
      'Účet s tímto e-mailem už existuje. Zkus se radši přihlásit.';

  @override
  String get eaErrWeakPassword => 'Heslo je moc slabé. Použij alespoň 8 znaků.';

  @override
  String get eaErrNotEnabled =>
      'Přihlášení e-mailem a heslem není zapnuté. Napiš podpoře.';

  @override
  String get eaErrTooMany =>
      'Příliš mnoho pokusů. Počkej pár minut a zkus to znovu.';

  @override
  String get eaErrNetwork => 'Chyba sítě. Zkontroluj připojení.';

  @override
  String get eaErrAlreadyLinked =>
      'Tenhle účet už je propojený s e-mailem a heslem.';

  @override
  String get eaErrRecentLogin =>
      'Kvůli bezpečnosti se před propojením znovu přihlas.';

  @override
  String get eaErrGeneric => 'Něco se pokazilo. Zkus to znovu.';

  @override
  String get faChooseHow => 'Vyber si, jak chceš hrát:';

  @override
  String get faSigningIn => 'Přihlašujeme tě...';

  @override
  String get faSignInEmail => 'Přihlásit se e-mailem';

  @override
  String get faContinueGuest => 'Pokračovat jako host';

  @override
  String get faReviewNote =>
      'Než budeš pokračovat, přečti si Zásady ochrany soukromí a Podmínky použití';

  @override
  String get faAgreeCheckbox =>
      'Mám přečtené Zásady ochrany soukromí a Podmínky použití a souhlasím s nimi';

  @override
  String get faContinueToSignIn => 'Pokračovat k přihlášení';

  @override
  String get faAppleFailed =>
      'Přihlášení přes Apple se nezdařilo. Zkus to znovu.';

  @override
  String get faGoogleFailed =>
      'Přihlášení přes Google se nezdařilo. Zkus to znovu.';

  @override
  String get faUnexpected => 'Došlo k neočekávané chybě. Zkus to znovu.';

  @override
  String get faGuestFailed => 'Vstup jako host se nezdařil. Zkus to znovu.';

  @override
  String get ldInitializing => 'Spouštíme Snake Classic...';

  @override
  String get ldStepCore => 'Spouštíme základní systémy...';

  @override
  String get ldStepProfile => 'Vytváříme tvůj profil hráče...';

  @override
  String get ldStepPrefs => 'Načítáme tvoje nastavení...';

  @override
  String get ldStepCloud => 'Synchronizujeme s cloudem...';

  @override
  String get ldStepGameData => 'Načítáme herní data...';

  @override
  String get ldStepAudio => 'Ladíme zvuk...';

  @override
  String get ldStepAds => 'Připravujeme odměny...';

  @override
  String get ldStepSetup => 'Kontrolujeme nastavení...';

  @override
  String get ldWelcome => 'Vítej!';

  @override
  String get ldReady => 'Můžeme hrát!';

  @override
  String ldInitFailed(Object error) {
    return 'Spuštění selhalo: $error';
  }

  @override
  String get ldRetrying => 'Zkoušíme spuštění znovu...';

  @override
  String get ldInitFailedUpper => 'SPUŠTĚNÍ SELHALO';

  @override
  String get ldRetryUpper => 'ZKUSIT ZNOVU';

  @override
  String get pgPreparing => 'PŘIPRAVUJEME ARÉNU';

  @override
  String get pgTournamentMode => 'REŽIM TURNAJE';

  @override
  String get pgDPadControls => 'Ovládání D-padem';

  @override
  String get pgSwipeControls => 'Ovládání tahy';

  @override
  String get pgLevel => 'ÚROVEŇ';

  @override
  String get pgBest => 'REKORD';

  @override
  String get pgGames => 'HRY';

  @override
  String get pgTapToStart => 'KLEPNI KAMKOLI A ZAČNI';

  @override
  String get wtWelcomeTitle => 'Vítej ve hře!';

  @override
  String get wtWelcomeMsg =>
      'Naučíme se hrát Snake Classic. Tenhle krátký návod ti ukáže základy.';

  @override
  String get wtHudTitle => 'Informace o hře';

  @override
  String get wtHudMsg =>
      'Horní lišta ukazuje skóre, úroveň a rekord. Sleduj při hře, jak si vedeš!';

  @override
  String get wtControlsTitle => 'Řízení';

  @override
  String get wtControlsMsg =>
      'Směr měníš tahem po poli, D-padem, tlačítky zatáčení nebo páčkou na displeji, případně šipkami na klávesnici. Svůj styl si vyber v Nastavení → Ovládání nebo v menu pauzy.';

  @override
  String get wtPracticeRightTitle => 'Zkus to — zatoč DOPRAVA';

  @override
  String get wtPracticeRightMsg =>
      'Pokračuj zatočením doprava. Funguje tah, D-pad i šipky.';

  @override
  String get wtPracticeUpTitle => 'Paráda — a teď NAHORU';

  @override
  String get wtPracticeUpMsg => 'Pokračuj zatočením nahoru.';

  @override
  String get wtFoodTitle => 'Jez a rosteš';

  @override
  String get wtFoodMsg =>
      'Naveď hada na jídlo, které se objeví na poli. Každé sousto ho prodlouží!';

  @override
  String get wtComboTitle => 'Tvoř komba';

  @override
  String get wtComboMsg =>
      'Jez bez nárazu a tvoř kombo. Za 5 soust máš 1,5×, za 10 máš 2×, za 20 máš 3×. Ohnivý ukazatel u skóre se rozpaluje a pulzuje, jak kombo roste.';

  @override
  String get wtPowerUpsTitle => 'Vylepšení';

  @override
  String get wtPowerUpsMsg =>
      'Občas se objeví třpytivá ikona — sněz ji a vylepšení se zapne. Kroužek kolem ikony ubývá s časem a v pauze se zastaví.';

  @override
  String get wtWallsTitle => 'Pozor na zdi!';

  @override
  String get wtWallsMsg =>
      'Nenaraz do okraje pole – náraz do zdi znamená konec hry!';

  @override
  String get wtSelfTitle => 'Nenaraz do sebe!';

  @override
  String get wtSelfMsg =>
      'Čím je had delší, tím víc dávej pozor na jeho vlastní tělo!';

  @override
  String get wtPauseTitle => 'Pauza kdykoli';

  @override
  String get wtPauseMsg =>
      'Klepni na ikonu pauzy a hra se zastaví. Pak můžeš pokračovat, začít znovu, otevřít Průvodce hrou, přehrát si návod, změnit ovládání nebo zapnout Skokový pohyb.';

  @override
  String get wtReadyTitle => 'A je to!';

  @override
  String get wtReadyMsg =>
      'Hodně štěstí! V menu pauzy najdeš Průvodce hrou s informacemi o kombech, vylepšeních, režimech i nárazech. V Profilu uvidíš, jak se ti odemykají úspěchy.';

  @override
  String get wtStartPlaying => 'Začít hrát!';

  @override
  String get wtSkipTutorial => 'Přeskočit návod';

  @override
  String get wtSwipeRightUpper => 'ZATOČ DOPRAVA';

  @override
  String get wtSwipeLeftUpper => 'ZATOČ DOLEVA';

  @override
  String get wtSwipeUpUpper => 'ZATOČ NAHORU';

  @override
  String get wtSwipeDownUpper => 'ZATOČ DOLŮ';

  @override
  String get wtSwipeAnywhereScreen => 'Tah, D-pad nebo šipky';

  @override
  String get wtSwipeAnywhere => 'Jsi na tahu!';

  @override
  String get wtGotIt => 'Jasně!';

  @override
  String get wtNext => 'Další';

  @override
  String get wtSkip => 'Přeskočit';

  @override
  String get wtWaiting => 'Čekáme...';

  @override
  String get hwDailyTitle => 'Denní výzvy';

  @override
  String get hwDailyMsg =>
      'Plň denní výzvy a získej bonusové mince a odměny. Nové výzvy každý den!';

  @override
  String get hudTournamentBadge => 'TURNAJ';

  @override
  String get poStore => 'Obchod';

  @override
  String get poSnapOn => 'SKOKY: ZAP.';

  @override
  String get poSnapOff => 'SKOKY: VYP.';

  @override
  String get updateReadyTitle => 'Je tu aktualizace';

  @override
  String get updateReadyRestart => 'Restartovat';

  @override
  String get poUpdateReady => 'RESTARTUJ A AKTUALIZUJ';

  @override
  String get poHowToPlay => 'JAK HRÁT';

  @override
  String get poGameGuide => 'PRŮVODCE HROU';

  @override
  String get dcTitle => 'Denní výzvy';

  @override
  String get dcNoChallenges => 'Žádné výzvy';

  @override
  String get dcAllComplete => 'Vše splněno!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · sestavení $build';
  }

  @override
  String get crTagline => 'Klasický had v novém kabátě.';

  @override
  String get crChipModes => 'Režimy';

  @override
  String get crChipAchievements => 'Úspěchy';

  @override
  String get crChipDaily => 'Denní';

  @override
  String get crChipLeaderboards => 'Žebříčky';

  @override
  String get crChipCosmetics => 'Vzhled';

  @override
  String get crCraftedBy => 'Vytváří';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Všechna práva vyhrazena';
  }

  @override
  String get gbSpeedNormal => 'Normálně';

  @override
  String get gbSpeedFast => 'Rychle';

  @override
  String get gbSpeedFaster => 'Rychleji';

  @override
  String get gbSpeedBlazing => 'Bleskově';

  @override
  String get gbSpeedInsane => 'Šíleně';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Délka';

  @override
  String get gbSpeed => 'Rychlost';

  @override
  String get rarityCommon => 'Běžný';

  @override
  String get rarityRare => 'Vzácný';

  @override
  String get rarityEpic => 'Epický';

  @override
  String get rarityLegendary => 'Legendární';

  @override
  String get rarityDiamond => 'Diamantový';

  @override
  String get achTitleFirstBite => 'První kousnutí';

  @override
  String get achDescFirstBite => 'Získej svůj první bod';

  @override
  String get achTitleGettingStarted => 'Slibný začátek';

  @override
  String get achDescGettingStarted => 'Získej 100 bodů';

  @override
  String get achTitleHighScorer => 'Sběrač bodů';

  @override
  String get achDescHighScorer => 'Získej 500 bodů v jedné hře';

  @override
  String get achTitleMasterScorer => 'Mistr bodování';

  @override
  String get achDescMasterScorer => 'Získej 1 000 bodů v jedné hře';

  @override
  String get achTitleLegendaryScorer => 'Legenda bodování';

  @override
  String get achDescLegendaryScorer => 'Získej 2 000 bodů v jedné hře';

  @override
  String get achTitleFirstGame => 'První hra';

  @override
  String get achDescFirstGame => 'Zahraj si první hru';

  @override
  String get achTitleRegularPlayer => 'Pravidelný hráč';

  @override
  String get achDescRegularPlayer => 'Odehraj 10 her';

  @override
  String get achTitleDedicatedPlayer => 'Věrný hráč';

  @override
  String get achDescDedicatedPlayer => 'Odehraj 50 her';

  @override
  String get achTitleSnakeEnthusiast => 'Hadí nadšenec';

  @override
  String get achDescSnakeEnthusiast => 'Odehraj 100 her';

  @override
  String get achTitleSnakeAddict => 'Závislost na hadovi';

  @override
  String get achDescSnakeAddict => 'Odehraj 500 her';

  @override
  String get achTitleSurvivor => 'Přeživší';

  @override
  String get achDescSurvivor => 'Přežij 60 sekund';

  @override
  String get achTitleEndurance => 'Výdrž';

  @override
  String get achDescEndurance => 'Přežij 2 minuty';

  @override
  String get achTitleMarathon => 'Maraton';

  @override
  String get achDescMarathon => 'Přežij 5 minut';

  @override
  String get achTitleNoWalls => 'Zdem se vyhni';

  @override
  String get achDescNoWalls => 'Odehraj 5 her bez nárazu do zdi';

  @override
  String get achTitleSpeedster => 'Rychlík';

  @override
  String get achDescSpeedster => 'Dosáhni úrovně 10 (maximální rychlost)';

  @override
  String get achTitlePerfectionist => 'Perfekcionista';

  @override
  String get achDescPerfectionist => 'Dokonči hru bez nárazu do sebe';

  @override
  String get achTitleAllFoodTypes => 'Gurmán';

  @override
  String get achDescAllFoodTypes => 'Sněz v jedné hře všechny 3 druhy jídla';

  @override
  String get achTitleHalfGrand => 'Pět litrů';

  @override
  String get achDescHalfGrand => 'Získej 5 000 bodů v jedné hře';

  @override
  String get achTitleScoreSniper => 'Bodový ostrostřelec';

  @override
  String get achDescScoreSniper => 'Získej 10 000 bodů v jedné hře';

  @override
  String get achTitleFiveDigitClub => 'Pěticiferný klub';

  @override
  String get achDescFiveDigitClub => 'Získej 25 000 bodů v jedné hře';

  @override
  String get achTitleScoreTycoon => 'Bodový magnát';

  @override
  String get achDescScoreTycoon => 'Získej 50 000 bodů v jedné hře';

  @override
  String get achTitleScoreGod => 'Bůh skóre';

  @override
  String get achDescScoreGod => 'Získej 100 000 bodů v jedné hře';

  @override
  String get achTitlePointCollector => 'Sbírka bodů';

  @override
  String get achDescPointCollector => 'Nasbírej celkem 10 000 bodů';

  @override
  String get achTitlePointHoarder => 'Křeček na body';

  @override
  String get achDescPointHoarder => 'Nasbírej celkem 100 000 bodů';

  @override
  String get achTitleHalfMillionClub => 'Půlmilionový klub';

  @override
  String get achDescHalfMillionClub => 'Nasbírej celkem 500 000 bodů';

  @override
  String get achTitlePointMillionaire => 'Bodový milionář';

  @override
  String get achDescPointMillionaire => 'Nasbírej celkem 1 000 000 bodů';

  @override
  String get achTitleDecamillionaire => 'Multimilionář';

  @override
  String get achDescDecamillionaire => 'Nasbírej celkem 10 000 000 bodů';

  @override
  String get achTitleSnakeVeteran => 'Hadí veterán';

  @override
  String get achDescSnakeVeteran => 'Odehraj 1 000 her';

  @override
  String get achTitleSnakeLegend => 'Hadí legenda';

  @override
  String get achDescSnakeLegend => 'Odehraj 5 000 her';

  @override
  String get achTitleIronWill => 'Železná vůle';

  @override
  String get achDescIronWill => 'Přežij 10 minut v jedné hře';

  @override
  String get achTitleEternalSnake => 'Věčný had';

  @override
  String get achDescEternalSnake => 'Přežij 20 minut v jedné hře';

  @override
  String get achTitleTimeLord => 'Pán času';

  @override
  String get achDescTimeLord => 'Přežij 30 minut v jedné hře';

  @override
  String get achTitleFirstBiteSnack => 'Malá svačinka';

  @override
  String get achDescFirstBiteSnack => 'Sněz 5 soust v jedné hře';

  @override
  String get achTitleHungrySnake => 'Hladový had';

  @override
  String get achDescHungrySnake => 'Sněz 20 soust v jedné hře';

  @override
  String get achTitleFamished => 'Vlčí hlad';

  @override
  String get achDescFamished => 'Sněz 50 soust v jedné hře';

  @override
  String get achTitleRavenous => 'Nenasyta';

  @override
  String get achDescRavenous => 'Sněz 100 soust v jedné hře';

  @override
  String get achTitleInsatiable => 'Bez dna';

  @override
  String get achDescInsatiable => 'Sněz 200 soust v jedné hře';

  @override
  String get achTitleBlackHoleStomach => 'Žaludek jako černá díra';

  @override
  String get achDescBlackHoleStomach => 'Sněz 500 soust v jedné hře';

  @override
  String get achTitleFoodieApprentice => 'Učeň jedlík';

  @override
  String get achDescFoodieApprentice => 'Sněz celkem 100 soust';

  @override
  String get achTitleFoodiePro => 'Zkušený jedlík';

  @override
  String get achDescFoodiePro => 'Sněz celkem 1 000 soust';

  @override
  String get achTitleFoodieMaster => 'Mistr jedlík';

  @override
  String get achDescFoodieMaster => 'Sněz celkem 10 000 soust';

  @override
  String get achTitleFoodieGod => 'Bůh jedlíků';

  @override
  String get achDescFoodieGod => 'Sněz celkem 50 000 soust';

  @override
  String get achTitleQuickPlayer => 'Jen na chvilku';

  @override
  String get achDescQuickPlayer => 'Hraj celkem 1 hodinu';

  @override
  String get achTitleEngagedPlayer => 'Chytlo tě to';

  @override
  String get achDescEngagedPlayer => 'Hraj celkem 10 hodin';

  @override
  String get achTitleHardcorePlayer => 'Hardcore hráč';

  @override
  String get achDescHardcorePlayer => 'Hraj celkem 50 hodin';

  @override
  String get achTitleSnakeObsessed => 'Posedlost hadem';

  @override
  String get achDescSnakeObsessed => 'Hraj celkem 100 hodin';

  @override
  String get achTitleTouchGrass => 'Běž na vzduch';

  @override
  String get achDescTouchGrass =>
      'Hraj celkem 250 hodin — co takhle procházka?';

  @override
  String get achTitleLevel5 => 'Učeň';

  @override
  String get achDescLevel5 => 'Dosáhni úrovně 5';

  @override
  String get achTitleLevel10 => 'Tovaryš';

  @override
  String get achDescLevel10 => 'Dosáhni úrovně 10';

  @override
  String get achTitleLevel25 => 'Expert';

  @override
  String get achDescLevel25 => 'Dosáhni úrovně 25';

  @override
  String get achTitleLevel50 => 'Mistr';

  @override
  String get achDescLevel50 => 'Dosáhni úrovně 50';

  @override
  String get achTitleLevel100 => 'Velmistr';

  @override
  String get achDescLevel100 => 'Dosáhni úrovně 100';

  @override
  String get achTitleClassicInitiate => 'Nováček v Klasice';

  @override
  String get achDescClassicInitiate => 'Dokonči 10 her v Klasice';

  @override
  String get achTitleClassicVeteran => 'Veterán Klasiky';

  @override
  String get achDescClassicVeteran => 'Dokonči 100 her v Klasice';

  @override
  String get achTitleClassic1000 => 'Znalec Klasiky';

  @override
  String get achDescClassic1000 => 'Získej 1 000 bodů v Klasice';

  @override
  String get achTitleClassic5000 => 'Maestro Klasiky';

  @override
  String get achDescClassic5000 => 'Získej 5 000 bodů v Klasice';

  @override
  String get achTitleZenInitiate => 'Zen nováček';

  @override
  String get achDescZenInitiate => 'Dokonči 10 her v Zenu';

  @override
  String get achTitleZenGarden => 'Zen zahrada';

  @override
  String get achDescZenGarden => 'Získej 500 bodů v Zenu';

  @override
  String get achTitleZenMaster => 'Mistr zenu';

  @override
  String get achDescZenMaster => 'Získej 5 000 bodů v Zenu';

  @override
  String get achTitleSpeedInitiate => 'Touha po rychlosti';

  @override
  String get achDescSpeedInitiate => 'Dokonči 10 her v Rychlostní výzvě';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Získej 500 bodů v Rychlostní výzvě';

  @override
  String get achTitleLightning => 'Blesk';

  @override
  String get achDescLightning => 'Získej 2 000 bodů v Rychlostní výzvě';

  @override
  String get achTitleMultifoodInitiate => 'Země hojnosti';

  @override
  String get achDescMultifoodInitiate => 'Dokonči 10 her v Hromadě jídla';

  @override
  String get achTitleBuffet => 'Bufet';

  @override
  String get achDescBuffet => 'Získej 1 000 bodů v Hromadě jídla';

  @override
  String get achTitleSmorgasbord => 'Hostina';

  @override
  String get achDescSmorgasbord => 'Získej 5 000 bodů v Hromadě jídla';

  @override
  String get achTitleSurvivalInitiate => 'Nováček v Přežití';

  @override
  String get achDescSurvivalInitiate => 'Dokonči 10 her v Přežití';

  @override
  String get achTitleSurvivalPro => 'Mistr přežití';

  @override
  String get achDescSurvivalPro => 'Vydrž 5 minut v režimu Přežití';

  @override
  String get achTitleLastSnakeStanding => 'Poslední živý had';

  @override
  String get achDescLastSnakeStanding => 'Získej 2 500 bodů v Přežití';

  @override
  String get achTitleTimeattackInitiate => 'Časovkář';

  @override
  String get achDescTimeattackInitiate => 'Dokonči 10 her v Časovce';

  @override
  String get achTitleBeatTheClock => 'Rychlejší než čas';

  @override
  String get achDescBeatTheClock => 'Přežij celé 3 minuty Časovky';

  @override
  String get achTitleTimeattackMaster => 'Mistr Časovky';

  @override
  String get achDescTimeattackMaster => 'Získej 3 000 bodů v Časovce';

  @override
  String get achTitleComboStarter => 'První kombo';

  @override
  String get achDescComboStarter => 'Dosáhni komba 5× v jedné hře';

  @override
  String get achTitleComboMaster => 'Mistr komb';

  @override
  String get achDescComboMaster => 'Dosáhni komba 10× v jedné hře';

  @override
  String get achTitleComboPro => 'Kombo profík';

  @override
  String get achDescComboPro => 'Dosáhni komba 20× v jedné hře';

  @override
  String get achTitleComboGod => 'Bůh komb';

  @override
  String get achDescComboGod => 'Dosáhni komba 50× v jedné hře';

  @override
  String get achTitleComboLegend => 'Legenda komb';

  @override
  String get achDescComboLegend => 'Dosáhni komba 100× v jedné hře';

  @override
  String get achTitleGrowingSnake => 'Rostoucí had';

  @override
  String get achDescGrowingSnake => 'Dosáhni s hadem délky 20';

  @override
  String get achTitleBigSnake => 'Velký had';

  @override
  String get achDescBigSnake => 'Dosáhni s hadem délky 50';

  @override
  String get achTitleHugeSnake => 'Obří had';

  @override
  String get achDescHugeSnake => 'Dosáhni s hadem délky 100';

  @override
  String get achTitleMassiveSnake => 'Gigantický had';

  @override
  String get achDescMassiveSnake => 'Dosáhni s hadem délky 200';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Dosáhni s hadem délky 500';

  @override
  String get achTitleFirstPowerUp => 'Pod proudem!';

  @override
  String get achDescFirstPowerUp => 'Seber své první vylepšení';

  @override
  String get achTitlePowerPlayer => 'Zásoba energie';

  @override
  String get achDescPowerPlayer => 'Seber celkem 10 vylepšení';

  @override
  String get achTitlePowerHungry => 'Hlad po síle';

  @override
  String get achDescPowerHungry => 'Seber celkem 50 vylepšení';

  @override
  String get achTitlePowerAddict => 'Závislost na síle';

  @override
  String get achDescPowerAddict => 'Seber celkem 200 vylepšení';

  @override
  String get achTitlePowerMaster => 'Mistr vylepšení';

  @override
  String get achDescPowerMaster => 'Seber celkem 1 000 vylepšení';

  @override
  String get achTitleVarietyPack => 'Od každého něco';

  @override
  String get achDescVarietyPack =>
      'Seber aspoň jednou každý ze 4 typů vylepšení';

  @override
  String get achTitleSpeedDemon => 'Démon rychlosti';

  @override
  String get achDescSpeedDemon => 'Seber 25× Zrychlení';

  @override
  String get achTitleImmortalStreak => 'Nesmrtelná série';

  @override
  String get achDescImmortalStreak => 'Seber 25× Nezranitelnost';

  @override
  String get achTitleSpecialDiet => 'Speciální dieta';

  @override
  String get achDescSpecialDiet => 'Sněz celkem 50 speciálních jídel';

  @override
  String get achTitleBonusHunter => 'Lovec bonusů';

  @override
  String get achDescBonusHunter => 'Sněz celkem 100 bonusových jídel';

  @override
  String get achTitleUntouchable5 => 'Bez doteku';

  @override
  String get achDescUntouchable5 =>
      'Dokonči 5 dokonalých her (bez nárazu, 30 s+)';

  @override
  String get achTitleUntouchable20 => 'Bez chybičky';

  @override
  String get achDescUntouchable20 => 'Dokonči 20 dokonalých her';

  @override
  String get achTitleUntouchable50 => 'Nedotknutelná legenda';

  @override
  String get achDescUntouchable50 => 'Dokonči 50 dokonalých her';

  @override
  String get achTitleHotStreak => 'Horká série';

  @override
  String get achDescHotStreak => '5 her po sobě se skóre nad 0 a délkou 30 s+';

  @override
  String get achTitleOnFire => 'V plamenech';

  @override
  String get achDescOnFire => 'Série 10 her (každá 30 s+)';

  @override
  String get achTitleUnstoppable => 'K nezastavení';

  @override
  String get achDescUnstoppable => 'Série 25 her (každá 30 s+)';

  @override
  String get achTitleDailyThree => 'Každodenní hráč';

  @override
  String get achDescDailyThree => 'Hraj 3 dny po sobě';

  @override
  String get achTitleWeekWarrior => 'Týdenní bojovník';

  @override
  String get achDescWeekWarrior => 'Hraj 7 dní po sobě';

  @override
  String get achTitleVelocity => 'Na plyn';

  @override
  String get achDescVelocity => 'Dosáhni herní úrovně 15 v jedné hře';

  @override
  String get achTitleMachSpeed => 'Rychlost zvuku';

  @override
  String get achDescMachSpeed => 'Dosáhni herní úrovně 20 v jedné hře';

  @override
  String get achTitleCosmicSnake => 'Kosmický had';

  @override
  String get achDescCosmicSnake => 'Dosáhni herní úrovně 25 v jedné hře';

  @override
  String get achTitleModeExplorer => 'Průzkumník režimů';

  @override
  String get achDescModeExplorer =>
      'Odehraj aspoň jednu hru ve 3 různých režimech';

  @override
  String get achTitleAllModePlayer => 'Hráč všech režimů';

  @override
  String get achDescAllModePlayer =>
      'Odehraj aspoň jednu hru v každém režimu (8 režimů)';

  @override
  String get achTitleNightOwl => 'Noční sova';

  @override
  String get achDescNightOwl => 'Dohraj hru mezi půlnocí a 5. hodinou ranní';

  @override
  String get achTitleEarlyBird => 'Ranní ptáče';

  @override
  String get achDescEarlyBird => 'Dohraj hru mezi 5. a 8. hodinou ranní';

  @override
  String get achTitleWeekendWarrior => 'Víkendový bojovník';

  @override
  String get achDescWeekendWarrior => 'Dohraj 10 her o víkendu';

  @override
  String get ppuMegaSpeedBoost => 'Mega zrychlení';

  @override
  String get ppuMegaInvincibility => 'Mega nezranitelnost';

  @override
  String get ppuMegaScoreMultiplier => 'Mega násobič skóre';

  @override
  String get ppuMegaSlowMotion => 'Mega zpomalení';

  @override
  String get ppuTeleport => 'Teleport';

  @override
  String get ppuSizeReducer => 'Zmenšovač';

  @override
  String get ppuScoreShield => 'Štít skóre';

  @override
  String get ppuComboMultiplier => 'Násobič komba';

  @override
  String get ppuTimeWarp => 'Ohyb času';

  @override
  String get ppuMagneticFood => 'Magnetické jídlo';

  @override
  String get ppuGhostMode => 'Režim ducha';

  @override
  String get ppuDoubleTrouble => 'Dvojitá nálož';

  @override
  String get ppuLuckyCharm => 'Talisman štěstí';

  @override
  String get ppuPowerSurge => 'Příval síly';

  @override
  String get bundleMegaPack => 'Mega balíček vylepšení';

  @override
  String get bundleMegaPackDesc => 'Silnější verze klasických vylepšení';

  @override
  String get skinClassic => 'Klasika';

  @override
  String get skinGolden => 'Zlatý had';

  @override
  String get skinRainbow => 'Duhový had';

  @override
  String get skinGalaxy => 'Galaktický had';

  @override
  String get skinDragon => 'Dračí had';

  @override
  String get skinElectric => 'Elektrický had';

  @override
  String get skinFire => 'Ohnivý had';

  @override
  String get skinIce => 'Ledový had';

  @override
  String get skinShadow => 'Stínový had';

  @override
  String get skinNeon => 'Neonový had';

  @override
  String get skinCrystal => 'Křišťálový had';

  @override
  String get skinCosmic => 'Kosmický had';

  @override
  String get skinClassicDesc => 'Původní vzhled hada';

  @override
  String get skinGoldenDesc => 'Zlatý had, který se leskne při každém pohybu';

  @override
  String get skinRainbowDesc => 'Pestrý had, který hraje všemi barvami duhy';

  @override
  String get skinGalaxyDesc => 'Vesmírný had posetý hvězdami';

  @override
  String get skinDragonDesc =>
      'Divoký had s dračími šupinami a mystickou silou';

  @override
  String get skinElectricDesc => 'Jen to v něm jiskří a praská';

  @override
  String get skinFireDesc => 'Žhne plamenným vzorem';

  @override
  String get skinIceDesc => 'Mrazivá krása s ledovými krystaly';

  @override
  String get skinShadowDesc => 'Temný a tajemný stínový had';

  @override
  String get skinNeonDesc => 'Září neony ve stylu cyberpunku';

  @override
  String get skinCrystalDesc => 'Průsvitný křišťálový had, který láme světlo';

  @override
  String get skinCosmicDesc => 'Had z hvězdného prachu a kosmické hmoty';

  @override
  String get trailNone => 'Bez stopy';

  @override
  String get trailParticle => 'Jiskřivá stopa';

  @override
  String get trailGlow => 'Zářivá stopa';

  @override
  String get trailRainbow => 'Duhová stopa';

  @override
  String get trailFire => 'Ohnivá stopa';

  @override
  String get trailElectric => 'Elektrická stopa';

  @override
  String get trailStar => 'Hvězdná stopa';

  @override
  String get trailCosmic => 'Kosmická stopa';

  @override
  String get trailNeon => 'Neonová stopa';

  @override
  String get trailShadow => 'Stínová stopa';

  @override
  String get trailCrystal => 'Křišťálová stopa';

  @override
  String get trailDragon => 'Dračí stopa';

  @override
  String get trailNoneDesc => 'Jen had, žádné efekty';

  @override
  String get trailParticleDesc => 'Nechává za sebou třpytivé částice';

  @override
  String get trailGlowDesc => 'Zářivá stopa, která za hadem pomalu mizí';

  @override
  String get trailRainbowDesc => 'Pestrá stopa v barvách duhy';

  @override
  String get trailFireDesc => 'Planoucí stopa se žhavými jiskrami';

  @override
  String get trailElectricDesc => 'Praskající elektrická stopa s blesky';

  @override
  String get trailStarDesc => 'Hadovu cestu lemují třpytivé hvězdy';

  @override
  String get trailCosmicDesc => 'Kosmický prach a mlhoviny';

  @override
  String get trailNeonDesc => 'Jasný neon ve stylu cyberpunku';

  @override
  String get trailShadowDesc => 'Temná stopa ze stínů a kouře';

  @override
  String get trailCrystalDesc => 'Křišťálové střípky, které pomalu mizí';

  @override
  String get trailDragonDesc => 'Stopa mystického dračího dechu';

  @override
  String get coinPackSmall => 'Startovní balíček';

  @override
  String get coinPackMedium => 'Výhodný balíček';

  @override
  String get coinPackLarge => 'Prémiový balíček';

  @override
  String get coinPackMega => 'Největší balíček';

  @override
  String coinsAmount(Object coins) {
    return '$coins mincí';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonus';
  }

  @override
  String get boardSmall => 'Malé';

  @override
  String get boardClassic => 'Klasické';

  @override
  String get boardLarge => 'Velké';

  @override
  String get boardHuge => 'Obří';

  @override
  String get boardEpic => 'Epické';

  @override
  String get boardMassive => 'Gigantické';

  @override
  String get boardUltimate => 'Ultimátní';

  @override
  String get boardSmallDesc => 'Rychlé hry na malém prostoru';

  @override
  String get boardClassicDesc => 'Had, jak ho znáš';

  @override
  String get boardLargeDesc => 'Víc místa k růstu';

  @override
  String get boardHugeDesc => 'Maximum výzvy i prostoru';

  @override
  String get boardEpicDesc => 'Velké pole pro pokročilé hráče';

  @override
  String get boardMassiveDesc => 'Obrovské pole pro epické hry';

  @override
  String get boardUltimateDesc => 'Největší možné pole';

  @override
  String get crashLabelSkip => 'Přeskočit';

  @override
  String get crashLabelUntilTap => 'Do klepnutí';

  @override
  String get tgmClassic => 'Klasika';

  @override
  String get tgmSpeedRun => 'Rychlá jízda';

  @override
  String get tgmSurvival => 'Přežití';

  @override
  String get tgmNoWalls => 'Beze zdí';

  @override
  String get tgmPowerUpMadness => 'Šílená vylepšení';

  @override
  String get tgmPerfectGame => 'Dokonalá hra';

  @override
  String get tgmClassicDesc => 'Běžná pravidla hada';

  @override
  String get tgmSpeedRunDesc => 'Hra rychle zrychluje';

  @override
  String get tgmSurvivalDesc => 'Vydrž co nejdéle';

  @override
  String get tgmNoWallsDesc => 'Had projede okrajem na druhou stranu';

  @override
  String get tgmPowerUpMadnessDesc => 'Vylepšení se objevují často';

  @override
  String get tgmPerfectGameDesc => 'Žádné chyby – jeden náraz a je konec';

  @override
  String get ttDaily => 'Denní výzva';

  @override
  String get ttWeekly => 'Týdenní turnaj';

  @override
  String get ttSpecial => 'Speciální akce';

  @override
  String get tsUpcoming => 'Chystá se';

  @override
  String get tsActive => 'Aktivní';

  @override
  String get tsEnded => 'Skončil';

  @override
  String get cdEasy => 'Lehká';

  @override
  String get cdMedium => 'Běžná';

  @override
  String get cdHard => 'Těžká';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Hraje';

  @override
  String get bprXpBoost => 'Bonus XP';

  @override
  String get bprCoins => 'Mince';

  @override
  String get bprTheme => 'Motiv';

  @override
  String get bprSkin => 'Hadí skin';

  @override
  String get bprTrail => 'Efekt stopy';

  @override
  String get bprPowerUp => 'Vylepšení';

  @override
  String get bprTournamentEntry => 'Vstup do turnaje';

  @override
  String get bprTitle => 'Titul hráče';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Speciální odměna';

  @override
  String get bprnStarDust => 'Hvězdný prach';

  @override
  String get bprnEnergyPack => 'Balíček energie';

  @override
  String get bprnBronzeEntry => 'Bronzový vstup';

  @override
  String get bprnSilverEntry => 'Stříbrný vstup';

  @override
  String get bprnStargazer => 'Pozorovatel hvězd';

  @override
  String get bprnVoyager => 'Voyager';

  @override
  String get bprnNebulaTheme => 'Motiv Mlhovina';

  @override
  String get bprnStardustTrail => 'Stopa hvězdného prachu';

  @override
  String get bprnLegendaryCrate => 'Legendární bedna';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Kosmický náboj';

  @override
  String get bprnNovaBurst => 'Výbuch novy';

  @override
  String get bprnGalaxySkin => 'Galaktický skin';

  @override
  String get bprnCrystalSerpent => 'Křišťálový had';

  @override
  String get bprnPlasmaWake => 'Plazmová stopa';

  @override
  String get bprnCosmicAura => 'Kosmická aura';

  @override
  String get bprnCyberpunkTheme => 'Motiv Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Motiv Křišťál';

  @override
  String get bprnSeasonTrophy => 'Trofej sezóny';

  @override
  String get bprnCosmicCrown => 'Kosmická koruna';

  @override
  String get bprnCosmicLegend => 'Kosmická legenda';

  @override
  String get bprnStarCommander => 'Hvězdný velitel';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity mincí';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type ×$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Odměna zdarma: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Exkluzivní prémiová odměna: $type';
  }

  @override
  String get insHowToPlay => 'JAK HRÁT';

  @override
  String get insObjective => 'CÍL HRY';

  @override
  String get insObjectiveBody =>
      'Jez a rosť. Náraz do zdi nebo do vlastního těla hru ukončí a had je tím rychlejší, čím déle vydržíš.';

  @override
  String get insControls => 'OVLÁDÁNÍ';

  @override
  String get insSwipeUp => 'Tah nahoru ↑';

  @override
  String get insSwipeUpDesc => 'Had míří nahoru';

  @override
  String get insSwipeDown => 'Tah dolů ↓';

  @override
  String get insSwipeDownDesc => 'Had míří dolů';

  @override
  String get insSwipeLeft => 'Tah doleva ←';

  @override
  String get insSwipeLeftDesc => 'Had míří doleva';

  @override
  String get insSwipeRight => 'Tah doprava →';

  @override
  String get insSwipeRightDesc => 'Had míří doprava';

  @override
  String get insArrowKeys => 'Šipky';

  @override
  String get insArrowKeysDesc => 'Změna směru';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Změna směru';

  @override
  String get insSpacebar => 'Mezerník';

  @override
  String get insSpacebarDesc => 'Pauza/pokračování';

  @override
  String get insFoodTypes => 'DRUHY JÍDLA';

  @override
  String get insNormalFood => 'Běžné jídlo';

  @override
  String get insBonusFood => 'Bonusové jídlo';

  @override
  String get insSpecialFood => 'Speciální jídlo';

  @override
  String get insRules => 'PRAVIDLA';

  @override
  String get insRule1 => 'Jez jídlo, rosteš a sbíráš body.';

  @override
  String get insRule2 =>
      'Had zrychluje, jak roste a jak postupuješ na vyšší úroveň.';

  @override
  String get insRule3 => 'Náraz do zdi nebo do vlastního těla hru ukončí.';

  @override
  String get insRule4 =>
      'Žádné otáčení na místě: had nemůže couvnout sám do sebe.';

  @override
  String get insRule5 =>
      'Náraz? OŽIVIT na obrazovce konce hry tě vrátí zpátky: pusť si krátkou reklamu nebo zaplať mincemi, než vyprší čas.';

  @override
  String get insProTips => 'TIPY';

  @override
  String get insTip1 => 'Na začátku se drž u okrajů a střed nech volný.';

  @override
  String get insTip2 => 'Mysli dvě zatáčky dopředu, ne jednu.';

  @override
  String get insTip3 => 'Zpomalení ti pomůže z těsných míst.';

  @override
  String get insTip4 =>
      'Jez rychle po sobě: kombo ×3 ztrojnásobí každé sousto.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Máš $coins mincí a $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Máš $coins mincí!';
  }

  @override
  String get dchWatchTo2x => 'REKLAMA ZA 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Dvojnásobek! +$coins mincí navíc!';
  }

  @override
  String get dchAllCompleteTitle => 'Všechny výzvy splněny!';

  @override
  String get dchBonusClaimed => 'Bonusová odměna vyzvednuta';

  @override
  String get dchBonusPending =>
      'Bonusová odměna čeká — vyzvedni libovolnou výzvu';

  @override
  String get dchCheckBack => 'Vrať se později, čekají tě nové denní výzvy!';

  @override
  String get dchAbout => 'O denních výzvách';

  @override
  String get dchAbout1 => 'Nové výzvy každý den o půlnoci';

  @override
  String get dchAbout2 => 'Plň výzvy a získávej mince';

  @override
  String get dchAbout3 => 'Sbírej XP a zvyšuj úroveň profilu';

  @override
  String get dchAbout4 => 'Splň všechny 3 a máš bonusovou odměnu!';

  @override
  String get dchAllBonusTitle => 'Bonus za všechny výzvy';

  @override
  String get dchAllBonusDesc => 'Dnes máš splněné všechny denní výzvy.';

  @override
  String get wqNoQuests => 'Zatím žádné týdenní úkoly — vrať se v pondělí';

  @override
  String get wqTitle => 'Týdenní úkoly';

  @override
  String get rvNotFound => 'Záznam nenalezen';

  @override
  String get rvLoadFailed => 'Záznam se nepodařilo načíst';

  @override
  String get rvLoadingTitle => 'Načítáme záznam...';

  @override
  String get rvLoading => 'Načítáme záznam...';

  @override
  String get rvGoBack => 'Zpět';

  @override
  String get rvScore => 'Skóre';

  @override
  String get rvLevel => 'Úroveň';

  @override
  String get rvFrame => 'Snímek';

  @override
  String get rvTime => 'Čas';

  @override
  String get rvNoFrameData => 'Žádná data snímků';

  @override
  String get rvSpeedLabel => 'Rychlost: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Snědené jídlo: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Vylepšení: $type';
  }

  @override
  String get unEmpty => 'Přezdívka nesmí být prázdná';

  @override
  String get unSetFailed => 'Přezdívku se nepodařilo nastavit';

  @override
  String get unPickTitle => 'Vyber si přezdívku';

  @override
  String get unPickBody =>
      'Pod ní budeš v žebříčku. Jednu jsme ti vybrali — nech si ji, nebo ji změň.';

  @override
  String get unLabel => 'Přezdívka';

  @override
  String get unSaving => 'UKLÁDÁME...';

  @override
  String get unContinue => 'POKRAČOVAT';

  @override
  String get unChangeAnytime => 'Změnit ji můžeš kdykoli v Nastavení.';

  @override
  String unMinLength(Object min) {
    return 'Minimální délka přezdívky je $min znaků';
  }

  @override
  String unMaxLength(Object max) {
    return 'Maximální délka přezdívky je $max znaků';
  }

  @override
  String get unPattern =>
      'Přezdívka musí začínat písmenem a obsahovat jen písmena, číslice a podtržítka';

  @override
  String get unReserved => 'Tahle přezdívka je vyhrazená a nedá se použít';

  @override
  String get unTaken => 'Tahle přezdívka je už zabraná';

  @override
  String get unUpdateFailed => 'Přezdívku se nepodařilo změnit';

  @override
  String pcVersionLine(Object version) {
    return 'Verze $version · přečti si ji a pokračuj souhlasem';
  }

  @override
  String get pcTabPrivacy => 'Zásady ochrany soukromí';

  @override
  String get pcTabTerms => 'Podmínky použití';

  @override
  String get pcAgree =>
      'Mám přečtené aktualizované Zásady ochrany soukromí a Podmínky použití a souhlasím s nimi';

  @override
  String get pcContinue => 'Pokračovat';

  @override
  String lgAvailableAt(Object url) {
    return 'Dokument najdeš na adrese $url.';
  }

  @override
  String get lgUnavailable => 'Dokument teď není dostupný. Zkus to později.';

  @override
  String get auTitle => 'Pro nákupy si vytvoř účet';

  @override
  String get auBody =>
      'S účtem hosta můžeš hrát a ukládat postup v zařízení, ale ne nakupovat ani mít předplatné. Propoj si účet a nákupy se odemknou — mince, vzhled i rekordy ti zůstanou.';

  @override
  String get auSignInTitle => 'Ulož si postup';

  @override
  String get auSignInBody =>
      'Propoj si účet: mince, vzhled i rekordy budou v bezpečí a zahraješ si na jakémkoli zařízení. O nic, co teď máš, nepřijdeš.';

  @override
  String get auApple => 'Pokračovat přes Apple';

  @override
  String get auAppleSub =>
      'Přihlas se pomocí Apple ID. E-mail může zůstat soukromý.';

  @override
  String get auGoogle => 'Pokračovat přes Google';

  @override
  String get auGoogleSub => 'Nejrychlejší možnost. Přihlas se účtem Google.';

  @override
  String get auLinked => 'Účet je propojený. Teď můžeš nakupovat.';

  @override
  String get auEmail => 'Vytvořit účet s e-mailem';

  @override
  String get auEmailSub =>
      'Stačí jakýkoli e-mail a vlastní heslo. Vše obnovíš na jakémkoli zařízení.';

  @override
  String get auNotNow => 'Teď ne';

  @override
  String get auErrCredentialInUse =>
      'Tyto údaje už patří k jinému účtu. Zkus se jimi radši přihlásit.';

  @override
  String get auErrAlreadyLinked => 'Tenhle účet už je propojený.';

  @override
  String get auErrRequiresRecentLogin =>
      'Kvůli bezpečnosti se před propojením znovu přihlas.';

  @override
  String get auErrNetwork => 'Chyba sítě. Zkontroluj připojení.';

  @override
  String get auErrGeneric => 'Propojení se nezdařilo. Zkus to znovu.';

  @override
  String get sroSettingUpTitle => 'Připravujeme tvůj účet…';

  @override
  String get sroSettingUpBody =>
      'Chystáme všechno na tvoje první hraní. Děje se to jen jednou.';

  @override
  String get sroLoadingTitle => 'Načítáme tvoje dřívější data…';

  @override
  String get sroLoadingBody =>
      'Stahujeme z cloudu statistiky, úspěchy, mince a vše odemčené.';

  @override
  String get sroRestoringTitle => 'Obnovujeme tvůj postup…';

  @override
  String get sroRestoringBody =>
      'Přenášíme vše do tohoto zařízení. Nezavírej aplikaci.';

  @override
  String get sroDoneTitle => 'Hotovo!';

  @override
  String get sroDoneBody => 'Tvůj postup je obnovený.';

  @override
  String get sroFailedTitle => 'Data se nepodařilo obnovit';

  @override
  String get sroFailedBody =>
      'Cloud teď není dostupný. Zkontroluj připojení k internetu a zkus to znovu. Můžeš také pokračovat bez obnovení — zkusíme to znovu, až příště otevřeš aplikaci.';

  @override
  String get sroTryAgain => 'Zkusit znovu';

  @override
  String get sroContinueAnyway => 'Přesto pokračovat';

  @override
  String get ssiOfflinePending =>
      'Offline – změny se synchronizují po připojení';

  @override
  String get ssiSyncing => 'Synchronizace...';

  @override
  String get ssiAllSynced => 'Všechna data synchronizována';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek se nesynchronizovalo',
      many: '$count položky se nesynchronizovalo',
      few: '$count položky se nesynchronizovaly',
      one: '$count položka se nesynchronizovala',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count položek čeká na synchronizaci',
      many: '$count položky čeká na synchronizaci',
      few: '$count položky čekají na synchronizaci',
      one: '$count položka čeká na synchronizaci',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Načítáme reklamu…';

  @override
  String get tbTimesUp => 'ČAS VYPRŠEL!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Hrát dál · $seconds s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Pustit reklamu — +$seconds s';
  }

  @override
  String get tbEndRun => 'Ukončit hru';

  @override
  String get dbTitle => 'Denní bonus';

  @override
  String get dbClaimToday => 'Vyzvedni si denní odměnu!';

  @override
  String get dbComeBack => 'Vrať se zítra!';

  @override
  String dbDayChip(Object day) {
    return 'D$day';
  }

  @override
  String get dbTodaysReward => 'Dnešní odměna';

  @override
  String get dbAlreadyClaimed => 'Dnes už vyzvednuto';

  @override
  String get dbClaim => 'VYZVEDNOUT ODMĚNU';

  @override
  String get dbClaim2x => 'VZÍT 2× — PUSTIT REKLAMU';

  @override
  String get npPrimerTitle => 'Ať ti nic neuteče!';

  @override
  String get npPrimerBody =>
      'Posíláme jen pár oznámení denně — připomínku denní výzvy a speciální akce.\n\nŽádný spam, slibujeme. 🐍';

  @override
  String get npMaybeLater => 'Možná později';

  @override
  String get npAllSet => '🎉 Hotovo!';

  @override
  String get npTurnOn => 'Zapnout';

  @override
  String get npSoftTitle => 'Chceš být v obraze?';

  @override
  String get npSoftBody =>
      'Zapni si oznámení a připomeneme ti denní výzvy a série — a taky velké věci, třeba Premium ZDARMA a speciální akce.\n\nJen pár denně, žádný spam. 🐍';

  @override
  String get npNotNow => 'Teď ne';

  @override
  String get npEnable => 'Zapnout oznámení';

  @override
  String get aroUnlocked => 'ÚSPĚCH ODEMČEN';

  @override
  String get aroTapToContinue => 'Klepni a pokračuj';

  @override
  String get aroSkip => 'PŘESKOČIT';

  @override
  String aroSkipCount(Object count) {
    return 'PŘESKOČIT ($count)';
  }

  @override
  String get luLevelUp => 'NOVÁ ÚROVEŇ!';

  @override
  String luReached(Object level) {
    return 'Máš úroveň $level';
  }

  @override
  String get luNice => 'SUPER';

  @override
  String get cfTapContinue => 'Pokračuj klepnutím kamkoli';

  @override
  String get cfTapSkip => 'Přeskoč klepnutím kamkoli';

  @override
  String get xgTitle => 'Ukončit hru?';

  @override
  String get xgBody =>
      'Opravdu chceš hru ukončit? Přijdeš o postup v téhle hře.';

  @override
  String get xgExit => 'Odejít';

  @override
  String get rgTitle => 'Začít hru znovu?';

  @override
  String get rgBody => 'Opravdu chceš začít znovu? Rozehraná hra se zahodí.';

  @override
  String get rgRestart => 'Znovu';

  @override
  String get ccTitle => 'Jak chceš hrát?';

  @override
  String get ccBody =>
      'Vyber si — změnit to můžeš kdykoli v Nastavení → Ovládání.';

  @override
  String get ccSwipe => 'Tahy prstem';

  @override
  String get ccSwipeSub => 'Zatáčej tahem kdekoli po poli.';

  @override
  String get ccDpad => 'D-pad';

  @override
  String get ccDpadSub => 'Směrová tlačítka na displeji.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins mincí je v tvé peněžence!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Pustit reklamu — +$coins mincí';
  }

  @override
  String get rcNoAd => 'Teď není žádná reklama';

  @override
  String get raOptIn => 'Dobrovolné — sleduj a získej';

  @override
  String get compassSemantics => 'Ukazatel směru tahu';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Dvojitý denní bonus — +$coins mincí navíc!';
  }

  @override
  String get nsNewNotification => 'Máš nové oznámení';

  @override
  String get nsAchievementUnlocked => '🏆 Úspěch odemčen!';

  @override
  String get nsDailyReminderTitle => '🐍 Je čas na Snake Classic!';

  @override
  String get nsDailyReminderBody => 'Splň denní výzvu a stoupej v žebříčku!';

  @override
  String get mpErrMatchmaking => 'Hledání zápasu selhalo. Zkus to znovu.';

  @override
  String get mpErrCreateFailed => 'Hru se nepodařilo vytvořit';

  @override
  String get mpErrJoinFailed =>
      'Do hry se nepodařilo vstoupit. Možná je plná nebo neexistuje.';

  @override
  String get mpErrReadyFailed => 'Stav připravenosti se nepodařilo změnit';

  @override
  String get mpErrStartFailed => 'Hru se nepodařilo spustit';

  @override
  String get mpErrStartTimeout =>
      'Spuštění hry trvalo moc dlouho. Zkus to znovu.';

  @override
  String get mpErrReconnectFailed => 'K zápasu se nepodařilo znovu připojit.';

  @override
  String get mpErrConnectionLost =>
      'Spojení přerušeno — v zápase nešlo pokračovat.';

  @override
  String get mpErrMatchEndedAway => 'Zápas mezitím skončil bez tebe.';

  @override
  String get mpErrWaitingReady => 'Čekáme, až budou všichni připraveni';

  @override
  String get mpErrOnlyHost => 'Hru může spustit jen hostitel';

  @override
  String get mpErrSessionExpired => 'Platnost hry vypršela. Vytvoř novou hru';

  @override
  String get mpErrAlreadyStarted => 'Tahle hra už začala';

  @override
  String get mpErrNeedTwoPlayers => 'Na zápas jsou potřeba přesně 2 hráči';

  @override
  String get mpErrSignIn => 'Pro hru s ostatními se přihlas';

  @override
  String get mpErrReconnectExpired => 'Čas na připojení vypršel';

  @override
  String get mpErrCheckInternet => 'Spojení přerušeno. Zkontroluj internet';

  @override
  String get mpErrUnableJoin =>
      'Do místnosti se nepodařilo vstoupit. Zkus to znovu';

  @override
  String get mpErrGeneric => 'Něco se pokazilo. Zkus to znovu';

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
    return 'K vyzvednutí: $count';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins mincí, +$xp XP sezóny';
  }

  @override
  String get insPoints10 => '10 bodů';

  @override
  String get insPoints25 => '25 bodů';

  @override
  String get insPoints50 => '50 bodů';

  @override
  String get unRules =>
      '• 3–20 znaků\n• Musí začínat písmenem\n• Jen písmena, číslice a podtržítka';

  @override
  String get dcTitleScoreEasy => 'Skóre pro začátek';

  @override
  String get dcTitleScoreMedium => 'Šikovný hráč';

  @override
  String get dcTitleScoreHard => 'Mistr skóre';

  @override
  String get dcTitleFoodEasy => 'Hladový had';

  @override
  String get dcTitleFoodMedium => 'Čas hodovat';

  @override
  String get dcTitleFoodHard => 'Bez dna';

  @override
  String get dcTitleSurvivalEasy => 'Přeživší';

  @override
  String get dcTitleSurvivalMedium => 'Výdrž';

  @override
  String get dcTitleSurvivalHard => 'Nesmrtelnost';

  @override
  String get dcTitleGamesEasy => 'Pohodový hráč';

  @override
  String get dcTitleGamesMedium => 'Vytrvalec';

  @override
  String get dcTitleGamesHard => 'Závislost na hadovi';

  @override
  String get dcTitleModeEasy => 'Milovník klasiky';

  @override
  String get dcTitleModeMedium => 'Mistr zenu';

  @override
  String get dcTitleModeHard => 'Démon rychlosti';

  @override
  String dcDescScore(Object target) {
    return 'Získej aspoň $target bodů v jedné hře';
  }

  @override
  String dcDescFood(Object target) {
    return 'Sněz dnes $target soust';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Přežij $target sekund v jedné hře';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Odehraj dnes $target her',
      many: 'Odehraj dnes $target hry',
      few: 'Odehraj dnes $target hry',
      one: 'Odehraj dnes $target hru',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'připsáno k tvým mincím · hraj dál';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Odehraj $target her v režimu $mode',
      many: 'Odehraj $target hry v režimu $mode',
      few: 'Odehraj $target hry v režimu $mode',
      one: 'Odehraj $target hru v režimu $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Týdenní rozcvička';

  @override
  String get wqTitleScoreMedium => 'Bystré reflexy';

  @override
  String get wqTitleScoreHard => 'Šampion skóre';

  @override
  String get wqTitleFoodEasy => 'Týdenní svačinka';

  @override
  String get wqTitleFoodMedium => 'Žravec';

  @override
  String get wqTitleFoodHard => 'Bezedný';

  @override
  String get wqTitleGamesEasy => 'Pětkrát týdně';

  @override
  String get wqTitleGamesMedium => 'Zvyk je na světě';

  @override
  String get wqTitleGamesHard => 'Maratonský had';

  @override
  String get wqTitleSurvivalEasy => 'Dvouminutové plazení';

  @override
  String get wqTitleSurvivalMedium => 'Pětiminutové plazení';

  @override
  String get wqTitleSurvivalHard => 'Desetiminutové plazení';

  @override
  String get wqTitleTournament => 'Turnajový štamgast';

  @override
  String get wqTitleDailyEasy => 'Denní pohodář';

  @override
  String get wqTitleDailyMedium => 'Denní znalec';

  @override
  String wqDescScore(Object target) {
    return 'Získej $target bodů v jedné hře';
  }

  @override
  String wqDescFood(Object target) {
    return 'Sněz tento týden $target soust';
  }

  @override
  String wqDescGames(Object target) {
    return 'Odehraj tento týden $target her';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Přežij $target s v jedné hře';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Odehraj $target turnajových her',
      many: 'Odehraj $target turnajové hry',
      few: 'Odehraj $target turnajové hry',
      one: 'Odehraj $target turnajovou hru',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Splněné denní výzvy tento týden: $target';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Denní výzva – $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Týdenní mistrovství – $week. týden';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Měsíční velká cena – $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Bojuj o nejvyšší skóre v dnešní 24hodinové výzvě! Nejlepší hráči získají mince a slávu.';

  @override
  String get tnDescWeekly =>
      'Velký týdenní souboj! Utkej se s nejlepšími hráči o obří odměny.';

  @override
  String get tnDescMonthly =>
      'Největší turnaj měsíce! Dokaž, že jsi skutečný mistr hada.';

  @override
  String tnRewardRank(Object rank) {
    return '$rank. místo';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Mince za $rank. místo';
  }

  @override
  String get achTitleScore1500 => 'Rozjezd';

  @override
  String get achDescScore1500 => 'Získej 1 500 bodů v jedné hře';

  @override
  String get achTitleScore3000 => 'Jako utržený';

  @override
  String get achDescScore3000 => 'Získej 3 000 bodů v jedné hře';

  @override
  String get achTitleScore7500 => 'Neúnavnost';

  @override
  String get achDescScore7500 => 'Získej 7 500 bodů v jedné hře';

  @override
  String get achTitleScore15000 => 'Vrcholový lovec';

  @override
  String get achDescScore15000 => 'Získej 15 000 bodů v jedné hře';

  @override
  String get achTitleScore35000 => 'Mysl stroje';

  @override
  String get achDescScore35000 => 'Získej 35 000 bodů v jedné hře';

  @override
  String get achTitleScore75000 => 'Víc než smrtelník';

  @override
  String get achDescScore75000 => 'Získej 75 000 bodů v jedné hře';

  @override
  String get achTitleScore250000 => 'Čtvrt milionu';

  @override
  String get achDescScore250000 => 'Získej 250 000 bodů v jedné hře';

  @override
  String get achTitleBeyondTime => 'Mimo čas';

  @override
  String get achDescBeyondTime => 'Přežij 45 minut v jedné hře';

  @override
  String get achTitleHourbound => 'Celá hodina';

  @override
  String get achDescHourbound => 'Přežij v jedné hře celou hodinu';

  @override
  String get achTitleSnakeDevotee => 'Oddanost hadovi';

  @override
  String get achDescSnakeDevotee => 'Odehraj 2 500 her';

  @override
  String get achTitleTenThousandClub => 'Klub deseti tisíc';

  @override
  String get achDescTenThousandClub => 'Odehraj 10 000 her';

  @override
  String get achTitleZenVeteran => 'Veterán zenu';

  @override
  String get achDescZenVeteran => 'Dokonči 100 her v Zenu';

  @override
  String get achTitleSpeedVeteran => 'Veterán rychlosti';

  @override
  String get achDescSpeedVeteran => 'Dokonči 100 her v Rychlostní výzvě';

  @override
  String get achTitleMultifoodVeteran => 'Veterán Hromady jídla';

  @override
  String get achDescMultifoodVeteran => 'Dokonči 100 her v Hromadě jídla';

  @override
  String get achTitleTimeattackVeteran => 'Veterán Časovky';

  @override
  String get achDescTimeattackVeteran => 'Dokonči 100 her v Časovce';

  @override
  String get achTitleSurvivalVeteran => 'Veterán Přežití';

  @override
  String get achDescSurvivalVeteran => 'Dokonči 100 her v Přežití';

  @override
  String get achTitlePumInitiate => 'Nováček šílenství';

  @override
  String get achDescPumInitiate => 'Dokonči 10 her v Šílených vylepšeních';

  @override
  String get achTitlePumVeteran => 'Veterán šílenství';

  @override
  String get achDescPumVeteran => 'Dokonči 100 her v Šílených vylepšeních';

  @override
  String get achTitlePerfectInitiate => 'Purista';

  @override
  String get achDescPerfectInitiate => 'Dokonči 10 her v Dokonalé hře';

  @override
  String get achTitlePerfectVeteran => 'Disciplína';

  @override
  String get achDescPerfectVeteran => 'Dokonči 100 her v Dokonalé hře';

  @override
  String get achTitleZen10000 => 'Zen přetéká';

  @override
  String get achDescZen10000 => 'Získej 10 000 bodů v Zenu';

  @override
  String get achTitleSpeed5000 => 'Šmouha';

  @override
  String get achDescSpeed5000 => 'Získej 5 000 bodů v Rychlostní výzvě';

  @override
  String get achTitleMultifood10000 => 'Nekonečný bufet';

  @override
  String get achDescMultifood10000 => 'Získej 10 000 bodů v Hromadě jídla';

  @override
  String get achTitleTimeattack5000 => 'Závod s časem';

  @override
  String get achDescTimeattack5000 => 'Získej 5 000 bodů v Časovce';

  @override
  String get achTitlePum2000 => 'Plně nabito';

  @override
  String get achDescPum2000 => 'Získej 2 000 bodů v Šílených vylepšeních';

  @override
  String get achTitlePerfect1000 => 'Bezchybná jízda';

  @override
  String get achDescPerfect1000 => 'Získej 1 000 bodů v Dokonalé hře';

  @override
  String get achTitleComboSingularity => 'Kombo singularita';

  @override
  String get achDescComboSingularity => 'Dosáhni komba 200× v jedné hře';

  @override
  String get achTitleWorldSerpent => 'Had světa';

  @override
  String get achDescWorldSerpent => 'Dosáhni s hadem délky 750';

  @override
  String get achTitleLightspeed => 'Rychlost světla';

  @override
  String get achDescLightspeed => 'Dosáhni herní úrovně 30 v jedné hře';

  @override
  String get achTitlePowerOverwhelming => 'Ohromující síla';

  @override
  String get achDescPowerOverwhelming => 'Seber celkem 5 000 vylepšení';

  @override
  String get achTitleGreedIsGood => 'Chamtivost je dobrá';

  @override
  String get achDescGreedIsGood => 'Seber 25× Násobič skóre';

  @override
  String get achTitleTimeBender => 'Pán zpomalení';

  @override
  String get achDescTimeBender => 'Seber 25× Zpomalení';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Sněz celkem 100 000 soust';

  @override
  String get achTitleLivingLegend => 'Živá legenda';

  @override
  String get achDescLivingLegend => 'Nasbírej celkem 50 000 000 bodů';

  @override
  String get achTitlePerpetualMotion => 'Perpetuum mobile';

  @override
  String get achDescPerpetualMotion => 'Série 50 her (každá 30 s+)';

  @override
  String get achTitleImmaculate => 'Bez poskvrny';

  @override
  String get achDescImmaculate => 'Dokonči 100 dokonalých her';

  @override
  String get achTitleFortnightFaithful => 'Dva týdny věrnosti';

  @override
  String get achDescFortnightFaithful => 'Hraj 14 dní po sobě';

  @override
  String get achTitleSteadySnake => 'Spolehlivý had';

  @override
  String get achDescSteadySnake => 'Přežij 30+ sekund ve 100 hrách';

  @override
  String get achTitleMarathonMonth => 'Maratonský duch';

  @override
  String get achDescMarathonMonth => 'Přežij 30+ sekund v 1 000 hrách';

  @override
  String get achTitleLunchtimeLegend => 'Polední legenda';

  @override
  String get achDescLunchtimeLegend => 'Dohraj hru mezi polednem a 14. hodinou';

  @override
  String get achTitleVersusFirstWin => 'Otřesený soupeř';

  @override
  String get achDescVersusFirstWin => 'Vyhraj svůj první duel';

  @override
  String get achTitleVersusWins10 => 'Štamgast duelů';

  @override
  String get achDescVersusWins10 => 'Vyhraj 10 duelů';

  @override
  String get achTitleVersusWins50 => 'Šampion arény';

  @override
  String get achDescVersusWins50 => 'Vyhraj 50 duelů';

  @override
  String get achTitleVersusHouse5 => 'Domácí host';

  @override
  String get achDescVersusHouse5 => 'Poraz domácího hada 5×';

  @override
  String get achTitleVersusBeatExpert => 'Pán domu';

  @override
  String get achDescVersusBeatExpert => 'Poraz domácího hada v plné síle';

  @override
  String get achTitleVersusHumanWin => 'Důstojný soupeř';

  @override
  String get achDescVersusHumanWin => 'Poraz v duelu skutečného hráče';

  @override
  String get achTitleVersusBlowout => 'Debakl';

  @override
  String get achDescVersusBlowout => 'Vyhraj duel o 50 nebo více bodů';

  @override
  String get achTitleCloseCall => 'O fous';

  @override
  String get achDescCloseCall => 'Vyhni se nárazu na poslední chvíli';

  @override
  String get achTitleCloseCall25 => 'Kočičí reflexy';

  @override
  String get achDescCloseCall25 => 'Unikni 25 nárazům na poslední chvíli';

  @override
  String get achTitleCloseCall100 => 'Devět životů';

  @override
  String get achDescCloseCall100 => 'Unikni 100 nárazům na poslední chvíli';

  @override
  String get achTitleDoubleEscape => 'Dvojitý únik';

  @override
  String get achDescDoubleEscape =>
      'Unikni v jedné hře 2 nárazům na poslední chvíli';

  @override
  String get achTitleThemeCollector3 => 'Bytový designér';

  @override
  String get achDescThemeCollector3 => 'Měj 3 prémiové motivy';

  @override
  String get achTitleThemeCollector6 => 'Majitel galerie';

  @override
  String get achDescThemeCollector6 => 'Měj 6 prémiových motivů';

  @override
  String get achTitleDressedUp => 'Ve slavnostním';

  @override
  String get achDescDressedUp => 'Dohraj hru s nasazeným skinem a stopou';

  @override
  String get achTitleSeasonalStyle => 'Sezónní styl';

  @override
  String get achDescSeasonalStyle => 'Dohraj hru v časově omezeném motivu';

  @override
  String get achTitleSeasonTier10 => 'Výstup sezónou';

  @override
  String get achDescSeasonTier10 => 'Dosáhni stupně 10 v Sezóně';

  @override
  String get achTitleSeasonTier30 => 'Vrchol sezóny';

  @override
  String get achDescSeasonTier30 => 'Dosáhni stupně 30 v Sezóně';

  @override
  String get achTitleQuestSweep => 'Čistý stůl';

  @override
  String get achDescQuestSweep => 'Splň v jednom týdnu všechny týdenní úkoly';

  @override
  String get achTitleChristmasRun => 'Sněhový den';

  @override
  String get achDescChristmasRun => 'Dohraj hru 25. prosince, na Boží hod';

  @override
  String get achTitleNewYearRun => 'Nový začátek';

  @override
  String get achDescNewYearRun => 'Dohraj hru na Nový rok';

  @override
  String get legalNoticePrefix => 'Hraním přijímáš ';

  @override
  String get legalNoticeAnd => ' a ';

  @override
  String get dayOneReminderTitle => 'Tvému hadovi se stýská 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Tvůj rekord je $score. Překonáš ho?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Jedna rychlá hra? Tvůj první rekord čeká.';

  @override
  String get rvAteFoodUnknown => '🍎 Snědené jídlo';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Sebrané vylepšení';

  @override
  String get boardTall => 'Vysoké';

  @override
  String get boardTallDesc => 'Vyplní displej telefonu — víc místa na hru';

  @override
  String get boardTallPlus => 'Vysoké Plus';

  @override
  String get boardTallPlusDesc => 'Větší aréna ve tvaru telefonu';

  @override
  String get mpErrReadyTimeout =>
      'Zápas nezačal — někdo nepotvrdil připravenost. Klepni na Najít zápas a zkus to znovu.';

  @override
  String get mpErrHostDidNotStart =>
      'Hostitel zápas nespustil. Klepni na Najít zápas a zkus to znovu.';

  @override
  String get mpErrNoResult =>
      'Zápas skončil, ale výsledek do tohoto zařízení nedorazil.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Potvrzení · $seconds s';
  }

  @override
  String get mpLobbyWaitingOpponentReady => 'Čekáme, až se soupeř připraví…';

  @override
  String get gameDirectionalPad => 'Směrový ovladač';

  @override
  String get gamePauseGame => 'Pozastavit hru';

  @override
  String get gameResumeGame => 'Pokračovat ve hře';

  @override
  String get gameLeaveMatch => 'Opustit zápas';

  @override
  String get gameSteerUp => 'Řídit nahoru';

  @override
  String get gameSteerDown => 'Řídit dolů';

  @override
  String get gameSteerLeft => 'Řídit doleva';

  @override
  String get gameSteerRight => 'Řídit doprava';

  @override
  String get mpTurnBlocked => 'Blokováno';

  @override
  String get insHudPause => 'Tlačítko pauzy';

  @override
  String get insHudPauseDesc =>
      'Pauza nebo pokračování — vpravo nahoře při hře';

  @override
  String get insDpad => 'D-pad na displeji';

  @override
  String get insDpadDesc => 'Čtyři šipky, jedna pro každý směr';

  @override
  String get insControlsNote =>
      'Ovládání a jeho velikost si vyber v Nastavení → Ovládání nebo v menu pauzy během hry.';

  @override
  String get insVersus => 'Duel';

  @override
  String get insVersusOnline => 'Online 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Klasická pravidla, dva hadi, jedno pole, v reálném čase';

  @override
  String get insVersusQuick => 'Rychlý zápas';

  @override
  String get insVersusQuickDesc => 'Sám ti najde soupeře';

  @override
  String get insVersusRoom => 'Soukromá místnost';

  @override
  String get insVersusRoomDesc =>
      'Vytvoř místnost a pošli kód, nebo vstup k někomu z přátel';

  @override
  String get homeVersusCta => 'DUEL';

  @override
  String get homeVersusSubtitle =>
      '1v1 Klasika · Rychlý zápas nebo pozvi přátele';

  @override
  String get hwVersusTitle => 'Zahraj si s někým';

  @override
  String get hwVersusMsg =>
      'Duel je online Klasika 1v1. Rychlý zápas ti najde soupeře, nebo vytvoř soukromou místnost a pozvi přátele.';

  @override
  String get hwHelpTitle => 'Ještě něco?';

  @override
  String get hwHelpMsg =>
      'Nastavení, trofeje, záznamy, turnaje, přátelé i pravidla: všechno je za tímhle ozubeným kolečkem.';

  @override
  String get insOnPhone => 'Na tomto zařízení';

  @override
  String get insOnKeyboard => 'Na klávesnici';

  @override
  String get insSwipe => 'Tah prstem';

  @override
  String get insSwipeDesc =>
      'Táhni kdekoli po displeji: nahoru, dolů, doleva nebo doprava';

  @override
  String get insFoodNote =>
      'Jídlo se objevuje náhodně. Čím vzácnější, tím víc bodů.';

  @override
  String get insGoldenApple => 'Zlaté jablko';

  @override
  String get insGoldenAppleDesc => '100 bodů · za pár sekund je pryč';

  @override
  String get insDietBerry => 'Fit borůvka';

  @override
  String get insDietBerryDesc => '5 bodů · zkrátí tě o 3';

  @override
  String get rvAteGoldenApple => '✨ Zlaté jablko!';

  @override
  String get rvAteDietBerry => '🫐 Fit borůvka: o 3 kratší';

  @override
  String get insCombos => 'KOMBA';

  @override
  String get insCombosBody =>
      'Jez dál a tvoř kombo: 5 soust po sobě dá ×1,5, 10 dá ×2, 20 dá ×3. Šest sekund bez jídla ho vynuluje (v režimu Zen nikdy).';

  @override
  String get insPowerUps => 'VYLEPŠENÍ';

  @override
  String get insPowerUpsBody =>
      'Občas se nějaké objeví na poli. Přejeď přes něj a hned funguje.';

  @override
  String get insModes => 'HERNÍ REŽIMY';

  @override
  String get insModesNote =>
      'Všechny zdarma. Režim změníš pomocí ◀ ▶ v hlavním menu.';

  @override
  String get settingsSectionYourGame => 'TVOJE HRA';

  @override
  String get settingsStatisticsSubtitle => 'Všechny tvoje hry pěkně spočítané';

  @override
  String get settingsReplaysSubtitle => 'Přehraj si své uložené hry';

  @override
  String get updateAvailableTitle => 'Je tu aktualizace';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version je na App Store. Aktualizuj a získej nejnovější funkce a opravy.';
  }

  @override
  String get updateRequiredTitle => 'Aktualizace je nutná';

  @override
  String get updateRequiredBody =>
      'Tato verze Snake Classic už není podporovaná. Chceš-li hrát dál, aktualizuj ji na App Store.';

  @override
  String get updateActionUpdate => 'Aktualizovat';

  @override
  String get updateActionLater => 'Později';

  @override
  String get updateOpenStoreFailed => 'App Store se nepodařilo otevřít';

  @override
  String get updateRequiredBodyPlay =>
      'Tato verze Snake Classic už není podporovaná. Chceš-li hrát dál, aktualizuj ji na Google Play.';

  @override
  String get updateOpenPlayFailed => 'Google Play se nepodařilo otevřít';

  @override
  String get lbHomeHint => 'ZATOČ DO BLOKU. NEBO KLEPNI. MY NIKOHO NESOUDÍME.';

  @override
  String get lbDailyAllFed => 'VŠECHNO SNĚDENO. PŘIJĎ ZÍTRA.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'REŽIM $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'TVŮJ REKORD';

  @override
  String get lbPlay => 'HRÁT';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'DUEL';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · rating $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'DENNÍ $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'obnova za $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SEZÓNA';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'zbývá $days dní',
      many: 'zbývá $days dne',
      few: 'zbývají $days dny',
      one: 'zbývá $days den',
    );
    return 'Stupeň $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'ŽEBŘÍČEK';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · stoupáš';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Rekord: $score';
  }

  @override
  String get lbHomeStore => 'OBCHOD';

  @override
  String get lbHomeStoreSub => 'Skiny, motivy, stopy';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'TIP';

  @override
  String get lbTip1 => 'Zeď se nehýbe. Ty ano.';

  @override
  String get lbTip2 => 'Kombo po 6 sekundách mizí. Žvýkej dál.';

  @override
  String get lbTip3 => 'Zen nemá zdi. Pořád tam ale máš sebe.';

  @override
  String get lbTip4 => 'Lehké hry se do žebříčku nepočítají. Žádná ostuda.';

  @override
  String get lbTip5 =>
      'Bonusové jídlo je za 25. Speciální za 50. Chamtivost je zdarma.';

  @override
  String get lbTip6 => 'Táhni včas. Had na poslední chvíli nereaguje.';

  @override
  String get lbTip7 =>
      'Dokonalá hra: nikdy dvakrát na stejné políčko. Hodně štěstí.';

  @override
  String get lbTip8 => 'Hráči Pro mají oživení zdarma. Jen tak mimochodem.';

  @override
  String lbSplashStatus(String pct) {
    return 'OHŘÍVÁME JABLKA… $pct %';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · ŽÁDNÝ HAD NEPŘIŠEL K ÚJMĚ';
  }

  @override
  String get lbSetupTitle => 'PŘÍPRAVA';

  @override
  String get lbSetupSubtitle =>
      'Vyber si svůj jed. Všechny režimy jsou zdarma. Navždy.';

  @override
  String get lbSetupMode => 'REŽIM';

  @override
  String lbSetupModesAside(String count) {
    return 'REŽIMŮ: $count · PLACENÝCH: 0';
  }

  @override
  String get lbSetupBoard => 'POLE';

  @override
  String get lbSetupDifficulty => 'OBTÍŽNOST';

  @override
  String get lbSetupLoadout => 'VÝBAVA';

  @override
  String get lbSetupGet => 'ZÍSKAT';

  @override
  String get lbBoardTall => 'VYSOKÉ';

  @override
  String get lbModeLineClassic => 'Zdi koušou.';

  @override
  String get lbModeLineZen => 'Žádné zdi. Jen pohoda.';

  @override
  String get lbModeLineSpeed => 'Rychle. A pak rychleji.';

  @override
  String get lbModeLineMultiFood => 'Bufet je otevřený.';

  @override
  String get lbModeLineSurvival => '3 životy. Šetři si je.';

  @override
  String get lbModeLineTimeAttack => '3 minuty. Sněz všechno.';

  @override
  String get lbModeLinePowerUp => 'Vylepšení. Spousta.';

  @override
  String get lbModeLinePerfect => 'Nikdy dvakrát tudy.';

  @override
  String get lbDiffEasyLine => 'trénink · mimo žebříček';

  @override
  String get lbDiffNormalLine => 'klasické tempo';

  @override
  String get lbDiffHardLine => 'pro machry';

  @override
  String lbComboWarm(String mult) {
    return '×$mult ZAHŘÁTO';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult ŽHAVÉ · JEZ DÁL';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult V PLAMENECH';
  }

  @override
  String get lbComboDecay => 'NĚCO SNĚZ. HNED.';

  @override
  String get lbComboBroken => 'kombo je pryč. stává se.';

  @override
  String lbLevelUp(String level) {
    return 'ÚR. $level · UŽ RYCHLEJI';
  }

  @override
  String lbLevelShort(String level) {
    return 'ÚR. $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'NEZRANITELNOST · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'zdi jsou teď spíš doporučení';

  @override
  String lbPowerSpeed(String secs) {
    return 'RYCHLOST · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'drž se';

  @override
  String lbPowerSlow(String secs) {
    return 'ZPOMALENÍ · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'užij si to';

  @override
  String lbPowerScore(String secs) {
    return '2× SKÓRE · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNET · ${secs}s';
  }

  @override
  String get lbRewindReady => 'PŘETOČENÍ NABITO';

  @override
  String perkLevelReached(int level) {
    return 'Máš úroveň $level';
  }

  @override
  String get perkPickTitle => 'VYBER JEDNO';

  @override
  String get perkShield => 'Druhý dech';

  @override
  String get perkShieldDesc => 'Příští náraz tě místo konce vrátí o 2 sekundy';

  @override
  String get perkSlow => 'Zpomalení';

  @override
  String get perkSlowDesc => 'Zpomalí hru na 20 sekund';

  @override
  String get perkDouble => 'Dvojité body';

  @override
  String get perkDoubleDesc => '2× body na 20 sekund';

  @override
  String get perkMagnetDesc =>
      '20 sekund přitahuje okolní jídlo rovnou do tlamy';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name KONČÍ · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SEKUND. PANIKAŘ S ROZUMEM.';

  @override
  String lbLifeLost(String left) {
    return 'O ŽIVOT MÍŇ · ZBÝVÁ $left';
  }

  @override
  String lbHudLen(String len) {
    return 'DÉLKA $len';
  }

  @override
  String get lbScoreLabel => 'SKÓRE';

  @override
  String get lbTurnLeft => 'DOLEVA';

  @override
  String get lbTurnRight => 'DOPRAVA';

  @override
  String get lbSwipeToSteer => 'ŘIĎ TAHEM PRSTU';

  @override
  String get lbPauseTitle => 'PAUZA';

  @override
  String get lbPauseLine => 'Jablko počká. Asi.';

  @override
  String get lbResume => 'POKRAČUJ';

  @override
  String get lbResumeSub => '3 · 2 · 1 A JEDEM';

  @override
  String get lbRestart => 'ZNOVU';

  @override
  String get lbRestartSub => 'stejný režim';

  @override
  String get lbPauseSettings => 'NASTAVENÍ';

  @override
  String get lbPauseSettingsSub => 'ovládání · zvuk';

  @override
  String get lbQuit => 'DO MENU';

  @override
  String get lbQuitSub => 'hra tím skončí';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'ZATÍM · $score B. · DÉLKA $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'BUM!';

  @override
  String lbCrashWall1(String len) {
    return 'Pusa na zeď při délce $len.';
  }

  @override
  String get lbCrashWall2 => 'Zeď tu byla první.';

  @override
  String get lbCrashWall3 => 'Zdi: odjakživa neporažené.';

  @override
  String get lbCrashWallScore => 'ZEĎ: 1 · TY: 0';

  @override
  String get lbCrashSelfTitle => 'AUU.';

  @override
  String get lbCrashSelf1 => 'Koušeš do sebe. Proč?';

  @override
  String get lbCrashSelf2 => 'Ocas: prý výborný.';

  @override
  String get lbCrashSelf3 => 'Zjištěna sebesvačina.';

  @override
  String get lbCrashTimeTitle => 'ČAS!';

  @override
  String get lbCrashTime1 => 'Čas vypršel. Jablka utekla.';

  @override
  String lbCrashTime2(String food) {
    return 'Tři minuty, jablka: $food. Respekt.';
  }

  @override
  String get lbCrashStepTitle => 'ŠLÁPNUTO.';

  @override
  String get lbCrashStep1 => 'Krok na vlastní cestu. Dokonalá hra neodpouští.';

  @override
  String get lbCrashQuitTitle => 'ÚTĚK.';

  @override
  String get lbCrashQuit1 => 'Konec na tvoje přání. Nic jsme neviděli.';

  @override
  String get lbCrashGeneric => 'Konec hry.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'DRUHÁ ŠANCE?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Zůstane ti délka $len a všech $score bodů.';
  }

  @override
  String get lbReviveWatch => 'REKLAMA · ZDARMA';

  @override
  String lbRevivePay(String cost) {
    return 'ZAPLATIT $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'máš $coins';
  }

  @override
  String get lbReviveDecline => 'NE, UKAŽ MI SKÓRE';

  @override
  String get lbRevivePro => 'OŽIVIT · ZDARMA S PRO';

  @override
  String get lbReviveProHint =>
      'Hráči Pro mají oživení zdarma. Jen tak mimochodem.';

  @override
  String get lbGoBest => 'REKORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'tak blízko. (ani ne.)';

  @override
  String get lbGoNewBest => 'NOVÝ REKORD!';

  @override
  String get lbGoNewBestLine => 'Tohle si zarámuj.';

  @override
  String lbGoRun(String run) {
    return 'HRA $run';
  }

  @override
  String get lbGoChartTitle => 'TVOJE HRA, ROZVINUTÁ';

  @override
  String lbGoChartStats(String food, String combo) {
    return 'JÍDLO $food · MAX ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 SLOUPEC = 1 SOUSTO · VYŠŠÍ = CHUTNĚJŠÍ';

  @override
  String get lbGoNoBites =>
      'V téhle hře nic snědeného. Graf začne prvním soustem.';

  @override
  String get lbAgain => 'ZNOVU';

  @override
  String get lbGoContinue => 'POKRAČUJ';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ nebo reklama · délka $len zůstane';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'zdarma s Pro · délka $len zůstane';
  }

  @override
  String get lbGoRevive => 'OŽIVIT';

  @override
  String get lbGoReviveWatchAd => 'PUSTIT REKLAMU';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'či $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'ZDARMA · PRO';

  @override
  String get lbGoReviveTimedOut => 'ČAS VYPRŠEL';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ ZÍSKÁNO';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'denní: $ready hotovo · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'zatím nic k vyzvednutí · hraj dál';

  @override
  String get lbClaim => 'VZÍT SI';

  @override
  String get lbGoDoubleCoins => '2× MINCE · REKLAMA';

  @override
  String get lbGoWatchReplay => 'PŘEHRÁT ZÁZNAM';

  @override
  String get lbHome => 'MENU';

  @override
  String get lbDailyTitle => 'DENNÍ VÝZVY';

  @override
  String get lbDailySubtitle => 'Tři svačiny denně. Nařídil doktor.';

  @override
  String lbDailyProgress(String done, String total) {
    return 'HOTOVO $done Z $total';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'série: $days dní',
      many: 'série: $days dne',
      few: 'série: $days dny',
      one: 'série: $days den',
    );
    return '$_temp0 · obnova za $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'obnova za $time';
  }

  @override
  String get lbClaimAll => 'VZÍT SI VŠE';

  @override
  String get lbClaimAllDouble => 'VZÍT SI VŠE ×2';

  @override
  String get lbClaimAllDoubleLine => 'krátká reklama, dvojitá kořist';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'TÝDENNÍ ÚKOLY · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'velká kořist padá v neděli';

  @override
  String get lbWeeklyTitle => 'TÝDENNÍ ÚKOLY';

  @override
  String get lbWeeklySubtitle => 'Větší svačiny. Máš na ně sedm dní.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'HRÁT: $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFEJE';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked z $total. Zbylých $locked tě soudí.';
  }

  @override
  String get lbFilterAll => 'VŠE';

  @override
  String lbFilterUnlocked(String count) {
    return 'ODEMČENO $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'ZAMČENO $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return 'HOTOVO $pct % · VYZVEDNUTO $claimed · ČEKÁ $waiting';
  }

  @override
  String get lbClaimed => 'UŽ MÁŠ';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'SEZÓNA';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'zbývá $days dní',
      many: 'zbývá $days dne',
      few: 'zbývají $days dny',
      one: 'zbývá $days den',
    );
    return '$season · $_temp0. Využij to.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · konec sezóny. Nová se blíží.';
  }

  @override
  String get lbTier => 'STUPEŇ';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'ODMĚNY PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP DO STUPNĚ $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'DALŠÍ · STUPEŇ $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Chybí $n stupňů. Jez rychleji.',
      many: 'Chybí $n stupně. Jez rychleji.',
      few: 'Chybí $n stupně. Jez rychleji.',
      one: 'Chybí $n stupeň. Jez rychleji.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n STUPŇŮ',
      many: '$n STUPNĚ',
      few: '$n STUPNĚ',
      one: '$n STUPEŇ',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · PUSTIT REKLAMU';
  }

  @override
  String get lbYouAreHere => 'JSI TADY';

  @override
  String get lbFree => 'ZDARMA';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'ŽEBŘÍČEK';

  @override
  String get lbRanksSubtitle => 'Řadí se podle tvé nejlepší hry. Žádný stres.';

  @override
  String get lbTabGlobal => 'SVĚT';

  @override
  String get lbTabWeekly => 'TÝDEN';

  @override
  String get lbTabFriends => 'PŘÁTELÉ';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · TY · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'TY · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$leader vede o $gap. Svač usilovněji.';
  }

  @override
  String get lbRanksLeader => 'Jsi na 1. místě. Všichni tě honí.';

  @override
  String get lbRanksEasyOnly => 'Lehké hry se nepočítají. Normální čeká.';

  @override
  String get lbRanksOffline => 'Žebříček potřebuje internet. Tvůj had ne.';

  @override
  String get lbRanksEmpty => 'Nikdo tu zatím není. Můžeš být první.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n her',
      many: '$n hry',
      few: '$n hry',
      one: '$n hra',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Tvůj had v číslech.';

  @override
  String get lbFunFact => 'ZAJÍMAVOST';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies koláčů',
      many: '$pies koláče',
      few: '$pies koláče',
      one: '$pies koláč',
    );
    return 'Snědená jablka: $apples. To je asi $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      many: '$minutes minuty',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0 plazení. Napij se.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups sebraných vylepšení',
      many: '$powerups sebraného vylepšení',
      few: '$powerups sebraná vylepšení',
      one: '$powerups sebrané vylepšení',
    );
    return '$_temp0. Chamtivost, to se nám líbí.';
  }

  @override
  String get lbSynced => 'POSTUP ULOŽEN V CLOUDU';

  @override
  String get lbSyncedLine => 'Offline? Klidně hraj. Doženeme to později.';

  @override
  String get lbSyncPending => 'ČEKÁ NA SYNCHRONIZACI';

  @override
  String get lbGuest => 'HRAJEŠ JAKO HOST';

  @override
  String get lbGuestLine => 'Propoj si účet a tenhle had ti zůstane navždy.';

  @override
  String lbSignedInWith(String provider) {
    return 'ÚČET · $provider';
  }

  @override
  String get lbStatBest => 'REKORD';

  @override
  String get lbStatGames => 'HRY';

  @override
  String get lbStatPlayTime => 'HERNÍ ČAS';

  @override
  String get lbStatAverage => 'PRŮMĚR';

  @override
  String get lbStatFood => 'SNĚDENO';

  @override
  String get lbStatPowerups => 'VYLEPŠENÍ';

  @override
  String get lbStats => 'STATISTIKY';

  @override
  String get lbReplays => 'ZÁZNAMY';

  @override
  String get lbFriends => 'PŘÁTELÉ';

  @override
  String get lbTrophies => 'TROFEJE';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'OBCHOD';

  @override
  String get lbStoreSubPro => 'Bez reklam. Všechen styl. Je to na tobě.';

  @override
  String get lbStoreSubCoins => 'Mince pro netrpělivé.';

  @override
  String get lbStoreSubThemes => 'Nové pole, staré zlozvyky.';

  @override
  String get lbStoreSubSkins => 'Stejný had. Mnohem víc stylu.';

  @override
  String get lbStoreSubTrails => 'Zanech stopu.';

  @override
  String get lbStoreSubPowerups => 'Malé podvody. Zcela legální.';

  @override
  String get lbSnakeCoins => 'HADÍ MINCE';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ ZDARMA';
  }

  @override
  String get lbFreeCoinsLine => 'za krátkou reklamu';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Bez reklam. Ani jedna. Nikdy.';

  @override
  String get lbProPerkRevive => 'Oživení zdarma v každé hře';

  @override
  String lbProPerkThemes(String count) {
    return 'Hraj ve všech $count malovaných světech';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Nasaď si kterýkoli z $skins skinů a $trails stop';
  }

  @override
  String get lbProPerkCoins => 'Dvakrát rychleji k cílům v obchodě s mincemi';

  @override
  String get lbMonthly => 'MĚSÍČNÍ';

  @override
  String get lbYearly => 'ROČNÍ';

  @override
  String get lbPerMonth => 'za měsíc';

  @override
  String get lbGoPro => 'ZÍSKAT PRO';

  @override
  String get lbProActive => 'MÁŠ PRO';

  @override
  String get lbProActiveLine => 'Díky, že podporuješ hada.';

  @override
  String get lbStoreFooter =>
      'Ceny určuje tvůj obchod s aplikacemi. Zrušit můžeš kdykoli.';

  @override
  String get lbRestorePurchases => 'OBNOVIT NÁKUPY';

  @override
  String get lbRestoreAccountHint =>
      'Máš víc účtů? Nákupy zůstávají u účtu, na kterém proběhly. Obnovíš je, když se přihlásíš právě k němu.';

  @override
  String get settingsRestoreSubtitle =>
      'Přihlas se k účtu, na kterém nákup proběhl';

  @override
  String get purchaseOtherAccountTitle => 'Koupeno na jiném účtu';

  @override
  String get purchaseOtherAccountBody =>
      'Tenhle nákup proběhl na jiném účtu Snake Classic a zůstává u něj. Pokud máš víc účtů, přihlas se k tomu, na kterém nákup proběhl.';

  @override
  String lbBuyPrice(String price) {
    return 'KOUPIT $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'KOUPIT · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'nebo zdarma s Pro';

  @override
  String get lbEquipped => 'NASAZENO';

  @override
  String get lbEquip => 'NASADIT';

  @override
  String get lbSkinTagGolden => 'Bohatý. Slavný. Trochu namyšlený.';

  @override
  String get lbSkinTagFire => 'Na dotek pálí.';

  @override
  String get lbSkinTagIce => 'Pod tlakem ledově klidný.';

  @override
  String get lbSkinTagElectric => 'Šokující rychlost.';

  @override
  String get lbSkinTagRainbow => 'Všechny barvy. Naráz.';

  @override
  String get lbSkinTagNeon => 'Je vidět i z vesmíru.';

  @override
  String get lbSkinTagShadow => 'Teď ho ještě vidíš.';

  @override
  String get lbSkinTagGalaxy => 'Má v sobě celé světy.';

  @override
  String get lbSkinTagCrystal => 'Pozor, křehké.';

  @override
  String get lbSkinTagCosmic => 'Energie celého vesmíru.';

  @override
  String get lbSkinTagDragon => 'Podle práva to není drak.';

  @override
  String get lbSettingsTitle => 'NASTAVENÍ';

  @override
  String get lbSettingsSubtitle => 'Ladit, dokud to nesedne.';

  @override
  String get lbControls => 'OVLÁDÁNÍ';

  @override
  String get lbCtrlSwipe => 'TAHY';

  @override
  String get lbCtrlSwipeSub => 'kdekoli';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 šipky';

  @override
  String get lbCtrlTurn => 'ZATÁČET';

  @override
  String get lbCtrlTurnSub => 'vlevo · vpravo';

  @override
  String get lbCtrlStick => 'PÁČKA';

  @override
  String get lbCtrlStickSub => 'plovoucí';

  @override
  String get lbCtrlTagSwipe => 'Klasika';

  @override
  String get lbCtrlTagDpad => 'Přesné';

  @override
  String get lbCtrlTagTurn => 'Pohodové';

  @override
  String get lbCtrlTagStick => 'Oblíbené u autora';

  @override
  String get gameJoystickHintDetail =>
      'Táhni nahoru, dolů, doleva nebo doprava';

  @override
  String get lbGameplay => 'HRATELNOST';

  @override
  String get lbMode => 'REŽIM';

  @override
  String get lbBoard => 'POLE';

  @override
  String get lbDifficulty => 'OBTÍŽNOST';

  @override
  String get lbCrashReplay => 'ZÁZNAM NÁRAZU';

  @override
  String get lbCrashReplaySub => 'jak dlouho si to budeš vyčítat';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'VYSOKÁ OBNOVOVACÍ FREKVENCE';

  @override
  String get settingsHighRefreshUnavailable => 'na tomto displeji nedostupné';

  @override
  String get lbTheme => 'MOTIV';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free ZDARMA · $premium PRÉMIOVÝCH';
  }

  @override
  String get lbSoundFeel => 'ZVUK A ODEZVA';

  @override
  String get lbSoundFx => 'ZVUKOVÉ EFEKTY';

  @override
  String get lbSoundFxSub => 'křupavé, jak má být';

  @override
  String get lbMusic => 'HUDBA';

  @override
  String get lbHaptics => 'VIBRACE';

  @override
  String get lbHapticsSub => 'malé brnknutí při každém soustu';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'hladké jako máslo (pokud to telefon zvládne)';

  @override
  String get lbReplayTutorial => 'PŘEHRÁT NÁVOD';

  @override
  String get lbPrivacy => 'SOUKROMÍ';

  @override
  String get lbVersusTitle => 'DUEL';

  @override
  String get lbVersusSubtitle => 'Skuteční lidé. Skuteční hadi. Skutečná řež.';

  @override
  String get lbWins => 'VÝHRY';

  @override
  String get lbLosses => 'PROHRY';

  @override
  String get lbDraws => 'REMÍZY';

  @override
  String get lbRating => 'RATING';

  @override
  String get lbQuickMatch => 'RYCHLÝ ZÁPAS';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klasika. Soupeře ti najdeme během pár sekund.';

  @override
  String get lbFindMatch => 'NAJÍT ZÁPAS';

  @override
  String lbSearching(String secs) {
    return 'ČENICHÁME SOUPEŘE… ${secs}s';
  }

  @override
  String get lbCancel => 'ZRUŠIT';

  @override
  String get lbGotCode => 'MÁŠ KÓD?';

  @override
  String get lbGotCodeLine =>
      'Šest písmen. Na velikosti nezáleží. Na přátelství možná.';

  @override
  String get lbCreateRoom => 'NOVÁ MÍSTNOST';

  @override
  String get lbCreateRoomLine => 'Pozvi přátele. Nebo úhlavní přátele.';

  @override
  String get lbHouseSnake =>
      'Nikdo odvážný není online? Po 15 s nastoupí domácí had. A neprovokuje.';

  @override
  String get lbTournamentsLive => 'TURNAJE · ŽIVĚ';

  @override
  String get lbTournamentsLine => 'Bronz zdarma · stříbrné a zlaté vstupy';

  @override
  String get lbRoomTitle => 'MÍSTNOST';

  @override
  String get lbRoomSubtitle => 'Pošli kód. Nervózně čekej.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'HRÁČI $count/$max';
  }

  @override
  String get lbYou => 'TY';

  @override
  String get lbRival => 'SOUPEŘ';

  @override
  String get lbWaitingYou => 'ČEKÁ SE · klepni na HOTOVO';

  @override
  String get lbWaiting => 'ČEKÁ';

  @override
  String get lbReadyThem => 'PŘIPRAVEN · výhružně se protahuje';

  @override
  String get lbReadyYou => 'PŘIPRAVENO · nervy z oceli';

  @override
  String get lbReadyCheck => 'POTVRZENÍ';

  @override
  String get lbReady => 'HOTOVO';

  @override
  String get lbLeaveRoom => 'OPUSTIT MÍSTNOST';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'ŽIVĚ';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival vede o $gap bodů. Drzost.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Vedeš o $gap. Hlavně nezpychni.';
  }

  @override
  String get lbMatchTied => 'Vyrovnané. Něco sněz.';

  @override
  String get lbVictory => 'VÍTĚZSTVÍ';

  @override
  String lbVictoryLine(String rival) {
    return '$rival na tvého hada nestačí.';
  }

  @override
  String get lbDefeat => 'PORÁŽKA';

  @override
  String lbDefeatLine(String rival) {
    return 'Tentokrát vyhrává $rival.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Narazili oba hadi. Rozhodlo skóre soupeře.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival teď bude k nevydržení.';
  }

  @override
  String get lbDraw => 'REMÍZA';

  @override
  String get lbDrawLine => 'Dokonalá rovnováha. Dáte odvetu?';

  @override
  String get lbVersusFooterVictory =>
      'Každá výhra jen čeká na obhajobu titulu.';

  @override
  String get lbVersusFooterDraw => 'Každá remíza jen čeká na rozhodnutí.';

  @override
  String get lbVersusFooterDefeat => 'Každá prohra jen čeká na odvetu.';

  @override
  String get lbFinal => 'KONEC';

  @override
  String get lbMatchOver => 'Konec zápasu.';

  @override
  String get lbLength => 'DÉLKA';

  @override
  String get lbSurvived => 'ČAS PŘEŽITÍ';

  @override
  String get lbRematch => 'ODVETA';

  @override
  String get lbBackToLobby => 'ZPĚT DO LOBBY';

  @override
  String get lbAdBreak => 'REKLAMNÍ PAUZA';

  @override
  String lbAdBreakLine(String coins) {
    return 'Teď poběží reklama. Zhlédneš ji celou za $coins mincí?';
  }

  @override
  String get lbAdBreakLine2 => 'Nebo si pusť krátkou, ale bez mincí.';

  @override
  String lbAdStartsIn(String secs) {
    return 'ZAČNE ZA $secs · NEBO ZVOL KRÁTKOU';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ PO SKONČENÍ';
  }

  @override
  String get lbWatchNow => 'PUSTIT TEĎ';

  @override
  String get lbShortAd => 'KRÁTKÁ REKLAMA';

  @override
  String get lbAdBackHint => 'Krátkou reklamu zvolíš i gestem Zpět.';

  @override
  String get lbAdStarting => 'REKLAMA ZAČÍNÁ…';

  @override
  String get lbNoAdNow => 'Teď není žádná reklama. Zkus to za chvilku.';

  @override
  String get lbServerDown =>
      'Naše servery narazily do zdi. Tvůj postup je v tomhle telefonu v bezpečí.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · skuteční soupeři';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count odměn čeká',
      many: '$count odměny čeká',
      few: '$count odměny čekají',
      one: '$count odměna čeká',
    );
    return 'Stupeň $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Získej XP v každé hře';

  @override
  String get lbMenuHowToPlay => 'JAK HRÁT';

  @override
  String get lbMenuTournaments => 'TURNAJE';

  @override
  String get lbMenuAbout => 'O HŘE';

  @override
  String get lbMenuHowToPlaySub => 'Tahy, režimy, vylepšení';

  @override
  String get lbMenuAboutSub => 'verze, autoři, právní informace';

  @override
  String get lbMenuFriendsSub => 'Přidej si soupeře, zjisti, kdo hraje';

  @override
  String get lbMenuTrophiesSub => 'Milníky k odemčení';

  @override
  String get lbLoadFailedTitle => 'Nepodařilo se načíst';

  @override
  String get lbLoadFailedLine =>
      'Zkontroluj připojení a zkus to znovu. Tvůj postup je v tomhle telefonu v bezpečí.';

  @override
  String get lbSetupLoadoutNone => 'KLEPNI A NABIJ';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'NABITO: $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'NABITO · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Host může hrát a ukládat postup v zařízení, ale nemůže nakupovat. Až budeš chtít předplatné nebo nákup, přihlas se přes Apple, Google nebo e-mail.';

  @override
  String get lbGuestNoteNoApple =>
      'Host může hrát a ukládat postup v zařízení, ale nemůže nakupovat. Až budeš chtít předplatné nebo nákup, přihlas se přes Google nebo e-mail.';

  @override
  String get lbAuthLegalTitle => 'SOUKROMÍ A PODMÍNKY';

  @override
  String get lbConsentTitle => 'NOVÉ PODMÍNKY';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'ULOŽIT POSTUP';

  @override
  String get lbUsernameTitle => 'PŘEZDÍVKA';

  @override
  String get lbShowPassword => 'Zobrazit heslo';

  @override
  String get lbHidePassword => 'Skrýt heslo';

  @override
  String get lbSignedIn => 'PŘIHLÁŠENO';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Každá hra se počítá. I ty nepovedené.';

  @override
  String get lbTrendUp => 'STOUPÁŠ';

  @override
  String get lbTrendDown => 'KLESÁŠ';

  @override
  String get lbTrendFlat => 'DRŽÍŠ SE';

  @override
  String get lbReplaysSubtitle => 'Zůstávají v zařízení. Nikam se nenahrávají.';

  @override
  String get lbReplayTitle => 'ZÁZNAM';

  @override
  String get lbReplayEnded => 'KONEC';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUZA';

  @override
  String get lbReplayPrevFrame => 'PŘEDCHOZÍ SNÍMEK';

  @override
  String get lbReplayNextFrame => 'DALŠÍ SNÍMEK';

  @override
  String get lbFriendsSubtitle => 'Hadi, které znáš. Soupeři, které porazíš.';

  @override
  String lbDurDayHour(String d, String h) {
    return '$d d $h h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'SÉRIE: $days DNÍ',
      many: 'SÉRIE: $days DNE',
      few: 'SÉRIE: $days DNY',
      one: 'SÉRIE: $days DEN',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points B.';
  }

  @override
  String get lbRefresh => 'OBNOVIT';

  @override
  String get lbRouteErrorTitle => 'STOPA ZTRACENA';

  @override
  String get lbRouteErrorBody => 'Tahle obrazovka v této verzi hry neexistuje.';

  @override
  String get lbRouteErrorHome => 'ZPĚT DO MENU';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTA A KLÁVESY';

  @override
  String get lbCtrlReferenceSub => 'co dělá každý tah a klávesa';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, zamčeno';
  }

  @override
  String get lbLanguageRow => 'JAZYK APLIKACE';

  @override
  String get lbPerYearBestValue => 'za rok · nejvýhodnější';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'za rok\n$perMonth/měsíc';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'SLEVA NA PRO: $percent %';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Končí $date. Plán se obnovuje za cenu po slevě.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−$percent %';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro se slevou $percent %';
  }

  @override
  String storeSavePercent(int percent) {
    return 'UŠETŘI $percent %';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '${days}denní zkouška zdarma, pak $price$period. Zruš ji před koncem a nic nezaplatíš.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, obnovuje se automaticky. Zrušit můžeš kdykoli.';
  }

  @override
  String get lbProAlsoIncluded => 'NAVÍC ZÍSKÁŠ';

  @override
  String get lbFreeTrack => 'ODMĚNY ZDARMA';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Využij to.';
  }

  @override
  String get lbEndsIn => 'KONČÍ ZA';

  @override
  String get lbStartsIn => 'ZAČÍNÁ ZA';

  @override
  String get dfTitle => 'Jak se ti hra líbí?';

  @override
  String get dfBody => 'Ohodnoť ji od 1 do 5. Komentář není povinný.';

  @override
  String get dfLow => 'Nic moc';

  @override
  String get dfHigh => 'Skvělá';

  @override
  String dfRatingOption(int rating) {
    return '$rating z 5';
  }

  @override
  String get dfFixFirst => 'Co máme opravit jako první? (nepovinné)';

  @override
  String get dfTooHard => 'Moc těžké';

  @override
  String get dfCommentLabel => 'Komentář (nepovinný)';

  @override
  String get dfSend => 'Odeslat';

  @override
  String get dfNotNow => 'Teď ne';

  @override
  String get dfThanks => 'Díky — moc nám to pomůže.';

  @override
  String get lbHomeFreePowerUp => 'VYLEPŠENÍ';

  @override
  String get lbHomeFreePowerUpSub => 'zdarma · krátká reklama';

  @override
  String get lbHomePowerUps => 'VYLEPŠENÍ';

  @override
  String lbHomePowerUpsSub(String count) {
    return 'máš $count · jedno si nabij';
  }

  @override
  String get controlsHintSwipe => 'Zatáčej tahem prstu';

  @override
  String get controlsHintButtons => 'Zatáčej klepnutím na šipky';

  @override
  String get controlsHintTurn => 'Zatáčej klepnutím vlevo nebo vpravo';

  @override
  String get goNextUp => 'CO DÁL';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Sezóna · stupeň $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Zítra · den $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Dnešní bonus čeká v menu · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Připomenout zítra';

  @override
  String goRemindBody(Object score) {
    return 'Jedno šťouchnutí, ať překonáš $score. Nic víc.';
  }

  @override
  String get goRemindSet => 'Připomínka na zítra je nastavená';

  @override
  String get settingsSectionMoreGames => 'DALŠÍ HRY OD NÁS';

  @override
  String get moreGamesTitle => 'DALŠÍ HRY';

  @override
  String get moreGamesSubtitle => 'Další hry od tvůrců Snake Classic.';

  @override
  String get moreGamesMenuSub => 'hlavolamy, běhačky, střílečky';

  @override
  String get moreGamesSpaceShooter =>
      'Retro pixelová střílečka jako na starém telefonu';

  @override
  String get moreGamesSpaceShooterMore =>
      'Zelený displej, velké pixely a boss na konci každé úrovně. Ovládej ji klávesnicí, joystickem nebo jen prstem.';

  @override
  String get moreGamesOurPick => 'NÁŠ TIP';

  @override
  String get moreGamesGet => 'ZÍSKAT ZDARMA';

  @override
  String get moreGamesOffline => 'Hraje se offline';

  @override
  String moreGamesLevels(int count) {
    return '$count úrovní';
  }

  @override
  String moreGamesModes(int count) {
    return '$count režimů';
  }

  @override
  String get moreGamesDaily => 'Každý den nová výzva';

  @override
  String get moreGamesNoTimers => 'Bez časovače';

  @override
  String get moreGamesSolvable => 'Vždy řešitelné';

  @override
  String get moreGamesWorldRanks => 'Světové žebříčky';

  @override
  String get moreGamesSunstone => 'Běh chrámem: táhni, skákej a uteč jaguárům';

  @override
  String get moreGamesPourfect => 'Pohodové třídění kuliček, funguje i offline';

  @override
  String get moreGamesScrewOut =>
      'Klidný hlavolam: vyšroubuj šrouby, uvolni desky';

  @override
  String get moreGamesGridwell => 'Nonogramy: odhal logikou obrázek z pixelů';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitaire: spojuj kameny, vyčisti pole';

  @override
  String get moreGamesFeatherwell =>
      'Útulné třídění ptáčků: každé hejno přidá do písně svůj hlas';

  @override
  String get updatePlayOfferBody =>
      'Nová verze Snake Classic je připravená. Aktualizace trvá asi minutu a hra se pak sama restartuje.';

  @override
  String get updateActionUpdateNow => 'Aktualizovat';

  @override
  String get ctrlButtonSize => 'Velikost tlačítek';

  @override
  String get ctrlSizeSmall => 'Malá';

  @override
  String get ctrlSizeNormal => 'Normální';

  @override
  String get ctrlSizeLarge => 'Velká';

  @override
  String get ctrlSizeExtraLarge => 'Obří';

  @override
  String get ctrlSwipeSensitivity => 'Citlivost tahu';

  @override
  String get ctrlSensitivityLow => 'Nízká';

  @override
  String get ctrlSensitivityNormal => 'Normální';

  @override
  String get ctrlSensitivityHigh => 'Vysoká';

  @override
  String get ctrlIntroTitle => 'Vyber si ovládání';

  @override
  String get ctrlIntroBody =>
      'Tahy, D-pad, tlačítka zatáčení nebo páčka: řiď tak, jak ti to sedne. Změnit to můžeš kdykoli.';

  @override
  String get ctrlIntroTune =>
      'V Nastavení → Ovládání nebo v menu pauzy můžeš zvětšit tlačítka, posunout D-pad nebo změnit délku tahu.';

  @override
  String get ctrlIntroPlay => 'Hrát';

  @override
  String get abTitle => 'O hře';

  @override
  String get abSubtitle => 'O hře a o tom, kdo ji dělá.';

  @override
  String get abTheGame => 'Hra';

  @override
  String get abGameStory =>
      'Snake Classic je had, se kterým jsme vyrůstali, postavený znovu pro dnešek. Jedno klepnutí a hraješ: 8 režimů, 11 malovaných světů, každý den nová výzva a živé duely 1v1. Žádný zmatek, žádný spěch. Jen ty, had a další jablko.';

  @override
  String get abInside => 'Co je uvnitř';

  @override
  String get abYourStory => 'Tvůj příběh';

  @override
  String get abNoGamesYet =>
      'Tvůj příběh začne první hrou. Tak do toho, jablko čeká.';

  @override
  String get abStatGames => 'Hry';

  @override
  String get abStatBest => 'Rekord';

  @override
  String get abStatFood => 'Snědená jablka';

  @override
  String get abStatTime => 'Odehraný čas';

  @override
  String abPlayingSince(String date) {
    return 'Hraješ od $date';
  }

  @override
  String get abMadeBy => 'Vytváří';

  @override
  String get abDevRole => 'Nezávislý vývoj her';

  @override
  String get abDevNote =>
      'Ahoj, tady Pranta. Na Snake Classic pracuju bez týmu a každá aktualizace začíná tím, co mi hráči napíšou. Pokud ti něco nesedí nebo máš nápad, dej mi vědět. Budu mít radost.';

  @override
  String get abWebsite => 'Web';

  @override
  String get abFeedback => 'Napsat názor';

  @override
  String get abFeedbackSub => 'Nápady, chyby, cokoli';

  @override
  String get abThanks => 'Děkujeme';

  @override
  String get abThanksBody =>
      'Všem, kdo hrajete, hodnotíte a píšete: děkujeme. Díky vám had pořád roste.';

  @override
  String get crChipHowToPlay => 'Jak hrát';

  @override
  String get tuTitle => 'Nový motiv odemčen';

  @override
  String tuBody(String theme) {
    return '$theme je na dalších 24 hodin tvůj. Vyzkoušej ho hned, nebo si ho zapni později v Nastavení či v Obchodě.';
  }

  @override
  String get tuTry => 'Vyzkoušet';

  @override
  String get tuLater => 'Později';

  @override
  String get storeProOneTime =>
      'Radši zaplatíš jednou? Odstranit reklamy je jednorázový nákup.';

  @override
  String get storeProDownloads => 'Přes 50 000 stažení. Děkujeme!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ na Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return 'O $count KRATŠÍ';
  }

  @override
  String get hintBonus => 'Zlaté jídlo: 25 bodů';

  @override
  String get hintSpecial => 'Hvězda: 50 bodů';

  @override
  String get hintGolden => 'Zlaté jablko: 100 bodů!';

  @override
  String get hintBerry => 'Fit borůvka: had je o 3 kratší';

  @override
  String get hintSpeed => 'Zrychlení: rychleji a dvojité body';

  @override
  String get hintShield => 'Štít: projdeš zdmi i vlastním tělem';

  @override
  String get hintScore => 'Dvojité body za každé sousto';

  @override
  String get hintSlow => 'Zpomalení: víc času na řízení';

  @override
  String get hintMagnet => 'Magnet: okolní jídlo míří k tobě';

  @override
  String get hintRewind => 'Přetočení: příští náraz se vrátí zpět';

  @override
  String lbLevelGift(String level) {
    return 'ÚR. $level · VYLEPŠENÍ ZDARMA';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'RYCHLOST · 2× · ${secs}s';
  }

  @override
  String get goTipTap => 'Tip: klepni na desku na straně, kam chceš zatočit.';

  @override
  String get goTipWall => 'Tip: zatoč pár políček před zdí.';

  @override
  String get goTipTail => 'Tip: nech trochu místa mezi hlavou a ocasem.';

  @override
  String goTryMode(String mode) {
    return 'ZKUS: $mode';
  }

  @override
  String get pfTitle => 'Řekni nám, co je špatně';

  @override
  String get pfRowSubtitle => 'Jde to přímo k vývojáři';

  @override
  String get pfControls => 'Ovládání';

  @override
  String get pfAds => 'Reklamy';

  @override
  String get pfPerformance => 'Seká se nebo zlobí';

  @override
  String get pfOther => 'Něco jiného';

  @override
  String get pfMessage => 'Co se stalo?';

  @override
  String get pfMessageOptional => 'Co se stalo? (nepovinné)';

  @override
  String get pfSentWith =>
      'Pošle se i verze hry, model telefonu a nastavení ovládání.';

  @override
  String get pfFailed => 'Nepodařilo se to uložit. Zkus to znovu.';

  @override
  String get ccQuestion => 'Jak ti sedí ovládání?';

  @override
  String get ccGood => 'Dobře';

  @override
  String get ccNotGreat => 'Nic moc';

  @override
  String get ccPickTitle => 'Najdi, co ti sedne';

  @override
  String get ccPickBody => 'Klepni na ovládání a přepneš ho. Uloží se hned.';

  @override
  String get ccPickDone => 'Hotovo';

  @override
  String get raceTitle => 'Závod s rekordem';

  @override
  String get raceLine =>
      'Dohoň průhledného hada ze své nejlepší hry. Stejné jídlo, žádná vylepšení.';

  @override
  String get raceSetPace => 'URČI TEMPO';

  @override
  String raceAhead(String gap) {
    return 'VEDEŠ O $gap';
  }

  @override
  String raceBehind(String gap) {
    return 'ZTRÁCÍŠ $gap';
  }

  @override
  String get raceEven => 'VYROVNANÉ';

  @override
  String get raceAgain => 'Závodit znovu';

  @override
  String get raceCourse => 'Trať';

  @override
  String get raceRival => 'Soupeř';

  @override
  String get raceRivalBest => 'Tvůj rekord';

  @override
  String get raceRivalLast => 'Poslední závod';

  @override
  String get raceNoRun => 'zatím bez závodu';

  @override
  String get raceNewFood => 'Nové rozmístění jídla na této trati';

  @override
  String get raceNewFoodConfirm =>
      'Smaže to tvůj rekord na této trati. Potvrď dalším klepnutím.';

  @override
  String get raceStart => 'Závodit';

  @override
  String get raceTookLead => 'JSI VE VEDENÍ';

  @override
  String get raceRivalDone => 'TADY TVÁ STARÁ HRA SKONČILA';

  @override
  String get raceNewBest => 'NOVÝ REKORD! JEĎ DÁL';

  @override
  String raceWonBy(String n) {
    return 'VÝHRA O $n';
  }

  @override
  String raceLostBy(String n) {
    return 'PROHRA O $n';
  }

  @override
  String get raceTied => 'REMÍZA';

  @override
  String raceStreak(String n) {
    return 'SÉRIE VÝHER: $n';
  }

  @override
  String get raceYou => 'Ty';

  @override
  String get shareAppTitle => 'Sdílet Snake Classic';

  @override
  String get shareAppSub => 'Pošli hru kamarádům';

  @override
  String get shareAppText => 'Hraju Snake Classic. Pojď překonat moje skóre!';

  @override
  String get shareScoreLabel => 'Sdílet moje skóre';

  @override
  String shareScoreText(String score) {
    return 'Moje skóre ve Snake Classic: $score. Překonáš ho?';
  }

  @override
  String get shareRoomLabel => 'Sdílet kód místnosti';

  @override
  String shareRoomText(String code) {
    return 'Zahraj si proti mně Snake Classic! Kód mé místnosti: $code';
  }

  @override
  String get updCheckTitle => 'Zkontrolovat aktualizace';

  @override
  String updCheckVersion(String version) {
    return 'Verze $version';
  }

  @override
  String get updCheckChecking => 'Kontroluji…';

  @override
  String get updCheckUpToDate => 'Máš nejnovější verzi';

  @override
  String get updCheckFailed => 'Kontrola se nepovedla. Zkus to později.';

  @override
  String get notifBlockedTitle => 'Oznámení jsou vypnutá';

  @override
  String get notifBlockedSub => 'Blokuje je telefon. Klepni a zapni je.';

  @override
  String get updateFailedTitle => 'Aktualizace se nedokončila';

  @override
  String get updateFailedBody =>
      'Tvůj postup je v bezpečí a můžeš hrát dál. Zkus to znovu, nebo hru aktualizuj v Google Play.';

  @override
  String get updateOpenPlay => 'Otevřít Google Play';

  @override
  String get continueRunTitle => 'Pokračovat ve hře?';

  @override
  String continueRunBody(String score, String level) {
    return 'Skóre $score, úroveň $level. Tvůj had čeká přesně tam, kde zůstal.';
  }

  @override
  String get continueRunNew => 'NOVÁ HRA';

  @override
  String get mazesTitle => 'Bludiště';

  @override
  String get mazesHow =>
      '20 bludišť, v každém 3 životy. Neztrať žádný a máš 3 hvězdy.';

  @override
  String mazeName(String n) {
    return 'BLUDIŠTĚ $n';
  }

  @override
  String mazeGoal(String n) {
    return 'SNĚZ $n A MÁŠ HOTOVO';
  }

  @override
  String get mazeCleared => 'BLUDIŠTĚ HOTOVO';

  @override
  String get mazeNext => 'DALŠÍ';

  @override
  String get mazeAll => 'VŠECHNA BLUDIŠTĚ';

  @override
  String mazeStars(String n) {
    return 'Hvězdy: $n ze 3';
  }

  @override
  String get mazeLocked => 'Nejdřív dokonči předchozí bludiště';

  @override
  String get stepTitle => 'Krokový režim';

  @override
  String get stepHow =>
      'Had se hýbe, jen když se hýbeš ty. Dostaň se k jablku, než ti dojdou tahy.';

  @override
  String get stepStart => 'JEDNO PŘEJETÍ NEBO KLEPNUTÍ = JEDEN TAH';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TAHŮ',
      many: '$n TAHU',
      few: '$n TAHY',
      one: '$n TAH',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'ŽÁDNÉ TAHY';

  @override
  String get stepOutLine => 'Tahy došly. Jablko čekalo.';

  @override
  String get stepBoxedTitle => 'V PASTI';

  @override
  String get stepBoxedLine => 'Had ze všech stran. Celý tvůj.';

  @override
  String get goalsTitle => 'PRVNÍ CÍLE';

  @override
  String goalEat(int n) {
    return 'Sněz $n jablek';
  }

  @override
  String goalScore(int n) {
    return 'Získej $n bodů v jedné hře';
  }

  @override
  String get goalPowerUp => 'Seber vylepšení';

  @override
  String goalPlay(int n) {
    return 'Zahraj $n her';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zbývá $n',
      many: 'Zbývá $n',
      few: 'Zbývají $n',
      one: 'Poslední',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cíl splněn! Zbývá $n',
      many: 'Cíl splněn! Zbývá $n',
      few: 'Cíl splněn! Zbývají $n',
      one: 'Cíl splněn! Už jen poslední',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Splň všech 6 prvních cílů a získej hada Klíčka';

  @override
  String get goalsAllDone => 'Všechny první cíle splněny';

  @override
  String get goalsEarned => 'Had Klíček je tvůj';

  @override
  String get skinSprout => 'Had Klíček';

  @override
  String get skinSproutDesc => 'Mladý zelený had se dvěma lístky na hlavě';

  @override
  String get streakForgiven => 'Jeden vynechaný den se odpouští';

  @override
  String goBestThenMode(String mode) {
    return 'Nový rekord! Teď zkus: $mode';
  }

  @override
  String get practiceTitle => 'ZKUS TO ZNOVU';

  @override
  String get practiceHow => 'Trénink. Tady se nic nepočítá.';

  @override
  String get practiceMadeIt => 'ZVLÁDNUTO';

  @override
  String get practiceAgain => 'ZNOVU';

  @override
  String get practiceBack => 'ZPĚT';

  @override
  String get dailyBoardTitle => 'Hra dne';

  @override
  String get dailyBoardHow =>
      'Stejná plocha a stejné jídlo pro všechny. Počítá se tvá nejlepší hra.';

  @override
  String get dailyBoardToday => 'Dnes';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hráčů',
      few: '$n hráči',
      one: '$n hráč',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'DNES NEJLÉPE: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rank. z $total';
  }

  @override
  String get dailyBoardSee => 'Zobrazit pořadí';

  @override
  String get dailyBoardNotPlayed => 'Tady nemáš žádnou hru';

  @override
  String get dailyBoardWaiting => 'Tvá nejlepší hra ještě nebyla odeslána';

  @override
  String get dailyBoardEmpty => 'Tuhle plochu nikdo nehrál';
}
