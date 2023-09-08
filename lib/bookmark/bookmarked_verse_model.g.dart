// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmarked_verse_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BookmarkedVerseAdapter extends TypeAdapter<BookmarkedVerse> {
  @override
  final int typeId = 0;

  @override
  BookmarkedVerse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BookmarkedVerse(
      fields[0] as String,
      fields[1] as int,
      fields[2] as String,
      fields[3] as int,
    );
  }

  @override
  void write(BinaryWriter writer, BookmarkedVerse obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.text)
      ..writeByte(1)
      ..write(obj.verse)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.suraId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookmarkedVerseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
