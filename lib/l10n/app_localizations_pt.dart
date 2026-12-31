// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get settingsSectionLanguage => 'IDIOMA';

  @override
  String get languageSystemDefault => 'Padrão do sistema';

  @override
  String get languageSystemDefaultSubtitle => 'Seguir o idioma do dispositivo';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get mpOpponent => 'Adversário';

  @override
  String get mpTimeUpDraw => 'Tempo esgotado — empate total!';

  @override
  String get mpTimeUpYouWon => 'Tempo esgotado — você tinha a maior pontuação.';

  @override
  String get mpTimeUpYouLost =>
      'Tempo esgotado — seu adversário tinha a maior pontuação.';

  @override
  String get mpMutualCrashDraw => 'As duas cobras bateram — empate!';

  @override
  String get mpMutualCrashYouWon =>
      'As duas cobras bateram — sua pontuação decidiu.';

  @override
  String get mpMutualCrashYouLost =>
      'As duas cobras bateram — a pontuação dele decidiu.';

  @override
  String get mpMatchCancelled => 'A partida foi cancelada.';

  @override
  String get mpLastSnakeStanding => 'Seu adversário bateu. Última cobra de pé!';

  @override
  String get mpDeathWall => 'Você bateu na parede.';

  @override
  String get mpDeathSelf => 'Você bateu em si mesmo.';

  @override
  String get mpDeathOpponent => 'Você bateu no adversário.';

  @override
  String get mpDeathHeadOn => 'Colisão frontal!';

  @override
  String get mpDeathForfeit =>
      'Desconectado por muito tempo — partida perdida.';

  @override
  String get mpBetterLuck => 'Mais sorte na próxima!';

  @override
  String get mpRewardProcessing => 'Processando recompensas…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count moedas',
      one: '+$count moeda',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Sair da partida?';

  @override
  String get mpLeaveGameBody =>
      'A partida continua no servidor — sair é desistir.';

  @override
  String get mpLeave => 'Sair';

  @override
  String get mpReconnecting => 'RECONECTANDO…';

  @override
  String get mpReconnectingBody =>
      'A partida ainda está em andamento no servidor.';

  @override
  String get mpGetReady => 'PREPARE-SE';

  @override
  String get mpDroppingIntoArena => 'Levando você para a arena…';

  @override
  String get mpWaitingPlayer => 'Aguardando…';

  @override
  String get mpOut => 'FORA';

  @override
  String get mpLength => 'TAMANHO';

  @override
  String get mpReconnectingInline => 'reconectando…';

  @override
  String get puSpeedBoost => 'Impulso de Velocidade';

  @override
  String get puInvincibility => 'Invencibilidade';

  @override
  String get puScoreMultiplier => 'Multiplicador de Pontos';

  @override
  String get puSlowMotion => 'Câmera Lenta';

  @override
  String get homeNoAdReady =>
      'Nenhum anúncio pronto ainda — tente de novo em alguns segundos.';

  @override
  String get homeFreeSpeedBoostTitle => 'Impulso de Velocidade grátis';

  @override
  String get homeFreeSpeedBoostBody =>
      'Assista a um anúncio curto para adicionar um Impulso de Velocidade grátis ao seu equipamento. Ele ativa 5 segundos após o início do próximo jogo.';

  @override
  String get homeNotNow => 'Agora não';

  @override
  String get homeWatchAd => 'Assistir anúncio';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Impulso de Velocidade grátis adicionado ao seu equipamento!';

  @override
  String get homeAdNotFinished =>
      'Anúncio não concluído — assista até o fim para ganhar a recompensa.';

  @override
  String get homeStartPlaying => 'COMEÇAR A JOGAR';

  @override
  String get settingsSectionVisual => 'VISUAL';

  @override
  String get settingsSectionNotifications => 'NOTIFICAÇÕES';

  @override
  String get settingsSectionUserProfile => 'PERFIL DO USUÁRIO';

  @override
  String get settingsSectionHelp => 'AJUDA E TUTORIAL';

  @override
  String get settingsSectionLegal => 'JURÍDICO';

  @override
  String get settingsSectionPremium => 'RECURSOS PREMIUM';

  @override
  String get settingsSnapMovement => 'Movimento por células';

  @override
  String get settingsSnapMovementSubtitle =>
      'Mova-se célula a célula como no original. As curvas acontecem na hora.';

  @override
  String get gameTurnLeft => 'Virar à esquerda';

  @override
  String get gameTurnRight => 'Virar à direita';

  @override
  String get gameTurnControls => 'Botões de curva';

  @override
  String get gameJoystick => 'Joystick';

  @override
  String get gameJoystickHint => 'Empurre para guiar';

  @override
  String get wtControlOptionsTitle => 'Não curte deslizar?';

  @override
  String get wtControlOptionsMsg =>
      'Prefere botões? Pause e escolha um D-Pad, dois botões grandes de curva ou um joystick flutuante. Ative Movimento por células se quiser que cada curva aconteça na hora. Tudo isso também fica em Configurações → Controles.';

  @override
  String get insTurnButtons => 'Botões de curva';

  @override
  String get insTurnButtonsDesc =>
      'Dois botões grandes, um em cada canto: virar à esquerda, virar à direita. Nunca marcha a ré';

  @override
  String get insJoystick => 'Stick';

  @override
  String get insJoystickDesc =>
      'Toque em qualquer ponto da área de controle e deslize para cima, baixo, esquerda ou direita';

  @override
  String get insSnap => 'Movimento por células';

  @override
  String get insSnapDesc =>
      'Mova-se célula a célula como no original, para as curvas acontecerem na hora';

  @override
  String get settingsOnScreenControls => 'Controles na tela';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, botões de curva ou joystick — escolha em Disposição dos botões';

  @override
  String get settingsDPadPosition => 'Posição do D-Pad';

  @override
  String get settingsDesktopControls => 'Controles de Desktop/Web';

  @override
  String get settingsArrowKeys => 'Setas';

  @override
  String get settingsWasdKeys => 'Teclas WASD';

  @override
  String get settingsSpacebar => 'Barra de espaço';

  @override
  String get settingsMouseClick => 'Clique do mouse';

  @override
  String get settingsChangeDirection => 'Mudar direção';

  @override
  String get settingsPauseResume => 'Pausar/Retomar o jogo';

  @override
  String get settingsTouchControlsIfAvailable =>
      'Controles de toque (se disponíveis)';

  @override
  String get settingsTouchControls => 'Controles de toque';

  @override
  String get settingsSwipeGestures => 'Gestos de deslizar';

  @override
  String get settingsTapScreen => 'Tocar na tela';

  @override
  String get settingsSwipeUp => 'Deslizar para cima ↑';

  @override
  String get settingsSwipeDown => 'Deslizar para baixo ↓';

  @override
  String get settingsSwipeLeft => 'Deslizar para a esquerda ←';

  @override
  String get settingsSwipeRight => 'Deslizar para a direita →';

  @override
  String get settingsMoveSnakeUp => 'Mover a cobra para cima';

  @override
  String get settingsMoveSnakeDown => 'Mover a cobra para baixo';

  @override
  String get settingsMoveSnakeLeft => 'Mover a cobra para a esquerda';

  @override
  String get settingsMoveSnakeRight => 'Mover a cobra para a direita';

  @override
  String get settingsGameModeLocked => 'Conclua o jogo atual para mudar o modo';

  @override
  String get settingsEasyNote =>
      'Moedas, XP e conquistas continuam valendo no Fácil — só recordes e rankings ficam pausados.';

  @override
  String get settingsDifficultyLocked =>
      'Termine o jogo atual para mudar a dificuldade.';

  @override
  String get settingsBoardSizeLocked =>
      'Conclua o jogo atual para mudar o tamanho do tabuleiro';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'Por quanto tempo mostrar a explicação da colisão';

  @override
  String get settingsScreenShake => 'Tremor de tela';

  @override
  String get settingsScreenShakeSubtitle =>
      'Tremer a tela em colisões e eventos do jogo';

  @override
  String get settingsBrowseThemes => 'VER TEMAS';

  @override
  String get settingsSnakeTrail => 'Efeitos de rastro da cobra';

  @override
  String get settingsSnakeTrailSubtitle =>
      'Ativar rastros de partículas atrás da cobra';

  @override
  String get settingsSectionDisplay => 'TELA';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'até $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Lendo sua tela…';

  @override
  String get settingsDisplayCurrentCaption =>
      'A taxa em que sua tela está atualizando agora.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Seu telefone está mantendo o Snake Classic em $rate Hz. Para permitir mais, defina a taxa de atualização da tela como Alta nas configurações de tela do telefone.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'A economia de bateria está ativada, então sua tela pode permanecer na taxa padrão até você desativá-la.';

  @override
  String get settingsDisplayThermalNote =>
      'Seu dispositivo está quente. Ele pode manter uma taxa menor por um tempo para esfriar, o que é normal.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Esta tela funciona com uma única taxa de atualização, então não há nada a desbloquear aqui. O jogo já está tão suave quanto é possível neste dispositivo.';

  @override
  String get settingsDisplayFooter =>
      'O Snake Classic roda a 60 Hz, a menos que você ative a taxa mais alta em Som e vibração. Taxas mais altas ficam mais suaves e consomem mais bateria, e a economia de energia do seu dispositivo sempre tem prioridade.';

  @override
  String get settingsDisplaySupportedTitle => 'ESTA TELA';

  @override
  String get settingsNotifDailyReminder => 'Lembrete diário';

  @override
  String get settingsNotifTournament => 'Alertas de torneio';

  @override
  String get settingsNotifAchievement => 'Conquistas desbloqueadas';

  @override
  String get settingsNotifSocial => 'Atualizações sociais';

  @override
  String get settingsNotifSpecialEvents => 'Eventos especiais';

  @override
  String get settingsNotSet => 'Não definido';

  @override
  String get settingsUsername => 'Nome de usuário';

  @override
  String get settingsGuestAccount => 'Conta de convidado';

  @override
  String get accountSwitchTitle => 'Entrar em uma conta existente?';

  @override
  String get accountSwitchBody =>
      'Se esta conta já jogou Snake Classic, o progresso dela será restaurado e passará a ser o seu. Moedas, pontuações e estatísticas deste aparelho não são transferidas.\n\nPara manter o progresso deste aparelho, use uma conta com a qual você ainda não jogou.';

  @override
  String get accountSwitchConfirm => 'Entrar mesmo assim';

  @override
  String get settingsAuthenticatedAccount => 'Conta autenticada';

  @override
  String get accountNotBackedUpTitle => 'Sem backup';

  @override
  String get accountNotBackedUpBody =>
      'Este progresso está vinculado a esta instalação. Faça login para recuperá-lo após reinstalar ou em um celular novo.';

  @override
  String get settingsChangeUsername => 'MUDAR NOME DE USUÁRIO';

  @override
  String get settingsGuestSignInHint =>
      'Entre para manter seu progresso e jogar com amigos';

  @override
  String get settingsUsernameVisibleHint =>
      'Seu nome de usuário fica visível para amigos e nos rankings';

  @override
  String get settingsReplayTutorial => 'REPETIR TUTORIAL';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Assista de novo ao tour inicial ou ao tutorial do jogo';

  @override
  String get settingsAboutCredits => 'SOBRE E CRÉDITOS';

  @override
  String get settingsAboutCreditsSubtitle => 'Versão do app, créditos e links';

  @override
  String get settingsRateApp => 'AVALIE SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Gostando do jogo? Deixe uma avaliação na App Store';

  @override
  String get settingsRateAppSubtitle =>
      'Gostando do jogo? Deixe sua avaliação!';

  @override
  String get settingsAdPrivacy => 'PRIVACIDADE E ANÚNCIOS';

  @override
  String get settingsAdPrivacySubtitle =>
      'Gerenciar consentimento de anúncios personalizados';

  @override
  String get settingsAdPrivacyUnavailable =>
      'As opções de privacidade de anúncios não estão disponíveis agora.';

  @override
  String get settingsReplayDialogTitle => 'Repetir tutorial';

  @override
  String get settingsReplayDialogBody => 'Qual tutorial você quer repetir?';

  @override
  String get settingsHomeTour => 'Tour inicial';

  @override
  String get settingsGameTutorial => 'Tutorial do jogo';

  @override
  String get settingsPrivacyPolicyTitle => 'Política de Privacidade';

  @override
  String get settingsPrivacyPolicyButton => 'POLÍTICA DE PRIVACIDADE';

  @override
  String get settingsTermsTitle => 'Termos de Uso';

  @override
  String get settingsTermsButton => 'TERMOS DE USO';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'O pagamento é cobrado na sua conta da App Store no momento da confirmação da compra. A assinatura é renovada automaticamente pelo mesmo preço e pelo mesmo período, a menos que seja cancelada pelo menos 24 horas antes do fim do período atual. Gerencie ou cancele quando quiser nas configurações da sua conta após a compra.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'O pagamento é cobrado na sua conta do Google Play no momento da confirmação da compra. A assinatura é renovada automaticamente pelo mesmo preço e pelo mesmo período, a menos que seja cancelada pelo menos 24 horas antes do fim do período atual. Gerencie ou cancele quando quiser nas configurações de assinaturas do Google Play após a compra.';

  @override
  String get legalTermsEulaLink => 'Termos de Uso (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Mudar nome de usuário';

  @override
  String get settingsCurrentLabel => 'Atual:';

  @override
  String get settingsUsernameDialogBody =>
      'Escolha um nome de usuário único que represente você no jogo.';

  @override
  String get settingsEnterNewUsername => 'Digite o novo nome de usuário';

  @override
  String get settingsUsernameRules =>
      '• 3-20 caracteres\n• Deve começar com uma letra\n• Apenas letras, números e sublinhados';

  @override
  String get settingsUsernameUpdateFailed =>
      'Falha ao atualizar o nome de usuário';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Nome de usuário alterado para \"$name\"';
  }

  @override
  String get settingsUpdate => 'Atualizar';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Status premium';

  @override
  String get settingsActiveSubscription => 'Assinatura ativa';

  @override
  String get settingsUnlockPremium => 'Desbloqueie recursos premium';

  @override
  String settingsRenews(String date) {
    return 'Renova em $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Assinar o Pro';

  @override
  String get settingsRestorePurchases => 'Restaurar compras';

  @override
  String get settingsPurchaseHistory => 'Histórico de compras';

  @override
  String get settingsSnakeCosmetics => 'Visuais da cobra';

  @override
  String get settingsBattlePass => 'Passe de Batalha';

  @override
  String settingsTier(int tier) {
    return 'Nível $tier';
  }

  @override
  String get settingsRestoring => 'Restaurando compras...';

  @override
  String get settingsRestored => 'Compras restauradas com sucesso!';

  @override
  String get settingsRestoreFailed =>
      'Falha ao restaurar compras. Tente novamente.';

  @override
  String get settingsNoPurchases => 'Nenhuma compra encontrada';

  @override
  String get settingsUnknown => 'Desconhecido';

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
    return 'Compra n° $number';
  }

  @override
  String get settingsDataParseError => 'Erro ao ler os dados';

  @override
  String get settingsClose => 'Fechar';

  @override
  String get settingsHistoryLoadFailed =>
      'Falha ao carregar o histórico de compras';

  @override
  String get settingsUnknownDate => 'Data desconhecida';

  @override
  String get mpLobbyNoFriends =>
      'Ainda sem amigos — adicione alguns na tela de Amigos!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Convide um amigo para a sala $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Convite enviado para $name!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'Não foi possível enviar o convite — tente de novo';

  @override
  String get mpLobbyOffline =>
      'Você está offline. O multijogador precisa de internet.';

  @override
  String get mpLobbyGo => 'VAI!';

  @override
  String get mpLobbyGetReady => 'Prepare-se!';

  @override
  String get mpLobbyRoomCodeCopied => 'Código da sala copiado!';

  @override
  String get mpLobbyFinding => 'BUSCANDO...';

  @override
  String get mpLobbySearching => 'PROCURANDO JOGADORES...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jogadores',
      one: '$count jogador',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Posição na fila: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'CONEXÃO PERDIDA';

  @override
  String get mpLobbyConnectionLostBody =>
      'Sua conexão caiu enquanto procurávamos.\nVerifique o Wi-Fi ou os dados móveis e tente de novo.';

  @override
  String get mpLobbyTimedOutTitle => 'AINDA SEM PARTIDA';

  @override
  String get mpLobbyTimedOutBody =>
      'Esta busca demorou mais do que deveria.\nTente de novo — normalmente uma partida é encontrada em menos de um minuto.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Conexão perdida — aguardando reconexão…';

  @override
  String get mpLobbyUnreachableTitle => 'SEM LIGAÇÃO AO MATCHMAKING';

  @override
  String get mpLobbyUnreachableBody =>
      'Não conseguimos contactar o servidor.\nVerifique sua conexão e tente de novo.';

  @override
  String get mpLobbyGoBack => 'VOLTAR';

  @override
  String get mpLobbyTryAgain => 'TENTAR DE NOVO';

  @override
  String get mpLobbyJoinRoom => 'ENTRAR NA SALA';

  @override
  String get mpLobbyEnterRoomCode => 'Digite o código da sala';

  @override
  String get mpLobbyWaitingForPlayer => 'Aguardando jogador...';

  @override
  String get mpLobbyStartGame => 'INICIAR PARTIDA';

  @override
  String get mpLobbyWaitingForHost => 'Aguardando o anfitrião iniciar...';

  @override
  String get mpLobbyReadyDone => 'PRONTO!';

  @override
  String get mpModeClassicDesc => 'Batalha de cobras tradicional';

  @override
  String get mpModeSpeedDesc => 'A velocidade aumenta com o tempo';

  @override
  String get mpModeSurvivalDesc => 'A última cobra de pé vence';

  @override
  String get mpModePowerUpDesc => 'Power-ups por toda parte!';

  @override
  String get mpStatusWaiting => 'Aguardando';

  @override
  String get mpStatusReady => 'Pronto';

  @override
  String get mpStatusPlaying => 'Jogando';

  @override
  String get mpStatusCrashed => 'Bateu';

  @override
  String get mpStatusDisconnected => 'Desconectado';

  @override
  String get goNoAdAvailable =>
      'Nenhum anúncio disponível agora, tente em instantes';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Moedas dobradas — +$count moedas de bônus!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count moedas de bônus por assistir!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Você resgatou $count moedas dos desafios diários!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'PONTUAÇÃO DO TORNEIO ENVIADA!';

  @override
  String get goRibbonTournamentFailed =>
      'PONTUAÇÃO NÃO ENVIADA — VERIFIQUE A CONEXÃO';

  @override
  String get goRibbonTournamentSubmitting => 'ENVIANDO PONTUAÇÃO DO TORNEIO…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Anúncio curto antes da próxima partida · +$count moedas';
  }

  @override
  String get goAdNoticeInterstitial =>
      'Um anúncio curto antes da próxima partida';

  @override
  String get adBreakStarting => 'Anúncio começando…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Moedas';

  @override
  String get storeTabThemes => 'Temas';

  @override
  String get storeTabSkins => 'Skins';

  @override
  String get storeTabTrails => 'Rastros';

  @override
  String get storeTabPowerUps => 'Power-Ups';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'BÔNUS ${multiplier}x';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Assine antes do seu Pro grátis acabar';

  @override
  String get storeMonthly => 'Mensal';

  @override
  String get storeYearly => 'Anual';

  @override
  String get storePerMonth => '/mês';

  @override
  String get storePerYear => '/ano';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days dias de teste grátis';
  }

  @override
  String get storeStartFreeTrial => 'Iniciar teste grátis';

  @override
  String storePlanDisplayName(Object title) {
    return 'plano $title';
  }

  @override
  String get storeVerifyingEllipsis => 'Verificando…';

  @override
  String get storeYoureOnFreePro => 'Você está no Pro grátis!';

  @override
  String get storeFreePro => 'Pro grátis';

  @override
  String get storeProMonthly => 'Pro Mensal';

  @override
  String get storeKeepPro => 'Manter o Pro — Assinar';

  @override
  String get storePromoBadge => 'PROMO';

  @override
  String get storeEndingSoon => 'Acabando em breve';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Acaba em ${days}d ${hours}h';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Acaba em ${hours}h ${minutes}min';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Acaba em ${minutes}min';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Iniciando compra de $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Assinatura indisponível. Tente novamente mais tarde.';

  @override
  String get storePurchaseFailed => 'Compra falhou. Tente novamente.';

  @override
  String get storePurchasePending =>
      'Pagamento pendente. Sua compra será liberada assim que a loja confirmar.';

  @override
  String get storeBuyCoins => 'Comprar Moedas Snake';

  @override
  String get storeEarnFreeCoins => 'Ganhe moedas grátis';

  @override
  String get storeEarnPlay => 'Jogue uma partida';

  @override
  String get storeEarnPlayReward => '5 moedas por partida';

  @override
  String get storeEarnDaily => 'Login diário';

  @override
  String get storeEarnDailyReward => '10-50 moedas por dia';

  @override
  String get storeEarnAchievements => 'Conquistas';

  @override
  String get storeEarnAchievementsReward => '25-100 moedas';

  @override
  String get storeEarnTournaments => 'Torneios';

  @override
  String get storeEarnTournamentsReward => '100+ moedas';

  @override
  String get storePopularBadge => 'POPULAR';

  @override
  String storeBuyItem(Object name) {
    return 'Comprar $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Comprar $coins por $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Comprar - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Iniciando compra de $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Produto indisponível. Tente novamente mais tarde.';

  @override
  String get storeUnlockedWithPro => 'Desbloqueado com o Pro';

  @override
  String get storeIncludedWithPro => 'Incluído no Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Todos os temas daqui são seus com a assinatura.';

  @override
  String get storeProBannerThemesUpsell =>
      'Assine o Pro para desbloquear todos os temas daqui — sem compra separada.';

  @override
  String get storeProBannerSkinsOwned =>
      'Todas as skins daqui são suas com a assinatura.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Assine o Pro para desbloquear todas as skins daqui — sem compra separada.';

  @override
  String get storeProBannerTrailsOwned =>
      'Todos os rastros daqui são seus com a assinatura.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Assine o Pro para desbloquear todos os rastros daqui — sem compra separada.';

  @override
  String get storePremiumThemes => 'Temas premium';

  @override
  String get storeFreeThemes => 'Temas grátis';

  @override
  String get storeFreeThemesSubtitle =>
      'Sempre disponíveis — volte quando quiser.';

  @override
  String get storeAllThemesBundle => 'Pacote de Todos os Temas';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Todos os 6 temas premium · economize 33%';

  @override
  String get storeRemoveAdsTitle => 'Remover anúncios';

  @override
  String get storeRemoveAdsSubtitle =>
      'Compra única · sem banners nem anúncios em tela cheia. Os anúncios de bônus continuam opcionais.';

  @override
  String get storeRemoveAdsOwned => 'SEM ANÚNCIOS';

  @override
  String get storePillVerifying => 'VERIFICANDO';

  @override
  String get storePillOwned => 'SEU';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'GRÁTIS';

  @override
  String get storePillActive => 'ATIVO';

  @override
  String get storePillApply => 'APLICAR';

  @override
  String get storeThemeDescClassic => 'O visual original';

  @override
  String get storeThemeDescModern => 'Limpo e minimalista';

  @override
  String get storeThemeDescNeon => 'Noites de néon brilhante';

  @override
  String get storeThemeDescRetro => 'Fliperama néon anos 80';

  @override
  String get storeThemeDescSpace => 'Campo de estrelas cósmico';

  @override
  String get storeThemeDescOcean => 'Azuis do fundo do mar';

  @override
  String get storeThemeDescCyberpunk => 'Ciano elétrico e rosa';

  @override
  String get storeThemeDescForest => 'Selva esmeralda vívida';

  @override
  String get storeThemeDescDesert => 'Cânion e cacto turquesa';

  @override
  String get storeThemeDescCrystal => 'Azul cristalino gelado';

  @override
  String get storeThemeDescMiamiNights =>
      'Neon do pôr do sol e noites entre palmeiras';

  @override
  String get promoMiamiTitle => 'TEMA NOVO';

  @override
  String promoMiamiBody(String date) {
    return 'O maior lançamento de games do ano merece um pôr do sol. Chegou Noites de Miami: neon, palmeiras e uma cobra rosa. Grátis para todos até $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Tem certeza? Agora não custa nada e é seu até $date. Depois passa a ser pago.';
  }

  @override
  String get promoMiamiSureYes => 'Ok, quero testar';

  @override
  String get promoMiamiSureNo => 'Não, obrigado';

  @override
  String get promoMiamiTry => 'Experimente grátis';

  @override
  String promoSleightherBody(String date) {
    return 'Neve, pinheiros e luzinhas no tabuleiro. Sleighther é grátis para todos até $date, depois some.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Grátis para todos até $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Desbloquear $name por $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Verificando compra de $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Tema indisponível. Tente novamente mais tarde.';

  @override
  String get storeItemNotAvailable =>
      'Item indisponível. Tente novamente mais tarde.';

  @override
  String storeEquippedToast(Object name) {
    return '$name equipado';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Desbloquear $name para sempre por $coins moedas?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name é seu! Equipado.';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Você precisa de mais $coins moedas.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Suas moedas mais recentes ainda estão sincronizando. Tente de novo em instantes.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Esse preço acabou de mudar. Confira o novo preço e tente de novo.';

  @override
  String get storeWeeklyPicks => 'Destaques da semana';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Os mesmos destaques e preços para todos. Novos em $date.';
  }

  @override
  String get storeWeeklySale => 'PROMOÇÃO';

  @override
  String get storeCoinLadder => 'Mais por moedas';

  @override
  String coinGoalAffordable(String item) {
    return 'Já dá para comprar: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ para $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Comprar com moedas precisa de conexão com a internet.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Você está offline. Compras precisam de conexão com a internet.';

  @override
  String get storeOfflineUsdNotice =>
      'Você está offline, então os preços aparecem em dólares americanos e podem ser diferentes do seu preço local. Compras precisam de conexão com a internet.';

  @override
  String get storeUsdPricesNotice =>
      'Os preços da loja não carregaram, então aparecem em dólares americanos e podem ser diferentes do seu preço local.';

  @override
  String get storePurchaseNeedsConnection =>
      'Não foi possível acessar a loja agora. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get storeCoinCosmeticBusy =>
      'A loja está ocupada. Nada foi cobrado, tente de novo.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Este item não pode ser comprado com moedas agora.';

  @override
  String get dbItemSpeedBoost => 'Impulso de Velocidade';

  @override
  String get dbItemXpBoost => '2× XP de Temporada · 24 h';

  @override
  String get dbItemThemeDay => 'Tema premium · 1 dia';

  @override
  String get storeTrialStart => 'Teste 1 dia · 2 anúncios';

  @override
  String get storeTrialOneLeft => 'Teste 1 dia · mais 1 anúncio';

  @override
  String get storeTrialHalfToast => 'Mais um anúncio e é seu por um dia.';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name é seu por 24 horas!';
  }

  @override
  String get storePreview => 'Pré-visualizar';

  @override
  String get storePreviewTitle => 'Pré-visualização';

  @override
  String get storePreviewInGame => 'No jogo';

  @override
  String get storePreviewHome => 'Início';

  @override
  String get storePreviewNote =>
      'Só uma espiada. Nada muda até você comprar ou aplicar.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Tente de novo em $days d';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Seu por mais $hours h · compre para manter';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · ${hours}h restantes';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Impulso de Velocidade grátis adicionado ao seu inventário!';

  @override
  String get storeWatchAdTitle =>
      'Assista a um anúncio — Impulso de Velocidade grátis';

  @override
  String get storeWatchAdReady =>
      'Adiciona 1 Impulso de Velocidade ao seu equipamento';

  @override
  String get storeWatchAdNotReady => 'Nenhum anúncio disponível agora';

  @override
  String get puSpeedBoostDesc =>
      'Cobra mais rápida e pontos em dobro por 9 segundos (sem pontos extras em torneios).';

  @override
  String get puInvincibilityDesc =>
      'Atravesse paredes e você mesmo por 8 segundos.';

  @override
  String get puScoreMultiplierDesc => 'Pontos em dobro por 13 segundos.';

  @override
  String get puSlowMotionDesc =>
      'Deixa o jogo lento para mais precisão (10 segundos).';

  @override
  String get puMagnet => 'Ímã';

  @override
  String get puMagnetDesc =>
      'Puxa a comida próxima para a sua boca (10 segundos).';

  @override
  String get puRewind => 'Voltar no tempo';

  @override
  String get puRewindDesc =>
      'Fica guardado até você bater e então volta 2 segundos. Uma vez por partida.';

  @override
  String get storePowerUpsInfo =>
      'Compre com moedas e depois equipe um em EQUIPAMENTO na tela Preparar antes de jogar — ele ativa 5s após o início.';

  @override
  String get storePowerUps => 'Power-Ups';

  @override
  String get storePowerUpBundles => 'Pacotes de Power-Ups';

  @override
  String get storeBundlesSubtitle =>
      'Desbloqueie vários tipos de power-up com desconto.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Moedas insuficientes!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Comprar 1 $name por $cost moedas?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Comprar - $cost moedas';
  }

  @override
  String get storePurchaseFailedRetry => 'Compra falhou. Tente de novo.';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name adicionado ao seu equipamento!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count moedas';
  }

  @override
  String get storeBuyUpper => 'COMPRAR';

  @override
  String get storeNeedCoins => 'FALTAM MOEDAS';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name desbloqueado!';
  }

  @override
  String get modeClassic => 'Clássico';

  @override
  String get modeZen => 'Modo Zen';

  @override
  String get modeSpeedChallenge => 'Desafio de Velocidade';

  @override
  String get modeMultiFood => 'Multi-Comida';

  @override
  String get modeSurvival => 'Sobrevivência';

  @override
  String get modeTimeAttack => 'Contra o Tempo';

  @override
  String get modePowerUpMadness => 'Loucura de Power-Ups';

  @override
  String get modePerfectGame => 'Jogo Perfeito';

  @override
  String get modeClassicDesc => 'O clássico jogo da cobra com paredes';

  @override
  String get modeZenDesc => 'Sem paredes - a cobra atravessa a tela';

  @override
  String get modeSpeedChallengeDesc =>
      'A velocidade aumenta rápido para o desafio máximo';

  @override
  String get modeMultiFoodDesc => 'Várias comidas aparecem ao mesmo tempo';

  @override
  String get modeSurvivalDesc =>
      'Sobreviva o máximo possível com vidas limitadas';

  @override
  String get modeTimeAttackDesc => 'Pontue o máximo possível em tempo limitado';

  @override
  String get modePowerUpMadnessDesc =>
      'Power-ups surgem com muito mais frequência — abrace o caos';

  @override
  String get modePerfectGameDesc =>
      'Nunca cruze seu próprio rastro. Um passo numa célula visitada encerra a partida.';

  @override
  String get diffEasy => 'Fácil';

  @override
  String get diffNormal => 'Normal';

  @override
  String get diffHard => 'Difícil';

  @override
  String get diffEasyDesc =>
      'Uma cobra mais lenta no início. Pontuações ficam fora dos rankings.';

  @override
  String get diffNormalDesc => 'O ritmo original do Snake Classic.';

  @override
  String get diffHardDesc => 'Começa rápido e só acelera.';

  @override
  String get themeClassic => 'Clássico';

  @override
  String get themeModern => 'Moderno';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retrô';

  @override
  String get themeSpace => 'Espaço';

  @override
  String get themeOcean => 'Oceano';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Floresta';

  @override
  String get themeDesert => 'Deserto';

  @override
  String get themeCrystal => 'Cristal';

  @override
  String get themeMiamiNights => 'Noites de Miami';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Tema de inverno limitado: neve e luzinhas coloridas';

  @override
  String get sleightherNotifTitle => 'Sleighther chegou ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Um tema de inverno grátis, só até $date. Toque para experimentar.';
  }

  @override
  String get dpadLeft => 'Esquerda';

  @override
  String get dpadCenter => 'Centro';

  @override
  String get dpadRight => 'Direita';

  @override
  String get mpModeClassicBattle => 'Batalha Clássica';

  @override
  String get mpModeSpeedRun => 'Corrida Veloz';

  @override
  String get mpModeSurvivalMode => 'Modo Sobrevivência';

  @override
  String get mpModePowerUpMadnessName => 'Loucura de Power-Ups';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonRetry => 'Tentar de novo';

  @override
  String get pfSigningOut => 'Saindo...';

  @override
  String get pfStatistics => 'Estatísticas';

  @override
  String get pfReplays => 'Replays';

  @override
  String get pfLoadingStats => 'Carregando estatísticas...';

  @override
  String get pfPowerUps => 'Power-ups';

  @override
  String get pfUpgradeTitle => 'Migrar para conta Google';

  @override
  String get pfUpgradeSubtitle =>
      'Salve seu progresso e sincronize entre dispositivos';

  @override
  String get pfBenefitSync => 'Sincronizar progresso';

  @override
  String get pfBenefitSyncSub => 'entre dispositivos';

  @override
  String get pfBenefitLeaderboards => 'Rankings globais';

  @override
  String get pfBenefitLeaderboardsSub => 'dispute com o mundo todo';

  @override
  String get pfBenefitSocial => 'Amigos e social';

  @override
  String get pfBenefitSocialSub => 'conecte-se com outros';

  @override
  String get pfSignInGoogle => 'Entrar com o Google';

  @override
  String get pfSignInApple => 'Entrar com a Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replays salvos',
      one: '$count replay salvo',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Gerenciamento da conta';

  @override
  String get pfSignOut => 'Sair';

  @override
  String get pfDeleteAccount => 'Excluir conta';

  @override
  String get pfDangerZone => 'ZONA DE PERIGO';

  @override
  String get pfDangerZoneNote =>
      'Exclui sua conta e seu progresso para sempre. Não dá para desfazer.';

  @override
  String get pfAppleUpgradeSuccess =>
      'Conta migrada para a Apple com sucesso! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Esse ID Apple já tem uma conta. Saia e entre com a Apple.';

  @override
  String get pfUpgradeFailed => 'Falha ao migrar a conta. Tente novamente.';

  @override
  String get pfUpgradeError => 'Ocorreu um erro durante a migração da conta.';

  @override
  String get pfGoogleUpgradeSuccess =>
      'Conta migrada para o Google com sucesso! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Excluir conta?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Isto exclui permanentemente sua conta e tudo ligado a ela:\n\n• Recordes e estatísticas\n• Moedas e itens comprados\n• Temas, skins, rastros e power-ups\n• Progresso do passe de batalha e desafios\n• Entradas de ranking e amigos\n\nIsto não pode ser desfeito. Assinaturas ativas devem ser canceladas separadamente nas configurações da $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'loja de apps do dispositivo';

  @override
  String get pfAccountDeleted => 'Sua conta foi excluída permanentemente.';

  @override
  String get pfDeleteFailed =>
      'Não foi possível excluir sua conta. Verifique a conexão e tente de novo.';

  @override
  String get pfDeleteForever => 'Excluir para sempre';

  @override
  String get pfSignOutBody =>
      'Tem certeza de que quer sair?\n\nSeu progresso ficará salvo se você estiver com uma conta Google.';

  @override
  String get pfSignedOut => 'Você saiu com sucesso 👋';

  @override
  String get stLoading => 'Carregando estatísticas...';

  @override
  String get stPerformanceOverview => 'Visão geral de desempenho';

  @override
  String get stTotalGames => 'Total de partidas';

  @override
  String get stWinStreak => 'Sequência de vitórias';

  @override
  String get stGameActivity => 'Atividade de jogo';

  @override
  String get stLongestGame => 'Partida mais longa';

  @override
  String get stHighestLevel => 'Nível mais alto';

  @override
  String get stPerfectGames => 'Partidas perfeitas';

  @override
  String get stFoodPowerUps => 'Comida e power-ups';

  @override
  String get stPowerUpsUsed => 'Power-ups usados';

  @override
  String get stFavoriteFood => 'Comida favorita';

  @override
  String get stFavoritePowerUp => 'Power-up favorito';

  @override
  String get stPerformanceTrends => 'Tendências de desempenho';

  @override
  String get stOverallTrend => 'Tendência geral';

  @override
  String get stRecentAverage => 'Média recente';

  @override
  String get stBestRecent => 'Melhor recente';

  @override
  String get stConsistency => 'Consistência';

  @override
  String get stPlayPatterns => 'Padrões de jogo (últimos 7 dias)';

  @override
  String get stWeeklyTime => 'Tempo semanal';

  @override
  String get stMostActiveDay => 'Dia mais ativo';

  @override
  String get stDailyActivity => 'Atividade diária';

  @override
  String get stAchievementProgress => 'Progresso de conquistas';

  @override
  String get stResetStatistics => 'REDEFINIR ESTATÍSTICAS';

  @override
  String get stResetTitle => 'Redefinir estatísticas?';

  @override
  String get stResetBody =>
      'Isto excluirá permanentemente todas as suas estatísticas de jogo. Esta ação não pode ser desfeita.';

  @override
  String get stReset => 'Redefinir';

  @override
  String get stNA => 'N/D';

  @override
  String get stExcellent => 'Excelente';

  @override
  String get stGood => 'Bom';

  @override
  String get stFair => 'Razoável';

  @override
  String get stPoor => 'Fraco';

  @override
  String get stNone => 'Nenhum';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas',
      one: '$count partida',
    );
    return 'Progresso (últimas $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent concluído';
  }

  @override
  String get stInsights => 'Insights de desempenho';

  @override
  String get stInsightPlayMore =>
      'Jogue mais partidas para receber insights de desempenho!';

  @override
  String get stInsightImproving =>
      'Ótimo trabalho! Seu desempenho está em alta.';

  @override
  String get stInsightAboveAverage =>
      'Suas partidas recentes estão bem acima da sua média.';

  @override
  String get stInsightDeclined =>
      'Seu desempenho caiu recentemente. Considere praticar mais.';

  @override
  String get stInsightPractice =>
      'Concentre-se em evitar colisões e planejar seus movimentos.';

  @override
  String get stInsightStable =>
      'Seu desempenho está estável. Desafie-se a melhorar!';

  @override
  String get stInsightPotential =>
      'Você tem potencial para recordes - trabalhe a consistência.';

  @override
  String get stInsightSolid =>
      'Você mantém um desempenho sólido nas partidas recentes.';

  @override
  String get frTitle => 'Amigos';

  @override
  String get frBlockedUsers => 'Usuários bloqueados';

  @override
  String get frSearchHint => 'Buscar por nome ou e-mail...';

  @override
  String get frSearching => 'Buscando...';

  @override
  String get frSearchTitle => 'Buscar amigos';

  @override
  String get frSearchSubtitle =>
      'Digite um nome ou e-mail para encontrar amigos';

  @override
  String get frNoUsersFound => 'Nenhum usuário encontrado';

  @override
  String get frNoUsersFoundSub => 'Tente buscar com outro nome ou e-mail';

  @override
  String get frRequests => 'Pedidos';

  @override
  String get frSearch => 'Buscar';

  @override
  String get frNoCacheYet => 'Sem cache ainda';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Atualizado $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · falha ao atualizar, toque para tentar de novo';
  }

  @override
  String get frJustNow => 'agora mesmo';

  @override
  String frSecondsAgo(Object count) {
    return 'há ${count}s';
  }

  @override
  String frMinutesAgo(Object count) {
    return 'há ${count}min';
  }

  @override
  String frHoursAgo(Object count) {
    return 'há ${count}h';
  }

  @override
  String frDaysAgo(Object count) {
    return 'há ${count}d';
  }

  @override
  String get frLoadingFriends => 'Carregando amigos...';

  @override
  String get frNoFriendsYet => 'Nenhum amigo ainda';

  @override
  String get frNoFriendsSub => 'Busque usuários para adicionar como amigos!';

  @override
  String get frNoRequests => 'Nenhum pedido de amizade';

  @override
  String get frNoRequestsSub => 'Pedidos de amizade aparecerão aqui';

  @override
  String get frChallengeMenu => 'Desafiar para uma partida';

  @override
  String get frViewProfile => 'Ver perfil';

  @override
  String get frRemoveFriend => 'Remover amigo';

  @override
  String get frBlockUser => 'Bloquear usuário';

  @override
  String frReceivedHeader(Object count) {
    return 'Recebidos ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Enviados ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas',
      one: '$count partida',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Enviado $date';
  }

  @override
  String get frPending => 'Pendente';

  @override
  String get frCancelRequest => 'Cancelar pedido';

  @override
  String get frReject => 'Recusar';

  @override
  String get frAccept => 'Aceitar';

  @override
  String get frAlreadyFriends => '✓ Amigos';

  @override
  String get frAddFriend => 'Adicionar';

  @override
  String get frSendRequestFailed =>
      'Não foi possível enviar o pedido — verifique a conexão e tente de novo';

  @override
  String get frAcceptFailed =>
      'Não foi possível aceitar o pedido — verifique a conexão e tente de novo';

  @override
  String get frRejectFailed =>
      'Não foi possível recusar o pedido — verifique a conexão e tente de novo';

  @override
  String get frCancelFailed =>
      'Não foi possível cancelar o pedido — verifique a conexão e tente de novo';

  @override
  String get frBlockFailed =>
      'Não foi possível bloquear o usuário — verifique a conexão e tente de novo';

  @override
  String get frSignInSocial =>
      'Entre para adicionar amigos e usar os recursos sociais';

  @override
  String get frRequestSent => 'Pedido de amizade enviado!';

  @override
  String get frRequestAccepted => 'Pedido de amizade aceito!';

  @override
  String get frRequestRejected => 'Pedido de amizade recusado';

  @override
  String get frRequestCancelled => 'Pedido de amizade cancelado';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Desafio enviado para $name!';
  }

  @override
  String get frChallengeFailed =>
      'Não foi possível enviar o desafio — tente de novo';

  @override
  String frBlocked(Object name) {
    return '$name bloqueado';
  }

  @override
  String frUnblocked(Object name) {
    return '$name desbloqueado';
  }

  @override
  String get frUnblockFailed => 'Não foi possível desbloquear — tente de novo';

  @override
  String frRemoved(Object name) {
    return '$name removido dos amigos';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Bloquear $name?';
  }

  @override
  String get frBlockBody =>
      'A pessoa será removida dos seus amigos e não poderá enviar pedidos de amizade nem desafios. Ela não será notificada.';

  @override
  String get frBlock => 'Bloquear';

  @override
  String get frNoBlocked => 'Você não bloqueou ninguém.';

  @override
  String get frUnblock => 'Desbloquear';

  @override
  String frHighScoreLine(Object score) {
    return 'Recorde: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Total de partidas: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Nível: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Status: \"$status\"';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Remover $name da sua lista de amigos?';
  }

  @override
  String get frRemove => 'Remover';

  @override
  String get frLeaderboardSubtitle => 'Dispute com seus amigos';

  @override
  String get frLoadingLeaderboard => 'Carregando ranking...';

  @override
  String frRankBadge(Object rank) {
    return 'nº $rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Adicione amigos para ver seu ranking privado!';

  @override
  String get frAddFriends => 'Adicionar amigos';

  @override
  String get tnTitle => 'Torneios';

  @override
  String get tnActive => 'Ativos';

  @override
  String get tnHistory => 'Histórico';

  @override
  String get tnMyStats => 'Minhas estatísticas';

  @override
  String get tnLoading => 'Carregando torneios...';

  @override
  String get tnNoActive => 'Nenhum torneio ativo';

  @override
  String get tnNoActiveSub => 'Volte mais tarde para novos torneios!';

  @override
  String get tnNoHistory => 'Sem histórico de torneios';

  @override
  String get tnNoHistorySub => 'Participe de torneios para ver seu histórico!';

  @override
  String get tnNoStats => 'Sem estatísticas de torneio';

  @override
  String get tnNoStatsSub =>
      'Participe de torneios para acompanhar seu progresso!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max jogadores';
  }

  @override
  String get tnJoined => 'Inscrito';

  @override
  String tnBestScoreChip(Object score) {
    return 'Melhor: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Posição nº $rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recompensas disponíveis',
      one: '$count recompensa disponível',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Ver detalhes →';

  @override
  String get tnOverviewCard => 'Visão geral de torneios';

  @override
  String get tnWins => 'Vitórias';

  @override
  String get tnTopThree => 'Top 3';

  @override
  String get tnBestScore => 'Melhor pontuação';

  @override
  String get tnDetailedStats => 'Estatísticas detalhadas';

  @override
  String get tnTotalAttempts => 'Tentativas totais';

  @override
  String get tnWinRate => 'Taxa de vitórias';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Desempenho médio';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Torneio não encontrado';

  @override
  String get tnLoadFailed => 'Falha ao carregar o torneio';

  @override
  String get tnLoadingTournament => 'Carregando torneio...';

  @override
  String get tnGoBack => 'Voltar';

  @override
  String get tnParticipating => 'Você está participando!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Melhor: $score • Tentativas: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Posição nº $rank';
  }

  @override
  String get tnOverview => 'Visão geral';

  @override
  String get tnLeaderboard => 'Ranking';

  @override
  String get tnRules => 'Regras';

  @override
  String get tnLeaderboardFailed => 'Não foi possível carregar o ranking';

  @override
  String get tnCheckConnection => 'Verifique a conexão e tente de novo.';

  @override
  String get tnNoParticipants => 'Nenhum participante ainda';

  @override
  String get tnBeFirst => 'Seja o primeiro a entrar!';

  @override
  String get tnDescription => 'Descrição';

  @override
  String get tnRewards => 'Recompensas';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentativas',
      one: '$count tentativa',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Regras do torneio';

  @override
  String get tnScoringSystem => 'Sistema de pontuação';

  @override
  String get tnScoringBody =>
      'Sua maior pontuação durante o período do torneio contará para a classificação final. Você pode jogar várias vezes para melhorar sua pontuação.';

  @override
  String get tnJoining => 'ENTRANDO…';

  @override
  String get tnJoin => 'ENTRAR NO TORNEIO';

  @override
  String get tnPlayNow => 'JOGAR AGORA';

  @override
  String get tnProUnlimited => 'Pro · Entradas ilimitadas';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Entradas restantes: $count';
  }

  @override
  String get tnNoEntries => 'Sem entradas — toque em ENTRAR para comprar';

  @override
  String tnStarts(Object time) {
    return 'Começa $time';
  }

  @override
  String get tnRule1 =>
      'Jogue durante o período do torneio para que suas pontuações contem';

  @override
  String get tnRule2 =>
      'Você pode jogar várias vezes - só a maior pontuação conta';

  @override
  String get tnRule3 => 'É preciso estar conectado para participar';

  @override
  String get tnRule4 =>
      'A classificação final é definida ao término do torneio';

  @override
  String get tnRuleSpeed =>
      'A velocidade do jogo aumenta rápido a cada 10 pontos';

  @override
  String get tnRuleSurvival =>
      'A pontuação é baseada no tempo de sobrevivência, não na comida';

  @override
  String get tnRuleNoWalls =>
      'A cobra atravessa as bordas da tela em vez de bater nas paredes';

  @override
  String get tnRulePowerUps => 'Power-ups surgem a cada 5 segundos';

  @override
  String get tnRulePerfect => 'Qualquer colisão encerra o jogo imediatamente';

  @override
  String get tnRuleClassic => 'Valem as regras clássicas do jogo da cobra';

  @override
  String get tnJoinSuccess => 'Inscrição no torneio concluída!';

  @override
  String get tnJoinFailed => 'Falha ao entrar no torneio';

  @override
  String get tnJoinError => 'Erro ao entrar no torneio';

  @override
  String get tnTierBronze => 'Bronze';

  @override
  String get tnTierSilver => 'Prata';

  @override
  String get tnTierGold => 'Ouro';

  @override
  String get tnEntryRequired => 'Entrada necessária';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Você precisa de uma entrada $tier para participar deste torneio.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Entradas $tier atuais: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Assinantes Pro têm acesso ilimitado aos torneios.';

  @override
  String get tnFreeBronzeAdded => '🎉 Entrada Bronze grátis adicionada!';

  @override
  String get tnFreeEntryAd => 'Entrada grátis (anúncio)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Comprar entrada $tier - $price';
  }

  @override
  String get acLocked => 'Bloqueadas';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% concluído';
  }

  @override
  String get acEmpty => 'Nenhuma conquista aqui';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Recentes';

  @override
  String get rpBest => 'Melhores';

  @override
  String get rpCrashes => 'Colisões';

  @override
  String get rpLoading => 'Carregando replays...';

  @override
  String get rpNoRecent => 'Nenhum replay recente';

  @override
  String get rpNoBest => 'Nenhum replay de recorde';

  @override
  String get rpNoCrashes => 'Nenhum replay de colisão';

  @override
  String get rpEmptySub => 'Jogue algumas partidas para gerar replays!';

  @override
  String get rpScore => 'Pontos';

  @override
  String get rpDuration => 'Duração';

  @override
  String get rpFood => 'Comida';

  @override
  String get rpFrames => 'Quadros';

  @override
  String get rpMaxLength => 'Comprimento máx.';

  @override
  String get rpWatch => 'Assistir';

  @override
  String get rpYesterday => 'Ontem';

  @override
  String get rpDeleteTitle => 'Excluir replay';

  @override
  String rpDeleteBody(Object date) {
    return 'Excluir o replay de $date?';
  }

  @override
  String get rpDelete => 'Excluir';

  @override
  String get rpDeleted => 'Replay excluído';

  @override
  String get rpDeleteFailed => 'Falha ao excluir o replay';

  @override
  String get lbWeeklySub =>
      'Classificado pela sua melhor pontuação da semana (reinicia domingo)';

  @override
  String get lbLoadingGlobal => 'Carregando ranking global...';

  @override
  String get lbLoadingWeekly => 'Carregando ranking semanal...';

  @override
  String get lbNoScores => 'Nenhuma pontuação ainda';

  @override
  String get lbNoWeekly => 'Nenhuma pontuação esta semana';

  @override
  String get lbPlayThisWeek => 'Jogue esta semana para aparecer aqui!';

  @override
  String get lbAnonymous => 'Anônimo';

  @override
  String get lbPts => 'pts';

  @override
  String bpClaimedToast(Object name) {
    return '$name resgatado!';
  }

  @override
  String get bpLoading => 'Carregando passe de batalha...';

  @override
  String get bpXpEarned => '+50 XP do Passe de Batalha!';

  @override
  String bpHoursLeft(Object hours) {
    return '${hours}h restantes';
  }

  @override
  String get bpSeasonCompleteUpper => 'TEMPORADA COMPLETA';

  @override
  String get bpSeasonCosmicSerpent => 'Temporada Serpente Cósmica';

  @override
  String get bpUnlockedEverything =>
      'Você desbloqueou todos os níveis desta temporada.';

  @override
  String bpTierN(Object tier) {
    return 'Nível $tier';
  }

  @override
  String get bpUnlockWithPro => 'DESBLOQUEIE COM O PRO';

  @override
  String get bpAvailableNow => 'DISPONÍVEL AGORA';

  @override
  String bpTierAbbrev(Object tier) {
    return 'N$tier';
  }

  @override
  String get bpClaim => 'RESGATAR';

  @override
  String get bpPremiumWaiting => 'Recompensas premium esperando';

  @override
  String get bpSubscribeToClaim => 'Assine o Pro para resgatá-las.';

  @override
  String get bpHideTiers => 'Ocultar níveis';

  @override
  String bpViewAllTiers(Object count) {
    return 'Ver todos os $count níveis';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'NÍVEL $tier';
  }

  @override
  String get bpUnlocked => 'Desbloqueada';

  @override
  String bpReachTier(Object tier) {
    return 'Alcance o nível $tier para desbloquear';
  }

  @override
  String get bpBetweenSeasons => 'Entre temporadas';

  @override
  String get bpNoSeasonBody =>
      'Nenhum Passe de Batalha em andamento — a próxima temporada começará automaticamente. Volte em breve.';

  @override
  String get bpCheckNewSeason => 'Verificar nova temporada';

  @override
  String get pbActiveSub => 'Você tem acesso a todos os recursos premium';

  @override
  String get pbYourPlan => 'Seu plano';

  @override
  String get pbPlanMonthly => 'Mensal';

  @override
  String get pbPlanYearly => 'Anual';

  @override
  String pbRenewsOn(Object date) {
    return 'Renova em $date';
  }

  @override
  String get pbSwitchToYearly => 'Mudar para anual';

  @override
  String get pbSwitchToMonthly => 'Mudar para mensal';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Começa hoje. O restante do mês é creditado, e um ano custa menos que 12 meses.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Começa quando seu ano pago terminar. Nada é cobrado hoje.';

  @override
  String get pbManageSubscription => 'Gerenciar assinatura';

  @override
  String get pbManageBlurb => 'Cancele ou atualize o pagamento na loja';

  @override
  String get pbSwitchedToYearly => 'Mudou para anual';

  @override
  String get pbSwitchedToMonthly =>
      'O mensal começa quando este período terminar';

  @override
  String get pbAllUnlocked => 'Tudo isto é seu';

  @override
  String get pbFeatLucky => 'Sortudo — mais comidas especiais';

  @override
  String get pbFeatLuckyDesc =>
      '+50% de chance de surgir a rara comida especial de 50 pontos em cada partida';

  @override
  String get pbFeatPowerUps => 'Mais power-ups no jogo';

  @override
  String get pbFeatPowerUpsDesc =>
      '+30% de taxa de surgimento de power-ups no tabuleiro';

  @override
  String get pbFeatTournament => 'Torneios';

  @override
  String get pbFeatTournamentDesc =>
      'Entre de graça em todos os torneios enquanto for Pro, mais uma entrada Bronze, Prata e Ouro a cada período de cobrança — suas para sempre';

  @override
  String get pbNotAvailable => 'Assinatura premium indisponível';

  @override
  String get eaTitleSignIn => 'Entrar com e-mail';

  @override
  String get eaExplainer =>
      'Adicione um e-mail e uma senha à sua conta para comprar itens, restaurar ao reinstalar e entrar de qualquer dispositivo.';

  @override
  String get eaLinkExisting => 'Vincular existente';

  @override
  String get eaSignIn => 'Entrar';

  @override
  String get eaCreateAccount => 'Criar conta';

  @override
  String get eaForgotPassword => 'Esqueceu a senha?';

  @override
  String get eaLinkToExisting => 'Vincular a conta existente';

  @override
  String get eaMinChars => 'Pelo menos 8 caracteres';

  @override
  String eaMinCharsN(Object count) {
    return 'Pelo menos $count caracteres';
  }

  @override
  String get eaCreateAndLink => 'Criar e vincular conta';

  @override
  String get eaEmail => 'E-mail';

  @override
  String get eaEmailRequired => 'O e-mail é obrigatório';

  @override
  String get eaEmailInvalid => 'Digite um e-mail válido';

  @override
  String get eaPassword => 'Senha';

  @override
  String get eaPasswordRequired => 'A senha é obrigatória';

  @override
  String get eaForgotFirst =>
      'Digite seu e-mail acima primeiro e depois toque em Esqueceu a senha.';

  @override
  String eaResetSent(Object email) {
    return 'E-mail de redefinição de senha enviado para $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Esse endereço de e-mail não é válido.';

  @override
  String get eaErrDisabled => 'Esta conta foi desativada.';

  @override
  String get eaErrNoAccount => 'Nenhuma conta encontrada com esse e-mail.';

  @override
  String get eaErrWrongCreds => 'E-mail ou senha incorretos.';

  @override
  String get eaErrEmailInUse =>
      'Já existe uma conta com esse e-mail. Tente entrar.';

  @override
  String get eaErrWeakPassword =>
      'A senha é muito fraca. Use pelo menos 8 caracteres.';

  @override
  String get eaErrNotEnabled =>
      'O login por e-mail/senha não está habilitado. Contate o suporte.';

  @override
  String get eaErrTooMany =>
      'Muitas tentativas. Aguarde alguns minutos e tente de novo.';

  @override
  String get eaErrNetwork => 'Erro de rede. Verifique sua conexão.';

  @override
  String get eaErrAlreadyLinked =>
      'Esta conta já está vinculada a e-mail/senha.';

  @override
  String get eaErrRecentLogin =>
      'Por segurança, entre novamente antes de vincular.';

  @override
  String get eaErrGeneric => 'Algo deu errado. Tente novamente.';

  @override
  String get faChooseHow => 'Escolha como você quer jogar:';

  @override
  String get faSigningIn => 'Entrando...';

  @override
  String get faSignInEmail => 'Entrar com e-mail';

  @override
  String get faContinueGuest => 'Continuar como convidado';

  @override
  String get faReviewNote =>
      'Revise nossa Política de Privacidade e os Termos de Uso antes de continuar';

  @override
  String get faAgreeCheckbox =>
      'Li e concordo com a Política de Privacidade e os Termos de Uso';

  @override
  String get faContinueToSignIn => 'Continuar para o login';

  @override
  String get faAppleFailed => 'Falha ao entrar com a Apple. Tente novamente.';

  @override
  String get faGoogleFailed => 'Falha ao entrar com o Google. Tente novamente.';

  @override
  String get faUnexpected => 'Ocorreu um erro inesperado. Tente novamente.';

  @override
  String get faGuestFailed =>
      'Falha ao continuar como convidado. Tente novamente.';

  @override
  String get ldInitializing => 'Inicializando Snake Classic...';

  @override
  String get ldStepCore => 'Inicializando sistemas principais...';

  @override
  String get ldStepProfile => 'Criando seu perfil de jogador...';

  @override
  String get ldStepPrefs => 'Carregando suas preferências...';

  @override
  String get ldStepCloud => 'Sincronizando com a nuvem...';

  @override
  String get ldStepGameData => 'Carregando dados do jogo...';

  @override
  String get ldStepAudio => 'Configurando sistema de áudio...';

  @override
  String get ldStepAds => 'Preparando recompensas...';

  @override
  String get ldStepSetup => 'Verificando status da configuração...';

  @override
  String get ldWelcome => 'Bem-vindo!';

  @override
  String get ldReady => 'Pronto para jogar!';

  @override
  String ldInitFailed(Object error) {
    return 'Falha na inicialização: $error';
  }

  @override
  String get ldRetrying => 'Tentando inicializar de novo...';

  @override
  String get ldInitFailedUpper => 'FALHA NA INICIALIZAÇÃO';

  @override
  String get ldRetryUpper => 'TENTAR DE NOVO';

  @override
  String get pgPreparing => 'PREPARANDO A ARENA';

  @override
  String get pgTournamentMode => 'MODO TORNEIO';

  @override
  String get pgDPadControls => 'Controles D-Pad';

  @override
  String get pgSwipeControls => 'Controles de deslize';

  @override
  String get pgLevel => 'NÍVEL';

  @override
  String get pgBest => 'RECORDE';

  @override
  String get pgGames => 'PARTIDAS';

  @override
  String get pgTapToStart => 'TOQUE EM QUALQUER LUGAR PARA COMEÇAR';

  @override
  String get wtWelcomeTitle => 'Bem-vindo ao jogo!';

  @override
  String get wtWelcomeMsg =>
      'Vamos aprender a jogar Snake Classic. Este tutorial rápido mostrará o básico.';

  @override
  String get wtHudTitle => 'Informações do jogo';

  @override
  String get wtHudMsg =>
      'A barra superior mostra sua pontuação, nível e recorde. Acompanhe seu progresso enquanto joga!';

  @override
  String get wtControlsTitle => 'Direção';

  @override
  String get wtControlsMsg =>
      'Mude de direção deslizando no tabuleiro, com um D-Pad, botões de curva ou joystick na tela, ou com as setas do teclado. Escolha seu estilo em Configurações → Controles ou no menu de pausa.';

  @override
  String get wtPracticeRightTitle => 'Experimenta — vira à DIREITA';

  @override
  String get wtPracticeRightMsg =>
      'Vira à direita para continuar. Deslizar, botão direcional ou setas — tudo funciona.';

  @override
  String get wtPracticeUpTitle => 'Boa — agora vira para CIMA';

  @override
  String get wtPracticeUpMsg => 'Vira para cima para continuar.';

  @override
  String get wtFoodTitle => 'Coma para crescer';

  @override
  String get wtFoodMsg =>
      'Guie a cobra para comer a comida que aparece no tabuleiro. Cada comida deixa a cobra mais longa!';

  @override
  String get wtComboTitle => 'Construa um combo';

  @override
  String get wtComboMsg =>
      'Coma sem morrer para construir um combo. Com 5 mordidas você ganha 1,5×, com 10 ganha 2×, com 20 ganha 3×. O chip de fogo perto da pontuação esquenta e pulsa conforme você sobe.';

  @override
  String get wtPowerUpsTitle => 'Power-ups';

  @override
  String get wtPowerUpsMsg =>
      'Ícones brilhantes surgem de vez em quando — coma um para ativá-lo. O anel ao redor do ícone esvazia conforme o efeito acaba, e o cronômetro congela se você pausar.';

  @override
  String get wtWallsTitle => 'Evite as paredes!';

  @override
  String get wtWallsMsg =>
      'Não bata nas bordas do tabuleiro - é fim de jogo se você colidir com uma parede!';

  @override
  String get wtSelfTitle => 'Não bata em você mesmo!';

  @override
  String get wtSelfMsg =>
      'Conforme a cobra cresce, cuidado para não colidir com o próprio corpo!';

  @override
  String get wtPauseTitle => 'Pause quando quiser';

  @override
  String get wtPauseMsg =>
      'Toque no ícone de pausa para congelar a partida. Dali você pode retomar, reiniciar, abrir o Guia do jogo, repetir este tutorial, trocar os controles ou ativar o Movimento por células.';

  @override
  String get wtReadyTitle => 'Você está pronto!';

  @override
  String get wtReadyMsg =>
      'Boa sorte! Abra o Guia do Jogo no menu de pausa quando quiser para ler sobre combos, power-ups, modos e feedback de colisão. Veja seu Perfil para acompanhar as conquistas desbloqueando.';

  @override
  String get wtStartPlaying => 'Começar a jogar!';

  @override
  String get wtSkipTutorial => 'Pular tutorial';

  @override
  String get wtSwipeRightUpper => 'VIRAR À DIREITA';

  @override
  String get wtSwipeLeftUpper => 'VIRAR À ESQUERDA';

  @override
  String get wtSwipeUpUpper => 'VIRAR PARA CIMA';

  @override
  String get wtSwipeDownUpper => 'VIRAR PARA BAIXO';

  @override
  String get wtSwipeAnywhereScreen => 'Deslizar, botão direcional ou setas';

  @override
  String get wtSwipeAnywhere => 'É contigo!';

  @override
  String get wtGotIt => 'Entendi!';

  @override
  String get wtNext => 'Próximo';

  @override
  String get wtSkip => 'Pular';

  @override
  String get wtWaiting => 'Aguardando...';

  @override
  String get hwDailyTitle => 'Desafios diários';

  @override
  String get hwDailyMsg =>
      'Complete desafios diários para ganhar moedas e recompensas. Desafios novos todo dia!';

  @override
  String get hudTournamentBadge => 'TORNEIO';

  @override
  String get poStore => 'Loja';

  @override
  String get poSnapOn => 'CÉLULAS: SIM';

  @override
  String get poSnapOff => 'CÉLULAS: NÃO';

  @override
  String get updateReadyTitle => 'Atualização pronta';

  @override
  String get updateReadyRestart => 'Reiniciar';

  @override
  String get poUpdateReady => 'REINICIAR PARA ATUALIZAR';

  @override
  String get poHowToPlay => 'COMO JOGAR';

  @override
  String get poGameGuide => 'GUIA DO JOGO';

  @override
  String get dcTitle => 'Desafios diários';

  @override
  String get dcNoChallenges => 'Nenhum desafio disponível';

  @override
  String get dcAllComplete => 'Tudo completo!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count de bônus';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · build $build';
  }

  @override
  String get crTagline => 'O clássico jogo da cobra, reimaginado.';

  @override
  String get crChipModes => 'Modos';

  @override
  String get crChipAchievements => 'Conquistas';

  @override
  String get crChipDaily => 'Diário';

  @override
  String get crChipLeaderboards => 'Rankings';

  @override
  String get crChipCosmetics => 'Cosméticos';

  @override
  String get crCraftedBy => 'Criado por';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Todos os direitos reservados';
  }

  @override
  String get gbSpeedNormal => 'Normal';

  @override
  String get gbSpeedFast => 'Rápida';

  @override
  String get gbSpeedFaster => 'Mais rápida';

  @override
  String get gbSpeedBlazing => 'Ardente';

  @override
  String get gbSpeedInsane => 'Insana';

  @override
  String get gbSpeedMax => 'MÁX';

  @override
  String get gbLength => 'Tamanho';

  @override
  String get gbSpeed => 'Velocidade';

  @override
  String get rarityCommon => 'Comum';

  @override
  String get rarityRare => 'Raro';

  @override
  String get rarityEpic => 'Épico';

  @override
  String get rarityLegendary => 'Lendário';

  @override
  String get rarityDiamond => 'Diamante';

  @override
  String get achTitleFirstBite => 'Primeira Mordida';

  @override
  String get achDescFirstBite => 'Marque seu primeiro ponto';

  @override
  String get achTitleGettingStarted => 'Começando';

  @override
  String get achDescGettingStarted => 'Marque 100 pontos';

  @override
  String get achTitleHighScorer => 'Bom de Pontos';

  @override
  String get achDescHighScorer => 'Marque 500 pontos em uma única partida';

  @override
  String get achTitleMasterScorer => 'Mestre dos Pontos';

  @override
  String get achDescMasterScorer => 'Marque 1000 pontos em uma única partida';

  @override
  String get achTitleLegendaryScorer => 'Pontuador Lendário';

  @override
  String get achDescLegendaryScorer =>
      'Marque 2000 pontos em uma única partida';

  @override
  String get achTitleFirstGame => 'Primeira Partida';

  @override
  String get achDescFirstGame => 'Jogue sua primeira partida';

  @override
  String get achTitleRegularPlayer => 'Jogador Regular';

  @override
  String get achDescRegularPlayer => 'Jogue 10 partidas';

  @override
  String get achTitleDedicatedPlayer => 'Jogador Dedicado';

  @override
  String get achDescDedicatedPlayer => 'Jogue 50 partidas';

  @override
  String get achTitleSnakeEnthusiast => 'Entusiasta da Cobra';

  @override
  String get achDescSnakeEnthusiast => 'Jogue 100 partidas';

  @override
  String get achTitleSnakeAddict => 'Viciado em Cobra';

  @override
  String get achDescSnakeAddict => 'Jogue 500 partidas';

  @override
  String get achTitleSurvivor => 'Sobrevivente';

  @override
  String get achDescSurvivor => 'Sobreviva por 60 segundos';

  @override
  String get achTitleEndurance => 'Resistência';

  @override
  String get achDescEndurance => 'Sobreviva por 2 minutos';

  @override
  String get achTitleMarathon => 'Maratona';

  @override
  String get achDescMarathon => 'Sobreviva por 5 minutos';

  @override
  String get achTitleNoWalls => 'Longe das Paredes';

  @override
  String get achDescNoWalls => 'Jogue 5 partidas sem bater nas paredes';

  @override
  String get achTitleSpeedster => 'Velocista';

  @override
  String get achDescSpeedster => 'Alcance o nível 10 (velocidade máxima)';

  @override
  String get achTitlePerfectionist => 'Perfeccionista';

  @override
  String get achDescPerfectionist =>
      'Complete uma partida sem bater em si mesmo';

  @override
  String get achTitleAllFoodTypes => 'Gourmet';

  @override
  String get achDescAllFoodTypes =>
      'Coma os 3 tipos de comida em uma única partida';

  @override
  String get achTitleHalfGrand => 'Meio Milhar';

  @override
  String get achDescHalfGrand => 'Marque 5.000 em uma única partida';

  @override
  String get achTitleScoreSniper => 'Franco-Atirador de Pontos';

  @override
  String get achDescScoreSniper => 'Marque 10.000 em uma única partida';

  @override
  String get achTitleFiveDigitClub => 'Clube dos Cinco Dígitos';

  @override
  String get achDescFiveDigitClub => 'Marque 25.000 em uma única partida';

  @override
  String get achTitleScoreTycoon => 'Magnata dos Pontos';

  @override
  String get achDescScoreTycoon => 'Marque 50.000 em uma única partida';

  @override
  String get achTitleScoreGod => 'Deus dos Pontos';

  @override
  String get achDescScoreGod => 'Marque 100.000 em uma única partida';

  @override
  String get achTitlePointCollector => 'Colecionador de Pontos';

  @override
  String get achDescPointCollector => 'Acumule 10.000 pontos no total';

  @override
  String get achTitlePointHoarder => 'Acumulador de Pontos';

  @override
  String get achDescPointHoarder => 'Acumule 100.000 pontos no total';

  @override
  String get achTitleHalfMillionClub => 'Clube do Meio Milhão';

  @override
  String get achDescHalfMillionClub => 'Acumule 500.000 pontos no total';

  @override
  String get achTitlePointMillionaire => 'Milionário de Pontos';

  @override
  String get achDescPointMillionaire => 'Acumule 1.000.000 de pontos no total';

  @override
  String get achTitleDecamillionaire => 'Decamilionário';

  @override
  String get achDescDecamillionaire => 'Acumule 10.000.000 de pontos no total';

  @override
  String get achTitleSnakeVeteran => 'Veterano da Cobra';

  @override
  String get achDescSnakeVeteran => 'Jogue 1.000 partidas';

  @override
  String get achTitleSnakeLegend => 'Lenda da Cobra';

  @override
  String get achDescSnakeLegend => 'Jogue 5.000 partidas';

  @override
  String get achTitleIronWill => 'Vontade de Ferro';

  @override
  String get achDescIronWill => 'Sobreviva 10 minutos em uma única partida';

  @override
  String get achTitleEternalSnake => 'Cobra Eterna';

  @override
  String get achDescEternalSnake => 'Sobreviva 20 minutos em uma única partida';

  @override
  String get achTitleTimeLord => 'Senhor do Tempo';

  @override
  String get achDescTimeLord => 'Sobreviva 30 minutos em uma única partida';

  @override
  String get achTitleFirstBiteSnack => 'Primeiro Lanche';

  @override
  String get achDescFirstBiteSnack => 'Coma 5 comidas em uma partida';

  @override
  String get achTitleHungrySnake => 'Cobra Faminta';

  @override
  String get achDescHungrySnake => 'Coma 20 comidas em uma partida';

  @override
  String get achTitleFamished => 'Esfomeado';

  @override
  String get achDescFamished => 'Coma 50 comidas em uma partida';

  @override
  String get achTitleRavenous => 'Voraz';

  @override
  String get achDescRavenous => 'Coma 100 comidas em uma partida';

  @override
  String get achTitleInsatiable => 'Insaciável';

  @override
  String get achDescInsatiable => 'Coma 200 comidas em uma partida';

  @override
  String get achTitleBlackHoleStomach => 'Estômago de Buraco Negro';

  @override
  String get achDescBlackHoleStomach => 'Coma 500 comidas em uma partida';

  @override
  String get achTitleFoodieApprentice => 'Aprendiz Gourmet';

  @override
  String get achDescFoodieApprentice => 'Coma 100 comidas no total';

  @override
  String get achTitleFoodiePro => 'Gourmet Profissional';

  @override
  String get achDescFoodiePro => 'Coma 1.000 comidas no total';

  @override
  String get achTitleFoodieMaster => 'Mestre Gourmet';

  @override
  String get achDescFoodieMaster => 'Coma 10.000 comidas no total';

  @override
  String get achTitleFoodieGod => 'Deus Gourmet';

  @override
  String get achDescFoodieGod => 'Coma 50.000 comidas no total';

  @override
  String get achTitleQuickPlayer => 'Jogador Rápido';

  @override
  String get achDescQuickPlayer => 'Jogue por 1 hora no total';

  @override
  String get achTitleEngagedPlayer => 'Jogador Engajado';

  @override
  String get achDescEngagedPlayer => 'Jogue por 10 horas no total';

  @override
  String get achTitleHardcorePlayer => 'Jogador Hardcore';

  @override
  String get achDescHardcorePlayer => 'Jogue por 50 horas no total';

  @override
  String get achTitleSnakeObsessed => 'Obcecado pela Cobra';

  @override
  String get achDescSnakeObsessed => 'Jogue por 100 horas no total';

  @override
  String get achTitleTouchGrass => 'Vai Tomar um Ar';

  @override
  String get achDescTouchGrass =>
      'Jogue por 250 horas no total — que tal sair um pouco?';

  @override
  String get achTitleLevel5 => 'Aprendiz';

  @override
  String get achDescLevel5 => 'Alcance o Nível 5';

  @override
  String get achTitleLevel10 => 'Oficial';

  @override
  String get achDescLevel10 => 'Alcance o Nível 10';

  @override
  String get achTitleLevel25 => 'Especialista';

  @override
  String get achDescLevel25 => 'Alcance o Nível 25';

  @override
  String get achTitleLevel50 => 'Mestre';

  @override
  String get achDescLevel50 => 'Alcance o Nível 50';

  @override
  String get achTitleLevel100 => 'Grão-Mestre';

  @override
  String get achDescLevel100 => 'Alcance o Nível 100';

  @override
  String get achTitleClassicInitiate => 'Iniciado no Clássico';

  @override
  String get achDescClassicInitiate => 'Termine 10 partidas no modo Clássico';

  @override
  String get achTitleClassicVeteran => 'Veterano do Clássico';

  @override
  String get achDescClassicVeteran => 'Termine 100 partidas no modo Clássico';

  @override
  String get achTitleClassic1000 => 'Conhecedor do Clássico';

  @override
  String get achDescClassic1000 => 'Marque 1.000 no modo Clássico';

  @override
  String get achTitleClassic5000 => 'Maestro do Clássico';

  @override
  String get achDescClassic5000 => 'Marque 5.000 no modo Clássico';

  @override
  String get achTitleZenInitiate => 'Iniciado no Zen';

  @override
  String get achDescZenInitiate => 'Termine 10 partidas Zen';

  @override
  String get achTitleZenGarden => 'Jardim Zen';

  @override
  String get achDescZenGarden => 'Marque 500 no modo Zen';

  @override
  String get achTitleZenMaster => 'Mestre Zen';

  @override
  String get achDescZenMaster => 'Marque 5.000 no modo Zen';

  @override
  String get achTitleSpeedInitiate => 'Sede de Velocidade';

  @override
  String get achDescSpeedInitiate =>
      'Termine 10 partidas de Desafio de Velocidade';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Marque 500 no Desafio de Velocidade';

  @override
  String get achTitleLightning => 'Relâmpago';

  @override
  String get achDescLightning => 'Marque 2.000 no Desafio de Velocidade';

  @override
  String get achTitleMultifoodInitiate => 'Paisagem de Comida';

  @override
  String get achDescMultifoodInitiate => 'Termine 10 partidas de MultiComida';

  @override
  String get achTitleBuffet => 'Bufê';

  @override
  String get achDescBuffet => 'Marque 1.000 no MultiComida';

  @override
  String get achTitleSmorgasbord => 'Banquete';

  @override
  String get achDescSmorgasbord => 'Marque 5.000 no MultiComida';

  @override
  String get achTitleSurvivalInitiate => 'Iniciado na Sobrevivência';

  @override
  String get achDescSurvivalInitiate => 'Termine 10 partidas de Sobrevivência';

  @override
  String get achTitleSurvivalPro => 'Profissional da Sobrevivência';

  @override
  String get achDescSurvivalPro => 'Sobreviva 5 minutos no modo Sobrevivência';

  @override
  String get achTitleLastSnakeStanding => 'Última Cobra de Pé';

  @override
  String get achDescLastSnakeStanding => 'Marque 2.500 na Sobrevivência';

  @override
  String get achTitleTimeattackInitiate => 'Atacante do Tempo';

  @override
  String get achDescTimeattackInitiate =>
      'Termine 10 partidas de Contra o Tempo';

  @override
  String get achTitleBeatTheClock => 'Vença o Relógio';

  @override
  String get achDescBeatTheClock =>
      'Sobreviva aos 3 minutos completos do Contra o Tempo';

  @override
  String get achTitleTimeattackMaster => 'Mestre do Contra o Tempo';

  @override
  String get achDescTimeattackMaster => 'Marque 3.000 no Contra o Tempo';

  @override
  String get achTitleComboStarter => 'Iniciante em Combos';

  @override
  String get achDescComboStarter => 'Faça um combo de 5x em uma única partida';

  @override
  String get achTitleComboMaster => 'Mestre dos Combos';

  @override
  String get achDescComboMaster => 'Faça um combo de 10x em uma única partida';

  @override
  String get achTitleComboPro => 'Profissional dos Combos';

  @override
  String get achDescComboPro => 'Faça um combo de 20x em uma única partida';

  @override
  String get achTitleComboGod => 'Deus dos Combos';

  @override
  String get achDescComboGod => 'Faça um combo de 50x em uma única partida';

  @override
  String get achTitleComboLegend => 'Lenda dos Combos';

  @override
  String get achDescComboLegend => 'Faça um combo de 100x em uma única partida';

  @override
  String get achTitleGrowingSnake => 'Cobra em Crescimento';

  @override
  String get achDescGrowingSnake => 'Cresça a cobra até o comprimento 20';

  @override
  String get achTitleBigSnake => 'Cobra Grande';

  @override
  String get achDescBigSnake => 'Cresça a cobra até o comprimento 50';

  @override
  String get achTitleHugeSnake => 'Cobra Enorme';

  @override
  String get achDescHugeSnake => 'Cresça a cobra até o comprimento 100';

  @override
  String get achTitleMassiveSnake => 'Cobra Colossal';

  @override
  String get achDescMassiveSnake => 'Cresça a cobra até o comprimento 200';

  @override
  String get achTitleAnaconda => 'Anaconda';

  @override
  String get achDescAnaconda => 'Cresça a cobra até o comprimento 500';

  @override
  String get achTitleFirstPowerUp => 'Power-Up!';

  @override
  String get achDescFirstPowerUp => 'Colete seu primeiro power-up';

  @override
  String get achTitlePowerPlayer => 'Jogador Poderoso';

  @override
  String get achDescPowerPlayer => 'Colete 10 power-ups no total';

  @override
  String get achTitlePowerHungry => 'Faminto por Poder';

  @override
  String get achDescPowerHungry => 'Colete 50 power-ups no total';

  @override
  String get achTitlePowerAddict => 'Viciado em Poder';

  @override
  String get achDescPowerAddict => 'Colete 200 power-ups no total';

  @override
  String get achTitlePowerMaster => 'Mestre do Poder';

  @override
  String get achDescPowerMaster => 'Colete 1.000 power-ups no total';

  @override
  String get achTitleVarietyPack => 'Pacote Variado';

  @override
  String get achDescVarietyPack =>
      'Colete cada um dos 4 tipos de power-up pelo menos uma vez';

  @override
  String get achTitleSpeedDemon => 'Demônio da Velocidade';

  @override
  String get achDescSpeedDemon => 'Colete 25 power-ups de Aceleração';

  @override
  String get achTitleImmortalStreak => 'Sequência Imortal';

  @override
  String get achDescImmortalStreak => 'Colete 25 power-ups de Invencibilidade';

  @override
  String get achTitleSpecialDiet => 'Dieta Especial';

  @override
  String get achDescSpecialDiet => 'Coma 50 comidas especiais no total';

  @override
  String get achTitleBonusHunter => 'Caçador de Bônus';

  @override
  String get achDescBonusHunter => 'Coma 100 comidas bônus no total';

  @override
  String get achTitleUntouchable5 => 'Intocável';

  @override
  String get achDescUntouchable5 =>
      'Complete 5 partidas perfeitas (sem colisões, 30s+)';

  @override
  String get achTitleUntouchable20 => 'Impecável';

  @override
  String get achDescUntouchable20 => 'Complete 20 partidas perfeitas';

  @override
  String get achTitleUntouchable50 => 'Lenda Intocável';

  @override
  String get achDescUntouchable50 => 'Complete 50 partidas perfeitas';

  @override
  String get achTitleHotStreak => 'Sequência Quente';

  @override
  String get achDescHotStreak =>
      '5 partidas seguidas pontuando >0 e durando 30s+';

  @override
  String get achTitleOnFire => 'Pegando Fogo';

  @override
  String get achDescOnFire => 'Sequência de 10 partidas (30s+ cada)';

  @override
  String get achTitleUnstoppable => 'Imparável';

  @override
  String get achDescUnstoppable => 'Sequência de 25 partidas (30s+ cada)';

  @override
  String get achTitleDailyThree => 'Jogador Diário';

  @override
  String get achDescDailyThree => 'Jogue em 3 dias consecutivos';

  @override
  String get achTitleWeekWarrior => 'Guerreiro da Semana';

  @override
  String get achDescWeekWarrior => 'Jogue em 7 dias consecutivos';

  @override
  String get achTitleVelocity => 'Velocidade';

  @override
  String get achDescVelocity =>
      'Alcance o nível 15 da partida em um único jogo';

  @override
  String get achTitleMachSpeed => 'Velocidade Mach';

  @override
  String get achDescMachSpeed =>
      'Alcance o nível 20 da partida em um único jogo';

  @override
  String get achTitleCosmicSnake => 'Cobra Cósmica';

  @override
  String get achDescCosmicSnake =>
      'Alcance o nível 25 da partida em um único jogo';

  @override
  String get achTitleModeExplorer => 'Explorador de Modos';

  @override
  String get achDescModeExplorer =>
      'Jogue pelo menos uma partida em 3 modos diferentes';

  @override
  String get achTitleAllModePlayer => 'Jogador de Todos os Modos';

  @override
  String get achDescAllModePlayer =>
      'Jogue pelo menos uma partida em cada modo (8 modos)';

  @override
  String get achTitleNightOwl => 'Coruja Noturna';

  @override
  String get achDescNightOwl => 'Termine uma partida entre meia-noite e 5h';

  @override
  String get achTitleEarlyBird => 'Madrugador';

  @override
  String get achDescEarlyBird => 'Termine uma partida entre 5h e 8h';

  @override
  String get achTitleWeekendWarrior => 'Guerreiro de Fim de Semana';

  @override
  String get achDescWeekendWarrior => 'Termine 10 partidas nos fins de semana';

  @override
  String get ppuMegaSpeedBoost => 'Mega Aceleração';

  @override
  String get ppuMegaInvincibility => 'Mega Invencibilidade';

  @override
  String get ppuMegaScoreMultiplier => 'Mega Multiplicador de Pontos';

  @override
  String get ppuMegaSlowMotion => 'Mega Câmera Lenta';

  @override
  String get ppuTeleport => 'Teletransporte';

  @override
  String get ppuSizeReducer => 'Redutor de Tamanho';

  @override
  String get ppuScoreShield => 'Escudo de Pontos';

  @override
  String get ppuComboMultiplier => 'Multiplicador de Combo';

  @override
  String get ppuTimeWarp => 'Distorção do Tempo';

  @override
  String get ppuMagneticFood => 'Comida Magnética';

  @override
  String get ppuGhostMode => 'Modo Fantasma';

  @override
  String get ppuDoubleTrouble => 'Dose Dupla';

  @override
  String get ppuLuckyCharm => 'Amuleto da Sorte';

  @override
  String get ppuPowerSurge => 'Onda de Poder';

  @override
  String get bundleMegaPack => 'Pacote Mega Poder';

  @override
  String get bundleMegaPackDesc =>
      'Versões aprimoradas dos power-ups clássicos';

  @override
  String get skinClassic => 'Clássica';

  @override
  String get skinGolden => 'Cobra Dourada';

  @override
  String get skinRainbow => 'Cobra Arco-Íris';

  @override
  String get skinGalaxy => 'Cobra Galáxia';

  @override
  String get skinDragon => 'Cobra Dragão';

  @override
  String get skinElectric => 'Cobra Elétrica';

  @override
  String get skinFire => 'Cobra de Fogo';

  @override
  String get skinIce => 'Cobra de Gelo';

  @override
  String get skinShadow => 'Cobra Sombria';

  @override
  String get skinNeon => 'Cobra Neon';

  @override
  String get skinCrystal => 'Cobra de Cristal';

  @override
  String get skinCosmic => 'Cobra Cósmica';

  @override
  String get skinClassicDesc => 'A aparência original da cobra';

  @override
  String get skinGoldenDesc =>
      'Cobra de ouro reluzente que brilha a cada movimento';

  @override
  String get skinRainbowDesc =>
      'Uma cobra colorida que muda pelas cores do arco-íris';

  @override
  String get skinGalaxyDesc => 'Cobra cósmica com padrões estrelados';

  @override
  String get skinDragonDesc =>
      'Cobra feroz com escamas de dragão e poderes místicos';

  @override
  String get skinElectricDesc => 'Crepitando com energia elétrica';

  @override
  String get skinFireDesc => 'Ardendo intensamente com padrões de fogo';

  @override
  String get skinIceDesc => 'Beleza congelada com efeitos cristalinos';

  @override
  String get skinShadowDesc => 'Cobra sombria, escura e misteriosa';

  @override
  String get skinNeonDesc => 'Brilhando com luzes neon cyberpunk';

  @override
  String get skinCrystalDesc =>
      'Cobra de cristal translúcida com efeitos prismáticos';

  @override
  String get skinCosmicDesc =>
      'Cobra feita de poeira estelar e matéria cósmica';

  @override
  String get trailNone => 'Sem Rastro';

  @override
  String get trailParticle => 'Rastro de Partículas';

  @override
  String get trailGlow => 'Rastro Brilhante';

  @override
  String get trailRainbow => 'Rastro Arco-Íris';

  @override
  String get trailFire => 'Rastro de Fogo';

  @override
  String get trailElectric => 'Rastro Elétrico';

  @override
  String get trailStar => 'Rastro de Estrelas';

  @override
  String get trailCosmic => 'Rastro Cósmico';

  @override
  String get trailNeon => 'Rastro Neon';

  @override
  String get trailShadow => 'Rastro Sombrio';

  @override
  String get trailCrystal => 'Rastro de Cristal';

  @override
  String get trailDragon => 'Rastro de Dragão';

  @override
  String get trailNoneDesc => 'Cobra limpa, sem efeitos de rastro';

  @override
  String get trailParticleDesc => 'Deixa um rastro de partículas cintilantes';

  @override
  String get trailGlowDesc => 'Rastro brilhante que se desfaz atrás da cobra';

  @override
  String get trailRainbowDesc => 'Efeito colorido de rastro arco-íris';

  @override
  String get trailFireDesc => 'Rastro de fogo ardente com brasas';

  @override
  String get trailElectricDesc =>
      'Rastro elétrico crepitante com efeitos de raios';

  @override
  String get trailStarDesc => 'Estrelas cintilantes seguem o caminho da cobra';

  @override
  String get trailCosmicDesc => 'Efeitos de poeira cósmica e nebulosa';

  @override
  String get trailNeonDesc => 'Brilho neon intenso com estilo cyberpunk';

  @override
  String get trailShadowDesc =>
      'Rastro de sombras escuras com efeitos de fumaça';

  @override
  String get trailCrystalDesc => 'Fragmentos cristalinos que se desfazem';

  @override
  String get trailDragonDesc => 'Rastro místico de hálito de dragão';

  @override
  String get coinPackSmall => 'Pacote Inicial';

  @override
  String get coinPackMedium => 'Pacote Vantajoso';

  @override
  String get coinPackLarge => 'Pacote Premium';

  @override
  String get coinPackMega => 'Pacote Supremo';

  @override
  String coinsAmount(Object coins) {
    return '$coins moedas';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus de bônus';
  }

  @override
  String get boardSmall => 'Pequeno';

  @override
  String get boardClassic => 'Clássico';

  @override
  String get boardLarge => 'Grande';

  @override
  String get boardHuge => 'Enorme';

  @override
  String get boardEpic => 'Épico';

  @override
  String get boardMassive => 'Colossal';

  @override
  String get boardUltimate => 'Supremo';

  @override
  String get boardSmallDesc => 'Partidas rápidas, espaços apertados';

  @override
  String get boardClassicDesc => 'A experiência original do Snake';

  @override
  String get boardLargeDesc => 'Mais espaço para crescer';

  @override
  String get boardHugeDesc => 'Desafio e espaço máximos';

  @override
  String get boardEpicDesc => 'Um tabuleiro grande para jogadores avançados';

  @override
  String get boardMassiveDesc => 'Tabuleiro gigantesco para partidas épicas';

  @override
  String get boardUltimateDesc => 'O maior tabuleiro possível';

  @override
  String get crashLabelSkip => 'Pular';

  @override
  String get crashLabelUntilTap => 'Até Tocar';

  @override
  String get tgmClassic => 'Clássico';

  @override
  String get tgmSpeedRun => 'Corrida Veloz';

  @override
  String get tgmSurvival => 'Sobrevivência';

  @override
  String get tgmNoWalls => 'Sem Paredes';

  @override
  String get tgmPowerUpMadness => 'Loucura de Power-ups';

  @override
  String get tgmPerfectGame => 'Partida Perfeita';

  @override
  String get tgmClassicDesc => 'Regras padrão do jogo Snake';

  @override
  String get tgmSpeedRunDesc => 'A velocidade do jogo aumenta rapidamente';

  @override
  String get tgmSurvivalDesc => 'Sobreviva o máximo possível';

  @override
  String get tgmNoWallsDesc => 'A cobra atravessa as bordas da tela';

  @override
  String get tgmPowerUpMadnessDesc => 'Power-ups surgem com frequência';

  @override
  String get tgmPerfectGameDesc =>
      'Nenhum erro permitido - um toque encerra o jogo';

  @override
  String get ttDaily => 'Desafio Diário';

  @override
  String get ttWeekly => 'Torneio Semanal';

  @override
  String get ttSpecial => 'Evento Especial';

  @override
  String get tsUpcoming => 'Em Breve';

  @override
  String get tsActive => 'Ativo';

  @override
  String get tsEnded => 'Encerrado';

  @override
  String get cdEasy => 'Fácil';

  @override
  String get cdMedium => 'Médio';

  @override
  String get cdHard => 'Difícil';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Jogando';

  @override
  String get bprXpBoost => 'Impulso de XP';

  @override
  String get bprCoins => 'Moedas';

  @override
  String get bprTheme => 'Tema';

  @override
  String get bprSkin => 'Skin de Cobra';

  @override
  String get bprTrail => 'Efeito de Rastro';

  @override
  String get bprPowerUp => 'Power-Up';

  @override
  String get bprTournamentEntry => 'Entrada de Torneio';

  @override
  String get bprTitle => 'Título de Jogador';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Recompensa Especial';

  @override
  String get bprnStarDust => 'Poeira Estelar';

  @override
  String get bprnEnergyPack => 'Pacote de Energia';

  @override
  String get bprnBronzeEntry => 'Entrada Bronze';

  @override
  String get bprnSilverEntry => 'Entrada Prata';

  @override
  String get bprnStargazer => 'Observador de Estrelas';

  @override
  String get bprnVoyager => 'Viajante';

  @override
  String get bprnNebulaTheme => 'Tema Nebulosa';

  @override
  String get bprnStardustTrail => 'Rastro de Poeira Estelar';

  @override
  String get bprnLegendaryCrate => 'Baú Lendário';

  @override
  String get bprnMegaXp => 'Mega XP';

  @override
  String get bprnCosmicCharge => 'Carga Cósmica';

  @override
  String get bprnNovaBurst => 'Explosão de Nova';

  @override
  String get bprnGalaxySkin => 'Skin Galáxia';

  @override
  String get bprnCrystalSerpent => 'Serpente de Cristal';

  @override
  String get bprnPlasmaWake => 'Esteira de Plasma';

  @override
  String get bprnCosmicAura => 'Aura Cósmica';

  @override
  String get bprnCyberpunkTheme => 'Tema Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Tema Cristal';

  @override
  String get bprnSeasonTrophy => 'Troféu da Temporada';

  @override
  String get bprnCosmicCrown => 'Coroa Cósmica';

  @override
  String get bprnCosmicLegend => 'Lenda Cósmica';

  @override
  String get bprnStarCommander => 'Comandante Estelar';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity Moedas';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Recompensa grátis: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Recompensa premium exclusiva: $type';
  }

  @override
  String get insHowToPlay => 'COMO JOGAR';

  @override
  String get insObjective => 'OBJETIVO';

  @override
  String get insObjectiveBody =>
      'Coma para crescer. Uma parede ou o seu próprio corpo encerram a partida, e a cobra acelera quanto mais você aguenta.';

  @override
  String get insControls => 'CONTROLES';

  @override
  String get insSwipeUp => 'Deslize para Cima ↑';

  @override
  String get insSwipeUpDesc => 'Move a cobra para cima';

  @override
  String get insSwipeDown => 'Deslize para Baixo ↓';

  @override
  String get insSwipeDownDesc => 'Move a cobra para baixo';

  @override
  String get insSwipeLeft => 'Deslize para a Esquerda ←';

  @override
  String get insSwipeLeftDesc => 'Move a cobra para a esquerda';

  @override
  String get insSwipeRight => 'Deslize para a Direita →';

  @override
  String get insSwipeRightDesc => 'Move a cobra para a direita';

  @override
  String get insArrowKeys => 'Teclas de setas';

  @override
  String get insArrowKeysDesc => 'Mudar direção';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Mudar direção';

  @override
  String get insSpacebar => 'Barra de espaços';

  @override
  String get insSpacebarDesc => 'Pausar/Retomar o jogo';

  @override
  String get insFoodTypes => 'TIPOS DE COMIDA';

  @override
  String get insNormalFood => 'Comida Normal';

  @override
  String get insBonusFood => 'Comida Bônus';

  @override
  String get insSpecialFood => 'Comida Especial';

  @override
  String get insRules => 'REGRAS';

  @override
  String get insRule1 => 'Coma para crescer e pontuar.';

  @override
  String get insRule2 => 'A cobra acelera ao crescer e ao subir de nível.';

  @override
  String get insRule3 =>
      'Bater numa parede ou no próprio corpo encerra a partida.';

  @override
  String get insRule4 =>
      'Sem meia-volta: não dá para voltar por cima de si mesmo.';

  @override
  String get insRule5 =>
      'Bateu? REVIVER na tela final traz você de volta: assista a um anúncio curto ou pague com moedas antes do tempo acabar.';

  @override
  String get insProTips => 'DICAS PRO';

  @override
  String get insTip1 =>
      'No começo, fique perto das bordas e deixe o centro livre.';

  @override
  String get insTip2 => 'Pense duas curvas à frente, não uma.';

  @override
  String get insTip3 => 'Use Câmera Lenta para sair de lugares apertados.';

  @override
  String get insTip4 => 'Encadeie mordidas: um combo ×3 triplica cada comida.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Você recebeu $coins moedas e $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Você recebeu $coins moedas!';
  }

  @override
  String get dchWatchTo2x => 'ASSISTA PARA 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Dobrado! +$coins moedas de bônus!';
  }

  @override
  String get dchAllCompleteTitle => 'Todos os Desafios Completos!';

  @override
  String get dchBonusClaimed => 'Recompensa bônus resgatada';

  @override
  String get dchBonusPending => 'Bônus pendente — resgate qualquer desafio';

  @override
  String get dchCheckBack => 'Volte mais tarde para novos desafios diários!';

  @override
  String get dchAbout => 'Sobre os Desafios Diários';

  @override
  String get dchAbout1 => 'Novos desafios todo dia à meia-noite';

  @override
  String get dchAbout2 => 'Complete desafios para ganhar moedas';

  @override
  String get dchAbout3 => 'Ganhe XP para subir de nível no perfil';

  @override
  String get dchAbout4 => 'Complete os 3 para uma recompensa bônus!';

  @override
  String get dchAllBonusTitle => 'Bônus de Todos os Desafios';

  @override
  String get dchAllBonusDesc => 'Completou todos os desafios diários de hoje.';

  @override
  String get wqNoQuests => 'Nenhuma missão semanal ainda — volte na segunda';

  @override
  String get wqTitle => 'Missões Semanais';

  @override
  String get rvNotFound => 'Replay não encontrado';

  @override
  String get rvLoadFailed => 'Falha ao carregar o replay';

  @override
  String get rvLoadingTitle => 'Carregando Replay...';

  @override
  String get rvLoading => 'Carregando replay...';

  @override
  String get rvGoBack => 'Voltar';

  @override
  String get rvScore => 'Pontos';

  @override
  String get rvLevel => 'Nível';

  @override
  String get rvFrame => 'Quadro';

  @override
  String get rvTime => 'Tempo';

  @override
  String get rvNoFrameData => 'Sem dados de quadros';

  @override
  String get rvSpeedLabel => 'Velocidade: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Comeu comida $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Coletou power-up $type';
  }

  @override
  String get unEmpty => 'O nome de usuário não pode ficar vazio';

  @override
  String get unSetFailed => 'Falha ao definir o nome de usuário';

  @override
  String get unPickTitle => 'Escolha seu nome de usuário';

  @override
  String get unPickBody =>
      'É assim que você aparecerá no placar. Escolhemos um para você — mantenha ou troque.';

  @override
  String get unLabel => 'Nome de usuário';

  @override
  String get unSaving => 'SALVANDO...';

  @override
  String get unContinue => 'CONTINUAR';

  @override
  String get unChangeAnytime =>
      'Você pode mudar isso a qualquer momento nas Configurações.';

  @override
  String unMinLength(Object min) {
    return 'O nome de usuário deve ter pelo menos $min caracteres';
  }

  @override
  String unMaxLength(Object max) {
    return 'O nome de usuário deve ter no máximo $max caracteres';
  }

  @override
  String get unPattern =>
      'O nome de usuário deve começar com uma letra e conter apenas letras, números e sublinhados';

  @override
  String get unReserved =>
      'Este nome de usuário é reservado e não pode ser usado';

  @override
  String get unTaken => 'Este nome de usuário já está em uso';

  @override
  String get unUpdateFailed => 'Falha ao atualizar o nome de usuário';

  @override
  String pcVersionLine(Object version) {
    return 'Versão $version · revise e aceite para continuar';
  }

  @override
  String get pcTabPrivacy => 'Política de Privacidade';

  @override
  String get pcTabTerms => 'Termos de Uso';

  @override
  String get pcAgree =>
      'Li e concordo com a Política de Privacidade e os Termos de Uso atualizados';

  @override
  String get pcContinue => 'Continuar';

  @override
  String lgAvailableAt(Object url) {
    return 'Este documento está disponível em $url.';
  }

  @override
  String get lgUnavailable =>
      'Este documento está indisponível no momento. Tente novamente mais tarde.';

  @override
  String get auTitle => 'Cadastre-se para fazer compras';

  @override
  String get auBody =>
      'Contas de convidado podem jogar e salvar o progresso localmente, mas não podem comprar itens nem assinar. Vincule uma conta para desbloquear as compras — suas moedas, cosméticos e recordes atuais continuam vinculados.';

  @override
  String get auSignInTitle => 'Salve seu progresso';

  @override
  String get auSignInBody =>
      'Vincule uma conta para manter suas moedas, cosméticos e recordes e jogar em qualquer aparelho. Você não perde nada do que tem.';

  @override
  String get auApple => 'Continuar com a Apple';

  @override
  String get auAppleSub =>
      'Entre com seu Apple ID. Seu e-mail pode ficar privado.';

  @override
  String get auGoogle => 'Continuar com o Google';

  @override
  String get auGoogleSub => 'A opção mais rápida. Entre com sua conta Google.';

  @override
  String get auLinked => 'Conta vinculada. Agora você pode fazer compras.';

  @override
  String get auEmail => 'Criar uma Conta de E-mail';

  @override
  String get auEmailSub =>
      'Use qualquer e-mail e uma senha à sua escolha. Restaure em qualquer aparelho.';

  @override
  String get auNotNow => 'Agora não';

  @override
  String get auErrCredentialInUse =>
      'Essa credencial já está vinculada a outra conta. Tente entrar com ela.';

  @override
  String get auErrAlreadyLinked => 'Esta conta já está vinculada.';

  @override
  String get auErrRequiresRecentLogin =>
      'Por segurança, entre novamente antes de vincular.';

  @override
  String get auErrNetwork => 'Erro de rede. Verifique sua conexão.';

  @override
  String get auErrGeneric => 'Falha ao vincular. Tente novamente.';

  @override
  String get sroSettingUpTitle => 'Configurando sua conta…';

  @override
  String get sroSettingUpBody =>
      'Preparando tudo para sua primeira sessão. Isso só acontece uma vez.';

  @override
  String get sroLoadingTitle => 'Carregando seus dados anteriores…';

  @override
  String get sroLoadingBody =>
      'Buscando suas estatísticas, conquistas, moedas e desbloqueios na nuvem.';

  @override
  String get sroRestoringTitle => 'Restaurando seu progresso…';

  @override
  String get sroRestoringBody =>
      'Aplicando tudo neste aparelho. Não feche o app.';

  @override
  String get sroDoneTitle => 'Tudo pronto!';

  @override
  String get sroDoneBody => 'Seu progresso foi restaurado.';

  @override
  String get sroFailedTitle => 'Não foi possível restaurar seus dados';

  @override
  String get sroFailedBody =>
      'Não conseguimos acessar a nuvem agora. Verifique sua conexão e tente de novo. Você também pode continuar sem restaurar — tentaremos novamente na próxima vez que abrir o app.';

  @override
  String get sroTryAgain => 'Tentar Novamente';

  @override
  String get sroContinueAnyway => 'Continuar Mesmo Assim';

  @override
  String get ssiOfflinePending =>
      'Offline - As mudanças sincronizarão quando conectar';

  @override
  String get ssiSyncing => 'Sincronizando...';

  @override
  String get ssiAllSynced => 'Todos os dados sincronizados';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens falharam ao sincronizar',
      one: '1 item falhou ao sincronizar',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens aguardando sincronização',
      one: '1 item aguardando sincronização',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Carregando anúncio…';

  @override
  String get tbTimesUp => 'TEMPO ESGOTADO!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Continue · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Assistir anúncio — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Encerrar partida';

  @override
  String get dbTitle => 'Bônus Diário';

  @override
  String get dbClaimToday => 'Resgate sua recompensa diária!';

  @override
  String get dbComeBack => 'Volte amanhã!';

  @override
  String dbDayChip(Object day) {
    return 'D$day';
  }

  @override
  String get dbTodaysReward => 'Recompensa de Hoje';

  @override
  String get dbAlreadyClaimed => 'Já resgatado hoje';

  @override
  String get dbClaim => 'RESGATAR RECOMPENSA';

  @override
  String get dbClaim2x => 'RESGATAR 2× — VER ANÚNCIO';

  @override
  String get npPrimerTitle => 'Não perca nada!';

  @override
  String get npPrimerBody =>
      'Enviamos só algumas notificações por dia — o lembrete do desafio diário e eventos especiais.\n\nSem spam, prometemos. 🐍';

  @override
  String get npMaybeLater => 'Talvez depois';

  @override
  String get npAllSet => '🎉 Tudo pronto!';

  @override
  String get npTurnOn => 'Ativar';

  @override
  String get npSoftTitle => 'Quer ficar por dentro?';

  @override
  String get npSoftBody =>
      'Ative as notificações e lembraremos você dos desafios diários e sequências — além das novidades grandes, como sorteios de Premium GRÁTIS e eventos especiais.\n\nSó algumas por dia, sem spam. 🐍';

  @override
  String get npNotNow => 'Agora não';

  @override
  String get npEnable => 'Ativar notificações';

  @override
  String get aroUnlocked => 'CONQUISTA DESBLOQUEADA';

  @override
  String get aroTapToContinue => 'Toque para continuar';

  @override
  String get aroSkip => 'PULAR';

  @override
  String aroSkipCount(Object count) {
    return 'PULAR ($count)';
  }

  @override
  String get luLevelUp => 'SUBIU DE NÍVEL!';

  @override
  String luReached(Object level) {
    return 'Você alcançou o Nível $level';
  }

  @override
  String get luNice => 'BOA';

  @override
  String get cfTapContinue => 'Toque em qualquer lugar para continuar';

  @override
  String get cfTapSkip => 'Toque em qualquer lugar para pular';

  @override
  String get xgTitle => 'Sair do Jogo?';

  @override
  String get xgBody =>
      'Tem certeza de que quer sair? Seu progresso atual será perdido.';

  @override
  String get xgExit => 'Sair';

  @override
  String get rgTitle => 'Reiniciar o Jogo?';

  @override
  String get rgBody =>
      'Tem certeza de que quer recomeçar? A partida atual será perdida.';

  @override
  String get rgRestart => 'Reiniciar';

  @override
  String get ccTitle => 'Como você quer jogar?';

  @override
  String get ccBody =>
      'Escolha um — você pode mudar a qualquer momento em Configurações → Controles.';

  @override
  String get ccSwipe => 'Gestos de Deslize';

  @override
  String get ccSwipeSub => 'Deslize em qualquer lugar do tabuleiro para virar.';

  @override
  String get ccDpad => 'Controles D-Pad';

  @override
  String get ccDpadSub => 'Botões direcionais na tela.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins moedas adicionadas à sua carteira!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Assistir um anúncio — +$coins moedas';
  }

  @override
  String get rcNoAd => 'Nenhum anúncio disponível agora';

  @override
  String get raOptIn => 'Participe — assista para ganhar';

  @override
  String get compassSemantics => 'Indicador de direção do deslize';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Bônus diário dobrado — +$coins moedas de bônus!';
  }

  @override
  String get nsNewNotification => 'Você tem uma nova notificação';

  @override
  String get nsAchievementUnlocked => '🏆 Conquista Desbloqueada!';

  @override
  String get nsDailyReminderTitle => '🐍 Hora de jogar Snake Classic!';

  @override
  String get nsDailyReminderBody =>
      'Complete seu desafio diário e suba no placar!';

  @override
  String get mpErrMatchmaking => 'Falha na busca de partida. Tente novamente.';

  @override
  String get mpErrCreateFailed => 'Falha ao criar o jogo';

  @override
  String get mpErrJoinFailed =>
      'Falha ao entrar no jogo. Ele pode estar cheio ou não existir.';

  @override
  String get mpErrReadyFailed => 'Falha ao atualizar o status de pronto';

  @override
  String get mpErrStartFailed => 'Falha ao iniciar o jogo';

  @override
  String get mpErrStartTimeout =>
      'Tempo esgotado ao iniciar o jogo. Tente novamente.';

  @override
  String get mpErrReconnectFailed => 'Não foi possível reconectar à partida.';

  @override
  String get mpErrConnectionLost =>
      'Conexão perdida — não foi possível retomar a partida.';

  @override
  String get mpErrMatchEndedAway =>
      'A partida terminou enquanto você estava fora.';

  @override
  String get mpErrWaitingReady =>
      'Aguardando todos os jogadores ficarem prontos';

  @override
  String get mpErrOnlyHost => 'Só o anfitrião pode iniciar o jogo';

  @override
  String get mpErrSessionExpired =>
      'Sessão de jogo expirada. Crie um novo jogo';

  @override
  String get mpErrAlreadyStarted => 'Este jogo já começou';

  @override
  String get mpErrNeedTwoPlayers =>
      'Partidas precisam de exatamente 2 jogadores';

  @override
  String get mpErrSignIn => 'Entre na sua conta para jogar multijogador';

  @override
  String get mpErrReconnectExpired => 'Tempo de reconexão expirado';

  @override
  String get mpErrCheckInternet => 'Conexão perdida. Verifique sua internet';

  @override
  String get mpErrUnableJoin =>
      'Não foi possível entrar na sala. Tente novamente';

  @override
  String get mpErrGeneric => 'Algo deu errado. Tente novamente';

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
    return '$count para resgatar';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins moedas, +$xp XP de passe';
  }

  @override
  String get insPoints10 => '10 pontos';

  @override
  String get insPoints25 => '25 pontos';

  @override
  String get insPoints50 => '50 pontos';

  @override
  String get unRules =>
      '• 3-20 caracteres\n• Deve começar com uma letra\n• Apenas letras, números e sublinhados';

  @override
  String get dcTitleScoreEasy => 'Pontuação Iniciante';

  @override
  String get dcTitleScoreMedium => 'Jogador Habilidoso';

  @override
  String get dcTitleScoreHard => 'Mestre dos Pontos';

  @override
  String get dcTitleFoodEasy => 'Cobra Faminta';

  @override
  String get dcTitleFoodMedium => 'Modo Banquete';

  @override
  String get dcTitleFoodHard => 'Insaciável';

  @override
  String get dcTitleSurvivalEasy => 'Sobrevivente';

  @override
  String get dcTitleSurvivalMedium => 'Resistência';

  @override
  String get dcTitleSurvivalHard => 'Imortal';

  @override
  String get dcTitleGamesEasy => 'Jogador Casual';

  @override
  String get dcTitleGamesMedium => 'Dedicado';

  @override
  String get dcTitleGamesHard => 'Viciado em Cobra';

  @override
  String get dcTitleModeEasy => 'Amante do Clássico';

  @override
  String get dcTitleModeMedium => 'Mestre Zen';

  @override
  String get dcTitleModeHard => 'Demônio da Velocidade';

  @override
  String dcDescScore(Object target) {
    return 'Marque pelo menos $target pontos em uma única partida';
  }

  @override
  String dcDescFood(Object target) {
    return 'Coma $target comidas hoje';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Sobreviva $target segundos em uma única partida';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Jogue $target partidas hoje',
      one: 'Jogue 1 partida hoje',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'adicionadas às suas moedas · continue jogando';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Jogue $target partidas no $mode',
      one: 'Jogue 1 partida no $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Aquecimento Semanal';

  @override
  String get wqTitleScoreMedium => 'Reflexos Afiados';

  @override
  String get wqTitleScoreHard => 'Campeão de Pontos';

  @override
  String get wqTitleFoodEasy => 'Lanchinho Semanal';

  @override
  String get wqTitleFoodMedium => 'Voraz';

  @override
  String get wqTitleFoodHard => 'Sem Fundo';

  @override
  String get wqTitleGamesEasy => 'Cinco por Semana';

  @override
  String get wqTitleGamesMedium => 'Rotina Criada';

  @override
  String get wqTitleGamesHard => 'Maratonista';

  @override
  String get wqTitleSurvivalEasy => 'Rastejo de Dois Minutos';

  @override
  String get wqTitleSurvivalMedium => 'Rastejo de Cinco Minutos';

  @override
  String get wqTitleSurvivalHard => 'Rastejo de Dez Minutos';

  @override
  String get wqTitleTournament => 'Frequentador de Torneios';

  @override
  String get wqTitleDailyEasy => 'Cumpridor Diário';

  @override
  String get wqTitleDailyMedium => 'Mestre do Diário';

  @override
  String wqDescScore(Object target) {
    return 'Marque $target em uma única partida';
  }

  @override
  String wqDescFood(Object target) {
    return 'Coma $target comidas esta semana';
  }

  @override
  String wqDescGames(Object target) {
    return 'Jogue $target partidas esta semana';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Sobreviva ${target}s em uma única partida';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Jogue $target partidas de torneio',
      one: 'Jogue 1 partida de torneio',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Complete $target desafios diários esta semana';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Desafio Diário - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Campeonato Semanal - Semana $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Grande Prêmio Mensal - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Dispute a maior pontuação no desafio de 24 horas de hoje! Os melhores ganham moedas e glória.';

  @override
  String get tnDescWeekly =>
      'O confronto semanal definitivo! Enfrente os melhores jogadores por recompensas gigantes.';

  @override
  String get tnDescMonthly =>
      'O maior torneio do mês! Prove que você é o verdadeiro mestre do Snake.';

  @override
  String tnRewardRank(Object rank) {
    return 'Posição $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Recompensa em moedas para a posição $rank';
  }

  @override
  String get achTitleScore1500 => 'Embalo';

  @override
  String get achDescScore1500 => 'Marque 1.500 pontos em uma única partida';

  @override
  String get achTitleScore3000 => 'Em Chamas';

  @override
  String get achDescScore3000 => 'Marque 3.000 pontos em uma única partida';

  @override
  String get achTitleScore7500 => 'Implacável';

  @override
  String get achDescScore7500 => 'Marque 7.500 pontos em uma única partida';

  @override
  String get achTitleScore15000 => 'Caçador Supremo';

  @override
  String get achDescScore15000 => 'Marque 15.000 pontos em uma única partida';

  @override
  String get achTitleScore35000 => 'Mente de Máquina';

  @override
  String get achDescScore35000 => 'Marque 35.000 pontos em uma única partida';

  @override
  String get achTitleScore75000 => 'Além do Mortal';

  @override
  String get achDescScore75000 => 'Marque 75.000 pontos em uma única partida';

  @override
  String get achTitleScore250000 => 'Um Quarto de Milhão';

  @override
  String get achDescScore250000 => 'Marque 250.000 pontos em uma única partida';

  @override
  String get achTitleBeyondTime => 'Além do Tempo';

  @override
  String get achDescBeyondTime => 'Sobreviva 45 minutos em uma única partida';

  @override
  String get achTitleHourbound => 'Hora Cheia';

  @override
  String get achDescHourbound =>
      'Sobreviva uma hora inteira em uma única partida';

  @override
  String get achTitleSnakeDevotee => 'Devoto da Cobra';

  @override
  String get achDescSnakeDevotee => 'Jogue 2.500 partidas';

  @override
  String get achTitleTenThousandClub => 'Clube dos Dez Mil';

  @override
  String get achDescTenThousandClub => 'Jogue 10.000 partidas';

  @override
  String get achTitleZenVeteran => 'Veterano Zen';

  @override
  String get achDescZenVeteran => 'Termine 100 partidas Zen';

  @override
  String get achTitleSpeedVeteran => 'Veterano da Velocidade';

  @override
  String get achDescSpeedVeteran =>
      'Termine 100 partidas de Desafio de Velocidade';

  @override
  String get achTitleMultifoodVeteran => 'Veterano do MultiComida';

  @override
  String get achDescMultifoodVeteran => 'Termine 100 partidas de MultiComida';

  @override
  String get achTitleTimeattackVeteran => 'Veterano do Contra o Tempo';

  @override
  String get achDescTimeattackVeteran =>
      'Termine 100 partidas de Contra o Tempo';

  @override
  String get achTitleSurvivalVeteran => 'Veterano da Sobrevivência';

  @override
  String get achDescSurvivalVeteran => 'Termine 100 partidas de Sobrevivência';

  @override
  String get achTitlePumInitiate => 'Iniciado na Loucura';

  @override
  String get achDescPumInitiate =>
      'Termine 10 partidas de Loucura de Power-ups';

  @override
  String get achTitlePumVeteran => 'Veterano da Loucura';

  @override
  String get achDescPumVeteran =>
      'Termine 100 partidas de Loucura de Power-ups';

  @override
  String get achTitlePerfectInitiate => 'Purista';

  @override
  String get achDescPerfectInitiate =>
      'Termine 10 partidas de Partida Perfeita';

  @override
  String get achTitlePerfectVeteran => 'Disciplina';

  @override
  String get achDescPerfectVeteran =>
      'Termine 100 partidas de Partida Perfeita';

  @override
  String get achTitleZen10000 => 'Transbordo Zen';

  @override
  String get achDescZen10000 => 'Marque 10.000 no modo Zen';

  @override
  String get achTitleSpeed5000 => 'Borrão';

  @override
  String get achDescSpeed5000 => 'Marque 5.000 no Desafio de Velocidade';

  @override
  String get achTitleMultifood10000 => 'Bufê Sem Fim';

  @override
  String get achDescMultifood10000 => 'Marque 10.000 no MultiComida';

  @override
  String get achTitleTimeattack5000 => 'Corrida Contra o Relógio';

  @override
  String get achDescTimeattack5000 => 'Marque 5.000 no Contra o Tempo';

  @override
  String get achTitlePum2000 => 'Energizado';

  @override
  String get achDescPum2000 => 'Marque 2.000 na Loucura de Power-ups';

  @override
  String get achTitlePerfect1000 => 'Corrida Impecável';

  @override
  String get achDescPerfect1000 => 'Marque 1.000 no modo Partida Perfeita';

  @override
  String get achTitleComboSingularity => 'Singularidade de Combos';

  @override
  String get achDescComboSingularity =>
      'Faça um combo de 200x em uma única partida';

  @override
  String get achTitleWorldSerpent => 'Serpente do Mundo';

  @override
  String get achDescWorldSerpent => 'Cresça a cobra até o comprimento 750';

  @override
  String get achTitleLightspeed => 'Velocidade da Luz';

  @override
  String get achDescLightspeed =>
      'Alcance o nível 30 da partida em um único jogo';

  @override
  String get achTitlePowerOverwhelming => 'Poder Avassalador';

  @override
  String get achDescPowerOverwhelming => 'Colete 5.000 power-ups no total';

  @override
  String get achTitleGreedIsGood => 'A Ganância É Boa';

  @override
  String get achDescGreedIsGood =>
      'Colete 25 power-ups de Multiplicador de Pontos';

  @override
  String get achTitleTimeBender => 'Dobrador do Tempo';

  @override
  String get achDescTimeBender => 'Colete 25 power-ups de Câmera Lenta';

  @override
  String get achTitleGastronome => 'Gastrônomo';

  @override
  String get achDescGastronome => 'Coma 100.000 comidas no total';

  @override
  String get achTitleLivingLegend => 'Lenda Viva';

  @override
  String get achDescLivingLegend => 'Acumule 50.000.000 de pontos no total';

  @override
  String get achTitlePerpetualMotion => 'Movimento Perpétuo';

  @override
  String get achDescPerpetualMotion => 'Sequência de 50 partidas (30s+ cada)';

  @override
  String get achTitleImmaculate => 'Imaculado';

  @override
  String get achDescImmaculate => 'Complete 100 partidas perfeitas';

  @override
  String get achTitleFortnightFaithful => 'Fiel por Quinze Dias';

  @override
  String get achDescFortnightFaithful => 'Jogue em 14 dias consecutivos';

  @override
  String get achTitleSteadySnake => 'Cobra Constante';

  @override
  String get achDescSteadySnake => 'Sobreviva 30+ segundos em 100 partidas';

  @override
  String get achTitleMarathonMonth => 'Espírito de Maratona';

  @override
  String get achDescMarathonMonth => 'Sobreviva 30+ segundos em 1.000 partidas';

  @override
  String get achTitleLunchtimeLegend => 'Lenda do Almoço';

  @override
  String get achDescLunchtimeLegend =>
      'Termine uma partida entre meio-dia e 14h';

  @override
  String get achTitleVersusFirstWin => 'Rival abalado';

  @override
  String get achDescVersusFirstWin => 'Vença sua primeira partida de Versus';

  @override
  String get achTitleVersusWins10 => 'Duelista frequente';

  @override
  String get achDescVersusWins10 => 'Vença 10 partidas de Versus';

  @override
  String get achTitleVersusWins50 => 'Campeão da arena';

  @override
  String get achDescVersusWins50 => 'Vença 50 partidas de Versus';

  @override
  String get achTitleVersusHouse5 => 'Hóspede da casa';

  @override
  String get achDescVersusHouse5 => 'Vença a cobra da casa 5 vezes';

  @override
  String get achTitleVersusBeatExpert => 'Regras da casa';

  @override
  String get achDescVersusBeatExpert => 'Vença a cobra da casa com força total';

  @override
  String get achTitleVersusHumanWin => 'Adversário à altura';

  @override
  String get achDescVersusHumanWin => 'Vença um jogador real no Versus';

  @override
  String get achTitleVersusBlowout => 'Goleada';

  @override
  String get achDescVersusBlowout =>
      'Vença uma partida de Versus por 50 pontos ou mais';

  @override
  String get achTitleCloseCall => 'Por um triz';

  @override
  String get achDescCloseCall => 'Escape de uma batida no último instante';

  @override
  String get achTitleCloseCall25 => 'Reflexos de gato';

  @override
  String get achDescCloseCall25 => 'Escape de 25 batidas no último instante';

  @override
  String get achTitleCloseCall100 => 'Sete vidas';

  @override
  String get achDescCloseCall100 => 'Escape de 100 batidas no último instante';

  @override
  String get achTitleDoubleEscape => 'Fuga dupla';

  @override
  String get achDescDoubleEscape =>
      'Escape de 2 batidas no último instante em uma partida';

  @override
  String get achTitleThemeCollector3 => 'Decorador';

  @override
  String get achDescThemeCollector3 => 'Tenha 3 temas premium';

  @override
  String get achTitleThemeCollector6 => 'Dono de galeria';

  @override
  String get achDescThemeCollector6 => 'Tenha 6 temas premium';

  @override
  String get achTitleDressedUp => 'Bem-vestido';

  @override
  String get achDescDressedUp =>
      'Termine uma partida usando uma skin e um rastro';

  @override
  String get achTitleSeasonalStyle => 'Estilo da estação';

  @override
  String get achDescSeasonalStyle =>
      'Termine uma partida com um tema por tempo limitado';

  @override
  String get achTitleSeasonTier10 => 'Escalador da temporada';

  @override
  String get achDescSeasonTier10 => 'Alcance o nível 10 da Temporada';

  @override
  String get achTitleSeasonTier30 => 'Topo da temporada';

  @override
  String get achDescSeasonTier30 => 'Alcance o nível 30 da Temporada';

  @override
  String get achTitleQuestSweep => 'Gabaritou';

  @override
  String get achDescQuestSweep =>
      'Complete todas as missões semanais em uma semana';

  @override
  String get achTitleChristmasRun => 'Dia de neve';

  @override
  String get achDescChristmasRun => 'Termine uma partida no dia de Natal';

  @override
  String get achTitleNewYearRun => 'Recomeço';

  @override
  String get achDescNewYearRun => 'Termine uma partida no dia de Ano-Novo';

  @override
  String get legalNoticePrefix => 'Ao jogar, você concorda com nossos ';

  @override
  String get legalNoticeAnd => ' e ';

  @override
  String get dayOneReminderTitle => 'Sua cobra sente sua falta 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Seu recorde é $score. Acha que consegue superar?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Uma partida rápida? Seu primeiro recorde te espera.';

  @override
  String get rvAteFoodUnknown => '🍎 Comeu comida';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Pegou um power-up';

  @override
  String get boardTall => 'Alto';

  @override
  String get boardTallDesc =>
      'Preenche a tela do celular — mais espaço para correr';

  @override
  String get boardTallPlus => 'Alto Plus';

  @override
  String get boardTallPlusDesc => 'Uma arena maior no formato do celular';

  @override
  String get mpErrReadyTimeout =>
      'Sua partida não começou: nem todos estavam prontos. Toque em Buscar partida para tentar de novo.';

  @override
  String get mpErrHostDidNotStart =>
      'O anfitrião nunca iniciou a partida. Toque em Buscar partida para tentar de novo.';

  @override
  String get mpErrNoResult =>
      'A partida terminou, mas o resultado não chegou a este dispositivo.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Confirmação · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'Aguardando seu adversário ficar pronto…';

  @override
  String get gameDirectionalPad => 'Botão direcional';

  @override
  String get gamePauseGame => 'Pausar jogo';

  @override
  String get gameResumeGame => 'Retomar jogo';

  @override
  String get gameLeaveMatch => 'Sair da partida';

  @override
  String get gameSteerUp => 'Virar para cima';

  @override
  String get gameSteerDown => 'Virar para baixo';

  @override
  String get gameSteerLeft => 'Virar à esquerda';

  @override
  String get gameSteerRight => 'Virar à direita';

  @override
  String get mpTurnBlocked => 'Bloqueado';

  @override
  String get insHudPause => 'Botão de pausa';

  @override
  String get insHudPauseDesc =>
      'Pausar ou retomar — canto superior direito do jogo';

  @override
  String get insDpad => 'Botão direcional no ecrã';

  @override
  String get insDpadDesc => 'Quatro botões de seta, um por direção';

  @override
  String get insControlsNote =>
      'Escolha seus controles e o tamanho deles em Configurações → Controles, ou no menu de pausa durante a partida.';

  @override
  String get insVersus => 'Versus';

  @override
  String get insVersusOnline => '1v1 online';

  @override
  String get insVersusOnlineDesc =>
      'Regras clássicas, duas cobras, um tabuleiro, em tempo real';

  @override
  String get insVersusQuick => 'Partida rápida';

  @override
  String get insVersusQuickDesc => 'Encontra-te um adversário automaticamente';

  @override
  String get insVersusRoom => 'Sala privada';

  @override
  String get insVersusRoomDesc =>
      'Cria uma sala e partilha o código, ou entra na de um amigo';

  @override
  String get homeVersusCta => 'VERSUS';

  @override
  String get homeVersusSubtitle =>
      '1v1 Clássico · Partida rápida ou convida um amigo';

  @override
  String get hwVersusTitle => 'Joga contra alguém';

  @override
  String get hwVersusMsg =>
      'Versus é 1v1 Clássico online. A partida rápida encontra-te um adversário, ou cria uma sala privada e convida um amigo.';

  @override
  String get hwHelpTitle => 'Mais alguma coisa?';

  @override
  String get hwHelpMsg =>
      'Definições, e também conquistas, replays, torneios, amigos e regras: tudo atrás desta engrenagem.';

  @override
  String get insOnPhone => 'Neste dispositivo';

  @override
  String get insOnKeyboard => 'Com teclado';

  @override
  String get insSwipe => 'Deslizar';

  @override
  String get insSwipeDesc =>
      'Deslize em qualquer lugar da tela: cima, baixo, esquerda ou direita';

  @override
  String get insFoodNote =>
      'A comida aparece ao acaso. Quanto mais rara, mais vale.';

  @override
  String get insGoldenApple => 'Maçã dourada';

  @override
  String get insGoldenAppleDesc => '100 pontos · some em segundos';

  @override
  String get insDietBerry => 'Fruta leve';

  @override
  String get insDietBerryDesc => '5 pontos · te encurta em 3';

  @override
  String get rvAteGoldenApple => '✨ Maçã dourada!';

  @override
  String get rvAteDietBerry => '🫐 Fruta leve: 3 mais curto';

  @override
  String get insCombos => 'COMBOS';

  @override
  String get insCombosBody =>
      'Continue comendo para montar um combo: 5 seguidas valem ×1,5, 10 ×2, 20 ×3. Seis segundos sem comer zeram o combo (nunca no Modo Zen).';

  @override
  String get insPowerUps => 'POWER-UPS';

  @override
  String get insPowerUpsBody =>
      'De vez em quando aparece um no tabuleiro. Passe por cima e ele age na hora.';

  @override
  String get insModes => 'MODOS DE JOGO';

  @override
  String get insModesNote =>
      'Todos grátis. Troque de modo com ◀ ▶ na tela inicial.';

  @override
  String get settingsSectionYourGame => 'O TEU JOGO';

  @override
  String get settingsStatisticsSubtitle =>
      'Todas as partidas que jogaste, somadas';

  @override
  String get settingsReplaysSubtitle => 'Revê as partidas guardadas';

  @override
  String get updateAvailableTitle => 'Atualização disponível';

  @override
  String updateAvailableBody(String version) {
    return 'O Snake Classic $version está na App Store. Atualize para ter os recursos e correções mais recentes.';
  }

  @override
  String get updateRequiredTitle => 'Atualização necessária';

  @override
  String get updateRequiredBody =>
      'Esta versão do Snake Classic não é mais compatível. Atualize pela App Store para continuar jogando.';

  @override
  String get updateActionUpdate => 'Atualizar';

  @override
  String get updateActionLater => 'Depois';

  @override
  String get updateOpenStoreFailed => 'Não foi possível abrir a App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Esta versão do Snake Classic não é mais compatível. Atualize pelo Google Play para continuar jogando.';

  @override
  String get updateOpenPlayFailed => 'Não foi possível abrir o Google Play';

  @override
  String get lbHomeHint => 'GUIE ATÉ UM BLOCO. OU TOQUE. SEM JULGAMENTOS.';

  @override
  String get lbDailyAllFed => 'BARRIGA CHEIA. VOLTE AMANHÃ.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'MODO $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'SEU RECORDE';

  @override
  String get lbPlay => 'JOGAR';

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
    return 'DIÁRIO $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'reinicia em $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'TEMPORADA';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'faltam $days dias',
      one: 'falta 1 dia',
    );
    return 'Nível $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'RANKING';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · subindo';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Melhor partida: $score';
  }

  @override
  String get lbHomeStore => 'LOJA';

  @override
  String get lbHomeStoreSub => 'Skins, temas, rastros';

  @override
  String get lbHomeProfile => 'PERFIL';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'DICA';

  @override
  String get lbTip1 => 'A parede não se mexe. Você, sim.';

  @override
  String get lbTip2 => 'Combos somem após 6 segundos. Continue mastigando.';

  @override
  String get lbTip3 => 'O modo Zen não tem paredes. Mas ainda tem você.';

  @override
  String get lbTip4 => 'Partidas no Fácil ficam fora do ranking. Sem vergonha.';

  @override
  String get lbTip5 =>
      'Comida bônus vale 25. A especial, 50. A ganância é grátis.';

  @override
  String get lbTip6 => 'Deslize cedo. A cobra não faz nada de repente.';

  @override
  String get lbTip7 =>
      'Jogo Perfeito: nunca passe pela mesma célula duas vezes. Boa sorte.';

  @override
  String get lbTip8 => 'Jogadores Pro revivem grátis. Só pra constar.';

  @override
  String lbSplashStatus(String pct) {
    return 'ESQUENTANDO AS MAÇÃS… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · NENHUMA COBRA SE FERIU';
  }

  @override
  String get lbSetupTitle => 'PREPARAR';

  @override
  String get lbSetupSubtitle =>
      'Escolha seu veneno. Todo modo é grátis. Pra sempre.';

  @override
  String get lbSetupMode => 'MODO';

  @override
  String lbSetupModesAside(String count) {
    return '$count MODOS · 0 BLOQUEIOS';
  }

  @override
  String get lbSetupBoard => 'TABULEIRO';

  @override
  String get lbSetupDifficulty => 'DIFICULDADE';

  @override
  String get lbSetupLoadout => 'EQUIPAMENTO';

  @override
  String get lbSetupGet => 'OBTER';

  @override
  String get lbBoardTall => 'ALTO';

  @override
  String get lbModeLineClassic => 'Paredes mordem.';

  @override
  String get lbModeLineZen => 'Sem paredes. Só vibe.';

  @override
  String get lbModeLineSpeed => 'Rápido. Depois, mais rápido.';

  @override
  String get lbModeLineMultiFood => 'O bufê está aberto.';

  @override
  String get lbModeLineSurvival => '3 vidas. Gaste bem.';

  @override
  String get lbModeLineTimeAttack => '3 minutos. Coma tudo.';

  @override
  String get lbModeLinePowerUp => 'Power-ups. Muitos.';

  @override
  String get lbModeLinePerfect => 'Nunca pise duas vezes.';

  @override
  String get lbDiffEasyLine => 'treino · sem ranking';

  @override
  String get lbDiffNormalLine => 'o ritmo clássico';

  @override
  String get lbDiffHardLine => 'pros exibidos';

  @override
  String lbComboWarm(String mult) {
    return '×$mult MORNO';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult QUENTE · CONTINUE COMENDO';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult PEGANDO FOGO';
  }

  @override
  String get lbComboDecay => 'COMA ALGO. AGORA.';

  @override
  String get lbComboBroken => 'combo perdido. acontece.';

  @override
  String lbLevelUp(String level) {
    return 'NV $level · MAIS RÁPIDO AGORA';
  }

  @override
  String lbLevelShort(String level) {
    return 'NV $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'INVENCÍVEL · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'paredes viraram sugestão';

  @override
  String lbPowerSpeed(String secs) {
    return 'VELOCIDADE · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'segura firme';

  @override
  String lbPowerSlow(String secs) {
    return 'CÂMERA LENTA · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'aproveite';

  @override
  String lbPowerScore(String secs) {
    return '2× PONTOS · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'ÍMÃ · ${secs}s';
  }

  @override
  String get lbRewindReady => 'VOLTAR PRONTO';

  @override
  String perkLevelReached(int level) {
    return 'Nível $level alcançado';
  }

  @override
  String get perkPickTitle => 'ESCOLHA UM';

  @override
  String get perkShield => 'Segundo fôlego';

  @override
  String get perkShieldDesc => 'Sua próxima batida volta 2 segundos no tempo';

  @override
  String get perkSlow => 'Desacelerar';

  @override
  String get perkSlowDesc => 'Câmera lenta por 20 segundos';

  @override
  String get perkDouble => 'Pontos em dobro';

  @override
  String get perkDoubleDesc => 'Pontos ×2 por 20 segundos';

  @override
  String get perkMagnetDesc =>
      'Puxa a comida próxima para a sua boca por 20 segundos';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name ACABANDO · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 SEGUNDOS. PÂNICO COM MODERAÇÃO.';

  @override
  String lbLifeLost(String left) {
    return '1 VIDA A MENOS · RESTAM $left';
  }

  @override
  String lbHudLen(String len) {
    return 'TAM $len';
  }

  @override
  String get lbScoreLabel => 'PONTOS';

  @override
  String get lbTurnLeft => 'ESQUERDA';

  @override
  String get lbTurnRight => 'DIREITA';

  @override
  String get lbSwipeToSteer => 'DESLIZE PARA GUIAR';

  @override
  String get lbPauseTitle => 'PAUSADO';

  @override
  String get lbPauseLine => 'A maçã vai esperar. Provavelmente.';

  @override
  String get lbResume => 'CONTINUAR';

  @override
  String get lbResumeSub => '3 · 2 · 1, E VAI';

  @override
  String get lbRestart => 'REINICIAR';

  @override
  String get lbRestartSub => 'mesmo modo';

  @override
  String get lbPauseSettings => 'AJUSTES';

  @override
  String get lbPauseSettingsSub => 'controles · som';

  @override
  String get lbQuit => 'SAIR PRO MENU';

  @override
  String get lbQuitSub => 'a partida acaba aqui';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'ATÉ AGORA · $score PTS · TAM $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'POF!';

  @override
  String lbCrashWall1(String len) {
    return 'Você beijou a parede com tamanho $len.';
  }

  @override
  String get lbCrashWall2 => 'A parede chegou primeiro.';

  @override
  String get lbCrashWall3 => 'Paredes: invictas desde sempre.';

  @override
  String get lbCrashWallScore => 'A PAREDE: 1 · VOCÊ: 0';

  @override
  String get lbCrashSelfTitle => 'AI.';

  @override
  String get lbCrashSelf1 => 'Você se mordeu. Por quê?';

  @override
  String get lbCrashSelf2 => 'Rabo: delicioso, pelo visto.';

  @override
  String get lbCrashSelf3 => 'Autolanche detectado.';

  @override
  String get lbCrashTimeTitle => 'TEMPO!';

  @override
  String get lbCrashTime1 => 'Acabou o tempo. As maçãs escaparam.';

  @override
  String lbCrashTime2(String food) {
    return 'Três minutos, $food maçãs. Respeito.';
  }

  @override
  String get lbCrashStepTitle => 'PISOU.';

  @override
  String get lbCrashStep1 =>
      'Você passou pelo próprio caminho. O Jogo Perfeito não perdoa.';

  @override
  String get lbCrashQuitTitle => 'DESISTIU.';

  @override
  String get lbCrashQuit1 => 'Partida encerrada por você. Não vimos nada.';

  @override
  String get lbCrashGeneric => 'Fim de jogo.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'SEGUNDA CHANCE?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Mantenha o tamanho $len e os $score pontos.';
  }

  @override
  String get lbReviveWatch => 'VER ANÚNCIO · GRÁTIS';

  @override
  String lbRevivePay(String cost) {
    return 'PAGAR $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'você tem $coins';
  }

  @override
  String get lbReviveDecline => 'NÃO, MOSTRA MEUS PONTOS';

  @override
  String get lbRevivePro => 'REVIVER · GRÁTIS COM PRO';

  @override
  String get lbReviveProHint => 'Jogadores Pro revivem grátis. Só pra constar.';

  @override
  String get lbGoBest => 'RECORDE';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'quase. (só que não.)';

  @override
  String get lbGoNewBest => 'NOVO RECORDE!';

  @override
  String get lbGoNewBestLine => 'Emoldura essa.';

  @override
  String lbGoRun(String run) {
    return 'PARTIDA $run';
  }

  @override
  String get lbGoChartTitle => 'SUA PARTIDA, DESENROLADA';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food COMIDAS · PICO ×$combo';
  }

  @override
  String get lbGoChartCaption =>
      '1 COLUNA = 1 COMIDA · MAIS ALTA = MAIS GOSTOSA';

  @override
  String get lbGoNoBites =>
      'Nada de comida nesta partida. O gráfico começa na primeira mordida.';

  @override
  String get lbAgain => 'DE NOVO';

  @override
  String get lbGoContinue => 'CONTINUAR';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ ou anúncio · mantém tam $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'grátis com Pro · mantém tam $len';
  }

  @override
  String get lbGoRevive => 'REVIVER';

  @override
  String get lbGoReviveWatchAd => 'VER ANÚNCIO';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'ou $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'GRÁTIS · PRO';

  @override
  String get lbGoReviveTimedOut => 'TEMPO ESGOTADO';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ GANHAS';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready diários prontos · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim =>
      'nada para resgatar ainda · continue jogando';

  @override
  String get lbClaim => 'RESGATAR';

  @override
  String get lbGoDoubleCoins => '2× MOEDAS · ANÚNCIO';

  @override
  String get lbGoWatchReplay => 'VER REPLAY';

  @override
  String get lbHome => 'INÍCIO';

  @override
  String get lbDailyTitle => 'DIÁRIO';

  @override
  String get lbDailySubtitle => 'Três lanchinhos por dia. Ordens médicas.';

  @override
  String lbDailyProgress(String done, String total) {
    return '$done DE $total FEITOS';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'sequência: $days dias',
      one: 'sequência: 1 dia',
    );
    return '$_temp0 · reinicia em $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'reinicia em $time';
  }

  @override
  String get lbClaimAll => 'RESGATAR TUDO';

  @override
  String get lbClaimAllDouble => 'RESGATAR TUDO ×2';

  @override
  String get lbClaimAllDoubleLine => 'um anúncio curto, prêmio em dobro';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'MISSÕES SEMANAIS · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'o prêmio grande cai no domingo';

  @override
  String get lbWeeklyTitle => 'SEMANAL';

  @override
  String get lbWeeklySubtitle => 'Lanches maiores. Sete dias para terminar.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'JOGAR $mode';
  }

  @override
  String get lbTrophiesTitle => 'TROFÉUS';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked de $total. Os outros $locked estão te julgando.';
  }

  @override
  String get lbFilterAll => 'TODOS';

  @override
  String lbFilterUnlocked(String count) {
    return 'LIBERADOS $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'BLOQUEADOS $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% COMPLETO · $claimed RESGATADOS · $waiting ESPERANDO';
  }

  @override
  String get lbClaimed => 'RESGATADO';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'TEMPORADA';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'faltam $days dias',
      one: 'falta 1 dia',
    );
    return '$season · $_temp0. Faça valer.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · temporada encerrada. Vem outra por aí.';
  }

  @override
  String get lbTier => 'NÍVEL';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'TRILHA PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP PARA O NÍVEL $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'PRÓXIMO · NÍVEL $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Faltam $n níveis. Coma mais rápido.',
      one: 'Falta 1 nível. Coma mais rápido.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n NÍVEIS',
      one: '1 NÍVEL',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · VER ANÚNCIO';
  }

  @override
  String get lbYouAreHere => 'VOCÊ ESTÁ AQUI';

  @override
  String get lbFree => 'GRÁTIS';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'RANKING';

  @override
  String get lbRanksSubtitle => 'Pela sua melhor partida. Sem pressão.';

  @override
  String get lbTabGlobal => 'GLOBAL';

  @override
  String get lbTabWeekly => 'SEMANAL';

  @override
  String get lbTabFriends => 'AMIGOS';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · VOCÊ · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'VOCÊ · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$gap atrás de $leader. Coma com mais vontade.';
  }

  @override
  String get lbRanksLeader => 'Você é o #1. Todo mundo está atrás de você.';

  @override
  String get lbRanksEasyOnly =>
      'Partidas no Fácil não entram no ranking. O Normal te espera.';

  @override
  String get lbRanksOffline => 'O ranking precisa de internet. Sua cobra, não.';

  @override
  String get lbRanksEmpty => 'Ninguém aqui ainda. Seja o primeiro.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n partidas',
      one: '1 partida',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'PERFIL';

  @override
  String get lbProfileSubtitle => 'Sua cobra, em números.';

  @override
  String get lbFunFact => 'CURIOSIDADE';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies tortas',
      one: '1 torta',
    );
    return '$apples maçãs comidas. Dá umas $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0 rastejando. Beba água.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups power-ups pegos',
      one: '1 power-up pego',
    );
    return '$_temp0. Que gula. Adoramos.';
  }

  @override
  String get lbSynced => 'PROGRESSO SINCRONIZADO';

  @override
  String get lbSyncedLine =>
      'Offline? Jogue assim mesmo. A gente sincroniza depois.';

  @override
  String get lbSyncPending => 'SINCRONIZAÇÃO PENDENTE';

  @override
  String get lbGuest => 'JOGANDO COMO CONVIDADO';

  @override
  String get lbGuestLine =>
      'Vincule uma conta para manter esta cobra para sempre.';

  @override
  String lbSignedInWith(String provider) {
    return 'CONECTADO · $provider';
  }

  @override
  String get lbStatBest => 'RECORDE';

  @override
  String get lbStatGames => 'PARTIDAS';

  @override
  String get lbStatPlayTime => 'TEMPO DE JOGO';

  @override
  String get lbStatAverage => 'MÉDIA';

  @override
  String get lbStatFood => 'COMIDAS';

  @override
  String get lbStatPowerups => 'POWER-UPS';

  @override
  String get lbStats => 'ESTATÍSTICAS';

  @override
  String get lbReplays => 'REPLAYS';

  @override
  String get lbFriends => 'AMIGOS';

  @override
  String get lbTrophies => 'TROFÉUS';

  @override
  String lbFriendsOn(String count) {
    return '$count ON';
  }

  @override
  String get lbStoreTitle => 'LOJA';

  @override
  String get lbStoreSubPro => 'Sem anúncios. Todo o estilo. Você decide.';

  @override
  String get lbStoreSubCoins => 'Moedas para os impacientes.';

  @override
  String get lbStoreSubThemes => 'Tabuleiro novo, mesmos vícios.';

  @override
  String get lbStoreSubSkins => 'Mesma cobra. Bem mais estilo.';

  @override
  String get lbStoreSubTrails => 'Deixe sua marca.';

  @override
  String get lbStoreSubPowerups => 'Trapacinhas. Totalmente legais.';

  @override
  String get lbSnakeCoins => 'MOEDAS SNAKE';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ GRÁTIS';
  }

  @override
  String get lbFreeCoinsLine => 'veja um anúncio curto';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Sem anúncios. Nenhum. Nunca.';

  @override
  String get lbProPerkRevive => 'Um reviver grátis em toda partida';

  @override
  String lbProPerkThemes(String count) {
    return 'Jogue em todos os $count mundos pintados';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Use qualquer uma das $skins skins e dos $trails rastros';
  }

  @override
  String get lbProPerkCoins =>
      'Alcance as metas da loja de moedas duas vezes mais rápido';

  @override
  String get lbMonthly => 'MENSAL';

  @override
  String get lbYearly => 'ANUAL';

  @override
  String get lbPerMonth => 'por mês';

  @override
  String get lbGoPro => 'SEJA PRO';

  @override
  String get lbProActive => 'PRO ATIVO';

  @override
  String get lbProActiveLine => 'Valeu por apoiar a cobra.';

  @override
  String get lbStoreFooter =>
      'Os preços vêm da sua loja de apps. Cancele quando quiser.';

  @override
  String get lbRestorePurchases => 'RESTAURAR COMPRAS';

  @override
  String get lbRestoreAccountHint =>
      'Tem mais de uma conta? As compras ficam na conta em que você as fez. Entre com essa conta para restaurá-las.';

  @override
  String get settingsRestoreSubtitle => 'Entre com a conta usada na compra';

  @override
  String get purchaseOtherAccountTitle => 'Comprado em outra conta';

  @override
  String get purchaseOtherAccountBody =>
      'Esta compra foi feita com outra conta do Snake Classic e fica nessa conta. Se você tem mais de uma conta, entre com a que usou para comprar.';

  @override
  String lbBuyPrice(String price) {
    return 'COMPRAR · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'COMPRAR · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'ou grátis com Pro';

  @override
  String get lbEquipped => 'EQUIPADO';

  @override
  String get lbEquip => 'EQUIPAR';

  @override
  String get lbSkinTagGolden => 'Rica. Famosa. Meio convencida.';

  @override
  String get lbSkinTagFire => 'Quente ao toque.';

  @override
  String get lbSkinTagIce => 'Fria sob pressão.';

  @override
  String get lbSkinTagElectric => 'Chocantemente rápida.';

  @override
  String get lbSkinTagRainbow => 'Todas as cores. De uma vez.';

  @override
  String get lbSkinTagNeon => 'Visível do espaço.';

  @override
  String get lbSkinTagShadow => 'Agora você vê.';

  @override
  String get lbSkinTagGalaxy => 'Contém multidões.';

  @override
  String get lbSkinTagCrystal => 'Manuseie com cuidado.';

  @override
  String get lbSkinTagCosmic => 'Energia de universo inteiro.';

  @override
  String get lbSkinTagDragon => 'Legalmente, não é um dragão.';

  @override
  String get lbSettingsTitle => 'AJUSTES';

  @override
  String get lbSettingsSubtitle => 'Mexa até ficar do seu jeito.';

  @override
  String get lbControls => 'CONTROLES';

  @override
  String get lbCtrlSwipe => 'DESLIZAR';

  @override
  String get lbCtrlSwipeSub => 'em qualquer lugar';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 setas';

  @override
  String get lbCtrlTurn => 'VIRAR';

  @override
  String get lbCtrlTurnSub => 'esquerda · direita';

  @override
  String get lbCtrlStick => 'JOYSTICK';

  @override
  String get lbCtrlStickSub => 'flutuante';

  @override
  String get lbCtrlTagSwipe => 'Clássico';

  @override
  String get lbCtrlTagDpad => 'Preciso';

  @override
  String get lbCtrlTagTurn => 'Tranquilo';

  @override
  String get lbCtrlTagStick => 'Favorito do criador';

  @override
  String get gameJoystickHintDetail =>
      'Deslize para cima, baixo, esquerda ou direita';

  @override
  String get lbGameplay => 'JOGABILIDADE';

  @override
  String get lbMode => 'MODO';

  @override
  String get lbBoard => 'TABULEIRO';

  @override
  String get lbDifficulty => 'DIFICULDADE';

  @override
  String get lbCrashReplay => 'REPLAY DA BATIDA';

  @override
  String get lbCrashReplaySub => 'quanto tempo a gente esfrega na sua cara';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'TAXA DE ATUALIZAÇÃO ALTA';

  @override
  String get settingsHighRefreshUnavailable => 'indisponível nesta tela';

  @override
  String get lbTheme => 'TEMA';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free GRÁTIS · $premium PREMIUM';
  }

  @override
  String get lbSoundFeel => 'SOM E VIBRAÇÃO';

  @override
  String get lbSoundFx => 'EFEITOS SONOROS';

  @override
  String get lbSoundFxSub => 'crocantes, como deve ser';

  @override
  String get lbMusic => 'MÚSICA';

  @override
  String get lbHaptics => 'VIBRAÇÃO';

  @override
  String get lbHapticsSub => 'uma vibradinha a cada mordida';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'liso como manteiga (se o celular for)';

  @override
  String get lbReplayTutorial => 'REPETIR TUTORIAL';

  @override
  String get lbPrivacy => 'PRIVACIDADE';

  @override
  String get lbVersusTitle => 'VERSUS';

  @override
  String get lbVersusSubtitle =>
      'Gente de verdade. Cobras de verdade. Treta de verdade.';

  @override
  String get lbWins => 'VITÓRIAS';

  @override
  String get lbLosses => 'DERROTAS';

  @override
  String get lbDraws => 'EMPATES';

  @override
  String get lbRating => 'RATING';

  @override
  String get lbQuickMatch => 'PARTIDA RÁPIDA';

  @override
  String get lbQuickMatchLine => '1v1 Clássico. Achamos um rival em segundos.';

  @override
  String get lbFindMatch => 'BUSCAR PARTIDA';

  @override
  String lbSearching(String secs) {
    return 'FAREJANDO UM RIVAL… ${secs}s';
  }

  @override
  String get lbCancel => 'CANCELAR';

  @override
  String get lbGotCode => 'TEM UM CÓDIGO?';

  @override
  String get lbGotCodeLine =>
      'Seis letras. Maiúscula não importa. Amizade, talvez.';

  @override
  String get lbCreateRoom => 'CRIAR SALA';

  @override
  String get lbCreateRoomLine => 'Convide um amigo. Ou um inimigo íntimo.';

  @override
  String get lbHouseSnake =>
      'Ninguém corajoso online? A cobra da casa entra após 15s. Ela não provoca.';

  @override
  String get lbTournamentsLive => 'TORNEIOS · AO VIVO';

  @override
  String get lbTournamentsLine => 'Bronze grátis · Prata e Ouro com entrada';

  @override
  String get lbRoomTitle => 'SALA';

  @override
  String get lbRoomSubtitle => 'Compartilhe o código. Espere nervoso.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'JOGADORES $count/$max';
  }

  @override
  String get lbYou => 'VOCÊ';

  @override
  String get lbRival => 'RIVAL';

  @override
  String get lbWaitingYou => 'ESPERANDO · toque em pronto, herói';

  @override
  String get lbWaiting => 'ESPERANDO';

  @override
  String get lbReadyThem => 'PRONTO · se alongando, ameaçador';

  @override
  String get lbReadyYou => 'PRONTO · nervos de aço';

  @override
  String get lbReadyCheck => 'CONFIRMAÇÃO';

  @override
  String get lbReady => 'PRONTO';

  @override
  String get lbLeaveRoom => 'SAIR DA SALA';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'AO VIVO';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival está $gap pontos à frente. Que grosseria.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Você está $gap à frente. Sem se achar.';
  }

  @override
  String get lbMatchTied => 'Empate total. Coma alguma coisa.';

  @override
  String get lbVictory => 'VITÓRIA';

  @override
  String lbVictoryLine(String rival) {
    return 'Você deu um baile em $rival.';
  }

  @override
  String get lbDefeat => 'DERROTA';

  @override
  String lbDefeatLine(String rival) {
    return '$rival levou essa.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'As duas cobras bateram. A pontuação dele decidiu.';

  @override
  String lbDefeatLine2(String rival) {
    return '$rival vai ficar insuportável agora.';
  }

  @override
  String get lbDraw => 'EMPATE';

  @override
  String get lbDrawLine => 'Perfeitamente equilibrado. Revanche?';

  @override
  String get lbVersusFooterVictory =>
      'Toda vitória é só um título esperando para ser defendido.';

  @override
  String get lbVersusFooterDraw =>
      'Todo empate é só um desempate esperando para acontecer.';

  @override
  String get lbVersusFooterDefeat =>
      'Toda derrota é só uma revanche esperando para acontecer.';

  @override
  String get lbFinal => 'FINAL';

  @override
  String get lbMatchOver => 'Partida encerrada.';

  @override
  String get lbLength => 'TAMANHO';

  @override
  String get lbSurvived => 'SOBREVIVEU';

  @override
  String get lbRematch => 'REVANCHE';

  @override
  String get lbBackToLobby => 'VOLTAR AO LOBBY';

  @override
  String get lbAdBreak => 'INTERVALO';

  @override
  String lbAdBreakLine(String coins) {
    return 'Agora vem um anúncio. Assiste inteiro por $coins moedas?';
  }

  @override
  String get lbAdBreakLine2 => 'Ou escolha um curto, sem moedas.';

  @override
  String lbAdStartsIn(String secs) {
    return 'COMEÇA EM $secs · OU ESCOLHA O CURTO';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ QUANDO TERMINAR';
  }

  @override
  String get lbWatchNow => 'ASSISTIR AGORA';

  @override
  String get lbShortAd => 'ANÚNCIO CURTO';

  @override
  String get lbAdBackHint =>
      'O gesto de voltar também escolhe o anúncio curto.';

  @override
  String get lbAdStarting => 'INICIANDO ANÚNCIO…';

  @override
  String get lbNoAdNow => 'Nenhum anúncio agora. Tente de novo em instantes.';

  @override
  String get lbServerDown =>
      'Nossos servidores bateram na parede. Seu progresso está salvo neste celular.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · rivais de verdade';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recompensas para resgatar',
      one: '1 recompensa para resgatar',
    );
    return 'Nível $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Ganhe XP em toda partida';

  @override
  String get lbMenuHowToPlay => 'COMO JOGAR';

  @override
  String get lbMenuTournaments => 'TORNEIOS';

  @override
  String get lbMenuAbout => 'SOBRE';

  @override
  String get lbMenuHowToPlaySub => 'Gestos, modos, power-ups';

  @override
  String get lbMenuAboutSub => 'versão, créditos, termos';

  @override
  String get lbMenuFriendsSub => 'Adicione rivais, veja quem está on';

  @override
  String get lbMenuTrophiesSub => 'Conquistas para desbloquear';

  @override
  String get lbLoadFailedTitle => 'Não foi possível carregar';

  @override
  String get lbLoadFailedLine =>
      'Verifique sua conexão e tente de novo. Seu progresso está salvo neste celular.';

  @override
  String get lbSetupLoadoutNone => 'TOQUE EM UM PARA EQUIPAR';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name EQUIPADO';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'EQUIPADO · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Convidados podem jogar e salvar o progresso localmente, mas não podem fazer compras. Entre com Apple, Google ou e-mail quando quiser assinar ou comprar.';

  @override
  String get lbGuestNoteNoApple =>
      'Convidados podem jogar e salvar o progresso localmente, mas não podem fazer compras. Entre com Google ou e-mail quando quiser assinar ou comprar.';

  @override
  String get lbAuthLegalTitle => 'PRIVACIDADE + TERMOS';

  @override
  String get lbConsentTitle => 'TERMOS ATUALIZADOS';

  @override
  String get lbEmailTitle => 'E-MAIL';

  @override
  String get lbEmailLinkTitle => 'SALVAR PROGRESSO';

  @override
  String get lbUsernameTitle => 'USUÁRIO';

  @override
  String get lbShowPassword => 'Mostrar senha';

  @override
  String get lbHidePassword => 'Ocultar senha';

  @override
  String get lbSignedIn => 'CONECTADO';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'E-MAIL';

  @override
  String get lbStatsSubtitle => 'Cada partida, contada. Até as ruins.';

  @override
  String get lbTrendUp => 'SUBINDO';

  @override
  String get lbTrendDown => 'CAINDO';

  @override
  String get lbTrendFlat => 'ESTÁVEL';

  @override
  String get lbReplaysSubtitle =>
      'Guardados neste dispositivo. Nunca enviados.';

  @override
  String get lbReplayTitle => 'REPLAY';

  @override
  String get lbReplayEnded => 'FIM';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'PAUSAR';

  @override
  String get lbReplayPrevFrame => 'QUADRO ANTERIOR';

  @override
  String get lbReplayNextFrame => 'PRÓXIMO QUADRO';

  @override
  String get lbFriendsSubtitle =>
      'Cobras que você conhece. Rivais que você vai vencer.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}d ${h}h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'SEQUÊNCIA DE $days DIAS',
      one: 'SEQUÊNCIA DE 1 DIA',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points PTS';
  }

  @override
  String get lbRefresh => 'ATUALIZAR';

  @override
  String get lbRouteErrorTitle => 'RASTRO PERDIDO';

  @override
  String get lbRouteErrorBody => 'Essa tela não existe nesta versão do jogo.';

  @override
  String get lbRouteErrorHome => 'VOLTAR AO INÍCIO';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'GESTOS E TECLAS';

  @override
  String get lbCtrlReferenceSub => 'o que cada gesto e tecla faz';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, bloqueado';
  }

  @override
  String get lbLanguageRow => 'IDIOMA DO APP';

  @override
  String get lbPerYearBestValue => 'por ano · melhor oferta';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'por ano\n$perMonth/mês';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PROMOÇÃO PRO: $percent% DE DESCONTO';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Termina: $date. O plano renova pelo preço promocional.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro com $percent% de desconto';
  }

  @override
  String storeSavePercent(int percent) {
    return 'ECONOMIZE $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days dias grátis, depois $price$period. Cancele antes do fim do teste e você não será cobrado.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, renova automaticamente. Cancele quando quiser.';
  }

  @override
  String get lbProAlsoIncluded => 'TAMBÉM INCLUI';

  @override
  String get lbFreeTrack => 'TRILHA GRÁTIS';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Faça valer.';
  }

  @override
  String get lbEndsIn => 'TERMINA EM';

  @override
  String get lbStartsIn => 'COMEÇA EM';

  @override
  String get dfTitle => 'O que está achando do jogo?';

  @override
  String get dfBody => 'Dê uma nota de 1 a 5. O comentário é opcional.';

  @override
  String get dfLow => 'Nada bom';

  @override
  String get dfHigh => 'Adorei';

  @override
  String dfRatingOption(int rating) {
    return '$rating de 5';
  }

  @override
  String get dfFixFirst => 'O que devemos melhorar primeiro? (opcional)';

  @override
  String get dfTooHard => 'Muito difícil';

  @override
  String get dfCommentLabel => 'Comentário (opcional)';

  @override
  String get dfSend => 'Enviar';

  @override
  String get dfNotNow => 'Agora não';

  @override
  String get dfThanks => 'Obrigado! Isso ajuda muito.';

  @override
  String get lbHomeFreePowerUp => 'POWER-UP';

  @override
  String get lbHomeFreePowerUpSub => 'grátis · anúncio curto';

  @override
  String get lbHomePowerUps => 'POWER-UPS';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count prontos · equipe um';
  }

  @override
  String get controlsHintSwipe => 'Deslize para virar';

  @override
  String get controlsHintButtons => 'Toque nas setas para virar';

  @override
  String get controlsHintTurn => 'Toque à esquerda ou à direita para virar';

  @override
  String get goNextUp => 'A SEGUIR';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Temporada · nível $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Amanhã · dia $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Seu bônus de hoje está esperando no Início · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Me lembre amanhã';

  @override
  String goRemindBody(Object score) {
    return 'Um lembrete para bater $score. Só isso.';
  }

  @override
  String get goRemindSet => 'Lembrete marcado para amanhã';

  @override
  String get settingsSectionMoreGames => 'MAIS JOGOS NOSSOS';

  @override
  String get moreGamesTitle => 'MAIS JOGOS';

  @override
  String get moreGamesSubtitle =>
      'Outros jogos dos criadores de Snake Classic.';

  @override
  String get moreGamesMenuSub => 'quebra-cabeças, corrida, tiro';

  @override
  String get moreGamesSpaceShooter =>
      'Jogo de nave retrô em pixels, como no seu celular antigo';

  @override
  String get moreGamesSpaceShooterMore =>
      'Tela verde, pixels grandes e um chefão no fim de cada fase. Controle com o teclado numérico, o joystick ou só com o dedo.';

  @override
  String get moreGamesOurPick => 'NOSSA ESCOLHA';

  @override
  String get moreGamesGet => 'BAIXE GRÁTIS';

  @override
  String get moreGamesOffline => 'Funciona offline';

  @override
  String moreGamesLevels(int count) {
    return '$count fases';
  }

  @override
  String moreGamesModes(int count) {
    return '$count modos';
  }

  @override
  String get moreGamesDaily => 'Um desafio novo por dia';

  @override
  String get moreGamesNoTimers => 'Sem cronômetro';

  @override
  String get moreGamesSolvable => 'Sempre tem solução';

  @override
  String get moreGamesWorldRanks => 'Ranking mundial';

  @override
  String get moreGamesSunstone =>
      'Corrida no templo: deslize, salte e fuja das onças';

  @override
  String get moreGamesPourfect =>
      'Quebra-cabeça relaxante de ordenar bolas, offline';

  @override
  String get moreGamesScrewOut =>
      'Quebra-cabeça calmo: solte os parafusos, libere as placas';

  @override
  String get moreGamesGridwell =>
      'Nonogramas de lógica: revele a imagem em pixels';

  @override
  String get moreGamesJadewell =>
      'Mahjong paciência: combine peças, limpe o tabuleiro';

  @override
  String get moreGamesFeatherwell =>
      'Ordene pássaros com calma: cada bando enriquece a música';

  @override
  String get updatePlayOfferBody =>
      'Há uma nova versão do Snake Classic. A atualização demora cerca de um minuto e o jogo reinicia sozinho no fim.';

  @override
  String get updateActionUpdateNow => 'Atualizar agora';

  @override
  String get ctrlButtonSize => 'Tamanho dos botões';

  @override
  String get ctrlSizeSmall => 'Pequeno';

  @override
  String get ctrlSizeNormal => 'Normal';

  @override
  String get ctrlSizeLarge => 'Grande';

  @override
  String get ctrlSizeExtraLarge => 'Enorme';

  @override
  String get ctrlSwipeSensitivity => 'Sensibilidade do deslize';

  @override
  String get ctrlSensitivityLow => 'Baixa';

  @override
  String get ctrlSensitivityNormal => 'Normal';

  @override
  String get ctrlSensitivityHigh => 'Alta';

  @override
  String get ctrlIntroTitle => 'Escolha seus controles';

  @override
  String get ctrlIntroBody =>
      'Deslizar, direcional, botões de virar ou alavanca: jogue do jeito mais confortável. Dá para trocar quando quiser.';

  @override
  String get ctrlIntroTune =>
      'Aumente os botões, mude o direcional de lugar ou ajuste a sensibilidade do deslize em Configurações → Controles, ou no menu de pausa.';

  @override
  String get ctrlIntroPlay => 'Jogar';

  @override
  String get abTitle => 'Sobre';

  @override
  String get abSubtitle => 'O jogo, e a pessoa que o faz.';

  @override
  String get abTheGame => 'O jogo';

  @override
  String get abGameStory =>
      'Snake Classic é a cobrinha com que você cresceu, refeita para hoje. Um toque e você já está jogando: 8 modos, 11 mundos pintados, um desafio diário novo e partidas 1 contra 1 ao vivo. Sem bagunça, sem pressa. Só você, a cobrinha e a próxima maçã.';

  @override
  String get abInside => 'O que tem dentro';

  @override
  String get abYourStory => 'Sua história até agora';

  @override
  String get abNoGamesYet =>
      'Sua história começa com o primeiro jogo. Vai lá, a maçã está esperando.';

  @override
  String get abStatGames => 'Jogos';

  @override
  String get abStatBest => 'Recorde';

  @override
  String get abStatFood => 'Maçãs comidas';

  @override
  String get abStatTime => 'Tempo jogado';

  @override
  String abPlayingSince(String date) {
    return 'Jogando desde $date';
  }

  @override
  String get abMadeBy => 'Feito por';

  @override
  String get abDevRole => 'Desenvolvedor independente';

  @override
  String get abDevNote =>
      'Oi, eu sou o Pranta. Faço o Snake Classic sozinho, e toda atualização começa pelo que os jogadores me contam. Se algo não estiver legal, ou se você tiver uma ideia, vou adorar saber.';

  @override
  String get abWebsite => 'Site';

  @override
  String get abFeedback => 'Enviar feedback';

  @override
  String get abFeedbackSub => 'Ideias, bugs, qualquer coisa';

  @override
  String get abThanks => 'Obrigado';

  @override
  String get abThanksBody =>
      'A todo mundo que joga, avalia e escreve: obrigado. Vocês são o motivo de a cobrinha continuar crescendo.';

  @override
  String get crChipHowToPlay => 'Como jogar';

  @override
  String get tuTitle => 'Novo tema desbloqueado';

  @override
  String tuBody(String theme) {
    return '$theme é seu pelas próximas 24 horas. Experimente agora ou escolha depois em Configurações ou na Loja.';
  }

  @override
  String get tuTry => 'Experimentar';

  @override
  String get tuLater => 'Depois';

  @override
  String get storeProOneTime =>
      'Prefere pagar uma vez? Remover anúncios é uma compra única.';

  @override
  String get storeProDownloads => 'Mais de 50.000 downloads. Obrigado!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ no Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return '$count A MENOS';
  }

  @override
  String get hintBonus => 'Comida dourada: 25 pontos';

  @override
  String get hintSpecial => 'Estrela: 50 pontos';

  @override
  String get hintGolden => 'Maçã dourada: 100 pontos!';

  @override
  String get hintBerry => 'Fruta azul: você ficou 3 menor';

  @override
  String get hintSpeed => 'Velocidade: rápido e pontos em dobro';

  @override
  String get hintShield => 'Escudo: atravesse paredes e você mesmo';

  @override
  String get hintScore => 'Pontos em dobro a cada mordida';

  @override
  String get hintSlow => 'Câmera lenta: mais tempo para virar';

  @override
  String get hintMagnet => 'Ímã: a comida próxima vem até você';

  @override
  String get hintRewind => 'Voltar: sua próxima batida é desfeita';

  @override
  String lbLevelGift(String level) {
    return 'NV $level · POWER-UP BÔNUS';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'VELOCIDADE · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'Dica: toque no tabuleiro do lado para onde quer virar.';

  @override
  String get goTipWall => 'Dica: vire alguns quadrados antes da parede.';

  @override
  String get goTipTail => 'Dica: deixe espaço entre a cabeça e a cauda.';

  @override
  String goTryMode(String mode) {
    return 'EXPERIMENTE $mode';
  }

  @override
  String get pfTitle => 'Conte o que está errado';

  @override
  String get pfRowSubtitle => 'Vai direto para o desenvolvedor';

  @override
  String get pfControls => 'Controles';

  @override
  String get pfAds => 'Anúncios';

  @override
  String get pfPerformance => 'Lento ou travando';

  @override
  String get pfOther => 'Outra coisa';

  @override
  String get pfMessage => 'O que aconteceu?';

  @override
  String get pfMessageOptional => 'O que aconteceu? (opcional)';

  @override
  String get pfSentWith =>
      'Enviado com a versão do jogo, o modelo do celular e seus controles.';

  @override
  String get pfFailed => 'Não deu para salvar. Tente de novo.';

  @override
  String get ccQuestion => 'O que achou dos controles?';

  @override
  String get ccGood => 'Bons';

  @override
  String get ccNotGreat => 'Não muito bons';

  @override
  String get ccPickTitle => 'Ache o melhor para você';

  @override
  String get ccPickBody => 'Toque em um controle para trocar. Salva na hora.';

  @override
  String get ccPickDone => 'Pronto';

  @override
  String get raceTitle => 'Corra contra seu recorde';

  @override
  String get raceLine =>
      'Persiga a cobra transparente da sua melhor partida. Mesma comida, sem poderes.';

  @override
  String get raceSetPace => 'DITE O RITMO';

  @override
  String raceAhead(String gap) {
    return '$gap NA FRENTE';
  }

  @override
  String raceBehind(String gap) {
    return '$gap ATRÁS';
  }

  @override
  String get raceEven => 'EMPATADOS';

  @override
  String get raceAgain => 'Correr de novo';

  @override
  String get raceCourse => 'Percurso';

  @override
  String get raceRival => 'Adversário';

  @override
  String get raceRivalBest => 'Sua melhor';

  @override
  String get raceRivalLast => 'Última corrida';

  @override
  String get raceNoRun => 'sem corridas';

  @override
  String get raceNewFood => 'Nova ordem de comida neste percurso';

  @override
  String get raceNewFoodConfirm =>
      'Isso apaga seu recorde aqui. Toque de novo para confirmar.';

  @override
  String get raceStart => 'Correr';

  @override
  String get raceTookLead => 'VOCÊ ASSUMIU A LIDERANÇA';

  @override
  String get raceRivalDone => 'SUA CORRIDA ANTIGA ACABOU AQUI';

  @override
  String get raceNewBest => 'NOVO RECORDE! CONTINUE';

  @override
  String raceWonBy(String n) {
    return 'VOCÊ VENCEU POR $n';
  }

  @override
  String raceLostBy(String n) {
    return 'VOCÊ PERDEU POR $n';
  }

  @override
  String get raceTied => 'EMPATE';

  @override
  String raceStreak(String n) {
    return 'VITÓRIAS SEGUIDAS: $n';
  }

  @override
  String get raceYou => 'Você';

  @override
  String get shareAppTitle => 'Compartilhar Snake Classic';

  @override
  String get shareAppSub => 'Envie o jogo para um amigo';

  @override
  String get shareAppText =>
      'Estou jogando Snake Classic. Venha bater minha pontuação!';

  @override
  String get shareScoreLabel => 'Compartilhar minha pontuação';

  @override
  String shareScoreText(String score) {
    return 'Fiz $score pontos no Snake Classic. Você consegue superar?';
  }

  @override
  String get shareRoomLabel => 'Compartilhar o código da sala';

  @override
  String shareRoomText(String code) {
    return 'Jogue contra mim no Snake Classic! O código da minha sala é $code';
  }

  @override
  String get updCheckTitle => 'Buscar atualizações';

  @override
  String updCheckVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get updCheckChecking => 'Verificando…';

  @override
  String get updCheckUpToDate => 'Você já tem a versão mais recente';

  @override
  String get updCheckFailed => 'Não foi possível verificar. Tente mais tarde.';

  @override
  String get notifBlockedTitle => 'Notificações desativadas';

  @override
  String get notifBlockedSub =>
      'Seu celular está bloqueando. Toque para ativar.';

  @override
  String get updateFailedTitle => 'A atualização não terminou';

  @override
  String get updateFailedBody =>
      'Seu progresso está salvo e você pode continuar jogando. Tente de novo ou atualize pelo Google Play.';

  @override
  String get updateOpenPlay => 'Abrir o Google Play';

  @override
  String get continueRunTitle => 'Continuar sua partida?';

  @override
  String continueRunBody(String score, String level) {
    return 'Pontuação $score, nível $level. Sua cobra está onde você a deixou.';
  }

  @override
  String get continueRunNew => 'NOVO JOGO';

  @override
  String get mazesTitle => 'Labirintos';

  @override
  String get mazesHow =>
      '20 labirintos, 3 vidas em cada um. Guarde as 3 e ganhe 3 estrelas.';

  @override
  String mazeName(String n) {
    return 'LABIRINTO $n';
  }

  @override
  String mazeGoal(String n) {
    return 'COMA $n PARA VENCER';
  }

  @override
  String get mazeCleared => 'LABIRINTO VENCIDO';

  @override
  String get mazeNext => 'PRÓXIMO';

  @override
  String get mazeAll => 'LABIRINTOS';

  @override
  String mazeStars(String n) {
    return '$n de 3 estrelas';
  }

  @override
  String get mazeLocked => 'Vença antes o labirinto anterior';

  @override
  String get stepTitle => 'Modo Passos';

  @override
  String get stepHow =>
      'A cobra só se move quando você se move. Chegue à maçã antes de ficar sem movimentos.';

  @override
  String get stepStart => 'UM DESLIZE OU TOQUE = UM MOVIMENTO';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n MOVIMENTOS',
      one: '$n MOVIMENTO',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'SEM MOVIMENTOS';

  @override
  String get stepOutLine => 'Sem movimentos. A maçã esperou.';

  @override
  String get stepBoxedTitle => 'SEM SAÍDA';

  @override
  String get stepBoxedLine => 'Cobra por todos os lados. Toda sua.';

  @override
  String get goalsTitle => 'PRIMEIRAS METAS';

  @override
  String goalEat(int n) {
    return 'Coma $n maçãs';
  }

  @override
  String goalScore(int n) {
    return 'Faça $n pontos em uma partida';
  }

  @override
  String get goalPowerUp => 'Pegue um power-up';

  @override
  String goalPlay(int n) {
    return 'Jogue $n partidas';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Faltam $n',
      one: 'A última',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Meta cumprida! Faltam $n',
      one: 'Meta cumprida! Falta a última',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Cumpra as 6 primeiras metas e ganhe a cobra Broto';

  @override
  String get goalsAllDone => 'Primeiras metas cumpridas';

  @override
  String get goalsEarned => 'A cobra Broto é sua';

  @override
  String get skinSprout => 'Cobra Broto';

  @override
  String get skinSproutDesc =>
      'Uma cobra verde jovem com duas folhas na cabeça';

  @override
  String get streakForgiven => 'Um dia perdido é perdoado';

  @override
  String goBestThenMode(String mode) {
    return 'Novo recorde! Agora experimente $mode';
  }

  @override
  String get practiceTitle => 'TENTAR DE NOVO';

  @override
  String get practiceHow => 'Treino. Nada conta aqui.';

  @override
  String get practiceMadeIt => 'CONSEGUIU!';

  @override
  String get practiceAgain => 'DE NOVO';

  @override
  String get practiceBack => 'VOLTAR';

  @override
  String get dailyBoardTitle => 'Tabuleiro do dia';

  @override
  String get dailyBoardHow =>
      'O mesmo tabuleiro e a mesma comida para todos. Vale a sua melhor partida.';

  @override
  String get dailyBoardToday => 'Hoje';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jogadores',
      one: '$n jogador',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'MELHOR DE HOJE: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$rankº de $total';
  }

  @override
  String get dailyBoardSee => 'Ver o ranking';

  @override
  String get dailyBoardNotPlayed => 'Nenhuma partida sua aqui';

  @override
  String get dailyBoardWaiting => 'Sua melhor partida ainda não foi enviada';

  @override
  String get dailyBoardEmpty => 'Ninguém jogou este tabuleiro';
}
