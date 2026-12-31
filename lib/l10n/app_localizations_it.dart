// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get settingsSectionLanguage => 'LINGUA';

  @override
  String get languageSystemDefault => 'Predefinito di sistema';

  @override
  String get languageSystemDefaultSubtitle => 'Segui la lingua del dispositivo';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get mpOpponent => 'Avversario';

  @override
  String get mpTimeUpDraw => 'Tempo scaduto — perfetta parità!';

  @override
  String get mpTimeUpYouWon => 'Tempo scaduto — avevi il punteggio più alto.';

  @override
  String get mpTimeUpYouLost =>
      'Tempo scaduto — il tuo avversario aveva il punteggio più alto.';

  @override
  String get mpMutualCrashDraw =>
      'Entrambi i serpenti si sono schiantati — pareggio!';

  @override
  String get mpMutualCrashYouWon =>
      'Entrambi i serpenti si sono schiantati — ha deciso il tuo punteggio.';

  @override
  String get mpMutualCrashYouLost =>
      'Entrambi i serpenti si sono schiantati — ha deciso il suo punteggio.';

  @override
  String get mpMatchCancelled => 'La partita è stata annullata.';

  @override
  String get mpLastSnakeStanding =>
      'Il tuo avversario si è schiantato. Ultimo serpente rimasto!';

  @override
  String get mpDeathWall => 'Ti sei schiantato contro il muro.';

  @override
  String get mpDeathSelf => 'Ti sei schiantato contro te stesso.';

  @override
  String get mpDeathOpponent => 'Ti sei schiantato contro il tuo avversario.';

  @override
  String get mpDeathHeadOn => 'Scontro frontale!';

  @override
  String get mpDeathForfeit =>
      'Disconnesso troppo a lungo — partita persa a tavolino.';

  @override
  String get mpBetterLuck => 'Andrà meglio la prossima volta!';

  @override
  String get mpRewardProcessing => 'Ricompense in corso…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count monete',
      one: '+$count moneta',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Uscire dalla partita?';

  @override
  String get mpLeaveGameBody =>
      'La partita continua sul server — uscire significa arrendersi.';

  @override
  String get mpLeave => 'Esci';

  @override
  String get mpReconnecting => 'RICONNESSIONE…';

  @override
  String get mpReconnectingBody => 'La partita è ancora in corso sul server.';

  @override
  String get mpGetReady => 'PREPARATI';

  @override
  String get mpDroppingIntoArena => 'Ti stiamo portando nell\'arena…';

  @override
  String get mpWaitingPlayer => 'In attesa…';

  @override
  String get mpOut => 'FUORI';

  @override
  String get mpLength => 'LUNGHEZZA';

  @override
  String get mpReconnectingInline => 'riconnessione…';

  @override
  String get puSpeedBoost => 'Scatto di Velocità';

  @override
  String get puInvincibility => 'Invincibilità';

  @override
  String get puScoreMultiplier => 'Moltiplicatore Punti';

  @override
  String get puSlowMotion => 'Rallentatore';

  @override
  String get homeNoAdReady =>
      'Nessun annuncio pronto — riprova tra qualche secondo.';

  @override
  String get homeFreeSpeedBoostTitle => 'Scatto di Velocità gratis';

  @override
  String get homeFreeSpeedBoostBody =>
      'Guarda un breve annuncio per aggiungere uno Scatto di Velocità gratis al tuo equipaggiamento. Si attiva 5 secondi dopo l\'inizio della prossima partita.';

  @override
  String get homeNotNow => 'Non ora';

  @override
  String get homeWatchAd => 'Guarda l\'annuncio';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Scatto di Velocità gratis aggiunto al tuo equipaggiamento!';

  @override
  String get homeAdNotFinished =>
      'Annuncio non completato — guardalo per intero per ottenere la ricompensa.';

  @override
  String get homeStartPlaying => 'INIZIA A GIOCARE';

  @override
  String get settingsSectionVisual => 'ASPETTO';

  @override
  String get settingsSectionNotifications => 'NOTIFICHE';

  @override
  String get settingsSectionUserProfile => 'PROFILO UTENTE';

  @override
  String get settingsSectionHelp => 'AIUTO E TUTORIAL';

  @override
  String get settingsSectionLegal => 'NOTE LEGALI';

  @override
  String get settingsSectionPremium => 'FUNZIONI PREMIUM';

  @override
  String get settingsSnapMovement => 'Movimento a scatti';

  @override
  String get settingsSnapMovementSubtitle =>
      'Muoviti cella per cella come nell\'originale. Le curve avvengono all\'istante.';

  @override
  String get gameTurnLeft => 'Svolta a sinistra';

  @override
  String get gameTurnRight => 'Svolta a destra';

  @override
  String get gameTurnControls => 'Pulsanti di svolta';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Spingi per guidare';

  @override
  String get wtControlOptionsTitle => 'Non ti piace scorrere?';

  @override
  String get wtControlOptionsMsg =>
      'Preferisci i pulsanti? Metti in pausa e scegli un D-Pad, due grandi pulsanti di svolta o un joystick fluttuante. Attiva Movimento a scatti se vuoi che ogni curva avvenga all\'istante. Trovi tutto anche in Impostazioni → Controlli.';

  @override
  String get insTurnButtons => 'Pulsanti di svolta';

  @override
  String get insTurnButtonsDesc =>
      'Due grandi pulsanti, uno per angolo: svolta a sinistra, svolta a destra. Mai un\'inversione';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Tocca un punto qualsiasi dell\'area comandi e scorri su, giù, a sinistra o a destra';

  @override
  String get insSnap => 'Movimento a scatti';

  @override
  String get insSnapDesc =>
      'Muoviti cella per cella come nell\'originale, così le curve avvengono all\'istante';

  @override
  String get settingsOnScreenControls => 'Controlli su schermo';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, pulsanti di svolta o joystick — scegli in Disposizione dei pulsanti';

  @override
  String get settingsDPadPosition => 'Posizione del D-Pad';

  @override
  String get settingsDesktopControls => 'Controlli desktop/web';

  @override
  String get settingsArrowKeys => 'Tasti freccia';

  @override
  String get settingsWasdKeys => 'Tasti WASD';

  @override
  String get settingsSpacebar => 'Barra spaziatrice';

  @override
  String get settingsMouseClick => 'Clic del mouse';

  @override
  String get settingsChangeDirection => 'Cambia direzione';

  @override
  String get settingsPauseResume => 'Pausa/Riprendi il gioco';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Controlli touch (se disponibili)';

  @override
  String get settingsTouchControls => 'Controlli touch';

  @override
  String get settingsSwipeGestures => 'Gesti di scorrimento';

  @override
  String get settingsTapScreen => 'Tocca lo schermo';

  @override
  String get settingsSwipeUp => 'Scorri in su ↑';

  @override
  String get settingsSwipeDown => 'Scorri in giù ↓';

  @override
  String get settingsSwipeLeft => 'Scorri a sinistra ←';

  @override
  String get settingsSwipeRight => 'Scorri a destra →';

  @override
  String get settingsMoveSnakeUp => 'Muovi il serpente in su';

  @override
  String get settingsMoveSnakeDown => 'Muovi il serpente in giù';

  @override
  String get settingsMoveSnakeLeft => 'Muovi il serpente a sinistra';

  @override
  String get settingsMoveSnakeRight => 'Muovi il serpente a destra';

  @override
  String get settingsGameModeLocked =>
      'Completa la partita in corso per cambiare modalità';

  @override
  String get settingsEasyNote =>
      'Monete, XP e obiettivi contano anche in Facile — sono in pausa solo record e classifiche.';

  @override
  String get settingsDifficultyLocked =>
      'Termina la partita in corso per cambiare la difficoltà.';

  @override
  String get settingsBoardSizeLocked =>
      'Completa la partita in corso per cambiare la dimensione';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Per quanto tempo mostrare la spiegazione dello schianto';

  @override
  String get settingsScreenShake => 'Vibrazione dello schermo';

  @override
  String get settingsScreenShakeSubtitle =>
      'Scuoti lo schermo per collisioni ed eventi di gioco';

  @override
  String get settingsBrowseThemes => 'SFOGLIA I TEMI';

  @override
  String get settingsSnakeTrail => 'Effetti scia del serpente';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Attiva scie di particelle dietro il serpente';

  @override
  String get settingsSectionDisplay => 'DISPLAY';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'fino a $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Lettura del display…';

  @override
  String get settingsDisplayCurrentCaption =>
      'La frequenza con cui il tuo schermo si aggiorna in questo momento.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Il telefono tiene Snake Classic a $rate Hz. Per andare oltre, imposta la frequenza di aggiornamento dello schermo su Alta nelle impostazioni del display del telefono.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Il risparmio energetico è attivo, quindi il display potrebbe restare alla frequenza standard finché non lo disattivi.';

  @override
  String get settingsDisplayThermalNote =>
      'Il dispositivo è caldo. Potrebbe mantenere una frequenza più bassa per un po’ per raffreddarsi: è normale.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Questo schermo funziona a una sola frequenza di aggiornamento, quindi qui non c’è nulla da sbloccare. Il gioco è già fluido quanto può esserlo su questo dispositivo.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic funziona a 60 Hz, a meno che tu non attivi la frequenza più alta in Audio e vibrazione. Le frequenze più alte sono più fluide e consumano più batteria, e il risparmio energetico del dispositivo ha sempre la precedenza.';

  @override
  String get settingsDisplaySupportedTitle => 'QUESTO DISPLAY';

  @override
  String get settingsNotifDailyReminder => 'Promemoria giornaliero';

  @override
  String get settingsNotifTournament => 'Avvisi dei tornei';

  @override
  String get settingsNotifAchievement => 'Obiettivi sbloccati';

  @override
  String get settingsNotifSocial => 'Aggiornamenti social';

  @override
  String get settingsNotifSpecialEvents => 'Eventi speciali';

  @override
  String get settingsNotSet => 'Non impostato';

  @override
  String get settingsUsername => 'Nome utente';

  @override
  String get settingsGuestAccount => 'Account ospite';

  @override
  String get accountSwitchTitle => 'Accedere a un account esistente?';

  @override
  String get accountSwitchBody =>
      'Se con questo account hai già giocato a Snake Classic, verranno ripristinati i suoi progressi, che diventeranno quelli che conservi. Monete, punteggi e statistiche di questo dispositivo non vengono trasferiti.\n\nPer conservare i progressi di questo dispositivo, usa un account con cui non hai mai giocato.';

  @override
  String get accountSwitchConfirm => 'Accedi comunque';

  @override
  String get settingsAuthenticatedAccount => 'Account autenticato';

  @override
  String get accountNotBackedUpTitle => 'Nessun backup';

  @override
  String get accountNotBackedUpBody =>
      'Questi progressi sono legati a questa installazione. Accedi per recuperarli dopo una reinstallazione o su un nuovo telefono.';

  @override
  String get settingsChangeUsername => 'CAMBIA NOME UTENTE';

  @override
  String get settingsGuestSignInHint =>
      'Accedi per conservare i tuoi progressi e giocare con gli amici';

  @override
  String get settingsUsernameVisibleHint =>
      'Il tuo nome utente è visibile agli amici e nelle classifiche';

  @override
  String get settingsReplayTutorial => 'RIVEDI IL TUTORIAL';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Rivedi il tour iniziale o il tutorial di gioco';

  @override
  String get settingsAboutCredits => 'INFO E CREDITI';

  @override
  String get settingsAboutCreditsSubtitle =>
      'Versione dell\'app, crediti e link';

  @override
  String get settingsRateApp => 'VALUTA SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Ti piace il gioco? Lascia una recensione sull\'App Store';

  @override
  String get settingsRateAppSubtitle =>
      'Ti piace il gioco? Lasciaci una recensione!';

  @override
  String get settingsAdPrivacy => 'PRIVACY E ANNUNCI';

  @override
  String get settingsAdPrivacySubtitle =>
      'Gestisci il consenso agli annunci personalizzati';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Le opzioni sulla privacy degli annunci non sono disponibili al momento.';

  @override
  String get settingsReplayDialogTitle => 'Rivedi il tutorial';

  @override
  String get settingsReplayDialogBody => 'Quale tutorial vuoi rivedere?';

  @override
  String get settingsHomeTour => 'Tour iniziale';

  @override
  String get settingsGameTutorial => 'Tutorial di gioco';

  @override
  String get settingsPrivacyPolicyTitle => 'Informativa sulla privacy';

  @override
  String get settingsPrivacyPolicyButton => 'INFORMATIVA SULLA PRIVACY';

  @override
  String get settingsTermsTitle => 'Termini di utilizzo';

  @override
  String get settingsTermsButton => 'TERMINI DI UTILIZZO';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Il pagamento viene addebitato sul tuo account App Store al momento della conferma dell\'acquisto. L\'abbonamento si rinnova automaticamente allo stesso prezzo e per la stessa durata, salvo disdetta almeno 24 ore prima del termine del periodo in corso. Dopo l\'acquisto puoi gestirlo o disdirlo in qualsiasi momento nelle impostazioni del tuo account.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Il pagamento viene addebitato sul tuo account Google Play al momento della conferma dell\'acquisto. L\'abbonamento si rinnova automaticamente allo stesso prezzo e per la stessa durata, salvo disdetta almeno 24 ore prima del termine del periodo in corso. Dopo l\'acquisto puoi gestirlo o disdirlo in qualsiasi momento nelle impostazioni degli abbonamenti di Google Play.';

  @override
  String get legalTermsEulaLink => 'Termini di utilizzo (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Cambia nome utente';

  @override
  String get settingsCurrentLabel => 'Attuale:';

  @override
  String get settingsUsernameDialogBody =>
      'Scegli un nome utente unico che ti rappresenti nel gioco.';

  @override
  String get settingsEnterNewUsername => 'Inserisci il nuovo nome utente';

  @override
  String get settingsUsernameRules =>
      '• 3-20 caratteri\n• Deve iniziare con una lettera\n• Solo lettere, numeri e trattini bassi';

  @override
  String get settingsUsernameUpdateFailed =>
      'Impossibile aggiornare il nome utente';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nome utente cambiato in \"$name\"';
  }

  @override
  String get settingsUpdate => 'Aggiorna';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Stato premium';

  @override
  String get settingsActiveSubscription => 'Abbonamento attivo';

  @override
  String get settingsUnlockPremium => 'Sblocca le funzioni premium';

  @override
  String settingsRenews(String date) {
    return 'Si rinnova il $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Passa a Pro';

  @override
  String get settingsRestorePurchases => 'Ripristina acquisti';

  @override
  String get settingsPurchaseHistory => 'Cronologia acquisti';

  @override
  String get settingsSnakeCosmetics => 'Stili del serpente';

  @override
  String get settingsBattlePass => 'Pass Battaglia';

  @override
  String settingsTier(int tier) {
    return 'Livello $tier';
  }

  @override
  String get settingsRestoring => 'Ripristino degli acquisti...';

  @override
  String get settingsRestored => 'Acquisti ripristinati con successo!';

  @override
  String get settingsRestoreFailed =>
      'Impossibile ripristinare gli acquisti. Riprova.';

  @override
  String get settingsNoPurchases => 'Nessun acquisto trovato';

  @override
  String get settingsUnknown => 'Sconosciuto';

  @override
  String settingsStatusLine(String status) {
    return 'Stato: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Data: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Acquisto n. $number';
  }

  @override
  String get settingsDataParseError => 'Errore di lettura dei dati';

  @override
  String get settingsClose => 'Chiudi';

  @override
  String get settingsHistoryLoadFailed =>
      'Impossibile caricare la cronologia acquisti';

  @override
  String get settingsUnknownDate => 'Data sconosciuta';

  @override
  String get mpLobbyNoFriends =>
      'Ancora nessun amico — aggiungine dalla schermata Amici!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Invita un amico nella stanza $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Invito inviato a $name!';
  }

  @override
  String get mpLobbyInviteFailed => 'Impossibile inviare l\'invito — riprova';

  @override
  String get mpLobbyOffline => 'Sei offline. Il multiplayer richiede internet.';

  @override
  String get mpLobbyGo => 'VIA!';

  @override
  String get mpLobbyGetReady => 'Preparati!';

  @override
  String get mpLobbyRoomCodeCopied => 'Codice stanza copiato!';

  @override
  String get mpLobbyFinding => 'RICERCA...';

  @override
  String get mpLobbySearching => 'RICERCA GIOCATORI...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giocatori',
      one: '$count giocatore',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Posizione in coda: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'CONNESSIONE PERSA';

  @override
  String get mpLobbyConnectionLostBody =>
      'La connessione è caduta durante la ricerca.\nControlla il Wi-Fi o i dati mobili e riprova.';

  @override
  String get mpLobbyTimedOutTitle => 'ANCORA NESSUNA PARTITA';

  @override
  String get mpLobbyTimedOutBody =>
      'Questa ricerca è durata più del dovuto.\nRiprova — di solito una partita si trova in meno di un minuto.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Connessione persa — in attesa di riconnessione…';

  @override
  String get mpLobbyUnreachableTitle => 'MATCHMAKING NON RAGGIUNGIBILE';

  @override
  String get mpLobbyUnreachableBody =>
      'Non siamo riusciti a contattare il server.\nControlla la connessione e riprova.';

  @override
  String get mpLobbyGoBack => 'INDIETRO';

  @override
  String get mpLobbyTryAgain => 'RIPROVA';

  @override
  String get mpLobbyJoinRoom => 'ENTRA IN STANZA';

  @override
  String get mpLobbyEnterRoomCode => 'Inserisci il codice stanza';

  @override
  String get mpLobbyWaitingForPlayer => 'In attesa di un giocatore...';

  @override
  String get mpLobbyStartGame => 'AVVIA PARTITA';

  @override
  String get mpLobbyWaitingForHost => 'In attesa che l\'host avvii...';

  @override
  String get mpLobbyReadyDone => 'PRONTO!';

  @override
  String get mpModeClassicDesc => 'Battaglia di serpenti tradizionale';

  @override
  String get mpModeSpeedDesc => 'La velocità aumenta col tempo';

  @override
  String get mpModeSurvivalDesc => 'Vince l\'ultimo serpente rimasto';

  @override
  String get mpModePowerUpDesc => 'Power-up ovunque!';

  @override
  String get mpStatusWaiting => 'In attesa';

  @override
  String get mpStatusReady => 'Pronto';

  @override
  String get mpStatusPlaying => 'In gioco';

  @override
  String get mpStatusCrashed => 'Schiantato';

  @override
  String get mpStatusDisconnected => 'Disconnesso';

  @override
  String get goNoAdAvailable =>
      'Nessun annuncio disponibile ora, riprova a breve';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Monete raddoppiate — +$count monete bonus!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count monete bonus per la visione!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Hai riscosso $count monete dalle sfide giornaliere!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'PUNTEGGIO TORNEO INVIATO!';

  @override
  String get goRibbonTournamentFailed =>
      'PUNTEGGIO NON INVIATO — CONTROLLA LA CONNESSIONE';

  @override
  String get goRibbonTournamentSubmitting => 'INVIO PUNTEGGIO TORNEO…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Breve annuncio prima della prossima partita · +$count monete';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Un breve annuncio prima della prossima partita';

  @override
  String get adBreakStarting => 'Annuncio in arrivo…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Monete';

  @override
  String get storeTabThemes => 'Temi';

  @override
  String get storeTabSkins => 'Skin';

  @override
  String get storeTabTrails => 'Scie';

  @override
  String get storeTabPowerUps => 'Power-Up';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'BONUS ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Abbonati prima che finisca il tuo Pro gratuito';

  @override
  String get storeMonthly => 'Mensile';

  @override
  String get storeYearly => 'Annuale';

  @override
  String get storePerMonth => '/mese';

  @override
  String get storePerYear => '/anno';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days giorni di prova gratuita';
  }

  @override
  String get storeStartFreeTrial => 'Inizia la prova gratuita';

  @override
  String storePlanDisplayName(Object title) {
    return 'piano $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Verifica…';

  @override
  String get storeYoureOnFreePro => 'Hai il Pro gratuito!';

  @override
  String get storeFreePro => 'Pro gratuito';

  @override
  String get storeProMonthly => 'Pro Mensile';

  @override
  String get storeKeepPro => 'Mantieni il Pro — Abbonati';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Termina a breve';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Termina tra ${days}g ${hours}h';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Termina tra ${hours}h ${minutes}min';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Termina tra ${minutes}min';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Avvio dell\'acquisto di $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Abbonamento non disponibile. Riprova più tardi.';

  @override
  String get storePurchaseFailed => 'Acquisto non riuscito. Riprova.';

  @override
  String get storePurchasePending =>
      'Pagamento in sospeso. L\'acquisto verrà sbloccato appena lo store lo confermerà.';

  @override
  String get storeBuyCoins => 'Compra Monete Snake';

  @override
  String get storeEarnFreeCoins => 'Guadagna monete gratis';

  @override
  String get storeEarnPlay => 'Gioca una partita';

  @override
  String get storeEarnPlayReward => '5 monete a partita';

  @override
  String get storeEarnDaily => 'Accesso giornaliero';

  @override
  String get storeEarnDailyReward => '10-50 monete al giorno';

  @override
  String get storeEarnAchievements => 'Obiettivi';

  @override
  String get storeEarnAchievementsReward => '25-100 monete';

  @override
  String get storeEarnTournaments => 'Tornei';

  @override
  String get storeEarnTournamentsReward => 'Oltre 100 monete';

  @override
  String get storePopularBadge => 'POPOLARE';

  @override
  String storeBuyItem(Object name) {
    return 'Compra $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Acquistare $coins per $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Compra - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Avvio dell\'acquisto di $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Prodotto non disponibile. Riprova più tardi.';

  @override
  String get storeUnlockedWithPro => 'Sbloccato con il Pro';

  @override
  String get storeIncludedWithPro => 'Incluso in Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Ogni tema qui è tuo con l\'abbonamento.';

  @override
  String get storeProBannerThemesUpsell =>
      'Abbonati a Pro per sbloccare ogni tema — nessun acquisto separato.';

  @override
  String get storeProBannerSkinsOwned =>
      'Ogni skin qui è tua con l\'abbonamento.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Abbonati a Pro per sbloccare ogni skin — nessun acquisto separato.';

  @override
  String get storeProBannerTrailsOwned =>
      'Ogni scia qui è tua con l\'abbonamento.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Abbonati a Pro per sbloccare ogni scia — nessun acquisto separato.';

  @override
  String get storePremiumThemes => 'Temi premium';

  @override
  String get storeFreeThemes => 'Temi gratuiti';

  @override
  String get storeFreeThemesSubtitle =>
      'Sempre disponibili — torna quando vuoi.';

  @override
  String get storeAllThemesBundle => 'Bundle Tutti i Temi';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Tutti i 6 temi premium · risparmia il 33%';

  @override
  String get storeRemoveAdsTitle => 'Rimuovi pubblicità';

  @override
  String get storeRemoveAdsSubtitle =>
      'Acquisto unico · niente banner né annunci a schermo intero. Gli annunci bonus restano facoltativi.';

  @override
  String get storeRemoveAdsOwned => 'PUBBLICITÀ RIMOSSA';

  @override
  String get storePillVerifying => 'VERIFICA';

  @override
  String get storePillOwned => 'TUO';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRATIS';

  @override
  String get storePillActive => 'ATTIVO';

  @override
  String get storePillApply => 'APPLICA';

  @override
  String get storeThemeDescClassic => 'Il look originale';

  @override
  String get storeThemeDescModern => 'Pulito e minimale';

  @override
  String get storeThemeDescNeon => 'Notti al neon luminose';

  @override
  String get storeThemeDescRetro => 'Sala giochi neon anni \'80';

  @override
  String get storeThemeDescSpace => 'Campo stellare cosmico';

  @override
  String get storeThemeDescOcean => 'Blu degli abissi';

  @override
  String get storeThemeDescCyberpunk => 'Ciano elettrico e rosa';

  @override
  String get storeThemeDescForest => 'Giungla smeraldo vivida';

  @override
  String get storeThemeDescDesert => 'Canyon e cactus turchese';

  @override
  String get storeThemeDescCrystal => 'Blu cristallino ghiacciato';

  @override
  String get storeThemeDescMiamiNights =>
      'Neon al tramonto e notti tra le palme';

  @override
  String get promoMiamiTitle => 'NUOVO TEMA';

  @override
  String promoMiamiBody(String date) {
    return 'Il lancio di videogiochi più atteso dell\'anno merita un tramonto. Arriva Notti di Miami: neon, palme e un serpente rosa. Gratis per tutti fino al $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Sicuro? Ora non costa nulla ed è tuo fino al $date. Dopo sarà a pagamento.';
  }

  @override
  String get promoMiamiSureYes => 'Ok, lo provo';

  @override
  String get promoMiamiSureNo => 'No, grazie';

  @override
  String get promoMiamiTry => 'Provalo gratis';

  @override
  String promoSleightherBody(String date) {
    return 'Neve, abeti e lucine sul tabellone. Sleighther è gratis per tutti fino al $date, poi sparisce.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Gratis per tutti fino al $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Sbloccare $name per $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Verifica dell\'acquisto di $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Tema non disponibile. Riprova più tardi.';

  @override
  String get storeItemNotAvailable =>
      'Articolo non disponibile. Riprova più tardi.';

  @override
  String storeEquippedToast(Object name) {
    return '$name equipaggiato';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Sbloccare $name per sempre per $coins monete?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name è tuo! Equipaggiato.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Ti servono altre $coins monete.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Le tue ultime monete si stanno ancora sincronizzando. Riprova tra un attimo.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Quel prezzo è appena cambiato. Controlla il nuovo prezzo e riprova.';

  @override
  String get storeWeeklyPicks => 'Scelti della settimana';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Stessi articoli e stessi prezzi per tutti. Nuovi il $date.';
  }

  @override
  String get storeWeeklySale => 'SCONTO';

  @override
  String get storeCoinLadder => 'Altro con le monete';

  @override
  String coinGoalAffordable(String item) {
    return 'Ora te lo puoi permettere: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ per $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Per comprare con le monete serve una connessione a internet.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Sei offline. Per gli acquisti serve una connessione a internet.';

  @override
  String get storeOfflineUsdNotice =>
      'Sei offline, quindi i prezzi sono in dollari statunitensi e possono differire dal tuo prezzo locale. Per gli acquisti serve una connessione a internet.';

  @override
  String get storeUsdPricesNotice =>
      'I prezzi dello store non si sono caricati, quindi sono in dollari statunitensi e possono differire dal tuo prezzo locale.';

  @override
  String get storePurchaseNeedsConnection =>
      'Impossibile raggiungere lo store ora. Controlla la connessione a internet e riprova.';

  @override
  String get storeCoinCosmeticBusy =>
      'Il negozio è occupato. Non è stato addebitato nulla, riprova.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Questo oggetto non si può comprare con le monete al momento.';

  @override
  String get dbItemSpeedBoost => 'Scatto di Velocità';

  @override
  String get dbItemXpBoost => '2× XP Stagione · 24 h';

  @override
  String get dbItemThemeDay => 'Tema premium · 1 giorno';

  @override
  String get storeTrialStart => 'Prova 1 giorno · 2 annunci';

  @override
  String get storeTrialOneLeft => 'Prova 1 giorno · ancora 1 annuncio';

  @override
  String get storeTrialHalfToast =>
      'Ancora un annuncio ed è tuo per un giorno.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name è tuo per 24 ore!';
  }

  @override
  String get storePreview => 'Anteprima';

  @override
  String get storePreviewTitle => 'Anteprima';

  @override
  String get storePreviewInGame => 'In partita';

  @override
  String get storePreviewHome => 'Home';

  @override
  String get storePreviewNote =>
      'Solo uno sguardo. Non cambia nulla finché non lo compri o lo applichi.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Riprova tra $days g';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Tuo per altre $hours h · compralo per tenerlo';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · ${hours}h rimaste';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Scatto di Velocità gratis aggiunto al tuo inventario!';

  @override
  String get storeWatchAdTitle =>
      'Guarda un annuncio — Scatto di Velocità gratis';

  @override
  String get storeWatchAdReady =>
      'Aggiunge 1 Scatto di Velocità al tuo equipaggiamento';

  @override
  String get storeWatchAdNotReady => 'Nessun annuncio disponibile ora';

  @override
  String get puSpeedBoostDesc =>
      'Serpente più veloce e punti doppi per 9 secondi (niente punti extra nei tornei).';

  @override
  String get puInvincibilityDesc =>
      'Attraversa muri e te stesso per 8 secondi.';

  @override
  String get puScoreMultiplierDesc => 'Punti doppi per 13 secondi.';

  @override
  String get puSlowMotionDesc =>
      'Rallenta il gioco per maggiore precisione (10 secondi).';

  @override
  String get puMagnet => 'Magnete';

  @override
  String get puMagnetDesc =>
      'Attira il cibo vicino fino alla tua bocca (10 secondi).';

  @override
  String get puRewind => 'Riavvolgi';

  @override
  String get puRewindDesc =>
      'Resta con te finché non ti schianti, poi ti riporta indietro di 2 secondi. Una volta per partita.';

  @override
  String get storePowerUpsInfo =>
      'Compra con le monete, poi preparane uno in EQUIPAGGIAMENTO nella schermata Setup prima di giocare — si attiva 5 s dopo l\'inizio.';

  @override
  String get storePowerUps => 'Power-Up';

  @override
  String get storePowerUpBundles => 'Bundle di Power-Up';

  @override
  String get storeBundlesSubtitle =>
      'Sblocca più tipi di power-up con uno sconto.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Monete insufficienti!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Acquistare 1 $name per $cost monete?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Compra - $cost monete';
  }

  @override
  String get storePurchaseFailedRetry => 'Acquisto non riuscito. Riprova.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name aggiunto al tuo equipaggiamento!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count monete';
  }

  @override
  String get storeBuyUpper => 'COMPRA';

  @override
  String get storeNeedCoins => 'SERVONO MONETE';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name sbloccato!';
  }

  @override
  String get modeClassic => 'Classico';

  @override
  String get modeZen => 'Modalità Zen';

  @override
  String get modeSpeedChallenge => 'Sfida di Velocità';

  @override
  String get modeMultiFood => 'Multi-cibo';

  @override
  String get modeSurvival => 'Sopravvivenza';

  @override
  String get modeTimeAttack => 'A tempo';

  @override
  String get modePowerUpMadness => 'Follia Power-Up';

  @override
  String get modePerfectGame => 'Partita Perfetta';

  @override
  String get modeClassicDesc => 'Il classico gioco del serpente con i muri';

  @override
  String get modeZenDesc => 'Niente muri - il serpente attraversa lo schermo';

  @override
  String get modeSpeedChallengeDesc =>
      'La velocità aumenta rapidamente per la sfida massima';

  @override
  String get modeMultiFoodDesc => 'Più cibi compaiono contemporaneamente';

  @override
  String get modeSurvivalDesc =>
      'Sopravvivi il più a lungo possibile con vite limitate';

  @override
  String get modeTimeAttackDesc => 'Totalizza il massimo in un tempo limitato';

  @override
  String get modePowerUpMadnessDesc =>
      'I power-up compaiono molto più spesso — abbraccia il caos';

  @override
  String get modePerfectGameDesc =>
      'Non incrociare mai la tua scia. Un passo su una cella visitata termina la partita.';

  @override
  String get diffEasy => 'Facile';

  @override
  String get diffNormal => 'Normale';

  @override
  String get diffHard => 'Difficile';

  @override
  String get diffEasyDesc =>
      'Un serpente più lento all\'inizio. I punteggi restano fuori dalle classifiche.';

  @override
  String get diffNormalDesc => 'Il ritmo originale di Snake Classic.';

  @override
  String get diffHardDesc => 'Parte veloce e accelera soltanto.';

  @override
  String get themeClassic => 'Classico';

  @override
  String get themeModern => 'Moderno';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retrò';

  @override
  String get themeSpace => 'Spazio';

  @override
  String get themeOcean => 'Oceano';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Foresta';

  @override
  String get themeDesert => 'Deserto';

  @override
  String get themeCrystal => 'Cristallo';

  @override
  String get themeMiamiNights => 'Notti di Miami';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Tema invernale limitato: neve e lucine colorate';

  @override
  String get sleightherNotifTitle => 'È arrivato Sleighther ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Un tema invernale gratuito, solo fino al $date. Tocca per provarlo.';
  }

  @override
  String get dpadLeft => 'Sinistra';

  @override
  String get dpadCenter => 'Centro';

  @override
  String get dpadRight => 'Destra';

  @override
  String get mpModeClassicBattle => 'Battaglia Classica';

  @override
  String get mpModeSpeedRun => 'Corsa Veloce';

  @override
  String get mpModeSurvivalMode => 'Modalità Sopravvivenza';

  @override
  String get mpModePowerUpMadnessName => 'Follia Power-Up';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get pfSigningOut => 'Disconnessione...';

  @override
  String get pfStatistics => 'Statistiche';

  @override
  String get pfReplays => 'Replay';

  @override
  String get pfLoadingStats => 'Caricamento statistiche...';

  @override
  String get pfPowerUps => 'Power-up';

  @override
  String get pfUpgradeTitle => 'Passa a un account Google';

  @override
  String get pfUpgradeSubtitle =>
      'Salva i tuoi progressi e sincronizza tra dispositivi';

  @override
  String get pfBenefitSync => 'Sincronizza i progressi';

  @override
  String get pfBenefitSyncSub => 'tra dispositivi';

  @override
  String get pfBenefitLeaderboards => 'Classifiche globali';

  @override
  String get pfBenefitLeaderboardsSub => 'competi con tutto il mondo';

  @override
  String get pfBenefitSocial => 'Amici e social';

  @override
  String get pfBenefitSocialSub => 'connettiti con gli altri';

  @override
  String get pfSignInGoogle => 'Accedi con Google';

  @override
  String get pfSignInApple => 'Accedi con Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replay salvati',
      one: '$count replay salvato',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Gestione account';

  @override
  String get pfSignOut => 'Esci';

  @override
  String get pfDeleteAccount => 'Elimina account';

  @override
  String get pfDangerZone => 'ZONA PERICOLOSA';

  @override
  String get pfDangerZoneNote =>
      'Elimina per sempre il tuo account e i tuoi progressi. Non si può annullare.';

  @override
  String get pfAppleUpgradeSuccess =>
      'Account aggiornato ad Apple con successo! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Questo ID Apple ha già un account. Esci e accedi con Apple.';

  @override
  String get pfUpgradeFailed =>
      'Aggiornamento dell\'account non riuscito. Riprova.';

  @override
  String get pfUpgradeError =>
      'Si è verificato un errore durante l\'aggiornamento dell\'account.';

  @override
  String get pfGoogleUpgradeSuccess =>
      'Account aggiornato a Google con successo! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Eliminare l\'account?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Questo elimina definitivamente il tuo account e tutto ciò che vi è collegato:\n\n• Record e statistiche\n• Monete e articoli acquistati\n• Temi, skin, scie e power-up\n• Progressi del pass battaglia e delle sfide\n• Voci in classifica e amici\n\nNon può essere annullato. Gli abbonamenti attivi vanno disdetti separatamente nelle impostazioni di $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'store di app del dispositivo';

  @override
  String get pfAccountDeleted =>
      'Il tuo account è stato eliminato definitivamente.';

  @override
  String get pfDeleteFailed =>
      'Impossibile eliminare l\'account. Controlla la connessione e riprova.';

  @override
  String get pfDeleteForever => 'Elimina per sempre';

  @override
  String get pfSignOutBody =>
      'Vuoi davvero uscire?\n\nI tuoi progressi resteranno salvati se hai effettuato l\'accesso con Google.';

  @override
  String get pfSignedOut => 'Disconnessione riuscita 👋';

  @override
  String get stLoading => 'Caricamento statistiche...';

  @override
  String get stPerformanceOverview => 'Panoramica prestazioni';

  @override
  String get stTotalGames => 'Partite totali';

  @override
  String get stWinStreak => 'Serie di vittorie';

  @override
  String get stGameActivity => 'Attività di gioco';

  @override
  String get stLongestGame => 'Partita più lunga';

  @override
  String get stHighestLevel => 'Livello più alto';

  @override
  String get stPerfectGames => 'Partite perfette';

  @override
  String get stFoodPowerUps => 'Cibo e power-up';

  @override
  String get stPowerUpsUsed => 'Power-up usati';

  @override
  String get stFavoriteFood => 'Cibo preferito';

  @override
  String get stFavoritePowerUp => 'Power-up preferito';

  @override
  String get stPerformanceTrends => 'Tendenze delle prestazioni';

  @override
  String get stOverallTrend => 'Tendenza generale';

  @override
  String get stRecentAverage => 'Media recente';

  @override
  String get stBestRecent => 'Migliore recente';

  @override
  String get stConsistency => 'Costanza';

  @override
  String get stPlayPatterns => 'Abitudini di gioco (ultimi 7 giorni)';

  @override
  String get stWeeklyTime => 'Tempo settimanale';

  @override
  String get stMostActiveDay => 'Giorno più attivo';

  @override
  String get stDailyActivity => 'Attività giornaliera';

  @override
  String get stAchievementProgress => 'Progresso obiettivi';

  @override
  String get stResetStatistics => 'AZZERA STATISTICHE';

  @override
  String get stResetTitle => 'Azzerare le statistiche?';

  @override
  String get stResetBody =>
      'Questo eliminerà definitivamente tutte le tue statistiche di gioco. L\'azione non può essere annullata.';

  @override
  String get stReset => 'Azzera';

  @override
  String get stNA => 'N/D';

  @override
  String get stExcellent => 'Eccellente';

  @override
  String get stGood => 'Buono';

  @override
  String get stFair => 'Discreto';

  @override
  String get stPoor => 'Scarso';

  @override
  String get stNone => 'Nessuno';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partite',
      one: '$count partita',
    );
    return 'Progresso (ultime $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent completato';
  }

  @override
  String get stInsights => 'Analisi delle prestazioni';

  @override
  String get stInsightPlayMore =>
      'Gioca più partite per ricevere analisi delle prestazioni!';

  @override
  String get stInsightImproving =>
      'Ottimo lavoro! Le tue prestazioni sono in crescita.';

  @override
  String get stInsightAboveAverage =>
      'Le tue partite recenti sono ben oltre la tua media.';

  @override
  String get stInsightDeclined =>
      'Le tue prestazioni sono calate di recente. Prova ad allenarti di più.';

  @override
  String get stInsightPractice =>
      'Concentrati sull\'evitare le collisioni e pianificare le mosse.';

  @override
  String get stInsightStable =>
      'Le tue prestazioni sono stabili. Sfida te stesso a migliorare!';

  @override
  String get stInsightPotential =>
      'Hai potenziale per grandi punteggi - lavora sulla costanza.';

  @override
  String get stInsightSolid =>
      'Mantieni prestazioni solide nelle partite recenti.';

  @override
  String get frTitle => 'Amici';

  @override
  String get frBlockedUsers => 'Utenti bloccati';

  @override
  String get frSearchHint => 'Cerca per nome o email...';

  @override
  String get frSearching => 'Ricerca...';

  @override
  String get frSearchTitle => 'Cerca amici';

  @override
  String get frSearchSubtitle =>
      'Inserisci un nome o un\'email per trovare amici';

  @override
  String get frNoUsersFound => 'Nessun utente trovato';

  @override
  String get frNoUsersFoundSub => 'Prova con un altro nome o un\'altra email';

  @override
  String get frRequests => 'Richieste';

  @override
  String get frSearch => 'Cerca';

  @override
  String get frNoCacheYet => 'Ancora nessuna cache';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Aggiornato $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · aggiornamento fallito, tocca per riprovare';
  }

  @override
  String get frJustNow => 'proprio ora';

  @override
  String frSecondsAgo(Object count) {
    return '${count}s fa';
  }

  @override
  String frMinutesAgo(Object count) {
    return '${count}min fa';
  }

  @override
  String frHoursAgo(Object count) {
    return '${count}h fa';
  }

  @override
  String frDaysAgo(Object count) {
    return '${count}g fa';
  }

  @override
  String get frLoadingFriends => 'Caricamento amici...';

  @override
  String get frNoFriendsYet => 'Ancora nessun amico';

  @override
  String get frNoFriendsSub => 'Cerca giocatori da aggiungere come amici!';

  @override
  String get frNoRequests => 'Nessuna richiesta di amicizia';

  @override
  String get frNoRequestsSub => 'Le richieste di amicizia appariranno qui';

  @override
  String get frChallengeMenu => 'Sfida a una partita';

  @override
  String get frViewProfile => 'Vedi profilo';

  @override
  String get frRemoveFriend => 'Rimuovi amico';

  @override
  String get frBlockUser => 'Blocca utente';

  @override
  String frReceivedHeader(Object count) {
    return 'Ricevute ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Inviate ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partite',
      one: '$count partita',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Inviata $date';
  }

  @override
  String get frPending => 'In attesa';

  @override
  String get frCancelRequest => 'Annulla richiesta';

  @override
  String get frReject => 'Rifiuta';

  @override
  String get frAccept => 'Accetta';

  @override
  String get frAlreadyFriends => '✓ Amici';

  @override
  String get frAddFriend => 'Aggiungi';

  @override
  String get frSendRequestFailed =>
      'Impossibile inviare la richiesta — controlla la connessione e riprova';

  @override
  String get frAcceptFailed =>
      'Impossibile accettare la richiesta — controlla la connessione e riprova';

  @override
  String get frRejectFailed =>
      'Impossibile rifiutare la richiesta — controlla la connessione e riprova';

  @override
  String get frCancelFailed =>
      'Impossibile annullare la richiesta — controlla la connessione e riprova';

  @override
  String get frBlockFailed =>
      'Impossibile bloccare l\'utente — controlla la connessione e riprova';

  @override
  String get frSignInSocial =>
      'Accedi per aggiungere amici e usare le funzioni social';

  @override
  String get frRequestSent => 'Richiesta di amicizia inviata!';

  @override
  String get frRequestAccepted => 'Richiesta di amicizia accettata!';

  @override
  String get frRequestRejected => 'Richiesta di amicizia rifiutata';

  @override
  String get frRequestCancelled => 'Richiesta di amicizia annullata';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Sfida inviata a $name!';
  }

  @override
  String get frChallengeFailed => 'Impossibile inviare la sfida — riprova';

  @override
  String frBlocked(Object name) {
    return '$name bloccato';
  }

  @override
  String frUnblocked(Object name) {
    return '$name sbloccato';
  }

  @override
  String get frUnblockFailed => 'Impossibile sbloccare — riprova';

  @override
  String frRemoved(Object name) {
    return '$name rimosso dagli amici';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Bloccare $name?';
  }

  @override
  String get frBlockBody =>
      'Verrà rimosso dai tuoi amici e non potrà più inviarti richieste di amicizia o sfide. Non riceverà alcuna notifica.';

  @override
  String get frBlock => 'Blocca';

  @override
  String get frNoBlocked => 'Non hai bloccato nessuno.';

  @override
  String get frUnblock => 'Sblocca';

  @override
  String frHighScoreLine(Object score) {
    return 'Record: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Partite totali: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Livello: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Stato: \"$status\"';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Rimuovere $name dalla tua lista amici?';
  }

  @override
  String get frRemove => 'Rimuovi';

  @override
  String get frLeaderboardSubtitle => 'Competi con i tuoi amici';

  @override
  String get frLoadingLeaderboard => 'Caricamento classifica...';

  @override
  String frRankBadge(Object rank) {
    return 'n. $rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Aggiungi amici per vedere la tua classifica privata!';

  @override
  String get frAddFriends => 'Aggiungi amici';

  @override
  String get tnTitle => 'Tornei';

  @override
  String get tnActive => 'Attivi';

  @override
  String get tnHistory => 'Cronologia';

  @override
  String get tnMyStats => 'Le mie statistiche';

  @override
  String get tnLoading => 'Caricamento tornei...';

  @override
  String get tnNoActive => 'Nessun torneo attivo';

  @override
  String get tnNoActiveSub => 'Torna più tardi per nuovi tornei!';

  @override
  String get tnNoHistory => 'Nessuna cronologia tornei';

  @override
  String get tnNoHistorySub =>
      'Partecipa ai tornei per vedere la tua cronologia!';

  @override
  String get tnNoStats => 'Nessuna statistica tornei';

  @override
  String get tnNoStatsSub => 'Unisciti ai tornei per seguire i tuoi progressi!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max giocatori';
  }

  @override
  String get tnJoined => 'Iscritto';

  @override
  String tnBestScoreChip(Object score) {
    return 'Migliore: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Posizione n. $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ricompense disponibili',
      one: '$count ricompensa disponibile',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Vedi dettagli →';

  @override
  String get tnOverviewCard => 'Panoramica tornei';

  @override
  String get tnWins => 'Vittorie';

  @override
  String get tnTopThree => 'Piazzamenti top 3';

  @override
  String get tnBestScore => 'Miglior punteggio';

  @override
  String get tnDetailedStats => 'Statistiche dettagliate';

  @override
  String get tnTotalAttempts => 'Tentativi totali';

  @override
  String get tnWinRate => 'Percentuale di vittorie';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Prestazione media';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Torneo non trovato';

  @override
  String get tnLoadFailed => 'Impossibile caricare il torneo';

  @override
  String get tnLoadingTournament => 'Caricamento torneo...';

  @override
  String get tnGoBack => 'Indietro';

  @override
  String get tnParticipating => 'Stai partecipando!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Migliore: $score • Tentativi: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Posizione n. $rank';
  }

  @override
  String get tnOverview => 'Panoramica';

  @override
  String get tnLeaderboard => 'Classifica';

  @override
  String get tnRules => 'Regole';

  @override
  String get tnLeaderboardFailed => 'Impossibile caricare la classifica';

  @override
  String get tnCheckConnection => 'Controlla la connessione e riprova.';

  @override
  String get tnNoParticipants => 'Ancora nessun partecipante';

  @override
  String get tnBeFirst => 'Sii il primo a partecipare!';

  @override
  String get tnDescription => 'Descrizione';

  @override
  String get tnRewards => 'Ricompense';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentativi',
      one: '$count tentativo',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Regole del torneo';

  @override
  String get tnScoringSystem => 'Sistema di punteggio';

  @override
  String get tnScoringBody =>
      'Il tuo punteggio più alto durante il periodo del torneo conterà per la classifica finale. Puoi giocare più volte per migliorarlo.';

  @override
  String get tnJoining => 'ISCRIZIONE…';

  @override
  String get tnJoin => 'PARTECIPA AL TORNEO';

  @override
  String get tnPlayNow => 'GIOCA ORA';

  @override
  String get tnProUnlimited => 'Pro · Ingressi illimitati';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Ingressi rimasti: $count';
  }

  @override
  String get tnNoEntries => 'Nessun ingresso — tocca PARTECIPA per comprarne';

  @override
  String tnStarts(Object time) {
    return 'Inizia $time';
  }

  @override
  String get tnRule1 =>
      'Gioca durante il periodo del torneo perché i tuoi punteggi contino';

  @override
  String get tnRule2 =>
      'Puoi giocare più volte - conta solo il punteggio più alto';

  @override
  String get tnRule3 => 'Devi aver effettuato l\'accesso per partecipare';

  @override
  String get tnRule4 =>
      'La classifica finale è determinata alla fine del torneo';

  @override
  String get tnRuleSpeed =>
      'La velocità di gioco aumenta rapidamente ogni 10 punti';

  @override
  String get tnRuleSurvival =>
      'Il punteggio si basa sul tempo di sopravvivenza, non sul cibo';

  @override
  String get tnRuleNoWalls =>
      'Il serpente attraversa i bordi dello schermo invece di urtare i muri';

  @override
  String get tnRulePowerUps => 'I power-up compaiono ogni 5 secondi';

  @override
  String get tnRulePerfect => 'Qualsiasi collisione termina subito la partita';

  @override
  String get tnRuleClassic => 'Valgono le regole classiche del serpente';

  @override
  String get tnJoinSuccess => 'Iscrizione al torneo riuscita!';

  @override
  String get tnJoinFailed => 'Impossibile iscriversi al torneo';

  @override
  String get tnJoinError => 'Errore durante l\'iscrizione al torneo';

  @override
  String get tnTierBronze => 'Bronzo';

  @override
  String get tnTierSilver => 'Argento';

  @override
  String get tnTierGold => 'Oro';

  @override
  String get tnEntryRequired => 'Ingresso richiesto';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Ti serve un ingresso $tier per partecipare a questo torneo.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Ingressi $tier attuali: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Gli abbonati Pro hanno accesso illimitato ai tornei.';

  @override
  String get tnFreeBronzeAdded => '🎉 Ingresso Bronzo gratuito aggiunto!';

  @override
  String get tnFreeEntryAd => 'Ingresso gratuito (annuncio)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Compra ingresso $tier - $price';
  }

  @override
  String get acLocked => 'Bloccati';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% completato';
  }

  @override
  String get acEmpty => 'Nessun obiettivo qui';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Recenti';

  @override
  String get rpBest => 'Migliori';

  @override
  String get rpCrashes => 'Schianti';

  @override
  String get rpLoading => 'Caricamento replay...';

  @override
  String get rpNoRecent => 'Nessun replay recente';

  @override
  String get rpNoBest => 'Nessun replay da record';

  @override
  String get rpNoCrashes => 'Nessun replay di schianti';

  @override
  String get rpEmptySub => 'Gioca qualche partita per generare replay!';

  @override
  String get rpScore => 'Punteggio';

  @override
  String get rpDuration => 'Durata';

  @override
  String get rpFood => 'Cibo';

  @override
  String get rpFrames => 'Fotogrammi';

  @override
  String get rpMaxLength => 'Lunghezza max';

  @override
  String get rpWatch => 'Guarda';

  @override
  String get rpYesterday => 'Ieri';

  @override
  String get rpDeleteTitle => 'Eliminare il replay';

  @override
  String rpDeleteBody(Object date) {
    return 'Eliminare il replay del $date?';
  }

  @override
  String get rpDelete => 'Elimina';

  @override
  String get rpDeleted => 'Replay eliminato';

  @override
  String get rpDeleteFailed => 'Impossibile eliminare il replay';

  @override
  String get lbWeeklySub =>
      'In base al tuo miglior punteggio della settimana (si azzera domenica)';

  @override
  String get lbLoadingGlobal => 'Caricamento classifica globale...';

  @override
  String get lbLoadingWeekly => 'Caricamento classifica settimanale...';

  @override
  String get lbNoScores => 'Ancora nessun punteggio';

  @override
  String get lbNoWeekly => 'Nessun punteggio questa settimana';

  @override
  String get lbPlayThisWeek => 'Gioca questa settimana per comparire qui!';

  @override
  String get lbAnonymous => 'Anonimo';

  @override
  String get lbPts => 'pt';

  @override
  String bpClaimedToast(Object name) {
    return '$name riscosso!';
  }

  @override
  String get bpLoading => 'Caricamento pass battaglia...';

  @override
  String get bpXpEarned => '+50 XP del Pass Battaglia!';

  @override
  String bpHoursLeft(Object hours) {
    return '${hours}h rimaste';
  }

  @override
  String get bpSeasonCompleteUpper => 'STAGIONE COMPLETATA';

  @override
  String get bpSeasonCosmicSerpent => 'Stagione del Serpente Cosmico';

  @override
  String get bpUnlockedEverything =>
      'Hai sbloccato ogni livello di questa stagione.';

  @override
  String bpTierN(Object tier) {
    return 'Livello $tier';
  }

  @override
  String get bpUnlockWithPro => 'SBLOCCA CON PRO';

  @override
  String get bpAvailableNow => 'DISPONIBILE ORA';

  @override
  String bpTierAbbrev(Object tier) {
    return 'L$tier';
  }

  @override
  String get bpClaim => 'RISCUOTI';

  @override
  String get bpPremiumWaiting => 'Ricompense premium in attesa';

  @override
  String get bpSubscribeToClaim => 'Abbonati a Pro per riscuoterle.';

  @override
  String get bpHideTiers => 'Nascondi livelli';

  @override
  String bpViewAllTiers(Object count) {
    return 'Vedi tutti i $count livelli';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'LIVELLO $tier';
  }

  @override
  String get bpUnlocked => 'Sbloccato';

  @override
  String bpReachTier(Object tier) {
    return 'Raggiungi il livello $tier per sbloccare';
  }

  @override
  String get bpBetweenSeasons => 'Tra una stagione e l\'altra';

  @override
  String get bpNoSeasonBody =>
      'Nessun Pass Battaglia in corso — la prossima stagione inizierà automaticamente. Torna presto.';

  @override
  String get bpCheckNewSeason => 'Controlla nuova stagione';

  @override
  String get pbActiveSub => 'Hai accesso a tutte le funzioni premium';

  @override
  String get pbYourPlan => 'Il tuo piano';

  @override
  String get pbPlanMonthly => 'Mensile';

  @override
  String get pbPlanYearly => 'Annuale';

  @override
  String pbRenewsOn(Object date) {
    return 'Si rinnova il $date';
  }

  @override
  String get pbSwitchToYearly => 'Passa all\'annuale';

  @override
  String get pbSwitchToMonthly => 'Passa al mensile';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Parte oggi. Il resto del mese viene accreditato, e un anno costa meno di 12 mesi.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Parte alla fine dell\'anno già pagato. Oggi non viene addebitato nulla.';

  @override
  String get pbManageSubscription => 'Gestisci abbonamento';

  @override
  String get pbManageBlurb => 'Annulla o aggiorna il pagamento nello store';

  @override
  String get pbSwitchedToYearly => 'Passato all\'annuale';

  @override
  String get pbSwitchedToMonthly =>
      'Il mensile inizierà alla fine di questo periodo';

  @override
  String get pbAllUnlocked => 'Tutto questo è tuo';

  @override
  String get pbFeatLucky => 'Fortunato — più cibi speciali';

  @override
  String get pbFeatLuckyDesc =>
      '+50% di probabilità che compaia il raro cibo speciale da 50 punti in ogni partita';

  @override
  String get pbFeatPowerUps => 'Più power-up in gioco';

  @override
  String get pbFeatPowerUpsDesc =>
      '+30% di frequenza dei power-up sulla tavola';

  @override
  String get pbFeatTournament => 'Tornei';

  @override
  String get pbFeatTournamentDesc =>
      'Entra gratis in ogni torneo finché sei Pro, più un ingresso Bronzo, Argento e Oro a ogni periodo di fatturazione — tuoi per sempre';

  @override
  String get pbNotAvailable => 'Abbonamento premium non disponibile';

  @override
  String get eaTitleSignIn => 'Accesso con email';

  @override
  String get eaExplainer =>
      'Aggiungi email e password al tuo account per acquistare, ripristinare dopo la reinstallazione e accedere da qualsiasi dispositivo.';

  @override
  String get eaLinkExisting => 'Collega esistente';

  @override
  String get eaSignIn => 'Accedi';

  @override
  String get eaCreateAccount => 'Crea account';

  @override
  String get eaForgotPassword => 'Password dimenticata?';

  @override
  String get eaLinkToExisting => 'Collega ad account esistente';

  @override
  String get eaMinChars => 'Almeno 8 caratteri';

  @override
  String eaMinCharsN(Object count) {
    return 'Almeno $count caratteri';
  }

  @override
  String get eaCreateAndLink => 'Crea e collega account';

  @override
  String get eaEmail => 'Email';

  @override
  String get eaEmailRequired => 'L\'email è obbligatoria';

  @override
  String get eaEmailInvalid => 'Inserisci un\'email valida';

  @override
  String get eaPassword => 'Password';

  @override
  String get eaPasswordRequired => 'La password è obbligatoria';

  @override
  String get eaForgotFirst =>
      'Inserisci prima la tua email sopra, poi tocca Password dimenticata.';

  @override
  String eaResetSent(Object email) {
    return 'Email di reimpostazione inviata a $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Questo indirizzo email non è valido.';

  @override
  String get eaErrDisabled => 'Questo account è stato disabilitato.';

  @override
  String get eaErrNoAccount => 'Nessun account trovato con questa email.';

  @override
  String get eaErrWrongCreds => 'Email o password errata.';

  @override
  String get eaErrEmailInUse =>
      'Esiste già un account con questa email. Prova ad accedere.';

  @override
  String get eaErrWeakPassword =>
      'La password è troppo debole. Usa almeno 8 caratteri.';

  @override
  String get eaErrNotEnabled =>
      'L\'accesso con email/password non è abilitato. Contatta l\'assistenza.';

  @override
  String get eaErrTooMany =>
      'Troppi tentativi. Attendi qualche minuto e riprova.';

  @override
  String get eaErrNetwork => 'Errore di rete. Controlla la connessione.';

  @override
  String get eaErrAlreadyLinked =>
      'Questo account è già collegato a email/password.';

  @override
  String get eaErrRecentLogin =>
      'Per sicurezza, accedi di nuovo prima di collegare.';

  @override
  String get eaErrGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get faChooseHow => 'Scegli come vuoi giocare:';

  @override
  String get faSigningIn => 'Accesso in corso...';

  @override
  String get faSignInEmail => 'Accedi con email';

  @override
  String get faContinueGuest => 'Continua come ospite';

  @override
  String get faReviewNote =>
      'Leggi la nostra Informativa sulla privacy e i Termini di utilizzo prima di continuare';

  @override
  String get faAgreeCheckbox =>
      'Ho letto e accetto l\'Informativa sulla privacy e i Termini di utilizzo';

  @override
  String get faContinueToSignIn => 'Continua all\'accesso';

  @override
  String get faAppleFailed => 'Accesso con Apple non riuscito. Riprova.';

  @override
  String get faGoogleFailed => 'Accesso con Google non riuscito. Riprova.';

  @override
  String get faUnexpected => 'Si è verificato un errore imprevisto. Riprova.';

  @override
  String get faGuestFailed => 'Impossibile continuare come ospite. Riprova.';

  @override
  String get ldInitializing => 'Avvio di Snake Classic...';

  @override
  String get ldStepCore => 'Avvio dei sistemi principali...';

  @override
  String get ldStepProfile => 'Creazione del tuo profilo giocatore...';

  @override
  String get ldStepPrefs => 'Caricamento delle tue preferenze...';

  @override
  String get ldStepCloud => 'Sincronizzazione con il cloud...';

  @override
  String get ldStepGameData => 'Caricamento dei dati di gioco...';

  @override
  String get ldStepAudio => 'Configurazione del sistema audio...';

  @override
  String get ldStepAds => 'Preparazione delle ricompense...';

  @override
  String get ldStepSetup => 'Verifica dello stato di configurazione...';

  @override
  String get ldWelcome => 'Benvenuto!';

  @override
  String get ldReady => 'Pronto a giocare!';

  @override
  String ldInitFailed(Object error) {
    return 'Avvio non riuscito: $error';
  }

  @override
  String get ldRetrying => 'Nuovo tentativo di avvio...';

  @override
  String get ldInitFailedUpper => 'AVVIO NON RIUSCITO';

  @override
  String get ldRetryUpper => 'RIPROVA';

  @override
  String get pgPreparing => 'PREPARAZIONE ARENA';

  @override
  String get pgTournamentMode => 'MODALITÀ TORNEO';

  @override
  String get pgDPadControls => 'Controlli D-Pad';

  @override
  String get pgSwipeControls => 'Controlli a scorrimento';

  @override
  String get pgLevel => 'LIVELLO';

  @override
  String get pgBest => 'RECORD';

  @override
  String get pgGames => 'PARTITE';

  @override
  String get pgTapToStart => 'TOCCA OVUNQUE PER INIZIARE';

  @override
  String get wtWelcomeTitle => 'Benvenuto nel gioco!';

  @override
  String get wtWelcomeMsg =>
      'Impariamo a giocare a Snake Classic. Questo breve tutorial ti mostrerà le basi.';

  @override
  String get wtHudTitle => 'Info di gioco';

  @override
  String get wtHudMsg =>
      'La barra in alto mostra punteggio, livello e record. Segui i tuoi progressi mentre giochi!';

  @override
  String get wtControlsTitle => 'Direzione';

  @override
  String get wtControlsMsg =>
      'Cambia direzione scorrendo sul tabellone, con un D-Pad, pulsanti di svolta o joystick su schermo, oppure con le frecce. Scegli il tuo stile in Impostazioni → Controlli o dal menu di pausa.';

  @override
  String get wtPracticeRightTitle => 'Provaci — gira a DESTRA';

  @override
  String get wtPracticeRightMsg =>
      'Gira a destra per continuare. Scorrimento, pad direzionale o frecce: vanno tutti bene.';

  @override
  String get wtPracticeUpTitle => 'Bene — ora gira in ALTO';

  @override
  String get wtPracticeUpMsg => 'Gira in alto per continuare.';

  @override
  String get wtFoodTitle => 'Mangia per crescere';

  @override
  String get wtFoodMsg =>
      'Guida il serpente a mangiare il cibo sulla tavola. Ogni cibo lo allunga!';

  @override
  String get wtComboTitle => 'Costruisci una combo';

  @override
  String get wtComboMsg =>
      'Mangia senza morire per costruire una combo. A 5 morsi ottieni 1,5×, a 10 ottieni 2×, a 20 ottieni 3×. Il chip di fuoco vicino al punteggio si scalda e pulsa mentre sali.';

  @override
  String get wtPowerUpsTitle => 'Power-up';

  @override
  String get wtPowerUpsMsg =>
      'Ogni tanto compaiono icone scintillanti — mangiane una per attivarla. L\'anello attorno all\'icona si svuota mentre l\'effetto finisce, e il timer si congela in pausa.';

  @override
  String get wtWallsTitle => 'Evita i muri!';

  @override
  String get wtWallsMsg =>
      'Non toccare i bordi della tavola - schiantarsi contro un muro significa game over!';

  @override
  String get wtSelfTitle => 'Non colpirti da solo!';

  @override
  String get wtSelfMsg =>
      'Quando il serpente si allunga, attento a non urtare il tuo stesso corpo!';

  @override
  String get wtPauseTitle => 'Pausa quando vuoi';

  @override
  String get wtPauseMsg =>
      'Tocca l\'icona di pausa per fermare la partita. Da lì puoi riprendere, ricominciare, aprire la Guida al gioco, rivedere questo tutorial, cambiare controlli o attivare il Movimento a scatti.';

  @override
  String get wtReadyTitle => 'Sei pronto!';

  @override
  String get wtReadyMsg =>
      'Buona fortuna! Apri la Guida dal menu pausa quando vuoi per leggere di combo, power-up, modalità e segnali di schianto. Guarda il tuo Profilo per vedere gli obiettivi sbloccarsi.';

  @override
  String get wtStartPlaying => 'Inizia a giocare!';

  @override
  String get wtSkipTutorial => 'Salta il tutorial';

  @override
  String get wtSwipeRightUpper => 'GIRA A DESTRA';

  @override
  String get wtSwipeLeftUpper => 'GIRA A SINISTRA';

  @override
  String get wtSwipeUpUpper => 'GIRA IN ALTO';

  @override
  String get wtSwipeDownUpper => 'GIRA IN BASSO';

  @override
  String get wtSwipeAnywhereScreen => 'Scorrimento, pad direzionale o frecce';

  @override
  String get wtSwipeAnywhere => 'Tocca a te!';

  @override
  String get wtGotIt => 'Capito!';

  @override
  String get wtNext => 'Avanti';

  @override
  String get wtSkip => 'Salta';

  @override
  String get wtWaiting => 'In attesa...';

  @override
  String get hwDailyTitle => 'Sfide giornaliere';

  @override
  String get hwDailyMsg =>
      'Completa le sfide giornaliere per monete e ricompense bonus. Sfide nuove ogni giorno!';

  @override
  String get hudTournamentBadge => 'TORNEO';

  @override
  String get poStore => 'Negozio';

  @override
  String get poSnapOn => 'SCATTI: SÌ';

  @override
  String get poSnapOff => 'SCATTI: NO';

  @override
  String get updateReadyTitle => 'Aggiornamento pronto';

  @override
  String get updateReadyRestart => 'Riavvia';

  @override
  String get poUpdateReady => 'RIAVVIA PER AGGIORNARE';

  @override
  String get poHowToPlay => 'COME GIOCARE';

  @override
  String get poGameGuide => 'GUIDA AL GIOCO';

  @override
  String get dcTitle => 'Sfide giornaliere';

  @override
  String get dcNoChallenges => 'Nessuna sfida disponibile';

  @override
  String get dcAllComplete => 'Tutto completato!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'Il classico gioco del serpente, reinventato.';

  @override
  String get crChipModes => 'Modalità';

  @override
  String get crChipAchievements => 'Obiettivi';

  @override
  String get crChipDaily => 'Giornaliero';

  @override
  String get crChipLeaderboards => 'Classifiche';

  @override
  String get crChipCosmetics => 'Cosmetici';

  @override
  String get crCraftedBy => 'Creato da';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Tutti i diritti riservati';
  }

  @override
  String get gbSpeedNormal => 'Normale';

  @override
  String get gbSpeedFast => 'Veloce';

  @override
  String get gbSpeedFaster => 'Più veloce';

  @override
  String get gbSpeedBlazing => 'Rovente';

  @override
  String get gbSpeedInsane => 'Folle';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Lunghezza';

  @override
  String get gbSpeed => 'Velocità';

  @override
  String get rarityCommon => 'Comune';

  @override
  String get rarityRare => 'Raro';

  @override
  String get rarityEpic => 'Epico';

  @override
  String get rarityLegendary => 'Leggendario';

  @override
  String get rarityDiamond => 'Diamante';

  @override
  String get achTitleFirstBite => 'Primo Morso';

  @override
  String get achDescFirstBite => 'Segna il tuo primo punto';

  @override
  String get achTitleGettingStarted => 'Primi Passi';

  @override
  String get achDescGettingStarted => 'Segna 100 punti';

  @override
  String get achTitleHighScorer => 'Buon Marcatore';

  @override
  String get achDescHighScorer => 'Segna 500 punti in una sola partita';

  @override
  String get achTitleMasterScorer => 'Maestro dei Punti';

  @override
  String get achDescMasterScorer => 'Segna 1000 punti in una sola partita';

  @override
  String get achTitleLegendaryScorer => 'Marcatore Leggendario';

  @override
  String get achDescLegendaryScorer => 'Segna 2000 punti in una sola partita';

  @override
  String get achTitleFirstGame => 'Prima Partita';

  @override
  String get achDescFirstGame => 'Gioca la tua prima partita';

  @override
  String get achTitleRegularPlayer => 'Giocatore Abituale';

  @override
  String get achDescRegularPlayer => 'Gioca 10 partite';

  @override
  String get achTitleDedicatedPlayer => 'Giocatore Devoto';

  @override
  String get achDescDedicatedPlayer => 'Gioca 50 partite';

  @override
  String get achTitleSnakeEnthusiast => 'Appassionato del Serpente';

  @override
  String get achDescSnakeEnthusiast => 'Gioca 100 partite';

  @override
  String get achTitleSnakeAddict => 'Dipendente dal Serpente';

  @override
  String get achDescSnakeAddict => 'Gioca 500 partite';

  @override
  String get achTitleSurvivor => 'Sopravvissuto';

  @override
  String get achDescSurvivor => 'Sopravvivi per 60 secondi';

  @override
  String get achTitleEndurance => 'Resistenza';

  @override
  String get achDescEndurance => 'Sopravvivi per 2 minuti';

  @override
  String get achTitleMarathon => 'Maratona';

  @override
  String get achDescMarathon => 'Sopravvivi per 5 minuti';

  @override
  String get achTitleNoWalls => 'Schiva-Muri';

  @override
  String get achDescNoWalls => 'Gioca 5 partite senza toccare i muri';

  @override
  String get achTitleSpeedster => 'Velocista';

  @override
  String get achDescSpeedster => 'Raggiungi il livello 10 (velocità massima)';

  @override
  String get achTitlePerfectionist => 'Perfezionista';

  @override
  String get achDescPerfectionist =>
      'Completa una partita senza colpirti da solo';

  @override
  String get achTitleAllFoodTypes => 'Buongustaio';

  @override
  String get achDescAllFoodTypes =>
      'Mangia tutti e 3 i tipi di cibo in una sola partita';

  @override
  String get achTitleHalfGrand => 'Cinquemila';

  @override
  String get achDescHalfGrand => 'Segna 5.000 in una sola partita';

  @override
  String get achTitleScoreSniper => 'Cecchino dei Punti';

  @override
  String get achDescScoreSniper => 'Segna 10.000 in una sola partita';

  @override
  String get achTitleFiveDigitClub => 'Club delle Cinque Cifre';

  @override
  String get achDescFiveDigitClub => 'Segna 25.000 in una sola partita';

  @override
  String get achTitleScoreTycoon => 'Magnate dei Punti';

  @override
  String get achDescScoreTycoon => 'Segna 50.000 in una sola partita';

  @override
  String get achTitleScoreGod => 'Dio dei Punti';

  @override
  String get achDescScoreGod => 'Segna 100.000 in una sola partita';

  @override
  String get achTitlePointCollector => 'Collezionista di Punti';

  @override
  String get achDescPointCollector => 'Accumula 10.000 punti in totale';

  @override
  String get achTitlePointHoarder => 'Accumulatore di Punti';

  @override
  String get achDescPointHoarder => 'Accumula 100.000 punti in totale';

  @override
  String get achTitleHalfMillionClub => 'Club del Mezzo Milione';

  @override
  String get achDescHalfMillionClub => 'Accumula 500.000 punti in totale';

  @override
  String get achTitlePointMillionaire => 'Milionario dei Punti';

  @override
  String get achDescPointMillionaire => 'Accumula 1.000.000 di punti in totale';

  @override
  String get achTitleDecamillionaire => 'Decamilionario';

  @override
  String get achDescDecamillionaire => 'Accumula 10.000.000 di punti in totale';

  @override
  String get achTitleSnakeVeteran => 'Veterano del Serpente';

  @override
  String get achDescSnakeVeteran => 'Gioca 1.000 partite';

  @override
  String get achTitleSnakeLegend => 'Leggenda del Serpente';

  @override
  String get achDescSnakeLegend => 'Gioca 5.000 partite';

  @override
  String get achTitleIronWill => 'Volontà di Ferro';

  @override
  String get achDescIronWill => 'Sopravvivi 10 minuti in una sola partita';

  @override
  String get achTitleEternalSnake => 'Serpente Eterno';

  @override
  String get achDescEternalSnake => 'Sopravvivi 20 minuti in una sola partita';

  @override
  String get achTitleTimeLord => 'Signore del Tempo';

  @override
  String get achDescTimeLord => 'Sopravvivi 30 minuti in una sola partita';

  @override
  String get achTitleFirstBiteSnack => 'Primo Spuntino';

  @override
  String get achDescFirstBiteSnack => 'Mangia 5 cibi in una partita';

  @override
  String get achTitleHungrySnake => 'Serpente Affamato';

  @override
  String get achDescHungrySnake => 'Mangia 20 cibi in una partita';

  @override
  String get achTitleFamished => 'Famelico';

  @override
  String get achDescFamished => 'Mangia 50 cibi in una partita';

  @override
  String get achTitleRavenous => 'Vorace';

  @override
  String get achDescRavenous => 'Mangia 100 cibi in una partita';

  @override
  String get achTitleInsatiable => 'Insaziabile';

  @override
  String get achDescInsatiable => 'Mangia 200 cibi in una partita';

  @override
  String get achTitleBlackHoleStomach => 'Stomaco Buco Nero';

  @override
  String get achDescBlackHoleStomach => 'Mangia 500 cibi in una partita';

  @override
  String get achTitleFoodieApprentice => 'Apprendista Buongustaio';

  @override
  String get achDescFoodieApprentice => 'Mangia 100 cibi in totale';

  @override
  String get achTitleFoodiePro => 'Buongustaio Professionista';

  @override
  String get achDescFoodiePro => 'Mangia 1.000 cibi in totale';

  @override
  String get achTitleFoodieMaster => 'Maestro Buongustaio';

  @override
  String get achDescFoodieMaster => 'Mangia 10.000 cibi in totale';

  @override
  String get achTitleFoodieGod => 'Dio dei Buongustai';

  @override
  String get achDescFoodieGod => 'Mangia 50.000 cibi in totale';

  @override
  String get achTitleQuickPlayer => 'Giocatore Lampo';

  @override
  String get achDescQuickPlayer => 'Gioca 1 ora in totale';

  @override
  String get achTitleEngagedPlayer => 'Giocatore Impegnato';

  @override
  String get achDescEngagedPlayer => 'Gioca 10 ore in totale';

  @override
  String get achTitleHardcorePlayer => 'Giocatore Hardcore';

  @override
  String get achDescHardcorePlayer => 'Gioca 50 ore in totale';

  @override
  String get achTitleSnakeObsessed => 'Ossessionato dal Serpente';

  @override
  String get achDescSnakeObsessed => 'Gioca 100 ore in totale';

  @override
  String get achTitleTouchGrass => 'Tocca l\'Erba';

  @override
  String get achDescTouchGrass =>
      'Gioca 250 ore in totale — magari esci un po\'?';

  @override
  String get achTitleLevel5 => 'Apprendista';

  @override
  String get achDescLevel5 => 'Raggiungi il Livello 5';

  @override
  String get achTitleLevel10 => 'Artigiano';

  @override
  String get achDescLevel10 => 'Raggiungi il Livello 10';

  @override
  String get achTitleLevel25 => 'Esperto';

  @override
  String get achDescLevel25 => 'Raggiungi il Livello 25';

  @override
  String get achTitleLevel50 => 'Maestro';

  @override
  String get achDescLevel50 => 'Raggiungi il Livello 50';

  @override
  String get achTitleLevel100 => 'Gran Maestro';

  @override
  String get achDescLevel100 => 'Raggiungi il Livello 100';

  @override
  String get achTitleClassicInitiate => 'Iniziato del Classico';

  @override
  String get achDescClassicInitiate =>
      'Completa 10 partite in modalità Classica';

  @override
  String get achTitleClassicVeteran => 'Veterano del Classico';

  @override
  String get achDescClassicVeteran =>
      'Completa 100 partite in modalità Classica';

  @override
  String get achTitleClassic1000 => 'Intenditore del Classico';

  @override
  String get achDescClassic1000 => 'Segna 1.000 in modalità Classica';

  @override
  String get achTitleClassic5000 => 'Maestro del Classico';

  @override
  String get achDescClassic5000 => 'Segna 5.000 in modalità Classica';

  @override
  String get achTitleZenInitiate => 'Iniziato Zen';

  @override
  String get achDescZenInitiate => 'Completa 10 partite Zen';

  @override
  String get achTitleZenGarden => 'Giardino Zen';

  @override
  String get achDescZenGarden => 'Segna 500 in modalità Zen';

  @override
  String get achTitleZenMaster => 'Maestro Zen';

  @override
  String get achDescZenMaster => 'Segna 5.000 in modalità Zen';

  @override
  String get achTitleSpeedInitiate => 'Sete di Velocità';

  @override
  String get achDescSpeedInitiate => 'Completa 10 partite di Sfida Velocità';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Segna 500 nella Sfida Velocità';

  @override
  String get achTitleLightning => 'Fulmine';

  @override
  String get achDescLightning => 'Segna 2.000 nella Sfida Velocità';

  @override
  String get achTitleMultifoodInitiate => 'Paesaggio di Cibo';

  @override
  String get achDescMultifoodInitiate => 'Completa 10 partite MultiCibo';

  @override
  String get achTitleBuffet => 'Buffet';

  @override
  String get achDescBuffet => 'Segna 1.000 in MultiCibo';

  @override
  String get achTitleSmorgasbord => 'Banchetto';

  @override
  String get achDescSmorgasbord => 'Segna 5.000 in MultiCibo';

  @override
  String get achTitleSurvivalInitiate => 'Iniziato della Sopravvivenza';

  @override
  String get achDescSurvivalInitiate => 'Completa 10 partite di Sopravvivenza';

  @override
  String get achTitleSurvivalPro => 'Professionista della Sopravvivenza';

  @override
  String get achDescSurvivalPro =>
      'Sopravvivi 5 minuti in modalità Sopravvivenza';

  @override
  String get achTitleLastSnakeStanding => 'Ultimo Serpente Rimasto';

  @override
  String get achDescLastSnakeStanding => 'Segna 2.500 in Sopravvivenza';

  @override
  String get achTitleTimeattackInitiate => 'Attaccante del Tempo';

  @override
  String get achDescTimeattackInitiate => 'Completa 10 partite A Tempo';

  @override
  String get achTitleBeatTheClock => 'Batti il Tempo';

  @override
  String get achDescBeatTheClock =>
      'Sopravvivi ai 3 minuti completi della modalità A Tempo';

  @override
  String get achTitleTimeattackMaster => 'Maestro della Modalità A Tempo';

  @override
  String get achDescTimeattackMaster => 'Segna 3.000 in modalità A Tempo';

  @override
  String get achTitleComboStarter => 'Principiante delle Combo';

  @override
  String get achDescComboStarter =>
      'Metti a segno una combo 5x in una sola partita';

  @override
  String get achTitleComboMaster => 'Maestro delle Combo';

  @override
  String get achDescComboMaster =>
      'Metti a segno una combo 10x in una sola partita';

  @override
  String get achTitleComboPro => 'Professionista delle Combo';

  @override
  String get achDescComboPro =>
      'Metti a segno una combo 20x in una sola partita';

  @override
  String get achTitleComboGod => 'Dio delle Combo';

  @override
  String get achDescComboGod =>
      'Metti a segno una combo 50x in una sola partita';

  @override
  String get achTitleComboLegend => 'Leggenda delle Combo';

  @override
  String get achDescComboLegend =>
      'Metti a segno una combo 100x in una sola partita';

  @override
  String get achTitleGrowingSnake => 'Serpente in Crescita';

  @override
  String get achDescGrowingSnake =>
      'Fai crescere il serpente fino a lunghezza 20';

  @override
  String get achTitleBigSnake => 'Serpente Grande';

  @override
  String get achDescBigSnake => 'Fai crescere il serpente fino a lunghezza 50';

  @override
  String get achTitleHugeSnake => 'Serpente Enorme';

  @override
  String get achDescHugeSnake =>
      'Fai crescere il serpente fino a lunghezza 100';

  @override
  String get achTitleMassiveSnake => 'Serpente Colossale';

  @override
  String get achDescMassiveSnake =>
      'Fai crescere il serpente fino a lunghezza 200';

  @override
  String get achTitleAnaconda => 'Anaconda';

  @override
  String get achDescAnaconda => 'Fai crescere il serpente fino a lunghezza 500';

  @override
  String get achTitleFirstPowerUp => 'Power-Up!';

  @override
  String get achDescFirstPowerUp => 'Raccogli il tuo primo power-up';

  @override
  String get achTitlePowerPlayer => 'Giocatore Potente';

  @override
  String get achDescPowerPlayer => 'Raccogli 10 power-up in totale';

  @override
  String get achTitlePowerHungry => 'Affamato di Potere';

  @override
  String get achDescPowerHungry => 'Raccogli 50 power-up in totale';

  @override
  String get achTitlePowerAddict => 'Dipendente dal Potere';

  @override
  String get achDescPowerAddict => 'Raccogli 200 power-up in totale';

  @override
  String get achTitlePowerMaster => 'Maestro del Potere';

  @override
  String get achDescPowerMaster => 'Raccogli 1.000 power-up in totale';

  @override
  String get achTitleVarietyPack => 'Assortimento Completo';

  @override
  String get achDescVarietyPack =>
      'Raccogli ognuno dei 4 tipi di power-up almeno una volta';

  @override
  String get achTitleSpeedDemon => 'Demone della Velocità';

  @override
  String get achDescSpeedDemon => 'Raccogli 25 power-up Scatto';

  @override
  String get achTitleImmortalStreak => 'Serie Immortale';

  @override
  String get achDescImmortalStreak => 'Raccogli 25 power-up Invincibilità';

  @override
  String get achTitleSpecialDiet => 'Dieta Speciale';

  @override
  String get achDescSpecialDiet => 'Mangia 50 cibi speciali in totale';

  @override
  String get achTitleBonusHunter => 'Cacciatore di Bonus';

  @override
  String get achDescBonusHunter => 'Mangia 100 cibi bonus in totale';

  @override
  String get achTitleUntouchable5 => 'Intoccabile';

  @override
  String get achDescUntouchable5 =>
      'Completa 5 partite perfette (senza colpi, 30 s+)';

  @override
  String get achTitleUntouchable20 => 'Impeccabile';

  @override
  String get achDescUntouchable20 => 'Completa 20 partite perfette';

  @override
  String get achTitleUntouchable50 => 'Leggenda Intoccabile';

  @override
  String get achDescUntouchable50 => 'Completa 50 partite perfette';

  @override
  String get achTitleHotStreak => 'Serie Rovente';

  @override
  String get achDescHotStreak =>
      '5 partite di fila con punteggio >0 e durata 30 s+';

  @override
  String get achTitleOnFire => 'In Fiamme';

  @override
  String get achDescOnFire => 'Serie di 10 partite (30 s+ ciascuna)';

  @override
  String get achTitleUnstoppable => 'Inarrestabile';

  @override
  String get achDescUnstoppable => 'Serie di 25 partite (30 s+ ciascuna)';

  @override
  String get achTitleDailyThree => 'Giocatore Quotidiano';

  @override
  String get achDescDailyThree => 'Gioca per 3 giorni consecutivi';

  @override
  String get achTitleWeekWarrior => 'Guerriero della Settimana';

  @override
  String get achDescWeekWarrior => 'Gioca per 7 giorni consecutivi';

  @override
  String get achTitleVelocity => 'Velocità';

  @override
  String get achDescVelocity =>
      'Raggiungi il livello 15 di gioco in una sola partita';

  @override
  String get achTitleMachSpeed => 'Velocità Mach';

  @override
  String get achDescMachSpeed =>
      'Raggiungi il livello 20 di gioco in una sola partita';

  @override
  String get achTitleCosmicSnake => 'Serpente Cosmico';

  @override
  String get achDescCosmicSnake =>
      'Raggiungi il livello 25 di gioco in una sola partita';

  @override
  String get achTitleModeExplorer => 'Esploratore di Modalità';

  @override
  String get achDescModeExplorer =>
      'Gioca almeno una partita in 3 modalità diverse';

  @override
  String get achTitleAllModePlayer => 'Giocatore di Tutte le Modalità';

  @override
  String get achDescAllModePlayer =>
      'Gioca almeno una partita in ogni modalità (8 modalità)';

  @override
  String get achTitleNightOwl => 'Gufo Notturno';

  @override
  String get achDescNightOwl => 'Completa una partita tra mezzanotte e le 5';

  @override
  String get achTitleEarlyBird => 'Mattiniero';

  @override
  String get achDescEarlyBird =>
      'Completa una partita tra le 5 e le 8 del mattino';

  @override
  String get achTitleWeekendWarrior => 'Guerriero del Weekend';

  @override
  String get achDescWeekendWarrior => 'Completa 10 partite nei weekend';

  @override
  String get ppuMegaSpeedBoost => 'Mega Scatto';

  @override
  String get ppuMegaInvincibility => 'Mega Invincibilità';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Moltiplicatore Punti';

  @override
  String get ppuMegaSlowMotion => 'Mega Rallentatore';

  @override
  String get ppuTeleport => 'Teletrasporto';

  @override
  String get ppuSizeReducer => 'Riduttore di Taglia';

  @override
  String get ppuScoreShield => 'Scudo Punti';

  @override
  String get ppuComboMultiplier => 'Moltiplicatore Combo';

  @override
  String get ppuTimeWarp => 'Distorsione Temporale';

  @override
  String get ppuMagneticFood => 'Cibo Magnetico';

  @override
  String get ppuGhostMode => 'Modalità Fantasma';

  @override
  String get ppuDoubleTrouble => 'Doppio Guaio';

  @override
  String get ppuLuckyCharm => 'Portafortuna';

  @override
  String get ppuPowerSurge => 'Ondata di Potenza';

  @override
  String get bundleMegaPack => 'Pacchetto Mega Potenza';

  @override
  String get bundleMegaPackDesc => 'Versioni potenziate dei power-up classici';

  @override
  String get skinClassic => 'Classica';

  @override
  String get skinGolden => 'Serpente Dorato';

  @override
  String get skinRainbow => 'Serpente Arcobaleno';

  @override
  String get skinGalaxy => 'Serpente Galassia';

  @override
  String get skinDragon => 'Serpente Drago';

  @override
  String get skinElectric => 'Serpente Elettrico';

  @override
  String get skinFire => 'Serpente di Fuoco';

  @override
  String get skinIce => 'Serpente di Ghiaccio';

  @override
  String get skinShadow => 'Serpente Ombra';

  @override
  String get skinNeon => 'Serpente Neon';

  @override
  String get skinCrystal => 'Serpente di Cristallo';

  @override
  String get skinCosmic => 'Serpente Cosmico';

  @override
  String get skinClassicDesc => 'L\'aspetto originale del serpente';

  @override
  String get skinGoldenDesc =>
      'Serpente d\'oro scintillante che brilla a ogni mossa';

  @override
  String get skinRainbowDesc =>
      'Un serpente colorato che sfuma tra i colori dell\'arcobaleno';

  @override
  String get skinGalaxyDesc => 'Serpente cosmico con motivi stellati';

  @override
  String get skinDragonDesc =>
      'Serpente feroce con scaglie di drago e poteri mistici';

  @override
  String get skinElectricDesc => 'Crepita di energia elettrica';

  @override
  String get skinFireDesc => 'Arde luminoso con motivi infuocati';

  @override
  String get skinIceDesc => 'Bellezza ghiacciata con effetti cristallini';

  @override
  String get skinShadowDesc => 'Serpente ombra, scuro e misterioso';

  @override
  String get skinNeonDesc => 'Risplende di luci neon in stile cyberpunk';

  @override
  String get skinCrystalDesc =>
      'Serpente di cristallo translucido con effetti prismatici';

  @override
  String get skinCosmicDesc =>
      'Serpente fatto di polvere di stelle e materia cosmica';

  @override
  String get trailNone => 'Nessuna Scia';

  @override
  String get trailParticle => 'Scia di Particelle';

  @override
  String get trailGlow => 'Scia Luminosa';

  @override
  String get trailRainbow => 'Scia Arcobaleno';

  @override
  String get trailFire => 'Scia di Fuoco';

  @override
  String get trailElectric => 'Scia Elettrica';

  @override
  String get trailStar => 'Scia di Stelle';

  @override
  String get trailCosmic => 'Scia Cosmica';

  @override
  String get trailNeon => 'Scia Neon';

  @override
  String get trailShadow => 'Scia d\'Ombra';

  @override
  String get trailCrystal => 'Scia di Cristallo';

  @override
  String get trailDragon => 'Scia di Drago';

  @override
  String get trailNoneDesc => 'Serpente pulito, senza effetti scia';

  @override
  String get trailParticleDesc => 'Lascia una scia di particelle scintillanti';

  @override
  String get trailGlowDesc => 'Scia luminosa che svanisce dietro il serpente';

  @override
  String get trailRainbowDesc => 'Colorato effetto scia arcobaleno';

  @override
  String get trailFireDesc => 'Scia di fuoco ardente con braci';

  @override
  String get trailElectricDesc =>
      'Scia elettrica crepitante con effetti fulmine';

  @override
  String get trailStarDesc =>
      'Stelle scintillanti seguono il percorso del serpente';

  @override
  String get trailCosmicDesc => 'Effetti di polvere cosmica e nebulosa';

  @override
  String get trailNeonDesc => 'Bagliore neon intenso in stile cyberpunk';

  @override
  String get trailShadowDesc => 'Scia d\'ombra scura con effetti fumosi';

  @override
  String get trailCrystalDesc => 'Schegge cristalline che svaniscono';

  @override
  String get trailDragonDesc => 'Mistica scia di fiato di drago';

  @override
  String get coinPackSmall => 'Pacchetto Iniziale';

  @override
  String get coinPackMedium => 'Pacchetto Convenienza';

  @override
  String get coinPackLarge => 'Pacchetto Premium';

  @override
  String get coinPackMega => 'Pacchetto Supremo';

  @override
  String coinsAmount(Object coins) {
    return '$coins monete';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus bonus';
  }

  @override
  String get boardSmall => 'Piccola';

  @override
  String get boardClassic => 'Classica';

  @override
  String get boardLarge => 'Grande';

  @override
  String get boardHuge => 'Enorme';

  @override
  String get boardEpic => 'Epica';

  @override
  String get boardMassive => 'Colossale';

  @override
  String get boardUltimate => 'Suprema';

  @override
  String get boardSmallDesc => 'Partite veloci, spazi stretti';

  @override
  String get boardClassicDesc => 'L\'esperienza Snake originale';

  @override
  String get boardLargeDesc => 'Più spazio per crescere';

  @override
  String get boardHugeDesc => 'Massima sfida e massimo spazio';

  @override
  String get boardEpicDesc => 'Una tavola grande per giocatori esperti';

  @override
  String get boardMassiveDesc => 'Tavola gigantesca per partite epiche';

  @override
  String get boardUltimateDesc => 'La tavola più grande possibile';

  @override
  String get crashLabelSkip => 'Salta';

  @override
  String get crashLabelUntilTap => 'Fino al Tocco';

  @override
  String get tgmClassic => 'Classico';

  @override
  String get tgmSpeedRun => 'Corsa Veloce';

  @override
  String get tgmSurvival => 'Sopravvivenza';

  @override
  String get tgmNoWalls => 'Senza Muri';

  @override
  String get tgmPowerUpMadness => 'Follia di Power-up';

  @override
  String get tgmPerfectGame => 'Partita Perfetta';

  @override
  String get tgmClassicDesc => 'Regole standard del gioco Snake';

  @override
  String get tgmSpeedRunDesc => 'La velocità di gioco aumenta rapidamente';

  @override
  String get tgmSurvivalDesc => 'Sopravvivi il più a lungo possibile';

  @override
  String get tgmNoWallsDesc => 'Il serpente attraversa i bordi dello schermo';

  @override
  String get tgmPowerUpMadnessDesc => 'I power-up compaiono di frequente';

  @override
  String get tgmPerfectGameDesc =>
      'Nessun errore ammesso - un colpo e la partita finisce';

  @override
  String get ttDaily => 'Sfida Giornaliera';

  @override
  String get ttWeekly => 'Torneo Settimanale';

  @override
  String get ttSpecial => 'Evento Speciale';

  @override
  String get tsUpcoming => 'In arrivo';

  @override
  String get tsActive => 'In corso';

  @override
  String get tsEnded => 'Concluso';

  @override
  String get cdEasy => 'Facile';

  @override
  String get cdMedium => 'Medio';

  @override
  String get cdHard => 'Difficile';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'In partita';

  @override
  String get bprXpBoost => 'Boost XP';

  @override
  String get bprCoins => 'Monete';

  @override
  String get bprTheme => 'Tema';

  @override
  String get bprSkin => 'Skin Serpente';

  @override
  String get bprTrail => 'Effetto Scia';

  @override
  String get bprPowerUp => 'Power-Up';

  @override
  String get bprTournamentEntry => 'Ingresso Torneo';

  @override
  String get bprTitle => 'Titolo Giocatore';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Ricompensa Speciale';

  @override
  String get bprnStarDust => 'Polvere di Stelle';

  @override
  String get bprnEnergyPack => 'Pacchetto Energia';

  @override
  String get bprnBronzeEntry => 'Ingresso Bronzo';

  @override
  String get bprnSilverEntry => 'Ingresso Argento';

  @override
  String get bprnStargazer => 'Osservatore di Stelle';

  @override
  String get bprnVoyager => 'Viaggiatore';

  @override
  String get bprnNebulaTheme => 'Tema Nebulosa';

  @override
  String get bprnStardustTrail => 'Scia di Polvere Stellare';

  @override
  String get bprnLegendaryCrate => 'Forziere Leggendario';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Carica Cosmica';

  @override
  String get bprnNovaBurst => 'Esplosione di Nova';

  @override
  String get bprnGalaxySkin => 'Skin Galassia';

  @override
  String get bprnCrystalSerpent => 'Serpe di Cristallo';

  @override
  String get bprnPlasmaWake => 'Scia di Plasma';

  @override
  String get bprnCosmicAura => 'Aura Cosmica';

  @override
  String get bprnCyberpunkTheme => 'Tema Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Tema Cristallo';

  @override
  String get bprnSeasonTrophy => 'Trofeo Stagionale';

  @override
  String get bprnCosmicCrown => 'Corona Cosmica';

  @override
  String get bprnCosmicLegend => 'Leggenda Cosmica';

  @override
  String get bprnStarCommander => 'Comandante Stellare';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Monete';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Ricompensa gratuita: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Ricompensa premium esclusiva: $type';
  }

  @override
  String get insHowToPlay => 'COME GIOCARE';

  @override
  String get insObjective => 'OBIETTIVO';

  @override
  String get insObjectiveBody =>
      'Mangia per crescere. Un muro o il tuo stesso corpo chiudono la partita, e il serpente accelera più a lungo resisti.';

  @override
  String get insControls => 'CONTROLLI';

  @override
  String get insSwipeUp => 'Scorri in Su ↑';

  @override
  String get insSwipeUpDesc => 'Muove il serpente in su';

  @override
  String get insSwipeDown => 'Scorri in Giù ↓';

  @override
  String get insSwipeDownDesc => 'Muove il serpente in giù';

  @override
  String get insSwipeLeft => 'Scorri a Sinistra ←';

  @override
  String get insSwipeLeftDesc => 'Muove il serpente a sinistra';

  @override
  String get insSwipeRight => 'Scorri a Destra →';

  @override
  String get insSwipeRightDesc => 'Muove il serpente a destra';

  @override
  String get insArrowKeys => 'Frecce';

  @override
  String get insArrowKeysDesc => 'Cambia direzione';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Cambia direzione';

  @override
  String get insSpacebar => 'Barra spaziatrice';

  @override
  String get insSpacebarDesc => 'Pausa/Riprendi la partita';

  @override
  String get insFoodTypes => 'TIPI DI CIBO';

  @override
  String get insNormalFood => 'Cibo Normale';

  @override
  String get insBonusFood => 'Cibo Bonus';

  @override
  String get insSpecialFood => 'Cibo Speciale';

  @override
  String get insRules => 'REGOLE';

  @override
  String get insRule1 => 'Mangia per crescere e fare punti.';

  @override
  String get insRule2 =>
      'Il serpente accelera mentre cresce e sale di livello.';

  @override
  String get insRule3 => 'Colpire un muro o il tuo corpo chiude la partita.';

  @override
  String get insRule4 =>
      'Niente inversioni a U: non puoi tornare indietro su te stesso.';

  @override
  String get insRule5 =>
      'Ti sei schiantato? RIVIVI nella schermata finale ti riporta in gioco: guarda un breve annuncio o paga in monete prima che scada il tempo.';

  @override
  String get insProTips => 'CONSIGLI PRO';

  @override
  String get insTip1 =>
      'All\'inizio resta lungo i bordi e lascia libero il centro.';

  @override
  String get insTip2 => 'Pensa due curve avanti, non una.';

  @override
  String get insTip3 => 'Sfrutta Rallentatore per uscire dagli spazi stretti.';

  @override
  String get insTip4 => 'Concatena i bocconi: una combo ×3 triplica ogni cibo.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Riscattate $coins monete e $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Riscattate $coins monete!';
  }

  @override
  String get dchWatchTo2x => 'GUARDA PER 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Raddoppiato! +$coins monete bonus!';
  }

  @override
  String get dchAllCompleteTitle => 'Tutte le Sfide Completate!';

  @override
  String get dchBonusClaimed => 'Ricompensa bonus riscattata';

  @override
  String get dchBonusPending =>
      'Bonus in sospeso — riscatta una sfida qualsiasi';

  @override
  String get dchCheckBack => 'Torna più tardi per nuove sfide giornaliere!';

  @override
  String get dchAbout => 'Sulle Sfide Giornaliere';

  @override
  String get dchAbout1 => 'Nuove sfide ogni giorno a mezzanotte';

  @override
  String get dchAbout2 => 'Completa le sfide per guadagnare monete';

  @override
  String get dchAbout3 => 'Guadagna XP per salire di livello';

  @override
  String get dchAbout4 => 'Completale tutte e 3 per un bonus!';

  @override
  String get dchAllBonusTitle => 'Bonus Tutte le Sfide';

  @override
  String get dchAllBonusDesc =>
      'Completate tutte le sfide giornaliere di oggi.';

  @override
  String get wqNoQuests => 'Nessuna missione settimanale — torna lunedì';

  @override
  String get wqTitle => 'Missioni Settimanali';

  @override
  String get rvNotFound => 'Replay non trovato';

  @override
  String get rvLoadFailed => 'Impossibile caricare il replay';

  @override
  String get rvLoadingTitle => 'Caricamento Replay...';

  @override
  String get rvLoading => 'Caricamento replay...';

  @override
  String get rvGoBack => 'Indietro';

  @override
  String get rvScore => 'Punti';

  @override
  String get rvLevel => 'Livello';

  @override
  String get rvFrame => 'Fotogramma';

  @override
  String get rvTime => 'Tempo';

  @override
  String get rvNoFrameData => 'Nessun dato fotogrammi';

  @override
  String get rvSpeedLabel => 'Velocità: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Mangiato cibo $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Raccolto power-up $type';
  }

  @override
  String get unEmpty => 'Il nome utente non può essere vuoto';

  @override
  String get unSetFailed => 'Impossibile impostare il nome utente';

  @override
  String get unPickTitle => 'Scegli il tuo nome utente';

  @override
  String get unPickBody =>
      'È così che apparirai in classifica. Ne abbiamo scelto uno per te — tienilo o cambialo.';

  @override
  String get unLabel => 'Nome utente';

  @override
  String get unSaving => 'SALVATAGGIO...';

  @override
  String get unContinue => 'CONTINUA';

  @override
  String get unChangeAnytime =>
      'Puoi cambiarlo quando vuoi nelle Impostazioni.';

  @override
  String unMinLength(Object min) {
    return 'Il nome utente deve avere almeno $min caratteri';
  }

  @override
  String unMaxLength(Object max) {
    return 'Il nome utente può avere al massimo $max caratteri';
  }

  @override
  String get unPattern =>
      'Il nome deve iniziare con una lettera e contenere solo lettere, numeri e trattini bassi';

  @override
  String get unReserved =>
      'Questo nome utente è riservato e non può essere usato';

  @override
  String get unTaken => 'Questo nome utente è già in uso';

  @override
  String get unUpdateFailed => 'Impossibile aggiornare il nome utente';

  @override
  String pcVersionLine(Object version) {
    return 'Versione $version · leggi e accetta per continuare';
  }

  @override
  String get pcTabPrivacy => 'Informativa sulla Privacy';

  @override
  String get pcTabTerms => 'Termini di Utilizzo';

  @override
  String get pcAgree =>
      'Ho letto e accetto l\'Informativa sulla Privacy e i Termini di Utilizzo aggiornati';

  @override
  String get pcContinue => 'Continua';

  @override
  String lgAvailableAt(Object url) {
    return 'Questo documento è disponibile su $url.';
  }

  @override
  String get lgUnavailable =>
      'Il documento non è al momento disponibile. Riprova più tardi.';

  @override
  String get auTitle => 'Registrati per fare acquisti';

  @override
  String get auBody =>
      'Gli account ospite possono giocare e salvare i progressi in locale, ma non acquistare oggetti né abbonarsi. Collega un account per sbloccare gli acquisti: monete, cosmetici e record restano collegati.';

  @override
  String get auSignInTitle => 'Salva i tuoi progressi';

  @override
  String get auSignInBody =>
      'Collega un account per tenere al sicuro monete, cosmetici e record e giocare su qualsiasi dispositivo. Non perdi nulla di ciò che hai.';

  @override
  String get auApple => 'Continua con Apple';

  @override
  String get auAppleSub =>
      'Accedi con il tuo Apple ID. La tua email può restare privata.';

  @override
  String get auGoogle => 'Continua con Google';

  @override
  String get auGoogleSub =>
      'L\'opzione più rapida. Accedi con il tuo account Google.';

  @override
  String get auLinked => 'Account collegato. Ora puoi fare acquisti.';

  @override
  String get auEmail => 'Crea un Account Email';

  @override
  String get auEmailSub =>
      'Usa qualsiasi email e una password a tua scelta. Ripristina su qualsiasi dispositivo.';

  @override
  String get auNotNow => 'Non ora';

  @override
  String get auErrCredentialInUse =>
      'Questa credenziale è già collegata a un altro account. Prova ad accedere con quella.';

  @override
  String get auErrAlreadyLinked => 'Questo account è già collegato.';

  @override
  String get auErrRequiresRecentLogin =>
      'Per sicurezza, accedi di nuovo prima di collegare.';

  @override
  String get auErrNetwork => 'Errore di rete. Controlla la connessione.';

  @override
  String get auErrGeneric => 'Collegamento non riuscito. Riprova.';

  @override
  String get sroSettingUpTitle => 'Configurazione dell\'account…';

  @override
  String get sroSettingUpBody =>
      'Stiamo preparando tutto per la tua prima sessione. Succede solo una volta.';

  @override
  String get sroLoadingTitle => 'Caricamento dei tuoi dati precedenti…';

  @override
  String get sroLoadingBody =>
      'Recupero di statistiche, obiettivi, monete e sblocchi dal cloud.';

  @override
  String get sroRestoringTitle => 'Ripristino dei tuoi progressi…';

  @override
  String get sroRestoringBody =>
      'Applichiamo tutto su questo dispositivo. Non chiudere l\'app.';

  @override
  String get sroDoneTitle => 'Tutto pronto!';

  @override
  String get sroDoneBody => 'I tuoi progressi sono stati ripristinati.';

  @override
  String get sroFailedTitle => 'Impossibile ripristinare i dati';

  @override
  String get sroFailedBody =>
      'Al momento non riusciamo a raggiungere il cloud. Controlla la connessione e riprova. Puoi anche continuare senza ripristinare — riproveremo alla prossima apertura dell\'app.';

  @override
  String get sroTryAgain => 'Riprova';

  @override
  String get sroContinueAnyway => 'Continua Comunque';

  @override
  String get ssiOfflinePending =>
      'Offline - Le modifiche si sincronizzeranno alla connessione';

  @override
  String get ssiSyncing => 'Sincronizzazione...';

  @override
  String get ssiAllSynced => 'Tutti i dati sincronizzati';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi non sincronizzati',
      one: '1 elemento non sincronizzato',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi in attesa di sincronizzazione',
      one: '1 elemento in attesa di sincronizzazione',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Caricamento annuncio…';

  @override
  String get tbTimesUp => 'TEMPO SCADUTO!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Continua · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Guarda un annuncio — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Termina la corsa';

  @override
  String get dbTitle => 'Bonus Giornaliero';

  @override
  String get dbClaimToday => 'Riscatta la tua ricompensa giornaliera!';

  @override
  String get dbComeBack => 'Torna domani!';

  @override
  String dbDayChip(Object day) {
    return 'G$day';
  }

  @override
  String get dbTodaysReward => 'Ricompensa di Oggi';

  @override
  String get dbAlreadyClaimed => 'Già riscattato oggi';

  @override
  String get dbClaim => 'RISCATTA RICOMPENSA';

  @override
  String get dbClaim2x => 'RISCATTA 2× — GUARDA ANNUNCIO';

  @override
  String get npPrimerTitle => 'Non perderti nulla!';

  @override
  String get npPrimerBody =>
      'Inviamo solo un paio di notifiche al giorno — il promemoria della sfida giornaliera e gli eventi speciali.\n\nNiente spam, promesso. 🐍';

  @override
  String get npMaybeLater => 'Forse più tardi';

  @override
  String get npAllSet => '🎉 Tutto pronto!';

  @override
  String get npTurnOn => 'Attiva';

  @override
  String get npSoftTitle => 'Vuoi restare aggiornato?';

  @override
  String get npSoftBody =>
      'Attiva le notifiche e ti ricorderemo sfide giornaliere e serie — oltre alle novità importanti, come i regali Premium GRATIS e gli eventi speciali.\n\nSolo un paio al giorno, niente spam. 🐍';

  @override
  String get npNotNow => 'Non ora';

  @override
  String get npEnable => 'Attiva le notifiche';

  @override
  String get aroUnlocked => 'OBIETTIVO SBLOCCATO';

  @override
  String get aroTapToContinue => 'Tocca per continuare';

  @override
  String get aroSkip => 'SALTA';

  @override
  String aroSkipCount(Object count) {
    return 'SALTA ($count)';
  }

  @override
  String get luLevelUp => 'LIVELLO SUPERIORE!';

  @override
  String luReached(Object level) {
    return 'Hai raggiunto il Livello $level';
  }

  @override
  String get luNice => 'GRANDE';

  @override
  String get cfTapContinue => 'Tocca ovunque per continuare';

  @override
  String get cfTapSkip => 'Tocca ovunque per saltare';

  @override
  String get xgTitle => 'Uscire dalla Partita?';

  @override
  String get xgBody =>
      'Vuoi davvero uscire? I progressi attuali andranno persi.';

  @override
  String get xgExit => 'Esci';

  @override
  String get rgTitle => 'Ricominciare la Partita?';

  @override
  String get rgBody =>
      'Vuoi davvero ricominciare? La partita in corso andrà persa.';

  @override
  String get rgRestart => 'Ricomincia';

  @override
  String get ccTitle => 'Come vuoi giocare?';

  @override
  String get ccBody =>
      'Scegline uno — puoi cambiarlo quando vuoi in Impostazioni → Controlli.';

  @override
  String get ccSwipe => 'Gesti di Scorrimento';

  @override
  String get ccSwipeSub => 'Scorri ovunque sulla tavola per girare.';

  @override
  String get ccDpad => 'Controlli D-Pad';

  @override
  String get ccDpadSub => 'Pulsanti direzionali sullo schermo.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins monete aggiunte al tuo portafoglio!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Guarda un annuncio — +$coins monete';
  }

  @override
  String get rcNoAd => 'Nessun annuncio disponibile ora';

  @override
  String get raOptIn => 'Facoltativo — guarda e guadagna';

  @override
  String get compassSemantics => 'Indicatore direzione di scorrimento';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Bonus giornaliero raddoppiato — +$coins monete bonus!';
  }

  @override
  String get nsNewNotification => 'Hai una nuova notifica';

  @override
  String get nsAchievementUnlocked => '🏆 Obiettivo Sbloccato!';

  @override
  String get nsDailyReminderTitle => '🐍 È ora di giocare a Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Completa la sfida giornaliera e scala la classifica!';

  @override
  String get mpErrMatchmaking => 'Matchmaking non riuscito. Riprova.';

  @override
  String get mpErrCreateFailed => 'Impossibile creare la partita';

  @override
  String get mpErrJoinFailed =>
      'Impossibile entrare. La partita può essere piena o inesistente.';

  @override
  String get mpErrReadyFailed => 'Impossibile aggiornare lo stato di pronto';

  @override
  String get mpErrStartFailed => 'Impossibile avviare la partita';

  @override
  String get mpErrStartTimeout => 'Tempo scaduto per l\'avvio. Riprova.';

  @override
  String get mpErrReconnectFailed => 'Impossibile riconnettersi alla partita.';

  @override
  String get mpErrConnectionLost =>
      'Connessione persa — impossibile riprendere la partita.';

  @override
  String get mpErrMatchEndedAway => 'La partita è finita mentre eri via.';

  @override
  String get mpErrWaitingReady =>
      'In attesa che tutti i giocatori siano pronti';

  @override
  String get mpErrOnlyHost => 'Solo l\'host può avviare la partita';

  @override
  String get mpErrSessionExpired =>
      'Sessione di gioco scaduta. Crea una nuova partita';

  @override
  String get mpErrAlreadyStarted => 'Questa partita è già iniziata';

  @override
  String get mpErrNeedTwoPlayers =>
      'Le partite richiedono esattamente 2 giocatori';

  @override
  String get mpErrSignIn => 'Accedi per giocare in multiplayer';

  @override
  String get mpErrReconnectExpired => 'Tempo di riconnessione scaduto';

  @override
  String get mpErrCheckInternet => 'Connessione persa. Controlla la tua rete';

  @override
  String get mpErrUnableJoin => 'Impossibile entrare nella stanza. Riprova';

  @override
  String get mpErrGeneric => 'Qualcosa è andato storto. Riprova';

  @override
  String stDurSeconds(Object s) {
    return '${s}s';
  }

  @override
  String stDurMinutes(Object m) {
    return '${m}min';
  }

  @override
  String stDurHours(Object h) {
    return '${h}h';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '${m}min ${s}s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '${h}h ${m}min';
  }

  @override
  String wqClaimable(Object count) {
    return '$count da riscattare';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins monete, +$xp XP pass';
  }

  @override
  String get insPoints10 => '10 punti';

  @override
  String get insPoints25 => '25 punti';

  @override
  String get insPoints50 => '50 punti';

  @override
  String get unRules =>
      '• 3-20 caratteri\n• Deve iniziare con una lettera\n• Solo lettere, numeri e trattini bassi';

  @override
  String get dcTitleScoreEasy => 'Punteggio da Principiante';

  @override
  String get dcTitleScoreMedium => 'Giocatore Abile';

  @override
  String get dcTitleScoreHard => 'Maestro dei Punti';

  @override
  String get dcTitleFoodEasy => 'Serpente Affamato';

  @override
  String get dcTitleFoodMedium => 'Modalità Banchetto';

  @override
  String get dcTitleFoodHard => 'Insaziabile';

  @override
  String get dcTitleSurvivalEasy => 'Sopravvissuto';

  @override
  String get dcTitleSurvivalMedium => 'Resistenza';

  @override
  String get dcTitleSurvivalHard => 'Immortale';

  @override
  String get dcTitleGamesEasy => 'Giocatore Casual';

  @override
  String get dcTitleGamesMedium => 'Devoto';

  @override
  String get dcTitleGamesHard => 'Dipendente dal Serpente';

  @override
  String get dcTitleModeEasy => 'Amante del Classico';

  @override
  String get dcTitleModeMedium => 'Maestro Zen';

  @override
  String get dcTitleModeHard => 'Demone della Velocità';

  @override
  String dcDescScore(Object target) {
    return 'Segna almeno $target punti in una sola partita';
  }

  @override
  String dcDescFood(Object target) {
    return 'Mangia $target cibi oggi';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Sopravvivi $target secondi in una sola partita';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Gioca $target partite oggi',
      one: 'Gioca 1 partita oggi',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'aggiunte alle tue monete · continua a giocare';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Gioca $target partite in $mode',
      one: 'Gioca 1 partita in $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Riscaldamento Settimanale';

  @override
  String get wqTitleScoreMedium => 'Riflessi Affinati';

  @override
  String get wqTitleScoreHard => 'Campione di Punti';

  @override
  String get wqTitleFoodEasy => 'Spuntino Settimanale';

  @override
  String get wqTitleFoodMedium => 'Vorace';

  @override
  String get wqTitleFoodHard => 'Senza Fondo';

  @override
  String get wqTitleGamesEasy => 'Cinque a Settimana';

  @override
  String get wqTitleGamesMedium => 'Routine Consolidata';

  @override
  String get wqTitleGamesHard => 'Maratoneta';

  @override
  String get wqTitleSurvivalEasy => 'Strisciata da Due Minuti';

  @override
  String get wqTitleSurvivalMedium => 'Strisciata da Cinque Minuti';

  @override
  String get wqTitleSurvivalHard => 'Strisciata da Dieci Minuti';

  @override
  String get wqTitleTournament => 'Frequentatore di Tornei';

  @override
  String get wqTitleDailyEasy => 'Costante Quotidiano';

  @override
  String get wqTitleDailyMedium => 'Esperto Quotidiano';

  @override
  String wqDescScore(Object target) {
    return 'Segna $target in una sola partita';
  }

  @override
  String wqDescFood(Object target) {
    return 'Mangia $target cibi questa settimana';
  }

  @override
  String wqDescGames(Object target) {
    return 'Gioca $target partite questa settimana';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Sopravvivi ${target}s in una sola partita';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Gioca $target partite di torneo',
      one: 'Gioca 1 partita di torneo',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Completa $target sfide giornaliere questa settimana';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Sfida Giornaliera - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Campionato Settimanale - Settimana $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Gran Premio Mensile - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Gareggia per il punteggio più alto nella sfida di 24 ore di oggi! I migliori vincono monete e gloria.';

  @override
  String get tnDescWeekly =>
      'Lo scontro settimanale definitivo! Sfida i migliori giocatori per ricompense enormi.';

  @override
  String get tnDescMonthly =>
      'Il torneo più grande del mese! Dimostra di essere il vero maestro di Snake.';

  @override
  String tnRewardRank(Object rank) {
    return 'Posizione $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Ricompensa in monete per la posizione $rank';
  }

  @override
  String get achTitleScore1500 => 'Slancio';

  @override
  String get achDescScore1500 => 'Segna 1.500 punti in una sola partita';

  @override
  String get achTitleScore3000 => 'In Piena Corsa';

  @override
  String get achDescScore3000 => 'Segna 3.000 punti in una sola partita';

  @override
  String get achTitleScore7500 => 'Implacabile';

  @override
  String get achDescScore7500 => 'Segna 7.500 punti in una sola partita';

  @override
  String get achTitleScore15000 => 'Cacciatore Supremo';

  @override
  String get achDescScore15000 => 'Segna 15.000 punti in una sola partita';

  @override
  String get achTitleScore35000 => 'Mente Meccanica';

  @override
  String get achDescScore35000 => 'Segna 35.000 punti in una sola partita';

  @override
  String get achTitleScore75000 => 'Oltre l\'Umano';

  @override
  String get achDescScore75000 => 'Segna 75.000 punti in una sola partita';

  @override
  String get achTitleScore250000 => 'Un Quarto di Milione';

  @override
  String get achDescScore250000 => 'Segna 250.000 punti in una sola partita';

  @override
  String get achTitleBeyondTime => 'Oltre il Tempo';

  @override
  String get achDescBeyondTime => 'Sopravvivi 45 minuti in una sola partita';

  @override
  String get achTitleHourbound => 'Un\'Ora Piena';

  @override
  String get achDescHourbound =>
      'Sopravvivi un\'ora intera in una sola partita';

  @override
  String get achTitleSnakeDevotee => 'Devoto del Serpente';

  @override
  String get achDescSnakeDevotee => 'Gioca 2.500 partite';

  @override
  String get achTitleTenThousandClub => 'Club dei Diecimila';

  @override
  String get achDescTenThousandClub => 'Gioca 10.000 partite';

  @override
  String get achTitleZenVeteran => 'Veterano Zen';

  @override
  String get achDescZenVeteran => 'Completa 100 partite Zen';

  @override
  String get achTitleSpeedVeteran => 'Veterano della Velocità';

  @override
  String get achDescSpeedVeteran => 'Completa 100 partite di Sfida Velocità';

  @override
  String get achTitleMultifoodVeteran => 'Veterano del MultiCibo';

  @override
  String get achDescMultifoodVeteran => 'Completa 100 partite MultiCibo';

  @override
  String get achTitleTimeattackVeteran => 'Veterano della Modalità A Tempo';

  @override
  String get achDescTimeattackVeteran => 'Completa 100 partite A Tempo';

  @override
  String get achTitleSurvivalVeteran => 'Veterano della Sopravvivenza';

  @override
  String get achDescSurvivalVeteran => 'Completa 100 partite di Sopravvivenza';

  @override
  String get achTitlePumInitiate => 'Iniziato della Follia';

  @override
  String get achDescPumInitiate => 'Completa 10 partite di Follia di Power-up';

  @override
  String get achTitlePumVeteran => 'Veterano della Follia';

  @override
  String get achDescPumVeteran => 'Completa 100 partite di Follia di Power-up';

  @override
  String get achTitlePerfectInitiate => 'Purista';

  @override
  String get achDescPerfectInitiate => 'Completa 10 Partite Perfette';

  @override
  String get achTitlePerfectVeteran => 'Disciplina';

  @override
  String get achDescPerfectVeteran => 'Completa 100 Partite Perfette';

  @override
  String get achTitleZen10000 => 'Zen Traboccante';

  @override
  String get achDescZen10000 => 'Segna 10.000 in modalità Zen';

  @override
  String get achTitleSpeed5000 => 'Scia Sfocata';

  @override
  String get achDescSpeed5000 => 'Segna 5.000 nella Sfida Velocità';

  @override
  String get achTitleMultifood10000 => 'Buffet Infinito';

  @override
  String get achDescMultifood10000 => 'Segna 10.000 in MultiCibo';

  @override
  String get achTitleTimeattack5000 => 'Corsa Contro il Tempo';

  @override
  String get achDescTimeattack5000 => 'Segna 5.000 in modalità A Tempo';

  @override
  String get achTitlePum2000 => 'A Piena Carica';

  @override
  String get achDescPum2000 => 'Segna 2.000 nella Follia di Power-up';

  @override
  String get achTitlePerfect1000 => 'Corsa Impeccabile';

  @override
  String get achDescPerfect1000 => 'Segna 1.000 in modalità Partita Perfetta';

  @override
  String get achTitleComboSingularity => 'Singolarità di Combo';

  @override
  String get achDescComboSingularity =>
      'Metti a segno una combo 200x in una sola partita';

  @override
  String get achTitleWorldSerpent => 'Serpente del Mondo';

  @override
  String get achDescWorldSerpent =>
      'Fai crescere il serpente fino a lunghezza 750';

  @override
  String get achTitleLightspeed => 'Velocità della Luce';

  @override
  String get achDescLightspeed =>
      'Raggiungi il livello 30 di gioco in una sola partita';

  @override
  String get achTitlePowerOverwhelming => 'Potere Travolgente';

  @override
  String get achDescPowerOverwhelming => 'Raccogli 5.000 power-up in totale';

  @override
  String get achTitleGreedIsGood => 'L\'Avidità Paga';

  @override
  String get achDescGreedIsGood => 'Raccogli 25 power-up Moltiplicatore Punti';

  @override
  String get achTitleTimeBender => 'Piegatore del Tempo';

  @override
  String get achDescTimeBender => 'Raccogli 25 power-up Rallentatore';

  @override
  String get achTitleGastronome => 'Gastronomo';

  @override
  String get achDescGastronome => 'Mangia 100.000 cibi in totale';

  @override
  String get achTitleLivingLegend => 'Leggenda Vivente';

  @override
  String get achDescLivingLegend => 'Accumula 50.000.000 di punti in totale';

  @override
  String get achTitlePerpetualMotion => 'Moto Perpetuo';

  @override
  String get achDescPerpetualMotion => 'Serie di 50 partite (30 s+ ciascuna)';

  @override
  String get achTitleImmaculate => 'Immacolato';

  @override
  String get achDescImmaculate => 'Completa 100 partite perfette';

  @override
  String get achTitleFortnightFaithful => 'Fedele per Due Settimane';

  @override
  String get achDescFortnightFaithful => 'Gioca per 14 giorni consecutivi';

  @override
  String get achTitleSteadySnake => 'Serpente Costante';

  @override
  String get achDescSteadySnake => 'Sopravvivi 30+ secondi in 100 partite';

  @override
  String get achTitleMarathonMonth => 'Spirito da Maratona';

  @override
  String get achDescMarathonMonth => 'Sopravvivi 30+ secondi in 1.000 partite';

  @override
  String get achTitleLunchtimeLegend => 'Leggenda del Pranzo';

  @override
  String get achDescLunchtimeLegend =>
      'Completa una partita tra mezzogiorno e le 14';

  @override
  String get achTitleVersusFirstWin => 'Rivale scosso';

  @override
  String get achDescVersusFirstWin => 'Vinci la tua prima partita Versus';

  @override
  String get achTitleVersusWins10 => 'Duellante abituale';

  @override
  String get achDescVersusWins10 => 'Vinci 10 partite Versus';

  @override
  String get achTitleVersusWins50 => 'Campione dell\'arena';

  @override
  String get achDescVersusWins50 => 'Vinci 50 partite Versus';

  @override
  String get achTitleVersusHouse5 => 'Ospite di casa';

  @override
  String get achDescVersusHouse5 => 'Batti 5 volte il serpente della casa';

  @override
  String get achTitleVersusBeatExpert => 'Regole della casa';

  @override
  String get achDescVersusBeatExpert =>
      'Batti il serpente della casa al massimo della forza';

  @override
  String get achTitleVersusHumanWin => 'Avversario degno';

  @override
  String get achDescVersusHumanWin => 'Batti un giocatore reale in Versus';

  @override
  String get achTitleVersusBlowout => 'Batosta';

  @override
  String get achDescVersusBlowout =>
      'Vinci una partita Versus con 50 punti o più di scarto';

  @override
  String get achTitleCloseCall => 'Per un pelo';

  @override
  String get achDescCloseCall => 'Evita uno schianto all\'ultimo momento';

  @override
  String get achTitleCloseCall25 => 'Riflessi felini';

  @override
  String get achDescCloseCall25 => 'Evita 25 schianti all\'ultimo momento';

  @override
  String get achTitleCloseCall100 => 'Sette vite';

  @override
  String get achDescCloseCall100 => 'Evita 100 schianti all\'ultimo momento';

  @override
  String get achTitleDoubleEscape => 'Doppia fuga';

  @override
  String get achDescDoubleEscape =>
      'Evita 2 schianti all\'ultimo momento in una partita';

  @override
  String get achTitleThemeCollector3 => 'Arredatore';

  @override
  String get achDescThemeCollector3 => 'Possiedi 3 temi premium';

  @override
  String get achTitleThemeCollector6 => 'Gallerista';

  @override
  String get achDescThemeCollector6 => 'Possiedi 6 temi premium';

  @override
  String get achTitleDressedUp => 'In ghingheri';

  @override
  String get achDescDressedUp => 'Completa una partita con una skin e una scia';

  @override
  String get achTitleSeasonalStyle => 'Stile di stagione';

  @override
  String get achDescSeasonalStyle =>
      'Completa una partita con un tema a tempo limitato';

  @override
  String get achTitleSeasonTier10 => 'Scalatore di stagione';

  @override
  String get achDescSeasonTier10 => 'Raggiungi il livello 10 della Stagione';

  @override
  String get achTitleSeasonTier30 => 'Vetta di stagione';

  @override
  String get achDescSeasonTier30 => 'Raggiungi il livello 30 della Stagione';

  @override
  String get achTitleQuestSweep => 'En plein';

  @override
  String get achDescQuestSweep =>
      'Completa tutte le missioni settimanali in una settimana';

  @override
  String get achTitleChristmasRun => 'Giorno di neve';

  @override
  String get achDescChristmasRun => 'Completa una partita il giorno di Natale';

  @override
  String get achTitleNewYearRun => 'Nuovo inizio';

  @override
  String get achDescNewYearRun => 'Completa una partita il giorno di Capodanno';

  @override
  String get legalNoticePrefix => 'Giocando, accetti i nostri ';

  @override
  String get legalNoticeAnd => ' e ';

  @override
  String get dayOneReminderTitle => 'Il tuo serpente ti aspetta 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Il tuo record è $score. Pensi di poterlo battere?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Una partita veloce? Il tuo primo record ti aspetta.';

  @override
  String get rvAteFoodUnknown => '🍎 Ha mangiato cibo';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Ha raccolto un potenziamento';

  @override
  String get boardTall => 'Alto';

  @override
  String get boardTallDesc =>
      'Riempie lo schermo del telefono — più spazio per correre';

  @override
  String get boardTallPlus => 'Alto Plus';

  @override
  String get boardTallPlusDesc => 'Un\'arena più grande a forma di telefono';

  @override
  String get mpErrReadyTimeout =>
      'La partita non è iniziata: non tutti erano pronti. Tocca Trova partita per riprovare.';

  @override
  String get mpErrHostDidNotStart =>
      'L\'host non ha mai avviato la partita. Tocca Trova partita per riprovare.';

  @override
  String get mpErrNoResult =>
      'La partita è finita, ma il risultato non è arrivato su questo dispositivo.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Conferma · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'In attesa che l\'avversario sia pronto…';

  @override
  String get gameDirectionalPad => 'Pad direzionale';

  @override
  String get gamePauseGame => 'Metti in pausa';

  @override
  String get gameResumeGame => 'Riprendi partita';

  @override
  String get gameLeaveMatch => 'Abbandona partita';

  @override
  String get gameSteerUp => 'Vai verso l’alto';

  @override
  String get gameSteerDown => 'Vai verso il basso';

  @override
  String get gameSteerLeft => 'Vai a sinistra';

  @override
  String get gameSteerRight => 'Vai a destra';

  @override
  String get mpTurnBlocked => 'Bloccato';

  @override
  String get insHudPause => 'Pulsante pausa';

  @override
  String get insHudPauseDesc => 'Metti in pausa o riprendi — in alto a destra';

  @override
  String get insDpad => 'Pad direzionale a schermo';

  @override
  String get insDpadDesc => 'Quattro tasti freccia, uno per direzione';

  @override
  String get insControlsNote =>
      'Scegli i comandi e la loro dimensione in Impostazioni → Comandi, o dal menu di pausa durante la partita.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => '1v1 online';

  @override
  String get insVersusOnlineDesc =>
      'Regole classiche, due serpenti, un campo, in tempo reale';

  @override
  String get insVersusQuick => 'Partita rapida';

  @override
  String get insVersusQuickDesc => 'Ti trova un avversario automaticamente';

  @override
  String get insVersusRoom => 'Stanza privata';

  @override
  String get insVersusRoomDesc =>
      'Crea una stanza e condividi il codice, o entra in quella di un amico';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Classico · Partita rapida o invita un amico';

  @override
  String get hwVersusTitle => 'Gioca contro qualcuno';

  @override
  String get hwVersusMsg =>
      'Versus è 1v1 Classico online. La partita rapida ti trova un avversario, oppure crea una stanza privata e invita un amico.';

  @override
  String get hwHelpTitle => 'Altro?';

  @override
  String get hwHelpMsg =>
      'Impostazioni, e anche trofei, replay, tornei, amici e regole: tutto dietro questo ingranaggio.';

  @override
  String get insOnPhone => 'Su questo dispositivo';

  @override
  String get insOnKeyboard => 'Con tastiera';

  @override
  String get insSwipe => 'Scorri';

  @override
  String get insSwipeDesc =>
      'Scorri in qualsiasi punto dello schermo: su, giù, sinistra o destra';

  @override
  String get insFoodNote => 'Il cibo compare a caso. Più è raro, più vale.';

  @override
  String get insGoldenApple => 'Mela d\'oro';

  @override
  String get insGoldenAppleDesc => '100 punti · sparisce in pochi secondi';

  @override
  String get insDietBerry => 'Bacca light';

  @override
  String get insDietBerryDesc => '5 punti · ti accorcia di 3';

  @override
  String get rvAteGoldenApple => '✨ Mela d\'oro!';

  @override
  String get rvAteDietBerry => '🫐 Bacca light: 3 più corto';

  @override
  String get insCombos => 'COMBO';

  @override
  String get insCombosBody =>
      'Continua a mangiare per costruire una combo: 5 bocconi di fila valgono ×1,5, 10 ×2, 20 ×3. Sei secondi senza cibo la azzerano (mai in Modalità Zen).';

  @override
  String get insPowerUps => 'POTENZIAMENTI';

  @override
  String get insPowerUpsBody =>
      'Ogni tanto ne compare uno sul tabellone. Passaci sopra e si attiva subito.';

  @override
  String get insModes => 'MODALITÀ';

  @override
  String get insModesNote =>
      'Tutte gratis. Cambia modalità con ◀ ▶ nella schermata iniziale.';

  @override
  String get settingsSectionYourGame => 'IL TUO GIOCO';

  @override
  String get settingsStatisticsSubtitle => 'Tutte le tue partite, contate';

  @override
  String get settingsReplaysSubtitle => 'Rivedi le partite salvate';

  @override
  String get updateAvailableTitle => 'Aggiornamento disponibile';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version è su App Store. Aggiorna per avere le ultime novità e correzioni.';
  }

  @override
  String get updateRequiredTitle => 'Aggiornamento necessario';

  @override
  String get updateRequiredBody =>
      'Questa versione di Snake Classic non è più supportata. Aggiorna da App Store per continuare a giocare.';

  @override
  String get updateActionUpdate => 'Aggiorna';

  @override
  String get updateActionLater => 'Più tardi';

  @override
  String get updateOpenStoreFailed => 'Impossibile aprire App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Questa versione di Snake Classic non è più supportata. Aggiorna da Google Play per continuare a giocare.';

  @override
  String get updateOpenPlayFailed => 'Impossibile aprire Google Play';

  @override
  String get lbHomeHint => 'PUNTA UN BLOCCO. O TOCCALO. NON GIUDICHIAMO.';

  @override
  String get lbDailyAllFed => 'TUTTI SAZI. TORNA DOMANI.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MODALITÀ $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'IL TUO RECORD';

  @override
  String get lbPlay => 'GIOCA';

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
    return 'SFIDE $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'si azzera tra $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'STAGIONE';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'mancano $days giorni',
      one: 'manca 1 giorno',
    );
    return 'Livello $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'CLASSIFICA';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · in ascesa';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Record: $score';
  }

  @override
  String get lbHomeStore => 'NEGOZIO';

  @override
  String get lbHomeStoreSub => 'Skin, temi, scie';

  @override
  String get lbHomeProfile => 'PROFILO';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'CONSIGLIO';

  @override
  String get lbTip1 => 'Il muro non si muove. Tu sì.';

  @override
  String get lbTip2 =>
      'Le combo svaniscono dopo 6 secondi. Continua a masticare.';

  @override
  String get lbTip3 => 'La modalità Zen non ha muri. Ha ancora te.';

  @override
  String get lbTip4 =>
      'Le partite Facili non vanno in classifica. Nessuna vergogna.';

  @override
  String get lbTip5 =>
      'Il cibo bonus vale 25. Lo speciale 50. L\'avidità è gratis.';

  @override
  String get lbTip6 =>
      'Scorri in anticipo. Il serpente non sterza all\'ultimo.';

  @override
  String get lbTip7 =>
      'Partita Perfetta: mai due volte sulla stessa cella. Buona fortuna.';

  @override
  String get lbTip8 => 'I giocatori Pro rinascono gratis. Così, per dire.';

  @override
  String lbSplashStatus(String pct) {
    return 'SCALDIAMO LE MELE… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · NESSUN SERPENTE È STATO FERITO';
  }

  @override
  String get lbSetupTitle => 'SETUP';

  @override
  String get lbSetupSubtitle =>
      'Scegli il tuo veleno. Ogni modalità è gratis. Per sempre.';

  @override
  String get lbSetupMode => 'MODALITÀ';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODALITÀ · 0 A PAGAMENTO';
  }

  @override
  String get lbSetupBoard => 'CAMPO';

  @override
  String get lbSetupDifficulty => 'DIFFICOLTÀ';

  @override
  String get lbSetupLoadout => 'EQUIPAGGIAMENTO';

  @override
  String get lbSetupGet => 'PRENDI';

  @override
  String get lbBoardTall => 'ALTO';

  @override
  String get lbModeLineClassic => 'I muri mordono.';

  @override
  String get lbModeLineZen => 'Niente muri. Solo relax.';

  @override
  String get lbModeLineSpeed => 'Veloce. Poi di più.';

  @override
  String get lbModeLineMultiFood => 'Il buffet è aperto.';

  @override
  String get lbModeLineSurvival => '3 vite. Spendile bene.';

  @override
  String get lbModeLineTimeAttack => '3 minuti. Mangia tutto.';

  @override
  String get lbModeLinePowerUp => 'Power-up. Tantissimi.';

  @override
  String get lbModeLinePerfect => 'Mai sulla stessa cella.';

  @override
  String get lbDiffEasyLine => 'allenamento · fuori classifica';

  @override
  String get lbDiffNormalLine => 'il ritmo classico';

  @override
  String get lbDiffHardLine => 'per gli sbruffoni';

  @override
  String lbComboWarm(String mult) {
    return '×$mult SI SCALDA';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult ROVENTE · MANGIA ANCORA';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult IN FIAMME';
  }

  @override
  String get lbComboDecay => 'MANGIA QUALCOSA. ORA.';

  @override
  String get lbComboBroken => 'combo persa. capita.';

  @override
  String lbLevelUp(String level) {
    return 'LV $level · PIÙ VELOCE';
  }

  @override
  String lbLevelShort(String level) {
    return 'LV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'INVINCIBILE · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'i muri sono solo un suggerimento';

  @override
  String lbPowerSpeed(String secs) {
    return 'SCATTO · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'tieniti forte';

  @override
  String lbPowerSlow(String secs) {
    return 'RALLENTY · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'goditela';

  @override
  String lbPowerScore(String secs) {
    return '2× PUNTI · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'MAGNETE · ${secs}s';
  }

  @override
  String get lbRewindReady => 'RIAVVOLGI PRONTO';

  @override
  String perkLevelReached(int level) {
    return 'Livello $level raggiunto';
  }

  @override
  String get perkPickTitle => 'SCEGLINE UNO';

  @override
  String get perkShield => 'Secondo fiato';

  @override
  String get perkShieldDesc =>
      'Il tuo prossimo schianto ti riporta indietro di 2 secondi';

  @override
  String get perkSlow => 'Rallenta';

  @override
  String get perkSlowDesc => 'Rallenty per 20 secondi';

  @override
  String get perkDouble => 'Punti doppi';

  @override
  String get perkDoubleDesc => 'Punti ×2 per 20 secondi';

  @override
  String get perkMagnetDesc =>
      'Attira il cibo vicino nella tua bocca per 20 secondi';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name FINISCE · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SECONDI. PANICO CON GIUDIZIO.';

  @override
  String lbLifeLost(String left) {
    return '1 VITA PERSA · NE RESTANO $left';
  }

  @override
  String lbHudLen(String len) {
    return 'LUN $len';
  }

  @override
  String get lbScoreLabel => 'PUNTI';

  @override
  String get lbTurnLeft => 'GIRA A SINISTRA';

  @override
  String get lbTurnRight => 'GIRA A DESTRA';

  @override
  String get lbSwipeToSteer => 'SCORRI PER GIRARE';

  @override
  String get lbPauseTitle => 'IN PAUSA';

  @override
  String get lbPauseLine => 'La mela aspetterà. Probabilmente.';

  @override
  String get lbResume => 'RIPRENDI';

  @override
  String get lbResumeSub => '3 · 2 · 1, POI VIA';

  @override
  String get lbRestart => 'RICOMINCIA';

  @override
  String get lbRestartSub => 'stessa modalità';

  @override
  String get lbPauseSettings => 'IMPOSTAZIONI';

  @override
  String get lbPauseSettingsSub => 'comandi · audio';

  @override
  String get lbQuit => 'TORNA AL MENU';

  @override
  String get lbQuitSub => 'la partita finisce qui';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'FINORA · $score PT · LUN $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'SBAM!';

  @override
  String lbCrashWall1(String len) {
    return 'Hai baciato il muro a lunghezza $len.';
  }

  @override
  String get lbCrashWall2 => 'Il muro c\'era prima.';

  @override
  String get lbCrashWall3 => 'Muri: imbattuti da sempre.';

  @override
  String get lbCrashWallScore => 'IL MURO: 1 · TU: 0';

  @override
  String get lbCrashSelfTitle => 'AHIA.';

  @override
  String get lbCrashSelf1 => 'Ti sei morso da solo. Perché?';

  @override
  String get lbCrashSelf2 => 'Coda: deliziosa, a quanto pare.';

  @override
  String get lbCrashSelf3 => 'Autospuntino rilevato.';

  @override
  String get lbCrashTimeTitle => 'TEMPO!';

  @override
  String get lbCrashTime1 => 'Tempo scaduto. Le mele sono scappate.';

  @override
  String lbCrashTime2(String food) {
    return 'Tre minuti, $food mele. Rispetto.';
  }

  @override
  String get lbCrashStepTitle => 'RIPASSATO.';

  @override
  String get lbCrashStep1 =>
      'Sei ripassato sulla tua scia. Partita Perfetta non perdona.';

  @override
  String get lbCrashQuitTitle => 'RITIRO.';

  @override
  String get lbCrashQuit1 => 'Partita chiusa da te. Non abbiamo visto niente.';

  @override
  String get lbCrashGeneric => 'Partita finita.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'SECONDA CHANCE?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Tieni lunghezza $len e tutti i $score punti.';
  }

  @override
  String get lbReviveWatch => 'GUARDA ANNUNCIO · GRATIS';

  @override
  String lbRevivePay(String cost) {
    return 'PAGA $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'hai $coins';
  }

  @override
  String get lbReviveDecline => 'NAH, MOSTRAMI IL PUNTEGGIO';

  @override
  String get lbRevivePro => 'RINASCI · GRATIS CON PRO';

  @override
  String get lbReviveProHint =>
      'I giocatori Pro rinascono gratis. Così, per dire.';

  @override
  String get lbGoBest => 'RECORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'quasi. (non proprio.)';

  @override
  String get lbGoNewBest => 'NUOVO RECORD!';

  @override
  String get lbGoNewBestLine => 'Da incorniciare.';

  @override
  String lbGoRun(String run) {
    return 'PARTITA $run';
  }

  @override
  String get lbGoChartTitle => 'LA TUA PARTITA, SROTOLATA';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food CIBI · PICCO ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 COLONNA = 1 CIBO · PIÙ ALTA = PIÙ GUSTOSA';

  @override
  String get lbGoNoBites =>
      'Niente cibo in questa partita. Il grafico parte dal primo morso.';

  @override
  String get lbAgain => 'ANCORA';

  @override
  String get lbGoContinue => 'CONTINUA';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ o annuncio · tieni lun $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratis con Pro · tieni lun $len';
  }

  @override
  String get lbGoRevive => 'RIVIVI';

  @override
  String get lbGoReviveWatchAd => 'GUARDA ANNUNCIO';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'o $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'TEMPO SCADUTO';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ GUADAGNATE';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready sfide pronte · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'niente da riscuotere · continua a giocare';

  @override
  String get lbClaim => 'RISCUOTI';

  @override
  String get lbGoDoubleCoins => '2× MONETE · ANNUNCIO';

  @override
  String get lbGoWatchReplay => 'GUARDA IL REPLAY';

  @override
  String get lbHome => 'HOME';

  @override
  String get lbDailyTitle => 'GIORNALIERE';

  @override
  String get lbDailySubtitle => 'Tre spuntini al giorno. Ordine del medico.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done SU $total FATTE';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'serie: $days giorni',
      one: 'serie: 1 giorno',
    );
    return '$_temp0 · si azzera tra $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'si azzera tra $time';
  }

  @override
  String get lbClaimAll => 'RISCUOTI TUTTO';

  @override
  String get lbClaimAllDouble => 'RISCUOTI TUTTO ×2';

  @override
  String get lbClaimAllDoubleLine => 'un breve annuncio, doppio bottino';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'MISSIONI SETTIMANALI · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'il bottino grosso arriva domenica';

  @override
  String get lbWeeklyTitle => 'SETTIMANALI';

  @override
  String get lbWeeklySubtitle =>
      'Spuntini più grossi. Sette giorni per finirli.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'GIOCA $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFEI';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked su $total. Gli altri $locked ti stanno giudicando.';
  }

  @override
  String get lbFilterAll => 'TUTTI';

  @override
  String lbFilterUnlocked(String count) {
    return 'SBLOCCATI $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'BLOCCATI $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% COMPLETATO · $claimed RISCOSSI · $waiting IN ATTESA';
  }

  @override
  String get lbClaimed => 'RISCOSSO';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'STAGIONE';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'mancano $days giorni. Falli contare.',
      one: 'manca 1 giorno. Fallo contare.',
    );
    return '$season · $_temp0';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · stagione finita. Ne arriva una nuova.';
  }

  @override
  String get lbTier => 'LIVELLO';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PERCORSO PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP AL LIVELLO $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'PROSSIMO · LIVELLO $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'A $n livelli. Mangia più veloce.',
      one: 'A 1 livello. Mangia più veloce.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n LIVELLI',
      one: '1 LIVELLO',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · GUARDA ANNUNCIO';
  }

  @override
  String get lbYouAreHere => 'SEI QUI';

  @override
  String get lbFree => 'GRATIS';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'CLASSIFICA';

  @override
  String get lbRanksSubtitle =>
      'In base alla tua miglior partita. Nessuna pressione.';

  @override
  String get lbTabGlobal => 'GLOBALE';

  @override
  String get lbTabWeekly => 'SETTIMANALE';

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
    return '$gap dietro $leader. Sgranocchia più forte.';
  }

  @override
  String get lbRanksLeader => 'Sei il #1. Tutti ti inseguono.';

  @override
  String get lbRanksEasyOnly =>
      'Le partite Facili non contano. Normale ti aspetta.';

  @override
  String get lbRanksOffline =>
      'La classifica vuole internet. Il tuo serpente no.';

  @override
  String get lbRanksEmpty => 'Ancora nessuno qui. Sii il primo.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n partite',
      one: '1 partita',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFILO';

  @override
  String get lbProfileSubtitle => 'Il tuo serpente, in numeri.';

  @override
  String get lbFunFact => 'CURIOSITÀ';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies torte',
      one: '1 torta',
    );
    return '$apples mele mangiate. Più o meno $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      one: '1 minuto',
    );
    return '$_temp0 a strisciare. Bevi acqua.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups power-up presi',
      one: '1 power-up preso',
    );
    return '$_temp0. Avido. Ci piace.';
  }

  @override
  String get lbSynced => 'SINCRONIZZATO';

  @override
  String get lbSyncedLine => 'Offline? Gioca lo stesso. Recuperiamo dopo.';

  @override
  String get lbSyncPending => 'DA SINCRONIZZARE';

  @override
  String get lbGuest => 'GIOCHI COME OSPITE';

  @override
  String get lbGuestLine =>
      'Collega un account per tenere questo serpente per sempre.';

  @override
  String lbSignedInWith(String provider) {
    return 'CONNESSO · $provider';
  }

  @override
  String get lbStatBest => 'RECORD';

  @override
  String get lbStatGames => 'PARTITE';

  @override
  String get lbStatPlayTime => 'TEMPO DI GIOCO';

  @override
  String get lbStatAverage => 'MEDIA';

  @override
  String get lbStatFood => 'CIBO MANGIATO';

  @override
  String get lbStatPowerups => 'POWER-UP';

  @override
  String get lbStats => 'STATISTICHE';

  @override
  String get lbReplays => 'REPLAY';

  @override
  String get lbFriends => 'AMICI';

  @override
  String get lbTrophies => 'TROFEI';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'NEGOZIO';

  @override
  String get lbStoreSubPro => 'Niente annunci. Tutto lo stile. Decidi tu.';

  @override
  String get lbStoreSubCoins => 'Monete per gli impazienti.';

  @override
  String get lbStoreSubThemes => 'Nuovo campo, stesse cattive abitudini.';

  @override
  String get lbStoreSubSkins => 'Stesso serpente. Molto più stile.';

  @override
  String get lbStoreSubTrails => 'Lascia il segno.';

  @override
  String get lbStoreSubPowerups => 'Piccoli trucchi. Tutti legali.';

  @override
  String get lbSnakeCoins => 'MONETE SNAKE';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRATIS';
  }

  @override
  String get lbFreeCoinsLine => 'guarda un breve annuncio';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Niente annunci. Nemmeno uno. Mai.';

  @override
  String get lbProPerkRevive => 'Una rinascita gratis a ogni partita';

  @override
  String lbProPerkThemes(String count) {
    return 'Gioca in tutti i $count mondi dipinti';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Indossa una qualsiasi delle $skins skin e delle $trails scie';
  }

  @override
  String get lbProPerkCoins =>
      'Raggiungi gli obiettivi del negozio il doppio più in fretta';

  @override
  String get lbMonthly => 'MENSILE';

  @override
  String get lbYearly => 'ANNUALE';

  @override
  String get lbPerMonth => 'al mese';

  @override
  String get lbGoPro => 'PASSA A PRO';

  @override
  String get lbProActive => 'PRO ATTIVO';

  @override
  String get lbProActiveLine => 'Grazie per sostenere il serpente.';

  @override
  String get lbStoreFooter =>
      'I prezzi provengono dal tuo app store. Disdici quando vuoi.';

  @override
  String get lbRestorePurchases => 'RIPRISTINA ACQUISTI';

  @override
  String get lbRestoreAccountHint =>
      'Hai più di un account? Gli acquisti restano sull\'account con cui li hai fatti. Accedi con quell\'account per ripristinarli.';

  @override
  String get settingsRestoreSubtitle =>
      'Accedi con l\'account usato per l\'acquisto';

  @override
  String get purchaseOtherAccountTitle => 'Acquistato con un altro account';

  @override
  String get purchaseOtherAccountBody =>
      'Questo acquisto è stato fatto con un altro account di Snake Classic e resta su quell\'account. Se hai più di un account, accedi con quello che hai usato per l\'acquisto.';

  @override
  String lbBuyPrice(String price) {
    return 'COMPRA · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'COMPRA · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'o gratis con Pro';

  @override
  String get lbEquipped => 'IN USO';

  @override
  String get lbEquip => 'USA';

  @override
  String get lbSkinTagGolden => 'Ricco. Famoso. Un po\' snob.';

  @override
  String get lbSkinTagFire => 'Scotta al tatto.';

  @override
  String get lbSkinTagIce => 'Sangue freddo, sempre.';

  @override
  String get lbSkinTagElectric => 'Di una velocità scioccante.';

  @override
  String get lbSkinTagRainbow => 'Tutti i colori. Insieme.';

  @override
  String get lbSkinTagNeon => 'Visibile dallo spazio.';

  @override
  String get lbSkinTagShadow => 'Ora lo vedi.';

  @override
  String get lbSkinTagGalaxy => 'Contiene moltitudini.';

  @override
  String get lbSkinTagCrystal => 'Maneggiare con cura.';

  @override
  String get lbSkinTagCosmic => 'Energia da universo.';

  @override
  String get lbSkinTagDragon => 'Legalmente, non è un drago.';

  @override
  String get lbSettingsTitle => 'IMPOSTAZIONI';

  @override
  String get lbSettingsSubtitle => 'Regola finché non ti sembra giusto.';

  @override
  String get lbControls => 'COMANDI';

  @override
  String get lbCtrlSwipe => 'SCORRI';

  @override
  String get lbCtrlSwipeSub => 'ovunque';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 frecce';

  @override
  String get lbCtrlTurn => 'GIRA';

  @override
  String get lbCtrlTurnSub => 'sinistra · destra';

  @override
  String get lbCtrlStick => 'STICK';

  @override
  String get lbCtrlStickSub => 'fluttuante';

  @override
  String get lbCtrlTagSwipe => 'Classico';

  @override
  String get lbCtrlTagDpad => 'Preciso';

  @override
  String get lbCtrlTagTurn => 'Rilassato';

  @override
  String get lbCtrlTagStick => 'Il preferito del creatore';

  @override
  String get gameJoystickHintDetail => 'Scorri su, giù, a sinistra o a destra';

  @override
  String get lbGameplay => 'GIOCO';

  @override
  String get lbMode => 'MODALITÀ';

  @override
  String get lbBoard => 'CAMPO';

  @override
  String get lbDifficulty => 'DIFFICOLTÀ';

  @override
  String get lbCrashReplay => 'REPLAY SCHIANTO';

  @override
  String get lbCrashReplaySub => 'quanto a lungo infieriamo';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'FREQUENZA DI AGGIORNAMENTO ELEVATA';

  @override
  String get settingsHighRefreshUnavailable =>
      'non disponibile su questo schermo';

  @override
  String get lbTheme => 'TEMA';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free GRATIS · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'AUDIO E VIBRAZIONE';

  @override
  String get lbSoundFx => 'EFFETTI SONORI';

  @override
  String get lbSoundFxSub => 'croccanti, come previsto';

  @override
  String get lbMusic => 'MUSICA';

  @override
  String get lbHaptics => 'VIBRAZIONE';

  @override
  String get lbHapticsSub => 'un piccolo ronzio a ogni morso';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'fluido come il burro (se lo è il tuo telefono)';

  @override
  String get lbReplayTutorial => 'RIVEDI IL TUTORIAL';

  @override
  String get lbPrivacy => 'PRIVACY';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle => 'Persone vere. Serpenti veri. Rivalità vera.';

  @override
  String get lbWins => 'VITTORIE';

  @override
  String get lbLosses => 'SCONFITTE';

  @override
  String get lbDraws => 'PAREGGI';

  @override
  String get lbRating => 'RATING';

  @override
  String get lbQuickMatch => 'PARTITA RAPIDA';

  @override
  String get lbQuickMatchLine =>
      '1v1 Classico. Ti troviamo un rivale in pochi secondi.';

  @override
  String get lbFindMatch => 'TROVA PARTITA';

  @override
  String lbSearching(String secs) {
    return 'FIUTIAMO UN RIVALE… ${secs}s';
  }

  @override
  String get lbCancel => 'ANNULLA';

  @override
  String get lbGotCode => 'HAI UN CODICE?';

  @override
  String get lbGotCodeLine =>
      'Sei lettere. Maiuscole? Non importa. L\'amicizia sì.';

  @override
  String get lbCreateRoom => 'CREA STANZA';

  @override
  String get lbCreateRoomLine => 'Invita un amico. O un amico-nemico.';

  @override
  String get lbHouseSnake =>
      'Nessun coraggioso online? Il serpente della casa entra dopo 15s. Non provoca.';

  @override
  String get lbTournamentsLive => 'TORNEI · LIVE';

  @override
  String get lbTournamentsLine => 'Bronzo gratis · Argento e Oro con ingresso';

  @override
  String get lbRoomTitle => 'STANZA';

  @override
  String get lbRoomSubtitle => 'Condividi il codice. Aspetta in ansia.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'GIOCATORI $count/$max';
  }

  @override
  String get lbYou => 'TU';

  @override
  String get lbRival => 'RIVALE';

  @override
  String get lbWaitingYou => 'IN ATTESA · tocca pronto, eroe';

  @override
  String get lbWaiting => 'IN ATTESA';

  @override
  String get lbReadyThem => 'PRONTO · si stiracchia minaccioso';

  @override
  String get lbReadyYou => 'PRONTO · nervi d\'acciaio';

  @override
  String get lbReadyCheck => 'TUTTI PRONTI?';

  @override
  String get lbReady => 'PRONTO';

  @override
  String get lbLeaveRoom => 'ESCI DALLA STANZA';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'LIVE';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival è avanti di $gap punti. Maleducato.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Sei avanti di $gap. Non montarti la testa.';
  }

  @override
  String get lbMatchTied => 'Pari perfetto. Mangia qualcosa.';

  @override
  String get lbVictory => 'VITTORIA';

  @override
  String lbVictoryLine(String rival) {
    return 'Hai surclassato $rival.';
  }

  @override
  String get lbDefeat => 'SCONFITTA';

  @override
  String lbDefeatLine(String rival) {
    return 'Questa l\'ha vinta $rival.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Entrambi i serpenti si sono schiantati. Ha deciso il punteggio.';

  @override
  String lbDefeatLine2(String rival) {
    return 'Ora $rival sarà insopportabile.';
  }

  @override
  String get lbDraw => 'PAREGGIO';

  @override
  String get lbDrawLine => 'Perfettamente in equilibrio. Rivincita?';

  @override
  String get lbVersusFooterVictory =>
      'Ogni vittoria è solo un titolo da difendere.';

  @override
  String get lbVersusFooterDraw =>
      'Ogni pareggio è solo uno spareggio in attesa.';

  @override
  String get lbVersusFooterDefeat =>
      'Ogni sconfitta è solo una rivincita in attesa.';

  @override
  String get lbFinal => 'FINALE';

  @override
  String get lbMatchOver => 'Partita finita.';

  @override
  String get lbLength => 'LUNGHEZZA';

  @override
  String get lbSurvived => 'SOPRAVVISSUTO';

  @override
  String get lbRematch => 'RIVINCITA';

  @override
  String get lbBackToLobby => 'TORNA ALLA LOBBY';

  @override
  String get lbAdBreak => 'PAUSA PUBBLICITÀ';

  @override
  String lbAdBreakLine(String coins) {
    return 'Ora c\'è un annuncio. Lo guardi tutto per $coins monete?';
  }

  @override
  String get lbAdBreakLine2 => 'Oppure scegline uno breve, senza monete.';

  @override
  String lbAdStartsIn(String secs) {
    return 'INIZIA TRA $secs · O SCEGLI QUELLO BREVE';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ ALLA FINE';
  }

  @override
  String get lbWatchNow => 'GUARDA ORA';

  @override
  String get lbShortAd => 'ANNUNCIO BREVE';

  @override
  String get lbAdBackHint =>
      'Anche il gesto indietro sceglie l\'annuncio breve.';

  @override
  String get lbAdStarting => 'ANNUNCIO IN ARRIVO…';

  @override
  String get lbNoAdNow => 'Nessun annuncio ora. Riprova tra un attimo.';

  @override
  String get lbServerDown =>
      'I nostri server hanno sbattuto. I tuoi progressi sono al sicuro su questo telefono.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · rivali veri';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count premi da riscattare',
      one: '1 premio da riscattare',
    );
    return 'Livello $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Guadagna XP a ogni partita';

  @override
  String get lbMenuHowToPlay => 'COME SI GIOCA';

  @override
  String get lbMenuTournaments => 'TORNEI';

  @override
  String get lbMenuAbout => 'INFO';

  @override
  String get lbMenuHowToPlaySub => 'Gesti, modalità, power-up';

  @override
  String get lbMenuAboutSub => 'versione, crediti, note legali';

  @override
  String get lbMenuFriendsSub => 'Aggiungi rivali, guarda chi c\'è';

  @override
  String get lbMenuTrophiesSub => 'Traguardi da sbloccare';

  @override
  String get lbLoadFailedTitle => 'Impossibile caricare';

  @override
  String get lbLoadFailedLine =>
      'Controlla la connessione e riprova. I tuoi progressi sono al sicuro su questo telefono.';

  @override
  String get lbSetupLoadoutNone => 'TOCCANE UNO PER ARMARLO';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name ARMATO';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ARMATO · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Gli ospiti possono giocare e salvare i progressi in locale, ma non possono fare acquisti. Accedi con Apple, Google o Email quando vuoi abbonarti o acquistare.';

  @override
  String get lbGuestNoteNoApple =>
      'Gli ospiti possono giocare e salvare i progressi in locale, ma non possono fare acquisti. Accedi con Google o Email quando vuoi abbonarti o acquistare.';

  @override
  String get lbAuthLegalTitle => 'PRIVACY + TERMINI';

  @override
  String get lbConsentTitle => 'TERMINI AGGIORNATI';

  @override
  String get lbEmailTitle => 'EMAIL';

  @override
  String get lbEmailLinkTitle => 'SALVA I PROGRESSI';

  @override
  String get lbUsernameTitle => 'NOME UTENTE';

  @override
  String get lbShowPassword => 'Mostra password';

  @override
  String get lbHidePassword => 'Nascondi password';

  @override
  String get lbSignedIn => 'CONNESSO';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'EMAIL';

  @override
  String get lbStatsSubtitle => 'Ogni partita, contata. Anche quelle brutte.';

  @override
  String get lbTrendUp => 'IN SALITA';

  @override
  String get lbTrendDown => 'IN CALO';

  @override
  String get lbTrendFlat => 'STABILE';

  @override
  String get lbReplaysSubtitle =>
      'Salvati su questo dispositivo. Mai caricati.';

  @override
  String get lbReplayTitle => 'REPLAY';

  @override
  String get lbReplayEnded => 'FINITA';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUSA';

  @override
  String get lbReplayPrevFrame => 'FOTOGRAMMA PRECEDENTE';

  @override
  String get lbReplayNextFrame => 'FOTOGRAMMA SUCCESSIVO';

  @override
  String get lbFriendsSubtitle => 'Serpenti che conosci. Rivali che batterai.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}g ${h}h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'SERIE DI $days GIORNI',
      one: 'SERIE DI 1 GIORNO',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PT';
  }

  @override
  String get lbRefresh => 'AGGIORNA';

  @override
  String get lbRouteErrorTitle => 'PISTA PERSA';

  @override
  String get lbRouteErrorBody =>
      'Quella schermata non esiste in questa versione del gioco.';

  @override
  String get lbRouteErrorHome => 'TORNA ALLA HOME';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTI E TASTI';

  @override
  String get lbCtrlReferenceSub => 'cosa fa ogni gesto e tasto';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, bloccato';
  }

  @override
  String get lbLanguageRow => 'LINGUA DELL\'APP';

  @override
  String get lbPerYearBestValue => 'all\'anno · più conveniente';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'all\'anno\n$perMonth/mese';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'OFFERTA PRO: SCONTO $percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Termina: $date. Il piano si rinnova al prezzo scontato.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro scontato del $percent%';
  }

  @override
  String storeSavePercent(int percent) {
    return 'RISPARMI $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days giorni gratis, poi $price$period. Annulla prima della fine della prova e non ti verrà addebitato nulla.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, si rinnova automaticamente. Annulla quando vuoi.';
  }

  @override
  String get lbProAlsoIncluded => 'INCLUSO ANCHE';

  @override
  String get lbFreeTrack => 'PERCORSO GRATIS';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Dacci dentro.';
  }

  @override
  String get lbEndsIn => 'TERMINA TRA';

  @override
  String get lbStartsIn => 'INIZIA TRA';

  @override
  String get dfTitle => 'Come ti sembra il gioco?';

  @override
  String get dfBody => 'Dagli un voto da 1 a 5. Il commento è facoltativo.';

  @override
  String get dfLow => 'Non granché';

  @override
  String get dfHigh => 'Lo adoro';

  @override
  String dfRatingOption(int rating) {
    return '$rating su 5';
  }

  @override
  String get dfFixFirst => 'Cosa dobbiamo sistemare per primo? (facoltativo)';

  @override
  String get dfTooHard => 'Troppo difficile';

  @override
  String get dfCommentLabel => 'Commento (facoltativo)';

  @override
  String get dfSend => 'Invia';

  @override
  String get dfNotNow => 'Non ora';

  @override
  String get dfThanks => 'Grazie, ci aiuta molto.';

  @override
  String get lbHomeFreePowerUp => 'POWER-UP';

  @override
  String get lbHomeFreePowerUpSub => 'gratis · breve annuncio';

  @override
  String get lbHomePowerUps => 'POWER-UP';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count pronti · armane uno';
  }

  @override
  String get controlsHintSwipe => 'Scorri per girare';

  @override
  String get controlsHintButtons => 'Tocca le frecce per girare';

  @override
  String get controlsHintTurn => 'Tocca sinistra o destra per girare';

  @override
  String get goNextUp => 'PROSSIMO';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Stagione · livello $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Domani · giorno $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Il bonus di oggi ti aspetta in Home · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Ricordamelo domani';

  @override
  String goRemindBody(Object score) {
    return 'Un promemoria per battere $score. Tutto qui.';
  }

  @override
  String get goRemindSet => 'Promemoria impostato per domani';

  @override
  String get settingsSectionMoreGames => 'ALTRI NOSTRI GIOCHI';

  @override
  String get moreGamesTitle => 'ALTRI GIOCHI';

  @override
  String get moreGamesSubtitle => 'Altri giochi dai creatori di Snake Classic.';

  @override
  String get moreGamesMenuSub => 'puzzle, corse, sparatutto';

  @override
  String get moreGamesSpaceShooter =>
      'Sparatutto spaziale retrò in pixel, come sul tuo vecchio telefono';

  @override
  String get moreGamesSpaceShooterMore =>
      'Schermo verde, pixel giganti e un boss alla fine di ogni livello. Guida con il tastierino, il joystick o solo con il dito.';

  @override
  String get moreGamesOurPick => 'LA NOSTRA SCELTA';

  @override
  String get moreGamesGet => 'SCARICALO GRATIS';

  @override
  String get moreGamesOffline => 'Si gioca offline';

  @override
  String moreGamesLevels(int count) {
    return '$count livelli';
  }

  @override
  String moreGamesModes(int count) {
    return '$count modalità';
  }

  @override
  String get moreGamesDaily => 'Una nuova sfida al giorno';

  @override
  String get moreGamesNoTimers => 'Senza timer';

  @override
  String get moreGamesSolvable => 'Sempre risolvibile';

  @override
  String get moreGamesWorldRanks => 'Classifica mondiale';

  @override
  String get moreGamesSunstone =>
      'Corsa nel tempio: scorri, salta e sfuggi ai giaguari';

  @override
  String get moreGamesPourfect => 'Rilassante puzzle di palline, anche offline';

  @override
  String get moreGamesScrewOut =>
      'Puzzle rilassante: svita i bulloni, libera ogni lastra';

  @override
  String get moreGamesGridwell =>
      'Nonogrammi logici: svela l\'immagine in pixel';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitario: abbina le tessere, svuota il tavolo';

  @override
  String get moreGamesFeatherwell =>
      'Ordina gli uccelli in relax: ogni stormo arricchisce la canzone';

  @override
  String get updatePlayOfferBody =>
      'È pronta una nuova versione di Snake Classic. L\'aggiornamento richiede circa un minuto e il gioco si riavvia da solo al termine.';

  @override
  String get updateActionUpdateNow => 'Aggiorna ora';

  @override
  String get ctrlButtonSize => 'Dimensione pulsanti';

  @override
  String get ctrlSizeSmall => 'Piccola';

  @override
  String get ctrlSizeNormal => 'Normale';

  @override
  String get ctrlSizeLarge => 'Grande';

  @override
  String get ctrlSizeExtraLarge => 'Enorme';

  @override
  String get ctrlSwipeSensitivity => 'Sensibilità dello swipe';

  @override
  String get ctrlSensitivityLow => 'Bassa';

  @override
  String get ctrlSensitivityNormal => 'Normale';

  @override
  String get ctrlSensitivityHigh => 'Alta';

  @override
  String get ctrlIntroTitle => 'Scegli i comandi';

  @override
  String get ctrlIntroBody =>
      'Swipe, croce direzionale, pulsanti di svolta o levetta: gioca come ti trovi meglio. Puoi cambiare quando vuoi.';

  @override
  String get ctrlIntroTune =>
      'Ingrandisci i pulsanti, sposta la croce o cambia la sensibilità dello swipe in Impostazioni → Comandi, o dal menu di pausa.';

  @override
  String get ctrlIntroPlay => 'Gioca';

  @override
  String get abTitle => 'Informazioni';

  @override
  String get abSubtitle => 'Il gioco, e la persona che lo crea.';

  @override
  String get abTheGame => 'Il gioco';

  @override
  String get abGameStory =>
      'Snake Classic è il serpente con cui sei cresciuto, rifatto per oggi. Un tocco e stai già giocando: 8 modalità, 11 mondi dipinti, una sfida quotidiana sempre nuova e sfide 1 contro 1 dal vivo. Niente confusione, niente fretta. Solo tu, il serpente e la prossima mela.';

  @override
  String get abInside => 'Cosa c\'è dentro';

  @override
  String get abYourStory => 'La tua storia finora';

  @override
  String get abNoGamesYet =>
      'La tua storia inizia con la prima partita. Dai, la mela ti aspetta.';

  @override
  String get abStatGames => 'Partite';

  @override
  String get abStatBest => 'Record';

  @override
  String get abStatFood => 'Mele mangiate';

  @override
  String get abStatTime => 'Tempo di gioco';

  @override
  String abPlayingSince(String date) {
    return 'Giochi dal $date';
  }

  @override
  String get abMadeBy => 'Creato da';

  @override
  String get abDevRole => 'Sviluppatore indipendente';

  @override
  String get abDevNote =>
      'Ciao, sono Pranta. Creo Snake Classic da solo, e ogni aggiornamento parte da quello che mi dicono i giocatori. Se qualcosa non ti convince o hai un\'idea, mi farebbe piacere sentirla.';

  @override
  String get abWebsite => 'Sito web';

  @override
  String get abFeedback => 'Invia un feedback';

  @override
  String get abFeedbackSub => 'Idee, bug, qualsiasi cosa';

  @override
  String get abThanks => 'Grazie';

  @override
  String get abThanksBody =>
      'A chi gioca, vota e scrive: grazie. Siete voi il motivo per cui il serpente continua a crescere.';

  @override
  String get crChipHowToPlay => 'Come si gioca';

  @override
  String get tuTitle => 'Nuovo tema sbloccato';

  @override
  String tuBody(String theme) {
    return '$theme è tuo per le prossime 24 ore. Provalo ora o sceglilo più tardi nelle Impostazioni o nel Negozio.';
  }

  @override
  String get tuTry => 'Prova';

  @override
  String get tuLater => 'Più tardi';

  @override
  String get storeProOneTime =>
      'Preferisci pagare una volta? Rimuovi pubblicità è un acquisto unico.';

  @override
  String get storeProDownloads => 'Oltre 50.000 download. Grazie!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ su Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '$count IN MENO';
  }

  @override
  String get hintBonus => 'Cibo dorato: 25 punti';

  @override
  String get hintSpecial => 'Stella: 50 punti';

  @override
  String get hintGolden => 'Mela dorata: 100 punti!';

  @override
  String get hintBerry => 'Bacca blu: sei più corto di 3';

  @override
  String get hintSpeed => 'Scatto: più veloce e punti doppi';

  @override
  String get hintShield => 'Scudo: attraversa muri e te stesso';

  @override
  String get hintScore => 'Punti doppi a ogni boccone';

  @override
  String get hintSlow => 'Rallentatore: più tempo per girare';

  @override
  String get hintMagnet => 'Magnete: il cibo vicino viene da te';

  @override
  String get hintRewind => 'Riavvolgi: annulla il prossimo urto';

  @override
  String lbLevelGift(String level) {
    return 'LV $level · POWER-UP BONUS';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'SCATTO · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Consiglio: tocca il campo dal lato verso cui vuoi girare.';

  @override
  String get goTipWall => 'Consiglio: gira qualche casella prima del muro.';

  @override
  String get goTipTail => 'Consiglio: lascia spazio tra la testa e la coda.';

  @override
  String goTryMode(String mode) {
    return 'PROVA $mode';
  }

  @override
  String get pfTitle => 'Dicci cosa non va';

  @override
  String get pfRowSubtitle => 'Arriva direttamente allo sviluppatore';

  @override
  String get pfControls => 'Controlli';

  @override
  String get pfAds => 'Pubblicità';

  @override
  String get pfPerformance => 'Lento o con problemi';

  @override
  String get pfOther => 'Altro';

  @override
  String get pfMessage => 'Cos\'è successo?';

  @override
  String get pfMessageOptional => 'Cos\'è successo? (facoltativo)';

  @override
  String get pfSentWith =>
      'Inviato con la versione del gioco, il modello del telefono e i controlli.';

  @override
  String get pfFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String get ccQuestion => 'Come ti sembrano i controlli?';

  @override
  String get ccGood => 'Bene';

  @override
  String get ccNotGreat => 'Non granché';

  @override
  String get ccPickTitle => 'Trova quello giusto per te';

  @override
  String get ccPickBody => 'Tocca un controllo per cambiarlo. Si salva subito.';

  @override
  String get ccPickDone => 'Fatto';

  @override
  String get raceTitle => 'Sfida il tuo record';

  @override
  String get raceLine =>
      'Insegui il serpente trasparente della tua partita migliore. Stesso cibo, niente potenziamenti.';

  @override
  String get raceSetPace => 'DAI IL RITMO';

  @override
  String raceAhead(String gap) {
    return '$gap DI VANTAGGIO';
  }

  @override
  String raceBehind(String gap) {
    return '$gap DI SVANTAGGIO';
  }

  @override
  String get raceEven => 'IN PARITÀ';

  @override
  String get raceAgain => 'Corri ancora';

  @override
  String get raceCourse => 'Percorso';

  @override
  String get raceRival => 'Avversario';

  @override
  String get raceRivalBest => 'La tua migliore';

  @override
  String get raceRivalLast => 'Ultima gara';

  @override
  String get raceNoRun => 'nessuna gara';

  @override
  String get raceNewFood => 'Nuovo ordine del cibo su questo percorso';

  @override
  String get raceNewFoodConfirm =>
      'Cancella il tuo record qui. Tocca di nuovo per confermare.';

  @override
  String get raceStart => 'Gareggia';

  @override
  String get raceTookLead => 'SEI PASSATO IN TESTA';

  @override
  String get raceRivalDone => 'LA TUA VECCHIA GARA FINIVA QUI';

  @override
  String get raceNewBest => 'NUOVO RECORD! CONTINUA';

  @override
  String raceWonBy(String n) {
    return 'HAI VINTO DI $n';
  }

  @override
  String raceLostBy(String n) {
    return 'HAI PERSO DI $n';
  }

  @override
  String get raceTied => 'PAREGGIO';

  @override
  String raceStreak(String n) {
    return 'VITTORIE DI FILA: $n';
  }

  @override
  String get raceYou => 'Tu';

  @override
  String get shareAppTitle => 'Condividi Snake Classic';

  @override
  String get shareAppSub => 'Manda il gioco a un amico';

  @override
  String get shareAppText =>
      'Sto giocando a Snake Classic. Vieni a battere il mio punteggio!';

  @override
  String get shareScoreLabel => 'Condividi il mio punteggio';

  @override
  String shareScoreText(String score) {
    return 'Ho fatto $score punti a Snake Classic. Riesci a battermi?';
  }

  @override
  String get shareRoomLabel => 'Condividi il codice stanza';

  @override
  String shareRoomText(String code) {
    return 'Sfidami a Snake Classic! Il mio codice stanza è $code';
  }

  @override
  String get updCheckTitle => 'Cerca aggiornamenti';

  @override
  String updCheckVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get updCheckChecking => 'Controllo in corso…';

  @override
  String get updCheckUpToDate => 'Hai già l\'ultima versione';

  @override
  String get updCheckFailed => 'Controllo non riuscito. Riprova più tardi.';

  @override
  String get notifBlockedTitle => 'Notifiche disattivate';

  @override
  String get notifBlockedSub => 'Il telefono le blocca. Tocca per attivarle.';

  @override
  String get updateFailedTitle => 'Aggiornamento non completato';

  @override
  String get updateFailedBody =>
      'I tuoi progressi sono al sicuro e puoi continuare a giocare. Riprova o aggiorna da Google Play.';

  @override
  String get updateOpenPlay => 'Apri Google Play';

  @override
  String get continueRunTitle => 'Continuare la partita?';

  @override
  String continueRunBody(String score, String level) {
    return 'Punteggio $score, livello $level. Il tuo serpente è proprio dove l\'hai lasciato.';
  }

  @override
  String get continueRunNew => 'NUOVA PARTITA';

  @override
  String get mazesTitle => 'Labirinti';

  @override
  String get mazesHow =>
      '20 labirinti, 3 vite ciascuno. Tienile tutte per 3 stelle.';

  @override
  String mazeName(String n) {
    return 'LABIRINTO $n';
  }

  @override
  String mazeGoal(String n) {
    return 'MANGIANE $n PER SUPERARLO';
  }

  @override
  String get mazeCleared => 'LABIRINTO SUPERATO';

  @override
  String get mazeNext => 'AVANTI';

  @override
  String get mazeAll => 'LABIRINTI';

  @override
  String mazeStars(String n) {
    return '$n stelle su 3';
  }

  @override
  String get mazeLocked => 'Supera prima il labirinto precedente';

  @override
  String get stepTitle => 'Modalità Passi';

  @override
  String get stepHow =>
      'Il serpente si muove solo quando ti muovi tu. Raggiungi la mela prima di finire le mosse.';

  @override
  String get stepStart => 'UNO SWIPE O UN TOCCO = UNA MOSSA';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MOSSE',
      one: '$n MOSSA',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'MOSSE FINITE';

  @override
  String get stepOutLine => 'Mosse finite. La mela ha aspettato.';

  @override
  String get stepBoxedTitle => 'BLOCCATO';

  @override
  String get stepBoxedLine => 'Serpente da ogni lato. Tutto tuo.';

  @override
  String get goalsTitle => 'PRIMI OBIETTIVI';

  @override
  String goalEat(int n) {
    return 'Mangia $n mele';
  }

  @override
  String goalScore(int n) {
    return 'Fai $n punti in una partita';
  }

  @override
  String get goalPowerUp => 'Prendi un power-up';

  @override
  String goalPlay(int n) {
    return 'Gioca $n partite';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ne mancano $n',
      one: 'L\'ultimo',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Obiettivo raggiunto! Ne mancano $n',
      one: 'Obiettivo raggiunto! Manca l\'ultimo',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward =>
      'Completa i 6 primi obiettivi per il serpente Germoglio';

  @override
  String get goalsAllDone => 'Primi obiettivi completati';

  @override
  String get goalsEarned => 'Il serpente Germoglio è tuo';

  @override
  String get skinSprout => 'Serpente Germoglio';

  @override
  String get skinSproutDesc =>
      'Un giovane serpente verde con due foglie sulla testa';

  @override
  String get streakForgiven => 'Un giorno saltato è perdonato';

  @override
  String goBestThenMode(String mode) {
    return 'Nuovo record! Ora prova $mode';
  }

  @override
  String get practiceTitle => 'RIPROVA QUEL MOMENTO';

  @override
  String get practiceHow => 'Allenamento. Qui niente conta.';

  @override
  String get practiceMadeIt => 'CE L\'HAI FATTA';

  @override
  String get practiceAgain => 'RIPROVA';

  @override
  String get practiceBack => 'INDIETRO';

  @override
  String get dailyBoardTitle => 'Tabellone del giorno';

  @override
  String get dailyBoardHow =>
      'Stesso tabellone e stesso cibo per tutti. Conta la tua partita migliore.';

  @override
  String get dailyBoardToday => 'Oggi';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giocatori',
      one: '$n giocatore',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'MIGLIORE DI OGGI: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rankº su $total';
  }

  @override
  String get dailyBoardSee => 'Vedi la classifica';

  @override
  String get dailyBoardNotPlayed => 'Nessuna tua partita qui';

  @override
  String get dailyBoardWaiting =>
      'La tua partita migliore non è stata ancora inviata';

  @override
  String get dailyBoardEmpty => 'Nessuno ha giocato questo tabellone';
}
