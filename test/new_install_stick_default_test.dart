import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/presentation/bloc/game/game_settings_cubit.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/utils/constants.dart';

/// The floating stick is the default for NEW installs only (owner,
/// 2026-12-12). Anyone who installed earlier keeps their controls.
void main() {
  late AppDatabase db;

  Future<GameSettingsCubit> cubitWith(Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues(prefs);
    FirstRunService().resetForTest();
    await FirstRunService().initialize();
    final cubit = GameSettingsCubit(StorageService());
    addTearDown(cubit.close);
    return cubit;
  }

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await StorageService().initialize(db);
  });

  tearDown(() => db.close());

  test('a fresh install gets the stick, once', () async {
    final cubit = await cubitWith({});
    expect(await cubit.applyNewInstallStickDefault(false, ControlLayout.dPad), isTrue);
    expect(await StorageService().isDPadEnabled(), isTrue);
    expect(await StorageService().getControlLayout(), ControlLayout.joystick);

    // A later swipe choice is never overridden.
    await StorageService().setDPadEnabled(false);
    expect(await cubit.applyNewInstallStickDefault(false, ControlLayout.dPad), isFalse);
    expect(await StorageService().isDPadEnabled(), isFalse);
  });

  test('an existing player who has played keeps swipe', () async {
    final cubit = await cubitWith({'first_run_games_started': 12});
    expect(await cubit.applyNewInstallStickDefault(false, ControlLayout.dPad), isFalse);
    expect(await StorageService().isDPadEnabled(), isFalse);
  });

  test('a player who saw the controls intro keeps their pick', () async {
    final cubit = await cubitWith({'controls_intro_seen_v1': true});
    expect(await cubit.applyNewInstallStickDefault(false, ControlLayout.dPad), isFalse);
    expect(await StorageService().isDPadEnabled(), isFalse);
  });

  test('a fresh install that already chose a control keeps it', () async {
    final cubit = await cubitWith({});
    expect(await cubit.applyNewInstallStickDefault(true, ControlLayout.turnButtons), isFalse);
  });
}
