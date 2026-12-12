/// Seeded generator for Versus matches the phone plays against the house bot.
///
/// The server replays the same match from the same seed, so this must draw
/// exactly the numbers its C# twin does (`SeededMatchRandom` in
/// snake-classic-backend/src/SnakeClassic.Api/Services/Multiplayer/MatchRandom.cs):
/// mulberry32, pinned by the same test vectors on both sides. Never swap in
/// dart:math's Random, whose sequence is an implementation detail.
///
/// Written with 16-bit partial products so it gives the same 32-bit results
/// on the web, where ints are doubles.
class MatchRandom {
  MatchRandom(int seed) : _state = seed & _mask;

  static const int _mask = 0xFFFFFFFF;
  int _state;

  /// The next 32-bit unsigned value.
  int nextUint() {
    _state = (_state + 0x6D2B79F5) & _mask;
    var z = _state;
    z = _imul(z ^ (z >> 15), z | 1);
    z = (z ^ ((z + _imul(z ^ (z >> 7), z | 61)) & _mask)) & _mask;
    return (z ^ (z >> 14)) & _mask;
  }

  /// 0 <= result < [maxExclusive].
  int next(int maxExclusive) {
    if (maxExclusive <= 0) return 0;
    return (nextUint() * maxExclusive) ~/ 4294967296;
  }

  /// 0 <= result < 1.
  double nextDouble() => nextUint() / 4294967296.0;

  /// 32-bit multiply, low 32 bits, as C#'s unchecked uint multiply.
  static int _imul(int a, int b) {
    final aHi = (a >> 16) & 0xFFFF;
    final aLo = a & 0xFFFF;
    final bHi = (b >> 16) & 0xFFFF;
    final bLo = b & 0xFFFF;
    final cross = ((aHi * bLo + aLo * bHi) << 16) & _mask;
    return (aLo * bLo + cross) & _mask;
  }
}
