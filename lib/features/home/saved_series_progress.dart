import '../../core/models/watch_status.dart';

/// Completion summary for the user's manually ordered, already saved series.
/// A dropped item is not suggested as the next planned part.
/// Missing member records are excluded by the caller.
({int completed, int total, int? nextPosition}) savedSeriesProgress(
  List<WatchStatus?> statuses,
) {
  var completed = 0;
  int? nextPosition;
  for (var i = 0; i < statuses.length; i++) {
    final status = statuses[i];
    if (status == WatchStatus.completed) {
      completed++;
    } else if (status != WatchStatus.dropped) {
      nextPosition ??= i + 1;
    }
  }
  return (completed: completed, total: statuses.length, nextPosition: nextPosition);
}
