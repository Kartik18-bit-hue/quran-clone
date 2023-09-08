import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart';

class BookmarkProvider extends ChangeNotifier {
  List<BookmarkedVerse> allBookmarkedVerses = [];

  BookmarkProvider() {
    getList();
  }

  void getList() {
    final box = Hive.box<BookmarkedVerse>('bookmarked_verses');
    allBookmarkedVerses = box.values.toList();
    // Sort the bookmarked verses based on reference ID
    allBookmarkedVerses.sort((a, b) => a.name.compareTo(b.name));
    notifyListeners();
  }

  void update(BookmarkedVerse data, bool add) {
    if (add) {
      allBookmarkedVerses.add(data);
    } else {
      allBookmarkedVerses.remove(data);
    }
    notifyListeners();
  }
}
