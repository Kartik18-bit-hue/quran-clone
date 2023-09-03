import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import 'bookmark/bookmarked_verse_model.dart';

Future<void> clearHiveData() async {
  // This line will delete the Hive database from disk.
  await Hive.deleteFromDisk();
}

Future<void> openHiveBox() async {
  // Clear the Hive database before opening the box.
  await clearHiveData();

  await Hive.initFlutter();
  await Hive.openBox<BookmarkedVerse>('bookmarked_verses');
}

Future<void> addBookmark(BookmarkedVerse bookmark) async {
  final box = await Hive.openBox<BookmarkedVerse>('bookmarked_verses');
  await box.add(bookmark);
}

Future<void> removeBookmark(int index) async {
  final box = await Hive.openBox<BookmarkedVerse>('bookmarked_verses');
  await box.deleteAt(index);
}
