// Copies the game's sounds from the private backend repo into assets/audio/lb
// and checks that every one is there. Run it after a clone and after a pull:
//
//   dart tools/sync_sounds.dart
//
// The sounds are licensed for use inside the game only, so they must not be in
// this public repo. Their home is `app-audio/` in snake-classic-backend, looked
// for next to this repo; set SNAKE_BACKEND if yours is somewhere else.
// The release scripts run this and stop when it fails.
import 'dart:io';

const sfx = [
  'ad_reward', 'claim', 'coin', 'combo_break', 'combo_up', 'countdown_go',
  'countdown_tick', 'crash_self', 'crash_wall', 'defeat', 'eat', 'eat_berry',
  'eat_bonus', 'eat_special', 'game_over', 'level_up', 'match_found',
  'new_best', 'power_down', 'power_up', 'revive', 'turn', 'ui_back', 'ui_tap',
  'victory', //
];
const music = ['menu_loop_118bpm', 'run_loop_140bpm'];

void main() {
  final app = File.fromUri(Platform.script).parent.parent.path;
  final backend =
      Platform.environment['SNAKE_BACKEND'] ?? '$app/../snake-classic-backend';
  final files = [
    for (final n in sfx) 'sfx/$n.wav',
    for (final n in music) 'music/$n.wav',
  ];
  if (!Directory('$backend/app-audio').existsSync()) {
    stderr.writeln(
      'No sounds found: pull snake-classic-backend next to this repo, '
      'or set SNAKE_BACKEND to its folder.',
    );
    exit(1);
  }
  final missing = <String>[];
  for (final f in files) {
    final from = File('$backend/app-audio/$f');
    if (!from.existsSync() || from.lengthSync() == 0) {
      missing.add(f);
      continue;
    }
    final to = File('$app/assets/audio/lb/$f');
    to.parent.createSync(recursive: true);
    to.writeAsBytesSync(from.readAsBytesSync());
  }
  if (missing.isNotEmpty) {
    stderr.writeln('Missing in $backend/app-audio: ${missing.join(', ')}');
    exit(1);
  }
  stdout.writeln('${files.length} sounds ready.');
}
