import 'package:signalr_netcore/errors.dart' show HttpError;

/// The Versus hub's login token, renewed silently.
///
/// The hub used to send whatever JWT was stored (or an empty string when
/// there was none), without checking it. An expired or missing token got a
/// 401 on /hubs/game/negotiate (about 1 connect in 10 on 2026-11-28), and the
/// player saw "unreachable" while REST calls kept working, because those
/// re-mint the JWT on a 401 and the hub never did.
///
/// Owner's rule: a player is never asked to sign in again because a token
/// ran out. So this renews the backend session from the Firebase sign-in
/// (UnifiedUserService.ensureBackendSession) before connecting and on every
/// reconnect, and never surfaces a sign-in prompt.
class HubAuth {
  HubAuth({
    required this._isFresh,
    required this._token,
    required this._renew,
    required this._discard,
  });

  final bool Function() _isFresh;
  final String? Function() _token;
  final Future<bool> Function() _renew;

  /// Drops the stored token, as a REST 401 does, so a token the server
  /// refused (but which has not reached its expiry) is re-minted rather
  /// than reused.
  final Future<void> Function() _discard;

  /// The token to hand SignalR: renewed first if missing or about to expire.
  /// SignalR calls this for the first negotiate and again for every
  /// automatic reconnect, so a long session picks up a new token too.
  /// Never throws; a failed renewal returns what is there (possibly empty)
  /// and the server's 401 is handled by the caller.
  Future<String> tokenForConnect() async {
    if (!_isFresh()) {
      try {
        await _renew();
      } catch (_) {}
    }
    return _token() ?? '';
  }

  /// One silent renewal after the server refused the token. True when a
  /// usable token is now in hand, so the caller may retry once.
  Future<bool> renewAfterRejection() async {
    try {
      await _discard();
      await _renew();
    } catch (_) {}
    final t = _token();
    return _isFresh() && t != null && t.isNotEmpty;
  }

  /// Whether a connect failure was the server refusing the login (as
  /// opposed to the host being unreachable). signalr_netcore reports a
  /// failed negotiate as an HttpError carrying the status code.
  static bool isAuthFailure(Object error) {
    if (error is HttpError) return error.statusCode == 401;
    // A failed negotiate may arrive wrapped in a general error whose text
    // carries the inner HttpError ("401: Unauthorized").
    final text = error.toString().toLowerCase();
    return RegExp(r'\b401\b').hasMatch(text) || text.contains('unauthorized');
  }
}
