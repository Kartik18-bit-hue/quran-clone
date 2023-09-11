import 'package:hive/hive.dart';

part 'bookmarked_verse_model.g.dart'; // This is a generated part file

@HiveType(typeId: 0)
class BookmarkedVerse {

  @HiveField(0)
  final int id;

  @HiveField(1)
  final String text;

  @HiveField(2)
  final int verse;

   @HiveField(3)
  final String name;

  BookmarkedVerse(this.id, this.text, this.verse, this.name);

  static BookmarkedVerse migrateData(Map<String, dynamic> oldData) {
    final int id = oldData['id'];
    final String text = oldData['text'];
    final int verse = oldData['verse'];
    // Existing field initializers...

    // Add the new field with a default value or calculate it based on existing data.
    final String name = oldData['name'] ?? ''; // Use a default value or calculation here.

    return BookmarkedVerse(id, text, verse, name /*, other fields... */);
  }
  
}