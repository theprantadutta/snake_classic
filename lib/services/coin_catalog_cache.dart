import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/coin_cosmetic.dart';
import 'package:snake_classic/utils/logger.dart';

/// The last coin price list the server sent, kept on the device so an
/// offline cold start still shows coin prices, the goal line and the gold
/// dots (the list used to live only in memory, so offline the coin shop
/// was empty until the next online launch).
///
/// A cache of public, server-owned data, not player state: device-only
/// SharedPreferences, never synced (like `TuningService`'s cached
/// document). Buying still needs the server, which charges its own current
/// price; a weekly pick whose week has ended is read back at its ladder
/// price ([CoinCosmeticOffer.asOf]).
class CoinCatalogCache {
  CoinCatalogCache([SharedPreferences? prefs]) : _prefs = prefs;

  static const String key = 'coin_catalog_cache_v1';

  SharedPreferences? _prefs;

  Future<SharedPreferences> get _store async =>
      _prefs ??= await SharedPreferences.getInstance();

  Future<void> save(List<CoinCosmeticOffer> offers) async {
    try {
      final prefs = await _store;
      await prefs.setString(
        key,
        // Prices only: the server's per-account `owned` flag is dropped so
        // it can't leak into another account signed in on this device.
        // The device's own ownership (PremiumState.ownsCoinOffer) still
        // hides what the current player owns.
        jsonEncode([for (final o in offers) o.copyWith(owned: false).toJson()]),
      );
    } catch (e) {
      AppLogger.error('Could not cache the coin catalog', e);
    }
  }

  /// The cached list as it stands at [now], or null when there is none or
  /// it can't be read.
  Future<List<CoinCosmeticOffer>?> load({DateTime? now}) async {
    try {
      final prefs = await _store;
      final raw = prefs.getString(key);
      if (raw == null) return null;
      final offers = CoinCosmeticOffer.parseList(jsonDecode(raw));
      if (offers == null) return null;
      final at = now ?? DateTime.now();
      return [for (final o in offers) o.asOf(at)];
    } catch (e) {
      AppLogger.error('Could not read the cached coin catalog', e);
      return null;
    }
  }
}
