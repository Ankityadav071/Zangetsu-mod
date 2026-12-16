import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:watch_app/core/playback/search_history.dart';

void main() {
  late Directory directory;
  late SearchHistory history;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('search_history_test');
    Hive.init(directory.path);
    await SearchHistory.init();
    history = SearchHistory();
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('removing an entry from empty history succeeds', () async {
    await history.remove('missing');
    expect(history.recent(), isEmpty);
  });

  test('removal is case-insensitive and trims whitespace', () async {
    await history.add('The Jungle Book');
    await history.add('Little Women');
    await history.remove('  THE JUNGLE BOOK  ');
    expect(history.recent(), ['Little Women']);
  });

  test('clear followed by removal remains safe', () async {
    await history.add('Little Women');
    await history.clear();
    await history.remove('Little Women');
    expect(history.recent(), isEmpty);
  });
}
