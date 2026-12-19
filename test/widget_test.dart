import 'package:flutter_test/flutter_test.dart';
import 'package:tip_calculator/main.dart';

void main() {
  // Tests the tip and total calculation.
  test('Computes 15 percent tip correctly', () {
    final result = computeTip(500, 15);

    expect(result.tip, 75.0);
    expect(result.total, 575.0);
  });

  // Tests another percentage.
  test('Computes 20 percent tip correctly', () {
    final result = computeTip(1000, 20);

    expect(result.tip, 200.0);
    expect(result.total, 1200.0);
  });
}
