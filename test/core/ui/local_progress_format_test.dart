import 'package:flutter_test/flutter_test.dart';
import 'package:watch_app/core/ui/local_progress_format.dart';

void main() {
  test('whole and fractional entry numbers retain their identity', () {
    expect(progressEntryNumber(12.0), '12');
    expect(progressEntryNumber(12.5), '12.5');
    expect(progressEntryNumber(0), '0');
  });
  test('unknown or invalid numbers have no label', () {
    expect(progressEntryNumber(null), isNull);
    expect(progressEntryNumber(double.nan), isNull);
    expect(progressEntryNumber(double.infinity), isNull);
    expect(progressEntryNumber(-1), isNull);
  });
  test('progress is bounded and handles missing totals', () {
    expect(boundedProgress(5, 10), 0.5);
    expect(boundedProgressPercent(12, 10), 100);
    expect(boundedProgressPercent(-1, 10), 0);
    expect(boundedProgressPercent(5, 0), 0);
  });
  test('stored fractions clamp invalid and out-of-range values', () {
    expect(boundedProgressFraction(-0.2), 0.0);
    expect(boundedProgressFraction(1.2), 1.0);
    expect(boundedProgressFraction(double.nan), 0.0);
    expect(boundedProgressFraction(double.infinity), 0.0);
  });
  test('estimated size stays bounded and unknown totals stay unknown', () {
    expect(estimatedProgressBytes(0.25, 1000), 250);
    expect(estimatedProgressBytes(1.2, 1000), 1000);
    expect(estimatedProgressBytes(-0.2, 1000), 0);
    expect(estimatedProgressBytes(0.5, 0), isNull);
    expect(estimatedProgressBytes(double.nan, 1000), isNull);
  });
}
