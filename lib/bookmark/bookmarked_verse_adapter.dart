import 'package:hive/hive.dart';

import 'bookmarked_verse_model.dart'; // Import your model class

class BookmarkedVerseAdapter extends TypeAdapter<BookmarkedVerse> {
  @override
  final int typeId = 0; // Unique identifier for the adapter

  @override
  BookmarkedVerse read(BinaryReader reader) {
    // Deserialize the object
    final id = reader.read();
    final text = reader.read();
    final verse = reader.read();
    final name = reader.read();
    final suraId = reader.read();
    return BookmarkedVerse(text, verse, name, suraId);
  }

  @override
  void write(BinaryWriter writer, BookmarkedVerse obj) {
    // Serialize the object
    writer.write(obj.id);
    writer.write(obj.text);
    writer.write(obj.verse);
    writer.write(obj.name);
    writer.write(obj.suraId);
  }
}
