import 'package:flutter_test/flutter_test.dart';
import 'package:watch_app/features/home/library_title_search.dart';

void main() {
  test('blank queries preserve the full library', () {
    expect(matchesLibraryTitle('   ', [null]), isTrue);
  });
  test('words match in any order and ignore extra whitespace and case', () {
    expect(matchesLibraryTitle('  BOOK   Jungle ', ['The Jungle Book']), isTrue);
  });
  test('matches an alternate title', () {
    expect(matchesLibraryTitle('little women', ['Other title', 'Little Women']), isTrue);
  });
  test('does not combine unrelated title variants or return partial matches', () {
    expect(matchesLibraryTitle('jungle women', ['Jungle Book', 'Little Women']), isFalse);
    expect(matchesLibraryTitle('missing', ['The Jungle Book', null]), isFalse);
  });
  test('preserves non-Latin text', () {
    expect(matchesLibraryTitle('रामायण', ['रामायण']), isTrue);
  });
}
