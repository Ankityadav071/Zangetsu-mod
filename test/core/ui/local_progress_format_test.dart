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
}
