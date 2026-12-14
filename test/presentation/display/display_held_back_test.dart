import 'package:flutter_test/flutter_test.dart';
import 'package:refresh_rate/refresh_rate.dart';
import 'package:snake_classic/presentation/bloc/display/display_state.dart';

DisplayInfo _info(double current, List<double> rates) => DisplayInfo(
  currentRate: current,
  maxRate: rates.reduce((a, b) => a > b ? a : b),
  minRate: rates.reduce((a, b) => a < b ? a : b),
  supportedRates: rates,
  isVariableRefreshRate: false,
  engineTargetRate: current,
  thermalState: ThermalState.nominal,
);

/// The "your phone is keeping Snake Classic at 60 Hz" note. Seen on a
/// realme RMX3771 in its Auto refresh mode, which ignores app requests.
void main() {
  const rates = [60.0, 90.0, 120.0];

  DisplayState state(bool on, double current) => DisplayState(
    loaded: true,
    highRefreshRateEnabled: on,
    info: _info(current, rates),
  );

  test('switch on, phone holds 60: note shows', () {
    expect(state(true, 60).heldBackBySystem, isTrue);
  });

  test('switch on, phone at 120: no note', () {
    expect(state(true, 120).heldBackBySystem, isFalse);
  });

  test('switch on, phone at 90 (a middle rate): no note', () {
    expect(state(true, 90).heldBackBySystem, isFalse);
  });

  test('switch off: no note, 60 is what was asked for', () {
    expect(state(false, 60).heldBackBySystem, isFalse);
  });

  test('a 60 Hz-only panel: no note', () {
    final s = DisplayState(
      loaded: true,
      highRefreshRateEnabled: true,
      info: _info(60, const [60.0]),
    );
    expect(s.heldBackBySystem, isFalse);
  });

  test('panel not read yet: no note', () {
    const s = DisplayState(loaded: true, highRefreshRateEnabled: true);
    expect(s.heldBackBySystem, isFalse);
  });
}
