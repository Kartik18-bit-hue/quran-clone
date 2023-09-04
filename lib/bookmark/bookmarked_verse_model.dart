import 'package:hive/hive.dart';

part 'bookmarked_verse_model.g.dart'; // This is a generated part file

@HiveType(typeId: 0)
class BookmarkedVerse {
  @HiveField(0)
  final String text;

  @HiveField(1)
  final int verse;

   @HiveField(2)
  final String name;

  BookmarkedVerse(this.text, this.verse, this.name);
  static BookmarkedVerse migrateData(Map<String, dynamic> oldData) {
    final String text = oldData['text'];
    final int verse = oldData['verse'];
    // Existing field initializers...

    // Add the new field with a default value or calculate it based on existing data.
    final String name = oldData['name'] ?? ''; // Use a default value or calculation here.

    return BookmarkedVerse(text, verse, name /*, other fields... */);
  }
  
}