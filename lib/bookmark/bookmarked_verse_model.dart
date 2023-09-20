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

  @HiveField(2)
  final String name;

  @HiveField(3)
  final int suraId;

  BookmarkedVerse(this.text, this.verse, this.name, this.suraId);
  static BookmarkedVerse migrateData(Map<String, dynamic> oldData) {
    final int id = oldData['id'];
    final String text = oldData['text'];
    final int verse = oldData['verse'];
    final String name = oldData['name'] ?? '';
    // Existing field initializers...

    // Add the new field with a default value or calculate it based on existing data.
    final int suraId = oldData['suraId'] ?? '';
    // Use a default value or calculation here.
    return BookmarkedVerse(text, verse, name, suraId /*, other fields... */);
  }
}
