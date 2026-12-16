/// Matches a query against one saved title at a time, without network access.
/// Each whitespace-separated word must occur in the same title (in any order).
bool matchesLibraryTitle(String query, Iterable<String?> titles) {
  final words = query.trim().toLowerCase().split(RegExp(r'\s+'));
  if (words.length == 1 && words.first.isEmpty) return true;
  return titles.whereType<String>().any((title) {
    final normalized = title.toLowerCase();
    return words.every(normalized.contains);
  });
}
