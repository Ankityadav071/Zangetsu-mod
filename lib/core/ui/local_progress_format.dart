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

/// A stored fraction can be stale or invalid. Do not show impossible progress.
double boundedProgressFraction(double fraction) =>
    fraction.isFinite ? fraction.clamp(0.0, 1.0) : 0.0;

/// Estimated bytes represented by the stored progress fraction, not measured
/// bytes on disk. A nonpositive total means the size is unknown.
int? estimatedProgressBytes(double fraction, int totalBytes) {
  if (totalBytes <= 0 || !fraction.isFinite) return null;
  return (boundedProgressFraction(fraction) * totalBytes).round();
}
