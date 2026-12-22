import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/launch/launch_look.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/logger.dart';

import 'game_settings_state.dart';

export 'game_settings_state.dart';

/// Cubit for managing game settings (D-pad, board size, etc.)
class GameSettingsCubit extends Cubit<GameSettingsState> {
  final StorageService _storageService;

  // Resolved on use, not in a field initializer.
  //
  // Both are singletons, so this costs nothing at runtime, but constructing
  // StatisticsService reaches UnifiedUserService which touches
  // FirebaseAuth.instance — meaning `GameSettingsCubit(storage)` used to
  // throw `[core/no-app] No Firebase App '[DEFAULT]' has been created`
  // before its constructor finished. That made the cubit impossible to
  // exercise in a unit test even though none of its settings logic needs
  // Firebase at all (see test/settings_single_source_test.dart).
  StatisticsService get _statisticsService => StatisticsService();
  ApiService get _apiService => ApiService();
  // Drift stream subscription that keeps state.highScore in lock-step with
  // the settings table. Without this the cubit reads the DB once at init
  // and goes blind to subsequent writes — most importantly, the writes
  // that StatisticsService._syncWithCloud does after pulling the server's
  // aggregated high score. Online that staleness was masked by AuthState
  // (which refreshes from the backend on every launch); offline both
  // sources go stale and the home screen showed a fixed lower number.
  StreamSubscription<GameSetting?>? _settingsSubscription;

  /// Coalesces concurrent initialize() calls onto a shared completion
  /// future. Matches the pattern in [CoinsCubit] — AuthCubit fires
  /// syncWithBackend before main.dart's BlocProvider has finished
  /// loading from Drift, and we cannot let the sync read state.highScore
  /// while it's still the default 0.
  Completer<void>? _initCompleter;

  // Starts in the language this device last used, so the first frames after
  // the launch cover don't switch language while Drift loads.
  GameSettingsCubit(this._storageService)
      : super(GameSettingsState.initial()
            .copyWith(localeCode: LaunchLook.localeCode));

  @override
  void onChange(Change<GameSettingsState> change) {
    super.onChange(change);
    if (change.nextState.status == GameSettingsStatus.ready) {
      unawaited(LaunchLook.rememberLocale(change.nextState.localeCode));
    }
  }

  /// Initialize settings from storage
  Future<void> initialize() async {
    if (state.status == GameSettingsStatus.ready) return;
    final inFlight = _initCompleter;
    if (inFlight != null) return inFlight.future;
    final completer = Completer<void>();
    _initCompleter = completer;

    emit(state.copyWith(status: GameSettingsStatus.loading));

    try {
      // Initialize StatisticsService first to sync high scores between
      // the statistics object and the separate highScore key.
      //
      // After the cloud-sync-on-init fix in StatisticsService.initialize
      // this call is local-only and returns in tens of ms. The 3-second
      // safety net is defense in depth: if the underlying disk I/O ever
      // stalls (low-storage Android device, locked DB file, etc.) we
      // swallow the timeout and fall through to the storage reads below
      // — the user's local settings are still loadable directly from
      // StorageService even if the StatisticsService prep step hangs.
      try {
        await _statisticsService
            .initialize()
            .timeout(const Duration(seconds: 3));
      } on TimeoutException catch (e) {
        AppLogger.error(
          'StatisticsService.initialize timed out — continuing with '
          'direct storage reads',
          e,
        );
      }

      // Load saved settings (now synced)
      final highScore = await _storageService.getHighScore();
      final savedBoardSize = await _storageService.getBoardSize();
      final crashFeedbackDuration = await _storageService
          .getCrashFeedbackDuration();
      var dPadEnabled = await _storageService.isDPadEnabled();
      final dPadPosition = await _storageService.getDPadPosition();
      // Device-local feel preferences: never synced, never cleared on
      // logout (see device_preferences).
      var controlLayout = await _storageService.getControlLayout();
      if (await applyNewInstallStickDefault(dPadEnabled, controlLayout)) {
        dPadEnabled = true;
        controlLayout = ControlLayout.joystick;
      }
      final snapMovementEnabled =
          await _storageService.isSnapMovementEnabled();
      final controlSize = await _storageService.getControlSize();
      final swipeSensitivity = await _storageService.getSwipeSensitivity();
      final screenShakeEnabled = await _storageService.isScreenShakeEnabled();
      final hapticsEnabled = await _storageService.isHapticsEnabled();
      // Read from storage rather than from AudioService's in-memory flags.
      // AudioService.initialize() is bootstrapped behind a 10s timeout in
      // main.dart, and on timeout it keeps its defaults (both true) without
      // failing — so asking the service would silently report "sound on" to
      // someone who had turned it off.
      final soundEnabled = await _storageService.isSoundEnabled();
      final musicEnabled = await _storageService.isMusicEnabled();
      final gameMode = await _storageService.getGameMode();
      final gameModePrompted = await _storageService.hasGameModeBeenPrompted();
      final difficulty = await _storageService.getDifficulty();
      final localeCode = await _storageService.getLocaleCode();

      // HapticService gates every vibration call on this flag; it has no
      // storage access of its own, so this cubit owns the fan-out.
      HapticService().setEnabled(hapticsEnabled);

      // Convert saved board size to BoardSize object
      final boardSize = _convertToBoardSize(savedBoardSize);

      emit(
        state.copyWith(
          status: GameSettingsStatus.ready,
          highScore: highScore,
          boardSize: boardSize,
          crashFeedbackDuration: crashFeedbackDuration,
          dPadEnabled: dPadEnabled,
          dPadPosition: dPadPosition,
          controlLayout: controlLayout,
          snapMovementEnabled: snapMovementEnabled,
          controlSize: controlSize,
          swipeSensitivity: swipeSensitivity,
          screenShakeEnabled: screenShakeEnabled,
          hapticsEnabled: hapticsEnabled,
          soundEnabled: soundEnabled,
          musicEnabled: musicEnabled,
          gameMode: gameMode,
          gameModeFirstLaunchPrompted: gameModePrompted,
          difficulty: difficulty,
          localeCode: localeCode,
          clearLocaleCode: localeCode == null,
        ),
      );

      AppLogger.info('GameSettingsCubit initialized. High score: $highScore');

      // Subscribe to settings-table changes so the cubit stays in sync
      // with any DB write — local saveHighScore calls AND background
      // writes from StatisticsService.syncWithCloud both flow through
      // here, so state.highScore is always at least as fresh as disk.
      _settingsSubscription = _storageService.watchSettings().listen((row) {
        if (row == null) return;
        if (row.highScore != state.highScore) {
          emit(state.copyWith(highScore: row.highScore));
        }
        // Haptics can change underneath us via the first-sign-in snapshot
        // pull (SyncEngine.applySettingsSnapshot) — keep both the state and
        // the HapticService flag current.
        if (row.hapticsEnabled != state.hapticsEnabled) {
          HapticService().setEnabled(row.hapticsEnabled);
          emit(state.copyWith(hapticsEnabled: row.hapticsEnabled));
        }
        // Audio, same story: the first-sign-in snapshot pull writes the
        // restored account's choices straight into the settings row, and
        // without this the UI would keep showing this device's old values
        // until the next cold start.
        //
        // AudioService has to be told as well. Its in-memory flags are what
        // the playback gates actually read, and nothing else updates them
        // on this path — that gap is how you get a Settings screen reading
        // "music off" while the music keeps playing.
        if (row.soundEnabled != state.soundEnabled ||
            row.musicEnabled != state.musicEnabled) {
          unawaited(AudioService().applyPersistedFlags(
            sound: row.soundEnabled,
            music: row.musicEnabled,
          ));
          emit(state.copyWith(
            soundEnabled: row.soundEnabled,
            musicEnabled: row.musicEnabled,
          ));
        }
        // Locale can change underneath us via the first-sign-in snapshot
        // pull too — MaterialApp rebuilds off this state.
        if (row.localeCode != state.localeCode) {
          emit(state.copyWith(
            localeCode: row.localeCode,
            clearLocaleCode: row.localeCode == null,
          ));
        }
      });

      // Backend reconcile is no longer fired here — AuthCubit triggers
      // syncWithBackend after the user is authenticated (see
      // AuthCubit._firePostAuthSyncs). Firing here would race with auth
      // and 401 on first launch.
      completer.complete();
    } catch (e) {
      AppLogger.error('Error initializing GameSettingsCubit', e);
      emit(state.copyWith(status: GameSettingsStatus.ready));
      completer.complete();
    }
  }

  /// Pull `User.HighScore` from the backend and reconcile with local DB.
  ///
  /// Strategy: take max(local, server). Mirrors CoinsCubit.syncWithBackend
  /// exactly — once an online launch lands the server value into the local
  /// DB, every subsequent offline session shows the correct number because
  /// the local DB is the persistent source of truth (StorageService.saveHighScore
  /// never decreases). The watchSettings stream above picks up the write
  /// and emits new state, so the UI rebuilds without any further plumbing.
  Future<void> syncWithBackend() async {
    try {
      // Block on initialize() so state.highScore reflects the Drift
      // settings row, not the default 0. AuthCubit._firePostAuthSyncs
      // fires this on every successful authentication — well before
      // main.dart's BlocProvider.create has finished loading. Without
      // the await, local=0 races server=N and the sync log misreports
      // "local=0, server=2033 (synced)" while writing a value the
      // never-decrease saveHighScore guard might have suppressed.
      await initialize();
      if (state.status != GameSettingsStatus.ready) return;

      if (!_apiService.isAuthenticated) return;
      final data = await _apiService.getCurrentUser();
      if (data == null) return;

      final serverHighScore = (data['high_score'] as int?)
          ?? (data['highScore'] as int?)
          ?? 0;
      final localHighScore = state.highScore;

      if (serverHighScore == localHighScore) {
        AppLogger.info(
          'High score sync: local=$localHighScore, server=$serverHighScore (in sync)',
        );
        return;
      }
      if (serverHighScore < localHighScore) {
        // Local ahead — keep it. The score-submit / statistics sync
        // paths will push the higher local value up on the next tick.
        AppLogger.info(
          'High score sync: local=$localHighScore, server=$serverHighScore '
          '(kept local; server is behind by ${localHighScore - serverHighScore})',
        );
        return;
      }

      // saveHighScore enforces never-decrease; the stream subscription
      // above will emit the new state once the DB write commits.
      await _storageService.saveHighScore(serverHighScore);
      AppLogger.info(
        'High score sync: local=$localHighScore, server=$serverHighScore (synced)',
      );
    } catch (e) {
      AppLogger.error('Error syncing high score with backend', e);
    }
  }

  @override
  Future<void> close() {
    _settingsSubscription?.cancel();
    return super.close();
  }

  BoardSize _convertToBoardSize(dynamic savedSize) {
    if (savedSize == null) return BoardSize.classic;

    // Handle BoardSize object from storage
    if (savedSize is BoardSize) return savedSize;

    // Handle map from storage
    if (savedSize is Map || savedSize.width != null) {
      final width = savedSize.width ?? savedSize['width'] ?? 20;
      final height = savedSize.height ?? savedSize['height'] ?? 20;

      // Look up against the FULL list (availableBoardSizes), not BoardSize.all
      // (which only holds the 4 original sizes) — otherwise a larger size read
      // from a legacy map shape would silently fall back to Classic.
      return GameConstants.availableBoardSizes.firstWhere(
        (size) => size.width == width && size.height == height,
        orElse: () => BoardSize.classic,
      );
    }

    return BoardSize.classic;
  }

  /// Update the app-language override. Null = follow the device locale.
  /// MaterialApp rebuilds off state.localeCode, so the change is live
  /// immediately.
  Future<void> setLocaleCode(String? localeCode) async {
    if (state.localeCode == localeCode) return;

    emit(state.copyWith(
      localeCode: localeCode,
      clearLocaleCode: localeCode == null,
    ));
    await _storageService.saveLocaleCode(localeCode);
  }

  /// Update D-Pad enabled setting
  /// Set once per install, the first time settings load on 8.6+.
  static const newInstallStickDefaultKey = 'controls_default_stick_v1';

  /// The floating stick is the default control for NEW installs (owner,
  /// 2026-12-12); everyone who installed earlier keeps what they have.
  ///
  /// Decided once, on the first settings load of a build that has this: an
  /// install that has not started a game and has not seen the controls intro
  /// (`controls_intro_seen_v1`), still on the old default (swipe), gets the
  /// stick. Any other install is left alone, and the flag is set either way,
  /// so a later swipe choice is never overridden. FirstRunService has already
  /// classified installs that predate its counter (main.dart runs
  /// migrateExistingInstall before any cubit loads), so an old player who
  /// never updated in between still counts as played.
  ///
  /// Public for tests only: [initialize] needs Firebase.
  @visibleForTesting
  Future<bool> applyNewInstallStickDefault(
    bool dPadEnabled,
    ControlLayout layout,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.containsKey(newInstallStickDefaultKey)) return false;
      await prefs.setBool(newInstallStickDefaultKey, true);
      final fresh = FirstRunService().gamesStarted == 0 &&
          !(prefs.getBool('controls_intro_seen_v1') ?? false);
      if (!fresh || dPadEnabled || layout != ControlLayout.dPad) return false;
      await _storageService.setDPadEnabled(true);
      await _storageService.setControlLayout(ControlLayout.joystick);
      AppLogger.info('Controls: new install, floating stick is the default');
      return true;
    } catch (e) {
      AppLogger.error('Controls: new-install default failed', e);
      return false;
    }
  }

  Future<void> setDPadEnabled(bool enabled) async {
    if (state.dPadEnabled == enabled) return;

    emit(state.copyWith(dPadEnabled: enabled));
    await _storageService.setDPadEnabled(enabled);
  }

  /// Alias for setDPadEnabled
  Future<void> updateDPadEnabled(bool enabled) => setDPadEnabled(enabled);

  /// Toggle D-Pad
  Future<void> toggleDPad() async {
    await setDPadEnabled(!state.dPadEnabled);
  }

  /// Update D-Pad position
  Future<void> setDPadPosition(DPadPosition position) async {
    if (state.dPadPosition == position) return;

    emit(state.copyWith(dPadPosition: position));
    await _storageService.setDPadPosition(position);
  }

  /// Alias for setDPadPosition
  Future<void> updateDPadPosition(DPadPosition position) =>
      setDPadPosition(position);

  /// Which on-screen control to draw. Device-local.
  Future<void> setControlLayout(ControlLayout layout) async {
    if (state.controlLayout == layout) return;
    emit(state.copyWith(controlLayout: layout));
    await _storageService.setControlLayout(layout);
  }

  /// Size of the d-pad and turn buttons. Device-local.
  Future<void> setControlSize(ControlSize size) async {
    if (state.controlSize == size) return;
    emit(state.copyWith(controlSize: size));
    await _storageService.setControlSize(size);
  }

  /// How far a swipe travels before it turns. Device-local.
  Future<void> setSwipeSensitivity(SwipeSensitivity sensitivity) async {
    if (state.swipeSensitivity == sensitivity) return;
    emit(state.copyWith(swipeSensitivity: sensitivity));
    await _storageService.setSwipeSensitivity(sensitivity);
  }

  /// Cell-by-cell movement. Device-local.
  Future<void> setSnapMovementEnabled(bool enabled) async {
    if (state.snapMovementEnabled == enabled) return;
    emit(state.copyWith(snapMovementEnabled: enabled));
    await _storageService.setSnapMovementEnabled(enabled);
  }

  /// Update board size
  Future<void> setBoardSize(BoardSize size) async {
    if (state.boardSize == size) return;

    emit(state.copyWith(boardSize: size));
    await _storageService.saveBoardSize(size);
  }

  /// Alias for setBoardSize
  Future<void> updateBoardSize(BoardSize size) => setBoardSize(size);

  /// Update the starting-speed preset. Takes effect on the next game start —
  /// GameState reads it once at construction, so an in-flight run keeps the
  /// pace it began with rather than changing speed mid-snake.
  Future<void> setDifficulty(Difficulty difficulty) async {
    if (state.difficulty == difficulty) return;

    emit(state.copyWith(difficulty: difficulty));
    await _storageService.saveDifficulty(difficulty);
  }

  /// Update single-player game mode
  Future<void> setGameMode(GameMode mode) async {
    if (state.gameMode == mode) return;

    emit(state.copyWith(gameMode: mode));
    await _storageService.saveGameMode(mode);
  }

  /// Alias for setGameMode
  Future<void> updateGameMode(GameMode mode) => setGameMode(mode);

  /// Mark the first-launch game mode prompt as shown.
  Future<void> markGameModePrompted() async {
    if (state.gameModeFirstLaunchPrompted) return;
    emit(state.copyWith(gameModeFirstLaunchPrompted: true));
    await _storageService.markGameModePrompted();
  }

  /// Update crash feedback duration
  Future<void> setCrashFeedbackDuration(Duration duration) async {
    if (state.crashFeedbackDuration == duration) return;

    emit(state.copyWith(crashFeedbackDuration: duration));
    await _storageService.saveCrashFeedbackDuration(duration);
  }

  /// Alias for setCrashFeedbackDuration
  Future<void> updateCrashFeedbackDuration(Duration duration) =>
      setCrashFeedbackDuration(duration);

  /// Update high score if new score is higher
  Future<bool> updateHighScore(int newScore) async {
    if (newScore <= state.highScore) return false;

    emit(state.copyWith(highScore: newScore));
    await _storageService.saveHighScore(newScore);
    AppLogger.info('New high score: $newScore');
    return true;
  }

  /// Reset high score (for debugging)
  Future<void> resetHighScore() async {
    emit(state.copyWith(highScore: 0));
    await _storageService.saveHighScore(0);
  }

  /// Sound effects on/off.
  ///
  /// Goes through AudioService rather than straight to storage: the service
  /// owns the playback side of this (it mutes the enhanced SFX channel
  /// immediately) *and* the persistence. Exactly the HapticService
  /// arrangement — the cubit owns the state, the service owns the effect.
  Future<void> setSoundEnabled(bool enabled) async {
    if (state.soundEnabled == enabled) return;

    emit(state.copyWith(soundEnabled: enabled));
    await AudioService().setSoundEnabled(enabled);
  }

  /// Background music on/off. See [setSoundEnabled].
  Future<void> setMusicEnabled(bool enabled) async {
    if (state.musicEnabled == enabled) return;

    emit(state.copyWith(musicEnabled: enabled));
    await AudioService().setMusicEnabled(enabled);
  }

  /// Update screen shake setting
  Future<void> setScreenShakeEnabled(bool enabled) async {
    if (state.screenShakeEnabled == enabled) return;

    emit(state.copyWith(screenShakeEnabled: enabled));
    await _storageService.setScreenShakeEnabled(enabled);
  }

  /// Toggle screen shake
  Future<void> toggleScreenShake() async {
    await setScreenShakeEnabled(!state.screenShakeEnabled);
  }

  /// Update haptics (vibration) setting — applies immediately via
  /// HapticService and persists through Drift (+ sync outbox).
  Future<void> setHapticsEnabled(bool enabled) async {
    if (state.hapticsEnabled == enabled) return;

    HapticService().setEnabled(enabled);
    emit(state.copyWith(hapticsEnabled: enabled));
    await _storageService.setHapticsEnabled(enabled);
  }
}
