import 'dart:math' as math;

import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/race/race_trace.dart';
import 'package:snake_classic/models/position.dart';

/// Something worth telling the player in the middle of a race.
enum RaceMoment {
  /// Passed the rival after having been behind it.
  tookLead,

  /// The rival's recording ended and the player is still going.
  rivalDone,

  /// Beat the best score on this course.
  newBest,
}

/// One Race Your Best run: Classic rules on a fixed course, against a
/// see-through replay of an earlier run of the player's on it.
///
/// The rival is only ever drawn and compared with. It is not on the board as
/// far as the rules are concerned, so it can't block or kill anyone.
class RaceRun {
  RaceRun({
    required this.seed,
    required int boardWidth,
    required int boardHeight,
    required List<Position> startBody,
    this.course = 0,
    this.dailyDay,
    this.rival,
    int? bestScore,
  })  : bestScore = bestScore ?? rival?.finalScore ?? 0,
        recorder = RaceRecorder(
          seed: seed,
          boardWidth: boardWidth,
          boardHeight: boardHeight,
          startBody: startBody,
        );

  final int seed;
  final int course;

  /// Set when this is a run on the shared daily board (`2027-01-26`): the
  /// same rules, but ranked against everyone and with nobody to chase.
  final String? dailyDay;
  bool get isDaily => dailyDay != null;

  /// The run raced against (the best or the last one on this course), or null
  /// when this run sets the pace.
  final RaceTrace? rival;

  /// The best score on this course before this run.
  final int bestScore;
  final RaceRecorder recorder;

  /// Wins in a row including this run. Set when the run ends.
  int streak = 0;

  /// Play time. Stopped while the game is paused and once it has ended.
  final Stopwatch clock = Stopwatch();

  int get ms => clock.elapsedMilliseconds;

  /// Points ahead (+) or behind (-) the rival at this moment. Null with
  /// nobody to race.
  int? gap(int score) {
    final r = rival;
    return r == null ? null : score - r.scoreAt(ms);
  }

  /// The final margin over the rival. Null with nobody to race.
  int? margin(int score) {
    final r = rival;
    return r == null ? null : score - r.finalScore;
  }

  bool won(int score) => (margin(score) ?? 0) > 0;

  /// Whether [score] becomes the best on this course.
  bool beats(int score) => score > bestScore;

  int bestWith(int score) => math.max(score, bestScore);

  RaceTrace? _result;

  /// This run as recorded. Only ask once it has ended.
  RaceTrace? get result => _result ??= recorder.finish();

  bool _behind = false;
  bool _rivalDoneSaid = false;
  bool _newBestSaid = false;
  int _lastLeadMs = -_leadGapMs;

  /// Two snakes eating in turn swap the lead all the time: say it now and
  /// then, not every time.
  static const int _leadGapMs = 10000;

  /// Asked once per tick; each moment comes back at most once (taking the
  /// lead: at most every ten seconds).
  RaceMoment? moment(int score, {int? atMs}) {
    final now = atMs ?? ms;
    if (!_newBestSaid && bestScore > 0 && score > bestScore) {
      _newBestSaid = true;
      _behind = false;
      return RaceMoment.newBest;
    }
    final r = rival;
    if (r == null) return null;
    if (!_rivalDoneSaid && now > r.durationMs) {
      _rivalDoneSaid = true;
      if (score <= r.finalScore) return RaceMoment.rivalDone;
    }
    final gap = score - r.scoreAt(now);
    if (gap < 0) {
      _behind = true;
    } else if (gap > 0 && _behind) {
      _behind = false;
      if (now - _lastLeadMs >= _leadGapMs) {
        _lastLeadMs = now;
        return RaceMoment.tookLead;
      }
    }
    return null;
  }
}

/// The races kept on this device (never synced, like replays): per board size
/// three courses, each with its best and its last run, plus what the player
/// picked last.
class RaceStore {
  RaceStore._();

  static const int courses = 3;

  static SharedPreferences? _prefs;

  static Future<void> warmUp() async =>
      _prefs ??= await SharedPreferences.getInstance();

  static const _courseKey = 'race_course_v1';
  static const _versusLastKey = 'race_versus_last_v1';
  static const _streakKey = 'race_streak_v1';

  static int get course =>
      (_prefs?.getInt(_courseKey) ?? 0).clamp(0, courses - 1);
  static Future<void> setCourse(int value) async =>
      (await _ready()).setInt(_courseKey, value);

  /// Race the last run instead of the best one.
  static bool get versusLast => _prefs?.getBool(_versusLastKey) ?? false;
  static Future<void> setVersusLast(bool value) async =>
      (await _ready()).setBool(_versusLastKey, value);

  static int get streak => _prefs?.getInt(_streakKey) ?? 0;
  static Future<void> setStreak(int value) async =>
      (await _ready()).setInt(_streakKey, value);

  static Future<SharedPreferences> _ready() async {
    await warmUp();
    return _prefs!;
  }

  static String _key(String kind, int width, int height, int course) =>
      'race_${kind}_v1_${width}x$height${course == 0 ? '' : '_c$course'}';

  static RaceTrace? _read(String kind, int width, int height, int course) {
    final trace = RaceTrace.tryDecode(
      _prefs?.getString(_key(kind, width, height, course)),
    );
    return trace?.boardWidth == width && trace?.boardHeight == height
        ? trace
        : null;
  }

  /// Null when there is none yet (or [warmUp] never ran). [course] defaults
  /// to the picked one.
  static RaceTrace? best(int width, int height, {int? course}) =>
      _read('best', width, height, course ?? RaceStore.course);

  /// The last run on the course's present food order.
  static RaceTrace? last(int width, int height, {int? course}) {
    final c = course ?? RaceStore.course;
    final trace = _read('last', width, height, c);
    return trace != null && trace.seed == best(width, height, course: c)?.seed
        ? trace
        : null;
  }

  static Future<void> save(
    RaceTrace trace, {
    required int course,
    required bool isBest,
  }) async {
    final prefs = await _ready();
    final raw = trace.encode();
    final w = trace.boardWidth;
    final h = trace.boardHeight;
    if (isBest) await prefs.setString(_key('best', w, h, course), raw);
    await prefs.setString(_key('last', w, h, course), raw);
  }

  /// Forget a course: its next race gets a new food order and sets the pace.
  static Future<void> clear(int width, int height, int course) async {
    final prefs = await _ready();
    await prefs.remove(_key('best', width, height, course));
    await prefs.remove(_key('last', width, height, course));
  }
}
