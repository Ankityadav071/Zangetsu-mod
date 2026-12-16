/// Shared display formatting for locally stored watch/read progress.
String? progressEntryNumber(double? number) {
  if (number == null || !number.isFinite || number < 0) return null;
  return number == number.truncateToDouble()
      ? number.toInt().toString()
      : number.toString();
}

double boundedProgress(int position, int total) {
  if (total <= 0) return 0.0;
  return (position / total).clamp(0.0, 1.0);
}

int boundedProgressPercent(int position, int total) =>
    (boundedProgress(position, total) * 100).round();
