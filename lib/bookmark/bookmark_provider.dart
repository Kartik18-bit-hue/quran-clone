import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart';

class BookmarkProvider extends ChangeNotifier {
  List<BookmarkedVerse> _allBookmarkedVerses = [];
  List<BookmarkedVerse> get allBookmarkedVerses => _allBookmarkedVerses;

  BookmarkProvider() {
    getList();
  }

  void getList() {
    final box = Hive.box<BookmarkedVerse>('bookmarked_verses');
    _allBookmarkedVerses = box.values.toList();
    // Sort the bookmarked verses based on reference ID
    _allBookmarkedVerses.sort((a, b) => a.verse.compareTo(b.verse));
    _allBookmarkedVerses.sort((a, b) => a.suraId.compareTo(b.suraId));

    notifyListeners();
  }

  void update(BookmarkedVerse data, bool add) {
    if (add) {
      _allBookmarkedVerses.add(data);
    } else {
      _allBookmarkedVerses.remove(data);
    }
    _allBookmarkedVerses.sort((a, b) => a.verse.compareTo(b.verse));
    _allBookmarkedVerses.sort((a, b) => a.suraId.compareTo(b.suraId));
    notifyListeners();
  }

  // Method to delete bookmarked verse by index
void deleteBookmark(int index) {
  if (index >= 0 && index < _allBookmarkedVerses.length) {
    final box = Hive.box<BookmarkedVerse>('bookmarked_verses');
    box.deleteAt(index);

    _allBookmarkedVerses.removeAt(index);
    notifyListeners(); // Notify listeners to update the UI
 }
}
  
}
