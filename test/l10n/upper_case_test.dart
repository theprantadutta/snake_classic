import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:snake_classic/utils/formatting.dart';
import 'package:snake_classic/utils/upper_case.dart';

void main() {
  tearDown(() => UpperCaseLanguage.code = 'en');

  test('Turkish keeps the dot on i, and English names stay English', () {
    UpperCaseLanguage.code = 'tr';
    expect('Bitir'.upper, 'BİTİR');
    expect('ışık'.upper, 'IŞIK');
    expect('Miami Nights açıldı'.upper, 'MIAMI NIGHTS AÇILDI');
    expect('Snake Classic Pro ile'.upper, 'SNAKE CLASSIC PRO İLE');
    UpperCaseLanguage.code = 'de';
    expect('Spielen für dich'.upper, 'SPIELEN FÜR DICH');
  });

  test('Persian numbers and dates use the same digits as the scores', () async {
    AppFormats.useLatinDigits();
    await initializeDateFormatting('fa');
    const fa = Locale('fa');
    expect(AppFormats.decimal(12345, fa), '12,345');
    expect(AppFormats.date(DateTime(2027, 1, 3), fa), matches(RegExp(r'^[0-9/]+$')));
    expect(AppFormats.percent(.42, fa), contains('42'));
  });
}
