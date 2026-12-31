import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/game/race/race_food_order.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/services/daily_board_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await DailyBoardBest.instance.clear();
    DailyBoardService.forget();
  });

  group('the board of a day', () {
    test('turns at midnight UTC, wherever the phone is', () {
      final before = DateTime.utc(2027, 1, 26, 23, 59);
      expect(DailyBoard.dayOf(before), '2027-01-26');
      expect(DailyBoard.dayOf(before.toLocal()), '2027-01-26');
      expect(
        DailyBoard.dayOf(before.add(const Duration(minutes: 1))),
        '2027-01-27',
      );
      expect(DailyBoard.yesterday(DateTime.utc(2027, 1, 1)), '2026-12-31');
    });

    // A change here means two app versions play different boards in the same
    // ranking. See DailyBoard: it needs a new version in the seed text.
    test('never changes for a day that has been played', () {
      final food = RaceFoodOrder(DailyBoard.seedFor('2027-01-26'));
      final snake = Snake.initial();
      final first = [
        for (var i = 0; i < 6; i++) food.next(DailyBoard.size, DailyBoard.size, snake),
      ];
      expect(DailyBoard.seedFor('2027-01-26'), 27202005);
      expect(
        [for (final f in first) '${f.position.x},${f.position.y} ${f.type.name}'],
        ['3,3 normal', '13,10 special', '18,13 normal', '9,4 normal', '13,15 special', '2,19 normal'],
      );
    });

    test('is another one every day', () {
      final seeds = {
        for (var d = 0; d < 400; d++)
          DailyBoard.seedFor(
            DailyBoard.dayOf(DateTime.utc(2027).add(Duration(days: d))),
          ),
      };
      expect(seeds, hasLength(400));
    });
  });

  test('only the best waiting run of each day is sent', () {
    final sent = DailyBoard.bestPerDay([
      {'day': 'a', 'score': 10},
      {'day': 'a', 'score': 90},
      {'day': 'b', 'score': 5},
      {'day': 'a', 'score': 40},
    ]);
    expect(sent, [
      {'day': 'a', 'score': 90},
      {'day': 'b', 'score': 5},
    ]);
  });

  test('the best on this phone starts over with every board', () async {
    final best = DailyBoardBest.instance;
    await best.offer('2027-01-26', 120);
    await best.offer('2027-01-26', 80);
    expect(best.scoreOn('2027-01-26'), 120);
    expect(best.triesOn('2027-01-26'), 2);
    expect(best.scoreOn('2027-01-27'), 0);

    await best.offer('2027-01-27', 30);
    // A run begun before midnight ends after the new board was played.
    await best.offer('2027-01-26', 500);
    expect(best.scoreOn('2027-01-27'), 30);

    await best.initialize();
    expect(best.scoreOn('2027-01-27'), 30);
  });

  test('beating your best on the board is called out once', () {
    final run = RaceRun(
      dailyDay: '2027-01-26',
      seed: 1,
      boardWidth: 20,
      boardHeight: 20,
      startBody: Snake.initial().body,
      bestScore: 100,
    );
    expect(run.moment(100, atMs: 1000), isNull);
    expect(run.moment(110, atMs: 2000), RaceMoment.newBest);
    expect(run.moment(120, atMs: 3000), isNull);
    expect(run.gap(120), isNull);
  });

  group('the ranking after a run', () {
    Map<String, dynamic> answer({int? score, int? rank}) => {
      'day': '2027-01-26',
      'entries': [
        {'rank': 1, 'user_id': 'u1', 'username': 'ada', 'score': 900},
      ],
      'current_user_rank': rank,
      'current_user_score': score,
      'total_players': 12,
    };

    test('is asked again until the server knows the run', () {
      fakeAsync((async) {
        DailyBoardBest.instance.offer('2027-01-26', 200);
        var asked = 0;
        DailyBoardRanking? got;
        DailyBoardService(
          push: () async {},
          fetch: (_) async =>
              ++asked < 3 ? answer() : answer(score: 200, rank: 7),
        ).load('2027-01-26', tries: 5).then((r) => got = r);
        async.elapse(const Duration(seconds: 10));
        expect(asked, 3);
        expect(got?.myRank, 7);
        expect(got?.players, 12);
        expect(got?.entries.single.name, 'ada');
      });
    });

    test('a push that hangs or fails still shows the ranking', () {
      fakeAsync((async) {
        DailyBoardBest.instance.offer('2027-01-26', 200);
        for (final push in <Future<void> Function()>[
          () => Future.delayed(const Duration(minutes: 5)),
          () async => throw StateError('offline'),
        ]) {
          DailyBoardRanking? got;
          DailyBoardService(
            push: push,
            fetch: (_) async => answer(),
          ).load('2027-01-26').then((r) => got = r);
          async.elapse(const Duration(seconds: 5));
          expect(got, isNotNull);
        }
        async.flushTimers();
      });
    });

    test('is null when there is no answer', () async {
      final got = await DailyBoardService(
        push: () async {},
        fetch: (_) async => null,
      ).load('2027-01-26');
      expect(got, isNull);
      expect(DailyBoardService.lastSeen('2027-01-26'), isNull);
    });
  });
}
