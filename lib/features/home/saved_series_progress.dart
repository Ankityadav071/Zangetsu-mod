import '../../core/models/watch_status.dart';

/// Completion summary for the user's manually ordered, already saved series.
/// Keys are one-based positions in that order; absent members are omitted.
/// A dropped item is not suggested as the next planned part.
({int completed, int total, int? nextPosition}) savedSeriesProgress(
  Map<int, WatchStatus?> statuses,
) {
  var completed = 0;
  int? nextPosition;
  for (final entry in statuses.entries) {
    if (entry.value == WatchStatus.completed) {
      completed++;
    } else if (entry.value != WatchStatus.dropped &&
        (nextPosition == null || entry.key < nextPosition)) {
      nextPosition = entry.key;
    }
  }
  return (completed: completed, total: statuses.length, nextPosition: nextPosition);
}
