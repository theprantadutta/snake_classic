import 'package:flutter_test/flutter_test.dart';
import 'package:signalr_netcore/errors.dart';
import 'package:snake_classic/services/multiplayer/hub_auth.dart';

/// The Versus hub's login: renewed silently, never a sign-in prompt
/// (owner's rule, 2026-11-29). An expired or missing JWT used to reach
/// /hubs/game/negotiate as-is and get a 401 the player saw as "unreachable".
void main() {
  late String? token;
  late bool fresh;
  late int renewCalls;
  late int discardCalls;
  late String? tokenAfterRenew;

  HubAuth auth() => HubAuth(
        isFresh: () => fresh,
        token: () => token,
        renew: () async {
          renewCalls++;
          if (tokenAfterRenew != null) {
            token = tokenAfterRenew;
            fresh = true;
            return true;
          }
          return false;
        },
        discard: () async {
          discardCalls++;
          token = null;
          fresh = false;
        },
      );

  setUp(() {
    token = 'old';
    fresh = true;
    renewCalls = 0;
    discardCalls = 0;
    tokenAfterRenew = 'new';
  });

  group('tokenForConnect', () {
    test('a fresh token is used as-is, with no renewal', () async {
      expect(await auth().tokenForConnect(), 'old');
      expect(renewCalls, 0);
    });

    test('an expired token is renewed before connecting', () async {
      fresh = false;
      expect(await auth().tokenForConnect(), 'new');
      expect(renewCalls, 1);
    });

    test('a missing token (guest whose login never finished) is renewed',
        () async {
      token = null;
      fresh = false;
      expect(await auth().tokenForConnect(), 'new');
    });

    test('a failed renewal never throws; it hands over what is there',
        () async {
      fresh = false;
      token = null;
      tokenAfterRenew = null;
      expect(await auth().tokenForConnect(), '');
    });

    test('a renewal that throws is swallowed', () async {
      fresh = false;
      final a = HubAuth(
        isFresh: () => false,
        token: () => 'stale',
        renew: () async => throw Exception('offline'),
        discard: () async {},
      );
      expect(await a.tokenForConnect(), 'stale');
    });
  });

  group('renewAfterRejection', () {
    test('drops the refused token and re-mints it, even when it looked fresh',
        () async {
      // The server refused a token that has not reached its expiry yet.
      expect(await auth().renewAfterRejection(), isTrue);
      expect(discardCalls, 1);
      expect(renewCalls, 1);
      expect(token, 'new');
    });

    test('false when no new token could be had (caller stops retrying)',
        () async {
      tokenAfterRenew = null;
      expect(await auth().renewAfterRejection(), isFalse);
    });
  });

  group('isAuthFailure', () {
    test('a 401 from negotiate is a login failure', () {
      expect(HubAuth.isAuthFailure(HttpError('Unauthorized', 401)), isTrue);
      expect(
        HubAuth.isAuthFailure(
            Exception('Failed to complete negotiation with the server: 401: ')),
        isTrue,
      );
    });

    test('unreachable hosts and other errors are not', () {
      expect(HubAuth.isAuthFailure(HttpError('Bad gateway', 502)), isFalse);
      expect(HubAuth.isAuthFailure(TimeoutError('timed out after 4010 ms')),
          isFalse);
      expect(HubAuth.isAuthFailure(Exception('SocketException: failed host lookup')),
          isFalse);
    });
  });
}
