import 'package:flutter_test/flutter_test.dart';
import 'package:watch_app/core/models/watch_status.dart';
import 'package:watch_app/features/home/saved_series_progress.dart';

void main() {
  test('empty series has no planned part', () {
    expect(savedSeriesProgress({}), (completed: 0, total: 0, nextPosition: null));
  });
  test('skips finished and dropped titles', () {
    expect(
      savedSeriesProgress({
        1: WatchStatus.completed,
        2: WatchStatus.dropped,
        3: WatchStatus.planning,
      }),
      (completed: 1, total: 3, nextPosition: 3),
    );
  });
  test('keeps the original position if a member is missing', () {
    expect(savedSeriesProgress({5: null, 3: WatchStatus.watching}),
        (completed: 0, total: 2, nextPosition: 3));
  });
  test('all completed has no planned part', () {
    expect(savedSeriesProgress({1: WatchStatus.completed}),
        (completed: 1, total: 1, nextPosition: null));
  });
}
