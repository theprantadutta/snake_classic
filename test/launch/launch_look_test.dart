import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/launch/launch_look.dart';
import 'package:snake_classic/utils/constants.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    LaunchLook.resetForTest();
  });

  test('a fresh install starts in Classic and the device language', () async {
    await LaunchLook.load();
    expect(LaunchLook.theme, GameTheme.classic);
    expect(LaunchLook.localeCode, isNull);
  });

  test('every theme and a language survive a restart', () async {
    for (final theme in GameTheme.values) {
      await LaunchLook.rememberTheme(theme);
      await LaunchLook.rememberLocale('hi');
      LaunchLook.resetForTest();
      await LaunchLook.load();
      expect(LaunchLook.theme, theme);
      expect(LaunchLook.localeCode, 'hi');
    }
  });

  test('going back to the device language is remembered too', () async {
    await LaunchLook.rememberLocale('ar');
    await LaunchLook.rememberLocale(null);
    LaunchLook.resetForTest();
    await LaunchLook.load();
    expect(LaunchLook.localeCode, isNull);
  });

  test('a theme this build does not know falls back to Classic', () async {
    SharedPreferences.setMockInitialValues({LaunchLook.themeKey: 'gone'});
    await LaunchLook.load();
    expect(LaunchLook.theme, GameTheme.classic);
  });

  test('Classic is written over a stored theme that was never loaded',
      () async {
    SharedPreferences.setMockInitialValues(
        {LaunchLook.themeKey: 'miamiNights'});
    // No load(): it timed out this launch, and the player now wears Classic.
    await LaunchLook.rememberTheme(GameTheme.classic);
    LaunchLook.resetForTest();
    await LaunchLook.load();
    expect(LaunchLook.theme, GameTheme.classic);
  });
}
