/// Upper-casing that follows the app language.
///
/// `String.toUpperCase` knows no languages, so Turkish "Bitir" came out as
/// "BITIR" instead of "BİTİR". Use [LocaleUpperCase.upper] for everything a
/// player reads in their own language. Keep the plain `toUpperCase()` for
/// player names, room codes and glyph lookups.
class UpperCaseLanguage {
  UpperCaseLanguage._();

  /// Language code of the texts on screen; set by the app shell on every
  /// language change.
  static String code = 'en';
}

extension LocaleUpperCase on String {
  /// Names that stay English in every language.
  static const _names = ['Snake Classic', 'Miami Nights', 'Space Shooter Classic', 'Sleighther'];

  String get upper {
    if (UpperCaseLanguage.code != 'tr') return toUpperCase();
    var out = replaceAll('i', 'İ').toUpperCase();
    for (final name in _names) {
      if (!contains(name)) continue;
      out = out.replaceAll(name.replaceAll('i', 'İ').toUpperCase(), name.toUpperCase());
    }
    return out;
  }
}
