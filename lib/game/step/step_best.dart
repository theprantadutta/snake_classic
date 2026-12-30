import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/logger.dart';

/// The best Step mode score on this phone. Device-only, never synced: Step
/// mode is not ranked and must not touch the real best score.
class StepBest {
  StepBest._();

  static final StepBest instance = StepBest._();

  static const _key = 'step_best_v1';

  int _best = 0;
  int get value => _best;

  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _best = prefs.getInt(_key) ?? 0;
    } catch (e) {
      AppLogger.warning('StepBest load failed: $e');
    }
  }

  /// Keeps [score] if it beats the best.
  Future<void> offer(int score) async {
    if (score <= _best) return;
    _best = score;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_key, score);
    } catch (e) {
      AppLogger.warning('StepBest save failed: $e');
    }
  }
}
