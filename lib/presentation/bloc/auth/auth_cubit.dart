import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_settings_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/notification_service.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/multiplayer/multiplayer_settlement_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/utils/logger.dart';

import 'auth_state.dart';

export 'auth_state.dart';

/// Cubit for managing authentication state
class AuthCubit extends Cubit<AuthState> {
  final UnifiedUserService _userService;
  final AnalyticsFacade _analytics;
  VoidCallback? _userServiceListener;

  /// Completer that signals when local initialization is done
  final Completer<void> _localInitCompleter = Completer<void>();

  AuthCubit(this._userService, this._analytics) : super(AuthState.initial());

  /// Whether the device holds a real (non-anonymous) credential, straight
  /// from the Firebase session. Use this instead of importing FirebaseAuth
  /// in a screen — all auth state flows through this cubit.
  bool get hasRealCredential => _userService.hasRealCredential;

  /// Wait for local initialization (SharedPreferences check) to complete.
  /// This is fast and does not depend on network.
  Future<void> waitForLocalInit() => _localInitCompleter.future;

  /// Initialize the auth cubit
  Future<void> initialize() async {
    if (state.status == AuthStatus.authenticated) return;

    try {
      // FIRST: Load isFirstTimeUser from SharedPreferences (fast, local-only)
      // This must happen before any network calls to prevent race conditions
      final isFirstTime = await _isFirstTimeUser();

      emit(state.copyWith(
        status: AuthStatus.loading,
        isLoading: true,
        isFirstTimeUser: isFirstTime, // Set from local storage IMMEDIATELY
      ));

      // Signal that local init is complete - LoadingScreen can proceed
      if (!_localInitCompleter.isCompleted) {
        _localInitCompleter.complete();
      }

      // Initialize the user service if not already initialized
      // This may involve network calls but isFirstTimeUser is already set
      if (!_userService.isInitialized) {
        await _userService.initialize();
      }

      // Listen to user service changes
      _userServiceListener = () {
        _onUserServiceChanged();
      };
      _userService.addListener(_userServiceListener!);

      // Update state based on current user
      _updateFromUserService(isFirstTime: isFirstTime);
    } catch (e) {
      // Complete the completer even on error to prevent hanging
      if (!_localInitCompleter.isCompleted) {
        _localInitCompleter.complete();
      }
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: e.toString(),
          isLoading: false,
        ),
      );
    }
  }

  void _onUserServiceChanged() {
    _updateFromUserService();
  }

  void _updateFromUserService({bool? isFirstTime}) {
    final user = _userService.currentUser;

    if (user != null) {
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          isLoading: false,
          isFirstTimeUser: isFirstTime ?? state.isFirstTimeUser,
          clearError: true,
        ),
      );
      // Post-auth side effects. Gated on having a real backend JWT —
      // an offline-guest UnifiedUser still satisfies `user != null` but
      // doesn't have an authenticated API session, so we'd just 401 if
      // we ran the syncs. PurchaseService.runPostAuthRestore is
      // idempotent across re-emits (only fires the full restore once
      // per process; subsequent calls just drain pending verifies).
      if (user.userType != UserType.guest && ApiService().isAuthenticated) {
        _firePostAuthSyncs();
      }
    } else {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          clearUser: true,
          isLoading: false,
          isFirstTimeUser: isFirstTime ?? state.isFirstTimeUser,
        ),
      );
    }
  }

  // The last UID we ran the cubit-level syncs for. Reset on UID transition
  // so a sign-out + sign-in-to-different-account, or an anonymous → Google
  // upgrade, re-syncs from the new identity. A simple boolean would have
  // pinned syncs to the first authenticated UID and starved every later
  // user of their own data until the next cold start.
  String? _lastSyncedUid;

  void _firePostAuthSyncs() {
    // PurchaseService manages its own one-shot for the Play Store restore;
    // subsequent calls just drain the pending-verification queue. Safe to
    // call on every authenticated emission.
    unawaited(PurchaseService().runPostAuthRestore());

    final currentUid = _userService.currentUser?.uid;
    if (currentUid == null) return;
    if (currentUid == _lastSyncedUid) return;
    _lastSyncedUid = currentUid;

    AppLogger.info('Firing post-auth syncs for user $currentUid');

    // Premium — authoritative pull from the backend. If the server has
    // revoked Pro (subscription expired, cleanup job ran, RTDN webhook
    // landed), this is what catches the revocation and downgrades local
    // tier. Without this firing on every UID transition, a stale
    // tier=pro could persist for the new account.
    try {
      unawaited(getIt<PremiumCubit>().syncWithBackend());
    } catch (_) {}

    // Coins — pulls server's coins column and merges via max(local, server).
    try {
      unawaited(getIt<CoinsCubit>().syncWithBackend());
    } catch (_) {}

    // High score — same pattern; pulls user.high_score and bumps the
    // local DB via the never-decrease guard. The settings-table stream
    // propagates into GameSettingsCubit state.
    try {
      unawaited(getIt<GameSettingsCubit>().syncWithBackend());
    } catch (_) {}

    // Multiplayer settlements — the repair pass for a match whose result
    // never reached this device. Rewards used to be credited purely as a
    // reaction to the GameEnded broadcast, so a socket that died at the wrong
    // moment lost them with nothing recording that anything was owed. Applying
    // is guarded by a local ledger, so running this on every sign-in cannot
    // pay anything twice.
    try {
      unawaited(getIt<MultiplayerSettlementService>().syncPending());
    } catch (_) {}
  }

  /// Sign in with Google
  Future<bool> signInWithGoogle({bool reuseLinkCredential = false}) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final result = await _userService.signInWithGoogle(
        reuseLinkCredential: reuseLinkCredential,
      );

      if (result) {
        _analytics.trackSignInGoogle();
        final uid = _userService.currentUser?.uid;
        _analytics.setUserId(uid);
        _analytics.setUserProperties(authMethod: 'google');

        // Consume the IsNewUser flag from the auth response. The
        // FirstTimeAuthScreen reads this off state and routes to
        // /username-setup before /home for brand-new accounts.
        final needsSetup = _userService.consumeJustLoadedNewUser();
        emit(state.copyWith(needsUsernameSetup: needsSetup));
      } else {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: 'Google sign-in failed',
          ),
        );
      }

      return result;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Sign in with Apple (iOS/macOS — App Store Guideline 4.8 companion to
  /// the Google option).
  Future<bool> signInWithApple() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final result = await _userService.signInWithApple();

      if (result) {
        _analytics.trackSignInApple();
        final uid = _userService.currentUser?.uid;
        _analytics.setUserId(uid);
        _analytics.setUserProperties(authMethod: 'apple');

        // Same as Google: brand-new accounts route through /username-setup.
        final needsSetup = _userService.consumeJustLoadedNewUser();
        emit(state.copyWith(needsUsernameSetup: needsSetup));
      } else {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: 'Apple sign-in failed',
          ),
        );
      }

      return result;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Sign in anonymously (guest mode)
  Future<bool> signInAnonymously() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final result = await _userService.signInAnonymously();

      if (result) {
        _analytics.trackSignInAnonymous();
        final uid = _userService.currentUser?.uid;
        _analytics.setUserId(uid);
        _analytics.setUserProperties(authMethod: 'anonymous');

        // Same first-time-account path applies to anonymous sign-in —
        // anonymous users get a generated username too and benefit
        // from picking their own.
        final needsSetup = _userService.consumeJustLoadedNewUser();
        emit(state.copyWith(needsUsernameSetup: needsSetup));
      } else {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: 'Anonymous sign-in failed',
          ),
        );
      }

      return result;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Sign in with email/password. Returns true on success. On failure,
  /// emits an errorMessage containing the FirebaseAuthException code so
  /// the UI can map it to a user-friendly inline error.
  Future<bool> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.signInWithEmailPassword(
        email: email,
        password: password,
      );
      if (ok) {
        _analytics.trackSignInEmail();
        _analytics.setUserId(_userService.currentUser?.uid);
        _analytics.setUserProperties(authMethod: 'email');
        final needsSetup = _userService.consumeJustLoadedNewUser();
        emit(state.copyWith(needsUsernameSetup: needsSetup));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: 'sign-in failed'));
      }
      return ok;
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Create a brand-new email/password account.
  Future<bool> createAccountWithEmailPassword({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.createAccountWithEmailPassword(
        email: email,
        password: password,
      );
      if (ok) {
        _analytics.trackSignInEmail();
        _analytics.setUserId(_userService.currentUser?.uid);
        _analytics.setUserProperties(authMethod: 'email');
        final needsSetup = _userService.consumeJustLoadedNewUser();
        emit(state.copyWith(needsUsernameSetup: needsSetup));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: 'sign-up failed'));
      }
      return ok;
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Link the current anonymous account to a new email/password credential.
  /// Same UID = same backend user row, so progress is preserved.
  Future<bool> linkAnonymousToEmailPassword({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToEmailPassword(
        email: email,
        password: password,
      );
      if (ok) {
        _analytics.setUserProperties(authMethod: 'email');
        // After linking the cubit's user reference should refresh from
        // the service — the listener picks up the change but we emit
        // here too for snappy UI feedback.
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      }
      return ok;
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Link the current anonymous account to a Google sign-in.
  Future<bool> linkAnonymousToGoogle() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToGoogle();
      if (ok) {
        _analytics.setUserProperties(authMethod: 'google');
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      }
      return ok;
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Connect a real account to whatever guest session is active, picking the
  /// right mechanism automatically.
  ///
  /// Every "upgrade your account" surface should call this rather than the
  /// link methods directly. A Firebase anonymous user gets `linkWithCredential`
  /// so the UID (and the backend account hanging off it) is preserved; an
  /// offline guest — which has no Firebase user at all and is the default
  /// identity under play-first onboarding — gets a plain sign-in, which
  /// preserves local Drift progress via the `is_new_user` path in SyncEngine.
  ///
  /// Without this branch, offline guests hit `linkAnonymousToGoogle`'s
  /// `!user.isAnonymous` guard and saw a bare "link failed" on every upgrade
  /// prompt.
  /// Firebase codes meaning "the credential you picked already belongs to a
  /// different account". Linking can NEVER succeed for these, so retrying or
  /// surfacing an error is a dead end — the only way forward is a plain
  /// sign-in to the account that already owns the credential.
  ///
  /// This is the returning-user case and it is not rare: reinstall the app,
  /// play as a guest, get silently upgraded to a Firebase anonymous account,
  /// then tap "Sign in with Google" for the Google account you have used for
  /// a year. `canLinkCredential` is true (we ARE anonymous), so the link path
  /// is taken, and Firebase rejects it with `credential-already-in-use`.
  /// Before this fallback that surfaced as a bare "link failed" and the user
  /// simply could not get back into their own account.
  static const Set<String> _credentialOwnedElsewhere = {
    'credential-already-in-use',
    'email-already-in-use',
    'account-exists-with-different-credential',
  };

  /// [confirmAccountSwitch] is asked before any path that would leave this
  /// device's progress behind, and a `false` answer aborts the sign-in.
  ///
  /// Two such paths exist, and they are not equally knowable:
  ///
  ///  * An offline guest has no anonymous UID to link onto, so a plain
  ///    sign-in is the only option and the destination account MIGHT already
  ///    exist. We cannot tell until the backend answers, which is after the
  ///    point of no return — so we ask first.
  ///  * An anonymous user normally LINKS, which preserves everything. Only
  ///    when the credential turns out to belong to someone else does it
  ///    become a switch — and there we know for certain, so the question is
  ///    asked with the answer already in hand.
  ///
  /// Passing null keeps the old silent behaviour, which is only correct for
  /// callers with no UI to ask from.
  Future<bool> connectAccountWithGoogle({
    Future<bool> Function()? confirmAccountSwitch,
  }) async {
    if (!_userService.canLinkCredential) {
      if (confirmAccountSwitch != null && !await confirmAccountSwitch()) {
        emit(state.copyWith(isLoading: false));
        return false;
      }
      return signInWithGoogle();
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToGoogle();
      if (ok) {
        _analytics.setUserProperties(authMethod: 'google');
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
        return true;
      }
      emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      return false;
    } on FirebaseAuthException catch (e) {
      if (_credentialOwnedElsewhere.contains(e.code)) {
        AppLogger.info(
          'Link rejected (${e.code}) — that Google account already exists; '
          'falling back to a plain sign-in',
        );
        // Now we KNOW it is a switch: Firebase just told us the credential
        // belongs to another account. Confirm before leaving this device's
        // progress behind.
        if (confirmAccountSwitch != null && !await confirmAccountSwitch()) {
          emit(state.copyWith(isLoading: false));
          return false;
        }
        // The player already picked this Google account for the link: sign
        // in with that credential rather than showing the picker again.
        return signInWithGoogle(reuseLinkCredential: true);
      }
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Email counterpart to [connectAccountWithGoogle], for signing in to an
  /// account that may or may not already exist.
  ///
  /// The upgrade sheet always routed email through the link-only path, which
  /// broke both ends of the guest population: an offline guest has no Firebase
  /// anonymous user to link ONTO, and an anonymous user entering the
  /// credentials of an email account they already own got
  /// `credential-already-in-use` with no way forward. Google and Apple both
  /// picked the right mechanism automatically; email did not.
  Future<bool> connectAccountWithEmailPassword({
    required String email,
    required String password,
    Future<bool> Function()? confirmAccountSwitch,
  }) async {
    if (!_userService.canLinkCredential) {
      if (confirmAccountSwitch != null && !await confirmAccountSwitch()) {
        emit(state.copyWith(isLoading: false));
        return false;
      }
      return signInWithEmailPassword(email: email, password: password);
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToEmailPassword(
        email: email,
        password: password,
      );
      if (ok) {
        _analytics.setUserProperties(authMethod: 'email');
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
        return true;
      }
      emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      return false;
    } on FirebaseAuthException catch (e) {
      if (_credentialOwnedElsewhere.contains(e.code)) {
        AppLogger.info(
          'Email link rejected (${e.code}) — that account already exists; '
          'falling back to a plain sign-in',
        );
        if (confirmAccountSwitch != null && !await confirmAccountSwitch()) {
          emit(state.copyWith(isLoading: false));
          return false;
        }
        return signInWithEmailPassword(email: email, password: password);
      }
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Create-account counterpart to [connectAccountWithEmailPassword]. Links
  /// the new credential onto an anonymous UID when there is one to preserve,
  /// and creates a standalone account otherwise.
  Future<bool> connectAccountCreateWithEmailPassword({
    required String email,
    required String password,
  }) async {
    if (!_userService.canLinkCredential) {
      return createAccountWithEmailPassword(email: email, password: password);
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToEmailPassword(
        email: email,
        password: password,
      );
      if (ok) {
        _analytics.setUserProperties(authMethod: 'email');
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
        return true;
      }
      emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      return false;
    } on FirebaseAuthException catch (e) {
      // Creating with an address that already has an account is a sign-in in
      // disguise; anything else stays an error the form should show.
      if (_credentialOwnedElsewhere.contains(e.code)) {
        AppLogger.info(
          'Email create-and-link rejected (${e.code}) — signing in instead',
        );
        return signInWithEmailPassword(email: email, password: password);
      }
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Apple counterpart to [connectAccountWithGoogle].
  Future<bool> connectAccountWithApple({
    Future<bool> Function()? confirmAccountSwitch,
  }) async {
    if (!_userService.canLinkCredential) {
      if (confirmAccountSwitch != null && !await confirmAccountSwitch()) {
        emit(state.copyWith(isLoading: false));
        return false;
      }
      return signInWithApple();
    }

    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToApple();
      if (ok) {
        _analytics.setUserProperties(authMethod: 'apple');
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
        return true;
      }
      emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      return false;
    } on FirebaseAuthException catch (e) {
      if (_credentialOwnedElsewhere.contains(e.code)) {
        AppLogger.info(
          'Link rejected (${e.code}) — falling back to a plain Apple sign-in',
        );
        if (confirmAccountSwitch != null && !await confirmAccountSwitch()) {
          emit(state.copyWith(isLoading: false));
          return false;
        }
        return signInWithApple();
      }
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Link the current anonymous account to an Apple sign-in.
  Future<bool> linkAnonymousToApple() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final ok = await _userService.linkAnonymousToApple();
      if (ok) {
        _analytics.setUserProperties(authMethod: 'apple');
        emit(state.copyWith(user: _userService.currentUser, isLoading: false));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: 'link failed'));
      }
      return ok;
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      return false;
    }
  }

  /// Send a Firebase password-reset email. Returns true if accepted.
  Future<bool> sendPasswordResetEmail(String email) async {
    try {
      await _userService.sendPasswordResetEmail(email);
      return true;
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(errorMessage: e.code));
      return false;
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
      return false;
    }
  }

  /// Clear the needs-username-setup flag once the setup screen is done.
  void clearNeedsUsernameSetup() {
    if (state.needsUsernameSetup) {
      emit(state.copyWith(needsUsernameSetup: false));
    }
  }

  /// Sign out
  ///
  /// Eagerly clears the local user object so screens that branch on
  /// [AuthState.isSignedIn] / [AuthState.isAnonymous] stop showing stale
  /// data the moment the user confirms sign-out. Navigation to the sign-in
  /// screen is the responsibility of whichever screen initiated logout
  /// (typically the profile screen via a BlocListener watching for the
  /// transition to AuthStatus.unauthenticated).
  Future<void> signOut() async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      isLoading: true,
      clearUser: true,
      clearError: true,
    ));

    try {
      await _userService.signOut();
      _analytics.trackSignOut();
      _analytics.setUserId(null);

      // Reset the notification backend-integration latch so that the next
      // sign-in re-registers the FCM token under the new user identity.
      // Without this, the latch (set true after the previous session's
      // successful registration) blocks the re-init path entirely.
      NotificationService().resetBackendIntegration();

      // Reset the first-time-setup flag so a closed-and-reopened app routes
      // back through FirstTimeAuthScreen instead of silently re-creating a
      // guest user via initialize()'s offline-guest fallback. The user
      // explicitly asked to be signed out — they should re-pick Guest vs
      // Google on next launch.
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('first_time_setup_complete', false);
      } catch (_) {
        // Best-effort; not critical if it fails.
      }
      emit(state.copyWith(isFirstTimeUser: true));
      // The user service listener will emit the final unauthenticated state.
    } catch (e) {
      // Even on error, finalise as unauthenticated so the UI can navigate
      // away — a half-signed-out state is worse than an explicit sign-out.
      emit(state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  /// Permanently delete the account (App Store Guideline 5.1.1(v)).
  ///
  /// Returns true when the backend confirmed the deletion. On failure the
  /// user stays signed in (status reverts to authenticated) so the profile
  /// screen can show an error and let them retry. On success the same
  /// post-teardown housekeeping as [signOut] runs and the user-service
  /// listener emits the final unauthenticated state, which triggers the
  /// caller's BlocListener navigation back to the sign-in screen.
  Future<bool> deleteAccount() async {
    emit(state.copyWith(status: AuthStatus.loading, isLoading: true, clearError: true));

    try {
      final deleted = await _userService.deleteAccount();
      if (!deleted) {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          isLoading: false,
          errorMessage:
              'Could not delete your account. Check your connection and try again.',
        ));
        return false;
      }

      _analytics.trackSignOut();
      _analytics.setUserId(null);
      NotificationService().resetBackendIntegration();

      // Same rationale as signOut(): route the next launch through
      // FirstTimeAuthScreen instead of silently re-creating a guest.
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('first_time_setup_complete', false);
      } catch (_) {
        // Best-effort; not critical if it fails.
      }
      emit(state.copyWith(isFirstTimeUser: true, clearUser: true));
      // The user service listener will emit the final unauthenticated state.
      return true;
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        isLoading: false,
        errorMessage: e.toString(),
      ));
      return false;
    }
  }

  /// Update username
  Future<bool> updateUsername(String newUsername) async {
    try {
      final result = await _userService.updateUsername(newUsername);
      return result;
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
      return false;
    }
  }

  /// Update guest username
  Future<bool> updateGuestUsername(String newUsername) async {
    try {
      final result = await _userService.updateGuestUsername(newUsername);
      return result;
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
      return false;
    }
  }

  /// Update authenticated username
  Future<bool> updateAuthenticatedUsername(String newUsername) async {
    try {
      final result = await _userService.updateAuthenticatedUsername(
        newUsername,
      );
      if (result) {
        // Re-emit state so widgets bound to AuthState see the new
        // username immediately. The service updated _currentUser in
        // memory but Bloc state needs a copyWith to push through.
        emit(state.copyWith(user: _userService.currentUser));
      }
      return result;
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
      return false;
    }
  }

  /// Pull the latest profile from the backend and re-emit AuthState.
  /// Useful when entering screens that depend on fresh user data — e.g.
  /// after a deploy that backfilled NULL usernames, the cached
  /// UnifiedUser would still show a missing username until this is called.
  Future<void> refreshUserFromBackend() async {
    final ok = await _userService.refreshFromBackend();
    if (ok && _userService.currentUser != null) {
      emit(state.copyWith(user: _userService.currentUser));
    }
  }

  /// Update game stats
  Future<void> updateGameStats({
    int? newHighScore,
    int? gamesPlayed,
    int? totalScore,
    int? level,
  }) async {
    await _userService.updateGameStats(
      newHighScore: newHighScore,
      gamesPlayed: gamesPlayed,
      totalScore: totalScore,
      level: level,
    );
  }

  /// Check if this is a first-time user
  Future<bool> _isFirstTimeUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return !(prefs.getBool('first_time_setup_complete') ?? false);
    } catch (e) {
      return true;
    }
  }

  /// Mark first-time setup as complete
  Future<void> markFirstTimeSetupComplete() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('first_time_setup_complete', true);
      emit(state.copyWith(isFirstTimeUser: false));
    } catch (e) {
      // Ignore error, not critical
    }
  }

  /// Clear any error message
  void clearError() {
    emit(state.copyWith(clearError: true));
  }

  @override
  Future<void> close() {
    if (_userServiceListener != null) {
      _userService.removeListener(_userServiceListener!);
    }
    return super.close();
  }
}
