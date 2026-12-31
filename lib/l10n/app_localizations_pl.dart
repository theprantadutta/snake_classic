// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get settingsSectionLanguage => 'JĘZYK';

  @override
  String get languageSystemDefault => 'Domyślny systemowy';

  @override
  String get languageSystemDefaultSubtitle => 'Użyj języka urządzenia';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get mpOpponent => 'Przeciwnik';

  @override
  String get mpTimeUpDraw => 'Koniec czasu — idealny remis!';

  @override
  String get mpTimeUpYouWon => 'Koniec czasu — Twój wynik był wyższy.';

  @override
  String get mpTimeUpYouLost => 'Koniec czasu — przeciwnik miał wyższy wynik.';

  @override
  String get mpMutualCrashDraw => 'Oba węże się rozbiły — remis!';

  @override
  String get mpMutualCrashYouWon =>
      'Oba węże się rozbiły — zdecydował Twój wynik.';

  @override
  String get mpMutualCrashYouLost =>
      'Oba węże się rozbiły — zdecydował wynik przeciwnika.';

  @override
  String get mpMatchCancelled => 'Mecz został anulowany.';

  @override
  String get mpLastSnakeStanding =>
      'Przeciwnik się rozbił. Ostatni wąż na planszy!';

  @override
  String get mpDeathWall => 'Uderzyłeś w ścianę.';

  @override
  String get mpDeathSelf => 'Uderzyłeś w samego siebie.';

  @override
  String get mpDeathOpponent => 'Uderzyłeś w przeciwnika.';

  @override
  String get mpDeathHeadOn => 'Czołowe zderzenie!';

  @override
  String get mpDeathForfeit =>
      'Zbyt długo bez połączenia — mecz oddany walkowerem.';

  @override
  String get mpBetterLuck => 'Powodzenia następnym razem!';

  @override
  String get mpRewardProcessing => 'Przetwarzanie nagród…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count monety',
      many: '+$count monet',
      few: '+$count monety',
      one: '+$count moneta',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Opuścić grę?';

  @override
  String get mpLeaveGameBody =>
      'Mecz trwa dalej na serwerze — wyjście oznacza poddanie.';

  @override
  String get mpLeave => 'Wyjdź';

  @override
  String get mpReconnecting => 'PONOWNE ŁĄCZENIE…';

  @override
  String get mpReconnectingBody => 'Mecz wciąż trwa na serwerze.';

  @override
  String get mpGetReady => 'PRZYGOTUJ SIĘ';

  @override
  String get mpDroppingIntoArena => 'Wrzucamy Cię na arenę…';

  @override
  String get mpWaitingPlayer => 'Oczekiwanie…';

  @override
  String get mpOut => 'ODPADŁ';

  @override
  String get mpLength => 'DŁUGOŚĆ';

  @override
  String get mpReconnectingInline => 'łączenie…';

  @override
  String get puSpeedBoost => 'Przyspieszenie';

  @override
  String get puInvincibility => 'Nieśmiertelność';

  @override
  String get puScoreMultiplier => 'Mnożnik punktów';

  @override
  String get puSlowMotion => 'Spowolnienie';

  @override
  String get homeNoAdReady =>
      'Reklama nie jest jeszcze gotowa — spróbuj za kilka sekund.';

  @override
  String get homeFreeSpeedBoostTitle => 'Darmowe przyspieszenie';

  @override
  String get homeFreeSpeedBoostBody =>
      'Obejrzyj krótką reklamę, aby dodać darmowe przyspieszenie do ekwipunku. Aktywuje się 5 sekund po rozpoczęciu następnej gry.';

  @override
  String get homeNotNow => 'Nie teraz';

  @override
  String get homeWatchAd => 'Obejrzyj reklamę';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Darmowe przyspieszenie dodane do ekwipunku!';

  @override
  String get homeAdNotFinished =>
      'Reklama nieukończona — obejrzyj całą, aby odebrać nagrodę.';

  @override
  String get homeStartPlaying => 'ROZPOCZNIJ GRĘ';

  @override
  String get settingsSectionVisual => 'WYGLĄD';

  @override
  String get settingsSectionNotifications => 'POWIADOMIENIA';

  @override
  String get settingsSectionUserProfile => 'PROFIL UŻYTKOWNIKA';

  @override
  String get settingsSectionHelp => 'POMOC I SAMOUCZEK';

  @override
  String get settingsSectionLegal => 'INFORMACJE PRAWNE';

  @override
  String get settingsSectionPremium => 'FUNKCJE PREMIUM';

  @override
  String get settingsSnapMovement => 'Ruch skokowy';

  @override
  String get settingsSnapMovementSubtitle =>
      'Poruszaj się pole po polu jak w oryginale. Skręty następują natychmiast.';

  @override
  String get gameTurnLeft => 'Skręć w lewo';

  @override
  String get gameTurnRight => 'Skręć w prawo';

  @override
  String get gameTurnControls => 'Przyciski skrętu';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Pchnij, by sterować';

  @override
  String get wtControlOptionsTitle => 'Nie lubisz przesuwać?';

  @override
  String get wtControlOptionsMsg =>
      'Wolisz przyciski? Zatrzymaj grę i wybierz D-Pad, dwa duże przyciski skrętu albo pływający joystick. Włącz Ruch skokowy, jeśli chcesz, by każdy skręt następował natychmiast. Wszystko to znajdziesz też w Ustawieniach → Sterowanie.';

  @override
  String get insTurnButtons => 'Przyciski skrętu';

  @override
  String get insTurnButtonsDesc =>
      'Dwa duże przyciski, po jednym w rogu: skręć w lewo, skręć w prawo. Nigdy zawracania';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Dotknij dowolnego miejsca w strefie sterowania i przesuń w górę, w dół, w lewo lub w prawo';

  @override
  String get insSnap => 'Ruch skokowy';

  @override
  String get insSnapDesc =>
      'Poruszaj się pole po polu jak w oryginale, by skręty następowały natychmiast';

  @override
  String get settingsOnScreenControls => 'Sterowanie na ekranie';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, przyciski skrętu lub joystick — wybierz w Układzie przycisków';

  @override
  String get settingsDPadPosition => 'Pozycja D-Pada';

  @override
  String get settingsDesktopControls => 'Sterowanie na komputerze';

  @override
  String get settingsArrowKeys => 'Strzałki';

  @override
  String get settingsWasdKeys => 'Klawisze WASD';

  @override
  String get settingsSpacebar => 'Spacja';

  @override
  String get settingsMouseClick => 'Kliknięcie myszą';

  @override
  String get settingsChangeDirection => 'Zmiana kierunku';

  @override
  String get settingsPauseResume => 'Pauza/wznowienie gry';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Sterowanie dotykowe (jeśli dostępne)';

  @override
  String get settingsTouchControls => 'Sterowanie dotykowe';

  @override
  String get settingsSwipeGestures => 'Gesty przesunięcia';

  @override
  String get settingsTapScreen => 'Dotknięcie ekranu';

  @override
  String get settingsSwipeUp => 'Przesuń w górę ↑';

  @override
  String get settingsSwipeDown => 'Przesuń w dół ↓';

  @override
  String get settingsSwipeLeft => 'Przesuń w lewo ←';

  @override
  String get settingsSwipeRight => 'Przesuń w prawo →';

  @override
  String get settingsMoveSnakeUp => 'Wąż w górę';

  @override
  String get settingsMoveSnakeDown => 'Wąż w dół';

  @override
  String get settingsMoveSnakeLeft => 'Wąż w lewo';

  @override
  String get settingsMoveSnakeRight => 'Wąż w prawo';

  @override
  String get settingsGameModeLocked => 'Ukończ bieżącą grę, aby zmienić tryb';

  @override
  String get settingsEasyNote =>
      'Monety, PD i osiągnięcia liczą się także na łatwym — wstrzymane są tylko rekordy i rankingi.';

  @override
  String get settingsDifficultyLocked =>
      'Ukończ bieżącą grę, aby zmienić poziom trudności.';

  @override
  String get settingsBoardSizeLocked =>
      'Ukończ bieżącą grę, aby zmienić rozmiar planszy';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Jak długo pokazywać wyjaśnienie kolizji';

  @override
  String get settingsScreenShake => 'Wstrząsy ekranu';

  @override
  String get settingsScreenShakeSubtitle =>
      'Wstrząsaj ekranem przy kolizjach i wydarzeniach';

  @override
  String get settingsBrowseThemes => 'PRZEGLĄDAJ MOTYWY';

  @override
  String get settingsSnakeTrail => 'Efekty śladu węża';

  @override
  String get settingsSnakeTrailSubtitle => 'Włącz ślad cząsteczek za wężem';

  @override
  String get settingsSectionDisplay => 'EKRAN';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'do $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Odczytywanie ekranu…';

  @override
  String get settingsDisplayCurrentCaption =>
      'Częstotliwość, z jaką odświeża się teraz Twój ekran.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Telefon utrzymuje Snake Classic na $rate Hz. Aby pozwolić na więcej, ustaw częstotliwość odświeżania ekranu na Wysoką w ustawieniach wyświetlacza telefonu.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Oszczędzanie baterii jest włączone, więc ekran może pozostać przy standardowej częstotliwości, dopóki go nie wyłączysz.';

  @override
  String get settingsDisplayThermalNote =>
      'Urządzenie jest ciepłe. Przez chwilę może utrzymywać niższą częstotliwość, żeby ostygnąć — to normalne.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Ten ekran działa z jedną częstotliwością odświeżania, więc nie ma tu czego odblokowywać. Gra jest już tak płynna, jak to możliwe na tym urządzeniu.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic działa z częstotliwością 60 Hz, chyba że włączysz wyższą w sekcji Dźwięk i dotyk. Wyższa częstotliwość wygląda płynniej i zużywa więcej baterii, a oszczędzanie energii w Twoim urządzeniu zawsze ma pierwszeństwo.';

  @override
  String get settingsDisplaySupportedTitle => 'TEN EKRAN';

  @override
  String get settingsNotifDailyReminder => 'Codzienne przypomnienie';

  @override
  String get settingsNotifTournament => 'Alerty turniejowe';

  @override
  String get settingsNotifAchievement => 'Odblokowane osiągnięcia';

  @override
  String get settingsNotifSocial => 'Aktualności społecznościowe';

  @override
  String get settingsNotifSpecialEvents => 'Wydarzenia specjalne';

  @override
  String get settingsNotSet => 'Nie ustawiono';

  @override
  String get settingsUsername => 'Nazwa użytkownika';

  @override
  String get settingsGuestAccount => 'Konto gościa';

  @override
  String get accountSwitchTitle => 'Zalogować się na istniejące konto?';

  @override
  String get accountSwitchBody =>
      'Jeśli z tego konta grano już w Snake Classic, zostanie przywrócony jego postęp i to on pozostanie Twój. Monety, wyniki i statystyki z tego urządzenia nie zostaną przeniesione.\n\nAby zachować postęp z tego urządzenia, użyj konta, na którym jeszcze nie grano.';

  @override
  String get accountSwitchConfirm => 'Zaloguj mimo to';

  @override
  String get settingsAuthenticatedAccount => 'Konto uwierzytelnione';

  @override
  String get accountNotBackedUpTitle => 'Brak kopii zapasowej';

  @override
  String get accountNotBackedUpBody =>
      'Te postępy są powiązane z tą instalacją. Zaloguj się, aby odzyskać je po ponownej instalacji lub na nowym telefonie.';

  @override
  String get settingsChangeUsername => 'ZMIEŃ NAZWĘ';

  @override
  String get settingsGuestSignInHint =>
      'Zaloguj się, aby zachować postępy i grać ze znajomymi';

  @override
  String get settingsUsernameVisibleHint =>
      'Twoja nazwa jest widoczna dla znajomych i w rankingach';

  @override
  String get settingsReplayTutorial => 'POWTÓRZ SAMOUCZEK';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Obejrzyj ponownie przewodnik lub samouczek gry';

  @override
  String get settingsAboutCredits => 'O APLIKACJI';

  @override
  String get settingsAboutCreditsSubtitle => 'Wersja aplikacji, twórcy i linki';

  @override
  String get settingsRateApp => 'OCEŃ SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Podoba ci się gra? Zostaw recenzję w App Store';

  @override
  String get settingsRateAppSubtitle => 'Podoba ci się gra? Zostaw recenzję!';

  @override
  String get settingsAdPrivacy => 'PRYWATNOŚĆ I REKLAMY';

  @override
  String get settingsAdPrivacySubtitle =>
      'Zarządzaj zgodą na spersonalizowane reklamy';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Opcje prywatności reklam są teraz niedostępne.';

  @override
  String get settingsReplayDialogTitle => 'Powtórz samouczek';

  @override
  String get settingsReplayDialogBody => 'Który samouczek chcesz powtórzyć?';

  @override
  String get settingsHomeTour => 'Przewodnik po menu';

  @override
  String get settingsGameTutorial => 'Samouczek gry';

  @override
  String get settingsPrivacyPolicyTitle => 'Polityka prywatności';

  @override
  String get settingsPrivacyPolicyButton => 'POLITYKA PRYWATNOŚCI';

  @override
  String get settingsTermsTitle => 'Warunki użytkowania';

  @override
  String get settingsTermsButton => 'WARUNKI UŻYTKOWANIA';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Płatność zostanie pobrana z Twojego konta App Store w chwili potwierdzenia zakupu. Subskrypcja odnawia się automatycznie w tej samej cenie i na ten sam okres, o ile nie zostanie anulowana co najmniej 24 godziny przed końcem bieżącego okresu. Po zakupie możesz nią zarządzać lub anulować ją w dowolnym momencie w ustawieniach konta.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Płatność zostanie pobrana z Twojego konta Google Play w chwili potwierdzenia zakupu. Subskrypcja odnawia się automatycznie w tej samej cenie i na ten sam okres, o ile nie zostanie anulowana co najmniej 24 godziny przed końcem bieżącego okresu. Po zakupie możesz nią zarządzać lub anulować ją w dowolnym momencie w ustawieniach subskrypcji Google Play.';

  @override
  String get legalTermsEulaLink => 'Warunki użytkowania (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Zmień nazwę użytkownika';

  @override
  String get settingsCurrentLabel => 'Obecna:';

  @override
  String get settingsUsernameDialogBody =>
      'Wybierz unikalną nazwę, która będzie cię reprezentować w grze.';

  @override
  String get settingsEnterNewUsername => 'Wpisz nową nazwę użytkownika';

  @override
  String get settingsUsernameRules =>
      '• 3-20 znaków\n• Musi zaczynać się od litery\n• Tylko litery, cyfry i podkreślenia';

  @override
  String get settingsUsernameUpdateFailed => 'Nie udało się zmienić nazwy';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nazwa zmieniona na „$name”';
  }

  @override
  String get settingsUpdate => 'Zaktualizuj';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Status premium';

  @override
  String get settingsActiveSubscription => 'Aktywna subskrypcja';

  @override
  String get settingsUnlockPremium => 'Odblokuj funkcje premium';

  @override
  String settingsRenews(String date) {
    return 'Odnawia się $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Przejdź na Pro';

  @override
  String get settingsRestorePurchases => 'Przywróć zakupy';

  @override
  String get settingsPurchaseHistory => 'Historia zakupów';

  @override
  String get settingsSnakeCosmetics => 'Style węża';

  @override
  String get settingsBattlePass => 'Przepustka bojowa';

  @override
  String settingsTier(int tier) {
    return 'Poziom $tier';
  }

  @override
  String get settingsRestoring => 'Przywracanie zakupów...';

  @override
  String get settingsRestored => 'Zakupy przywrócone pomyślnie!';

  @override
  String get settingsRestoreFailed =>
      'Nie udało się przywrócić zakupów. Spróbuj ponownie.';

  @override
  String get settingsNoPurchases => 'Nie znaleziono zakupów';

  @override
  String get settingsUnknown => 'Nieznane';

  @override
  String settingsStatusLine(String status) {
    return 'Status: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Data: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Zakup nr $number';
  }

  @override
  String get settingsDataParseError => 'Błąd odczytu danych';

  @override
  String get settingsClose => 'Zamknij';

  @override
  String get settingsHistoryLoadFailed =>
      'Nie udało się wczytać historii zakupów';

  @override
  String get settingsUnknownDate => 'Nieznana data';

  @override
  String get mpLobbyNoFriends =>
      'Nie masz jeszcze znajomych — dodaj ich na ekranie Znajomi!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Zaproś znajomego do pokoju $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Zaproszenie wysłane do $name!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Nie udało się wysłać zaproszenia — spróbuj ponownie';

  @override
  String get mpLobbyOffline =>
      'Jesteś offline. Tryb wieloosobowy wymaga internetu.';

  @override
  String get mpLobbyGo => 'START!';

  @override
  String get mpLobbyGetReady => 'Przygotuj się!';

  @override
  String get mpLobbyRoomCodeCopied => 'Kod pokoju skopiowany!';

  @override
  String get mpLobbyFinding => 'SZUKANIE...';

  @override
  String get mpLobbySearching => 'SZUKANIE GRACZY...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gracza',
      many: '$count graczy',
      few: '$count graczy',
      one: '$count gracz',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Miejsce w kolejce: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'UTRACONO POŁĄCZENIE';

  @override
  String get mpLobbyConnectionLostBody =>
      'Połączenie zerwało się podczas wyszukiwania.\nSprawdź Wi-Fi lub dane mobilne i spróbuj ponownie.';

  @override
  String get mpLobbyTimedOutTitle => 'WCIĄŻ BRAK MECZU';

  @override
  String get mpLobbyTimedOutBody =>
      'To wyszukiwanie trwało dłużej, niż powinno.\nSpróbuj ponownie — mecz zwykle znajduje się w mniej niż minutę.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Utracono połączenie — oczekiwanie na ponowne połączenie…';

  @override
  String get mpLobbyUnreachableTitle => 'BRAK POŁĄCZENIA Z MATCHMAKINGIEM';

  @override
  String get mpLobbyUnreachableBody =>
      'Nie udało się połączyć z serwerem.\nSprawdź połączenie i spróbuj ponownie.';

  @override
  String get mpLobbyGoBack => 'WRÓĆ';

  @override
  String get mpLobbyTryAgain => 'SPRÓBUJ PONOWNIE';

  @override
  String get mpLobbyJoinRoom => 'DOŁĄCZ DO POKOJU';

  @override
  String get mpLobbyEnterRoomCode => 'Wpisz kod pokoju';

  @override
  String get mpLobbyWaitingForPlayer => 'Oczekiwanie na gracza...';

  @override
  String get mpLobbyStartGame => 'ROZPOCZNIJ GRĘ';

  @override
  String get mpLobbyWaitingForHost => 'Oczekiwanie na start hosta...';

  @override
  String get mpLobbyReadyDone => 'GOTOWY!';

  @override
  String get mpModeClassicDesc => 'Tradycyjna bitwa węży';

  @override
  String get mpModeSpeedDesc => 'Prędkość rośnie z czasem';

  @override
  String get mpModeSurvivalDesc => 'Wygrywa ostatni wąż na planszy';

  @override
  String get mpModePowerUpDesc => 'Wzmocnienia wszędzie!';

  @override
  String get mpStatusWaiting => 'Oczekuje';

  @override
  String get mpStatusReady => 'Gotowy';

  @override
  String get mpStatusPlaying => 'Gra';

  @override
  String get mpStatusCrashed => 'Rozbity';

  @override
  String get mpStatusDisconnected => 'Rozłączony';

  @override
  String get goNoAdAvailable => 'Brak dostępnych reklam, spróbuj za chwilę';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Monety podwojone — +$count monet bonusowych!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count monet bonusowych za obejrzenie!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Odebrano $count monet z dziennych wyzwań!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'WYNIK TURNIEJU WYSŁANY!';

  @override
  String get goRibbonTournamentFailed =>
      'WYNIK NIE WYSŁANY — SPRAWDŹ POŁĄCZENIE';

  @override
  String get goRibbonTournamentSubmitting => 'WYSYŁANIE WYNIKU TURNIEJU…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Krótka reklama przed następną grą · +$count monet';
  }

  @override
  String get goAdNoticeInterstitial => 'Krótka reklama przed następną grą';

  @override
  String get adBreakStarting => 'Reklama zaraz się zacznie…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Monety';

  @override
  String get storeTabThemes => 'Motywy';

  @override
  String get storeTabSkins => 'Skórki';

  @override
  String get storeTabTrails => 'Ślady';

  @override
  String get storeTabPowerUps => 'Wzmocnienia';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'BONUS ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Wykup subskrypcję, zanim skończy się darmowe Pro';

  @override
  String get storeMonthly => 'Miesięczny';

  @override
  String get storeYearly => 'Roczny';

  @override
  String get storePerMonth => '/mies.';

  @override
  String get storePerYear => '/rok';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days dni bezpłatnego okresu próbnego';
  }

  @override
  String get storeStartFreeTrial => 'Rozpocznij bezpłatny okres próbny';

  @override
  String storePlanDisplayName(Object title) {
    return 'plan $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Weryfikacja…';

  @override
  String get storeYoureOnFreePro => 'Masz darmowe Pro!';

  @override
  String get storeFreePro => 'Darmowe Pro';

  @override
  String get storeProMonthly => 'Pro Miesięczny';

  @override
  String get storeKeepPro => 'Zachowaj Pro — Subskrybuj';

  @override
  String get storePromoBadge => 'PROMOCJA';

  @override
  String get storeEndingSoon => 'Wkrótce się kończy';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Kończy się za ${days}d ${hours}g';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Kończy się za ${hours}g ${minutes}min';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Kończy się za ${minutes}min';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Rozpoczynanie zakupu $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Subskrypcja niedostępna. Spróbuj później.';

  @override
  String get storePurchaseFailed => 'Zakup nie powiódł się. Spróbuj ponownie.';

  @override
  String get storePurchasePending =>
      'Płatność oczekuje. Zakup zostanie odblokowany, gdy sklep go potwierdzi.';

  @override
  String get storeBuyCoins => 'Kup monety Snake';

  @override
  String get storeEarnFreeCoins => 'Zdobywaj darmowe monety';

  @override
  String get storeEarnPlay => 'Zagraj grę';

  @override
  String get storeEarnPlayReward => '5 monet za grę';

  @override
  String get storeEarnDaily => 'Codzienne logowanie';

  @override
  String get storeEarnDailyReward => '10-50 monet dziennie';

  @override
  String get storeEarnAchievements => 'Osiągnięcia';

  @override
  String get storeEarnAchievementsReward => '25-100 monet';

  @override
  String get storeEarnTournaments => 'Turnieje';

  @override
  String get storeEarnTournamentsReward => 'Ponad 100 monet';

  @override
  String get storePopularBadge => 'POPULARNE';

  @override
  String storeBuyItem(Object name) {
    return 'Kup $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Kupić $coins za $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Kup - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Rozpoczynanie zakupu $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Produkt niedostępny. Spróbuj później.';

  @override
  String get storeUnlockedWithPro => 'Odblokowane z Pro';

  @override
  String get storeIncludedWithPro => 'W zestawie ze Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Każdy motyw tutaj jest twój dzięki subskrypcji.';

  @override
  String get storeProBannerThemesUpsell =>
      'Wykup Pro, aby odblokować wszystkie motywy — bez osobnych zakupów.';

  @override
  String get storeProBannerSkinsOwned =>
      'Każda skórka tutaj jest twoja dzięki subskrypcji.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Wykup Pro, aby odblokować wszystkie skórki — bez osobnych zakupów.';

  @override
  String get storeProBannerTrailsOwned =>
      'Każdy ślad tutaj jest twój dzięki subskrypcji.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Wykup Pro, aby odblokować wszystkie ślady — bez osobnych zakupów.';

  @override
  String get storePremiumThemes => 'Motywy premium';

  @override
  String get storeFreeThemes => 'Darmowe motywy';

  @override
  String get storeFreeThemesSubtitle => 'Zawsze dostępne — wróć, kiedy chcesz.';

  @override
  String get storeAllThemesBundle => 'Pakiet wszystkich motywów';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Wszystkie 6 motywów premium · oszczędź 33%';

  @override
  String get storeRemoveAdsTitle => 'Usuń reklamy';

  @override
  String get storeRemoveAdsSubtitle =>
      'Jednorazowo · bez banerów i reklam pełnoekranowych. Reklamy z nagrodą pozostają opcjonalne.';

  @override
  String get storeRemoveAdsOwned => 'REKLAMY USUNIĘTE';

  @override
  String get storePillVerifying => 'WERYFIKACJA';

  @override
  String get storePillOwned => 'POSIADANE';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'DARMOWE';

  @override
  String get storePillActive => 'AKTYWNY';

  @override
  String get storePillApply => 'ZASTOSUJ';

  @override
  String get storeThemeDescClassic => 'Oryginalny wygląd';

  @override
  String get storeThemeDescModern => 'Czysty i minimalistyczny';

  @override
  String get storeThemeDescNeon => 'Świecące neonowe noce';

  @override
  String get storeThemeDescRetro => 'Neonowe arcade lat 80.';

  @override
  String get storeThemeDescSpace => 'Kosmiczne pole gwiazd';

  @override
  String get storeThemeDescOcean => 'Głębinowe błękity';

  @override
  String get storeThemeDescCyberpunk => 'Elektryczny cyjan i róż';

  @override
  String get storeThemeDescForest => 'Żywa szmaragdowa dżungla';

  @override
  String get storeThemeDescDesert => 'Kanion i kaktusowy turkus';

  @override
  String get storeThemeDescCrystal => 'Lodowy krystaliczny błękit';

  @override
  String get storeThemeDescMiamiNights =>
      'Neon zachodu słońca i noce pod palmami';

  @override
  String get promoMiamiTitle => 'NOWY MOTYW';

  @override
  String promoMiamiBody(String date) {
    return 'Największa premiera gier tego roku zasługuje na zachód słońca. Nadchodzą Noce Miami: neon, palmy i różowy wąż. Za darmo dla wszystkich do $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Na pewno? Teraz nic nie kosztuje i jest Twój do $date. Potem będzie płatny.';
  }

  @override
  String get promoMiamiSureYes => 'Dobra, wypróbuję';

  @override
  String get promoMiamiSureNo => 'Nie, dzięki';

  @override
  String get promoMiamiTry => 'Wypróbuj za darmo';

  @override
  String promoSleightherBody(String date) {
    return 'Śnieg, choinki i lampki na planszy. Sleighther jest darmowy dla wszystkich do $date, potem zniknie.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Za darmo dla wszystkich do $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Odblokować $name za $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Weryfikacja zakupu $name…';
  }

  @override
  String get storeThemeNotAvailable => 'Motyw niedostępny. Spróbuj później.';

  @override
  String get storeItemNotAvailable => 'Przedmiot niedostępny. Spróbuj później.';

  @override
  String storeEquippedToast(Object name) {
    return '$name założone';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Odblokować $name na zawsze za $coins monet?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name jest Twój! Założony.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Brakuje Ci monet: $coins.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Twoje najnowsze monety wciąż się synchronizują. Spróbuj za chwilę.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Ta cena właśnie się zmieniła. Sprawdź nową cenę i spróbuj ponownie.';

  @override
  String get storeWeeklyPicks => 'Wybór tygodnia';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Ten sam wybór i te same ceny dla wszystkich. Nowy wybór $date.';
  }

  @override
  String get storeWeeklySale => 'PROMOCJA';

  @override
  String get storeCoinLadder => 'Więcej za monety';

  @override
  String coinGoalAffordable(String item) {
    return 'Stać cię już na: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ do: $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Zakup za monety wymaga połączenia z internetem.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Jesteś offline. Zakupy wymagają połączenia z internetem.';

  @override
  String get storeOfflineUsdNotice =>
      'Jesteś offline, więc ceny są podane w dolarach amerykańskich i mogą różnić się od ceny lokalnej. Zakupy wymagają połączenia z internetem.';

  @override
  String get storeUsdPricesNotice =>
      'Nie udało się wczytać cen ze sklepu, więc są podane w dolarach amerykańskich i mogą różnić się od ceny lokalnej.';

  @override
  String get storePurchaseNeedsConnection =>
      'Nie można teraz połączyć się ze sklepem. Sprawdź połączenie z internetem i spróbuj ponownie.';

  @override
  String get storeCoinCosmeticBusy =>
      'Sklep jest zajęty. Nic nie pobrano, spróbuj ponownie.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Tego przedmiotu nie można teraz kupić za monety.';

  @override
  String get dbItemSpeedBoost => 'Przyspieszenie';

  @override
  String get dbItemXpBoost => '2× XP sezonu · 24 godz.';

  @override
  String get dbItemThemeDay => 'Motyw premium · 1 dzień';

  @override
  String get storeTrialStart => 'Wypróbuj 1 dzień · 2 reklamy';

  @override
  String get storeTrialOneLeft => 'Wypróbuj 1 dzień · jeszcze 1 reklama';

  @override
  String get storeTrialHalfToast =>
      'Jeszcze jedna reklama i masz to na cały dzień.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name jest Twój na 24 godziny!';
  }

  @override
  String get storePreview => 'Podgląd';

  @override
  String get storePreviewTitle => 'Podgląd';

  @override
  String get storePreviewInGame => 'W grze';

  @override
  String get storePreviewHome => 'Start';

  @override
  String get storePreviewNote =>
      'Tylko podgląd. Nic się nie zmieni, dopóki go nie kupisz lub nie zastosujesz.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Spróbuj ponownie za $days dn.';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Twoje jeszcze przez $hours godz. · kup, aby zatrzymać';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · pozostało $hours godz.';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Darmowe przyspieszenie dodane do ekwipunku!';

  @override
  String get storeWatchAdTitle => 'Obejrzyj reklamę — darmowe przyspieszenie';

  @override
  String get storeWatchAdReady => 'Dodaje 1 przyspieszenie do ekwipunku';

  @override
  String get storeWatchAdNotReady => 'Brak dostępnych reklam';

  @override
  String get puSpeedBoostDesc =>
      'Szybszy wąż i podwójne punkty przez 9 sekund (bez premii w turniejach).';

  @override
  String get puInvincibilityDesc =>
      'Przenikaj przez ściany i samego siebie przez 8 sekund.';

  @override
  String get puScoreMultiplierDesc => 'Podwójne punkty przez 13 sekund.';

  @override
  String get puSlowMotionDesc =>
      'Spowalnia grę dla większej precyzji (10 sekund).';

  @override
  String get puMagnet => 'Magnes';

  @override
  String get puMagnetDesc =>
      'Przyciąga pobliskie jedzenie prosto do pyska (10 sekund).';

  @override
  String get puRewind => 'Cofnięcie';

  @override
  String get puRewindDesc =>
      'Czeka do zderzenia, a potem cofa cię o 2 sekundy. Raz na grę.';

  @override
  String get storePowerUpsInfo =>
      'Kup za monety, potem uzbrój jedno w EKWIPUNKU na ekranie Przed grą — aktywuje się 5 s po starcie gry.';

  @override
  String get storePowerUps => 'Wzmocnienia';

  @override
  String get storePowerUpBundles => 'Pakiety wzmocnień';

  @override
  String get storeBundlesSubtitle =>
      'Odblokuj kilka rodzajów wzmocnień taniej.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Za mało monet!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Kupić 1 $name za $cost monet?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Kup - $cost monet';
  }

  @override
  String get storePurchaseFailedRetry =>
      'Zakup nie powiódł się. Spróbuj ponownie.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name dodane do ekwipunku!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count monet';
  }

  @override
  String get storeBuyUpper => 'KUP';

  @override
  String get storeNeedCoins => 'BRAK MONET';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name odblokowany!';
  }

  @override
  String get modeClassic => 'Klasyczny';

  @override
  String get modeZen => 'Tryb Zen';

  @override
  String get modeSpeedChallenge => 'Wyzwanie prędkości';

  @override
  String get modeMultiFood => 'Multi-jedzenie';

  @override
  String get modeSurvival => 'Przetrwanie';

  @override
  String get modeTimeAttack => 'Na czas';

  @override
  String get modePowerUpMadness => 'Szaleństwo wzmocnień';

  @override
  String get modePerfectGame => 'Perfekcyjna gra';

  @override
  String get modeClassicDesc => 'Klasyczny wąż ze ścianami';

  @override
  String get modeZenDesc => 'Bez ścian - wąż przechodzi przez krawędzie ekranu';

  @override
  String get modeSpeedChallengeDesc =>
      'Prędkość rośnie błyskawicznie — maksymalne wyzwanie';

  @override
  String get modeMultiFoodDesc => 'Kilka porcji jedzenia pojawia się naraz';

  @override
  String get modeSurvivalDesc =>
      'Przetrwaj jak najdłużej z ograniczonymi życiami';

  @override
  String get modeTimeAttackDesc =>
      'Zdobądź jak najwięcej punktów w ograniczonym czasie';

  @override
  String get modePowerUpMadnessDesc =>
      'Wzmocnienia pojawiają się znacznie częściej — zanurz się w chaosie';

  @override
  String get modePerfectGameDesc =>
      'Nigdy nie przecinaj własnego śladu. Jeden krok na odwiedzone pole kończy grę.';

  @override
  String get diffEasy => 'Łatwy';

  @override
  String get diffNormal => 'Normalny';

  @override
  String get diffHard => 'Trudny';

  @override
  String get diffEasyDesc =>
      'Wolniejszy wąż na start. Wyniki nie trafiają do rankingów.';

  @override
  String get diffNormalDesc => 'Oryginalne tempo Snake Classic.';

  @override
  String get diffHardDesc => 'Zaczyna szybko i tylko przyspiesza.';

  @override
  String get themeClassic => 'Klasyczny';

  @override
  String get themeModern => 'Nowoczesny';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Kosmos';

  @override
  String get themeOcean => 'Ocean';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Las';

  @override
  String get themeDesert => 'Pustynia';

  @override
  String get themeCrystal => 'Kryształ';

  @override
  String get themeMiamiNights => 'Noce Miami';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Limitowany motyw zimowy: śnieg i kolorowe lampki';

  @override
  String get sleightherNotifTitle => 'Sleighther już jest ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Darmowy motyw zimowy, tylko do $date. Stuknij, aby wypróbować.';
  }

  @override
  String get dpadLeft => 'Po lewej';

  @override
  String get dpadCenter => 'Na środku';

  @override
  String get dpadRight => 'Po prawej';

  @override
  String get mpModeClassicBattle => 'Klasyczna bitwa';

  @override
  String get mpModeSpeedRun => 'Szybki wyścig';

  @override
  String get mpModeSurvivalMode => 'Tryb przetrwania';

  @override
  String get mpModePowerUpMadnessName => 'Szaleństwo wzmocnień';

  @override
  String get commonClose => 'Zamknij';

  @override
  String get commonRetry => 'Ponów';

  @override
  String get pfSigningOut => 'Wylogowywanie...';

  @override
  String get pfStatistics => 'Statystyki';

  @override
  String get pfReplays => 'Powtórki';

  @override
  String get pfLoadingStats => 'Wczytywanie statystyk...';

  @override
  String get pfPowerUps => 'Wzmocnienia';

  @override
  String get pfUpgradeTitle => 'Przejdź na konto Google';

  @override
  String get pfUpgradeSubtitle =>
      'Zapisz postępy i synchronizuj między urządzeniami';

  @override
  String get pfBenefitSync => 'Synchronizacja postępów';

  @override
  String get pfBenefitSyncSub => 'między urządzeniami';

  @override
  String get pfBenefitLeaderboards => 'Globalne rankingi';

  @override
  String get pfBenefitLeaderboardsSub => 'rywalizuj z całym światem';

  @override
  String get pfBenefitSocial => 'Znajomi i społeczność';

  @override
  String get pfBenefitSocialSub => 'łącz się z innymi';

  @override
  String get pfSignInGoogle => 'Zaloguj się przez Google';

  @override
  String get pfSignInApple => 'Zaloguj się przez Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zapisanej powtórki',
      many: '$count zapisanych powtórek',
      few: '$count zapisane powtórki',
      one: '$count zapisana powtórka',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Zarządzanie kontem';

  @override
  String get pfSignOut => 'Wyloguj się';

  @override
  String get pfDeleteAccount => 'Usuń konto';

  @override
  String get pfDangerZone => 'STREFA ZAGROŻENIA';

  @override
  String get pfDangerZoneNote =>
      'Trwale usuwa Twoje konto i postępy. Tego nie da się cofnąć.';

  @override
  String get pfAppleUpgradeSuccess => 'Konto pomyślnie połączone z Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'To Apple ID ma już konto. Wyloguj się i zaloguj przez Apple.';

  @override
  String get pfUpgradeFailed =>
      'Nie udało się zaktualizować konta. Spróbuj ponownie.';

  @override
  String get pfUpgradeError => 'Wystąpił błąd podczas aktualizacji konta.';

  @override
  String get pfGoogleUpgradeSuccess => 'Konto pomyślnie połączone z Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Usunąć konto?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'To trwale usunie twoje konto i wszystko z nim związane:\n\n• Rekordy i statystyki\n• Monety i zakupione przedmioty\n• Motywy, skórki, ślady i wzmocnienia\n• Postępy przepustki bojowej i wyzwań\n• Wpisy w rankingach i znajomych\n\nTego nie można cofnąć. Aktywne subskrypcje trzeba anulować osobno w ustawieniach $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'sklepu z aplikacjami urządzenia';

  @override
  String get pfAccountDeleted => 'Twoje konto zostało trwale usunięte.';

  @override
  String get pfDeleteFailed =>
      'Nie udało się usunąć konta. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get pfDeleteForever => 'Usuń na zawsze';

  @override
  String get pfSignOutBody =>
      'Na pewno chcesz się wylogować?\n\nTwoje postępy zostaną zachowane, jeśli logujesz się przez Google.';

  @override
  String get pfSignedOut => 'Wylogowano pomyślnie 👋';

  @override
  String get stLoading => 'Wczytywanie statystyk...';

  @override
  String get stPerformanceOverview => 'Przegląd wyników';

  @override
  String get stTotalGames => 'Łącznie gier';

  @override
  String get stWinStreak => 'Seria zwycięstw';

  @override
  String get stGameActivity => 'Aktywność w grze';

  @override
  String get stLongestGame => 'Najdłuższa gra';

  @override
  String get stHighestLevel => 'Najwyższy poziom';

  @override
  String get stPerfectGames => 'Perfekcyjne gry';

  @override
  String get stFoodPowerUps => 'Jedzenie i wzmocnienia';

  @override
  String get stPowerUpsUsed => 'Użyte wzmocnienia';

  @override
  String get stFavoriteFood => 'Ulubione jedzenie';

  @override
  String get stFavoritePowerUp => 'Ulubione wzmocnienie';

  @override
  String get stPerformanceTrends => 'Trendy wyników';

  @override
  String get stOverallTrend => 'Ogólny trend';

  @override
  String get stRecentAverage => 'Ostatnia średnia';

  @override
  String get stBestRecent => 'Najlepszy ostatnio';

  @override
  String get stConsistency => 'Regularność';

  @override
  String get stPlayPatterns => 'Wzorce gry (ostatnie 7 dni)';

  @override
  String get stWeeklyTime => 'Czas w tygodniu';

  @override
  String get stMostActiveDay => 'Najaktywniejszy dzień';

  @override
  String get stDailyActivity => 'Aktywność dzienna';

  @override
  String get stAchievementProgress => 'Postęp osiągnięć';

  @override
  String get stResetStatistics => 'RESETUJ STATYSTYKI';

  @override
  String get stResetTitle => 'Zresetować statystyki?';

  @override
  String get stResetBody =>
      'To trwale usunie wszystkie twoje statystyki gry. Tej akcji nie można cofnąć.';

  @override
  String get stReset => 'Resetuj';

  @override
  String get stNA => 'B/D';

  @override
  String get stExcellent => 'Świetnie';

  @override
  String get stGood => 'Dobrze';

  @override
  String get stFair => 'Przeciętnie';

  @override
  String get stPoor => 'Słabo';

  @override
  String get stNone => 'Brak';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gry',
      many: '$count gier',
      few: '$count gry',
      one: '$count gra',
    );
    return 'Postęp (ostatnie $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent ukończono';
  }

  @override
  String get stInsights => 'Analiza wyników';

  @override
  String get stInsightPlayMore =>
      'Zagraj więcej gier, aby otrzymać analizę wyników!';

  @override
  String get stInsightImproving => 'Świetna robota! Twoje wyniki idą w górę.';

  @override
  String get stInsightAboveAverage =>
      'Twoje ostatnie gry są wyraźnie powyżej średniej.';

  @override
  String get stInsightDeclined =>
      'Twoje wyniki ostatnio spadły. Rozważ więcej treningu.';

  @override
  String get stInsightPractice =>
      'Skup się na unikaniu kolizji i planowaniu ruchów.';

  @override
  String get stInsightStable =>
      'Twoje wyniki są stabilne. Rzuć sobie wyzwanie!';

  @override
  String get stInsightPotential =>
      'Masz potencjał na rekordy - popracuj nad regularnością.';

  @override
  String get stInsightSolid => 'Utrzymujesz solidne wyniki w ostatnich grach.';

  @override
  String get frTitle => 'Znajomi';

  @override
  String get frBlockedUsers => 'Zablokowani użytkownicy';

  @override
  String get frSearchHint => 'Szukaj po nazwie lub e-mailu...';

  @override
  String get frSearching => 'Szukanie...';

  @override
  String get frSearchTitle => 'Szukaj znajomych';

  @override
  String get frSearchSubtitle =>
      'Wpisz nazwę lub e-mail, aby znaleźć znajomych';

  @override
  String get frNoUsersFound => 'Nie znaleziono użytkowników';

  @override
  String get frNoUsersFoundSub => 'Spróbuj innej nazwy lub e-maila';

  @override
  String get frRequests => 'Zaproszenia';

  @override
  String get frSearch => 'Szukaj';

  @override
  String get frNoCacheYet => 'Brak pamięci podręcznej';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Zaktualizowano $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · odświeżenie nieudane, dotknij, aby ponowić';
  }

  @override
  String get frJustNow => 'przed chwilą';

  @override
  String frSecondsAgo(Object count) {
    return '$count s temu';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count min temu';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count godz. temu';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count dni temu';
  }

  @override
  String get frLoadingFriends => 'Wczytywanie znajomych...';

  @override
  String get frNoFriendsYet => 'Brak znajomych';

  @override
  String get frNoFriendsSub => 'Wyszukaj graczy i dodaj ich do znajomych!';

  @override
  String get frNoRequests => 'Brak zaproszeń';

  @override
  String get frNoRequestsSub => 'Zaproszenia do znajomych pojawią się tutaj';

  @override
  String get frChallengeMenu => 'Wyzwij na mecz';

  @override
  String get frViewProfile => 'Zobacz profil';

  @override
  String get frRemoveFriend => 'Usuń znajomego';

  @override
  String get frBlockUser => 'Zablokuj użytkownika';

  @override
  String frReceivedHeader(Object count) {
    return 'Otrzymane ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Wysłane ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gry',
      many: '$count gier',
      few: '$count gry',
      one: '$count gra',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Wysłano $date';
  }

  @override
  String get frPending => 'Oczekuje';

  @override
  String get frCancelRequest => 'Anuluj zaproszenie';

  @override
  String get frReject => 'Odrzuć';

  @override
  String get frAccept => 'Przyjmij';

  @override
  String get frAlreadyFriends => '✓ Znajomi';

  @override
  String get frAddFriend => 'Dodaj';

  @override
  String get frSendRequestFailed =>
      'Nie udało się wysłać zaproszenia — sprawdź połączenie i spróbuj ponownie';

  @override
  String get frAcceptFailed =>
      'Nie udało się przyjąć zaproszenia — sprawdź połączenie i spróbuj ponownie';

  @override
  String get frRejectFailed =>
      'Nie udało się odrzucić zaproszenia — sprawdź połączenie i spróbuj ponownie';

  @override
  String get frCancelFailed =>
      'Nie udało się anulować zaproszenia — sprawdź połączenie i spróbuj ponownie';

  @override
  String get frBlockFailed =>
      'Nie udało się zablokować użytkownika — sprawdź połączenie i spróbuj ponownie';

  @override
  String get frSignInSocial =>
      'Zaloguj się, aby dodawać znajomych i korzystać z funkcji społecznościowych';

  @override
  String get frRequestSent => 'Zaproszenie wysłane!';

  @override
  String get frRequestAccepted => 'Zaproszenie przyjęte!';

  @override
  String get frRequestRejected => 'Zaproszenie odrzucone';

  @override
  String get frRequestCancelled => 'Zaproszenie anulowane';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Wyzwanie wysłane do $name!';
  }

  @override
  String get frChallengeFailed =>
      'Nie udało się wysłać wyzwania — spróbuj ponownie';

  @override
  String frBlocked(Object name) {
    return '$name zablokowany';
  }

  @override
  String frUnblocked(Object name) {
    return '$name odblokowany';
  }

  @override
  String get frUnblockFailed => 'Nie udało się odblokować — spróbuj ponownie';

  @override
  String frRemoved(Object name) {
    return '$name usunięty ze znajomych';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Zablokować $name?';
  }

  @override
  String get frBlockBody =>
      'Ta osoba zostanie usunięta ze znajomych i nie będzie mogła wysyłać ci zaproszeń ani wyzwań. Nie zostanie o tym powiadomiona.';

  @override
  String get frBlock => 'Zablokuj';

  @override
  String get frNoBlocked => 'Nikogo nie zablokowano.';

  @override
  String get frUnblock => 'Odblokuj';

  @override
  String frHighScoreLine(Object score) {
    return 'Rekord: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Łącznie gier: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Poziom: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Status: „$status”';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Usunąć $name z listy znajomych?';
  }

  @override
  String get frRemove => 'Usuń';

  @override
  String get frLeaderboardSubtitle => 'Rywalizuj ze znajomymi';

  @override
  String get frLoadingLeaderboard => 'Wczytywanie rankingu...';

  @override
  String frRankBadge(Object rank) {
    return 'nr $rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Dodaj znajomych, aby zobaczyć swój prywatny ranking!';

  @override
  String get frAddFriends => 'Dodaj znajomych';

  @override
  String get tnTitle => 'Turnieje';

  @override
  String get tnActive => 'Aktywne';

  @override
  String get tnHistory => 'Historia';

  @override
  String get tnMyStats => 'Moje statystyki';

  @override
  String get tnLoading => 'Wczytywanie turniejów...';

  @override
  String get tnNoActive => 'Brak aktywnych turniejów';

  @override
  String get tnNoActiveSub => 'Wróć później po nowe turnieje!';

  @override
  String get tnNoHistory => 'Brak historii turniejów';

  @override
  String get tnNoHistorySub =>
      'Weź udział w turniejach, aby zobaczyć historię!';

  @override
  String get tnNoStats => 'Brak statystyk turniejowych';

  @override
  String get tnNoStatsSub => 'Dołącz do turniejów, aby śledzić postępy!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max graczy';
  }

  @override
  String get tnJoined => 'Dołączono';

  @override
  String tnBestScoreChip(Object score) {
    return 'Najlepszy: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Miejsce nr $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dostępne $count nagrody',
      many: 'dostępnych $count nagród',
      few: 'dostępne $count nagrody',
      one: 'dostępna $count nagroda',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Zobacz szczegóły →';

  @override
  String get tnOverviewCard => 'Przegląd turniejów';

  @override
  String get tnWins => 'Zwycięstwa';

  @override
  String get tnTopThree => 'Miejsca w top 3';

  @override
  String get tnBestScore => 'Najlepszy wynik';

  @override
  String get tnDetailedStats => 'Szczegółowe statystyki';

  @override
  String get tnTotalAttempts => 'Łącznie prób';

  @override
  String get tnWinRate => 'Odsetek zwycięstw';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Średni wynik';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Nie znaleziono turnieju';

  @override
  String get tnLoadFailed => 'Nie udało się wczytać turnieju';

  @override
  String get tnLoadingTournament => 'Wczytywanie turnieju...';

  @override
  String get tnGoBack => 'Wróć';

  @override
  String get tnParticipating => 'Bierzesz udział!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Najlepszy: $score • Próby: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Miejsce nr $rank';
  }

  @override
  String get tnOverview => 'Przegląd';

  @override
  String get tnLeaderboard => 'Ranking';

  @override
  String get tnRules => 'Zasady';

  @override
  String get tnLeaderboardFailed => 'Nie udało się wczytać rankingu';

  @override
  String get tnCheckConnection => 'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get tnNoParticipants => 'Brak uczestników';

  @override
  String get tnBeFirst => 'Dołącz jako pierwszy!';

  @override
  String get tnDescription => 'Opis';

  @override
  String get tnRewards => 'Nagrody';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count próby',
      many: '$count prób',
      few: '$count próby',
      one: '$count próba',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Zasady turnieju';

  @override
  String get tnScoringSystem => 'System punktacji';

  @override
  String get tnScoringBody =>
      'Do końcowej klasyfikacji liczy się twój najwyższy wynik z okresu turnieju. Możesz grać wiele razy, aby go poprawić.';

  @override
  String get tnJoining => 'DOŁĄCZANIE…';

  @override
  String get tnJoin => 'DOŁĄCZ DO TURNIEJU';

  @override
  String get tnPlayNow => 'GRAJ TERAZ';

  @override
  String get tnProUnlimited => 'Pro · Nielimitowane wejścia';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Pozostałe wejścia: $count';
  }

  @override
  String get tnNoEntries => 'Brak wejść — dotknij DOŁĄCZ, aby kupić';

  @override
  String tnStarts(Object time) {
    return 'Start $time';
  }

  @override
  String get tnRule1 => 'Graj w trakcie turnieju, aby twoje wyniki się liczyły';

  @override
  String get tnRule2 =>
      'Możesz grać wiele razy - liczy się tylko najwyższy wynik';

  @override
  String get tnRule3 => 'Do udziału wymagane jest zalogowanie';

  @override
  String get tnRule4 =>
      'Końcowa klasyfikacja ustalana jest po zakończeniu turnieju';

  @override
  String get tnRuleSpeed => 'Prędkość gry szybko rośnie co 10 punktów';

  @override
  String get tnRuleSurvival =>
      'Wynik zależy od czasu przetrwania, nie od jedzenia';

  @override
  String get tnRuleNoWalls =>
      'Wąż przechodzi przez krawędzie ekranu zamiast uderzać w ściany';

  @override
  String get tnRulePowerUps => 'Wzmocnienia pojawiają się co 5 sekund';

  @override
  String get tnRulePerfect => 'Każda kolizja natychmiast kończy grę';

  @override
  String get tnRuleClassic => 'Obowiązują klasyczne zasady węża';

  @override
  String get tnJoinSuccess => 'Dołączono do turnieju!';

  @override
  String get tnJoinFailed => 'Nie udało się dołączyć do turnieju';

  @override
  String get tnJoinError => 'Błąd podczas dołączania do turnieju';

  @override
  String get tnTierBronze => 'Brązowe';

  @override
  String get tnTierSilver => 'Srebrne';

  @override
  String get tnTierGold => 'Złote';

  @override
  String get tnEntryRequired => 'Wymagane wejście';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Potrzebujesz wejścia ($tier), aby dołączyć do tego turnieju.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Obecne wejścia ($tier): $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Subskrybenci Pro mają nielimitowany dostęp do turniejów.';

  @override
  String get tnFreeBronzeAdded => '🎉 Dodano darmowe brązowe wejście!';

  @override
  String get tnFreeEntryAd => 'Darmowe wejście (reklama)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Kup wejście ($tier) - $price';
  }

  @override
  String get acLocked => 'Zablokowane';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% ukończono';
  }

  @override
  String get acEmpty => 'Brak osiągnięć tutaj';

  @override
  String acXpReward(Object xp) {
    return '+$xp PD';
  }

  @override
  String get rpRecent => 'Ostatnie';

  @override
  String get rpBest => 'Najlepsze';

  @override
  String get rpCrashes => 'Kolizje';

  @override
  String get rpLoading => 'Wczytywanie powtórek...';

  @override
  String get rpNoRecent => 'Brak ostatnich powtórek';

  @override
  String get rpNoBest => 'Brak powtórek z rekordami';

  @override
  String get rpNoCrashes => 'Brak powtórek kolizji';

  @override
  String get rpEmptySub => 'Zagraj kilka gier, aby powstały powtórki!';

  @override
  String get rpScore => 'Wynik';

  @override
  String get rpDuration => 'Czas';

  @override
  String get rpFood => 'Jedzenie';

  @override
  String get rpFrames => 'Klatki';

  @override
  String get rpMaxLength => 'Maks. długość';

  @override
  String get rpWatch => 'Obejrzyj';

  @override
  String get rpYesterday => 'Wczoraj';

  @override
  String get rpDeleteTitle => 'Usunąć powtórkę';

  @override
  String rpDeleteBody(Object date) {
    return 'Usunąć powtórkę z $date?';
  }

  @override
  String get rpDelete => 'Usuń';

  @override
  String get rpDeleted => 'Powtórka usunięta';

  @override
  String get rpDeleteFailed => 'Nie udało się usunąć powtórki';

  @override
  String get lbWeeklySub =>
      'Według najlepszego wyniku w tym tygodniu (reset w niedzielę)';

  @override
  String get lbLoadingGlobal => 'Wczytywanie rankingu globalnego...';

  @override
  String get lbLoadingWeekly => 'Wczytywanie rankingu tygodniowego...';

  @override
  String get lbNoScores => 'Brak wyników';

  @override
  String get lbNoWeekly => 'Brak wyników w tym tygodniu';

  @override
  String get lbPlayThisWeek => 'Zagraj w tym tygodniu, aby się tu pojawić!';

  @override
  String get lbAnonymous => 'Anonim';

  @override
  String get lbPts => 'pkt';

  @override
  String bpClaimedToast(Object name) {
    return 'Odebrano: $name!';
  }

  @override
  String get bpLoading => 'Wczytywanie przepustki bojowej...';

  @override
  String get bpXpEarned => '+50 PD przepustki bojowej!';

  @override
  String bpHoursLeft(Object hours) {
    return 'pozostało $hours godz.';
  }

  @override
  String get bpSeasonCompleteUpper => 'SEZON UKOŃCZONY';

  @override
  String get bpSeasonCosmicSerpent => 'Sezon Kosmicznego Węża';

  @override
  String get bpUnlockedEverything => 'Odblokowano każdy poziom tego sezonu.';

  @override
  String bpTierN(Object tier) {
    return 'Poziom $tier';
  }

  @override
  String get bpUnlockWithPro => 'ODBLOKUJ Z PRO';

  @override
  String get bpAvailableNow => 'DOSTĘPNE TERAZ';

  @override
  String bpTierAbbrev(Object tier) {
    return 'P$tier';
  }

  @override
  String get bpClaim => 'ODBIERZ';

  @override
  String get bpPremiumWaiting => 'Nagrody premium czekają';

  @override
  String get bpSubscribeToClaim => 'Wykup Pro, aby je odebrać.';

  @override
  String get bpHideTiers => 'Ukryj poziomy';

  @override
  String bpViewAllTiers(Object count) {
    return 'Zobacz wszystkie $count poziomów';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'POZIOM $tier';
  }

  @override
  String get bpUnlocked => 'Odblokowane';

  @override
  String bpReachTier(Object tier) {
    return 'Osiągnij poziom $tier, aby odblokować';
  }

  @override
  String get bpBetweenSeasons => 'Między sezonami';

  @override
  String get bpNoSeasonBody =>
      'Żadna przepustka bojowa nie trwa — następny sezon rozpocznie się automatycznie. Zajrzyj wkrótce.';

  @override
  String get bpCheckNewSeason => 'Sprawdź nowy sezon';

  @override
  String get pbActiveSub => 'Masz dostęp do wszystkich funkcji premium';

  @override
  String get pbYourPlan => 'Twój plan';

  @override
  String get pbPlanMonthly => 'Miesięczny';

  @override
  String get pbPlanYearly => 'Roczny';

  @override
  String pbRenewsOn(Object date) {
    return 'Odnawia się $date';
  }

  @override
  String get pbSwitchToYearly => 'Przejdź na roczny';

  @override
  String get pbSwitchToMonthly => 'Przejdź na miesięczny';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Startuje dziś. Reszta miesiąca zostanie zaliczona, a rok kosztuje mniej niż 12 miesięcy.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Startuje po zakończeniu opłaconego roku. Dziś nic nie zostanie pobrane.';

  @override
  String get pbManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get pbManageBlurb => 'Anuluj lub zmień płatność w sklepie';

  @override
  String get pbSwitchedToYearly => 'Przełączono na roczny';

  @override
  String get pbSwitchedToMonthly => 'Miesięczny zacznie się po tym okresie';

  @override
  String get pbAllUnlocked => 'To wszystko jest Twoje';

  @override
  String get pbFeatLucky => 'Szczęściarz — więcej specjalnego jedzenia';

  @override
  String get pbFeatLuckyDesc =>
      '+50% szansy na rzadkie jedzenie specjalne za 50 punktów w każdej grze';

  @override
  String get pbFeatPowerUps => 'Więcej wzmocnień w grze';

  @override
  String get pbFeatPowerUpsDesc =>
      '+30% częstości pojawiania się wzmocnień na planszy';

  @override
  String get pbFeatTournament => 'Turnieje';

  @override
  String get pbFeatTournamentDesc =>
      'Darmowy udział we wszystkich turniejach, dopóki masz Pro, plus wejściówka Brązowa, Srebrna i Złota w każdym okresie rozliczeniowym — zostają u ciebie';

  @override
  String get pbNotAvailable => 'Subskrypcja premium niedostępna';

  @override
  String get eaTitleSignIn => 'Logowanie e-mailem';

  @override
  String get eaExplainer =>
      'Dodaj e-mail i hasło do konta, aby kupować, przywracać po reinstalacji i logować się z dowolnego urządzenia.';

  @override
  String get eaLinkExisting => 'Połącz istniejące';

  @override
  String get eaSignIn => 'Zaloguj się';

  @override
  String get eaCreateAccount => 'Utwórz konto';

  @override
  String get eaForgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get eaLinkToExisting => 'Połącz z istniejącym kontem';

  @override
  String get eaMinChars => 'Co najmniej 8 znaków';

  @override
  String eaMinCharsN(Object count) {
    return 'Co najmniej $count znaków';
  }

  @override
  String get eaCreateAndLink => 'Utwórz i połącz konto';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'E-mail jest wymagany';

  @override
  String get eaEmailInvalid => 'Wpisz poprawny e-mail';

  @override
  String get eaPassword => 'Hasło';

  @override
  String get eaPasswordRequired => 'Hasło jest wymagane';

  @override
  String get eaForgotFirst =>
      'Najpierw wpisz e-mail powyżej, potem dotknij Nie pamiętasz hasła.';

  @override
  String eaResetSent(Object email) {
    return 'Wysłano e-mail resetujący hasło na $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Ten adres e-mail jest nieprawidłowy.';

  @override
  String get eaErrDisabled => 'To konto zostało wyłączone.';

  @override
  String get eaErrNoAccount => 'Nie znaleziono konta z tym e-mailem.';

  @override
  String get eaErrWrongCreds => 'Błędny e-mail lub hasło.';

  @override
  String get eaErrEmailInUse =>
      'Konto z tym e-mailem już istnieje. Spróbuj się zalogować.';

  @override
  String get eaErrWeakPassword =>
      'Hasło jest za słabe. Użyj co najmniej 8 znaków.';

  @override
  String get eaErrNotEnabled =>
      'Logowanie e-mail/hasło jest wyłączone. Skontaktuj się z pomocą.';

  @override
  String get eaErrTooMany =>
      'Za dużo prób. Poczekaj kilka minut i spróbuj ponownie.';

  @override
  String get eaErrNetwork => 'Błąd sieci. Sprawdź połączenie.';

  @override
  String get eaErrAlreadyLinked =>
      'To konto jest już połączone z e-mailem/hasłem.';

  @override
  String get eaErrRecentLogin =>
      'Ze względów bezpieczeństwa zaloguj się ponownie przed połączeniem.';

  @override
  String get eaErrGeneric => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get faChooseHow => 'Wybierz, jak chcesz grać:';

  @override
  String get faSigningIn => 'Logowanie...';

  @override
  String get faSignInEmail => 'Zaloguj się e-mailem';

  @override
  String get faContinueGuest => 'Kontynuuj jako gość';

  @override
  String get faReviewNote =>
      'Przed kontynuacją zapoznaj się z Polityką prywatności i Warunkami użytkowania';

  @override
  String get faAgreeCheckbox =>
      'Przeczytałem(-am) i akceptuję Politykę prywatności oraz Warunki użytkowania';

  @override
  String get faContinueToSignIn => 'Przejdź do logowania';

  @override
  String get faAppleFailed =>
      'Nie udało się zalogować przez Apple. Spróbuj ponownie.';

  @override
  String get faGoogleFailed =>
      'Nie udało się zalogować przez Google. Spróbuj ponownie.';

  @override
  String get faUnexpected => 'Wystąpił nieoczekiwany błąd. Spróbuj ponownie.';

  @override
  String get faGuestFailed =>
      'Nie udało się kontynuować jako gość. Spróbuj ponownie.';

  @override
  String get ldInitializing => 'Uruchamianie Snake Classic...';

  @override
  String get ldStepCore => 'Uruchamianie głównych systemów...';

  @override
  String get ldStepProfile => 'Tworzenie profilu gracza...';

  @override
  String get ldStepPrefs => 'Wczytywanie preferencji...';

  @override
  String get ldStepCloud => 'Synchronizacja z chmurą...';

  @override
  String get ldStepGameData => 'Wczytywanie danych gry...';

  @override
  String get ldStepAudio => 'Konfigurowanie systemu audio...';

  @override
  String get ldStepAds => 'Przygotowywanie nagród...';

  @override
  String get ldStepSetup => 'Sprawdzanie stanu konfiguracji...';

  @override
  String get ldWelcome => 'Witaj!';

  @override
  String get ldReady => 'Gotowe do gry!';

  @override
  String ldInitFailed(Object error) {
    return 'Błąd uruchamiania: $error';
  }

  @override
  String get ldRetrying => 'Ponowne uruchamianie...';

  @override
  String get ldInitFailedUpper => 'BŁĄD URUCHAMIANIA';

  @override
  String get ldRetryUpper => 'PONÓW';

  @override
  String get pgPreparing => 'PRZYGOTOWYWANIE ARENY';

  @override
  String get pgTournamentMode => 'TRYB TURNIEJOWY';

  @override
  String get pgDPadControls => 'Sterowanie D-Pad';

  @override
  String get pgSwipeControls => 'Sterowanie przesuwaniem';

  @override
  String get pgLevel => 'POZIOM';

  @override
  String get pgBest => 'REKORD';

  @override
  String get pgGames => 'GRY';

  @override
  String get pgTapToStart => 'DOTKNIJ GDZIEKOLWIEK, ABY ZACZĄĆ';

  @override
  String get wtWelcomeTitle => 'Witaj w grze!';

  @override
  String get wtWelcomeMsg =>
      'Nauczmy się grać w Snake Classic. Ten krótki samouczek pokaże podstawy.';

  @override
  String get wtHudTitle => 'Informacje o grze';

  @override
  String get wtHudMsg =>
      'Górny pasek pokazuje wynik, poziom i rekord. Śledź swoje postępy w trakcie gry!';

  @override
  String get wtControlsTitle => 'Sterowanie';

  @override
  String get wtControlsMsg =>
      'Zmieniaj kierunek przesuwając palcem po planszy, ekranowym D-Padem, przyciskami skrętu lub joystickiem, albo strzałkami. Wybierz swój styl w Ustawieniach → Sterowanie lub z menu pauzy.';

  @override
  String get wtPracticeRightTitle => 'Spróbuj — skręć w PRAWO';

  @override
  String get wtPracticeRightMsg =>
      'Skręć w prawo, aby kontynuować. Zadziała gest, pad kierunkowy lub strzałki.';

  @override
  String get wtPracticeUpTitle => 'Świetnie — teraz skręć w GÓRĘ';

  @override
  String get wtPracticeUpMsg => 'Skręć w górę, aby kontynuować.';

  @override
  String get wtFoodTitle => 'Jedz, aby rosnąć';

  @override
  String get wtFoodMsg =>
      'Prowadź węża do jedzenia na planszy. Każdy kęs wydłuża węża!';

  @override
  String get wtComboTitle => 'Buduj combo';

  @override
  String get wtComboMsg =>
      'Jedz bez umierania, aby budować combo. Przy 5 kęsach masz 1,5×, przy 10 masz 2×, przy 20 masz 3×. Ognisty chip przy wyniku rozgrzewa się i pulsuje, gdy rośniesz.';

  @override
  String get wtPowerUpsTitle => 'Wzmocnienia';

  @override
  String get wtPowerUpsMsg =>
      'Czasem pojawiają się błyszczące ikony — zjedz jedną, aby ją aktywować. Pierścień wokół ikony opróżnia się wraz z końcem efektu, a licznik zamarza podczas pauzy.';

  @override
  String get wtWallsTitle => 'Unikaj ścian!';

  @override
  String get wtWallsMsg =>
      'Nie dotykaj krawędzi planszy - zderzenie ze ścianą to koniec gry!';

  @override
  String get wtSelfTitle => 'Nie uderz w siebie!';

  @override
  String get wtSelfMsg =>
      'Gdy wąż rośnie, uważaj, by nie zderzyć się z własnym ciałem!';

  @override
  String get wtPauseTitle => 'Pauza w każdej chwili';

  @override
  String get wtPauseMsg =>
      'Dotknij ikony pauzy, by zatrzymać grę. Stamtąd możesz wznowić, zacząć od nowa, otworzyć Przewodnik, powtórzyć ten samouczek, zmienić sterowanie lub włączyć Ruch skokowy.';

  @override
  String get wtReadyTitle => 'Jesteś gotowy!';

  @override
  String get wtReadyMsg =>
      'Powodzenia! Otwieraj Przewodnik z menu pauzy, aby czytać o combo, wzmocnieniach, trybach i wskazówkach po kolizjach. Zaglądaj do Profilu, aby widzieć odblokowywane osiągnięcia.';

  @override
  String get wtStartPlaying => 'Zacznij grać!';

  @override
  String get wtSkipTutorial => 'Pomiń samouczek';

  @override
  String get wtSwipeRightUpper => 'W PRAWO';

  @override
  String get wtSwipeLeftUpper => 'W LEWO';

  @override
  String get wtSwipeUpUpper => 'W GÓRĘ';

  @override
  String get wtSwipeDownUpper => 'W DÓŁ';

  @override
  String get wtSwipeAnywhereScreen => 'Gest, pad kierunkowy lub strzałki';

  @override
  String get wtSwipeAnywhere => 'Twój ruch!';

  @override
  String get wtGotIt => 'Rozumiem!';

  @override
  String get wtNext => 'Dalej';

  @override
  String get wtSkip => 'Pomiń';

  @override
  String get wtWaiting => 'Oczekiwanie...';

  @override
  String get hwDailyTitle => 'Dzienne wyzwania';

  @override
  String get hwDailyMsg =>
      'Wykonuj dzienne wyzwania po bonusowe monety i nagrody. Codziennie nowe wyzwania!';

  @override
  String get hudTournamentBadge => 'TURNIEJ';

  @override
  String get poStore => 'Sklep';

  @override
  String get poSnapOn => 'SKOKI: TAK';

  @override
  String get poSnapOff => 'SKOKI: NIE';

  @override
  String get updateReadyTitle => 'Aktualizacja gotowa';

  @override
  String get updateReadyRestart => 'Uruchom ponownie';

  @override
  String get poUpdateReady => 'URUCHOM PONOWNIE, BY ZAKTUALIZOWAĆ';

  @override
  String get poHowToPlay => 'JAK GRAĆ';

  @override
  String get poGameGuide => 'PRZEWODNIK';

  @override
  String get dcTitle => 'Dzienne wyzwania';

  @override
  String get dcNoChallenges => 'Brak dostępnych wyzwań';

  @override
  String get dcAllComplete => 'Wszystko ukończone!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonusu';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · kompilacja $build';
  }

  @override
  String get crTagline => 'Klasyczna gra w węża na nowo.';

  @override
  String get crChipModes => 'Tryby';

  @override
  String get crChipAchievements => 'Osiągnięcia';

  @override
  String get crChipDaily => 'Codziennie';

  @override
  String get crChipLeaderboards => 'Rankingi';

  @override
  String get crChipCosmetics => 'Kosmetyki';

  @override
  String get crCraftedBy => 'Stworzone przez';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Wszelkie prawa zastrzeżone';
  }

  @override
  String get gbSpeedNormal => 'Normalna';

  @override
  String get gbSpeedFast => 'Szybka';

  @override
  String get gbSpeedFaster => 'Szybsza';

  @override
  String get gbSpeedBlazing => 'Piekielna';

  @override
  String get gbSpeedInsane => 'Szalona';

  @override
  String get gbSpeedMax => 'MAKS';

  @override
  String get gbLength => 'Długość';

  @override
  String get gbSpeed => 'Prędkość';

  @override
  String get rarityCommon => 'Pospolite';

  @override
  String get rarityRare => 'Rzadkie';

  @override
  String get rarityEpic => 'Epickie';

  @override
  String get rarityLegendary => 'Legendarne';

  @override
  String get rarityDiamond => 'Diamentowe';

  @override
  String get achTitleFirstBite => 'Pierwszy Kęs';

  @override
  String get achDescFirstBite => 'Zdobądź swój pierwszy punkt';

  @override
  String get achTitleGettingStarted => 'Pierwsze Kroki';

  @override
  String get achDescGettingStarted => 'Zdobądź 100 punktów';

  @override
  String get achTitleHighScorer => 'Dobry Strzelec';

  @override
  String get achDescHighScorer => 'Zdobądź 500 punktów w jednej grze';

  @override
  String get achTitleMasterScorer => 'Mistrz Punktów';

  @override
  String get achDescMasterScorer => 'Zdobądź 1000 punktów w jednej grze';

  @override
  String get achTitleLegendaryScorer => 'Legendarny Strzelec';

  @override
  String get achDescLegendaryScorer => 'Zdobądź 2000 punktów w jednej grze';

  @override
  String get achTitleFirstGame => 'Pierwsza Gra';

  @override
  String get achDescFirstGame => 'Zagraj swoją pierwszą grę';

  @override
  String get achTitleRegularPlayer => 'Stały Gracz';

  @override
  String get achDescRegularPlayer => 'Zagraj 10 gier';

  @override
  String get achTitleDedicatedPlayer => 'Oddany Gracz';

  @override
  String get achDescDedicatedPlayer => 'Zagraj 50 gier';

  @override
  String get achTitleSnakeEnthusiast => 'Entuzjasta Węża';

  @override
  String get achDescSnakeEnthusiast => 'Zagraj 100 gier';

  @override
  String get achTitleSnakeAddict => 'Uzależniony od Węża';

  @override
  String get achDescSnakeAddict => 'Zagraj 500 gier';

  @override
  String get achTitleSurvivor => 'Ocalały';

  @override
  String get achDescSurvivor => 'Przetrwaj 60 sekund';

  @override
  String get achTitleEndurance => 'Wytrzymałość';

  @override
  String get achDescEndurance => 'Przetrwaj 2 minuty';

  @override
  String get achTitleMarathon => 'Maraton';

  @override
  String get achDescMarathon => 'Przetrwaj 5 minut';

  @override
  String get achTitleNoWalls => 'Unikacz Ścian';

  @override
  String get achDescNoWalls => 'Zagraj 5 gier bez uderzenia w ścianę';

  @override
  String get achTitleSpeedster => 'Szybki jak Błyskawica';

  @override
  String get achDescSpeedster => 'Osiągnij poziom 10 (maksymalna prędkość)';

  @override
  String get achTitlePerfectionist => 'Perfekcjonista';

  @override
  String get achDescPerfectionist => 'Ukończ grę bez uderzenia w siebie';

  @override
  String get achTitleAllFoodTypes => 'Smakosz';

  @override
  String get achDescAllFoodTypes =>
      'Zjedz wszystkie 3 rodzaje jedzenia w jednej grze';

  @override
  String get achTitleHalfGrand => 'Pięć Tysięcy';

  @override
  String get achDescHalfGrand => 'Zdobądź 5 000 w jednej grze';

  @override
  String get achTitleScoreSniper => 'Snajper Punktów';

  @override
  String get achDescScoreSniper => 'Zdobądź 10 000 w jednej grze';

  @override
  String get achTitleFiveDigitClub => 'Klub Pięciu Cyfr';

  @override
  String get achDescFiveDigitClub => 'Zdobądź 25 000 w jednej grze';

  @override
  String get achTitleScoreTycoon => 'Potentat Punktów';

  @override
  String get achDescScoreTycoon => 'Zdobądź 50 000 w jednej grze';

  @override
  String get achTitleScoreGod => 'Bóg Punktów';

  @override
  String get achDescScoreGod => 'Zdobądź 100 000 w jednej grze';

  @override
  String get achTitlePointCollector => 'Kolekcjoner Punktów';

  @override
  String get achDescPointCollector => 'Zgromadź łącznie 10 000 punktów';

  @override
  String get achTitlePointHoarder => 'Zbieracz Punktów';

  @override
  String get achDescPointHoarder => 'Zgromadź łącznie 100 000 punktów';

  @override
  String get achTitleHalfMillionClub => 'Klub Pół Miliona';

  @override
  String get achDescHalfMillionClub => 'Zgromadź łącznie 500 000 punktów';

  @override
  String get achTitlePointMillionaire => 'Punktowy Milioner';

  @override
  String get achDescPointMillionaire => 'Zgromadź łącznie 1 000 000 punktów';

  @override
  String get achTitleDecamillionaire => 'Dekamilioner';

  @override
  String get achDescDecamillionaire => 'Zgromadź łącznie 10 000 000 punktów';

  @override
  String get achTitleSnakeVeteran => 'Weteran Węża';

  @override
  String get achDescSnakeVeteran => 'Zagraj 1 000 gier';

  @override
  String get achTitleSnakeLegend => 'Legenda Węża';

  @override
  String get achDescSnakeLegend => 'Zagraj 5 000 gier';

  @override
  String get achTitleIronWill => 'Żelazna Wola';

  @override
  String get achDescIronWill => 'Przetrwaj 10 minut w jednej grze';

  @override
  String get achTitleEternalSnake => 'Wieczny Wąż';

  @override
  String get achDescEternalSnake => 'Przetrwaj 20 minut w jednej grze';

  @override
  String get achTitleTimeLord => 'Władca Czasu';

  @override
  String get achDescTimeLord => 'Przetrwaj 30 minut w jednej grze';

  @override
  String get achTitleFirstBiteSnack => 'Pierwsza Przekąska';

  @override
  String get achDescFirstBiteSnack => 'Zjedz 5 porcji jedzenia w jednej grze';

  @override
  String get achTitleHungrySnake => 'Głodny Wąż';

  @override
  String get achDescHungrySnake => 'Zjedz 20 porcji jedzenia w jednej grze';

  @override
  String get achTitleFamished => 'Wygłodniały';

  @override
  String get achDescFamished => 'Zjedz 50 porcji jedzenia w jednej grze';

  @override
  String get achTitleRavenous => 'Żarłoczny';

  @override
  String get achDescRavenous => 'Zjedz 100 porcji jedzenia w jednej grze';

  @override
  String get achTitleInsatiable => 'Nienasycony';

  @override
  String get achDescInsatiable => 'Zjedz 200 porcji jedzenia w jednej grze';

  @override
  String get achTitleBlackHoleStomach => 'Żołądek jak Czarna Dziura';

  @override
  String get achDescBlackHoleStomach =>
      'Zjedz 500 porcji jedzenia w jednej grze';

  @override
  String get achTitleFoodieApprentice => 'Uczeń Smakosza';

  @override
  String get achDescFoodieApprentice => 'Zjedz łącznie 100 porcji jedzenia';

  @override
  String get achTitleFoodiePro => 'Zawodowy Smakosz';

  @override
  String get achDescFoodiePro => 'Zjedz łącznie 1 000 porcji jedzenia';

  @override
  String get achTitleFoodieMaster => 'Mistrz Smakoszy';

  @override
  String get achDescFoodieMaster => 'Zjedz łącznie 10 000 porcji jedzenia';

  @override
  String get achTitleFoodieGod => 'Bóg Smakoszy';

  @override
  String get achDescFoodieGod => 'Zjedz łącznie 50 000 porcji jedzenia';

  @override
  String get achTitleQuickPlayer => 'Szybki Gracz';

  @override
  String get achDescQuickPlayer => 'Graj łącznie 1 godzinę';

  @override
  String get achTitleEngagedPlayer => 'Zaangażowany Gracz';

  @override
  String get achDescEngagedPlayer => 'Graj łącznie 10 godzin';

  @override
  String get achTitleHardcorePlayer => 'Hardkorowy Gracz';

  @override
  String get achDescHardcorePlayer => 'Graj łącznie 50 godzin';

  @override
  String get achTitleSnakeObsessed => 'Owładnięty Wężem';

  @override
  String get achDescSnakeObsessed => 'Graj łącznie 100 godzin';

  @override
  String get achTitleTouchGrass => 'Dotknij Trawy';

  @override
  String get achDescTouchGrass =>
      'Graj łącznie 250 godzin — może czas wyjść na dwór?';

  @override
  String get achTitleLevel5 => 'Uczeń';

  @override
  String get achDescLevel5 => 'Osiągnij Poziom 5';

  @override
  String get achTitleLevel10 => 'Czeladnik';

  @override
  String get achDescLevel10 => 'Osiągnij Poziom 10';

  @override
  String get achTitleLevel25 => 'Ekspert';

  @override
  String get achDescLevel25 => 'Osiągnij Poziom 25';

  @override
  String get achTitleLevel50 => 'Mistrz';

  @override
  String get achDescLevel50 => 'Osiągnij Poziom 50';

  @override
  String get achTitleLevel100 => 'Arcymistrz';

  @override
  String get achDescLevel100 => 'Osiągnij Poziom 100';

  @override
  String get achTitleClassicInitiate => 'Adept Klasyki';

  @override
  String get achDescClassicInitiate => 'Ukończ 10 gier w trybie klasycznym';

  @override
  String get achTitleClassicVeteran => 'Weteran Klasyki';

  @override
  String get achDescClassicVeteran => 'Ukończ 100 gier w trybie klasycznym';

  @override
  String get achTitleClassic1000 => 'Koneser Klasyki';

  @override
  String get achDescClassic1000 => 'Zdobądź 1 000 w trybie klasycznym';

  @override
  String get achTitleClassic5000 => 'Maestro Klasyki';

  @override
  String get achDescClassic5000 => 'Zdobądź 5 000 w trybie klasycznym';

  @override
  String get achTitleZenInitiate => 'Adept Zen';

  @override
  String get achDescZenInitiate => 'Ukończ 10 gier Zen';

  @override
  String get achTitleZenGarden => 'Ogród Zen';

  @override
  String get achDescZenGarden => 'Zdobądź 500 w trybie Zen';

  @override
  String get achTitleZenMaster => 'Mistrz Zen';

  @override
  String get achDescZenMaster => 'Zdobądź 5 000 w trybie Zen';

  @override
  String get achTitleSpeedInitiate => 'Żądza Prędkości';

  @override
  String get achDescSpeedInitiate => 'Ukończ 10 gier Wyzwania Prędkości';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Zdobądź 500 w Wyzwaniu Prędkości';

  @override
  String get achTitleLightning => 'Błyskawica';

  @override
  String get achDescLightning => 'Zdobądź 2 000 w Wyzwaniu Prędkości';

  @override
  String get achTitleMultifoodInitiate => 'Kraina Jedzenia';

  @override
  String get achDescMultifoodInitiate => 'Ukończ 10 gier MultiJedzenia';

  @override
  String get achTitleBuffet => 'Bufet';

  @override
  String get achDescBuffet => 'Zdobądź 1 000 w MultiJedzeniu';

  @override
  String get achTitleSmorgasbord => 'Uczta';

  @override
  String get achDescSmorgasbord => 'Zdobądź 5 000 w MultiJedzeniu';

  @override
  String get achTitleSurvivalInitiate => 'Adept Przetrwania';

  @override
  String get achDescSurvivalInitiate => 'Ukończ 10 gier Przetrwania';

  @override
  String get achTitleSurvivalPro => 'Zawodowiec Przetrwania';

  @override
  String get achDescSurvivalPro => 'Przetrwaj 5 minut w trybie Przetrwania';

  @override
  String get achTitleLastSnakeStanding => 'Ostatni Wąż na Placu Boju';

  @override
  String get achDescLastSnakeStanding => 'Zdobądź 2 500 w Przetrwaniu';

  @override
  String get achTitleTimeattackInitiate => 'Atakujący Czas';

  @override
  String get achDescTimeattackInitiate => 'Ukończ 10 gier Na Czas';

  @override
  String get achTitleBeatTheClock => 'Pokonaj Zegar';

  @override
  String get achDescBeatTheClock => 'Przetrwaj pełne 3 minuty trybu Na Czas';

  @override
  String get achTitleTimeattackMaster => 'Mistrz Gry Na Czas';

  @override
  String get achDescTimeattackMaster => 'Zdobądź 3 000 w trybie Na Czas';

  @override
  String get achTitleComboStarter => 'Początkujący Combo';

  @override
  String get achDescComboStarter => 'Zalicz combo 5x w jednej grze';

  @override
  String get achTitleComboMaster => 'Mistrz Combo';

  @override
  String get achDescComboMaster => 'Zalicz combo 10x w jednej grze';

  @override
  String get achTitleComboPro => 'Zawodowiec Combo';

  @override
  String get achDescComboPro => 'Zalicz combo 20x w jednej grze';

  @override
  String get achTitleComboGod => 'Bóg Combo';

  @override
  String get achDescComboGod => 'Zalicz combo 50x w jednej grze';

  @override
  String get achTitleComboLegend => 'Legenda Combo';

  @override
  String get achDescComboLegend => 'Zalicz combo 100x w jednej grze';

  @override
  String get achTitleGrowingSnake => 'Rosnący Wąż';

  @override
  String get achDescGrowingSnake => 'Wyhoduj węża do długości 20';

  @override
  String get achTitleBigSnake => 'Duży Wąż';

  @override
  String get achDescBigSnake => 'Wyhoduj węża do długości 50';

  @override
  String get achTitleHugeSnake => 'Ogromny Wąż';

  @override
  String get achDescHugeSnake => 'Wyhoduj węża do długości 100';

  @override
  String get achTitleMassiveSnake => 'Gigantyczny Wąż';

  @override
  String get achDescMassiveSnake => 'Wyhoduj węża do długości 200';

  @override
  String get achTitleAnaconda => 'Anakonda';

  @override
  String get achDescAnaconda => 'Wyhoduj węża do długości 500';

  @override
  String get achTitleFirstPowerUp => 'Wzmocnienie!';

  @override
  String get achDescFirstPowerUp => 'Zbierz swoje pierwsze wzmocnienie';

  @override
  String get achTitlePowerPlayer => 'Gracz Mocy';

  @override
  String get achDescPowerPlayer => 'Zbierz łącznie 10 wzmocnień';

  @override
  String get achTitlePowerHungry => 'Głodny Mocy';

  @override
  String get achDescPowerHungry => 'Zbierz łącznie 50 wzmocnień';

  @override
  String get achTitlePowerAddict => 'Uzależniony od Mocy';

  @override
  String get achDescPowerAddict => 'Zbierz łącznie 200 wzmocnień';

  @override
  String get achTitlePowerMaster => 'Mistrz Mocy';

  @override
  String get achDescPowerMaster => 'Zbierz łącznie 1 000 wzmocnień';

  @override
  String get achTitleVarietyPack => 'Pełen Zestaw';

  @override
  String get achDescVarietyPack =>
      'Zbierz każdy z 4 rodzajów wzmocnień co najmniej raz';

  @override
  String get achTitleSpeedDemon => 'Demon Prędkości';

  @override
  String get achDescSpeedDemon => 'Zbierz 25 wzmocnień Przyspieszenia';

  @override
  String get achTitleImmortalStreak => 'Nieśmiertelna Seria';

  @override
  String get achDescImmortalStreak => 'Zbierz 25 wzmocnień Niezniszczalności';

  @override
  String get achTitleSpecialDiet => 'Specjalna Dieta';

  @override
  String get achDescSpecialDiet =>
      'Zjedz łącznie 50 specjalnych porcji jedzenia';

  @override
  String get achTitleBonusHunter => 'Łowca Bonusów';

  @override
  String get achDescBonusHunter =>
      'Zjedz łącznie 100 bonusowych porcji jedzenia';

  @override
  String get achTitleUntouchable5 => 'Nietykalny';

  @override
  String get achDescUntouchable5 =>
      'Ukończ 5 perfekcyjnych gier (bez kolizji, 30 s+)';

  @override
  String get achTitleUntouchable20 => 'Nieskazitelny';

  @override
  String get achDescUntouchable20 => 'Ukończ 20 perfekcyjnych gier';

  @override
  String get achTitleUntouchable50 => 'Nietykalna Legenda';

  @override
  String get achDescUntouchable50 => 'Ukończ 50 perfekcyjnych gier';

  @override
  String get achTitleHotStreak => 'Gorąca Seria';

  @override
  String get achDescHotStreak => '5 gier z rzędu z wynikiem >0 i czasem 30 s+';

  @override
  String get achTitleOnFire => 'W Ogniu';

  @override
  String get achDescOnFire => 'Seria 10 gier (każda 30 s+)';

  @override
  String get achTitleUnstoppable => 'Nie do Zatrzymania';

  @override
  String get achDescUnstoppable => 'Seria 25 gier (każda 30 s+)';

  @override
  String get achTitleDailyThree => 'Codzienny Gracz';

  @override
  String get achDescDailyThree => 'Graj przez 3 dni z rzędu';

  @override
  String get achTitleWeekWarrior => 'Wojownik Tygodnia';

  @override
  String get achDescWeekWarrior => 'Graj przez 7 dni z rzędu';

  @override
  String get achTitleVelocity => 'Prędkość';

  @override
  String get achDescVelocity => 'Osiągnij 15. poziom rozgrywki w jednej grze';

  @override
  String get achTitleMachSpeed => 'Prędkość Mach';

  @override
  String get achDescMachSpeed => 'Osiągnij 20. poziom rozgrywki w jednej grze';

  @override
  String get achTitleCosmicSnake => 'Kosmiczny Wąż';

  @override
  String get achDescCosmicSnake =>
      'Osiągnij 25. poziom rozgrywki w jednej grze';

  @override
  String get achTitleModeExplorer => 'Odkrywca Trybów';

  @override
  String get achDescModeExplorer =>
      'Zagraj co najmniej jedną grę w 3 różnych trybach';

  @override
  String get achTitleAllModePlayer => 'Gracz Wszystkich Trybów';

  @override
  String get achDescAllModePlayer =>
      'Zagraj co najmniej jedną grę w każdym trybie (8 trybów)';

  @override
  String get achTitleNightOwl => 'Nocny Marek';

  @override
  String get achDescNightOwl => 'Ukończ grę między północą a 5 rano';

  @override
  String get achTitleEarlyBird => 'Ranny Ptaszek';

  @override
  String get achDescEarlyBird => 'Ukończ grę między 5 a 8 rano';

  @override
  String get achTitleWeekendWarrior => 'Weekendowy Wojownik';

  @override
  String get achDescWeekendWarrior => 'Ukończ 10 gier w weekendy';

  @override
  String get ppuMegaSpeedBoost => 'Mega Przyspieszenie';

  @override
  String get ppuMegaInvincibility => 'Mega Niezniszczalność';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Mnożnik Punktów';

  @override
  String get ppuMegaSlowMotion => 'Mega Spowolnienie';

  @override
  String get ppuTeleport => 'Teleport';

  @override
  String get ppuSizeReducer => 'Reduktor Rozmiaru';

  @override
  String get ppuScoreShield => 'Tarcza Punktów';

  @override
  String get ppuComboMultiplier => 'Mnożnik Combo';

  @override
  String get ppuTimeWarp => 'Zakrzywienie Czasu';

  @override
  String get ppuMagneticFood => 'Magnetyczne Jedzenie';

  @override
  String get ppuGhostMode => 'Tryb Ducha';

  @override
  String get ppuDoubleTrouble => 'Podwójny Kłopot';

  @override
  String get ppuLuckyCharm => 'Szczęśliwy Amulet';

  @override
  String get ppuPowerSurge => 'Przypływ Mocy';

  @override
  String get bundleMegaPack => 'Mega Pakiet Mocy';

  @override
  String get bundleMegaPackDesc => 'Ulepszone wersje klasycznych wzmocnień';

  @override
  String get skinClassic => 'Klasyczna';

  @override
  String get skinGolden => 'Złoty Wąż';

  @override
  String get skinRainbow => 'Tęczowy Wąż';

  @override
  String get skinGalaxy => 'Galaktyczny Wąż';

  @override
  String get skinDragon => 'Smoczy Wąż';

  @override
  String get skinElectric => 'Elektryczny Wąż';

  @override
  String get skinFire => 'Ognisty Wąż';

  @override
  String get skinIce => 'Lodowy Wąż';

  @override
  String get skinShadow => 'Cienisty Wąż';

  @override
  String get skinNeon => 'Neonowy Wąż';

  @override
  String get skinCrystal => 'Kryształowy Wąż';

  @override
  String get skinCosmic => 'Kosmiczny Wąż';

  @override
  String get skinClassicDesc => 'Oryginalny wygląd węża';

  @override
  String get skinGoldenDesc => 'Lśniący złoty wąż błyszczący przy każdym ruchu';

  @override
  String get skinRainbowDesc => 'Kolorowy wąż mieniący się barwami tęczy';

  @override
  String get skinGalaxyDesc => 'Kosmiczny wąż w gwiezdne wzory';

  @override
  String get skinDragonDesc => 'Groźny wąż w smoczych łuskach z mistyczną mocą';

  @override
  String get skinElectricDesc => 'Trzeszczy elektryczną energią';

  @override
  String get skinFireDesc => 'Płonie ognistymi wzorami';

  @override
  String get skinIceDesc => 'Zamrożone piękno z krystalicznymi efektami';

  @override
  String get skinShadowDesc => 'Mroczny i tajemniczy wąż cienia';

  @override
  String get skinNeonDesc => 'Świeci neonowymi światłami w stylu cyberpunk';

  @override
  String get skinCrystalDesc =>
      'Półprzezroczysty kryształowy wąż z pryzmatycznymi efektami';

  @override
  String get skinCosmicDesc => 'Wąż z gwiezdnego pyłu i kosmicznej materii';

  @override
  String get trailNone => 'Bez Śladu';

  @override
  String get trailParticle => 'Ślad Cząsteczek';

  @override
  String get trailGlow => 'Świetlisty Ślad';

  @override
  String get trailRainbow => 'Tęczowy Ślad';

  @override
  String get trailFire => 'Ognisty Ślad';

  @override
  String get trailElectric => 'Elektryczny Ślad';

  @override
  String get trailStar => 'Gwiezdny Ślad';

  @override
  String get trailCosmic => 'Kosmiczny Ślad';

  @override
  String get trailNeon => 'Neonowy Ślad';

  @override
  String get trailShadow => 'Cienisty Ślad';

  @override
  String get trailCrystal => 'Kryształowy Ślad';

  @override
  String get trailDragon => 'Smoczy Ślad';

  @override
  String get trailNoneDesc => 'Czysty wąż bez efektów śladu';

  @override
  String get trailParticleDesc => 'Zostawia ślad błyszczących cząsteczek';

  @override
  String get trailGlowDesc => 'Świetlisty ślad gasnący za wężem';

  @override
  String get trailRainbowDesc => 'Kolorowy efekt tęczowego śladu';

  @override
  String get trailFireDesc => 'Płonący ognisty ślad z żarem';

  @override
  String get trailElectricDesc => 'Trzeszczący elektryczny ślad z błyskawicami';

  @override
  String get trailStarDesc => 'Migoczące gwiazdy podążają za wężem';

  @override
  String get trailCosmicDesc => 'Efekty kosmicznego pyłu i mgławic';

  @override
  String get trailNeonDesc => 'Jaskrawy neonowy blask w stylu cyberpunk';

  @override
  String get trailShadowDesc => 'Mroczny ślad cienia z dymnymi efektami';

  @override
  String get trailCrystalDesc => 'Krystaliczne odłamki, które znikają';

  @override
  String get trailDragonDesc => 'Mistyczny ślad smoczego oddechu';

  @override
  String get coinPackSmall => 'Pakiet Startowy';

  @override
  String get coinPackMedium => 'Pakiet Korzystny';

  @override
  String get coinPackLarge => 'Pakiet Premium';

  @override
  String get coinPackMega => 'Pakiet Ostateczny';

  @override
  String coinsAmount(Object coins) {
    return '$coins monet';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonusu';
  }

  @override
  String get boardSmall => 'Mała';

  @override
  String get boardClassic => 'Klasyczna';

  @override
  String get boardLarge => 'Duża';

  @override
  String get boardHuge => 'Ogromna';

  @override
  String get boardEpic => 'Epicka';

  @override
  String get boardMassive => 'Gigantyczna';

  @override
  String get boardUltimate => 'Ostateczna';

  @override
  String get boardSmallDesc => 'Szybkie gry, ciasne przestrzenie';

  @override
  String get boardClassicDesc => 'Oryginalne doświadczenie Snake\'a';

  @override
  String get boardLargeDesc => 'Więcej miejsca na wzrost';

  @override
  String get boardHugeDesc => 'Maksimum wyzwania i przestrzeni';

  @override
  String get boardEpicDesc => 'Duża plansza dla zaawansowanych graczy';

  @override
  String get boardMassiveDesc => 'Olbrzymia plansza do epickich gier';

  @override
  String get boardUltimateDesc => 'Największa możliwa plansza';

  @override
  String get crashLabelSkip => 'Pomiń';

  @override
  String get crashLabelUntilTap => 'Do Dotknięcia';

  @override
  String get tgmClassic => 'Klasyczny';

  @override
  String get tgmSpeedRun => 'Wyścig Prędkości';

  @override
  String get tgmSurvival => 'Przetrwanie';

  @override
  String get tgmNoWalls => 'Bez Ścian';

  @override
  String get tgmPowerUpMadness => 'Szaleństwo Wzmocnień';

  @override
  String get tgmPerfectGame => 'Perfekcyjna Gra';

  @override
  String get tgmClassicDesc => 'Standardowe zasady gry Snake';

  @override
  String get tgmSpeedRunDesc => 'Prędkość gry szybko rośnie';

  @override
  String get tgmSurvivalDesc => 'Przetrwaj jak najdłużej';

  @override
  String get tgmNoWallsDesc => 'Wąż przechodzi przez krawędzie ekranu';

  @override
  String get tgmPowerUpMadnessDesc => 'Wzmocnienia pojawiają się często';

  @override
  String get tgmPerfectGameDesc => 'Zero błędów - jedno uderzenie kończy grę';

  @override
  String get ttDaily => 'Dzienne Wyzwanie';

  @override
  String get ttWeekly => 'Tygodniowy Turniej';

  @override
  String get ttSpecial => 'Wydarzenie Specjalne';

  @override
  String get tsUpcoming => 'Nadchodzący';

  @override
  String get tsActive => 'Aktywny';

  @override
  String get tsEnded => 'Zakończony';

  @override
  String get cdEasy => 'Łatwy';

  @override
  String get cdMedium => 'Średni';

  @override
  String get cdHard => 'Trudny';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'W grze';

  @override
  String get bprXpBoost => 'Zastrzyk XP';

  @override
  String get bprCoins => 'Monety';

  @override
  String get bprTheme => 'Motyw';

  @override
  String get bprSkin => 'Skórka Węża';

  @override
  String get bprTrail => 'Efekt Śladu';

  @override
  String get bprPowerUp => 'Wzmocnienie';

  @override
  String get bprTournamentEntry => 'Wejściówka na Turniej';

  @override
  String get bprTitle => 'Tytuł Gracza';

  @override
  String get bprAvatar => 'Awatar';

  @override
  String get bprSpecial => 'Nagroda Specjalna';

  @override
  String get bprnStarDust => 'Gwiezdny Pył';

  @override
  String get bprnEnergyPack => 'Pakiet Energii';

  @override
  String get bprnBronzeEntry => 'Brązowa Wejściówka';

  @override
  String get bprnSilverEntry => 'Srebrna Wejściówka';

  @override
  String get bprnStargazer => 'Obserwator Gwiazd';

  @override
  String get bprnVoyager => 'Podróżnik';

  @override
  String get bprnNebulaTheme => 'Motyw Mgławica';

  @override
  String get bprnStardustTrail => 'Ślad Gwiezdnego Pyłu';

  @override
  String get bprnLegendaryCrate => 'Legendarna Skrzynia';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Kosmiczny Ładunek';

  @override
  String get bprnNovaBurst => 'Wybuch Nowej';

  @override
  String get bprnGalaxySkin => 'Skórka Galaktyka';

  @override
  String get bprnCrystalSerpent => 'Kryształowy Wąż';

  @override
  String get bprnPlasmaWake => 'Smuga Plazmy';

  @override
  String get bprnCosmicAura => 'Kosmiczna Aura';

  @override
  String get bprnCyberpunkTheme => 'Motyw Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Motyw Kryształ';

  @override
  String get bprnSeasonTrophy => 'Trofeum Sezonu';

  @override
  String get bprnCosmicCrown => 'Kosmiczna Korona';

  @override
  String get bprnCosmicLegend => 'Kosmiczna Legenda';

  @override
  String get bprnStarCommander => 'Gwiezdny Dowódca';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Monet';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Darmowa nagroda: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Ekskluzywna nagroda premium: $type';
  }

  @override
  String get insHowToPlay => 'JAK GRAĆ';

  @override
  String get insObjective => 'CEL';

  @override
  String get insObjectiveBody =>
      'Jedz, żeby rosnąć. Ściana albo własne ciało kończą grę, a wąż przyspiesza, im dłużej wytrzymasz.';

  @override
  String get insControls => 'STEROWANIE';

  @override
  String get insSwipeUp => 'Przesuń w Górę ↑';

  @override
  String get insSwipeUpDesc => 'Przesuwa węża w górę';

  @override
  String get insSwipeDown => 'Przesuń w Dół ↓';

  @override
  String get insSwipeDownDesc => 'Przesuwa węża w dół';

  @override
  String get insSwipeLeft => 'Przesuń w Lewo ←';

  @override
  String get insSwipeLeftDesc => 'Przesuwa węża w lewo';

  @override
  String get insSwipeRight => 'Przesuń w Prawo →';

  @override
  String get insSwipeRightDesc => 'Przesuwa węża w prawo';

  @override
  String get insArrowKeys => 'Strzałki';

  @override
  String get insArrowKeysDesc => 'Zmiana kierunku';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Zmiana kierunku';

  @override
  String get insSpacebar => 'Spacja';

  @override
  String get insSpacebarDesc => 'Pauza/wznowienie gry';

  @override
  String get insFoodTypes => 'RODZAJE JEDZENIA';

  @override
  String get insNormalFood => 'Zwykłe Jedzenie';

  @override
  String get insBonusFood => 'Jedzenie Bonusowe';

  @override
  String get insSpecialFood => 'Jedzenie Specjalne';

  @override
  String get insRules => 'ZASADY';

  @override
  String get insRule1 => 'Jedz, żeby rosnąć i zdobywać punkty.';

  @override
  String get insRule2 => 'Wąż przyspiesza, gdy rośnie i gdy wbijasz poziomy.';

  @override
  String get insRule3 => 'Uderzenie w ścianę lub własne ciało kończy grę.';

  @override
  String get insRule4 => 'Bez zawracania: nie możesz cofnąć się na siebie.';

  @override
  String get insRule5 =>
      'Rozbiłeś się? WSKRZEŚ na ekranie końca gry przywraca cię do gry: obejrzyj krótką reklamę albo zapłać monetami, zanim skończy się czas.';

  @override
  String get insProTips => 'PORADY PRO';

  @override
  String get insTip1 =>
      'Na początku trzymaj się krawędzi, a środek zostaw wolny.';

  @override
  String get insTip2 => 'Myśl dwa zakręty do przodu, nie jeden.';

  @override
  String get insTip3 =>
      'Wykorzystaj Spowolnienie, żeby wydostać się z ciasnych miejsc.';

  @override
  String get insTip4 => 'Łącz kęsy: combo ×3 potraja każde jedzenie.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Odebrano $coins monet i $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Odebrano $coins monet!';
  }

  @override
  String get dchWatchTo2x => 'OBEJRZYJ ZA 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Podwojono! +$coins monet bonusu!';
  }

  @override
  String get dchAllCompleteTitle => 'Wszystkie Wyzwania Ukończone!';

  @override
  String get dchBonusClaimed => 'Nagroda bonusowa odebrana';

  @override
  String get dchBonusPending => 'Bonus czeka — odbierz dowolne wyzwanie';

  @override
  String get dchCheckBack => 'Wróć później po nowe dzienne wyzwania!';

  @override
  String get dchAbout => 'O Dziennych Wyzwaniach';

  @override
  String get dchAbout1 => 'Nowe wyzwania codziennie o północy';

  @override
  String get dchAbout2 => 'Ukończ wyzwania, aby zdobyć monety';

  @override
  String get dchAbout3 => 'Zdobywaj XP i awansuj swój profil';

  @override
  String get dchAbout4 => 'Ukończ wszystkie 3 po nagrodę bonusową!';

  @override
  String get dchAllBonusTitle => 'Bonus za Wszystkie Wyzwania';

  @override
  String get dchAllBonusDesc => 'Ukończono dziś wszystkie dzienne wyzwania.';

  @override
  String get wqNoQuests => 'Brak zadań tygodniowych — wróć w poniedziałek';

  @override
  String get wqTitle => 'Zadania Tygodniowe';

  @override
  String get rvNotFound => 'Nie znaleziono powtórki';

  @override
  String get rvLoadFailed => 'Nie udało się wczytać powtórki';

  @override
  String get rvLoadingTitle => 'Wczytywanie Powtórki...';

  @override
  String get rvLoading => 'Wczytywanie powtórki...';

  @override
  String get rvGoBack => 'Wróć';

  @override
  String get rvScore => 'Punkty';

  @override
  String get rvLevel => 'Poziom';

  @override
  String get rvFrame => 'Klatka';

  @override
  String get rvTime => 'Czas';

  @override
  String get rvNoFrameData => 'Brak danych klatek';

  @override
  String get rvSpeedLabel => 'Prędkość: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Zjedzono jedzenie: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Zebrano wzmocnienie: $type';
  }

  @override
  String get unEmpty => 'Nazwa użytkownika nie może być pusta';

  @override
  String get unSetFailed => 'Nie udało się ustawić nazwy użytkownika';

  @override
  String get unPickTitle => 'Wybierz swoją nazwę użytkownika';

  @override
  String get unPickBody =>
      'Tak będziesz widoczny w rankingu. Wybraliśmy jedną dla ciebie — zostaw ją lub zmień.';

  @override
  String get unLabel => 'Nazwa użytkownika';

  @override
  String get unSaving => 'ZAPISYWANIE...';

  @override
  String get unContinue => 'DALEJ';

  @override
  String get unChangeAnytime =>
      'Możesz ją zmienić w każdej chwili w Ustawieniach.';

  @override
  String unMinLength(Object min) {
    return 'Nazwa użytkownika musi mieć co najmniej $min znaków';
  }

  @override
  String unMaxLength(Object max) {
    return 'Nazwa użytkownika może mieć najwyżej $max znaków';
  }

  @override
  String get unPattern =>
      'Nazwa musi zaczynać się literą i zawierać tylko litery, cyfry i podkreślenia';

  @override
  String get unReserved =>
      'Ta nazwa użytkownika jest zastrzeżona i nie może być użyta';

  @override
  String get unTaken => 'Ta nazwa użytkownika jest już zajęta';

  @override
  String get unUpdateFailed => 'Nie udało się zaktualizować nazwy użytkownika';

  @override
  String pcVersionLine(Object version) {
    return 'Wersja $version · zapoznaj się i zaakceptuj, aby kontynuować';
  }

  @override
  String get pcTabPrivacy => 'Polityka Prywatności';

  @override
  String get pcTabTerms => 'Warunki Użytkowania';

  @override
  String get pcAgree =>
      'Przeczytałem(-am) i akceptuję zaktualizowaną Politykę Prywatności oraz Warunki Użytkowania';

  @override
  String get pcContinue => 'Kontynuuj';

  @override
  String lgAvailableAt(Object url) {
    return 'Ten dokument jest dostępny pod adresem $url.';
  }

  @override
  String get lgUnavailable =>
      'Dokument jest obecnie niedostępny. Spróbuj ponownie później.';

  @override
  String get auTitle => 'Zarejestruj się, aby kupować';

  @override
  String get auBody =>
      'Konta gościa mogą grać i zapisywać postępy lokalnie, ale nie mogą kupować przedmiotów ani wykupić subskrypcji. Połącz konto, aby odblokować zakupy — Twoje monety, kosmetyki i rekordy pozostaną przypisane.';

  @override
  String get auSignInTitle => 'Zapisz swoje postępy';

  @override
  String get auSignInBody =>
      'Połącz konto, aby zachować monety, wygląd i rekordy oraz grać na dowolnym urządzeniu. Nie stracisz niczego, co masz.';

  @override
  String get auApple => 'Kontynuuj z Apple';

  @override
  String get auAppleSub =>
      'Zaloguj się przez Apple ID. Twój e-mail może pozostać prywatny.';

  @override
  String get auGoogle => 'Kontynuuj z Google';

  @override
  String get auGoogleSub => 'Najszybsza opcja. Zaloguj się kontem Google.';

  @override
  String get auLinked => 'Konto połączone. Możesz teraz robić zakupy.';

  @override
  String get auEmail => 'Utwórz Konto E-mail';

  @override
  String get auEmailSub =>
      'Użyj dowolnego e-maila i wybranego hasła. Przywróć na dowolnym urządzeniu.';

  @override
  String get auNotNow => 'Nie teraz';

  @override
  String get auErrCredentialInUse =>
      'Te dane logowania są już połączone z innym kontem. Spróbuj się nimi zalogować.';

  @override
  String get auErrAlreadyLinked => 'To konto jest już połączone.';

  @override
  String get auErrRequiresRecentLogin =>
      'Ze względów bezpieczeństwa zaloguj się ponownie przed połączeniem.';

  @override
  String get auErrNetwork => 'Błąd sieci. Sprawdź połączenie.';

  @override
  String get auErrGeneric => 'Łączenie nie powiodło się. Spróbuj ponownie.';

  @override
  String get sroSettingUpTitle => 'Konfigurowanie konta…';

  @override
  String get sroSettingUpBody =>
      'Przygotowujemy wszystko na twoją pierwszą sesję. To zdarza się tylko raz.';

  @override
  String get sroLoadingTitle => 'Wczytywanie poprzednich danych…';

  @override
  String get sroLoadingBody =>
      'Pobieramy z chmury twoje statystyki, osiągnięcia, monety i odblokowania.';

  @override
  String get sroRestoringTitle => 'Przywracanie postępu…';

  @override
  String get sroRestoringBody =>
      'Stosujemy wszystko na tym urządzeniu. Nie zamykaj aplikacji.';

  @override
  String get sroDoneTitle => 'Gotowe!';

  @override
  String get sroDoneBody => 'Twój postęp został przywrócony.';

  @override
  String get sroFailedTitle => 'Nie udało się przywrócić danych';

  @override
  String get sroFailedBody =>
      'Nie mogliśmy teraz połączyć się z chmurą. Sprawdź internet i spróbuj ponownie. Możesz też kontynuować bez przywracania — spróbujemy przy następnym uruchomieniu aplikacji.';

  @override
  String get sroTryAgain => 'Spróbuj Ponownie';

  @override
  String get sroContinueAnyway => 'Kontynuuj Mimo To';

  @override
  String get ssiOfflinePending =>
      'Offline - zmiany zsynchronizują się po połączeniu';

  @override
  String get ssiSyncing => 'Synchronizacja...';

  @override
  String get ssiAllSynced => 'Wszystkie dane zsynchronizowane';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu nie zostało zsynchronizowane',
      many: '$count elementów nie zostało zsynchronizowanych',
      few: '$count elementy nie zostały zsynchronizowane',
      one: '$count element nie został zsynchronizowany',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu czeka na synchronizację',
      many: '$count elementów czeka na synchronizację',
      few: '$count elementy czekają na synchronizację',
      one: '$count element czeka na synchronizację',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Ładowanie reklamy…';

  @override
  String get tbTimesUp => 'CZAS MINĄŁ!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Graj dalej · $seconds s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Obejrzyj reklamę — +$seconds s';
  }

  @override
  String get tbEndRun => 'Zakończ grę';

  @override
  String get dbTitle => 'Dzienny Bonus';

  @override
  String get dbClaimToday => 'Odbierz dzienną nagrodę!';

  @override
  String get dbComeBack => 'Wróć jutro!';

  @override
  String dbDayChip(Object day) {
    return 'D$day';
  }

  @override
  String get dbTodaysReward => 'Dzisiejsza Nagroda';

  @override
  String get dbAlreadyClaimed => 'Dziś już odebrano';

  @override
  String get dbClaim => 'ODBIERZ NAGRODĘ';

  @override
  String get dbClaim2x => 'ODBIERZ 2× — OBEJRZYJ REKLAMĘ';

  @override
  String get npPrimerTitle => 'Nie przegap!';

  @override
  String get npPrimerBody =>
      'Wysyłamy tylko kilka powiadomień dziennie — przypomnienie o dziennym wyzwaniu i wydarzenia specjalne.\n\nBez spamu, obiecujemy. 🐍';

  @override
  String get npMaybeLater => 'Może później';

  @override
  String get npAllSet => '🎉 Wszystko gotowe!';

  @override
  String get npTurnOn => 'Włącz';

  @override
  String get npSoftTitle => 'Chcesz być na bieżąco?';

  @override
  String get npSoftBody =>
      'Włącz powiadomienia, a przypomnimy o dziennych wyzwaniach i seriach — plus ważne rzeczy, jak DARMOWE rozdania Premium i wydarzenia specjalne.\n\nTylko kilka dziennie, zero spamu. 🐍';

  @override
  String get npNotNow => 'Nie teraz';

  @override
  String get npEnable => 'Włącz powiadomienia';

  @override
  String get aroUnlocked => 'OSIĄGNIĘCIE ODBLOKOWANE';

  @override
  String get aroTapToContinue => 'Dotknij, aby kontynuować';

  @override
  String get aroSkip => 'POMIŃ';

  @override
  String aroSkipCount(Object count) {
    return 'POMIŃ ($count)';
  }

  @override
  String get luLevelUp => 'NOWY POZIOM!';

  @override
  String luReached(Object level) {
    return 'Osiągnięto Poziom $level';
  }

  @override
  String get luNice => 'SUPER';

  @override
  String get cfTapContinue => 'Dotknij gdziekolwiek, aby kontynuować';

  @override
  String get cfTapSkip => 'Dotknij gdziekolwiek, aby pominąć';

  @override
  String get xgTitle => 'Wyjść z Gry?';

  @override
  String get xgBody =>
      'Na pewno chcesz wyjść? Obecny postęp zostanie utracony.';

  @override
  String get xgExit => 'Wyjdź';

  @override
  String get rgTitle => 'Zacząć od Nowa?';

  @override
  String get rgBody =>
      'Na pewno chcesz zacząć od nowa? Obecna runda zostanie utracona.';

  @override
  String get rgRestart => 'Od nowa';

  @override
  String get ccTitle => 'Jak chcesz grać?';

  @override
  String get ccBody =>
      'Wybierz — możesz to zmienić w każdej chwili w Ustawienia → Sterowanie.';

  @override
  String get ccSwipe => 'Gesty Przesunięć';

  @override
  String get ccSwipeSub =>
      'Przesuń palcem gdziekolwiek na planszy, aby skręcić.';

  @override
  String get ccDpad => 'Sterowanie D-Pad';

  @override
  String get ccDpadSub => 'Ekranowe przyciski kierunkowe.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins monet dodano do portfela!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Obejrzyj reklamę — +$coins monet';
  }

  @override
  String get rcNoAd => 'Brak dostępnych reklam';

  @override
  String get raOptIn => 'Dobrowolnie — obejrzyj i zarabiaj';

  @override
  String get compassSemantics => 'Wskaźnik kierunku przesunięcia';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Dzienny bonus podwojony — +$coins monet bonusu!';
  }

  @override
  String get nsNewNotification => 'Masz nowe powiadomienie';

  @override
  String get nsAchievementUnlocked => '🏆 Osiągnięcie Odblokowane!';

  @override
  String get nsDailyReminderTitle => '🐍 Czas zagrać w Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Ukończ dzienne wyzwanie i wspinaj się w rankingu!';

  @override
  String get mpErrMatchmaking =>
      'Dobieranie graczy nie powiodło się. Spróbuj ponownie.';

  @override
  String get mpErrCreateFailed => 'Nie udało się utworzyć gry';

  @override
  String get mpErrJoinFailed =>
      'Nie udało się dołączyć. Gra może być pełna lub nie istnieć.';

  @override
  String get mpErrReadyFailed => 'Nie udało się zmienić statusu gotowości';

  @override
  String get mpErrStartFailed => 'Nie udało się rozpocząć gry';

  @override
  String get mpErrStartTimeout =>
      'Upłynął limit czasu startu. Spróbuj ponownie.';

  @override
  String get mpErrReconnectFailed =>
      'Nie udało się ponownie połączyć z meczem.';

  @override
  String get mpErrConnectionLost =>
      'Utracono połączenie — nie udało się wznowić meczu.';

  @override
  String get mpErrMatchEndedAway => 'Mecz zakończył się pod twoją nieobecność.';

  @override
  String get mpErrWaitingReady => 'Czekamy, aż wszyscy gracze będą gotowi';

  @override
  String get mpErrOnlyHost => 'Tylko gospodarz może rozpocząć grę';

  @override
  String get mpErrSessionExpired => 'Sesja gry wygasła. Utwórz nową grę';

  @override
  String get mpErrAlreadyStarted => 'Ta gra już się rozpoczęła';

  @override
  String get mpErrNeedTwoPlayers => 'Mecze wymagają dokładnie 2 graczy';

  @override
  String get mpErrSignIn => 'Zaloguj się, aby grać w trybie wieloosobowym';

  @override
  String get mpErrReconnectExpired => 'Czas na ponowne połączenie minął';

  @override
  String get mpErrCheckInternet => 'Utracono połączenie. Sprawdź internet';

  @override
  String get mpErrUnableJoin =>
      'Nie udało się dołączyć do pokoju. Spróbuj ponownie';

  @override
  String get mpErrGeneric => 'Coś poszło nie tak. Spróbuj ponownie';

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
    return '$h godz.';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m min $s s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h godz. $m min';
  }

  @override
  String wqClaimable(Object count) {
    return '$count do odebrania';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins monet, +$xp XP przepustki';
  }

  @override
  String get insPoints10 => '10 punktów';

  @override
  String get insPoints25 => '25 punktów';

  @override
  String get insPoints50 => '50 punktów';

  @override
  String get unRules =>
      '• 3-20 znaków\n• Musi zaczynać się literą\n• Tylko litery, cyfry i podkreślenia';

  @override
  String get dcTitleScoreEasy => 'Wynik Początkującego';

  @override
  String get dcTitleScoreMedium => 'Wprawny Gracz';

  @override
  String get dcTitleScoreHard => 'Mistrz Punktów';

  @override
  String get dcTitleFoodEasy => 'Głodny Wąż';

  @override
  String get dcTitleFoodMedium => 'Tryb Uczty';

  @override
  String get dcTitleFoodHard => 'Nienasycony';

  @override
  String get dcTitleSurvivalEasy => 'Ocalały';

  @override
  String get dcTitleSurvivalMedium => 'Wytrzymałość';

  @override
  String get dcTitleSurvivalHard => 'Nieśmiertelny';

  @override
  String get dcTitleGamesEasy => 'Gracz Okazjonalny';

  @override
  String get dcTitleGamesMedium => 'Oddany';

  @override
  String get dcTitleGamesHard => 'Uzależniony od Węża';

  @override
  String get dcTitleModeEasy => 'Miłośnik Klasyki';

  @override
  String get dcTitleModeMedium => 'Mistrz Zen';

  @override
  String get dcTitleModeHard => 'Demon Prędkości';

  @override
  String dcDescScore(Object target) {
    return 'Zdobądź co najmniej $target punktów w jednej grze';
  }

  @override
  String dcDescFood(Object target) {
    return 'Zjedz dziś $target porcji jedzenia';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Przetrwaj $target sekund w jednej grze';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Zagraj dziś $target gry',
      many: 'Zagraj dziś $target gier',
      few: 'Zagraj dziś $target gry',
      one: 'Zagraj dziś $target grę',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'dodane do twoich monet · graj dalej';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$mode: zagraj $target gry',
      many: '$mode: zagraj $target gier',
      few: '$mode: zagraj $target gry',
      one: '$mode: zagraj $target grę',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Tygodniowa Rozgrzewka';

  @override
  String get wqTitleScoreMedium => 'Wyostrzony Refleks';

  @override
  String get wqTitleScoreHard => 'Mistrz Wyniku';

  @override
  String get wqTitleFoodEasy => 'Tygodniowa Przekąska';

  @override
  String get wqTitleFoodMedium => 'Żarłoczny';

  @override
  String get wqTitleFoodHard => 'Bez Dna';

  @override
  String get wqTitleGamesEasy => 'Pięć na Tydzień';

  @override
  String get wqTitleGamesMedium => 'Wyrobiona Rutyna';

  @override
  String get wqTitleGamesHard => 'Maratończyk';

  @override
  String get wqTitleSurvivalEasy => 'Dwuminutowy Pełzacz';

  @override
  String get wqTitleSurvivalMedium => 'Pięciominutowy Pełzacz';

  @override
  String get wqTitleSurvivalHard => 'Dziesięciominutowy Pełzacz';

  @override
  String get wqTitleTournament => 'Bywalec Turniejów';

  @override
  String get wqTitleDailyEasy => 'Codzienny Wykonawca';

  @override
  String get wqTitleDailyMedium => 'Codzienny Spec';

  @override
  String wqDescScore(Object target) {
    return 'Zdobądź $target w jednej grze';
  }

  @override
  String wqDescFood(Object target) {
    return 'Zjedz $target porcji jedzenia w tym tygodniu';
  }

  @override
  String wqDescGames(Object target) {
    return 'Zagraj $target gier w tym tygodniu';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Przetrwaj $target s w jednej grze';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Zagraj $target gry turniejowej',
      many: 'Zagraj $target gier turniejowych',
      few: 'Zagraj $target gry turniejowe',
      one: 'Zagraj $target grę turniejową',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Ukończ $target dziennych wyzwań w tym tygodniu';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Dzienne Wyzwanie - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Tygodniowe Mistrzostwa - Tydzień $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Miesięczne Grand Prix - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Walcz o najwyższy wynik w dzisiejszym 24-godzinnym wyzwaniu! Najlepsi zdobywają monety i chwałę.';

  @override
  String get tnDescWeekly =>
      'Ostateczne tygodniowe starcie! Rywalizuj z najlepszymi o ogromne nagrody.';

  @override
  String get tnDescMonthly =>
      'Największy turniej miesiąca! Udowodnij, że to ty jesteś prawdziwym mistrzem Snake\'a.';

  @override
  String tnRewardRank(Object rank) {
    return 'Miejsce $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Nagroda w monetach za miejsce $rank';
  }

  @override
  String get achTitleScore1500 => 'Rozpęd';

  @override
  String get achDescScore1500 => 'Zdobądź 1 500 punktów w jednej grze';

  @override
  String get achTitleScore3000 => 'W Natarciu';

  @override
  String get achDescScore3000 => 'Zdobądź 3 000 punktów w jednej grze';

  @override
  String get achTitleScore7500 => 'Nieustępliwy';

  @override
  String get achDescScore7500 => 'Zdobądź 7 500 punktów w jednej grze';

  @override
  String get achTitleScore15000 => 'Łowca Doskonały';

  @override
  String get achDescScore15000 => 'Zdobądź 15 000 punktów w jednej grze';

  @override
  String get achTitleScore35000 => 'Umysł Maszyny';

  @override
  String get achDescScore35000 => 'Zdobądź 35 000 punktów w jednej grze';

  @override
  String get achTitleScore75000 => 'Ponad Śmiertelników';

  @override
  String get achDescScore75000 => 'Zdobądź 75 000 punktów w jednej grze';

  @override
  String get achTitleScore250000 => 'Ćwierć Miliona';

  @override
  String get achDescScore250000 => 'Zdobądź 250 000 punktów w jednej grze';

  @override
  String get achTitleBeyondTime => 'Poza Czasem';

  @override
  String get achDescBeyondTime => 'Przetrwaj 45 minut w jednej grze';

  @override
  String get achTitleHourbound => 'Pełna Godzina';

  @override
  String get achDescHourbound => 'Przetrwaj całą godzinę w jednej grze';

  @override
  String get achTitleSnakeDevotee => 'Oddany Wężowi';

  @override
  String get achDescSnakeDevotee => 'Zagraj 2 500 gier';

  @override
  String get achTitleTenThousandClub => 'Klub Dziesięciu Tysięcy';

  @override
  String get achDescTenThousandClub => 'Zagraj 10 000 gier';

  @override
  String get achTitleZenVeteran => 'Weteran Zen';

  @override
  String get achDescZenVeteran => 'Ukończ 100 gier Zen';

  @override
  String get achTitleSpeedVeteran => 'Weteran Prędkości';

  @override
  String get achDescSpeedVeteran => 'Ukończ 100 gier Wyzwania Prędkości';

  @override
  String get achTitleMultifoodVeteran => 'Weteran MultiJedzenia';

  @override
  String get achDescMultifoodVeteran => 'Ukończ 100 gier MultiJedzenia';

  @override
  String get achTitleTimeattackVeteran => 'Weteran Gry Na Czas';

  @override
  String get achDescTimeattackVeteran => 'Ukończ 100 gier Na Czas';

  @override
  String get achTitleSurvivalVeteran => 'Weteran Przetrwania';

  @override
  String get achDescSurvivalVeteran => 'Ukończ 100 gier Przetrwania';

  @override
  String get achTitlePumInitiate => 'Adept Szaleństwa';

  @override
  String get achDescPumInitiate => 'Ukończ 10 gier Szaleństwa Wzmocnień';

  @override
  String get achTitlePumVeteran => 'Weteran Szaleństwa';

  @override
  String get achDescPumVeteran => 'Ukończ 100 gier Szaleństwa Wzmocnień';

  @override
  String get achTitlePerfectInitiate => 'Purysta';

  @override
  String get achDescPerfectInitiate => 'Ukończ 10 Perfekcyjnych Gier';

  @override
  String get achTitlePerfectVeteran => 'Dyscyplina';

  @override
  String get achDescPerfectVeteran => 'Ukończ 100 Perfekcyjnych Gier';

  @override
  String get achTitleZen10000 => 'Przepełniony Zen';

  @override
  String get achDescZen10000 => 'Zdobądź 10 000 w trybie Zen';

  @override
  String get achTitleSpeed5000 => 'Rozmycie';

  @override
  String get achDescSpeed5000 => 'Zdobądź 5 000 w Wyzwaniu Prędkości';

  @override
  String get achTitleMultifood10000 => 'Bufet Bez Końca';

  @override
  String get achDescMultifood10000 => 'Zdobądź 10 000 w MultiJedzeniu';

  @override
  String get achTitleTimeattack5000 => 'Wyścig z Zegarem';

  @override
  String get achDescTimeattack5000 => 'Zdobądź 5 000 w trybie Na Czas';

  @override
  String get achTitlePum2000 => 'Naładowany';

  @override
  String get achDescPum2000 => 'Zdobądź 2 000 w Szaleństwie Wzmocnień';

  @override
  String get achTitlePerfect1000 => 'Nieskazitelny Bieg';

  @override
  String get achDescPerfect1000 => 'Zdobądź 1 000 w Perfekcyjnej Grze';

  @override
  String get achTitleComboSingularity => 'Osobliwość Combo';

  @override
  String get achDescComboSingularity => 'Zalicz combo 200x w jednej grze';

  @override
  String get achTitleWorldSerpent => 'Wąż Świata';

  @override
  String get achDescWorldSerpent => 'Wyhoduj węża do długości 750';

  @override
  String get achTitleLightspeed => 'Prędkość Światła';

  @override
  String get achDescLightspeed => 'Osiągnij 30. poziom rozgrywki w jednej grze';

  @override
  String get achTitlePowerOverwhelming => 'Przytłaczająca Moc';

  @override
  String get achDescPowerOverwhelming => 'Zbierz łącznie 5 000 wzmocnień';

  @override
  String get achTitleGreedIsGood => 'Chciwość Jest Dobra';

  @override
  String get achDescGreedIsGood => 'Zbierz 25 wzmocnień Mnożnika Punktów';

  @override
  String get achTitleTimeBender => 'Naginacz Czasu';

  @override
  String get achDescTimeBender => 'Zbierz 25 wzmocnień Spowolnienia';

  @override
  String get achTitleGastronome => 'Gastronom';

  @override
  String get achDescGastronome => 'Zjedz łącznie 100 000 porcji jedzenia';

  @override
  String get achTitleLivingLegend => 'Żywa Legenda';

  @override
  String get achDescLivingLegend => 'Zgromadź łącznie 50 000 000 punktów';

  @override
  String get achTitlePerpetualMotion => 'Perpetuum Mobile';

  @override
  String get achDescPerpetualMotion => 'Seria 50 gier (każda 30 s+)';

  @override
  String get achTitleImmaculate => 'Nieskazitelny';

  @override
  String get achDescImmaculate => 'Ukończ 100 perfekcyjnych gier';

  @override
  String get achTitleFortnightFaithful => 'Wierny Dwa Tygodnie';

  @override
  String get achDescFortnightFaithful => 'Graj przez 14 dni z rzędu';

  @override
  String get achTitleSteadySnake => 'Niezawodny Wąż';

  @override
  String get achDescSteadySnake => 'Przetrwaj 30+ sekund w 100 grach';

  @override
  String get achTitleMarathonMonth => 'Duch Maratonu';

  @override
  String get achDescMarathonMonth => 'Przetrwaj 30+ sekund w 1 000 gier';

  @override
  String get achTitleLunchtimeLegend => 'Legenda Pory Obiadu';

  @override
  String get achDescLunchtimeLegend => 'Ukończ grę między 12:00 a 14:00';

  @override
  String get achTitleVersusFirstWin => 'Rywal wstrząśnięty';

  @override
  String get achDescVersusFirstWin => 'Wygraj swój pierwszy mecz Versus';

  @override
  String get achTitleVersusWins10 => 'Stały bywalec pojedynków';

  @override
  String get achDescVersusWins10 => 'Wygraj 10 meczów Versus';

  @override
  String get achTitleVersusWins50 => 'Mistrz areny';

  @override
  String get achDescVersusWins50 => 'Wygraj 50 meczów Versus';

  @override
  String get achTitleVersusHouse5 => 'Gość domu';

  @override
  String get achDescVersusHouse5 => 'Pokonaj 5 razy węża gospodarza';

  @override
  String get achTitleVersusBeatExpert => 'Zasady domu';

  @override
  String get achDescVersusBeatExpert =>
      'Pokonaj węża gospodarza w pełnej formie';

  @override
  String get achTitleVersusHumanWin => 'Godny rywal';

  @override
  String get achDescVersusHumanWin => 'Pokonaj prawdziwego gracza w Versus';

  @override
  String get achTitleVersusBlowout => 'Pogrom';

  @override
  String get achDescVersusBlowout =>
      'Wygraj mecz Versus różnicą 50 punktów lub więcej';

  @override
  String get achTitleCloseCall => 'O włos';

  @override
  String get achDescCloseCall => 'Uniknij zderzenia w ostatniej chwili';

  @override
  String get achTitleCloseCall25 => 'Kocie odruchy';

  @override
  String get achDescCloseCall25 => 'Uniknij 25 zderzeń w ostatniej chwili';

  @override
  String get achTitleCloseCall100 => 'Dziewięć żyć';

  @override
  String get achDescCloseCall100 => 'Uniknij 100 zderzeń w ostatniej chwili';

  @override
  String get achTitleDoubleEscape => 'Podwójna ucieczka';

  @override
  String get achDescDoubleEscape =>
      'Uniknij 2 zderzeń w ostatniej chwili w jednej grze';

  @override
  String get achTitleThemeCollector3 => 'Dekorator wnętrz';

  @override
  String get achDescThemeCollector3 => 'Miej 3 motywy premium';

  @override
  String get achTitleThemeCollector6 => 'Właściciel galerii';

  @override
  String get achDescThemeCollector6 => 'Miej 6 motywów premium';

  @override
  String get achTitleDressedUp => 'Odstawiony';

  @override
  String get achDescDressedUp => 'Ukończ grę ze skórką i smugą';

  @override
  String get achTitleSeasonalStyle => 'Sezonowy styl';

  @override
  String get achDescSeasonalStyle => 'Ukończ grę z motywem czasowym';

  @override
  String get achTitleSeasonTier10 => 'Sezonowy wspinacz';

  @override
  String get achDescSeasonTier10 => 'Osiągnij poziom 10 Sezonu';

  @override
  String get achTitleSeasonTier30 => 'Szczyt sezonu';

  @override
  String get achDescSeasonTier30 => 'Osiągnij poziom 30 Sezonu';

  @override
  String get achTitleQuestSweep => 'Komplet';

  @override
  String get achDescQuestSweep =>
      'Ukończ wszystkie zadania tygodniowe w jednym tygodniu';

  @override
  String get achTitleChristmasRun => 'Śnieżny dzień';

  @override
  String get achDescChristmasRun => 'Ukończ grę w Boże Narodzenie';

  @override
  String get achTitleNewYearRun => 'Nowy początek';

  @override
  String get achDescNewYearRun => 'Ukończ grę w Nowy Rok';

  @override
  String get legalNoticePrefix => 'Grając, akceptujesz nasze ';

  @override
  String get legalNoticeAnd => ' i ';

  @override
  String get dayOneReminderTitle => 'Twój wąż tęskni 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Twój rekord to $score. Pobijesz go?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Szybka gra? Twój pierwszy rekord czeka.';

  @override
  String get rvAteFoodUnknown => '🍎 Zjadł jedzenie';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Zebrał ulepszenie';

  @override
  String get boardTall => 'Wysoka';

  @override
  String get boardTallDesc =>
      'Wypełnia ekran telefonu — więcej miejsca na ruch';

  @override
  String get boardTallPlus => 'Wysoka plus';

  @override
  String get boardTallPlusDesc => 'Większa arena w formacie telefonu';

  @override
  String get mpErrReadyTimeout =>
      'Mecz się nie rozpoczął — nie wszyscy byli gotowi. Dotknij Szukaj meczu, aby spróbować ponownie.';

  @override
  String get mpErrHostDidNotStart =>
      'Gospodarz nie rozpoczął meczu. Dotknij Szukaj meczu, aby spróbować ponownie.';

  @override
  String get mpErrNoResult =>
      'Mecz się zakończył, ale wynik nie dotarł na to urządzenie.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Potwierdzenie · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Czekamy, aż przeciwnik będzie gotowy…';

  @override
  String get gameDirectionalPad => 'Pad kierunkowy';

  @override
  String get gamePauseGame => 'Wstrzymaj grę';

  @override
  String get gameResumeGame => 'Wznów grę';

  @override
  String get gameLeaveMatch => 'Opuść mecz';

  @override
  String get gameSteerUp => 'Skręć w górę';

  @override
  String get gameSteerDown => 'Skręć w dół';

  @override
  String get gameSteerLeft => 'Skręć w lewo';

  @override
  String get gameSteerRight => 'Skręć w prawo';

  @override
  String get mpTurnBlocked => 'Zablokowane';

  @override
  String get insHudPause => 'Przycisk pauzy';

  @override
  String get insHudPauseDesc =>
      'Wstrzymaj lub wznów — prawy górny róg ekranu gry';

  @override
  String get insDpad => 'Pad kierunkowy na ekranie';

  @override
  String get insDpadDesc => 'Cztery przyciski strzałek, po jednym na kierunek';

  @override
  String get insControlsNote =>
      'Wybierz sterowanie i jego rozmiar w Ustawienia → Sterowanie albo w menu pauzy w trakcie gry.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => 'Online 1v1';

  @override
  String get insVersusOnlineDesc =>
      'Klasyczne zasady, dwa węże, jedna plansza, w czasie rzeczywistym';

  @override
  String get insVersusQuick => 'Szybki mecz';

  @override
  String get insVersusQuickDesc => 'Automatycznie znajduje przeciwnika';

  @override
  String get insVersusRoom => 'Prywatny pokój';

  @override
  String get insVersusRoomDesc =>
      'Stwórz pokój i podziel się kodem albo dołącz do znajomego';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Klasyk · Szybki mecz lub zaproś znajomego';

  @override
  String get hwVersusTitle => 'Zagraj z kimś';

  @override
  String get hwVersusMsg =>
      'Versus to klasyczne 1v1 online. Szybki mecz znajdzie przeciwnika albo stwórz prywatny pokój i zaproś znajomego.';

  @override
  String get hwHelpTitle => 'Coś jeszcze?';

  @override
  String get hwHelpMsg =>
      'Ustawienia, a także osiągnięcia, powtórki, turnieje, znajomi i zasady: wszystko pod tym kołem zębatym.';

  @override
  String get insOnPhone => 'Na tym urządzeniu';

  @override
  String get insOnKeyboard => 'Na klawiaturze';

  @override
  String get insSwipe => 'Przesunięcie';

  @override
  String get insSwipeDesc =>
      'Przesuń palcem w dowolnym miejscu ekranu: w górę, w dół, w lewo lub w prawo';

  @override
  String get insFoodNote =>
      'Jedzenie pojawia się losowo. Im rzadsze, tym więcej warte.';

  @override
  String get insGoldenApple => 'Złote jabłko';

  @override
  String get insGoldenAppleDesc => '100 punktów · znika po chwili';

  @override
  String get insDietBerry => 'Lekka jagoda';

  @override
  String get insDietBerryDesc => '5 punktów · skraca cię o 3';

  @override
  String get rvAteGoldenApple => '✨ Złote jabłko!';

  @override
  String get rvAteDietBerry => '🫐 Lekka jagoda: 3 krócej';

  @override
  String get insCombos => 'COMBO';

  @override
  String get insCombosBody =>
      'Jedz dalej, by budować combo: 5 kęsów z rzędu daje ×1,5, 10 – ×2, 20 – ×3. Sześć sekund bez jedzenia je zeruje (nigdy w trybie Tryb Zen).';

  @override
  String get insPowerUps => 'BONUSY';

  @override
  String get insPowerUpsBody =>
      'Od czasu do czasu na planszy pojawia się bonus. Najedź na niego, a zadziała od razu.';

  @override
  String get insModes => 'TRYBY GRY';

  @override
  String get insModesNote =>
      'Wszystkie za darmo. Zmień tryb strzałkami ◀ ▶ na ekranie głównym.';

  @override
  String get settingsSectionYourGame => 'TWOJA GRA';

  @override
  String get settingsStatisticsSubtitle =>
      'Wszystkie twoje rozgrywki, podliczone';

  @override
  String get settingsReplaysSubtitle => 'Obejrzyj zapisane rozgrywki';

  @override
  String get updateAvailableTitle => 'Dostępna aktualizacja';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version jest już w App Store. Zaktualizuj, aby mieć najnowsze funkcje i poprawki.';
  }

  @override
  String get updateRequiredTitle => 'Wymagana aktualizacja';

  @override
  String get updateRequiredBody =>
      'Ta wersja Snake Classic nie jest już wspierana. Zaktualizuj z App Store, aby grać dalej.';

  @override
  String get updateActionUpdate => 'Aktualizuj';

  @override
  String get updateActionLater => 'Później';

  @override
  String get updateOpenStoreFailed => 'Nie udało się otworzyć App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Ta wersja Snake Classic nie jest już wspierana. Zaktualizuj z Google Play, aby grać dalej.';

  @override
  String get updateOpenPlayFailed => 'Nie udało się otworzyć Google Play';

  @override
  String get lbHomeHint => 'WJEDŹ W BLOK. ALBO GO DOTKNIJ. NIE OCENIAMY.';

  @override
  String get lbDailyAllFed => 'NAJEDZONY. WRÓĆ JUTRO.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'TRYB $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'TWÓJ REKORD';

  @override
  String get lbPlay => 'GRAJ';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'VERSUS';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · ranking $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'DZIENNE $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'reset za $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SEZON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dnia do końca',
      many: '$days dni do końca',
      few: '$days dni do końca',
      one: '1 dzień do końca',
    );
    return 'Poziom $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'RANKING';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · w górę';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Rekord: $score';
  }

  @override
  String get lbHomeStore => 'SKLEP';

  @override
  String get lbHomeStoreSub => 'Skórki, motywy, ślady';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'RADA';

  @override
  String get lbTip1 => 'Ściana się nie rusza. Ty tak.';

  @override
  String get lbTip2 => 'Combo gaśnie po 6 sekundach. Gryź dalej.';

  @override
  String get lbTip3 => 'Tryb Zen nie ma ścian. Ale ma ciebie.';

  @override
  String get lbTip4 => 'Gry na łatwym nie trafiają do rankingu. Bez wstydu.';

  @override
  String get lbTip5 => 'Jedzenie bonusowe: 25. Specjalne: 50. Chciwość gratis.';

  @override
  String get lbTip6 => 'Przesuwaj wcześnie. Wąż nie robi nic nagle.';

  @override
  String get lbTip7 =>
      'Perfekcyjna gra: nie wchodź dwa razy na to samo pole. Powodzenia.';

  @override
  String get lbTip8 => 'Gracze Pro odradzają się za darmo. Tak tylko mówię.';

  @override
  String lbSplashStatus(String pct) {
    return 'ROZGRZEWAMY JABŁKA… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · ŻADEN WĄŻ NIE UCIERPIAŁ';
  }

  @override
  String get lbSetupTitle => 'PRZED GRĄ';

  @override
  String get lbSetupSubtitle => 'Wybierz broń. Każdy tryb za darmo. Na zawsze.';

  @override
  String get lbSetupMode => 'TRYB';

  @override
  String lbSetupModesAside(String count) {
    return 'TRYBY: $count · 0 PŁATNYCH';
  }

  @override
  String get lbSetupBoard => 'PLANSZA';

  @override
  String get lbSetupDifficulty => 'TRUDNOŚĆ';

  @override
  String get lbSetupLoadout => 'EKWIPUNEK';

  @override
  String get lbSetupGet => 'KUP';

  @override
  String get lbBoardTall => 'WYSOKA';

  @override
  String get lbModeLineClassic => 'Ściany gryzą.';

  @override
  String get lbModeLineZen => 'Bez ścian. Sam luz.';

  @override
  String get lbModeLineSpeed => 'Szybko. Potem szybciej.';

  @override
  String get lbModeLineMultiFood => 'Bufet otwarty.';

  @override
  String get lbModeLineSurvival => '3 życia. Wydawaj mądrze.';

  @override
  String get lbModeLineTimeAttack => '3 minuty. Zjedz wszystko.';

  @override
  String get lbModeLinePowerUp => 'Wzmocnienia. Mnóstwo.';

  @override
  String get lbModeLinePerfect => 'Nie wchodź dwa razy.';

  @override
  String get lbDiffEasyLine => 'trening · bez rankingu';

  @override
  String get lbDiffNormalLine => 'klasyczne tempo';

  @override
  String get lbDiffHardLine => 'dla szpanerów';

  @override
  String lbComboWarm(String mult) {
    return '×$mult CIEPŁO';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult GORĄCO · JEDZ DALEJ';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult W OGNIU';
  }

  @override
  String get lbComboDecay => 'ZJEDZ COŚ. JUŻ.';

  @override
  String get lbComboBroken => 'combo przerwane. bywa.';

  @override
  String lbLevelUp(String level) {
    return 'POZ. $level · TERAZ SZYBCIEJ';
  }

  @override
  String lbLevelShort(String level) {
    return 'POZ. $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'NIEŚMIERTELNOŚĆ · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'ściany to tylko sugestia';

  @override
  String lbPowerSpeed(String secs) {
    return 'SZYBKOŚĆ · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'trzymaj się';

  @override
  String lbPowerSlow(String secs) {
    return 'SPOWOLNIENIE · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'delektuj się';

  @override
  String lbPowerScore(String secs) {
    return '2× PUNKTY · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNES · ${secs}s';
  }

  @override
  String get lbRewindReady => 'COFNIĘCIE GOTOWE';

  @override
  String perkLevelReached(int level) {
    return 'Poziom $level osiągnięty';
  }

  @override
  String get perkPickTitle => 'WYBIERZ JEDNO';

  @override
  String get perkShield => 'Drugi oddech';

  @override
  String get perkShieldDesc => 'Następne zderzenie cofnie cię o 2 sekundy';

  @override
  String get perkSlow => 'Zwolnij';

  @override
  String get perkSlowDesc => 'Spowolnienie na 20 sekund';

  @override
  String get perkDouble => 'Podwójne punkty';

  @override
  String get perkDoubleDesc => 'Punkty ×2 przez 20 sekund';

  @override
  String get perkMagnetDesc =>
      'Przyciąga pobliskie jedzenie do pyska przez 20 sekund';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name · KONIEC ZA $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SEKUND. PANIKUJ ODPOWIEDZIALNIE.';

  @override
  String lbLifeLost(String left) {
    return '−1 ŻYCIE · ZOSTAŁO: $left';
  }

  @override
  String lbHudLen(String len) {
    return 'DŁ. $len';
  }

  @override
  String get lbScoreLabel => 'WYNIK';

  @override
  String get lbTurnLeft => 'W LEWO';

  @override
  String get lbTurnRight => 'W PRAWO';

  @override
  String get lbSwipeToSteer => 'PRZESUŃ, BY SKRĘCIĆ';

  @override
  String get lbPauseTitle => 'PAUZA';

  @override
  String get lbPauseLine => 'Jabłko poczeka. Chyba.';

  @override
  String get lbResume => 'WZNÓW';

  @override
  String get lbResumeSub => '3 · 2 · 1, I JAZDA';

  @override
  String get lbRestart => 'OD NOWA';

  @override
  String get lbRestartSub => 'ten sam tryb';

  @override
  String get lbPauseSettings => 'USTAWIENIA';

  @override
  String get lbPauseSettingsSub => 'sterowanie · dźwięk';

  @override
  String get lbQuit => 'WYJDŹ DO MENU';

  @override
  String get lbQuitSub => 'tu kończy się gra';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'NA RAZIE · $score PKT · DŁ. $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'BĘC!';

  @override
  String lbCrashWall1(String len) {
    return 'Buziak ze ścianą przy długości $len.';
  }

  @override
  String get lbCrashWall2 => 'Ściana była tu pierwsza.';

  @override
  String get lbCrashWall3 => 'Ściany: niepokonane od zawsze.';

  @override
  String get lbCrashWallScore => 'ŚCIANA: 1 · TY: 0';

  @override
  String get lbCrashSelfTitle => 'AUĆ.';

  @override
  String get lbCrashSelf1 => 'Ugryźć samego siebie? Serio?';

  @override
  String get lbCrashSelf2 => 'Ogon: najwyraźniej pyszny.';

  @override
  String get lbCrashSelf3 => 'Wykryto autoprzekąskę.';

  @override
  String get lbCrashTimeTitle => 'CZAS!';

  @override
  String get lbCrashTime1 => 'Koniec czasu. Jabłka uciekły.';

  @override
  String lbCrashTime2(String food) {
    return 'Trzy minuty. Jabłka: $food. Szacun.';
  }

  @override
  String get lbCrashStepTitle => 'NADEPNIĘTE.';

  @override
  String get lbCrashStep1 =>
      'Wejście na własny ślad. Perfekcyjna gra nie wybacza.';

  @override
  String get lbCrashQuitTitle => 'UCIECZKA.';

  @override
  String get lbCrashQuit1 => 'Gra przerwana przez ciebie. Nic nie widzieliśmy.';

  @override
  String get lbCrashGeneric => 'Koniec gry.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'DRUGA SZANSA?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Zachowaj długość $len i wszystkie punkty: $score.';
  }

  @override
  String get lbReviveWatch => 'REKLAMA · ZA DARMO';

  @override
  String lbRevivePay(String cost) {
    return 'ZAPŁAĆ $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'masz $coins';
  }

  @override
  String get lbReviveDecline => 'NIE, POKAŻ MÓJ WYNIK';

  @override
  String get lbRevivePro => 'ODRODZENIE · GRATIS Z PRO';

  @override
  String get lbReviveProHint =>
      'Gracze Pro odradzają się za darmo. Tak tylko mówię.';

  @override
  String get lbGoBest => 'REKORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'tak blisko. (nie bardzo.)';

  @override
  String get lbGoNewBest => 'NOWY REKORD!';

  @override
  String get lbGoNewBestLine => 'Do oprawienia w ramkę.';

  @override
  String lbGoRun(String run) {
    return 'GRA $run';
  }

  @override
  String get lbGoChartTitle => 'TWOJA GRA, ROZWINIĘTA';

  @override
  String lbGoChartStats(String food, String combo) {
    return 'JEDZENIE: $food · MAKS ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 SŁUPEK = 1 KĘS · WYŻSZY = SMACZNIEJSZY';

  @override
  String get lbGoNoBites =>
      'Zero jedzenia w tej grze. Wykres zaczyna się od pierwszego kęsa.';

  @override
  String get lbAgain => 'JESZCZE RAZ';

  @override
  String get lbGoContinue => 'KONTYNUUJ';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ lub reklama · zachowaj dł. $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratis z Pro · zachowaj dł. $len';
  }

  @override
  String get lbGoRevive => 'WSKRZEŚ';

  @override
  String get lbGoReviveWatchAd => 'OBEJRZYJ REKLAMĘ';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'lub $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'CZAS MINĄŁ';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ ZAROBIONE';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'dzienne gotowe: $ready · +$coins¢ · +$xp PD';
  }

  @override
  String get lbGoNothingToClaim => 'nic do odebrania · graj dalej';

  @override
  String get lbClaim => 'ODBIERZ';

  @override
  String get lbGoDoubleCoins => '2× MONETY · REKLAMA';

  @override
  String get lbGoWatchReplay => 'OBEJRZYJ POWTÓRKĘ';

  @override
  String get lbHome => 'START';

  @override
  String get lbDailyTitle => 'DZIENNE';

  @override
  String get lbDailySubtitle => 'Trzy przekąski dziennie. Zalecenie lekarza.';

  @override
  String lbDailyProgress(String done, String total) {
    return 'UKOŃCZONO $done Z $total';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'seria: $days dnia',
      many: 'seria: $days dni',
      few: 'seria: $days dni',
      one: 'seria: 1 dzień',
    );
    return '$_temp0 · reset za $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'reset za $time';
  }

  @override
  String get lbClaimAll => 'ODBIERZ WSZYSTKO';

  @override
  String get lbClaimAllDouble => 'ODBIERZ WSZYSTKO ×2';

  @override
  String get lbClaimAllDoubleLine => 'jedna krótka reklama, podwójne łupy';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'MISJE TYGODNIOWE · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'duże łupy w niedzielę';

  @override
  String get lbWeeklyTitle => 'TYGODNIOWE';

  @override
  String get lbWeeklySubtitle => 'Większe przekąski. Siedem dni na zjedzenie.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp PD';
  }

  @override
  String lbPlayMode(String mode) {
    return 'GRAJ: $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFEA';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked z $total. Pozostałe ($locked) cię oceniają.';
  }

  @override
  String get lbFilterAll => 'WSZYSTKIE';

  @override
  String lbFilterUnlocked(String count) {
    return 'ODBLOKOWANE $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'ZABLOKOWANE $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return 'UKOŃCZONO $pct% · ODEBRANE: $claimed · CZEKA: $waiting';
  }

  @override
  String get lbClaimed => 'ODEBRANO';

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
      other: 'zostało $days dnia',
      many: 'zostało $days dni',
      few: 'zostały $days dni',
      one: 'został 1 dzień',
    );
    return '$season · $_temp0. Nie marnuj czasu.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · sezon zakończony. Nowy już nadciąga.';
  }

  @override
  String get lbTier => 'POZIOM';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'ŚCIEŻKA PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need PD DO POZIOMU $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'NASTĘPNA · POZIOM $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Jeszcze $n poziomu. Jedz szybciej.',
      many: 'Jeszcze $n poziomów. Jedz szybciej.',
      few: 'Jeszcze $n poziomy. Jedz szybciej.',
      one: 'Jeszcze 1 poziom. Jedz szybciej.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n POZIOMU',
      many: '$n POZIOMÓW',
      few: '$n POZIOMY',
      one: '1 POZIOM',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp PD · REKLAMA';
  }

  @override
  String get lbYouAreHere => 'JESTEŚ TUTAJ';

  @override
  String get lbFree => 'DARMOWA';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'RANKING';

  @override
  String get lbRanksSubtitle => 'Liczy się twoja najlepsza gra. Bez presji.';

  @override
  String get lbTabGlobal => 'ŚWIAT';

  @override
  String get lbTabWeekly => 'TYDZIEŃ';

  @override
  String get lbTabFriends => 'ZNAJOMI';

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
    return '$leader prowadzi o $gap. Wcinaj mocniej.';
  }

  @override
  String get lbRanksLeader => 'Jesteś #1. Wszyscy cię gonią.';

  @override
  String get lbRanksEasyOnly => 'Gry na łatwym się nie liczą. Normalny czeka.';

  @override
  String get lbRanksOffline => 'Ranking wymaga internetu. Twój wąż nie.';

  @override
  String get lbRanksEmpty =>
      'Nikogo tu jeszcze nie ma. Zajmij pierwsze miejsce.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gry',
      many: '$n gier',
      few: '$n gry',
      one: '1 gra',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Twój wąż w liczbach.';

  @override
  String get lbFunFact => 'CIEKAWOSTKA';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies szarlotki',
      many: '$pies szarlotek',
      few: '$pies szarlotki',
      one: '1 szarlotka',
    );
    return 'Zjedzone jabłka: $apples. To jakieś $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '1 minuta',
    );
    return '$_temp0 pełzania. Pij wodę.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups wzmocnienia',
      many: '$powerups wzmocnień',
      few: '$powerups wzmocnienia',
      one: '1 wzmocnienie',
    );
    return 'Zgarnięto $_temp0. Chciwie. Uwielbiamy.';
  }

  @override
  String get lbSynced => 'ZSYNCHRONIZOWANO';

  @override
  String get lbSyncedLine => 'Offline? Graj dalej. Nadrobimy później.';

  @override
  String get lbSyncPending => 'DO SYNCHRONIZACJI';

  @override
  String get lbGuest => 'GRASZ JAKO GOŚĆ';

  @override
  String get lbGuestLine => 'Połącz konto, by zachować tego węża na zawsze.';

  @override
  String lbSignedInWith(String provider) {
    return 'ZALOGOWANO · $provider';
  }

  @override
  String get lbStatBest => 'REKORD';

  @override
  String get lbStatGames => 'GRY';

  @override
  String get lbStatPlayTime => 'CZAS GRY';

  @override
  String get lbStatAverage => 'ŚREDNIA';

  @override
  String get lbStatFood => 'ZJEDZONE';

  @override
  String get lbStatPowerups => 'WZMOCNIENIA';

  @override
  String get lbStats => 'STATYSTYKI';

  @override
  String get lbReplays => 'POWTÓRKI';

  @override
  String get lbFriends => 'ZNAJOMI';

  @override
  String get lbTrophies => 'TROFEA';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'SKLEP';

  @override
  String get lbStoreSubPro => 'Bez reklam. Pełen wypas. Twój wybór.';

  @override
  String get lbStoreSubCoins => 'Monety dla niecierpliwych.';

  @override
  String get lbStoreSubThemes => 'Nowa plansza, te same złe nawyki.';

  @override
  String get lbStoreSubSkins => 'Ten sam wąż. Dużo więcej stylu.';

  @override
  String get lbStoreSubTrails => 'Zostaw ślad.';

  @override
  String get lbStoreSubPowerups => 'Małe oszustwa. W pełni legalne.';

  @override
  String get lbSnakeCoins => 'MONETY SNAKE';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ ZA DARMO';
  }

  @override
  String get lbFreeCoinsLine => 'obejrzyj krótką reklamę';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Bez reklam. Ani jednej. Nigdy.';

  @override
  String get lbProPerkRevive => 'Darmowe odrodzenie w każdej grze';

  @override
  String lbProPerkThemes(String count) {
    return 'Graj we wszystkich malowanych światach ($count)';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Noś dowolną ze skórek ($skins) i śladów ($trails)';
  }

  @override
  String get lbProPerkCoins =>
      'Cele w sklepie z monetami osiągasz dwa razy szybciej';

  @override
  String get lbMonthly => 'MIESIĘCZNIE';

  @override
  String get lbYearly => 'ROCZNIE';

  @override
  String get lbPerMonth => 'miesięcznie';

  @override
  String get lbGoPro => 'WYKUP PRO';

  @override
  String get lbProActive => 'PRO AKTYWNE';

  @override
  String get lbProActiveLine => 'Dzięki, że wspierasz węża.';

  @override
  String get lbStoreFooter =>
      'Ceny pochodzą z twojego sklepu z aplikacjami. Możesz anulować w każdej chwili.';

  @override
  String get lbRestorePurchases => 'PRZYWRÓĆ ZAKUPY';

  @override
  String get lbRestoreAccountHint =>
      'Masz więcej niż jedno konto? Zakupy pozostają na koncie, na którym zostały dokonane. Zaloguj się na to konto, aby je przywrócić.';

  @override
  String get settingsRestoreSubtitle => 'Zaloguj się na konto użyte do zakupu';

  @override
  String get purchaseOtherAccountTitle => 'Kupione na innym koncie';

  @override
  String get purchaseOtherAccountBody =>
      'Ten zakup został dokonany na innym koncie Snake Classic i pozostaje na tym koncie. Jeśli masz więcej niż jedno konto, zaloguj się na to, które zostało użyte do zakupu.';

  @override
  String lbBuyPrice(String price) {
    return 'KUP · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'KUP · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'lub gratis z Pro';

  @override
  String get lbEquipped => 'W UŻYCIU';

  @override
  String get lbEquip => 'UŻYJ';

  @override
  String get lbSkinTagGolden => 'Bogaty. Sławny. Trochę zadufany.';

  @override
  String get lbSkinTagFire => 'Gorący w dotyku.';

  @override
  String get lbSkinTagIce => 'Zachowuje zimną krew.';

  @override
  String get lbSkinTagElectric => 'Porażająco szybki.';

  @override
  String get lbSkinTagRainbow => 'Wszystkie naraz.';

  @override
  String get lbSkinTagNeon => 'Widoczny z kosmosu.';

  @override
  String get lbSkinTagShadow => 'Teraz go widzisz.';

  @override
  String get lbSkinTagGalaxy => 'Mieści w sobie światy.';

  @override
  String get lbSkinTagCrystal => 'Ostrożnie, kruche.';

  @override
  String get lbSkinTagCosmic => 'Energia wielkiego wybuchu.';

  @override
  String get lbSkinTagDragon => 'Prawnie to nie smok.';

  @override
  String get lbSettingsTitle => 'USTAWIENIA';

  @override
  String get lbSettingsSubtitle => 'Dostrój, aż będzie w sam raz.';

  @override
  String get lbControls => 'STEROWANIE';

  @override
  String get lbCtrlSwipe => 'GESTY';

  @override
  String get lbCtrlSwipeSub => 'gdziekolwiek';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 strzałki';

  @override
  String get lbCtrlTurn => 'SKRĘT';

  @override
  String get lbCtrlTurnSub => 'lewo · prawo';

  @override
  String get lbCtrlStick => 'GAŁKA';

  @override
  String get lbCtrlStickSub => 'pływająca';

  @override
  String get lbCtrlTagSwipe => 'Klasyka';

  @override
  String get lbCtrlTagDpad => 'Precyzja';

  @override
  String get lbCtrlTagTurn => 'Na luzie';

  @override
  String get lbCtrlTagStick => 'Ulubiony twórcy';

  @override
  String get gameJoystickHintDetail =>
      'Przesuń w górę, w dół, w lewo lub w prawo';

  @override
  String get lbGameplay => 'ROZGRYWKA';

  @override
  String get lbMode => 'TRYB';

  @override
  String get lbBoard => 'PLANSZA';

  @override
  String get lbDifficulty => 'TRUDNOŚĆ';

  @override
  String get lbCrashReplay => 'POWTÓRKA KOLIZJI';

  @override
  String get lbCrashReplaySub => 'jak długo ci to wypominamy';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'WYSOKIE ODŚWIEŻANIE';

  @override
  String get settingsHighRefreshUnavailable => 'niedostępne na tym ekranie';

  @override
  String get lbTheme => 'MOTYW';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · DARMOWE: $free · PREMIUM: $premium';
  }

  @override
  String get lbSoundFeel => 'DŹWIĘK I DOTYK';

  @override
  String get lbSoundFx => 'EFEKTY';

  @override
  String get lbSoundFxSub => 'chrupiące, jak należy';

  @override
  String get lbMusic => 'MUZYKA';

  @override
  String get lbHaptics => 'WIBRACJE';

  @override
  String get lbHapticsSub => 'krótka wibracja przy każdym kęsie';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'jak po maśle (o ile telefon pozwoli)';

  @override
  String get lbReplayTutorial => 'POWTÓRZ SAMOUCZEK';

  @override
  String get lbPrivacy => 'PRYWATNOŚĆ';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle =>
      'Prawdziwi ludzie. Prawdziwe węże. Prawdziwa kosa.';

  @override
  String get lbWins => 'WYGRANE';

  @override
  String get lbLosses => 'PORAŻKI';

  @override
  String get lbDraws => 'REMISY';

  @override
  String get lbRating => 'RANKING';

  @override
  String get lbQuickMatch => 'SZYBKI MECZ';

  @override
  String get lbQuickMatchLine =>
      '1v1 Klasyczny. Rywala znajdziemy w kilka sekund.';

  @override
  String get lbFindMatch => 'SZUKAJ MECZU';

  @override
  String lbSearching(String secs) {
    return 'WĘSZYMY ZA RYWALEM… ${secs}s';
  }

  @override
  String get lbCancel => 'ANULUJ';

  @override
  String get lbGotCode => 'MASZ KOD?';

  @override
  String get lbGotCodeLine =>
      'Sześć liter. Wielkość nie ma znaczenia. Przyjaźń może mieć.';

  @override
  String get lbCreateRoom => 'UTWÓRZ POKÓJ';

  @override
  String get lbCreateRoomLine => 'Zaproś kumpla. Albo kumpla-wroga.';

  @override
  String get lbHouseSnake =>
      'Nikt odważny online? Po 15 s dołączy nasz domowy wąż. On nie docina.';

  @override
  String get lbTournamentsLive => 'TURNIEJE · NA ŻYWO';

  @override
  String get lbTournamentsLine => 'Brąz gratis · Srebro i Złoto z wejściówką';

  @override
  String get lbRoomTitle => 'POKÓJ';

  @override
  String get lbRoomSubtitle => 'Udostępnij kod. Czekaj nerwowo.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'GRACZE $count/$max';
  }

  @override
  String get lbYou => 'TY';

  @override
  String get lbRival => 'RYWAL';

  @override
  String get lbWaitingYou => 'CZEKA · stuknij GOTOWE, śmiało';

  @override
  String get lbWaiting => 'CZEKA';

  @override
  String get lbReadyThem => 'GOTOWE · groźnie się przeciąga';

  @override
  String get lbReadyYou => 'GOTOWE · nerwy ze stali';

  @override
  String get lbReadyCheck => 'GOTOWOŚĆ';

  @override
  String get lbReady => 'GOTOWE';

  @override
  String get lbLeaveRoom => 'WYJDŹ Z POKOJU';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'NA ŻYWO';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival prowadzi o $gap pkt. Niegrzecznie.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Prowadzisz o $gap. Bez zadzierania nosa.';
  }

  @override
  String get lbMatchTied => 'Idealny remis. Zjedz coś.';

  @override
  String get lbVictory => 'ZWYCIĘSTWO';

  @override
  String lbVictoryLine(String rival) {
    return '$rival uznaje twoją wyższość.';
  }

  @override
  String get lbDefeat => 'PORAŻKA';

  @override
  String lbDefeatLine(String rival) {
    return '$rival wygrywa tym razem.';
  }

  @override
  String get lbDefeatBothCrashed => 'Oba węże się rozbiły. Zdecydował wynik.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival będzie teraz nie do zniesienia.';
  }

  @override
  String get lbDraw => 'REMIS';

  @override
  String get lbDrawLine => 'Idealna równowaga. Rewanż?';

  @override
  String get lbVersusFooterVictory =>
      'Każde zwycięstwo to tytuł, którego trzeba będzie bronić.';

  @override
  String get lbVersusFooterDraw =>
      'Każdy remis to dogrywka, która czeka na swoją kolej.';

  @override
  String get lbVersusFooterDefeat =>
      'Każda porażka to rewanż, który czeka na swoją kolej.';

  @override
  String get lbFinal => 'KONIEC';

  @override
  String get lbMatchOver => 'Koniec meczu.';

  @override
  String get lbLength => 'DŁUGOŚĆ';

  @override
  String get lbSurvived => 'PRZETRWANO';

  @override
  String get lbRematch => 'REWANŻ';

  @override
  String get lbBackToLobby => 'WRÓĆ DO LOBBY';

  @override
  String get lbAdBreak => 'PRZERWA REKLAMOWA';

  @override
  String lbAdBreakLine(String coins) {
    return 'Teraz reklama. Obejrzyj ją całą, a dostaniesz monety: $coins.';
  }

  @override
  String get lbAdBreakLine2 => 'Albo wybierz krótką, bez monet.';

  @override
  String lbAdStartsIn(String secs) {
    return 'START ZA $secs · ALBO WYBIERZ KRÓTKĄ';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ PO ZAKOŃCZENIU';
  }

  @override
  String get lbWatchNow => 'OBEJRZYJ TERAZ';

  @override
  String get lbShortAd => 'KRÓTKA REKLAMA';

  @override
  String get lbAdBackHint => 'Gest wstecz też wybiera krótką reklamę.';

  @override
  String get lbAdStarting => 'REKLAMA SIĘ ZACZYNA…';

  @override
  String get lbNoAdNow => 'Brak reklamy w tej chwili. Spróbuj za moment.';

  @override
  String get lbServerDown =>
      'Nasze serwery zaliczyły bęc. Twój postęp jest bezpieczny na tym telefonie.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · prawdziwi rywale';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nagrody do odebrania',
      many: '$count nagród do odebrania',
      few: '$count nagrody do odebrania',
      one: '1 nagroda do odebrania',
    );
    return 'Poziom $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Zdobywaj PD w każdej grze';

  @override
  String get lbMenuHowToPlay => 'JAK GRAĆ';

  @override
  String get lbMenuTournaments => 'TURNIEJE';

  @override
  String get lbMenuAbout => 'O GRZE';

  @override
  String get lbMenuHowToPlaySub => 'Gesty, tryby, wzmocnienia';

  @override
  String get lbMenuAboutSub => 'wersja, twórcy, regulaminy';

  @override
  String get lbMenuFriendsSub => 'Dodaj rywali, zobacz, kto gra';

  @override
  String get lbMenuTrophiesSub => 'Osiągnięcia do zdobycia';

  @override
  String get lbLoadFailedTitle => 'Nie udało się wczytać';

  @override
  String get lbLoadFailedLine =>
      'Sprawdź połączenie i spróbuj ponownie. Twoje postępy są bezpieczne na tym telefonie.';

  @override
  String get lbSetupLoadoutNone => 'STUKNIJ, BY UZBROIĆ';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'UZBROJONE: $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'UZBROJONE · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Goście mogą grać i zapisywać postęp lokalnie, ale nie mogą dokonywać zakupów. Zaloguj się przez Apple, Google lub e-mail, gdy zechcesz wykupić subskrypcję lub coś kupić.';

  @override
  String get lbGuestNoteNoApple =>
      'Goście mogą grać i zapisywać postęp lokalnie, ale nie mogą dokonywać zakupów. Zaloguj się przez Google lub e-mail, gdy zechcesz wykupić subskrypcję lub coś kupić.';

  @override
  String get lbAuthLegalTitle => 'PRYWATNOŚĆ + WARUNKI';

  @override
  String get lbConsentTitle => 'NOWE WARUNKI';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'ZAPISZ POSTĘP';

  @override
  String get lbUsernameTitle => 'NAZWA GRACZA';

  @override
  String get lbShowPassword => 'Pokaż hasło';

  @override
  String get lbHidePassword => 'Ukryj hasło';

  @override
  String get lbSignedIn => 'ZALOGOWANO';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Każda gra policzona. Nawet te słabe.';

  @override
  String get lbTrendUp => 'W GÓRĘ';

  @override
  String get lbTrendDown => 'W DÓŁ';

  @override
  String get lbTrendFlat => 'STABILNIE';

  @override
  String get lbReplaysSubtitle =>
      'Zapisane na tym urządzeniu. Nigdy nie wysyłane.';

  @override
  String get lbReplayTitle => 'POWTÓRKA';

  @override
  String get lbReplayEnded => 'KONIEC';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUZA';

  @override
  String get lbReplayPrevFrame => 'POPRZEDNIA KLATKA';

  @override
  String get lbReplayNextFrame => 'NASTĘPNA KLATKA';

  @override
  String get lbFriendsSubtitle => 'Węże, które znasz. Rywale do pokonania.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}d ${h}h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'SERIA: $days DNIA',
      many: 'SERIA: $days DNI',
      few: 'SERIA: $days DNI',
      one: 'SERIA: 1 DZIEŃ',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PKT';
  }

  @override
  String get lbRefresh => 'ODŚWIEŻ';

  @override
  String get lbRouteErrorTitle => 'ZGUBIONY TROP';

  @override
  String get lbRouteErrorBody => 'Tego ekranu nie ma w tej wersji gry.';

  @override
  String get lbRouteErrorHome => 'WRÓĆ NA START';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTY I KLAWISZE';

  @override
  String get lbCtrlReferenceSub => 'co robi każdy gest i klawisz';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, zablokowany';
  }

  @override
  String get lbLanguageRow => 'JĘZYK APLIKACJI';

  @override
  String get lbPerYearBestValue => 'rocznie · najlepsza oferta';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'rocznie\n$perMonth/mies.';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PROMOCJA PRO: $percent% TANIEJ';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Do: $date. Plan odnawia się w cenie promocyjnej.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro $percent% taniej';
  }

  @override
  String storeSavePercent(int percent) {
    return 'OSZCZĘDZASZ $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return 'Dni za darmo: $days, potem $price$period. Anuluj przed końcem okresu próbnego, a nic nie zapłacisz.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, odnawia się automatycznie. Anuluj w dowolnej chwili.';
  }

  @override
  String get lbProAlsoIncluded => 'TAKŻE W ZESTAWIE';

  @override
  String get lbFreeTrack => 'DARMOWA ŚCIEŻKA';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Nie marnuj czasu.';
  }

  @override
  String get lbEndsIn => 'KONIEC ZA';

  @override
  String get lbStartsIn => 'START ZA';

  @override
  String get dfTitle => 'Jak ci się gra?';

  @override
  String get dfBody => 'Oceń od 1 do 5. Komentarz jest opcjonalny.';

  @override
  String get dfLow => 'Słabo';

  @override
  String get dfHigh => 'Uwielbiam';

  @override
  String dfRatingOption(int rating) {
    return '$rating z 5';
  }

  @override
  String get dfFixFirst => 'Co poprawić najpierw? (opcjonalnie)';

  @override
  String get dfTooHard => 'Za trudno';

  @override
  String get dfCommentLabel => 'Komentarz (opcjonalnie)';

  @override
  String get dfSend => 'Wyślij';

  @override
  String get dfNotNow => 'Nie teraz';

  @override
  String get dfThanks => 'Dzięki — to bardzo pomaga.';

  @override
  String get lbHomeFreePowerUp => 'WZMOCNIENIE';

  @override
  String get lbHomeFreePowerUpSub => 'za darmo · krótka reklama';

  @override
  String get lbHomePowerUps => 'WZMOCNIENIA';

  @override
  String lbHomePowerUpsSub(String count) {
    return 'gotowe: $count · uzbrój jedno';
  }

  @override
  String get controlsHintSwipe => 'Przesuń, aby skręcić';

  @override
  String get controlsHintButtons => 'Dotknij strzałek, aby skręcić';

  @override
  String get controlsHintTurn => 'Dotknij w lewo lub w prawo, aby skręcić';

  @override
  String get goNextUp => 'DALEJ';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Sezon · poziom $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Jutro · dzień $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Dzisiejszy bonus czeka na ekranie głównym · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Przypomnij mi jutro';

  @override
  String goRemindBody(Object score) {
    return 'Jedno przypomnienie, żeby pobić $score. Nic więcej.';
  }

  @override
  String get goRemindSet => 'Przypomnienie ustawione na jutro';

  @override
  String get settingsSectionMoreGames => 'WIĘCEJ NASZYCH GIER';

  @override
  String get moreGamesTitle => 'WIĘCEJ GIER';

  @override
  String get moreGamesSubtitle => 'Inne gry od twórców Snake Classic.';

  @override
  String get moreGamesMenuSub => 'łamigłówki, biegi, strzelanki';

  @override
  String get moreGamesSpaceShooter =>
      'Kosmiczna strzelanka retro w pikselach, jak na starym telefonie';

  @override
  String get moreGamesSpaceShooterMore =>
      'Zielony ekran, wielkie piksele i boss na końcu każdego poziomu. Steruj klawiaturą numeryczną, joystickiem albo samym palcem.';

  @override
  String get moreGamesOurPick => 'NASZ WYBÓR';

  @override
  String get moreGamesGet => 'POBIERZ ZA DARMO';

  @override
  String get moreGamesOffline => 'Działa offline';

  @override
  String moreGamesLevels(int count) {
    return '$count poziomów';
  }

  @override
  String moreGamesModes(int count) {
    return '$count trybów';
  }

  @override
  String get moreGamesDaily => 'Codziennie nowe wyzwanie';

  @override
  String get moreGamesNoTimers => 'Bez limitu czasu';

  @override
  String get moreGamesSolvable => 'Zawsze do rozwiązania';

  @override
  String get moreGamesWorldRanks => 'Ranking światowy';

  @override
  String get moreGamesSunstone =>
      'Bieg przez świątynię: przesuwaj, skacz, uciekaj jaguarom';

  @override
  String get moreGamesPourfect =>
      'Relaksujące sortowanie kulek, działa offline';

  @override
  String get moreGamesScrewOut =>
      'Spokojna łamigłówka: odkręć śruby, uwolnij płyty';

  @override
  String get moreGamesGridwell =>
      'Logiczne nonogramy: odkryj obrazek z pikseli';

  @override
  String get moreGamesJadewell =>
      'Mahjong pasjans: łącz kafelki, oczyść planszę';

  @override
  String get moreGamesFeatherwell =>
      'Przytulne sortowanie ptaków: każde stadko wzbogaca piosenkę';

  @override
  String get updatePlayOfferBody =>
      'Nowa wersja Snake Classic jest gotowa. Aktualizacja trwa około minuty, a gra sama uruchomi się ponownie po jej zakończeniu.';

  @override
  String get updateActionUpdateNow => 'Aktualizuj teraz';

  @override
  String get ctrlButtonSize => 'Rozmiar przycisków';

  @override
  String get ctrlSizeSmall => 'Mały';

  @override
  String get ctrlSizeNormal => 'Normalny';

  @override
  String get ctrlSizeLarge => 'Duży';

  @override
  String get ctrlSizeExtraLarge => 'Ogromny';

  @override
  String get ctrlSwipeSensitivity => 'Czułość przesunięcia';

  @override
  String get ctrlSensitivityLow => 'Niska';

  @override
  String get ctrlSensitivityNormal => 'Normalna';

  @override
  String get ctrlSensitivityHigh => 'Wysoka';

  @override
  String get ctrlIntroTitle => 'Wybierz sterowanie';

  @override
  String get ctrlIntroBody =>
      'Przesuwanie, krzyżak, przyciski skrętu lub gałka: steruj tak, jak ci wygodnie. Możesz to zmienić w każdej chwili.';

  @override
  String get ctrlIntroTune =>
      'Powiększ przyciski, przesuń krzyżak lub zmień czułość przesunięcia w Ustawienia → Sterowanie albo w menu pauzy.';

  @override
  String get ctrlIntroPlay => 'Graj';

  @override
  String get abTitle => 'O grze';

  @override
  String get abSubtitle => 'Gra i osoba, która ją tworzy.';

  @override
  String get abTheGame => 'Gra';

  @override
  String get abGameStory =>
      'Snake Classic to wąż, z którym dorastałeś, odnowiony na dziś. Jedno dotknięcie i już grasz: 8 trybów, 11 malowanych światów, codziennie nowe wyzwanie i pojedynki 1 na 1 na żywo. Bez bałaganu i pośpiechu. Tylko ty, wąż i następne jabłko.';

  @override
  String get abInside => 'Co w środku';

  @override
  String get abYourStory => 'Twoja historia do tej pory';

  @override
  String get abNoGamesYet =>
      'Twoja historia zaczyna się od pierwszej gry. Śmiało, jabłko czeka.';

  @override
  String get abStatGames => 'Gry';

  @override
  String get abStatBest => 'Rekord';

  @override
  String get abStatFood => 'Zjedzone jabłka';

  @override
  String get abStatTime => 'Czas gry';

  @override
  String abPlayingSince(String date) {
    return 'Grasz od $date';
  }

  @override
  String get abMadeBy => 'Twórca';

  @override
  String get abDevRole => 'Niezależny twórca';

  @override
  String get abDevNote =>
      'Cześć, jestem Pranta. Snake Classic tworzę sam, a każda aktualizacja zaczyna się od tego, co mówią gracze. Jeśli coś jest nie tak albo masz pomysł, chętnie go poznam.';

  @override
  String get abWebsite => 'Strona';

  @override
  String get abFeedback => 'Wyślij opinię';

  @override
  String get abFeedbackSub => 'Pomysły, błędy, cokolwiek';

  @override
  String get abThanks => 'Dziękuję';

  @override
  String get abThanksBody =>
      'Wszystkim, którzy grają, oceniają i piszą: dziękuję. To dzięki wam wąż wciąż rośnie.';

  @override
  String get crChipHowToPlay => 'Jak grać';

  @override
  String get tuTitle => 'Nowy motyw odblokowany';

  @override
  String tuBody(String theme) {
    return '$theme jest Twój przez najbliższe 24 godziny. Wypróbuj go teraz albo wybierz później w Ustawieniach lub w Sklepie.';
  }

  @override
  String get tuTry => 'Wypróbuj';

  @override
  String get tuLater => 'Później';

  @override
  String get storeProOneTime =>
      'Wolisz zapłacić raz? Usuń reklamy to jednorazowy zakup.';

  @override
  String get storeProDownloads => 'Ponad 50 000 pobrań. Dziękujemy!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ w Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return 'KRÓTSZY O $count';
  }

  @override
  String get hintBonus => 'Złote jedzenie: 25 punktów';

  @override
  String get hintSpecial => 'Gwiazda: 50 punktów';

  @override
  String get hintGolden => 'Złote jabłko: 100 punktów!';

  @override
  String get hintBerry => 'Niebieska jagoda: krótszy o 3';

  @override
  String get hintSpeed => 'Szybkość: szybciej i podwójne punkty';

  @override
  String get hintShield => 'Tarcza: przenikasz ściany i siebie';

  @override
  String get hintScore => 'Podwójne punkty za każdy kęs';

  @override
  String get hintSlow => 'Zwolnienie: więcej czasu na skręt';

  @override
  String get hintMagnet => 'Magnes: przyciąga bliskie jedzenie';

  @override
  String get hintRewind => 'Cofnięcie: następna kraksa się cofnie';

  @override
  String lbLevelGift(String level) {
    return 'POZ. $level · WZMOCNIENIE GRATIS';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'SZYBKOŚĆ · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Wskazówka: dotknij planszy po stronie, w którą chcesz skręcić.';

  @override
  String get goTipWall => 'Wskazówka: skręć kilka pól przed ścianą.';

  @override
  String get goTipTail =>
      'Wskazówka: zostaw trochę miejsca między głową a ogonem.';

  @override
  String goTryMode(String mode) {
    return 'ZAGRAJ W $mode';
  }

  @override
  String get pfTitle => 'Powiedz, co jest nie tak';

  @override
  String get pfRowSubtitle => 'Trafia prosto do twórcy gry';

  @override
  String get pfControls => 'Sterowanie';

  @override
  String get pfAds => 'Reklamy';

  @override
  String get pfPerformance => 'Wolno lub z błędami';

  @override
  String get pfOther => 'Coś innego';

  @override
  String get pfMessage => 'Co się stało?';

  @override
  String get pfMessageOptional => 'Co się stało? (opcjonalnie)';

  @override
  String get pfSentWith =>
      'Wysyłane z wersją gry, modelem telefonu i ustawieniami sterowania.';

  @override
  String get pfFailed => 'Nie udało się zapisać. Spróbuj ponownie.';

  @override
  String get ccQuestion => 'Jak ci się steruje?';

  @override
  String get ccGood => 'Dobrze';

  @override
  String get ccNotGreat => 'Nie najlepiej';

  @override
  String get ccPickTitle => 'Znajdź lepsze sterowanie';

  @override
  String get ccPickBody => 'Dotknij, aby zmienić. Zapisuje się od razu.';

  @override
  String get ccPickDone => 'Gotowe';

  @override
  String get raceTitle => 'Pobij swój rekord';

  @override
  String get raceLine =>
      'Goń przezroczystego węża z najlepszej gry. To samo jedzenie, bez wzmocnień.';

  @override
  String get raceSetPace => 'NADAJ TEMPO';

  @override
  String raceAhead(String gap) {
    return '$gap PRZEWAGI';
  }

  @override
  String raceBehind(String gap) {
    return '$gap STRATY';
  }

  @override
  String get raceEven => 'REMIS';

  @override
  String get raceAgain => 'Ścigaj się znowu';

  @override
  String get raceCourse => 'Trasa';

  @override
  String get raceRival => 'Rywal';

  @override
  String get raceRivalBest => 'Twój najlepszy';

  @override
  String get raceRivalLast => 'Ostatni wyścig';

  @override
  String get raceNoRun => 'brak wyścigu';

  @override
  String get raceNewFood => 'Nowy układ jedzenia na tej trasie';

  @override
  String get raceNewFoodConfirm =>
      'To usunie twój rekord na tej trasie. Dotknij ponownie, aby potwierdzić.';

  @override
  String get raceStart => 'Ścigaj się';

  @override
  String get raceTookLead => 'OBEJMUJESZ PROWADZENIE';

  @override
  String get raceRivalDone => 'TU SKOŃCZYŁ SIĘ TWÓJ STARY WYŚCIG';

  @override
  String get raceNewBest => 'NOWY REKORD! GRAJ DALEJ';

  @override
  String raceWonBy(String n) {
    return 'WYGRANA O $n';
  }

  @override
  String raceLostBy(String n) {
    return 'PRZEGRANA O $n';
  }

  @override
  String get raceTied => 'REMIS';

  @override
  String raceStreak(String n) {
    return 'WYGRANE Z RZĘDU: $n';
  }

  @override
  String get raceYou => 'Ty';

  @override
  String get shareAppTitle => 'Udostępnij Snake Classic';

  @override
  String get shareAppSub => 'Wyślij grę znajomym';

  @override
  String get shareAppText => 'Gram w Snake Classic. Pobij mój wynik!';

  @override
  String get shareScoreLabel => 'Udostępnij mój wynik';

  @override
  String shareScoreText(String score) {
    return 'Mój wynik w Snake Classic to $score. Pobijesz go?';
  }

  @override
  String get shareRoomLabel => 'Udostępnij kod pokoju';

  @override
  String shareRoomText(String code) {
    return 'Zagraj ze mną w Snake Classic! Kod mojego pokoju: $code';
  }

  @override
  String get updCheckTitle => 'Sprawdź aktualizacje';

  @override
  String updCheckVersion(String version) {
    return 'Wersja $version';
  }

  @override
  String get updCheckChecking => 'Sprawdzanie…';

  @override
  String get updCheckUpToDate => 'Masz najnowszą wersję';

  @override
  String get updCheckFailed => 'Nie udało się sprawdzić. Spróbuj później.';

  @override
  String get notifBlockedTitle => 'Powiadomienia są wyłączone';

  @override
  String get notifBlockedSub => 'Telefon je blokuje. Dotknij, aby je włączyć.';

  @override
  String get updateFailedTitle => 'Aktualizacja nie została ukończona';

  @override
  String get updateFailedBody =>
      'Twoje postępy są bezpieczne i możesz grać dalej. Spróbuj ponownie albo zaktualizuj w Google Play.';

  @override
  String get updateOpenPlay => 'Otwórz Google Play';

  @override
  String get continueRunTitle => 'Kontynuować grę?';

  @override
  String continueRunBody(String score, String level) {
    return 'Wynik $score, poziom $level. Twój wąż jest dokładnie tam, gdzie był.';
  }

  @override
  String get continueRunNew => 'NOWA GRA';

  @override
  String get mazesTitle => 'Labirynty';

  @override
  String get mazesHow =>
      '20 labiryntów, w każdym 3 życia. Zachowaj wszystkie, a masz 3 gwiazdki.';

  @override
  String mazeName(String n) {
    return 'LABIRYNT $n';
  }

  @override
  String mazeGoal(String n) {
    return 'DO ZJEDZENIA: $n';
  }

  @override
  String get mazeCleared => 'LABIRYNT UKOŃCZONY';

  @override
  String get mazeNext => 'DALEJ';

  @override
  String get mazeAll => 'LABIRYNTY';

  @override
  String mazeStars(String n) {
    return 'Gwiazdki: $n z 3';
  }

  @override
  String get mazeLocked => 'Najpierw ukończ poprzedni labirynt';

  @override
  String get stepTitle => 'Tryb Kroków';

  @override
  String get stepHow =>
      'Wąż rusza się tylko wtedy, gdy ty. Dotrzyj do jabłka, zanim skończą się ruchy.';

  @override
  String get stepStart => 'JEDNO PRZESUNIĘCIE LUB DOTKNIĘCIE = JEDEN RUCH';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n RUCHU',
      many: '$n RUCHÓW',
      few: '$n RUCHY',
      one: '$n RUCH',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'BRAK RUCHÓW';

  @override
  String get stepOutLine => 'Koniec ruchów. Jabłko czekało.';

  @override
  String get stepBoxedTitle => 'UTKNĄŁ';

  @override
  String get stepBoxedLine => 'Wąż z każdej strony. Cały twój.';

  @override
  String get goalsTitle => 'PIERWSZE CELE';

  @override
  String goalEat(int n) {
    return 'Zjedz $n jabłek';
  }

  @override
  String goalScore(int n) {
    return 'Zdobądź $n punktów w jednej grze';
  }

  @override
  String get goalPowerUp => 'Złap wzmocnienie';

  @override
  String goalPlay(int n) {
    return 'Zagraj $n razy';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Jeszcze $n',
      many: 'Jeszcze $n',
      few: 'Jeszcze $n',
      one: 'Ostatni',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cel osiągnięty! Jeszcze $n',
      many: 'Cel osiągnięty! Jeszcze $n',
      few: 'Cel osiągnięty! Jeszcze $n',
      one: 'Cel osiągnięty! Został ostatni',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward =>
      'Ukończ 6 pierwszych celów, a zdobędziesz węża Kiełek';

  @override
  String get goalsAllDone => 'Wszystkie pierwsze cele ukończone';

  @override
  String get goalsEarned => 'Wąż Kiełek jest twój';

  @override
  String get skinSprout => 'Wąż Kiełek';

  @override
  String get skinSproutDesc => 'Młody zielony wąż z dwoma listkami na głowie';

  @override
  String get streakForgiven => 'Jeden opuszczony dzień wybaczamy';

  @override
  String goBestThenMode(String mode) {
    return 'Nowy rekord! Teraz zagraj w $mode';
  }

  @override
  String get practiceTitle => 'SPRÓBUJ TEGO JESZCZE RAZ';

  @override
  String get practiceHow => 'Trening. Tu nic się nie liczy.';

  @override
  String get practiceMadeIt => 'UDAŁO SIĘ';

  @override
  String get practiceAgain => 'JESZCZE RAZ';

  @override
  String get practiceBack => 'WSTECZ';

  @override
  String get dailyBoardTitle => 'Plansza dnia';

  @override
  String get dailyBoardHow =>
      'Ta sama plansza i to samo jedzenie dla wszystkich. Liczy się twoja najlepsza gra.';

  @override
  String get dailyBoardToday => 'Dziś';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gracza',
      many: '$n graczy',
      few: '$n gracze',
      one: '$n gracz',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'NAJLEPIEJ DZIŚ: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rank. z $total';
  }

  @override
  String get dailyBoardSee => 'Zobacz ranking';

  @override
  String get dailyBoardNotPlayed => 'Nie masz tu żadnej gry';

  @override
  String get dailyBoardWaiting =>
      'Twoja najlepsza gra nie została jeszcze wysłana';

  @override
  String get dailyBoardEmpty => 'Nikt nie zagrał na tej planszy';
}
