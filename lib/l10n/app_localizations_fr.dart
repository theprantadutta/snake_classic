// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settingsSectionLanguage => 'LANGUE';

  @override
  String get languageSystemDefault => 'Par défaut du système';

  @override
  String get languageSystemDefaultSubtitle => 'Suivre la langue de l\'appareil';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get mpOpponent => 'Adversaire';

  @override
  String get mpTimeUpDraw => 'Temps écoulé — égalité parfaite !';

  @override
  String get mpTimeUpYouWon => 'Temps écoulé — vous aviez le meilleur score.';

  @override
  String get mpTimeUpYouLost =>
      'Temps écoulé — votre adversaire avait le meilleur score.';

  @override
  String get mpMutualCrashDraw =>
      'Les deux serpents se sont écrasés — égalité !';

  @override
  String get mpMutualCrashYouWon =>
      'Les deux serpents se sont écrasés — votre score a fait la différence.';

  @override
  String get mpMutualCrashYouLost =>
      'Les deux serpents se sont écrasés — son score a fait la différence.';

  @override
  String get mpMatchCancelled => 'Le match a été annulé.';

  @override
  String get mpLastSnakeStanding =>
      'Votre adversaire s\'est écrasé. Dernier serpent en lice !';

  @override
  String get mpDeathWall => 'Vous avez percuté le mur.';

  @override
  String get mpDeathSelf => 'Vous vous êtes percuté vous-même.';

  @override
  String get mpDeathOpponent => 'Vous avez percuté votre adversaire.';

  @override
  String get mpDeathHeadOn => 'Collision frontale !';

  @override
  String get mpDeathForfeit =>
      'Déconnecté trop longtemps — match perdu par forfait.';

  @override
  String get mpBetterLuck => 'Plus de chance la prochaine fois !';

  @override
  String get mpRewardProcessing => 'Récompenses en cours…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count pièces',
      one: '+$count pièce',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Quitter la partie ?';

  @override
  String get mpLeaveGameBody =>
      'Le match continue sur le serveur — quitter vaut forfait.';

  @override
  String get mpLeave => 'Quitter';

  @override
  String get mpReconnecting => 'RECONNEXION…';

  @override
  String get mpReconnectingBody => 'Le match continue sur le serveur.';

  @override
  String get mpGetReady => 'PRÉPAREZ-VOUS';

  @override
  String get mpDroppingIntoArena => 'Entrée dans l\'arène…';

  @override
  String get mpWaitingPlayer => 'En attente…';

  @override
  String get mpOut => 'OUT';

  @override
  String get mpLength => 'LONGUEUR';

  @override
  String get mpReconnectingInline => 'reconnexion…';

  @override
  String get puSpeedBoost => 'Boost de Vitesse';

  @override
  String get puInvincibility => 'Invincibilité';

  @override
  String get puScoreMultiplier => 'Multiplicateur de Score';

  @override
  String get puSlowMotion => 'Ralenti';

  @override
  String get homeNoAdReady =>
      'Aucune pub prête pour l\'instant — réessayez dans quelques secondes.';

  @override
  String get homeFreeSpeedBoostTitle => 'Boost de Vitesse gratuit';

  @override
  String get homeFreeSpeedBoostBody =>
      'Regardez une courte pub pour ajouter un Boost de Vitesse gratuit à votre équipement. Il s\'active 5 secondes après le début de votre prochaine partie.';

  @override
  String get homeNotNow => 'Plus tard';

  @override
  String get homeWatchAd => 'Voir la pub';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Boost de Vitesse gratuit ajouté à votre équipement !';

  @override
  String get homeAdNotFinished =>
      'Pub non terminée — regardez-la en entier pour obtenir votre récompense.';

  @override
  String get homeStartPlaying => 'COMMENCER À JOUER';

  @override
  String get settingsSectionVisual => 'VISUEL';

  @override
  String get settingsSectionNotifications => 'NOTIFICATIONS';

  @override
  String get settingsSectionUserProfile => 'PROFIL UTILISATEUR';

  @override
  String get settingsSectionHelp => 'AIDE ET TUTORIEL';

  @override
  String get settingsSectionLegal => 'MENTIONS LÉGALES';

  @override
  String get settingsSectionPremium => 'FONCTIONNALITÉS PREMIUM';

  @override
  String get settingsSnapMovement => 'Déplacement par cases';

  @override
  String get settingsSnapMovementSubtitle =>
      'Avance case par case comme l\'original. Les virages sont instantanés.';

  @override
  String get gameTurnLeft => 'Tourner à gauche';

  @override
  String get gameTurnRight => 'Tourner à droite';

  @override
  String get gameTurnControls => 'Boutons de virage';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Poussez pour diriger';

  @override
  String get wtControlOptionsTitle => 'Pas fan du glissement ?';

  @override
  String get wtControlOptionsMsg =>
      'Vous préférez des boutons ? Mettez en pause et choisissez un D-Pad, deux gros boutons de virage ou un joystick flottant. Activez Déplacement par cases pour que chaque virage soit instantané. Tout est aussi dans Réglages → Commandes.';

  @override
  String get insTurnButtons => 'Boutons de virage';

  @override
  String get insTurnButtonsDesc =>
      'Deux gros boutons, un par coin : tourner à gauche, tourner à droite. Jamais de demi-tour';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Touche n\'importe où dans la zone de contrôle et glisse vers le haut, le bas, la gauche ou la droite';

  @override
  String get insSnap => 'Déplacement par cases';

  @override
  String get insSnapDesc =>
      'Avance case par case comme l\'original, pour des virages instantanés';

  @override
  String get settingsOnScreenControls => 'Commandes à l\'écran';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, boutons de virage ou joystick — au choix dans Disposition des boutons';

  @override
  String get settingsDPadPosition => 'Position du D-Pad';

  @override
  String get settingsDesktopControls => 'Commandes bureau/web';

  @override
  String get settingsArrowKeys => 'Touches fléchées';

  @override
  String get settingsWasdKeys => 'Touches WASD';

  @override
  String get settingsSpacebar => 'Barre d\'espace';

  @override
  String get settingsMouseClick => 'Clic de souris';

  @override
  String get settingsChangeDirection => 'Changer de direction';

  @override
  String get settingsPauseResume => 'Pause/Reprise du jeu';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Commandes tactiles (si disponibles)';

  @override
  String get settingsTouchControls => 'Commandes tactiles';

  @override
  String get settingsSwipeGestures => 'Gestes de balayage';

  @override
  String get settingsTapScreen => 'Toucher l\'écran';

  @override
  String get settingsSwipeUp => 'Balayer vers le haut ↑';

  @override
  String get settingsSwipeDown => 'Balayer vers le bas ↓';

  @override
  String get settingsSwipeLeft => 'Balayer vers la gauche ←';

  @override
  String get settingsSwipeRight => 'Balayer vers la droite →';

  @override
  String get settingsMoveSnakeUp => 'Déplacer le serpent vers le haut';

  @override
  String get settingsMoveSnakeDown => 'Déplacer le serpent vers le bas';

  @override
  String get settingsMoveSnakeLeft => 'Déplacer le serpent vers la gauche';

  @override
  String get settingsMoveSnakeRight => 'Déplacer le serpent vers la droite';

  @override
  String get settingsGameModeLocked =>
      'Terminez la partie en cours pour changer de mode';

  @override
  String get settingsEasyNote =>
      'Pièces, XP et succès comptent toujours en Facile — seuls les records et classements sont en pause.';

  @override
  String get settingsDifficultyLocked =>
      'Terminez la partie en cours pour changer la difficulté.';

  @override
  String get settingsBoardSizeLocked =>
      'Terminez la partie en cours pour changer la taille du plateau';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Durée d\'affichage de l\'explication du crash';

  @override
  String get settingsScreenShake => 'Secousse d\'écran';

  @override
  String get settingsScreenShakeSubtitle =>
      'Secouer l\'écran lors des collisions et événements';

  @override
  String get settingsBrowseThemes => 'PARCOURIR LES THÈMES';

  @override
  String get settingsSnakeTrail => 'Effets de traînée';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Activer les traînées de particules derrière le serpent';

  @override
  String get settingsSectionDisplay => 'AFFICHAGE';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'jusqu’à $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Lecture de votre écran…';

  @override
  String get settingsDisplayCurrentCaption =>
      'La fréquence à laquelle votre écran se rafraîchit en ce moment.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Votre téléphone maintient Snake Classic à $rate Hz. Pour aller plus haut, réglez la fréquence de rafraîchissement de l\'écran sur Élevée dans les paramètres d\'affichage du téléphone.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'L’économiseur de batterie est activé, votre écran peut donc rester à sa fréquence standard jusqu’à ce que vous le désactiviez.';

  @override
  String get settingsDisplayThermalNote =>
      'Votre appareil est chaud. Il peut conserver une fréquence plus basse le temps de refroidir, c’est normal.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Cet écran fonctionne à une seule fréquence d’affichage : il n’y a donc rien à débloquer ici. Le jeu est déjà aussi fluide que possible sur cet appareil.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic tourne à 60 Hz, sauf si vous activez la fréquence plus élevée dans Son & sensations. Les fréquences plus élevées sont plus fluides et consomment plus de batterie, et l’économie d’énergie de votre appareil reste toujours prioritaire.';

  @override
  String get settingsDisplaySupportedTitle => 'CET ÉCRAN';

  @override
  String get settingsNotifDailyReminder => 'Rappel quotidien';

  @override
  String get settingsNotifTournament => 'Alertes de tournoi';

  @override
  String get settingsNotifAchievement => 'Succès débloqués';

  @override
  String get settingsNotifSocial => 'Actualités sociales';

  @override
  String get settingsNotifSpecialEvents => 'Événements spéciaux';

  @override
  String get settingsNotSet => 'Non défini';

  @override
  String get settingsUsername => 'Nom d\'utilisateur';

  @override
  String get settingsGuestAccount => 'Compte invité';

  @override
  String get accountSwitchTitle => 'Se connecter à un compte existant ?';

  @override
  String get accountSwitchBody =>
      'Si ce compte a déjà joué à Snake Classic, sa progression est restaurée et devient celle que tu gardes. Les pièces, scores et statistiques de cet appareil ne sont pas transférés.\n\nPour conserver la progression de cet appareil, utilise un compte avec lequel tu n\'as jamais joué.';

  @override
  String get accountSwitchConfirm => 'Se connecter quand même';

  @override
  String get settingsAuthenticatedAccount => 'Compte authentifié';

  @override
  String get accountNotBackedUpTitle => 'Aucune sauvegarde';

  @override
  String get accountNotBackedUpBody =>
      'Cette progression est liée à cette installation. Connecte-toi pour la récupérer après une réinstallation ou sur un nouveau téléphone.';

  @override
  String get settingsChangeUsername => 'CHANGER DE NOM D\'UTILISATEUR';

  @override
  String get settingsGuestSignInHint =>
      'Connectez-vous pour garder votre progression et jouer avec des amis';

  @override
  String get settingsUsernameVisibleHint =>
      'Votre nom d\'utilisateur est visible par vos amis et dans les classements';

  @override
  String get settingsReplayTutorial => 'REVOIR LE TUTORIEL';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Revoir la visite d\'accueil ou le tutoriel du jeu';

  @override
  String get settingsAboutCredits => 'À PROPOS ET CRÉDITS';

  @override
  String get settingsAboutCreditsSubtitle =>
      'Version de l\'app, crédits et liens';

  @override
  String get settingsRateApp => 'NOTER SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Le jeu vous plaît ? Laissez un avis sur l\'App Store';

  @override
  String get settingsRateAppSubtitle =>
      'Le jeu vous plaît ? Laissez-nous un avis !';

  @override
  String get settingsAdPrivacy => 'CONFIDENTIALITÉ ET PUBLICITÉS';

  @override
  String get settingsAdPrivacySubtitle =>
      'Gérer le consentement aux publicités personnalisées';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Les options de confidentialité publicitaire sont indisponibles pour le moment.';

  @override
  String get settingsReplayDialogTitle => 'Revoir le tutoriel';

  @override
  String get settingsReplayDialogBody =>
      'Quel tutoriel souhaitez-vous revoir ?';

  @override
  String get settingsHomeTour => 'Visite d\'accueil';

  @override
  String get settingsGameTutorial => 'Tutoriel du jeu';

  @override
  String get settingsPrivacyPolicyTitle => 'Politique de confidentialité';

  @override
  String get settingsPrivacyPolicyButton => 'POLITIQUE DE CONFIDENTIALITÉ';

  @override
  String get settingsTermsTitle => 'Conditions d\'utilisation';

  @override
  String get settingsTermsButton => 'CONDITIONS D\'UTILISATION';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Le paiement est débité de votre compte App Store à la confirmation de l\'achat. L\'abonnement est renouvelé automatiquement au même tarif et pour la même durée, sauf s\'il est résilié au moins 24 heures avant la fin de la période en cours. Gérez-le ou résiliez-le à tout moment dans les réglages de votre compte après l\'achat.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Le paiement est débité de votre compte Google Play à la confirmation de l\'achat. L\'abonnement est renouvelé automatiquement au même tarif et pour la même durée, sauf s\'il est résilié au moins 24 heures avant la fin de la période en cours. Gérez-le ou résiliez-le à tout moment dans les paramètres d\'abonnement Google Play après l\'achat.';

  @override
  String get legalTermsEulaLink => 'Conditions d\'utilisation (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Changer de nom d\'utilisateur';

  @override
  String get settingsCurrentLabel => 'Actuel :';

  @override
  String get settingsUsernameDialogBody =>
      'Choisissez un nom d\'utilisateur unique qui vous représente dans le jeu.';

  @override
  String get settingsEnterNewUsername =>
      'Saisissez le nouveau nom d\'utilisateur';

  @override
  String get settingsUsernameRules =>
      '• 3-20 caractères\n• Doit commencer par une lettre\n• Lettres, chiffres et tirets bas uniquement';

  @override
  String get settingsUsernameUpdateFailed =>
      'Échec de la mise à jour du nom d\'utilisateur';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nom d\'utilisateur remplacé par « $name »';
  }

  @override
  String get settingsUpdate => 'Mettre à jour';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Statut premium';

  @override
  String get settingsActiveSubscription => 'Abonnement actif';

  @override
  String get settingsUnlockPremium => 'Débloquez les fonctionnalités premium';

  @override
  String settingsRenews(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Passer à Pro';

  @override
  String get settingsRestorePurchases => 'Restaurer les achats';

  @override
  String get settingsPurchaseHistory => 'Historique d\'achats';

  @override
  String get settingsSnakeCosmetics => 'Styles de serpent';

  @override
  String get settingsBattlePass => 'Passe de combat';

  @override
  String settingsTier(int tier) {
    return 'Palier $tier';
  }

  @override
  String get settingsRestoring => 'Restauration des achats...';

  @override
  String get settingsRestored => 'Achats restaurés avec succès !';

  @override
  String get settingsRestoreFailed =>
      'Échec de la restauration des achats. Veuillez réessayer.';

  @override
  String get settingsNoPurchases => 'Aucun achat trouvé';

  @override
  String get settingsUnknown => 'Inconnu';

  @override
  String settingsStatusLine(String status) {
    return 'Statut : $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Date : $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Achat n° $number';
  }

  @override
  String get settingsDataParseError => 'Erreur de lecture des données';

  @override
  String get settingsClose => 'Fermer';

  @override
  String get settingsHistoryLoadFailed =>
      'Impossible de charger l\'historique d\'achats';

  @override
  String get settingsUnknownDate => 'Date inconnue';

  @override
  String get mpLobbyNoFriends =>
      'Pas encore d\'amis — ajoutez-en depuis l\'écran Amis !';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Invitez un ami dans le salon $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Invitation envoyée à $name !';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Impossible d\'envoyer l\'invitation — réessayez';

  @override
  String get mpLobbyOffline =>
      'Vous êtes hors ligne. Le multijoueur nécessite Internet.';

  @override
  String get mpLobbyGo => 'GO !';

  @override
  String get mpLobbyGetReady => 'Préparez-vous !';

  @override
  String get mpLobbyRoomCodeCopied => 'Code du salon copié !';

  @override
  String get mpLobbyFinding => 'RECHERCHE...';

  @override
  String get mpLobbySearching => 'RECHERCHE DE JOUEURS...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count joueurs',
      one: '$count joueur',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Position dans la file : $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'CONNEXION PERDUE';

  @override
  String get mpLobbyConnectionLostBody =>
      'Votre connexion a été coupée pendant la recherche.\nVérifiez le Wi-Fi ou les données mobiles et réessayez.';

  @override
  String get mpLobbyTimedOutTitle => 'PAS ENCORE DE PARTIE';

  @override
  String get mpLobbyTimedOutBody =>
      'Cette recherche a duré plus longtemps que prévu.\nRéessayez — une partie est généralement trouvée en moins d\'une minute.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Connexion perdue — reconnexion en attente…';

  @override
  String get mpLobbyUnreachableTitle => 'MATCHMAKING INJOIGNABLE';

  @override
  String get mpLobbyUnreachableBody =>
      'Impossible de contacter le serveur.\nVérifiez votre connexion et réessayez.';

  @override
  String get mpLobbyGoBack => 'RETOUR';

  @override
  String get mpLobbyTryAgain => 'RÉESSAYER';

  @override
  String get mpLobbyJoinRoom => 'REJOINDRE UN SALON';

  @override
  String get mpLobbyEnterRoomCode => 'Saisissez le code du salon';

  @override
  String get mpLobbyWaitingForPlayer => 'En attente d\'un joueur...';

  @override
  String get mpLobbyStartGame => 'LANCER LA PARTIE';

  @override
  String get mpLobbyWaitingForHost => 'En attente du lancement par l\'hôte...';

  @override
  String get mpLobbyReadyDone => 'PRÊT !';

  @override
  String get mpModeClassicDesc => 'Bataille de serpents traditionnelle';

  @override
  String get mpModeSpeedDesc => 'La vitesse augmente avec le temps';

  @override
  String get mpModeSurvivalDesc => 'Le dernier serpent en vie gagne';

  @override
  String get mpModePowerUpDesc => 'Des power-ups partout !';

  @override
  String get mpStatusWaiting => 'En attente';

  @override
  String get mpStatusReady => 'Prêt';

  @override
  String get mpStatusPlaying => 'En jeu';

  @override
  String get mpStatusCrashed => 'Écrasé';

  @override
  String get mpStatusDisconnected => 'Déconnecté';

  @override
  String get goNoAdAvailable =>
      'Aucune pub disponible pour l\'instant, réessayez bientôt';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Pièces doublées — +$count pièces bonus !';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count pièces bonus pour le visionnage !';
  }

  @override
  String goClaimedTotal(Object count) {
    return '$count pièces récupérées des défis quotidiens !';
  }

  @override
  String get goRibbonTournamentSubmitted => 'SCORE DE TOURNOI ENVOYÉ !';

  @override
  String get goRibbonTournamentFailed =>
      'SCORE NON ENVOYÉ — VÉRIFIEZ LA CONNEXION';

  @override
  String get goRibbonTournamentSubmitting => 'ENVOI DU SCORE DE TOURNOI…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Courte pub avant ta prochaine partie · +$count pièces';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Une courte pub avant ta prochaine partie';

  @override
  String get adBreakStarting => 'La pub commence…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Pièces';

  @override
  String get storeTabThemes => 'Thèmes';

  @override
  String get storeTabSkins => 'Skins';

  @override
  String get storeTabTrails => 'Traînées';

  @override
  String get storeTabPowerUps => 'Power-Ups';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'BONUS ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Abonnez-vous avant la fin de votre Pro gratuit';

  @override
  String get storeMonthly => 'Mensuel';

  @override
  String get storeYearly => 'Annuel';

  @override
  String get storePerMonth => '/mois';

  @override
  String get storePerYear => '/an';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days jours d\'essai gratuit';
  }

  @override
  String get storeStartFreeTrial => 'Commencer l\'essai gratuit';

  @override
  String storePlanDisplayName(Object title) {
    return 'formule $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Vérification…';

  @override
  String get storeYoureOnFreePro => 'Vous avez le Pro gratuit !';

  @override
  String get storeFreePro => 'Pro gratuit';

  @override
  String get storeProMonthly => 'Pro Mensuel';

  @override
  String get storeKeepPro => 'Garder le Pro — S\'abonner';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Se termine bientôt';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Se termine dans ${days}j ${hours}h';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Se termine dans ${hours}h ${minutes}min';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Se termine dans ${minutes}min';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Achat de $name en cours...';
  }

  @override
  String get storeSubNotAvailable =>
      'Abonnement indisponible. Réessayez plus tard.';

  @override
  String get storePurchaseFailed => 'Achat échoué. Veuillez réessayer.';

  @override
  String get storePurchasePending =>
      'Paiement en attente. Votre achat sera débloqué dès que la boutique l\'aura confirmé.';

  @override
  String get storeBuyCoins => 'Acheter des Pièces Snake';

  @override
  String get storeEarnFreeCoins => 'Gagner des pièces gratuites';

  @override
  String get storeEarnPlay => 'Jouer une partie';

  @override
  String get storeEarnPlayReward => '5 pièces par partie';

  @override
  String get storeEarnDaily => 'Connexion quotidienne';

  @override
  String get storeEarnDailyReward => '10-50 pièces par jour';

  @override
  String get storeEarnAchievements => 'Succès';

  @override
  String get storeEarnAchievementsReward => '25-100 pièces';

  @override
  String get storeEarnTournaments => 'Tournois';

  @override
  String get storeEarnTournamentsReward => '100+ pièces';

  @override
  String get storePopularBadge => 'POPULAIRE';

  @override
  String storeBuyItem(Object name) {
    return 'Acheter $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Acheter $coins pour $price ?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Acheter - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Achat de $name en cours...';
  }

  @override
  String get storeProductNotAvailable =>
      'Produit indisponible. Réessayez plus tard.';

  @override
  String get storeUnlockedWithPro => 'Débloqué avec Pro';

  @override
  String get storeIncludedWithPro => 'Inclus avec Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Tous les thèmes ici sont à vous avec votre abonnement.';

  @override
  String get storeProBannerThemesUpsell =>
      'Abonnez-vous à Pro pour débloquer tous les thèmes — aucun achat séparé.';

  @override
  String get storeProBannerSkinsOwned =>
      'Toutes les skins ici sont à vous avec votre abonnement.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Abonnez-vous à Pro pour débloquer toutes les skins — aucun achat séparé.';

  @override
  String get storeProBannerTrailsOwned =>
      'Toutes les traînées ici sont à vous avec votre abonnement.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Abonnez-vous à Pro pour débloquer toutes les traînées — aucun achat séparé.';

  @override
  String get storePremiumThemes => 'Thèmes premium';

  @override
  String get storeFreeThemes => 'Thèmes gratuits';

  @override
  String get storeFreeThemesSubtitle =>
      'Toujours disponibles — revenez-y quand vous voulez.';

  @override
  String get storeAllThemesBundle => 'Pack Tous les Thèmes';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Les 6 thèmes premium · économisez 33 %';

  @override
  String get storeRemoveAdsTitle => 'Supprimer les pubs';

  @override
  String get storeRemoveAdsSubtitle =>
      'Achat unique · plus de bannières ni de pubs plein écran. Les pubs bonus restent facultatives.';

  @override
  String get storeRemoveAdsOwned => 'PUBS SUPPRIMÉES';

  @override
  String get storePillVerifying => 'VÉRIFICATION';

  @override
  String get storePillOwned => 'ACQUIS';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRATUIT';

  @override
  String get storePillActive => 'ACTIF';

  @override
  String get storePillApply => 'APPLIQUER';

  @override
  String get storeThemeDescClassic => 'Le look d\'origine';

  @override
  String get storeThemeDescModern => 'Épuré et minimaliste';

  @override
  String get storeThemeDescNeon => 'Nuits de néon lumineuses';

  @override
  String get storeThemeDescRetro => 'Arcade néon années 80';

  @override
  String get storeThemeDescSpace => 'Champ d\'étoiles cosmique';

  @override
  String get storeThemeDescOcean => 'Bleus des profondeurs';

  @override
  String get storeThemeDescCyberpunk => 'Cyan électrique et rose';

  @override
  String get storeThemeDescForest => 'Jungle émeraude éclatante';

  @override
  String get storeThemeDescDesert => 'Canyon et cactus turquoise';

  @override
  String get storeThemeDescCrystal => 'Bleu cristallin glacé';

  @override
  String get storeThemeDescMiamiNights =>
      'Néons du couchant et nuits sous les palmiers';

  @override
  String get promoMiamiTitle => 'NOUVEAU THÈME';

  @override
  String promoMiamiBody(String date) {
    return 'Le plus gros lancement de jeu de l\'année mérite un coucher de soleil. Nuits de Miami est là : néons, palmiers et un serpent rose. Gratuit pour tous jusqu\'au $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Vraiment ? C\'est gratuit maintenant, et à vous jusqu\'au $date. Ensuite, il sera payant.';
  }

  @override
  String get promoMiamiSureYes => 'D\'accord, j\'essaie';

  @override
  String get promoMiamiSureNo => 'Non merci';

  @override
  String get promoMiamiTry => 'Essayer gratuitement';

  @override
  String promoSleightherBody(String date) {
    return 'De la neige, des sapins et des guirlandes sur le plateau. Sleighther est gratuit pour tous jusqu\'au $date, puis il disparaît.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Gratuit pour tous jusqu\'au $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Débloquer $name pour $price ?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Vérification de l\'achat de $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Thème indisponible. Réessayez plus tard.';

  @override
  String get storeItemNotAvailable =>
      'Article indisponible. Réessayez plus tard.';

  @override
  String storeEquippedToast(Object name) {
    return '$name équipé';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Débloquer $name pour de bon contre $coins pièces ?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name est à toi ! Équipé.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Il te manque $coins pièces.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Tes dernières pièces sont encore en cours de synchronisation. Réessaie dans un instant.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Ce prix vient de changer. Vérifie le nouveau prix et réessaie.';

  @override
  String get storeWeeklyPicks => 'La sélection de la semaine';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Même sélection et mêmes prix pour tous. Nouvelle sélection le $date.';
  }

  @override
  String get storeWeeklySale => 'PROMO';

  @override
  String get storeCoinLadder => 'Plus contre des pièces';

  @override
  String coinGoalAffordable(String item) {
    return 'À ta portée : $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ pour $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Acheter avec des pièces nécessite une connexion Internet.';

  @override
  String get storePriceNoticeOfflineChip => 'HORS LIGNE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Vous êtes hors ligne. Les achats nécessitent une connexion Internet.';

  @override
  String get storeOfflineUsdNotice =>
      'Vous êtes hors ligne : les prix sont affichés en dollars américains et peuvent différer de votre prix local. Les achats nécessitent une connexion Internet.';

  @override
  String get storeUsdPricesNotice =>
      'Les prix de la boutique n\'ont pas pu être chargés : ils sont affichés en dollars américains et peuvent différer de votre prix local.';

  @override
  String get storePurchaseNeedsConnection =>
      'Impossible de joindre la boutique pour le moment. Vérifiez votre connexion Internet et réessayez.';

  @override
  String get storeCoinCosmeticBusy =>
      'La boutique est occupée. Rien n\'a été débité, réessaie.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Cet objet ne peut pas être acheté avec des pièces pour le moment.';

  @override
  String get dbItemSpeedBoost => 'Boost de Vitesse';

  @override
  String get dbItemXpBoost => 'XP de Saison ×2 · 24 h';

  @override
  String get dbItemThemeDay => 'Thème premium · 1 jour';

  @override
  String get storeTrialStart => 'Essai 1 jour · 2 pubs';

  @override
  String get storeTrialOneLeft => 'Essai 1 jour · encore 1 pub';

  @override
  String get storeTrialHalfToast =>
      'Encore une pub et il est à toi pour une journée.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name est à toi pendant 24 heures !';
  }

  @override
  String get storePreview => 'Aperçu';

  @override
  String get storePreviewTitle => 'Aperçu';

  @override
  String get storePreviewInGame => 'En jeu';

  @override
  String get storePreviewHome => 'Accueil';

  @override
  String get storePreviewNote =>
      'Juste un aperçu. Rien ne change tant que tu ne l\'achètes pas ou ne l\'appliques pas.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Réessaie dans $days j';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'À toi encore $hours h · achète-le pour le garder';
  }

  @override
  String bpXpBoostActive(int hours) {
    return 'XP ×2 · ${hours}h restantes';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Boost de Vitesse gratuit ajouté à votre inventaire !';

  @override
  String get storeWatchAdTitle => 'Regarder une pub — Boost de Vitesse gratuit';

  @override
  String get storeWatchAdReady =>
      'Ajoute 1 Boost de Vitesse à votre équipement';

  @override
  String get storeWatchAdNotReady => 'Aucune pub disponible pour l\'instant';

  @override
  String get puSpeedBoostDesc =>
      'Serpent plus rapide et points doublés pendant 9 secondes (sans points bonus en tournoi).';

  @override
  String get puInvincibilityDesc =>
      'Traversez les murs et vous-même pendant 8 secondes.';

  @override
  String get puScoreMultiplierDesc => 'Points doublés pendant 13 secondes.';

  @override
  String get puSlowMotionDesc =>
      'Ralentit le jeu pour plus de précision (10 secondes).';

  @override
  String get puMagnet => 'Aimant';

  @override
  String get puMagnetDesc =>
      'Attire la nourriture proche dans ta bouche (10 secondes).';

  @override
  String get puRewind => 'Retour arrière';

  @override
  String get puRewindDesc =>
      'Gardé jusqu\'à ton prochain crash, puis te ramène 2 secondes en arrière. Une fois par partie.';

  @override
  String get storePowerUpsInfo =>
      'Achetez avec des pièces, puis armez-en un dans ÉQUIPEMENT sur l\'écran Préparation avant une partie — il s\'active 5 s après le départ.';

  @override
  String get storePowerUps => 'Power-Ups';

  @override
  String get storePowerUpBundles => 'Packs de power-ups';

  @override
  String get storeBundlesSubtitle =>
      'Débloquez plusieurs types de power-ups à prix réduit.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Pièces insuffisantes !';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Acheter 1 $name pour $cost pièces ?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Acheter - $cost pièces';
  }

  @override
  String get storePurchaseFailedRetry => 'Achat échoué. Réessayez.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name ajouté à votre équipement !';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count pièces';
  }

  @override
  String get storeBuyUpper => 'ACHETER';

  @override
  String get storeNeedCoins => 'PIÈCES REQUISES';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name débloqué !';
  }

  @override
  String get modeClassic => 'Classique';

  @override
  String get modeZen => 'Mode Zen';

  @override
  String get modeSpeedChallenge => 'Défi de Vitesse';

  @override
  String get modeMultiFood => 'Multi-nourriture';

  @override
  String get modeSurvival => 'Survie';

  @override
  String get modeTimeAttack => 'Contre-la-montre';

  @override
  String get modePowerUpMadness => 'Folie Power-Ups';

  @override
  String get modePerfectGame => 'Partie Parfaite';

  @override
  String get modeClassicDesc => 'Le jeu du serpent classique avec des murs';

  @override
  String get modeZenDesc => 'Pas de murs - le serpent traverse l\'écran';

  @override
  String get modeSpeedChallengeDesc =>
      'La vitesse augmente rapidement pour un défi maximal';

  @override
  String get modeMultiFoodDesc =>
      'Plusieurs nourritures apparaissent à la fois';

  @override
  String get modeSurvivalDesc =>
      'Survivez le plus longtemps possible avec des vies limitées';

  @override
  String get modeTimeAttackDesc =>
      'Marquez un maximum de points en temps limité';

  @override
  String get modePowerUpMadnessDesc =>
      'Les power-ups apparaissent bien plus souvent — embrassez le chaos';

  @override
  String get modePerfectGameDesc =>
      'Ne croisez jamais votre propre trace. Un pas sur une case visitée termine la partie.';

  @override
  String get diffEasy => 'Facile';

  @override
  String get diffNormal => 'Normal';

  @override
  String get diffHard => 'Difficile';

  @override
  String get diffEasyDesc =>
      'Un serpent plus lent au départ. Les scores restent hors des classements.';

  @override
  String get diffNormalDesc => 'Le rythme original de Snake Classic.';

  @override
  String get diffHardDesc => 'Commence vite et ne fait qu\'accélérer.';

  @override
  String get themeClassic => 'Classique';

  @override
  String get themeModern => 'Moderne';

  @override
  String get themeNeon => 'Néon';

  @override
  String get themeRetro => 'Rétro';

  @override
  String get themeSpace => 'Espace';

  @override
  String get themeOcean => 'Océan';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Forêt';

  @override
  String get themeDesert => 'Désert';

  @override
  String get themeCrystal => 'Cristal';

  @override
  String get themeMiamiNights => 'Nuits de Miami';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Thème d\'hiver limité : neige et guirlandes lumineuses';

  @override
  String get sleightherNotifTitle => 'Sleighther est arrivé ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Un thème d\'hiver gratuit, jusqu\'au $date seulement. Touchez pour l\'essayer.';
  }

  @override
  String get dpadLeft => 'Gauche';

  @override
  String get dpadCenter => 'Centre';

  @override
  String get dpadRight => 'Droite';

  @override
  String get mpModeClassicBattle => 'Bataille Classique';

  @override
  String get mpModeSpeedRun => 'Course de Vitesse';

  @override
  String get mpModeSurvivalMode => 'Mode Survie';

  @override
  String get mpModePowerUpMadnessName => 'Folie Power-Ups';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get pfSigningOut => 'Déconnexion...';

  @override
  String get pfStatistics => 'Statistiques';

  @override
  String get pfReplays => 'Replays';

  @override
  String get pfLoadingStats => 'Chargement des stats...';

  @override
  String get pfPowerUps => 'Power-ups';

  @override
  String get pfUpgradeTitle => 'Passer à un compte Google';

  @override
  String get pfUpgradeSubtitle =>
      'Sauvegardez votre progression et synchronisez entre appareils';

  @override
  String get pfBenefitSync => 'Synchroniser la progression';

  @override
  String get pfBenefitSyncSub => 'entre appareils';

  @override
  String get pfBenefitLeaderboards => 'Classements mondiaux';

  @override
  String get pfBenefitLeaderboardsSub => 'affrontez le monde entier';

  @override
  String get pfBenefitSocial => 'Amis et social';

  @override
  String get pfBenefitSocialSub => 'connectez-vous aux autres';

  @override
  String get pfSignInGoogle => 'Se connecter avec Google';

  @override
  String get pfSignInApple => 'Se connecter avec Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replays enregistrés',
      one: '$count replay enregistré',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Gestion du compte';

  @override
  String get pfSignOut => 'Se déconnecter';

  @override
  String get pfDeleteAccount => 'Supprimer le compte';

  @override
  String get pfDangerZone => 'ZONE DE DANGER';

  @override
  String get pfDangerZoneNote =>
      'Supprime définitivement votre compte et votre progression. Action irréversible.';

  @override
  String get pfAppleUpgradeSuccess =>
      'Compte migré vers Apple avec succès ! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Cet identifiant Apple a déjà un compte. Déconnectez-vous puis connectez-vous avec Apple.';

  @override
  String get pfUpgradeFailed =>
      'Échec de la migration du compte. Veuillez réessayer.';

  @override
  String get pfUpgradeError =>
      'Une erreur est survenue pendant la migration du compte.';

  @override
  String get pfGoogleUpgradeSuccess =>
      'Compte migré vers Google avec succès ! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Supprimer le compte ?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Ceci supprime définitivement votre compte et tout ce qui y est rattaché :\n\n• Meilleurs scores et statistiques\n• Pièces et articles achetés\n• Thèmes, skins, traînées et power-ups\n• Progression du passe de combat et des défis\n• Entrées de classement et amis\n\nCette action est irréversible. Les abonnements actifs doivent être annulés séparément dans les réglages de $storeName.';
  }

  @override
  String get pfAppStore => 'l\'App Store';

  @override
  String get pfDeviceAppStore => 'la boutique d\'applications de l\'appareil';

  @override
  String get pfAccountDeleted => 'Votre compte a été définitivement supprimé.';

  @override
  String get pfDeleteFailed =>
      'Impossible de supprimer votre compte. Vérifiez votre connexion et réessayez.';

  @override
  String get pfDeleteForever => 'Supprimer définitivement';

  @override
  String get pfSignOutBody =>
      'Voulez-vous vraiment vous déconnecter ?\n\nVotre progression sera conservée si vous êtes connecté avec Google.';

  @override
  String get pfSignedOut => 'Déconnexion réussie 👋';

  @override
  String get stLoading => 'Chargement des statistiques...';

  @override
  String get stPerformanceOverview => 'Aperçu des performances';

  @override
  String get stTotalGames => 'Parties totales';

  @override
  String get stWinStreak => 'Série de victoires';

  @override
  String get stGameActivity => 'Activité de jeu';

  @override
  String get stLongestGame => 'Partie la plus longue';

  @override
  String get stHighestLevel => 'Niveau le plus haut';

  @override
  String get stPerfectGames => 'Parties parfaites';

  @override
  String get stFoodPowerUps => 'Nourriture et power-ups';

  @override
  String get stPowerUpsUsed => 'Power-ups utilisés';

  @override
  String get stFavoriteFood => 'Nourriture favorite';

  @override
  String get stFavoritePowerUp => 'Power-up favori';

  @override
  String get stPerformanceTrends => 'Tendances de performance';

  @override
  String get stOverallTrend => 'Tendance générale';

  @override
  String get stRecentAverage => 'Moyenne récente';

  @override
  String get stBestRecent => 'Meilleur récent';

  @override
  String get stConsistency => 'Régularité';

  @override
  String get stPlayPatterns => 'Habitudes de jeu (7 derniers jours)';

  @override
  String get stWeeklyTime => 'Temps hebdomadaire';

  @override
  String get stMostActiveDay => 'Jour le plus actif';

  @override
  String get stDailyActivity => 'Activité quotidienne';

  @override
  String get stAchievementProgress => 'Progression des succès';

  @override
  String get stResetStatistics => 'RÉINITIALISER LES STATS';

  @override
  String get stResetTitle => 'Réinitialiser les statistiques ?';

  @override
  String get stResetBody =>
      'Ceci supprimera définitivement toutes vos statistiques de jeu. Cette action est irréversible.';

  @override
  String get stReset => 'Réinitialiser';

  @override
  String get stNA => 'N/A';

  @override
  String get stExcellent => 'Excellent';

  @override
  String get stGood => 'Bon';

  @override
  String get stFair => 'Correct';

  @override
  String get stPoor => 'Faible';

  @override
  String get stNone => 'Aucun';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dernières parties',
      one: 'dernière partie',
    );
    return 'Progression ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent terminé';
  }

  @override
  String get stInsights => 'Analyses de performance';

  @override
  String get stInsightPlayMore =>
      'Jouez plus de parties pour obtenir des analyses de performance !';

  @override
  String get stInsightImproving => 'Bravo ! Vos performances sont en hausse.';

  @override
  String get stInsightAboveAverage =>
      'Vos parties récentes sont bien au-dessus de votre moyenne.';

  @override
  String get stInsightDeclined =>
      'Vos performances ont baissé récemment. Pensez à vous entraîner davantage.';

  @override
  String get stInsightPractice =>
      'Concentrez-vous sur l\'évitement des collisions et l\'anticipation de vos mouvements.';

  @override
  String get stInsightStable =>
      'Vos performances sont stables. Mettez-vous au défi de progresser !';

  @override
  String get stInsightPotential =>
      'Vous avez un potentiel de gros scores - travaillez la régularité.';

  @override
  String get stInsightSolid =>
      'Vous maintenez de solides performances sur vos parties récentes.';

  @override
  String get frTitle => 'Amis';

  @override
  String get frBlockedUsers => 'Utilisateurs bloqués';

  @override
  String get frSearchHint => 'Rechercher par nom ou e-mail...';

  @override
  String get frSearching => 'Recherche...';

  @override
  String get frSearchTitle => 'Rechercher des amis';

  @override
  String get frSearchSubtitle =>
      'Saisissez un nom ou un e-mail pour trouver des amis';

  @override
  String get frNoUsersFound => 'Aucun utilisateur trouvé';

  @override
  String get frNoUsersFoundSub => 'Essayez avec un autre nom ou e-mail';

  @override
  String get frRequests => 'Demandes';

  @override
  String get frSearch => 'Recherche';

  @override
  String get frNoCacheYet => 'Pas encore de cache';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Mis à jour $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · échec de l\'actualisation, touchez pour réessayer';
  }

  @override
  String get frJustNow => 'à l\'instant';

  @override
  String frSecondsAgo(Object count) {
    return 'il y a ${count}s';
  }

  @override
  String frMinutesAgo(Object count) {
    return 'il y a ${count}min';
  }

  @override
  String frHoursAgo(Object count) {
    return 'il y a ${count}h';
  }

  @override
  String frDaysAgo(Object count) {
    return 'il y a ${count}j';
  }

  @override
  String get frLoadingFriends => 'Chargement des amis...';

  @override
  String get frNoFriendsYet => 'Pas encore d\'amis';

  @override
  String get frNoFriendsSub => 'Recherchez des joueurs à ajouter en amis !';

  @override
  String get frNoRequests => 'Aucune demande d\'ami';

  @override
  String get frNoRequestsSub => 'Les demandes d\'ami apparaîtront ici';

  @override
  String get frChallengeMenu => 'Défier en match';

  @override
  String get frViewProfile => 'Voir le profil';

  @override
  String get frRemoveFriend => 'Retirer l\'ami';

  @override
  String get frBlockUser => 'Bloquer l\'utilisateur';

  @override
  String frReceivedHeader(Object count) {
    return 'Reçues ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Envoyées ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties',
      one: '$count partie',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Envoyée $date';
  }

  @override
  String get frPending => 'En attente';

  @override
  String get frCancelRequest => 'Annuler la demande';

  @override
  String get frReject => 'Refuser';

  @override
  String get frAccept => 'Accepter';

  @override
  String get frAlreadyFriends => '✓ Amis';

  @override
  String get frAddFriend => 'Ajouter';

  @override
  String get frSendRequestFailed =>
      'Impossible d\'envoyer la demande — vérifiez votre connexion et réessayez';

  @override
  String get frAcceptFailed =>
      'Impossible d\'accepter la demande — vérifiez votre connexion et réessayez';

  @override
  String get frRejectFailed =>
      'Impossible de refuser la demande — vérifiez votre connexion et réessayez';

  @override
  String get frCancelFailed =>
      'Impossible d\'annuler la demande — vérifiez votre connexion et réessayez';

  @override
  String get frBlockFailed =>
      'Impossible de bloquer cet utilisateur — vérifiez votre connexion et réessayez';

  @override
  String get frSignInSocial =>
      'Connectez-vous pour ajouter des amis et utiliser les fonctions sociales';

  @override
  String get frRequestSent => 'Demande d\'ami envoyée !';

  @override
  String get frRequestAccepted => 'Demande d\'ami acceptée !';

  @override
  String get frRequestRejected => 'Demande d\'ami refusée';

  @override
  String get frRequestCancelled => 'Demande d\'ami annulée';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Défi envoyé à $name !';
  }

  @override
  String get frChallengeFailed => 'Impossible d\'envoyer le défi — réessayez';

  @override
  String frBlocked(Object name) {
    return '$name bloqué';
  }

  @override
  String frUnblocked(Object name) {
    return '$name débloqué';
  }

  @override
  String get frUnblockFailed => 'Impossible de débloquer — réessayez';

  @override
  String frRemoved(Object name) {
    return '$name retiré de vos amis';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Bloquer $name ?';
  }

  @override
  String get frBlockBody =>
      'Cette personne sera retirée de vos amis et ne pourra plus vous envoyer de demandes d\'ami ni de défis. Elle ne sera pas notifiée.';

  @override
  String get frBlock => 'Bloquer';

  @override
  String get frNoBlocked => 'Vous n\'avez bloqué personne.';

  @override
  String get frUnblock => 'Débloquer';

  @override
  String frHighScoreLine(Object score) {
    return 'Meilleur score : $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Parties totales : $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Niveau : $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Statut : « $status »';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Retirer $name de votre liste d\'amis ?';
  }

  @override
  String get frRemove => 'Retirer';

  @override
  String get frLeaderboardSubtitle => 'Affrontez vos amis';

  @override
  String get frLoadingLeaderboard => 'Chargement du classement...';

  @override
  String frRankBadge(Object rank) {
    return 'n° $rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Ajoutez des amis pour voir votre classement privé !';

  @override
  String get frAddFriends => 'Ajouter des amis';

  @override
  String get tnTitle => 'Tournois';

  @override
  String get tnActive => 'Actifs';

  @override
  String get tnHistory => 'Historique';

  @override
  String get tnMyStats => 'Mes stats';

  @override
  String get tnLoading => 'Chargement des tournois...';

  @override
  String get tnNoActive => 'Aucun tournoi actif';

  @override
  String get tnNoActiveSub => 'Revenez plus tard pour de nouveaux tournois !';

  @override
  String get tnNoHistory => 'Aucun historique de tournoi';

  @override
  String get tnNoHistorySub =>
      'Participez à des tournois pour voir votre historique !';

  @override
  String get tnNoStats => 'Aucune statistique de tournoi';

  @override
  String get tnNoStatsSub =>
      'Rejoignez des tournois pour suivre votre progression !';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max joueurs';
  }

  @override
  String get tnJoined => 'Inscrit';

  @override
  String tnBestScoreChip(Object score) {
    return 'Meilleur : $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Place n° $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count récompenses disponibles',
      one: '$count récompense disponible',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Voir les détails →';

  @override
  String get tnOverviewCard => 'Aperçu des tournois';

  @override
  String get tnWins => 'Victoires';

  @override
  String get tnTopThree => 'Top 3';

  @override
  String get tnBestScore => 'Meilleur score';

  @override
  String get tnDetailedStats => 'Statistiques détaillées';

  @override
  String get tnTotalAttempts => 'Tentatives totales';

  @override
  String get tnWinRate => 'Taux de victoire';

  @override
  String tnPercentValue(Object value) {
    return '$value %';
  }

  @override
  String get tnAvgPerformance => 'Performance moyenne';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent %';
  }

  @override
  String get tnNotFound => 'Tournoi introuvable';

  @override
  String get tnLoadFailed => 'Échec du chargement du tournoi';

  @override
  String get tnLoadingTournament => 'Chargement du tournoi...';

  @override
  String get tnGoBack => 'Retour';

  @override
  String get tnParticipating => 'Vous participez !';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Meilleur : $score • Tentatives : $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Place n° $rank';
  }

  @override
  String get tnOverview => 'Aperçu';

  @override
  String get tnLeaderboard => 'Classement';

  @override
  String get tnRules => 'Règles';

  @override
  String get tnLeaderboardFailed => 'Impossible de charger le classement';

  @override
  String get tnCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get tnNoParticipants => 'Pas encore de participants';

  @override
  String get tnBeFirst => 'Soyez le premier à participer !';

  @override
  String get tnDescription => 'Description';

  @override
  String get tnRewards => 'Récompenses';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentatives',
      one: '$count tentative',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Règles du tournoi';

  @override
  String get tnScoringSystem => 'Système de points';

  @override
  String get tnScoringBody =>
      'Votre meilleur score pendant la période du tournoi comptera pour le classement final. Vous pouvez jouer plusieurs fois pour l\'améliorer.';

  @override
  String get tnJoining => 'INSCRIPTION…';

  @override
  String get tnJoin => 'REJOINDRE LE TOURNOI';

  @override
  String get tnPlayNow => 'JOUER MAINTENANT';

  @override
  String get tnProUnlimited => 'Pro · Entrées illimitées';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Entrées restantes : $count';
  }

  @override
  String get tnNoEntries => 'Aucune entrée — touchez REJOINDRE pour acheter';

  @override
  String tnStarts(Object time) {
    return 'Commence $time';
  }

  @override
  String get tnRule1 =>
      'Jouez pendant la période du tournoi pour que vos scores comptent';

  @override
  String get tnRule2 =>
      'Vous pouvez jouer plusieurs fois - seul votre meilleur score compte';

  @override
  String get tnRule3 => 'Connexion requise pour participer';

  @override
  String get tnRule4 => 'Le classement final est déterminé à la fin du tournoi';

  @override
  String get tnRuleSpeed =>
      'La vitesse du jeu augmente rapidement tous les 10 points';

  @override
  String get tnRuleSurvival =>
      'Le score se base sur le temps de survie, pas la nourriture';

  @override
  String get tnRuleNoWalls =>
      'Le serpent traverse les bords de l\'écran au lieu de heurter les murs';

  @override
  String get tnRulePowerUps =>
      'Les power-ups apparaissent toutes les 5 secondes';

  @override
  String get tnRulePerfect =>
      'Toute collision met immédiatement fin à la partie';

  @override
  String get tnRuleClassic => 'Les règles classiques du serpent s\'appliquent';

  @override
  String get tnJoinSuccess => 'Inscription au tournoi réussie !';

  @override
  String get tnJoinFailed => 'Échec de l\'inscription au tournoi';

  @override
  String get tnJoinError => 'Erreur lors de l\'inscription au tournoi';

  @override
  String get tnTierBronze => 'Bronze';

  @override
  String get tnTierSilver => 'Argent';

  @override
  String get tnTierGold => 'Or';

  @override
  String get tnEntryRequired => 'Entrée requise';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Il vous faut une entrée $tier pour rejoindre ce tournoi.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Entrées $tier actuelles : $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Les abonnés Pro ont un accès illimité aux tournois.';

  @override
  String get tnFreeBronzeAdded => '🎉 Entrée Bronze gratuite ajoutée !';

  @override
  String get tnFreeEntryAd => 'Entrée gratuite (pub)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Acheter une entrée $tier - $price';
  }

  @override
  String get acLocked => 'Verrouillés';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% terminé';
  }

  @override
  String get acEmpty => 'Aucun succès ici';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Récents';

  @override
  String get rpBest => 'Meilleurs';

  @override
  String get rpCrashes => 'Crashs';

  @override
  String get rpLoading => 'Chargement des replays...';

  @override
  String get rpNoRecent => 'Aucun replay récent';

  @override
  String get rpNoBest => 'Aucun replay de record';

  @override
  String get rpNoCrashes => 'Aucun replay de crash';

  @override
  String get rpEmptySub => 'Jouez quelques parties pour générer des replays !';

  @override
  String get rpScore => 'Score';

  @override
  String get rpDuration => 'Durée';

  @override
  String get rpFood => 'Nourriture';

  @override
  String get rpFrames => 'Images';

  @override
  String get rpMaxLength => 'Longueur max';

  @override
  String get rpWatch => 'Regarder';

  @override
  String get rpYesterday => 'Hier';

  @override
  String get rpDeleteTitle => 'Supprimer le replay';

  @override
  String rpDeleteBody(Object date) {
    return 'Supprimer le replay du $date ?';
  }

  @override
  String get rpDelete => 'Supprimer';

  @override
  String get rpDeleted => 'Replay supprimé';

  @override
  String get rpDeleteFailed => 'Impossible de supprimer le replay';

  @override
  String get lbWeeklySub =>
      'Classé selon votre meilleur score de la semaine (remise à zéro le dimanche)';

  @override
  String get lbLoadingGlobal => 'Chargement du classement mondial...';

  @override
  String get lbLoadingWeekly => 'Chargement du classement hebdo...';

  @override
  String get lbNoScores => 'Pas encore de scores';

  @override
  String get lbNoWeekly => 'Aucun score cette semaine';

  @override
  String get lbPlayThisWeek => 'Jouez cette semaine pour apparaître ici !';

  @override
  String get lbAnonymous => 'Anonyme';

  @override
  String get lbPts => 'pts';

  @override
  String bpClaimedToast(Object name) {
    return '$name récupéré !';
  }

  @override
  String get bpLoading => 'Chargement du passe de combat...';

  @override
  String get bpXpEarned => '+50 XP de passe de combat !';

  @override
  String bpHoursLeft(Object hours) {
    return '${hours}h restantes';
  }

  @override
  String get bpSeasonCompleteUpper => 'SAISON TERMINÉE';

  @override
  String get bpSeasonCosmicSerpent => 'Saison Serpent Cosmique';

  @override
  String get bpUnlockedEverything =>
      'Vous avez débloqué tous les paliers de cette saison.';

  @override
  String bpTierN(Object tier) {
    return 'Palier $tier';
  }

  @override
  String get bpUnlockWithPro => 'DÉBLOQUER AVEC PRO';

  @override
  String get bpAvailableNow => 'DISPONIBLE MAINTENANT';

  @override
  String bpTierAbbrev(Object tier) {
    return 'P$tier';
  }

  @override
  String get bpClaim => 'RÉCUPÉRER';

  @override
  String get bpPremiumWaiting => 'Des récompenses premium vous attendent';

  @override
  String get bpSubscribeToClaim => 'Abonnez-vous à Pro pour les récupérer.';

  @override
  String get bpHideTiers => 'Masquer les paliers';

  @override
  String bpViewAllTiers(Object count) {
    return 'Voir les $count paliers';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'PALIER $tier';
  }

  @override
  String get bpUnlocked => 'Débloqué';

  @override
  String bpReachTier(Object tier) {
    return 'Atteignez le palier $tier pour débloquer';
  }

  @override
  String get bpBetweenSeasons => 'Entre deux saisons';

  @override
  String get bpNoSeasonBody =>
      'Aucun passe de combat en cours — la prochaine saison démarrera automatiquement. Revenez bientôt.';

  @override
  String get bpCheckNewSeason => 'Vérifier la nouvelle saison';

  @override
  String get pbActiveSub =>
      'Vous avez accès à toutes les fonctionnalités premium';

  @override
  String get pbYourPlan => 'Votre formule';

  @override
  String get pbPlanMonthly => 'Mensuel';

  @override
  String get pbPlanYearly => 'Annuel';

  @override
  String pbRenewsOn(Object date) {
    return 'Renouvellement le $date';
  }

  @override
  String get pbSwitchToYearly => 'Passer à l\'annuel';

  @override
  String get pbSwitchToMonthly => 'Passer au mensuel';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Effectif aujourd\'hui. Le reste du mois est crédité, et un an coûte moins que 12 mois.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Effectif à la fin de votre année payée. Rien n\'est débité aujourd\'hui.';

  @override
  String get pbManageSubscription => 'Gérer l\'abonnement';

  @override
  String get pbManageBlurb =>
      'Annulez ou modifiez le paiement dans la boutique';

  @override
  String get pbSwitchedToYearly => 'Passé à l\'annuel';

  @override
  String get pbSwitchedToMonthly =>
      'Le mensuel démarrera à la fin de cette période';

  @override
  String get pbAllUnlocked => 'Tout ceci est à vous';

  @override
  String get pbFeatLucky => 'Chanceux — plus de nourritures spéciales';

  @override
  String get pbFeatLuckyDesc =>
      '+50 % de chances de voir apparaître la rare nourriture spéciale à 50 points';

  @override
  String get pbFeatPowerUps => 'Plus de power-ups en jeu';

  @override
  String get pbFeatPowerUpsDesc =>
      '+30 % de taux d\'apparition des power-ups sur le plateau';

  @override
  String get pbFeatTournament => 'Tournois';

  @override
  String get pbFeatTournamentDesc =>
      'Accès gratuit à tous les tournois tant que tu es Pro, plus une entrée Bronze, Argent et Or à chaque période de facturation — à toi pour de bon';

  @override
  String get pbNotAvailable => 'Abonnement premium indisponible';

  @override
  String get eaTitleSignIn => 'Connexion par e-mail';

  @override
  String get eaExplainer =>
      'Ajoutez un e-mail et un mot de passe à votre compte pour acheter des articles, restaurer après réinstallation et vous connecter depuis n\'importe quel appareil.';

  @override
  String get eaLinkExisting => 'Lier un compte';

  @override
  String get eaSignIn => 'Se connecter';

  @override
  String get eaCreateAccount => 'Créer un compte';

  @override
  String get eaForgotPassword => 'Mot de passe oublié ?';

  @override
  String get eaLinkToExisting => 'Lier au compte existant';

  @override
  String get eaMinChars => 'Au moins 8 caractères';

  @override
  String eaMinCharsN(Object count) {
    return 'Au moins $count caractères';
  }

  @override
  String get eaCreateAndLink => 'Créer et lier le compte';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'L\'e-mail est requis';

  @override
  String get eaEmailInvalid => 'Saisissez un e-mail valide';

  @override
  String get eaPassword => 'Mot de passe';

  @override
  String get eaPasswordRequired => 'Le mot de passe est requis';

  @override
  String get eaForgotFirst =>
      'Saisissez d\'abord votre e-mail ci-dessus, puis touchez Mot de passe oublié.';

  @override
  String eaResetSent(Object email) {
    return 'E-mail de réinitialisation envoyé à $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Cette adresse e-mail n\'est pas valide.';

  @override
  String get eaErrDisabled => 'Ce compte a été désactivé.';

  @override
  String get eaErrNoAccount => 'Aucun compte trouvé avec cet e-mail.';

  @override
  String get eaErrWrongCreds => 'E-mail ou mot de passe incorrect.';

  @override
  String get eaErrEmailInUse =>
      'Un compte existe déjà avec cet e-mail. Essayez de vous connecter.';

  @override
  String get eaErrWeakPassword =>
      'Mot de passe trop faible. Utilisez au moins 8 caractères.';

  @override
  String get eaErrNotEnabled =>
      'La connexion e-mail/mot de passe n\'est pas activée. Contactez le support.';

  @override
  String get eaErrTooMany =>
      'Trop de tentatives. Attendez quelques minutes puis réessayez.';

  @override
  String get eaErrNetwork => 'Erreur réseau. Vérifiez votre connexion.';

  @override
  String get eaErrAlreadyLinked =>
      'Ce compte est déjà lié à un e-mail/mot de passe.';

  @override
  String get eaErrRecentLogin =>
      'Par sécurité, reconnectez-vous avant de lier.';

  @override
  String get eaErrGeneric => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get faChooseHow => 'Choisissez comment vous voulez jouer :';

  @override
  String get faSigningIn => 'Connexion en cours...';

  @override
  String get faSignInEmail => 'Se connecter par e-mail';

  @override
  String get faContinueGuest => 'Continuer en invité';

  @override
  String get faReviewNote =>
      'Veuillez consulter notre politique de confidentialité et nos conditions d\'utilisation avant de continuer';

  @override
  String get faAgreeCheckbox =>
      'J\'ai lu et j\'accepte la politique de confidentialité et les conditions d\'utilisation';

  @override
  String get faContinueToSignIn => 'Continuer vers la connexion';

  @override
  String get faAppleFailed =>
      'Échec de la connexion avec Apple. Veuillez réessayer.';

  @override
  String get faGoogleFailed =>
      'Échec de la connexion avec Google. Veuillez réessayer.';

  @override
  String get faUnexpected =>
      'Une erreur inattendue est survenue. Veuillez réessayer.';

  @override
  String get faGuestFailed =>
      'Impossible de continuer en invité. Veuillez réessayer.';

  @override
  String get ldInitializing => 'Initialisation de Snake Classic...';

  @override
  String get ldStepCore => 'Initialisation des systèmes principaux...';

  @override
  String get ldStepProfile => 'Création de votre profil de joueur...';

  @override
  String get ldStepPrefs => 'Chargement de vos préférences...';

  @override
  String get ldStepCloud => 'Synchronisation avec le cloud...';

  @override
  String get ldStepGameData => 'Chargement des données de jeu...';

  @override
  String get ldStepAudio => 'Configuration du système audio...';

  @override
  String get ldStepAds => 'Préparation des récompenses...';

  @override
  String get ldStepSetup => 'Vérification de la configuration...';

  @override
  String get ldWelcome => 'Bienvenue !';

  @override
  String get ldReady => 'Prêt à jouer !';

  @override
  String ldInitFailed(Object error) {
    return 'Échec de l\'initialisation : $error';
  }

  @override
  String get ldRetrying => 'Nouvelle tentative d\'initialisation...';

  @override
  String get ldInitFailedUpper => 'ÉCHEC DE L\'INITIALISATION';

  @override
  String get ldRetryUpper => 'RÉESSAYER';

  @override
  String get pgPreparing => 'PRÉPARATION DE L\'ARÈNE';

  @override
  String get pgTournamentMode => 'MODE TOURNOI';

  @override
  String get pgDPadControls => 'Commandes D-Pad';

  @override
  String get pgSwipeControls => 'Commandes par balayage';

  @override
  String get pgLevel => 'NIVEAU';

  @override
  String get pgBest => 'RECORD';

  @override
  String get pgGames => 'PARTIES';

  @override
  String get pgTapToStart => 'TOUCHEZ N\'IMPORTE OÙ POUR COMMENCER';

  @override
  String get wtWelcomeTitle => 'Bienvenue dans le jeu !';

  @override
  String get wtWelcomeMsg =>
      'Apprenons à jouer à Snake Classic. Ce tutoriel rapide vous montrera les bases.';

  @override
  String get wtHudTitle => 'Infos de jeu';

  @override
  String get wtHudMsg =>
      'La barre du haut affiche votre score, niveau et record. Suivez votre progression en jouant !';

  @override
  String get wtControlsTitle => 'Direction';

  @override
  String get wtControlsMsg =>
      'Changez de direction en glissant sur le plateau, avec un D-Pad, des boutons de virage ou un joystick à l\'écran, ou avec les flèches du clavier. Choisissez votre style dans Réglages → Commandes ou depuis le menu pause.';

  @override
  String get wtPracticeRightTitle => 'Essaie — tourne à DROITE';

  @override
  String get wtPracticeRightMsg =>
      'Tourne à droite pour continuer. Balayage, croix directionnelle ou flèches, au choix.';

  @override
  String get wtPracticeUpTitle => 'Bien — maintenant vers le HAUT';

  @override
  String get wtPracticeUpMsg => 'Tourne vers le haut pour continuer.';

  @override
  String get wtFoodTitle => 'Mangez pour grandir';

  @override
  String get wtFoodMsg =>
      'Guidez le serpent vers la nourriture du plateau. Chaque aliment le rallonge !';

  @override
  String get wtComboTitle => 'Bâtissez un combo';

  @override
  String get wtComboMsg =>
      'Mangez sans mourir pour bâtir un combo. À 5 bouchées : 1,5×, à 10 : 2×, à 20 : 3×. La puce de feu près du score chauffe et pulse en montant.';

  @override
  String get wtPowerUpsTitle => 'Power-ups';

  @override
  String get wtPowerUpsMsg =>
      'Des icônes scintillantes apparaissent parfois — mangez-en une pour l\'activer. L\'anneau autour de l\'icône se vide quand l\'effet s\'épuise, et le chrono gèle en pause.';

  @override
  String get wtWallsTitle => 'Évitez les murs !';

  @override
  String get wtWallsMsg =>
      'Ne touchez pas les bords du plateau - percuter un mur, c\'est la fin de la partie !';

  @override
  String get wtSelfTitle => 'Ne vous percutez pas !';

  @override
  String get wtSelfMsg =>
      'Quand le serpent s\'allonge, attention à ne pas heurter votre propre corps !';

  @override
  String get wtPauseTitle => 'Pause à tout moment';

  @override
  String get wtPauseMsg =>
      'Touchez l\'icône pause pour figer la partie. De là, vous pouvez reprendre, recommencer, ouvrir le Guide du jeu, rejouer ce tutoriel, changer de commandes ou activer le Déplacement par cases.';

  @override
  String get wtReadyTitle => 'Vous êtes prêt !';

  @override
  String get wtReadyMsg =>
      'Bonne chance ! Ouvrez le Guide du jeu du menu pause pour tout savoir sur les combos, power-ups, modes et retours de crash. Consultez votre Profil pour voir les succès se débloquer.';

  @override
  String get wtStartPlaying => 'Commencer à jouer !';

  @override
  String get wtSkipTutorial => 'Passer le tutoriel';

  @override
  String get wtSwipeRightUpper => 'TOURNE À DROITE';

  @override
  String get wtSwipeLeftUpper => 'TOURNE À GAUCHE';

  @override
  String get wtSwipeUpUpper => 'TOURNE VERS LE HAUT';

  @override
  String get wtSwipeDownUpper => 'TOURNE VERS LE BAS';

  @override
  String get wtSwipeAnywhereScreen =>
      'Balayage, croix directionnelle ou flèches';

  @override
  String get wtSwipeAnywhere => 'À toi de jouer !';

  @override
  String get wtGotIt => 'Compris !';

  @override
  String get wtNext => 'Suivant';

  @override
  String get wtSkip => 'Passer';

  @override
  String get wtWaiting => 'En attente...';

  @override
  String get hwDailyTitle => 'Défis quotidiens';

  @override
  String get hwDailyMsg =>
      'Relevez les défis quotidiens pour des pièces et récompenses bonus. Nouveaux défis chaque jour !';

  @override
  String get hudTournamentBadge => 'TOURNOI';

  @override
  String get poStore => 'Boutique';

  @override
  String get poSnapOn => 'CASES : OUI';

  @override
  String get poSnapOff => 'CASES : NON';

  @override
  String get updateReadyTitle => 'Mise à jour prête';

  @override
  String get updateReadyRestart => 'Redémarrer';

  @override
  String get poUpdateReady => 'REDÉMARRER POUR METTRE À JOUR';

  @override
  String get poHowToPlay => 'COMMENT JOUER';

  @override
  String get poGameGuide => 'GUIDE DU JEU';

  @override
  String get dcTitle => 'Défis quotidiens';

  @override
  String get dcNoChallenges => 'Aucun défi disponible';

  @override
  String get dcAllComplete => 'Tout est terminé !';

  @override
  String dcBonusCoins(Object count) {
    return '+$count bonus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'Le jeu du serpent classique, réinventé.';

  @override
  String get crChipModes => 'Modes';

  @override
  String get crChipAchievements => 'Succès';

  @override
  String get crChipDaily => 'Quotidien';

  @override
  String get crChipLeaderboards => 'Classements';

  @override
  String get crChipCosmetics => 'Cosmétiques';

  @override
  String get crCraftedBy => 'Créé par';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Tous droits réservés';
  }

  @override
  String get gbSpeedNormal => 'Normale';

  @override
  String get gbSpeedFast => 'Rapide';

  @override
  String get gbSpeedFaster => 'Plus rapide';

  @override
  String get gbSpeedBlazing => 'Fulgurante';

  @override
  String get gbSpeedInsane => 'Folle';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Longueur';

  @override
  String get gbSpeed => 'Vitesse';

  @override
  String get rarityCommon => 'Commun';

  @override
  String get rarityRare => 'Rare';

  @override
  String get rarityEpic => 'Épique';

  @override
  String get rarityLegendary => 'Légendaire';

  @override
  String get rarityDiamond => 'Diamant';

  @override
  String get achTitleFirstBite => 'Première Bouchée';

  @override
  String get achDescFirstBite => 'Marquez votre premier point';

  @override
  String get achTitleGettingStarted => 'Premiers Pas';

  @override
  String get achDescGettingStarted => 'Marquez 100 points';

  @override
  String get achTitleHighScorer => 'Bon Marqueur';

  @override
  String get achDescHighScorer => 'Marquez 500 points en une seule partie';

  @override
  String get achTitleMasterScorer => 'Maître Marqueur';

  @override
  String get achDescMasterScorer => 'Marquez 1000 points en une seule partie';

  @override
  String get achTitleLegendaryScorer => 'Marqueur Légendaire';

  @override
  String get achDescLegendaryScorer =>
      'Marquez 2000 points en une seule partie';

  @override
  String get achTitleFirstGame => 'Première Partie';

  @override
  String get achDescFirstGame => 'Jouez votre première partie';

  @override
  String get achTitleRegularPlayer => 'Joueur Régulier';

  @override
  String get achDescRegularPlayer => 'Jouez 10 parties';

  @override
  String get achTitleDedicatedPlayer => 'Joueur Dévoué';

  @override
  String get achDescDedicatedPlayer => 'Jouez 50 parties';

  @override
  String get achTitleSnakeEnthusiast => 'Passionné du Serpent';

  @override
  String get achDescSnakeEnthusiast => 'Jouez 100 parties';

  @override
  String get achTitleSnakeAddict => 'Accro du Serpent';

  @override
  String get achDescSnakeAddict => 'Jouez 500 parties';

  @override
  String get achTitleSurvivor => 'Survivant';

  @override
  String get achDescSurvivor => 'Survivez 60 secondes';

  @override
  String get achTitleEndurance => 'Endurance';

  @override
  String get achDescEndurance => 'Survivez 2 minutes';

  @override
  String get achTitleMarathon => 'Marathon';

  @override
  String get achDescMarathon => 'Survivez 5 minutes';

  @override
  String get achTitleNoWalls => 'Éviteur de Murs';

  @override
  String get achDescNoWalls => 'Jouez 5 parties sans toucher les murs';

  @override
  String get achTitleSpeedster => 'Bolide';

  @override
  String get achDescSpeedster => 'Atteignez le niveau 10 (vitesse max)';

  @override
  String get achTitlePerfectionist => 'Perfectionniste';

  @override
  String get achDescPerfectionist => 'Terminez une partie sans vous toucher';

  @override
  String get achTitleAllFoodTypes => 'Gourmet';

  @override
  String get achDescAllFoodTypes =>
      'Mangez les 3 types de nourriture en une seule partie';

  @override
  String get achTitleHalfGrand => 'Demi-Millier';

  @override
  String get achDescHalfGrand => 'Marquez 5 000 en une seule partie';

  @override
  String get achTitleScoreSniper => 'Sniper du Score';

  @override
  String get achDescScoreSniper => 'Marquez 10 000 en une seule partie';

  @override
  String get achTitleFiveDigitClub => 'Club des Cinq Chiffres';

  @override
  String get achDescFiveDigitClub => 'Marquez 25 000 en une seule partie';

  @override
  String get achTitleScoreTycoon => 'Magnat du Score';

  @override
  String get achDescScoreTycoon => 'Marquez 50 000 en une seule partie';

  @override
  String get achTitleScoreGod => 'Dieu du Score';

  @override
  String get achDescScoreGod => 'Marquez 100 000 en une seule partie';

  @override
  String get achTitlePointCollector => 'Collectionneur de Points';

  @override
  String get achDescPointCollector => 'Cumulez 10 000 points au total';

  @override
  String get achTitlePointHoarder => 'Amasseur de Points';

  @override
  String get achDescPointHoarder => 'Cumulez 100 000 points au total';

  @override
  String get achTitleHalfMillionClub => 'Club du Demi-Million';

  @override
  String get achDescHalfMillionClub => 'Cumulez 500 000 points au total';

  @override
  String get achTitlePointMillionaire => 'Millionnaire des Points';

  @override
  String get achDescPointMillionaire => 'Cumulez 1 000 000 de points au total';

  @override
  String get achTitleDecamillionaire => 'Décamillionnaire';

  @override
  String get achDescDecamillionaire => 'Cumulez 10 000 000 de points au total';

  @override
  String get achTitleSnakeVeteran => 'Vétéran du Serpent';

  @override
  String get achDescSnakeVeteran => 'Jouez 1 000 parties';

  @override
  String get achTitleSnakeLegend => 'Légende du Serpent';

  @override
  String get achDescSnakeLegend => 'Jouez 5 000 parties';

  @override
  String get achTitleIronWill => 'Volonté de Fer';

  @override
  String get achDescIronWill => 'Survivez 10 minutes en une seule partie';

  @override
  String get achTitleEternalSnake => 'Serpent Éternel';

  @override
  String get achDescEternalSnake => 'Survivez 20 minutes en une seule partie';

  @override
  String get achTitleTimeLord => 'Seigneur du Temps';

  @override
  String get achDescTimeLord => 'Survivez 30 minutes en une seule partie';

  @override
  String get achTitleFirstBiteSnack => 'Premier En-cas';

  @override
  String get achDescFirstBiteSnack => 'Mangez 5 aliments en une partie';

  @override
  String get achTitleHungrySnake => 'Serpent Affamé';

  @override
  String get achDescHungrySnake => 'Mangez 20 aliments en une partie';

  @override
  String get achTitleFamished => 'Affamé';

  @override
  String get achDescFamished => 'Mangez 50 aliments en une partie';

  @override
  String get achTitleRavenous => 'Vorace';

  @override
  String get achDescRavenous => 'Mangez 100 aliments en une partie';

  @override
  String get achTitleInsatiable => 'Insatiable';

  @override
  String get achDescInsatiable => 'Mangez 200 aliments en une partie';

  @override
  String get achTitleBlackHoleStomach => 'Estomac Trou Noir';

  @override
  String get achDescBlackHoleStomach => 'Mangez 500 aliments en une partie';

  @override
  String get achTitleFoodieApprentice => 'Apprenti Gourmand';

  @override
  String get achDescFoodieApprentice => 'Mangez 100 aliments au total';

  @override
  String get achTitleFoodiePro => 'Gourmand Pro';

  @override
  String get achDescFoodiePro => 'Mangez 1 000 aliments au total';

  @override
  String get achTitleFoodieMaster => 'Maître Gourmand';

  @override
  String get achDescFoodieMaster => 'Mangez 10 000 aliments au total';

  @override
  String get achTitleFoodieGod => 'Dieu Gourmand';

  @override
  String get achDescFoodieGod => 'Mangez 50 000 aliments au total';

  @override
  String get achTitleQuickPlayer => 'Joueur Éclair';

  @override
  String get achDescQuickPlayer => 'Jouez 1 heure au total';

  @override
  String get achTitleEngagedPlayer => 'Joueur Engagé';

  @override
  String get achDescEngagedPlayer => 'Jouez 10 heures au total';

  @override
  String get achTitleHardcorePlayer => 'Joueur Hardcore';

  @override
  String get achDescHardcorePlayer => 'Jouez 50 heures au total';

  @override
  String get achTitleSnakeObsessed => 'Obsédé du Serpent';

  @override
  String get achDescSnakeObsessed => 'Jouez 100 heures au total';

  @override
  String get achTitleTouchGrass => 'Prendre l\'Air';

  @override
  String get achDescTouchGrass =>
      'Jouez 250 heures au total — et si vous sortiez un peu ?';

  @override
  String get achTitleLevel5 => 'Apprenti';

  @override
  String get achDescLevel5 => 'Atteignez le Niveau 5';

  @override
  String get achTitleLevel10 => 'Compagnon';

  @override
  String get achDescLevel10 => 'Atteignez le Niveau 10';

  @override
  String get achTitleLevel25 => 'Expert';

  @override
  String get achDescLevel25 => 'Atteignez le Niveau 25';

  @override
  String get achTitleLevel50 => 'Maître';

  @override
  String get achDescLevel50 => 'Atteignez le Niveau 50';

  @override
  String get achTitleLevel100 => 'Grand Maître';

  @override
  String get achDescLevel100 => 'Atteignez le Niveau 100';

  @override
  String get achTitleClassicInitiate => 'Initié du Classique';

  @override
  String get achDescClassicInitiate => 'Terminez 10 parties en mode Classique';

  @override
  String get achTitleClassicVeteran => 'Vétéran du Classique';

  @override
  String get achDescClassicVeteran => 'Terminez 100 parties en mode Classique';

  @override
  String get achTitleClassic1000 => 'Connaisseur du Classique';

  @override
  String get achDescClassic1000 => 'Marquez 1 000 en mode Classique';

  @override
  String get achTitleClassic5000 => 'Maestro du Classique';

  @override
  String get achDescClassic5000 => 'Marquez 5 000 en mode Classique';

  @override
  String get achTitleZenInitiate => 'Initié Zen';

  @override
  String get achDescZenInitiate => 'Terminez 10 parties Zen';

  @override
  String get achTitleZenGarden => 'Jardin Zen';

  @override
  String get achDescZenGarden => 'Marquez 500 en mode Zen';

  @override
  String get achTitleZenMaster => 'Maître Zen';

  @override
  String get achDescZenMaster => 'Marquez 5 000 en mode Zen';

  @override
  String get achTitleSpeedInitiate => 'Soif de Vitesse';

  @override
  String get achDescSpeedInitiate => 'Terminez 10 parties de Défi Vitesse';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Marquez 500 en Défi Vitesse';

  @override
  String get achTitleLightning => 'Éclair';

  @override
  String get achDescLightning => 'Marquez 2 000 en Défi Vitesse';

  @override
  String get achTitleMultifoodInitiate => 'Paysage Gourmand';

  @override
  String get achDescMultifoodInitiate => 'Terminez 10 parties MultiNourriture';

  @override
  String get achTitleBuffet => 'Buffet';

  @override
  String get achDescBuffet => 'Marquez 1 000 en MultiNourriture';

  @override
  String get achTitleSmorgasbord => 'Festin';

  @override
  String get achDescSmorgasbord => 'Marquez 5 000 en MultiNourriture';

  @override
  String get achTitleSurvivalInitiate => 'Initié de la Survie';

  @override
  String get achDescSurvivalInitiate => 'Terminez 10 parties de Survie';

  @override
  String get achTitleSurvivalPro => 'Pro de la Survie';

  @override
  String get achDescSurvivalPro => 'Survivez 5 minutes en mode Survie';

  @override
  String get achTitleLastSnakeStanding => 'Dernier Serpent Debout';

  @override
  String get achDescLastSnakeStanding => 'Marquez 2 500 en Survie';

  @override
  String get achTitleTimeattackInitiate => 'Attaquant du Chrono';

  @override
  String get achDescTimeattackInitiate =>
      'Terminez 10 parties Contre-la-Montre';

  @override
  String get achTitleBeatTheClock => 'Battez le Chrono';

  @override
  String get achDescBeatTheClock =>
      'Survivez aux 3 minutes complètes du Contre-la-Montre';

  @override
  String get achTitleTimeattackMaster => 'Maître du Contre-la-Montre';

  @override
  String get achDescTimeattackMaster => 'Marquez 3 000 en Contre-la-Montre';

  @override
  String get achTitleComboStarter => 'Débutant des Combos';

  @override
  String get achDescComboStarter =>
      'Réussissez un combo 5x en une seule partie';

  @override
  String get achTitleComboMaster => 'Maître des Combos';

  @override
  String get achDescComboMaster =>
      'Réussissez un combo 10x en une seule partie';

  @override
  String get achTitleComboPro => 'Pro des Combos';

  @override
  String get achDescComboPro => 'Réussissez un combo 20x en une seule partie';

  @override
  String get achTitleComboGod => 'Dieu des Combos';

  @override
  String get achDescComboGod => 'Réussissez un combo 50x en une seule partie';

  @override
  String get achTitleComboLegend => 'Légende des Combos';

  @override
  String get achDescComboLegend =>
      'Réussissez un combo 100x en une seule partie';

  @override
  String get achTitleGrowingSnake => 'Serpent en Croissance';

  @override
  String get achDescGrowingSnake =>
      'Faites grandir le serpent jusqu\'à 20 de longueur';

  @override
  String get achTitleBigSnake => 'Grand Serpent';

  @override
  String get achDescBigSnake =>
      'Faites grandir le serpent jusqu\'à 50 de longueur';

  @override
  String get achTitleHugeSnake => 'Serpent Géant';

  @override
  String get achDescHugeSnake =>
      'Faites grandir le serpent jusqu\'à 100 de longueur';

  @override
  String get achTitleMassiveSnake => 'Serpent Colossal';

  @override
  String get achDescMassiveSnake =>
      'Faites grandir le serpent jusqu\'à 200 de longueur';

  @override
  String get achTitleAnaconda => 'Anaconda';

  @override
  String get achDescAnaconda =>
      'Faites grandir le serpent jusqu\'à 500 de longueur';

  @override
  String get achTitleFirstPowerUp => 'Power-Up !';

  @override
  String get achDescFirstPowerUp => 'Ramassez votre premier power-up';

  @override
  String get achTitlePowerPlayer => 'Joueur Puissant';

  @override
  String get achDescPowerPlayer => 'Ramassez 10 power-ups au total';

  @override
  String get achTitlePowerHungry => 'Assoiffé de Puissance';

  @override
  String get achDescPowerHungry => 'Ramassez 50 power-ups au total';

  @override
  String get achTitlePowerAddict => 'Accro à la Puissance';

  @override
  String get achDescPowerAddict => 'Ramassez 200 power-ups au total';

  @override
  String get achTitlePowerMaster => 'Maître de la Puissance';

  @override
  String get achDescPowerMaster => 'Ramassez 1 000 power-ups au total';

  @override
  String get achTitleVarietyPack => 'Pack Varié';

  @override
  String get achDescVarietyPack =>
      'Ramassez chacun des 4 types de power-up au moins une fois';

  @override
  String get achTitleSpeedDemon => 'Démon de la Vitesse';

  @override
  String get achDescSpeedDemon => 'Ramassez 25 power-ups Accélération';

  @override
  String get achTitleImmortalStreak => 'Série Immortelle';

  @override
  String get achDescImmortalStreak => 'Ramassez 25 power-ups Invincibilité';

  @override
  String get achTitleSpecialDiet => 'Régime Spécial';

  @override
  String get achDescSpecialDiet => 'Mangez 50 aliments spéciaux au total';

  @override
  String get achTitleBonusHunter => 'Chasseur de Bonus';

  @override
  String get achDescBonusHunter => 'Mangez 100 aliments bonus au total';

  @override
  String get achTitleUntouchable5 => 'Intouchable';

  @override
  String get achDescUntouchable5 =>
      'Réussissez 5 parties parfaites (aucun choc, 30 s+)';

  @override
  String get achTitleUntouchable20 => 'Impeccable';

  @override
  String get achDescUntouchable20 => 'Réussissez 20 parties parfaites';

  @override
  String get achTitleUntouchable50 => 'Légende Intouchable';

  @override
  String get achDescUntouchable50 => 'Réussissez 50 parties parfaites';

  @override
  String get achTitleHotStreak => 'Série Chaude';

  @override
  String get achDescHotStreak =>
      '5 parties d\'affilée avec score >0 et durée 30 s+';

  @override
  String get achTitleOnFire => 'En Feu';

  @override
  String get achDescOnFire => 'Série de 10 parties (30 s+ chacune)';

  @override
  String get achTitleUnstoppable => 'Inarrêtable';

  @override
  String get achDescUnstoppable => 'Série de 25 parties (30 s+ chacune)';

  @override
  String get achTitleDailyThree => 'Joueur Quotidien';

  @override
  String get achDescDailyThree => 'Jouez 3 jours consécutifs';

  @override
  String get achTitleWeekWarrior => 'Guerrier de la Semaine';

  @override
  String get achDescWeekWarrior => 'Jouez 7 jours consécutifs';

  @override
  String get achTitleVelocity => 'Vélocité';

  @override
  String get achDescVelocity =>
      'Atteignez le niveau 15 en jeu dans une même partie';

  @override
  String get achTitleMachSpeed => 'Vitesse Mach';

  @override
  String get achDescMachSpeed =>
      'Atteignez le niveau 20 en jeu dans une même partie';

  @override
  String get achTitleCosmicSnake => 'Serpent Cosmique';

  @override
  String get achDescCosmicSnake =>
      'Atteignez le niveau 25 en jeu dans une même partie';

  @override
  String get achTitleModeExplorer => 'Explorateur de Modes';

  @override
  String get achDescModeExplorer =>
      'Jouez au moins une partie dans 3 modes différents';

  @override
  String get achTitleAllModePlayer => 'Joueur Tous Modes';

  @override
  String get achDescAllModePlayer =>
      'Jouez au moins une partie dans chaque mode (8 modes)';

  @override
  String get achTitleNightOwl => 'Oiseau de Nuit';

  @override
  String get achDescNightOwl => 'Terminez une partie entre minuit et 5 h';

  @override
  String get achTitleEarlyBird => 'Lève-Tôt';

  @override
  String get achDescEarlyBird => 'Terminez une partie entre 5 h et 8 h';

  @override
  String get achTitleWeekendWarrior => 'Guerrier du Week-end';

  @override
  String get achDescWeekendWarrior => 'Terminez 10 parties le week-end';

  @override
  String get ppuMegaSpeedBoost => 'Méga Accélération';

  @override
  String get ppuMegaInvincibility => 'Méga Invincibilité';

  @override
  String get ppuMegaScoreMultiplier => 'Méga Multiplicateur de Score';

  @override
  String get ppuMegaSlowMotion => 'Méga Ralenti';

  @override
  String get ppuTeleport => 'Téléportation';

  @override
  String get ppuSizeReducer => 'Réducteur de Taille';

  @override
  String get ppuScoreShield => 'Bouclier de Score';

  @override
  String get ppuComboMultiplier => 'Multiplicateur de Combo';

  @override
  String get ppuTimeWarp => 'Distorsion Temporelle';

  @override
  String get ppuMagneticFood => 'Nourriture Magnétique';

  @override
  String get ppuGhostMode => 'Mode Fantôme';

  @override
  String get ppuDoubleTrouble => 'Double Ennui';

  @override
  String get ppuLuckyCharm => 'Porte-Bonheur';

  @override
  String get ppuPowerSurge => 'Surtension';

  @override
  String get bundleMegaPack => 'Pack Méga Puissance';

  @override
  String get bundleMegaPackDesc =>
      'Versions améliorées des power-ups classiques';

  @override
  String get skinClassic => 'Classique';

  @override
  String get skinGolden => 'Serpent Doré';

  @override
  String get skinRainbow => 'Serpent Arc-en-Ciel';

  @override
  String get skinGalaxy => 'Serpent Galaxie';

  @override
  String get skinDragon => 'Serpent Dragon';

  @override
  String get skinElectric => 'Serpent Électrique';

  @override
  String get skinFire => 'Serpent de Feu';

  @override
  String get skinIce => 'Serpent de Glace';

  @override
  String get skinShadow => 'Serpent d\'Ombre';

  @override
  String get skinNeon => 'Serpent Néon';

  @override
  String get skinCrystal => 'Serpent de Cristal';

  @override
  String get skinCosmic => 'Serpent Cosmique';

  @override
  String get skinClassicDesc => 'L\'apparence originale du serpent';

  @override
  String get skinGoldenDesc =>
      'Serpent d\'or étincelant qui brille à chaque mouvement';

  @override
  String get skinRainbowDesc =>
      'Un serpent coloré qui traverse les couleurs de l\'arc-en-ciel';

  @override
  String get skinGalaxyDesc => 'Serpent cosmique aux motifs étoilés';

  @override
  String get skinDragonDesc =>
      'Serpent féroce aux écailles de dragon et pouvoirs mystiques';

  @override
  String get skinElectricDesc => 'Crépitant d\'énergie électrique';

  @override
  String get skinFireDesc => 'Brûlant de motifs enflammés';

  @override
  String get skinIceDesc => 'Beauté glacée aux effets cristallins';

  @override
  String get skinShadowDesc => 'Serpent d\'ombre, sombre et mystérieux';

  @override
  String get skinNeonDesc => 'Brillant de néons cyberpunk';

  @override
  String get skinCrystalDesc =>
      'Serpent de cristal translucide aux effets prismatiques';

  @override
  String get skinCosmicDesc =>
      'Serpent fait de poussière d\'étoiles et de matière cosmique';

  @override
  String get trailNone => 'Sans Traînée';

  @override
  String get trailParticle => 'Traînée de Particules';

  @override
  String get trailGlow => 'Traînée Lumineuse';

  @override
  String get trailRainbow => 'Traînée Arc-en-Ciel';

  @override
  String get trailFire => 'Traînée de Feu';

  @override
  String get trailElectric => 'Traînée Électrique';

  @override
  String get trailStar => 'Traînée d\'Étoiles';

  @override
  String get trailCosmic => 'Traînée Cosmique';

  @override
  String get trailNeon => 'Traînée Néon';

  @override
  String get trailShadow => 'Traînée d\'Ombre';

  @override
  String get trailCrystal => 'Traînée de Cristal';

  @override
  String get trailDragon => 'Traînée de Dragon';

  @override
  String get trailNoneDesc => 'Serpent épuré, sans effet de traînée';

  @override
  String get trailParticleDesc =>
      'Laisse une traînée de particules scintillantes';

  @override
  String get trailGlowDesc =>
      'Traînée lumineuse qui s\'estompe derrière le serpent';

  @override
  String get trailRainbowDesc => 'Effet de traînée arc-en-ciel coloré';

  @override
  String get trailFireDesc => 'Traînée de feu ardente avec braises';

  @override
  String get trailElectricDesc =>
      'Traînée électrique crépitante avec effets d\'éclairs';

  @override
  String get trailStarDesc =>
      'Des étoiles scintillantes suivent le chemin du serpent';

  @override
  String get trailCosmicDesc => 'Effets de poussière cosmique et de nébuleuse';

  @override
  String get trailNeonDesc => 'Éclat néon vif au style cyberpunk';

  @override
  String get trailShadowDesc => 'Traînée d\'ombre sombre aux effets de fumée';

  @override
  String get trailCrystalDesc => 'Éclats cristallins qui s\'estompent';

  @override
  String get trailDragonDesc => 'Traînée mystique de souffle de dragon';

  @override
  String get coinPackSmall => 'Pack de Départ';

  @override
  String get coinPackMedium => 'Pack Avantageux';

  @override
  String get coinPackLarge => 'Pack Premium';

  @override
  String get coinPackMega => 'Pack Ultime';

  @override
  String coinsAmount(Object coins) {
    return '$coins pièces';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus en bonus';
  }

  @override
  String get boardSmall => 'Petit';

  @override
  String get boardClassic => 'Classique';

  @override
  String get boardLarge => 'Grand';

  @override
  String get boardHuge => 'Immense';

  @override
  String get boardEpic => 'Épique';

  @override
  String get boardMassive => 'Colossal';

  @override
  String get boardUltimate => 'Ultime';

  @override
  String get boardSmallDesc => 'Parties rapides, espaces réduits';

  @override
  String get boardClassicDesc => 'L\'expérience Snake originale';

  @override
  String get boardLargeDesc => 'Plus de place pour grandir';

  @override
  String get boardHugeDesc => 'Défi et espace maximum';

  @override
  String get boardEpicDesc => 'Un grand plateau pour joueurs avancés';

  @override
  String get boardMassiveDesc => 'Plateau gigantesque pour parties épiques';

  @override
  String get boardUltimateDesc => 'Le plus grand plateau possible';

  @override
  String get crashLabelSkip => 'Passer';

  @override
  String get crashLabelUntilTap => 'Jusqu\'au Toucher';

  @override
  String get tgmClassic => 'Classique';

  @override
  String get tgmSpeedRun => 'Course de Vitesse';

  @override
  String get tgmSurvival => 'Survie';

  @override
  String get tgmNoWalls => 'Sans Murs';

  @override
  String get tgmPowerUpMadness => 'Folie de Power-ups';

  @override
  String get tgmPerfectGame => 'Partie Parfaite';

  @override
  String get tgmClassicDesc => 'Règles standard du jeu Snake';

  @override
  String get tgmSpeedRunDesc => 'La vitesse du jeu augmente rapidement';

  @override
  String get tgmSurvivalDesc => 'Survivez le plus longtemps possible';

  @override
  String get tgmNoWallsDesc => 'Le serpent traverse les bords de l\'écran';

  @override
  String get tgmPowerUpMadnessDesc => 'Des power-ups apparaissent fréquemment';

  @override
  String get tgmPerfectGameDesc =>
      'Aucune erreur permise - un choc termine la partie';

  @override
  String get ttDaily => 'Défi Quotidien';

  @override
  String get ttWeekly => 'Tournoi Hebdomadaire';

  @override
  String get ttSpecial => 'Événement Spécial';

  @override
  String get tsUpcoming => 'À venir';

  @override
  String get tsActive => 'En cours';

  @override
  String get tsEnded => 'Terminé';

  @override
  String get cdEasy => 'Facile';

  @override
  String get cdMedium => 'Moyen';

  @override
  String get cdHard => 'Difficile';

  @override
  String get usOnline => 'En ligne';

  @override
  String get usOffline => 'Hors ligne';

  @override
  String get usPlaying => 'En jeu';

  @override
  String get bprXpBoost => 'Boost d\'XP';

  @override
  String get bprCoins => 'Pièces';

  @override
  String get bprTheme => 'Thème';

  @override
  String get bprSkin => 'Skin de Serpent';

  @override
  String get bprTrail => 'Effet de Traînée';

  @override
  String get bprPowerUp => 'Power-Up';

  @override
  String get bprTournamentEntry => 'Entrée de Tournoi';

  @override
  String get bprTitle => 'Titre de Joueur';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Récompense Spéciale';

  @override
  String get bprnStarDust => 'Poussière d\'Étoiles';

  @override
  String get bprnEnergyPack => 'Pack d\'Énergie';

  @override
  String get bprnBronzeEntry => 'Entrée Bronze';

  @override
  String get bprnSilverEntry => 'Entrée Argent';

  @override
  String get bprnStargazer => 'Contemplateur d\'Étoiles';

  @override
  String get bprnVoyager => 'Voyageur';

  @override
  String get bprnNebulaTheme => 'Thème Nébuleuse';

  @override
  String get bprnStardustTrail => 'Traînée de Poussière d\'Étoiles';

  @override
  String get bprnLegendaryCrate => 'Coffre Légendaire';

  @override
  String get bprnMegaXp => 'Méga XP';

  @override
  String get bprnCosmicCharge => 'Charge Cosmique';

  @override
  String get bprnNovaBurst => 'Explosion de Nova';

  @override
  String get bprnGalaxySkin => 'Skin Galaxie';

  @override
  String get bprnCrystalSerpent => 'Serpent de Cristal';

  @override
  String get bprnPlasmaWake => 'Sillage de Plasma';

  @override
  String get bprnCosmicAura => 'Aura Cosmique';

  @override
  String get bprnCyberpunkTheme => 'Thème Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Thème Cristal';

  @override
  String get bprnSeasonTrophy => 'Trophée de Saison';

  @override
  String get bprnCosmicCrown => 'Couronne Cosmique';

  @override
  String get bprnCosmicLegend => 'Légende Cosmique';

  @override
  String get bprnStarCommander => 'Commandant Stellaire';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Pièces';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Récompense gratuite : $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Récompense premium exclusive : $type';
  }

  @override
  String get insHowToPlay => 'COMMENT JOUER';

  @override
  String get insObjective => 'OBJECTIF';

  @override
  String get insObjectiveBody =>
      'Mange pour grandir. Un mur ou ton propre corps met fin à la partie, et le serpent accélère plus tu tiens.';

  @override
  String get insControls => 'COMMANDES';

  @override
  String get insSwipeUp => 'Glissez vers le Haut ↑';

  @override
  String get insSwipeUpDesc => 'Déplace le serpent vers le haut';

  @override
  String get insSwipeDown => 'Glissez vers le Bas ↓';

  @override
  String get insSwipeDownDesc => 'Déplace le serpent vers le bas';

  @override
  String get insSwipeLeft => 'Glissez à Gauche ←';

  @override
  String get insSwipeLeftDesc => 'Déplace le serpent à gauche';

  @override
  String get insSwipeRight => 'Glissez à Droite →';

  @override
  String get insSwipeRightDesc => 'Déplace le serpent à droite';

  @override
  String get insArrowKeys => 'Touches fléchées';

  @override
  String get insArrowKeysDesc => 'Changer de direction';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Changer de direction';

  @override
  String get insSpacebar => 'Barre d’espace';

  @override
  String get insSpacebarDesc => 'Pause/Reprise de la partie';

  @override
  String get insFoodTypes => 'TYPES DE NOURRITURE';

  @override
  String get insNormalFood => 'Nourriture Normale';

  @override
  String get insBonusFood => 'Nourriture Bonus';

  @override
  String get insSpecialFood => 'Nourriture Spéciale';

  @override
  String get insRules => 'RÈGLES';

  @override
  String get insRule1 => 'Mange pour grandir et marquer des points.';

  @override
  String get insRule2 =>
      'Le serpent accélère en grandissant et en montant de niveau.';

  @override
  String get insRule3 => 'Toucher un mur ou ton corps met fin à la partie.';

  @override
  String get insRule4 =>
      'Pas de demi-tour : impossible de repartir sur toi-même.';

  @override
  String get insRule5 =>
      'Tu t\'es crashé ? REVIVRE sur l\'écran de fin te ramène en jeu : regarde une courte pub ou paie en pièces avant la fin du compte à rebours.';

  @override
  String get insProTips => 'CONSEILS PRO';

  @override
  String get insTip1 => 'Au début, longe les bords et garde le centre libre.';

  @override
  String get insTip2 => 'Pense deux virages à l\'avance, pas un.';

  @override
  String get insTip3 => 'Profite de Ralenti pour sortir des passages étroits.';

  @override
  String get insTip4 =>
      'Enchaîne les bouchées : un combo ×3 triple chaque repas.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins pièces et $xp XP récupérés !';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins pièces récupérées !';
  }

  @override
  String get dchWatchTo2x => 'REGARDER POUR 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Doublé ! +$coins pièces bonus !';
  }

  @override
  String get dchAllCompleteTitle => 'Tous les Défis Terminés !';

  @override
  String get dchBonusClaimed => 'Récompense bonus récupérée';

  @override
  String get dchBonusPending =>
      'Bonus en attente — récupérez n\'importe quel défi';

  @override
  String get dchCheckBack =>
      'Revenez plus tard pour de nouveaux défis quotidiens !';

  @override
  String get dchAbout => 'À propos des Défis Quotidiens';

  @override
  String get dchAbout1 => 'De nouveaux défis chaque jour à minuit';

  @override
  String get dchAbout2 => 'Terminez des défis pour gagner des pièces';

  @override
  String get dchAbout3 => 'Gagnez de l\'XP pour monter de niveau';

  @override
  String get dchAbout4 => 'Terminez les 3 pour une récompense bonus !';

  @override
  String get dchAllBonusTitle => 'Bonus Tous Défis';

  @override
  String get dchAllBonusDesc => 'Tous les défis quotidiens du jour terminés.';

  @override
  String get wqNoQuests => 'Pas encore de quêtes hebdomadaires — revenez lundi';

  @override
  String get wqTitle => 'Quêtes Hebdomadaires';

  @override
  String get rvNotFound => 'Replay introuvable';

  @override
  String get rvLoadFailed => 'Échec du chargement du replay';

  @override
  String get rvLoadingTitle => 'Chargement du Replay...';

  @override
  String get rvLoading => 'Chargement du replay...';

  @override
  String get rvGoBack => 'Retour';

  @override
  String get rvScore => 'Score';

  @override
  String get rvLevel => 'Niveau';

  @override
  String get rvFrame => 'Image';

  @override
  String get rvTime => 'Temps';

  @override
  String get rvNoFrameData => 'Aucune donnée d\'images';

  @override
  String get rvSpeedLabel => 'Vitesse : ';

  @override
  String rvAteFood(Object type) {
    return '🍎 A mangé une nourriture $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ A ramassé un power-up $type';
  }

  @override
  String get unEmpty => 'Le nom d\'utilisateur ne peut pas être vide';

  @override
  String get unSetFailed => 'Impossible de définir le nom d\'utilisateur';

  @override
  String get unPickTitle => 'Choisissez votre nom d\'utilisateur';

  @override
  String get unPickBody =>
      'C\'est ainsi que vous apparaîtrez au classement. Nous en avons choisi un pour vous — gardez-le ou changez-le.';

  @override
  String get unLabel => 'Nom d\'utilisateur';

  @override
  String get unSaving => 'ENREGISTREMENT...';

  @override
  String get unContinue => 'CONTINUER';

  @override
  String get unChangeAnytime =>
      'Vous pouvez le changer à tout moment dans les Réglages.';

  @override
  String unMinLength(Object min) {
    return 'Le nom d\'utilisateur doit contenir au moins $min caractères';
  }

  @override
  String unMaxLength(Object max) {
    return 'Le nom d\'utilisateur doit contenir au plus $max caractères';
  }

  @override
  String get unPattern =>
      'Le nom d\'utilisateur doit commencer par une lettre et ne contenir que des lettres, chiffres et tirets bas';

  @override
  String get unReserved =>
      'Ce nom d\'utilisateur est réservé et ne peut pas être utilisé';

  @override
  String get unTaken => 'Ce nom d\'utilisateur est déjà pris';

  @override
  String get unUpdateFailed =>
      'Impossible de mettre à jour le nom d\'utilisateur';

  @override
  String pcVersionLine(Object version) {
    return 'Version $version · veuillez lire et accepter pour continuer';
  }

  @override
  String get pcTabPrivacy => 'Politique de Confidentialité';

  @override
  String get pcTabTerms => 'Conditions d\'Utilisation';

  @override
  String get pcAgree =>
      'J\'ai lu et j\'accepte la Politique de Confidentialité et les Conditions d\'Utilisation mises à jour';

  @override
  String get pcContinue => 'Continuer';

  @override
  String lgAvailableAt(Object url) {
    return 'Ce document est disponible sur $url.';
  }

  @override
  String get lgUnavailable =>
      'Ce document est indisponible pour le moment. Veuillez réessayer plus tard.';

  @override
  String get auTitle => 'Inscrivez-vous pour acheter';

  @override
  String get auBody =>
      'Les comptes invités peuvent jouer et sauvegarder leur progression en local, mais ne peuvent ni acheter ni s\'abonner. Associez un compte pour débloquer les achats — vos pièces, cosmétiques et records actuels restent rattachés.';

  @override
  String get auSignInTitle => 'Sauvegarde ta progression';

  @override
  String get auSignInBody =>
      'Associe un compte pour garder tes pièces, cosmétiques et records et jouer sur n\'importe quel appareil. Tu ne perds rien de ce que tu as.';

  @override
  String get auApple => 'Continuer avec Apple';

  @override
  String get auAppleSub =>
      'Connectez-vous avec votre identifiant Apple. Votre e-mail peut rester privé.';

  @override
  String get auGoogle => 'Continuer avec Google';

  @override
  String get auGoogleSub =>
      'L\'option la plus rapide. Connectez-vous avec votre compte Google.';

  @override
  String get auLinked => 'Compte lié. Vous pouvez maintenant faire des achats.';

  @override
  String get auEmail => 'Créer un Compte E-mail';

  @override
  String get auEmailSub =>
      'Utilisez n\'importe quel e-mail et un mot de passe de votre choix. Restaurez sur n\'importe quel appareil.';

  @override
  String get auNotNow => 'Pas maintenant';

  @override
  String get auErrCredentialInUse =>
      'Cet identifiant est déjà lié à un autre compte. Essayez de vous connecter avec.';

  @override
  String get auErrAlreadyLinked => 'Ce compte est déjà lié.';

  @override
  String get auErrRequiresRecentLogin =>
      'Par sécurité, reconnectez-vous avant de lier.';

  @override
  String get auErrNetwork => 'Erreur réseau. Vérifiez votre connexion.';

  @override
  String get auErrGeneric => 'Échec de la liaison. Veuillez réessayer.';

  @override
  String get sroSettingUpTitle => 'Configuration de votre compte…';

  @override
  String get sroSettingUpBody =>
      'Préparation de votre première session. Cela n\'arrive qu\'une fois.';

  @override
  String get sroLoadingTitle => 'Chargement de vos données précédentes…';

  @override
  String get sroLoadingBody =>
      'Récupération de vos statistiques, succès, pièces et déblocages depuis le cloud.';

  @override
  String get sroRestoringTitle => 'Restauration de votre progression…';

  @override
  String get sroRestoringBody =>
      'Application de tout sur cet appareil. Ne fermez pas l\'appli.';

  @override
  String get sroDoneTitle => 'C\'est prêt !';

  @override
  String get sroDoneBody => 'Votre progression a été restaurée.';

  @override
  String get sroFailedTitle => 'Impossible de restaurer vos données';

  @override
  String get sroFailedBody =>
      'Impossible de joindre le cloud pour l\'instant. Vérifiez votre connexion internet et réessayez. Vous pouvez aussi continuer sans restaurer — nous réessaierons à la prochaine ouverture de l\'appli.';

  @override
  String get sroTryAgain => 'Réessayer';

  @override
  String get sroContinueAnyway => 'Continuer Quand Même';

  @override
  String get ssiOfflinePending =>
      'Hors ligne - Les changements se synchroniseront à la connexion';

  @override
  String get ssiSyncing => 'Synchronisation...';

  @override
  String get ssiAllSynced => 'Toutes les données synchronisées';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n\'ont pas pu se synchroniser',
      one: '1 élément n\'a pas pu se synchroniser',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments en attente de synchronisation',
      one: '1 élément en attente de synchronisation',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Hors ligne';

  @override
  String get rvoLoadingAd => 'Chargement de la pub…';

  @override
  String get tbTimesUp => 'TEMPS ÉCOULÉ !';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Continuez · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Regarder une pub — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Terminer la partie';

  @override
  String get dbTitle => 'Bonus Quotidien';

  @override
  String get dbClaimToday => 'Récupérez votre récompense quotidienne !';

  @override
  String get dbComeBack => 'Revenez demain !';

  @override
  String dbDayChip(Object day) {
    return 'J$day';
  }

  @override
  String get dbTodaysReward => 'Récompense du Jour';

  @override
  String get dbAlreadyClaimed => 'Déjà récupéré aujourd\'hui';

  @override
  String get dbClaim => 'RÉCUPÉRER LA RÉCOMPENSE';

  @override
  String get dbClaim2x => 'RÉCUPÉRER 2× — VOIR UNE PUB';

  @override
  String get npPrimerTitle => 'Ne ratez rien !';

  @override
  String get npPrimerBody =>
      'Nous n\'envoyons que quelques notifications par jour — le rappel de votre défi quotidien et les événements spéciaux.\n\nPas de spam, promis. 🐍';

  @override
  String get npMaybeLater => 'Peut-être plus tard';

  @override
  String get npAllSet => '🎉 Tout est prêt !';

  @override
  String get npTurnOn => 'Activer';

  @override
  String get npSoftTitle => 'Envie de rester informé ?';

  @override
  String get npSoftBody =>
      'Activez les notifications et nous vous rappellerons vos défis quotidiens et vos séries — plus les grandes nouvelles comme les cadeaux Premium GRATUITS et les événements spéciaux.\n\nJuste quelques-unes par jour, pas de spam. 🐍';

  @override
  String get npNotNow => 'Pas maintenant';

  @override
  String get npEnable => 'Activer les notifications';

  @override
  String get aroUnlocked => 'SUCCÈS DÉBLOQUÉ';

  @override
  String get aroTapToContinue => 'Touchez pour continuer';

  @override
  String get aroSkip => 'PASSER';

  @override
  String aroSkipCount(Object count) {
    return 'PASSER ($count)';
  }

  @override
  String get luLevelUp => 'NIVEAU SUPÉRIEUR !';

  @override
  String luReached(Object level) {
    return 'Vous avez atteint le Niveau $level';
  }

  @override
  String get luNice => 'SUPER';

  @override
  String get cfTapContinue => 'Touchez n\'importe où pour continuer';

  @override
  String get cfTapSkip => 'Touchez n\'importe où pour passer';

  @override
  String get xgTitle => 'Quitter la Partie ?';

  @override
  String get xgBody =>
      'Voulez-vous vraiment quitter ? Votre progression actuelle sera perdue.';

  @override
  String get xgExit => 'Quitter';

  @override
  String get rgTitle => 'Recommencer la Partie ?';

  @override
  String get rgBody =>
      'Voulez-vous vraiment recommencer ? La partie en cours sera perdue.';

  @override
  String get rgRestart => 'Recommencer';

  @override
  String get ccTitle => 'Comment voulez-vous jouer ?';

  @override
  String get ccBody =>
      'Choisissez-en un — modifiable à tout moment dans Réglages → Commandes.';

  @override
  String get ccSwipe => 'Gestes de Glissement';

  @override
  String get ccSwipeSub => 'Glissez n\'importe où sur le plateau pour tourner.';

  @override
  String get ccDpad => 'Commandes D-Pad';

  @override
  String get ccDpadSub => 'Boutons directionnels à l\'écran.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins pièces ajoutées à votre portefeuille !';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Regarder une pub — +$coins pièces';
  }

  @override
  String get rcNoAd => 'Aucune pub disponible pour le moment';

  @override
  String get raOptIn => 'Participez — regardez pour gagner';

  @override
  String get compassSemantics => 'Indicateur de direction de glissement';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Bonus quotidien doublé — +$coins pièces bonus !';
  }

  @override
  String get nsNewNotification => 'Vous avez une nouvelle notification';

  @override
  String get nsAchievementUnlocked => '🏆 Succès Débloqué !';

  @override
  String get nsDailyReminderTitle =>
      '🐍 C\'est l\'heure de jouer à Snake Classic !';

  @override
  String get nsDailyReminderBody =>
      'Terminez votre défi quotidien et grimpez au classement !';

  @override
  String get mpErrMatchmaking => 'Échec du matchmaking. Veuillez réessayer.';

  @override
  String get mpErrCreateFailed => 'Impossible de créer la partie';

  @override
  String get mpErrJoinFailed =>
      'Impossible de rejoindre la partie. Elle est peut-être pleine ou n\'existe pas.';

  @override
  String get mpErrReadyFailed => 'Impossible de mettre à jour le statut prêt';

  @override
  String get mpErrStartFailed => 'Impossible de démarrer la partie';

  @override
  String get mpErrStartTimeout =>
      'Délai de démarrage dépassé. Veuillez réessayer.';

  @override
  String get mpErrReconnectFailed => 'Impossible de se reconnecter au match.';

  @override
  String get mpErrConnectionLost =>
      'Connexion perdue — le match n\'a pas pu reprendre.';

  @override
  String get mpErrMatchEndedAway =>
      'Le match s\'est terminé pendant votre absence.';

  @override
  String get mpErrWaitingReady =>
      'En attente que tous les joueurs soient prêts';

  @override
  String get mpErrOnlyHost => 'Seul l\'hôte peut démarrer la partie';

  @override
  String get mpErrSessionExpired =>
      'Session de jeu expirée. Veuillez créer une nouvelle partie';

  @override
  String get mpErrAlreadyStarted => 'Cette partie a déjà commencé';

  @override
  String get mpErrNeedTwoPlayers =>
      'Les matchs nécessitent exactement 2 joueurs';

  @override
  String get mpErrSignIn => 'Connectez-vous pour jouer en multijoueur';

  @override
  String get mpErrReconnectExpired => 'Délai de reconnexion expiré';

  @override
  String get mpErrCheckInternet => 'Connexion perdue. Vérifiez votre internet';

  @override
  String get mpErrUnableJoin =>
      'Impossible de rejoindre le salon. Veuillez réessayer';

  @override
  String get mpErrGeneric => 'Un problème est survenu. Veuillez réessayer';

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
    return '$count à récupérer';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins pièces, +$xp XP de passe';
  }

  @override
  String get insPoints10 => '10 points';

  @override
  String get insPoints25 => '25 points';

  @override
  String get insPoints50 => '50 points';

  @override
  String get unRules =>
      '• 3 à 20 caractères\n• Doit commencer par une lettre\n• Lettres, chiffres et tirets bas uniquement';

  @override
  String get dcTitleScoreEasy => 'Score de Débutant';

  @override
  String get dcTitleScoreMedium => 'Joueur Habile';

  @override
  String get dcTitleScoreHard => 'Maître du Score';

  @override
  String get dcTitleFoodEasy => 'Serpent Affamé';

  @override
  String get dcTitleFoodMedium => 'Mode Festin';

  @override
  String get dcTitleFoodHard => 'Insatiable';

  @override
  String get dcTitleSurvivalEasy => 'Survivant';

  @override
  String get dcTitleSurvivalMedium => 'Endurance';

  @override
  String get dcTitleSurvivalHard => 'Immortel';

  @override
  String get dcTitleGamesEasy => 'Joueur Occasionnel';

  @override
  String get dcTitleGamesMedium => 'Dévoué';

  @override
  String get dcTitleGamesHard => 'Accro du Serpent';

  @override
  String get dcTitleModeEasy => 'Amoureux du Classique';

  @override
  String get dcTitleModeMedium => 'Maître Zen';

  @override
  String get dcTitleModeHard => 'Démon de la Vitesse';

  @override
  String dcDescScore(Object target) {
    return 'Marquez au moins $target points en une seule partie';
  }

  @override
  String dcDescFood(Object target) {
    return 'Mangez $target aliments aujourd\'hui';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Survivez $target secondes en une seule partie';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Jouez $target parties aujourd\'hui',
      one: 'Jouez 1 partie aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'ajoutées à tes pièces · continue à jouer';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Jouez $target parties en $mode',
      one: 'Jouez 1 partie en $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Échauffement Hebdo';

  @override
  String get wqTitleScoreMedium => 'Réflexes Aiguisés';

  @override
  String get wqTitleScoreHard => 'Champion du Score';

  @override
  String get wqTitleFoodEasy => 'En-cas Hebdo';

  @override
  String get wqTitleFoodMedium => 'Vorace';

  @override
  String get wqTitleFoodHard => 'Sans Fond';

  @override
  String get wqTitleGamesEasy => 'Cinq par Semaine';

  @override
  String get wqTitleGamesMedium => 'Routine Installée';

  @override
  String get wqTitleGamesHard => 'Marathonien';

  @override
  String get wqTitleSurvivalEasy => 'Reptation de Deux Minutes';

  @override
  String get wqTitleSurvivalMedium => 'Reptation de Cinq Minutes';

  @override
  String get wqTitleSurvivalHard => 'Reptation de Dix Minutes';

  @override
  String get wqTitleTournament => 'Habitué des Tournois';

  @override
  String get wqTitleDailyEasy => 'Assidu du Quotidien';

  @override
  String get wqTitleDailyMedium => 'Expert du Quotidien';

  @override
  String wqDescScore(Object target) {
    return 'Marquez $target en une seule partie';
  }

  @override
  String wqDescFood(Object target) {
    return 'Mangez $target aliments cette semaine';
  }

  @override
  String wqDescGames(Object target) {
    return 'Jouez $target parties cette semaine';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Survivez $target s en une seule partie';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Jouez $target parties de tournoi',
      one: 'Jouez 1 partie de tournoi',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Terminez $target défis quotidiens cette semaine';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Défi Quotidien - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Championnat Hebdomadaire - Semaine $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Grand Prix Mensuel - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Visez le meilleur score du défi de 24 heures du jour ! Les meilleurs gagnent pièces et gloire.';

  @override
  String get tnDescWeekly =>
      'L\'affrontement hebdomadaire ultime ! Défiez les meilleurs joueurs pour des récompenses massives.';

  @override
  String get tnDescMonthly =>
      'Le plus grand tournoi du mois ! Prouvez que vous êtes le vrai maître de Snake.';

  @override
  String tnRewardRank(Object rank) {
    return 'Rang $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Récompense en pièces pour le rang $rank';
  }

  @override
  String get achTitleScore1500 => 'Élan';

  @override
  String get achDescScore1500 => 'Marquez 1 500 points en une seule partie';

  @override
  String get achTitleScore3000 => 'Sur la Lancée';

  @override
  String get achDescScore3000 => 'Marquez 3 000 points en une seule partie';

  @override
  String get achTitleScore7500 => 'Implacable';

  @override
  String get achDescScore7500 => 'Marquez 7 500 points en une seule partie';

  @override
  String get achTitleScore15000 => 'Chasseur Suprême';

  @override
  String get achDescScore15000 => 'Marquez 15 000 points en une seule partie';

  @override
  String get achTitleScore35000 => 'Esprit Machine';

  @override
  String get achDescScore35000 => 'Marquez 35 000 points en une seule partie';

  @override
  String get achTitleScore75000 => 'Au-delà du Mortel';

  @override
  String get achDescScore75000 => 'Marquez 75 000 points en une seule partie';

  @override
  String get achTitleScore250000 => 'Quart de Million';

  @override
  String get achDescScore250000 => 'Marquez 250 000 points en une seule partie';

  @override
  String get achTitleBeyondTime => 'Au-delà du Temps';

  @override
  String get achDescBeyondTime => 'Survivez 45 minutes en une seule partie';

  @override
  String get achTitleHourbound => 'Heure Pleine';

  @override
  String get achDescHourbound =>
      'Survivez une heure entière en une seule partie';

  @override
  String get achTitleSnakeDevotee => 'Dévot du Serpent';

  @override
  String get achDescSnakeDevotee => 'Jouez 2 500 parties';

  @override
  String get achTitleTenThousandClub => 'Club des Dix Mille';

  @override
  String get achDescTenThousandClub => 'Jouez 10 000 parties';

  @override
  String get achTitleZenVeteran => 'Vétéran Zen';

  @override
  String get achDescZenVeteran => 'Terminez 100 parties Zen';

  @override
  String get achTitleSpeedVeteran => 'Vétéran de la Vitesse';

  @override
  String get achDescSpeedVeteran => 'Terminez 100 parties de Défi Vitesse';

  @override
  String get achTitleMultifoodVeteran => 'Vétéran MultiNourriture';

  @override
  String get achDescMultifoodVeteran => 'Terminez 100 parties MultiNourriture';

  @override
  String get achTitleTimeattackVeteran => 'Vétéran du Contre-la-Montre';

  @override
  String get achDescTimeattackVeteran =>
      'Terminez 100 parties Contre-la-Montre';

  @override
  String get achTitleSurvivalVeteran => 'Vétéran de la Survie';

  @override
  String get achDescSurvivalVeteran => 'Terminez 100 parties de Survie';

  @override
  String get achTitlePumInitiate => 'Initié de la Folie';

  @override
  String get achDescPumInitiate => 'Terminez 10 parties de Folie de Power-ups';

  @override
  String get achTitlePumVeteran => 'Vétéran de la Folie';

  @override
  String get achDescPumVeteran => 'Terminez 100 parties de Folie de Power-ups';

  @override
  String get achTitlePerfectInitiate => 'Puriste';

  @override
  String get achDescPerfectInitiate => 'Terminez 10 parties en Partie Parfaite';

  @override
  String get achTitlePerfectVeteran => 'Discipline';

  @override
  String get achDescPerfectVeteran => 'Terminez 100 parties en Partie Parfaite';

  @override
  String get achTitleZen10000 => 'Débordement Zen';

  @override
  String get achDescZen10000 => 'Marquez 10 000 en mode Zen';

  @override
  String get achTitleSpeed5000 => 'Flou Total';

  @override
  String get achDescSpeed5000 => 'Marquez 5 000 en Défi Vitesse';

  @override
  String get achTitleMultifood10000 => 'Buffet Sans Fin';

  @override
  String get achDescMultifood10000 => 'Marquez 10 000 en MultiNourriture';

  @override
  String get achTitleTimeattack5000 => 'Course Contre la Montre';

  @override
  String get achDescTimeattack5000 => 'Marquez 5 000 en Contre-la-Montre';

  @override
  String get achTitlePum2000 => 'Sous Tension';

  @override
  String get achDescPum2000 => 'Marquez 2 000 en Folie de Power-ups';

  @override
  String get achTitlePerfect1000 => 'Course Impeccable';

  @override
  String get achDescPerfect1000 => 'Marquez 1 000 en mode Partie Parfaite';

  @override
  String get achTitleComboSingularity => 'Singularité de Combos';

  @override
  String get achDescComboSingularity =>
      'Réussissez un combo 200x en une seule partie';

  @override
  String get achTitleWorldSerpent => 'Serpent-Monde';

  @override
  String get achDescWorldSerpent =>
      'Faites grandir le serpent jusqu\'à 750 de longueur';

  @override
  String get achTitleLightspeed => 'Vitesse Lumière';

  @override
  String get achDescLightspeed =>
      'Atteignez le niveau 30 en jeu dans une même partie';

  @override
  String get achTitlePowerOverwhelming => 'Puissance Absolue';

  @override
  String get achDescPowerOverwhelming => 'Ramassez 5 000 power-ups au total';

  @override
  String get achTitleGreedIsGood => 'La Cupidité a du Bon';

  @override
  String get achDescGreedIsGood =>
      'Ramassez 25 power-ups Multiplicateur de Score';

  @override
  String get achTitleTimeBender => 'Maître du Ralenti';

  @override
  String get achDescTimeBender => 'Ramassez 25 power-ups Ralenti';

  @override
  String get achTitleGastronome => 'Gastronome';

  @override
  String get achDescGastronome => 'Mangez 100 000 aliments au total';

  @override
  String get achTitleLivingLegend => 'Légende Vivante';

  @override
  String get achDescLivingLegend => 'Cumulez 50 000 000 de points au total';

  @override
  String get achTitlePerpetualMotion => 'Mouvement Perpétuel';

  @override
  String get achDescPerpetualMotion => 'Série de 50 parties (30 s+ chacune)';

  @override
  String get achTitleImmaculate => 'Immaculé';

  @override
  String get achDescImmaculate => 'Réussissez 100 parties parfaites';

  @override
  String get achTitleFortnightFaithful => 'Fidèle Quinzaine';

  @override
  String get achDescFortnightFaithful => 'Jouez 14 jours consécutifs';

  @override
  String get achTitleSteadySnake => 'Serpent Constant';

  @override
  String get achDescSteadySnake => 'Survivez 30 s+ dans 100 parties';

  @override
  String get achTitleMarathonMonth => 'Esprit Marathon';

  @override
  String get achDescMarathonMonth => 'Survivez 30 s+ dans 1 000 parties';

  @override
  String get achTitleLunchtimeLegend => 'Légende du Déjeuner';

  @override
  String get achDescLunchtimeLegend => 'Terminez une partie entre midi et 14 h';

  @override
  String get achTitleVersusFirstWin => 'Rival secoué';

  @override
  String get achDescVersusFirstWin => 'Gagnez votre premier match Versus';

  @override
  String get achTitleVersusWins10 => 'Habitué des duels';

  @override
  String get achDescVersusWins10 => 'Gagnez 10 matchs Versus';

  @override
  String get achTitleVersusWins50 => 'Champion de l\'arène';

  @override
  String get achDescVersusWins50 => 'Gagnez 50 matchs Versus';

  @override
  String get achTitleVersusHouse5 => 'Invité de la maison';

  @override
  String get achDescVersusHouse5 => 'Battez 5 fois le serpent de la maison';

  @override
  String get achTitleVersusBeatExpert => 'Règles de la maison';

  @override
  String get achDescVersusBeatExpert =>
      'Battez le serpent de la maison à pleine puissance';

  @override
  String get achTitleVersusHumanWin => 'Adversaire digne';

  @override
  String get achDescVersusHumanWin => 'Battez un vrai joueur en Versus';

  @override
  String get achTitleVersusBlowout => 'Raclée';

  @override
  String get achDescVersusBlowout =>
      'Gagnez un match Versus avec 50 points d\'avance ou plus';

  @override
  String get achTitleCloseCall => 'De justesse';

  @override
  String get achDescCloseCall => 'Évitez un crash au dernier moment';

  @override
  String get achTitleCloseCall25 => 'Réflexes de chat';

  @override
  String get achDescCloseCall25 => 'Évitez 25 crashs au dernier moment';

  @override
  String get achTitleCloseCall100 => 'Neuf vies';

  @override
  String get achDescCloseCall100 => 'Évitez 100 crashs au dernier moment';

  @override
  String get achTitleDoubleEscape => 'Double évasion';

  @override
  String get achDescDoubleEscape =>
      'Évitez 2 crashs au dernier moment dans une partie';

  @override
  String get achTitleThemeCollector3 => 'Décorateur';

  @override
  String get achDescThemeCollector3 => 'Possédez 3 thèmes premium';

  @override
  String get achTitleThemeCollector6 => 'Galeriste';

  @override
  String get achDescThemeCollector6 => 'Possédez 6 thèmes premium';

  @override
  String get achTitleDressedUp => 'Sur son trente-et-un';

  @override
  String get achDescDressedUp =>
      'Terminez une partie avec un skin et une traînée';

  @override
  String get achTitleSeasonalStyle => 'Style de saison';

  @override
  String get achDescSeasonalStyle =>
      'Terminez une partie avec un thème à durée limitée';

  @override
  String get achTitleSeasonTier10 => 'Grimpeur de saison';

  @override
  String get achDescSeasonTier10 => 'Atteignez le palier 10 de la Saison';

  @override
  String get achTitleSeasonTier30 => 'Sommet de saison';

  @override
  String get achDescSeasonTier30 => 'Atteignez le palier 30 de la Saison';

  @override
  String get achTitleQuestSweep => 'Carton plein';

  @override
  String get achDescQuestSweep =>
      'Terminez toutes les quêtes hebdo en une semaine';

  @override
  String get achTitleChristmasRun => 'Jour de neige';

  @override
  String get achDescChristmasRun => 'Terminez une partie le jour de Noël';

  @override
  String get achTitleNewYearRun => 'Nouveau départ';

  @override
  String get achDescNewYearRun => 'Terminez une partie le jour de l\'An';

  @override
  String get legalNoticePrefix => 'En jouant, vous acceptez nos ';

  @override
  String get legalNoticeAnd => ' et ';

  @override
  String get dayOneReminderTitle => 'Ton serpent te réclame 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Ton record est $score. Tu penses pouvoir le battre ?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Une partie rapide ? Ton premier record t\'attend.';

  @override
  String get rvAteFoodUnknown => '🍎 A mangé de la nourriture';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ A ramassé un bonus';

  @override
  String get boardTall => 'Haut';

  @override
  String get boardTallDesc =>
      'Remplit l\'écran du téléphone — plus de place pour courir';

  @override
  String get boardTallPlus => 'Haut Plus';

  @override
  String get boardTallPlusDesc => 'Une arène plus grande au format téléphone';

  @override
  String get mpErrReadyTimeout =>
      'Votre match n\'a pas commencé : tout le monde n\'était pas prêt. Touchez Trouver un rival pour réessayer.';

  @override
  String get mpErrHostDidNotStart =>
      'L\'hôte n\'a jamais lancé le match. Touchez Trouver un rival pour réessayer.';

  @override
  String get mpErrNoResult =>
      'Le match est terminé, mais son résultat n\'est pas arrivé sur cet appareil.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Vérification · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'En attente que votre adversaire soit prêt…';

  @override
  String get gameDirectionalPad => 'Croix directionnelle';

  @override
  String get gamePauseGame => 'Mettre en pause';

  @override
  String get gameResumeGame => 'Reprendre la partie';

  @override
  String get gameLeaveMatch => 'Quitter le match';

  @override
  String get gameSteerUp => 'Aller vers le haut';

  @override
  String get gameSteerDown => 'Aller vers le bas';

  @override
  String get gameSteerLeft => 'Aller à gauche';

  @override
  String get gameSteerRight => 'Aller à droite';

  @override
  String get mpTurnBlocked => 'Bloqué';

  @override
  String get insHudPause => 'Bouton pause';

  @override
  String get insHudPauseDesc =>
      'Pause ou reprise — en haut à droite de l’écran';

  @override
  String get insDpad => 'Croix directionnelle à l’écran';

  @override
  String get insDpadDesc => 'Quatre boutons fléchés, un par direction';

  @override
  String get insControlsNote =>
      'Choisis tes commandes et leur taille dans Réglages → Commandes, ou depuis le menu pause en cours de partie.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => '1c1 en ligne';

  @override
  String get insVersusOnlineDesc =>
      'Règles classiques, deux serpents, un plateau, en temps réel';

  @override
  String get insVersusQuick => 'Partie rapide';

  @override
  String get insVersusQuickDesc => 'Te trouve un adversaire automatiquement';

  @override
  String get insVersusRoom => 'Salon privé';

  @override
  String get insVersusRoomDesc =>
      'Crée un salon et partage le code, ou rejoins celui d’un ami';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1c1 Classique · Partie rapide ou invite un ami';

  @override
  String get hwVersusTitle => 'Affronte quelqu’un';

  @override
  String get hwVersusMsg =>
      'Versus, c’est du 1c1 Classique en ligne. La partie rapide te trouve un adversaire, ou crée un salon privé et invite un ami.';

  @override
  String get hwHelpTitle => 'Autre chose ?';

  @override
  String get hwHelpMsg =>
      'Les réglages, et aussi succès, rediffusions, tournois, amis et règles : tout derrière cet engrenage.';

  @override
  String get insOnPhone => 'Sur cet appareil';

  @override
  String get insOnKeyboard => 'Au clavier';

  @override
  String get insSwipe => 'Balayer';

  @override
  String get insSwipeDesc =>
      'Balaie n\'importe où sur l\'écran : haut, bas, gauche ou droite';

  @override
  String get insFoodNote =>
      'La nourriture apparaît au hasard. Plus elle est rare, plus elle rapporte.';

  @override
  String get insGoldenApple => 'Pomme dorée';

  @override
  String get insGoldenAppleDesc => '100 points · disparaît vite';

  @override
  String get insDietBerry => 'Baie légère';

  @override
  String get insDietBerryDesc => '5 points · te raccourcit de 3';

  @override
  String get rvAteGoldenApple => '✨ Pomme dorée !';

  @override
  String get rvAteDietBerry => '🫐 Baie légère : 3 de moins';

  @override
  String get insCombos => 'COMBOS';

  @override
  String get insCombosBody =>
      'Continue de manger pour enchaîner un combo : 5 bouchées d\'affilée valent ×1,5, 10 ×2, 20 ×3. Six secondes sans manger le remettent à zéro (jamais en Mode Zen).';

  @override
  String get insPowerUps => 'BONUS';

  @override
  String get insPowerUpsBody =>
      'Il en apparaît un de temps en temps sur le plateau. Passe dessus et il agit aussitôt.';

  @override
  String get insModes => 'MODES DE JEU';

  @override
  String get insModesNote =>
      'Tous gratuits. Change de mode avec ◀ ▶ sur l\'écran d\'accueil.';

  @override
  String get settingsSectionYourGame => 'TON JEU';

  @override
  String get settingsStatisticsSubtitle => 'Toutes tes parties, comptées';

  @override
  String get settingsReplaysSubtitle => 'Revois tes parties enregistrées';

  @override
  String get updateAvailableTitle => 'Mise à jour disponible';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version est sur l’App Store. Mettez à jour pour profiter des dernières nouveautés et corrections.';
  }

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredBody =>
      'Cette version de Snake Classic n’est plus prise en charge. Mettez à jour depuis l’App Store pour continuer à jouer.';

  @override
  String get updateActionUpdate => 'Mettre à jour';

  @override
  String get updateActionLater => 'Plus tard';

  @override
  String get updateOpenStoreFailed => 'Impossible d’ouvrir l’App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Cette version de Snake Classic n’est plus prise en charge. Mettez à jour depuis Google Play pour continuer à jouer.';

  @override
  String get updateOpenPlayFailed => 'Impossible d’ouvrir Google Play';

  @override
  String get lbHomeHint => 'FONCE DANS UN BLOC. OU TOUCHE-LE. ON NE JUGE PAS.';

  @override
  String get lbDailyAllFed => 'RASSASIÉ. REVIENS DEMAIN.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MODE $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'TON RECORD';

  @override
  String get lbPlay => 'JOUER';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'VERSUS';

  @override
  String lbHomeVersusSub(String rating) {
    return '1c1 · cote $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'DÉFIS $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'reset dans $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'SAISON';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours restants',
      one: '$days jour restant',
    );
    return 'Palier $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'CLASSEMENT';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · ça grimpe';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Record : $score';
  }

  @override
  String get lbHomeStore => 'BOUTIQUE';

  @override
  String get lbHomeStoreSub => 'Skins, thèmes, traînées';

  @override
  String get lbHomeProfile => 'PROFIL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'ASTUCE';

  @override
  String get lbTip1 => 'Le mur ne bouge pas. Toi, si.';

  @override
  String get lbTip2 =>
      'Les combos s\'éteignent après 6 secondes. Continue à mâcher.';

  @override
  String get lbTip3 => 'Le mode Zen n\'a pas de murs. Mais il t\'a, toi.';

  @override
  String get lbTip4 =>
      'Les parties en Facile restent hors classement. Pas de honte.';

  @override
  String get lbTip5 =>
      'Le bonus vaut 25. Le spécial, 50. La gourmandise est gratuite.';

  @override
  String get lbTip6 => 'Balaie tôt. Le serpent ne fait pas dans le brusque.';

  @override
  String get lbTip7 =>
      'Partie Parfaite : ne repasse jamais sur la même case. Bonne chance.';

  @override
  String get lbTip8 =>
      'Les joueurs Pro revivent gratis. Je dis ça, je dis rien.';

  @override
  String lbSplashStatus(String pct) {
    return 'ON FAIT CHAUFFER LES POMMES… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · AUCUN SERPENT N\'A ÉTÉ BLESSÉ';
  }

  @override
  String get lbSetupTitle => 'PRÉPARATION';

  @override
  String get lbSetupSubtitle =>
      'Choisis ton poison. Tous les modes sont gratuits. Pour toujours.';

  @override
  String get lbSetupMode => 'MODE';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODES · 0 MUR PAYANT';
  }

  @override
  String get lbSetupBoard => 'PLATEAU';

  @override
  String get lbSetupDifficulty => 'DIFFICULTÉ';

  @override
  String get lbSetupLoadout => 'ÉQUIPEMENT';

  @override
  String get lbSetupGet => 'OBTENIR';

  @override
  String get lbBoardTall => 'HAUT';

  @override
  String get lbModeLineClassic => 'Les murs mordent.';

  @override
  String get lbModeLineZen => 'Pas de murs. Que des vibes.';

  @override
  String get lbModeLineSpeed => 'Vite. Puis plus vite.';

  @override
  String get lbModeLineMultiFood => 'Le buffet est ouvert.';

  @override
  String get lbModeLineSurvival => '3 vies. Dépense-les bien.';

  @override
  String get lbModeLineTimeAttack => '3 minutes. Mange tout.';

  @override
  String get lbModeLinePowerUp => 'Des power-ups. Partout.';

  @override
  String get lbModeLinePerfect => 'Jamais deux fois.';

  @override
  String get lbDiffEasyLine => 'entraînement · non classé';

  @override
  String get lbDiffNormalLine => 'le rythme classique';

  @override
  String get lbDiffHardLine => 'pour les frimeurs';

  @override
  String lbComboWarm(String mult) {
    return '×$mult TIÈDE';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult CHAUD · MANGE ENCORE';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult EN FEU';
  }

  @override
  String get lbComboDecay => 'MANGE UN TRUC. MAINTENANT.';

  @override
  String get lbComboBroken => 'combo perdu. ça arrive.';

  @override
  String lbLevelUp(String level) {
    return 'NIV $level · PLUS VITE';
  }

  @override
  String lbLevelShort(String level) {
    return 'NIV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'INVINCIBLE · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'les murs, c\'est plutôt une suggestion';

  @override
  String lbPowerSpeed(String secs) {
    return 'VITESSE · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'accroche-toi';

  @override
  String lbPowerSlow(String secs) {
    return 'RALENTI · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'savoure';

  @override
  String lbPowerScore(String secs) {
    return 'SCORE 2× · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'AIMANT · ${secs}s';
  }

  @override
  String get lbRewindReady => 'RETOUR PRÊT';

  @override
  String perkLevelReached(int level) {
    return 'Niveau $level atteint';
  }

  @override
  String get perkPickTitle => 'CHOISIS-EN UN';

  @override
  String get perkShield => 'Second souffle';

  @override
  String get perkShieldDesc =>
      'Ton prochain crash te ramène 2 secondes en arrière';

  @override
  String get perkSlow => 'Ralentir';

  @override
  String get perkSlowDesc => 'Ralenti pendant 20 secondes';

  @override
  String get perkDouble => 'Points doublés';

  @override
  String get perkDoubleDesc => 'Points ×2 pendant 20 secondes';

  @override
  String get perkMagnetDesc =>
      'Attire la nourriture proche dans ta bouche pendant 20 secondes';

  @override
  String lbPowerEnding(String name, String secs) {
    return 'FIN DE $name · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SECONDES. PANIQUE AVEC MODÉRATION.';

  @override
  String lbLifeLost(String left) {
    return '1 VIE EN MOINS · ENCORE $left';
  }

  @override
  String lbHudLen(String len) {
    return 'TAILLE $len';
  }

  @override
  String get lbScoreLabel => 'SCORE';

  @override
  String get lbTurnLeft => 'À GAUCHE';

  @override
  String get lbTurnRight => 'À DROITE';

  @override
  String get lbSwipeToSteer => 'BALAIE POUR DIRIGER';

  @override
  String get lbPauseTitle => 'PAUSE';

  @override
  String get lbPauseLine => 'La pomme attendra. Sans doute.';

  @override
  String get lbResume => 'REPRENDRE';

  @override
  String get lbResumeSub => '3 · 2 · 1, ET C\'EST PARTI';

  @override
  String get lbRestart => 'RECOMMENCER';

  @override
  String get lbRestartSub => 'même mode';

  @override
  String get lbPauseSettings => 'RÉGLAGES';

  @override
  String get lbPauseSettingsSub => 'commandes · son';

  @override
  String get lbQuit => 'RETOUR AU MENU';

  @override
  String get lbQuitSub => 'la partie s\'arrête là';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'JUSQU\'ICI · $score PTS · TAILLE $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'BONK !';

  @override
  String lbCrashWall1(String len) {
    return 'Tu as embrassé le mur à la taille $len.';
  }

  @override
  String get lbCrashWall2 => 'Le mur était là avant toi.';

  @override
  String get lbCrashWall3 => 'Les murs : invaincus depuis toujours.';

  @override
  String get lbCrashWallScore => 'LE MUR : 1 · TOI : 0';

  @override
  String get lbCrashSelfTitle => 'AÏE.';

  @override
  String get lbCrashSelf1 => 'Tu t\'es mordu. Pourquoi ?';

  @override
  String get lbCrashSelf2 => 'La queue : délicieuse, apparemment.';

  @override
  String get lbCrashSelf3 => 'Auto-grignotage détecté.';

  @override
  String get lbCrashTimeTitle => 'TEMPS !';

  @override
  String get lbCrashTime1 => 'Temps écoulé. Les pommes se sont enfuies.';

  @override
  String lbCrashTime2(String food) {
    return 'Trois minutes, $food pommes. Respect.';
  }

  @override
  String get lbCrashStepTitle => 'REPASSÉ.';

  @override
  String get lbCrashStep1 =>
      'Tu as marché sur ta propre trace. Partie Parfaite ne pardonne pas.';

  @override
  String get lbCrashQuitTitle => 'ABANDON.';

  @override
  String get lbCrashQuit1 => 'Partie arrêtée par toi. On n\'a rien vu.';

  @override
  String get lbCrashGeneric => 'Partie terminée.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'SECONDE CHANCE ?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Garde ta taille de $len et tes $score points.';
  }

  @override
  String get lbReviveWatch => 'VOIR UNE PUB · GRATUIT';

  @override
  String lbRevivePay(String cost) {
    return 'PAYER $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'tu as $coins';
  }

  @override
  String get lbReviveDecline => 'NAN, MONTRE-MOI MON SCORE';

  @override
  String get lbRevivePro => 'REVIVRE · GRATUIT AVEC PRO';

  @override
  String get lbReviveProHint =>
      'Les joueurs Pro revivent gratis. Je dis ça, je dis rien.';

  @override
  String get lbGoBest => 'RECORD';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'si près. (pas vraiment.)';

  @override
  String get lbGoNewBest => 'NOUVEAU RECORD !';

  @override
  String get lbGoNewBestLine => 'À encadrer.';

  @override
  String lbGoRun(String run) {
    return 'PARTIE $run';
  }

  @override
  String get lbGoChartTitle => 'TA PARTIE, DÉROULÉE';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food BOUCHÉES · PIC ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 COLONNE = 1 BOUCHÉE · PLUS HAUT = PLUS BON';

  @override
  String get lbGoNoBites =>
      'Rien mangé cette partie. Le graphique commence à la première bouchée.';

  @override
  String get lbAgain => 'ENCORE';

  @override
  String get lbGoContinue => 'CONTINUER';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ ou pub · garde ta taille $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'gratuit avec Pro · garde ta taille $len';
  }

  @override
  String get lbGoRevive => 'REVIVRE';

  @override
  String get lbGoReviveWatchAd => 'VOIR UNE PUB';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'ou $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRATUIT · PRO';

  @override
  String get lbGoReviveTimedOut => 'TEMPS ÉCOULÉ';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ GAGNÉS';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return 'défis prêts : $ready · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'rien à récupérer · continue à jouer';

  @override
  String get lbClaim => 'RÉCUPÉRER';

  @override
  String get lbGoDoubleCoins => 'PIÈCES ×2 · PUB';

  @override
  String get lbGoWatchReplay => 'VOIR LE REPLAY';

  @override
  String get lbHome => 'ACCUEIL';

  @override
  String get lbDailyTitle => 'DÉFIS DU JOUR';

  @override
  String get lbDailySubtitle => 'Trois en-cas par jour. Sur ordonnance.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done SUR $total FAITS';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'série : $days jours',
      one: 'série : $days jour',
    );
    return '$_temp0 · reset dans $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'reset dans $time';
  }

  @override
  String get lbClaimAll => 'TOUT RÉCUPÉRER';

  @override
  String get lbClaimAllDouble => 'TOUT RÉCUPÉRER ×2';

  @override
  String get lbClaimAllDoubleLine => 'une courte pub, butin doublé';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'QUÊTES HEBDO · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'le gros butin tombe dimanche';

  @override
  String get lbWeeklyTitle => 'HEBDO';

  @override
  String get lbWeeklySubtitle =>
      'Des en-cas plus gros. Sept jours pour les finir.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'JOUER EN $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROPHÉES';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked sur $total. Les $locked autres te jugent.';
  }

  @override
  String get lbFilterAll => 'TOUS';

  @override
  String lbFilterUnlocked(String count) {
    return 'DÉBLOQUÉS $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'VERROUILLÉS $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% FINI · $claimed RÉCUPÉRÉS · $waiting EN ATTENTE';
  }

  @override
  String get lbClaimed => 'RÉCUPÉRÉ';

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
      other: '$days jours restants',
      one: '$days jour restant',
    );
    return '$season · $_temp0. Profites-en.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · saison terminée. Une nouvelle arrive.';
  }

  @override
  String get lbTier => 'PALIER';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'PISTE PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP POUR LE PALIER $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'PROCHAIN · PALIER $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Encore $n paliers. Mange plus vite.',
      one: 'Encore $n palier. Mange plus vite.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n PALIERS',
      one: '$n PALIER',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · VOIR UNE PUB';
  }

  @override
  String get lbYouAreHere => 'TU ES ICI';

  @override
  String get lbFree => 'GRATUIT';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'CLASSEMENT';

  @override
  String get lbRanksSubtitle =>
      'Classé selon ta meilleure partie. Aucune pression.';

  @override
  String get lbTabGlobal => 'MONDIAL';

  @override
  String get lbTabWeekly => 'HEBDO';

  @override
  String get lbTabFriends => 'AMIS';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · TOI · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'TOI · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$gap derrière $leader. Grignote plus fort.';
  }

  @override
  String get lbRanksLeader => 'Tu es #1. Tout le monde te court après.';

  @override
  String get lbRanksEasyOnly =>
      'Les parties en Facile ne comptent pas. Le Normal t\'attend.';

  @override
  String get lbRanksOffline =>
      'Le classement a besoin d\'Internet. Ton serpent, non.';

  @override
  String get lbRanksEmpty => 'Personne ici pour l\'instant. Sois le premier.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n parties',
      one: '$n partie',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PROFIL';

  @override
  String get lbProfileSubtitle => 'Ton serpent, en chiffres.';

  @override
  String get lbFunFact => 'ANECDOTE';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies tartes',
      one: '$pies tarte',
    );
    return '$apples pommes mangées. Ça fait environ $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0 à ramper. Hydrate-toi.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups power-ups ramassés',
      one: '$powerups power-up ramassé',
    );
    return '$_temp0. Gourmand, on adore.';
  }

  @override
  String get lbSynced => 'SYNCHRONISÉ';

  @override
  String get lbSyncedLine =>
      'Hors ligne ? Joue quand même. On rattrapera plus tard.';

  @override
  String get lbSyncPending => 'SYNCHRO EN ATTENTE';

  @override
  String get lbGuest => 'MODE INVITÉ';

  @override
  String get lbGuestLine =>
      'Lie un compte pour garder ce serpent pour toujours.';

  @override
  String lbSignedInWith(String provider) {
    return 'CONNECTÉ · $provider';
  }

  @override
  String get lbStatBest => 'RECORD';

  @override
  String get lbStatGames => 'PARTIES';

  @override
  String get lbStatPlayTime => 'TEMPS DE JEU';

  @override
  String get lbStatAverage => 'MOYENNE';

  @override
  String get lbStatFood => 'BOUCHÉES';

  @override
  String get lbStatPowerups => 'POWER-UPS';

  @override
  String get lbStats => 'STATS';

  @override
  String get lbReplays => 'REPLAYS';

  @override
  String get lbFriends => 'AMIS';

  @override
  String get lbTrophies => 'TROPHÉES';

  @override
  String lbFriendsOn(String count) {
    return '$count EN LIGNE';
  }

  @override
  String get lbStoreTitle => 'BOUTIQUE';

  @override
  String get lbStoreSubPro => 'Zéro pub. Tout le style. À toi de voir.';

  @override
  String get lbStoreSubCoins => 'Des pièces pour les impatients.';

  @override
  String get lbStoreSubThemes => 'Nouveau plateau, mêmes mauvaises habitudes.';

  @override
  String get lbStoreSubSkins => 'Même serpent. Bien plus de style.';

  @override
  String get lbStoreSubTrails => 'Laisse ta marque.';

  @override
  String get lbStoreSubPowerups => 'Petites triches. Totalement légales.';

  @override
  String get lbSnakeCoins => 'PIÈCES SNAKE';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRATUITS';
  }

  @override
  String get lbFreeCoinsLine => 'regarde une courte pub';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Aucune pub. Pas une. Jamais.';

  @override
  String get lbProPerkRevive => 'Une seconde vie gratuite, à chaque partie';

  @override
  String lbProPerkThemes(String count) {
    return 'Jouez dans les $count mondes peints';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Portez n’importe lequel des $skins skins et des $trails traînées';
  }

  @override
  String get lbProPerkCoins =>
      'Atteignez vos objectifs de boutique deux fois plus vite';

  @override
  String get lbMonthly => 'MENSUEL';

  @override
  String get lbYearly => 'ANNUEL';

  @override
  String get lbPerMonth => 'par mois';

  @override
  String get lbGoPro => 'PASSER PRO';

  @override
  String get lbProActive => 'PRO ACTIVÉ';

  @override
  String get lbProActiveLine => 'Merci de soutenir le serpent.';

  @override
  String get lbStoreFooter =>
      'Prix fournis par ta boutique d\'applis. Résiliable à tout moment.';

  @override
  String get lbRestorePurchases => 'RESTAURER LES ACHATS';

  @override
  String get lbRestoreAccountHint =>
      'Vous avez plusieurs comptes ? Les achats restent liés au compte avec lequel vous les avez faits. Connectez-vous avec ce compte pour les restaurer.';

  @override
  String get settingsRestoreSubtitle =>
      'Connectez-vous avec le compte utilisé pour l\'achat';

  @override
  String get purchaseOtherAccountTitle => 'Acheté avec un autre compte';

  @override
  String get purchaseOtherAccountBody =>
      'Cet achat a été effectué avec un autre compte Snake Classic et reste lié à ce compte. Si vous avez plusieurs comptes, connectez-vous avec celui utilisé pour l\'achat.';

  @override
  String lbBuyPrice(String price) {
    return 'ACHETER · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'ACHETER · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'ou gratuit avec Pro';

  @override
  String get lbEquipped => 'ÉQUIPÉ';

  @override
  String get lbEquip => 'ÉQUIPER';

  @override
  String get lbSkinTagGolden => 'Riche. Célèbre. Un peu crâneur.';

  @override
  String get lbSkinTagFire => 'Brûlant au toucher.';

  @override
  String get lbSkinTagIce => 'Garde son sang-froid.';

  @override
  String get lbSkinTagElectric => 'Vif comme l\'éclair.';

  @override
  String get lbSkinTagRainbow => 'Toutes les couleurs. D\'un coup.';

  @override
  String get lbSkinTagNeon => 'Visible depuis l\'espace.';

  @override
  String get lbSkinTagShadow => 'Tu le vois, là ?';

  @override
  String get lbSkinTagGalaxy => 'Contient des multitudes.';

  @override
  String get lbSkinTagCrystal => 'Fragile. Avec soin.';

  @override
  String get lbSkinTagCosmic => 'Énergie format univers.';

  @override
  String get lbSkinTagDragon => 'Légalement pas un dragon.';

  @override
  String get lbSettingsTitle => 'RÉGLAGES';

  @override
  String get lbSettingsSubtitle => 'Bidouille jusqu\'à ce que ça colle.';

  @override
  String get lbControls => 'COMMANDES';

  @override
  String get lbCtrlSwipe => 'BALAYAGE';

  @override
  String get lbCtrlSwipeSub => 'partout';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 flèches';

  @override
  String get lbCtrlTurn => 'VIRAGE';

  @override
  String get lbCtrlTurnSub => 'gauche · droite';

  @override
  String get lbCtrlStick => 'JOYSTICK';

  @override
  String get lbCtrlStickSub => 'flottant';

  @override
  String get lbCtrlTagSwipe => 'Classique';

  @override
  String get lbCtrlTagDpad => 'Précis';

  @override
  String get lbCtrlTagTurn => 'Détendu';

  @override
  String get lbCtrlTagStick => 'Le préféré du créateur';

  @override
  String get gameJoystickHintDetail =>
      'Glissez en haut, en bas, à gauche ou à droite';

  @override
  String get lbGameplay => 'GAMEPLAY';

  @override
  String get lbMode => 'MODE';

  @override
  String get lbBoard => 'PLATEAU';

  @override
  String get lbDifficulty => 'DIFFICULTÉ';

  @override
  String get lbCrashReplay => 'REPLAY DU CRASH';

  @override
  String get lbCrashReplaySub => 'à quel point on insiste';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'TAUX DE RAFRAÎCHISSEMENT ÉLEVÉ';

  @override
  String get settingsHighRefreshUnavailable => 'indisponible sur cet écran';

  @override
  String get lbTheme => 'THÈME';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free GRATUITS · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'SON & SENSATIONS';

  @override
  String get lbSoundFx => 'BRUITAGES';

  @override
  String get lbSoundFxSub => 'croustillants, comme prévu';

  @override
  String get lbMusic => 'MUSIQUE';

  @override
  String get lbHaptics => 'VIBRATIONS';

  @override
  String get lbHapticsSub => 'un petit bzz à chaque bouchée';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'fluide comme du beurre (si ton téléphone suit)';

  @override
  String get lbReplayTutorial => 'REVOIR LE TUTORIEL';

  @override
  String get lbPrivacy => 'CONFIDENTIALITÉ';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle =>
      'De vrais gens. De vrais serpents. De vraies embrouilles.';

  @override
  String get lbWins => 'VICTOIRES';

  @override
  String get lbLosses => 'DÉFAITES';

  @override
  String get lbDraws => 'NULS';

  @override
  String get lbRating => 'COTE';

  @override
  String get lbQuickMatch => 'PARTIE RAPIDE';

  @override
  String get lbQuickMatchLine =>
      '1c1 Classique. On te trouve un rival en quelques secondes.';

  @override
  String get lbFindMatch => 'TROUVER UN RIVAL';

  @override
  String lbSearching(String secs) {
    return 'ON FLAIRE UN RIVAL… ${secs}s';
  }

  @override
  String get lbCancel => 'ANNULER';

  @override
  String get lbGotCode => 'UN CODE ?';

  @override
  String get lbGotCodeLine =>
      'Six lettres. La casse ne compte pas. L\'amitié, peut-être.';

  @override
  String get lbCreateRoom => 'CRÉER UN SALON';

  @override
  String get lbCreateRoomLine => 'Invite un ami. Ou un faux ami.';

  @override
  String get lbHouseSnake =>
      'Personne de courageux en ligne ? Le serpent maison arrive après 15 s. Il ne chambre pas.';

  @override
  String get lbTournamentsLive => 'TOURNOIS · EN COURS';

  @override
  String get lbTournamentsLine => 'Bronze gratuit · entrées Argent & Or';

  @override
  String get lbRoomTitle => 'SALON';

  @override
  String get lbRoomSubtitle => 'Partage le code. Attends nerveusement.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'JOUEURS $count/$max';
  }

  @override
  String get lbYou => 'TOI';

  @override
  String get lbRival => 'RIVAL';

  @override
  String get lbWaitingYou => 'EN ATTENTE · touche prêt, héros';

  @override
  String get lbWaiting => 'EN ATTENTE';

  @override
  String get lbReadyThem => 'PRÊT · s\'étire d\'un air menaçant';

  @override
  String get lbReadyYou => 'PRÊT · nerfs d\'acier';

  @override
  String get lbReadyCheck => 'TOUS PRÊTS ?';

  @override
  String get lbReady => 'PRÊT';

  @override
  String get lbLeaveRoom => 'QUITTER LE SALON';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'EN COURS';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival a $gap points d\'avance. Impoli.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Tu as $gap d\'avance. Ne t\'emballe pas.';
  }

  @override
  String get lbMatchTied => 'Égalité parfaite. Mange un truc.';

  @override
  String get lbVictory => 'VICTOIRE';

  @override
  String lbVictoryLine(String rival) {
    return 'Tu as été plus serpent que $rival.';
  }

  @override
  String get lbDefeat => 'DÉFAITE';

  @override
  String lbDefeatLine(String rival) {
    return '$rival a gagné celle-là.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Les deux serpents se sont crashés. Le score a tranché.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival va être insupportable maintenant.';
  }

  @override
  String get lbDraw => 'ÉGALITÉ';

  @override
  String get lbDrawLine => 'Parfaitement équilibré. Revanche ?';

  @override
  String get lbVersusFooterVictory =>
      'Chaque victoire n\'est qu\'un titre à défendre.';

  @override
  String get lbVersusFooterDraw =>
      'Chaque égalité n\'est qu\'une belle qui attend.';

  @override
  String get lbVersusFooterDefeat =>
      'Chaque défaite n\'est qu\'une revanche qui attend.';

  @override
  String get lbFinal => 'TERMINÉ';

  @override
  String get lbMatchOver => 'Match terminé.';

  @override
  String get lbLength => 'TAILLE';

  @override
  String get lbSurvived => 'SURVÉCU';

  @override
  String get lbRematch => 'REVANCHE';

  @override
  String get lbBackToLobby => 'RETOUR AU LOBBY';

  @override
  String get lbAdBreak => 'PAUSE PUB';

  @override
  String lbAdBreakLine(String coins) {
    return 'Une pub arrive. Regarde-la en entier pour $coins pièces ?';
  }

  @override
  String get lbAdBreakLine2 => 'Ou prends-en une courte, sans pièces.';

  @override
  String lbAdStartsIn(String secs) {
    return 'DÉBUT DANS $secs · OU CHOISIS LA COURTE';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ À LA FIN';
  }

  @override
  String get lbWatchNow => 'REGARDER';

  @override
  String get lbShortAd => 'PUB COURTE';

  @override
  String get lbAdBackHint => 'Le geste retour choisit aussi la pub courte.';

  @override
  String get lbAdStarting => 'LA PUB DÉMARRE…';

  @override
  String get lbNoAdNow =>
      'Pas de pub pour l\'instant. Réessaie dans un instant.';

  @override
  String get lbServerDown =>
      'Nos serveurs ont fait bonk. Ta progression est en sécurité sur ce téléphone.';

  @override
  String get lbHomeVersusSubOffline => '1c1 · vrais rivaux';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count récompenses à réclamer',
      one: '$count récompense à réclamer',
    );
    return 'Palier $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Gagne de l\'XP à chaque partie';

  @override
  String get lbMenuHowToPlay => 'COMMENT JOUER';

  @override
  String get lbMenuTournaments => 'TOURNOIS';

  @override
  String get lbMenuAbout => 'À PROPOS';

  @override
  String get lbMenuHowToPlaySub => 'Balayages, modes, power-ups';

  @override
  String get lbMenuAboutSub => 'version, crédits, mentions légales';

  @override
  String get lbMenuFriendsSub => 'Ajoute des rivaux, vois qui joue';

  @override
  String get lbMenuTrophiesSub => 'Succès à débloquer';

  @override
  String get lbLoadFailedTitle => 'Chargement impossible';

  @override
  String get lbLoadFailedLine =>
      'Vérifie ta connexion, puis réessaie. Ta progression est en sécurité sur ce téléphone.';

  @override
  String get lbSetupLoadoutNone => 'TOUCHE POUR ARMER';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name ARMÉ';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ARMÉ · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Les invités peuvent jouer et sauvegarder leur progression sur l\'appareil, mais ne peuvent pas faire d\'achats. Connecte-toi avec Apple, Google ou e-mail quand tu veux t\'abonner ou acheter.';

  @override
  String get lbGuestNoteNoApple =>
      'Les invités peuvent jouer et sauvegarder leur progression sur l\'appareil, mais ne peuvent pas faire d\'achats. Connecte-toi avec Google ou e-mail quand tu veux t\'abonner ou acheter.';

  @override
  String get lbAuthLegalTitle => 'CONFIDENTIALITÉ + CONDITIONS';

  @override
  String get lbConsentTitle => 'CONDITIONS MISES À JOUR';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'SAUVEGARDER';

  @override
  String get lbUsernameTitle => 'PSEUDO';

  @override
  String get lbShowPassword => 'Afficher le mot de passe';

  @override
  String get lbHidePassword => 'Masquer le mot de passe';

  @override
  String get lbSignedIn => 'CONNECTÉ';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Chaque partie comptée. Même les mauvaises.';

  @override
  String get lbTrendUp => 'EN HAUSSE';

  @override
  String get lbTrendDown => 'EN BAISSE';

  @override
  String get lbTrendFlat => 'STABLE';

  @override
  String get lbReplaysSubtitle => 'Gardés sur cet appareil. Jamais envoyés.';

  @override
  String get lbReplayTitle => 'REPLAY';

  @override
  String get lbReplayEnded => 'TERMINÉ';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUSE';

  @override
  String get lbReplayPrevFrame => 'IMAGE PRÉCÉDENTE';

  @override
  String get lbReplayNextFrame => 'IMAGE SUIVANTE';

  @override
  String get lbFriendsSubtitle =>
      'Des serpents que tu connais. Des rivaux que tu battras.';

  @override
  String lbDurDayHour(String d, String h) {
    return '$d j $h h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'SÉRIE DE $days JOURS',
      one: 'SÉRIE DE $days JOUR',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PTS';
  }

  @override
  String get lbRefresh => 'ACTUALISER';

  @override
  String get lbRouteErrorTitle => 'PISTE PERDUE';

  @override
  String get lbRouteErrorBody =>
      'Cet écran n\'existe pas dans cette version du jeu.';

  @override
  String get lbRouteErrorHome => 'RETOUR À L\'ACCUEIL';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTES & TOUCHES';

  @override
  String get lbCtrlReferenceSub => 'ce que fait chaque geste et touche';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, verrouillé';
  }

  @override
  String get lbLanguageRow => 'LANGUE DE L\'APPLI';

  @override
  String get lbPerYearBestValue => 'par an · meilleure offre';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'par an\n$perMonth/mois';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PROMO PRO : −$percent %';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Jusqu\'au $date. Ton abonnement se renouvelle au prix promo.';
  }

  @override
  String storeSaleChip(int percent) {
    return '−$percent %';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro à −$percent %';
  }

  @override
  String storeSavePercent(int percent) {
    return '−$percent %';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days jours gratuits, puis $price$period. Annulez avant la fin de l\'essai et vous ne serez pas débité.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, renouvellement automatique. Annulable à tout moment.';
  }

  @override
  String get lbProAlsoIncluded => 'AUSSI INCLUS';

  @override
  String get lbFreeTrack => 'PISTE GRATUITE';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Profites-en.';
  }

  @override
  String get lbEndsIn => 'FIN DANS';

  @override
  String get lbStartsIn => 'DÉBUT DANS';

  @override
  String get dfTitle => 'Comment trouvez-vous le jeu ?';

  @override
  String get dfBody => 'Notez-le de 1 à 5. Le commentaire est facultatif.';

  @override
  String get dfLow => 'Pas terrible';

  @override
  String get dfHigh => 'J\'adore';

  @override
  String dfRatingOption(int rating) {
    return '$rating sur 5';
  }

  @override
  String get dfFixFirst => 'Que faut-il corriger en premier ? (facultatif)';

  @override
  String get dfTooHard => 'Trop difficile';

  @override
  String get dfCommentLabel => 'Commentaire (facultatif)';

  @override
  String get dfSend => 'Envoyer';

  @override
  String get dfNotNow => 'Plus tard';

  @override
  String get dfThanks => 'Merci, ça nous aide beaucoup.';

  @override
  String get lbHomeFreePowerUp => 'POWER-UP';

  @override
  String get lbHomeFreePowerUpSub => 'gratuit · pub courte';

  @override
  String get lbHomePowerUps => 'POWER-UPS';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count prêts · arme-en un';
  }

  @override
  String get controlsHintSwipe => 'Glisse pour tourner';

  @override
  String get controlsHintButtons => 'Touche les flèches pour tourner';

  @override
  String get controlsHintTurn => 'Touche gauche ou droite pour tourner';

  @override
  String get goNextUp => 'ENSUITE';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Saison · palier $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Demain · jour $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Ton bonus du jour t\'attend à l\'accueil · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Rappelle-moi demain';

  @override
  String goRemindBody(Object score) {
    return 'Un rappel pour battre $score. C\'est tout.';
  }

  @override
  String get goRemindSet => 'Rappel prévu pour demain';

  @override
  String get settingsSectionMoreGames => 'NOS AUTRES JEUX';

  @override
  String get moreGamesTitle => 'PLUS DE JEUX';

  @override
  String get moreGamesSubtitle =>
      'D\'autres jeux des créateurs de Snake Classic.';

  @override
  String get moreGamesMenuSub => 'puzzles, course, tir';

  @override
  String get moreGamesSpaceShooter =>
      'Jeu de tir spatial rétro en pixels, comme sur ton vieux téléphone';

  @override
  String get moreGamesSpaceShooterMore =>
      'Écran vert, gros pixels et un boss à la fin de chaque niveau. Pilote au clavier numérique, au joystick ou simplement au doigt.';

  @override
  String get moreGamesOurPick => 'NOTRE COUP DE CŒUR';

  @override
  String get moreGamesGet => 'OBTENIR GRATUITEMENT';

  @override
  String get moreGamesOffline => 'Jouable hors ligne';

  @override
  String moreGamesLevels(int count) {
    return '$count niveaux';
  }

  @override
  String moreGamesModes(int count) {
    return '$count modes';
  }

  @override
  String get moreGamesDaily => 'Un nouveau défi par jour';

  @override
  String get moreGamesNoTimers => 'Sans chrono';

  @override
  String get moreGamesSolvable => 'Toujours résoluble';

  @override
  String get moreGamesWorldRanks => 'Classement mondial';

  @override
  String get moreGamesSunstone =>
      'Course au temple : glisse, saute et fuis les jaguars';

  @override
  String get moreGamesPourfect =>
      'Puzzle relaxant de tri de billes, hors ligne';

  @override
  String get moreGamesScrewOut =>
      'Puzzle calme : dévisse les boulons, libère chaque plaque';

  @override
  String get moreGamesGridwell =>
      'Nonogrammes logiques : révèle l\'image en pixels';

  @override
  String get moreGamesJadewell =>
      'Mahjong solitaire : associe les tuiles, vide le plateau';

  @override
  String get moreGamesFeatherwell =>
      'Tri d\'oiseaux tout doux : chaque volée enrichit la chanson';

  @override
  String get updatePlayOfferBody =>
      'Une nouvelle version de Snake Classic est prête. La mise à jour prend environ une minute et le jeu redémarre tout seul à la fin.';

  @override
  String get updateActionUpdateNow => 'Mettre à jour';

  @override
  String get ctrlButtonSize => 'Taille des boutons';

  @override
  String get ctrlSizeSmall => 'Petite';

  @override
  String get ctrlSizeNormal => 'Normale';

  @override
  String get ctrlSizeLarge => 'Grande';

  @override
  String get ctrlSizeExtraLarge => 'Énorme';

  @override
  String get ctrlSwipeSensitivity => 'Sensibilité du glissement';

  @override
  String get ctrlSensitivityLow => 'Faible';

  @override
  String get ctrlSensitivityNormal => 'Normale';

  @override
  String get ctrlSensitivityHigh => 'Élevée';

  @override
  String get ctrlIntroTitle => 'Choisis tes commandes';

  @override
  String get ctrlIntroBody =>
      'Glisser, croix directionnelle, boutons de virage ou joystick : dirige comme tu préfères. Tu peux changer à tout moment.';

  @override
  String get ctrlIntroTune =>
      'Agrandis les boutons, déplace la croix ou règle la sensibilité du glissement dans Réglages → Commandes, ou depuis le menu pause.';

  @override
  String get ctrlIntroPlay => 'Jouer';

  @override
  String get abTitle => 'À propos';

  @override
  String get abSubtitle => 'Le jeu, et la personne qui le crée.';

  @override
  String get abTheGame => 'Le jeu';

  @override
  String get abGameStory =>
      'Snake Classic, c\'est le serpent de ton enfance, refait pour aujourd\'hui. Une touche et tu joues : 8 modes, 11 mondes peints, un nouveau défi chaque jour et des duels 1 contre 1 en direct. Pas de fouillis, pas de stress. Juste toi, le serpent et la prochaine pomme.';

  @override
  String get abInside => 'Au programme';

  @override
  String get abYourStory => 'Ton histoire jusqu\'ici';

  @override
  String get abNoGamesYet =>
      'Ton histoire commence avec ta première partie. Vas-y, la pomme t\'attend.';

  @override
  String get abStatGames => 'Parties';

  @override
  String get abStatBest => 'Record';

  @override
  String get abStatFood => 'Pommes mangées';

  @override
  String get abStatTime => 'Temps de jeu';

  @override
  String abPlayingSince(String date) {
    return 'Tu joues depuis le $date';
  }

  @override
  String get abMadeBy => 'Créé par';

  @override
  String get abDevRole => 'Développeur indépendant';

  @override
  String get abDevNote =>
      'Salut, moi c\'est Pranta. Je crée Snake Classic tout seul, et chaque mise à jour part de ce que me disent les joueurs. Si quelque chose cloche ou si tu as une idée, j\'adorerais la lire.';

  @override
  String get abWebsite => 'Site web';

  @override
  String get abFeedback => 'Envoyer un avis';

  @override
  String get abFeedbackSub => 'Idées, bugs, tout ce que tu veux';

  @override
  String get abThanks => 'Merci';

  @override
  String get abThanksBody =>
      'À tous ceux qui jouent, notent et m\'écrivent : merci. C\'est grâce à vous que le serpent continue de grandir.';

  @override
  String get crChipHowToPlay => 'Comment jouer';

  @override
  String get tuTitle => 'Nouveau thème débloqué';

  @override
  String tuBody(String theme) {
    return '$theme est à toi pendant les prochaines 24 heures. Essaie-le maintenant, ou choisis-le plus tard dans les Réglages ou la Boutique.';
  }

  @override
  String get tuTry => 'Essayer';

  @override
  String get tuLater => 'Plus tard';

  @override
  String get storeProOneTime =>
      'Vous préférez payer une fois ? Supprimer les pubs est un achat unique.';

  @override
  String get storeProDownloads => 'Plus de 50 000 téléchargements. Merci !';

  @override
  String storeProRating(String rating) {
    return '$rating ★ sur Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '$count DE MOINS';
  }

  @override
  String get hintBonus => 'Nourriture dorée : 25 points';

  @override
  String get hintSpecial => 'Étoile : 50 points';

  @override
  String get hintGolden => 'Pomme dorée : 100 points !';

  @override
  String get hintBerry => 'Baie bleue : 3 cases de moins';

  @override
  String get hintSpeed => 'Vitesse : rapide et points doublés';

  @override
  String get hintShield => 'Bouclier : traverse murs et corps';

  @override
  String get hintScore => 'Points doublés à chaque bouchée';

  @override
  String get hintSlow => 'Ralenti : plus de temps pour tourner';

  @override
  String get hintMagnet => 'Aimant : attire la nourriture';

  @override
  String get hintRewind => 'Retour : annule ton prochain choc';

  @override
  String lbLevelGift(String level) {
    return 'NIV $level · POWER-UP BONUS';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'VITESSE · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Astuce : touchez le plateau du côté où vous voulez tourner.';

  @override
  String get goTipWall => 'Astuce : tournez quelques cases avant le mur.';

  @override
  String get goTipTail =>
      'Astuce : laissez de l\'espace entre la tête et la queue.';

  @override
  String goTryMode(String mode) {
    return 'ESSAIE $mode';
  }

  @override
  String get pfTitle => 'Dis-nous ce qui ne va pas';

  @override
  String get pfRowSubtitle => 'Ton message arrive directement au développeur';

  @override
  String get pfControls => 'Commandes';

  @override
  String get pfAds => 'Publicités';

  @override
  String get pfPerformance => 'Lent ou buggé';

  @override
  String get pfOther => 'Autre chose';

  @override
  String get pfMessage => 'Que s\'est-il passé ?';

  @override
  String get pfMessageOptional => 'Que s\'est-il passé ? (facultatif)';

  @override
  String get pfSentWith =>
      'Envoyé avec la version du jeu, le modèle du téléphone et tes commandes.';

  @override
  String get pfFailed => 'Échec de l\'enregistrement. Réessaie.';

  @override
  String get ccQuestion => 'Que penses-tu des commandes ?';

  @override
  String get ccGood => 'Bien';

  @override
  String get ccNotGreat => 'Pas terrible';

  @override
  String get ccPickTitle => 'Trouve celle qui te convient';

  @override
  String get ccPickBody =>
      'Touche une commande pour changer. C\'est enregistré aussitôt.';

  @override
  String get ccPickDone => 'Terminé';

  @override
  String get raceTitle => 'Défie ton record';

  @override
  String get raceLine =>
      'Poursuis le serpent transparent de ta meilleure partie. Même nourriture, sans bonus.';

  @override
  String get raceSetPace => 'DONNE LE RYTHME';

  @override
  String raceAhead(String gap) {
    return '$gap D\'AVANCE';
  }

  @override
  String raceBehind(String gap) {
    return '$gap DE RETARD';
  }

  @override
  String get raceEven => 'À ÉGALITÉ';

  @override
  String get raceAgain => 'Refaire la course';

  @override
  String get raceCourse => 'Parcours';

  @override
  String get raceRival => 'Adversaire';

  @override
  String get raceRivalBest => 'Ta meilleure course';

  @override
  String get raceRivalLast => 'Dernière course';

  @override
  String get raceNoRun => 'pas encore couru';

  @override
  String get raceNewFood => 'Nouvel ordre de nourriture sur ce parcours';

  @override
  String get raceNewFoodConfirm =>
      'Cela efface ton record ici. Touche encore pour confirmer.';

  @override
  String get raceStart => 'Courir';

  @override
  String get raceTookLead => 'TU PRENDS LA TÊTE';

  @override
  String get raceRivalDone => 'TA COURSE PRÉCÉDENTE S\'ARRÊTE ICI';

  @override
  String get raceNewBest => 'NOUVEAU RECORD ! CONTINUE';

  @override
  String raceWonBy(String n) {
    return 'GAGNÉ DE $n';
  }

  @override
  String raceLostBy(String n) {
    return 'PERDU DE $n';
  }

  @override
  String get raceTied => 'ÉGALITÉ';

  @override
  String raceStreak(String n) {
    return 'VICTOIRES D\'AFFILÉE : $n';
  }

  @override
  String get raceYou => 'Toi';

  @override
  String get shareAppTitle => 'Partager Snake Classic';

  @override
  String get shareAppSub => 'Envoie le jeu à un ami';

  @override
  String get shareAppText =>
      'Je joue à Snake Classic. Viens battre mon score !';

  @override
  String get shareScoreLabel => 'Partager mon score';

  @override
  String shareScoreText(String score) {
    return 'J\'ai fait $score points à Snake Classic. Tu peux faire mieux ?';
  }

  @override
  String get shareRoomLabel => 'Partager le code du salon';

  @override
  String shareRoomText(String code) {
    return 'Affronte-moi sur Snake Classic ! Mon code de salon : $code';
  }

  @override
  String get updCheckTitle => 'Rechercher une mise à jour';

  @override
  String updCheckVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updCheckChecking => 'Recherche…';

  @override
  String get updCheckUpToDate => 'Tu as la dernière version';

  @override
  String get updCheckFailed => 'Vérification impossible. Réessaie plus tard.';

  @override
  String get notifBlockedTitle => 'Notifications désactivées';

  @override
  String get notifBlockedSub =>
      'Ton téléphone les bloque. Touche ici pour les activer.';

  @override
  String get updateFailedTitle => 'La mise à jour n’est pas terminée';

  @override
  String get updateFailedBody =>
      'Ta progression est conservée et tu peux continuer à jouer. Réessaie, ou mets à jour depuis Google Play.';

  @override
  String get updateOpenPlay => 'Ouvrir Google Play';

  @override
  String get continueRunTitle => 'Reprendre votre partie ?';

  @override
  String continueRunBody(String score, String level) {
    return 'Score $score, niveau $level. Votre serpent est là où vous l\'avez laissé.';
  }

  @override
  String get continueRunNew => 'NOUVELLE PARTIE';

  @override
  String get mazesTitle => 'Labyrinthes';

  @override
  String get mazesHow =>
      '20 labyrinthes, 3 vies à chaque fois. Gardez les 3 pour 3 étoiles.';

  @override
  String mazeName(String n) {
    return 'LABYRINTHE $n';
  }

  @override
  String mazeGoal(String n) {
    return 'MANGEZ $n FRUITS POUR GAGNER';
  }

  @override
  String get mazeCleared => 'LABYRINTHE RÉUSSI';

  @override
  String get mazeNext => 'SUIVANT';

  @override
  String get mazeAll => 'LABYRINTHES';

  @override
  String mazeStars(String n) {
    return '$n étoile(s) sur 3';
  }

  @override
  String get mazeLocked => 'Réussissez d\'abord le labyrinthe précédent';

  @override
  String get stepTitle => 'Mode Pas à pas';

  @override
  String get stepHow =>
      'Le serpent n\'avance que si tu bouges. Atteins la pomme avant de manquer de coups.';

  @override
  String get stepStart => 'UN GLISSEMENT OU UN APPUI = UN COUP';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n COUPS',
      one: '$n COUP',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'PLUS DE COUPS';

  @override
  String get stepOutLine => 'Plus de coups. La pomme a attendu.';

  @override
  String get stepBoxedTitle => 'COINCÉ';

  @override
  String get stepBoxedLine => 'Du serpent de tous les côtés. Rien que le tien.';

  @override
  String get goalsTitle => 'PREMIERS OBJECTIFS';

  @override
  String goalEat(int n) {
    return 'Mange $n pommes';
  }

  @override
  String goalScore(int n) {
    return 'Marque $n points en une partie';
  }

  @override
  String get goalPowerUp => 'Attrape un bonus';

  @override
  String goalPlay(int n) {
    return 'Joue $n parties';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Encore $n',
      one: 'Le dernier',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Objectif atteint ! Encore $n',
      one: 'Objectif atteint ! Plus qu’un',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward =>
      'Termine les 6 premiers objectifs pour gagner le serpent Pousse';

  @override
  String get goalsAllDone => 'Premiers objectifs terminés';

  @override
  String get goalsEarned => 'Le serpent Pousse est à toi';

  @override
  String get skinSprout => 'Serpent Pousse';

  @override
  String get skinSproutDesc =>
      'Un jeune serpent vert avec deux feuilles sur la tête';

  @override
  String get streakForgiven => 'Un jour manqué est pardonné';

  @override
  String goBestThenMode(String mode) {
    return 'Nouveau record ! Essaie $mode';
  }

  @override
  String get practiceTitle => 'RÉESSAYER CE MOMENT';

  @override
  String get practiceHow => 'Entraînement. Rien ne compte ici.';

  @override
  String get practiceMadeIt => 'RÉUSSI !';

  @override
  String get practiceAgain => 'RÉESSAYER';

  @override
  String get practiceBack => 'RETOUR';

  @override
  String get dailyBoardTitle => 'Plateau du jour';

  @override
  String get dailyBoardHow =>
      'Même plateau et même nourriture pour tous. Votre meilleure partie compte.';

  @override
  String get dailyBoardToday => 'Aujourd\'hui';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n joueurs',
      one: '$n joueur',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'MEILLEUR DU JOUR : $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return 'N° $rank sur $total';
  }

  @override
  String get dailyBoardSee => 'Voir le classement';

  @override
  String get dailyBoardNotPlayed => 'Aucune partie de vous ici';

  @override
  String get dailyBoardWaiting =>
      'Votre meilleure partie n\'a pas encore été envoyée';

  @override
  String get dailyBoardEmpty => 'Personne n\'a joué ce plateau';
}
