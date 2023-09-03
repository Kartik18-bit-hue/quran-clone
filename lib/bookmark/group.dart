import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../surah/surah_details.dart';
import 'bookmarked_verse_model.dart'; // Import your model class

class groupBookmark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final box = Hive.box<BookmarkedVerse>('bookmarked_verses');

    // Create a map to group bookmarked verses by Surah name
    final Map<String, List<BookmarkedVerse>> groupedVerses = {};

    // Iterate through the bookmarks and group them by Surah name
    for (int index = 0; index < box.length; index++) {
      final bookmark = box.getAt(index);
      final surahName = bookmark?.name ?? '';

      if (!groupedVerses.containsKey(surahName)) {
        groupedVerses[surahName] = [];
      }

      groupedVerses[surahName]!.add(bookmark!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarked'),
      ),
      body: groupedVerses.isEmpty
          ? const Center(
              child: Text(
                'No Bookmarked Verses',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: groupedVerses.length,
              itemBuilder: (context, index) {
                final surahName = groupedVerses.keys.elementAt(index);
                final bookmarkedVerses = groupedVerses[surahName]!;

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  child: ListTile(
                    title: Text(
                      surahName,
                      style: const TextStyle(fontSize: 16),
                    ),
                    // subtitle: Column(
                    //   crossAxisAlignment: CrossAxisAlignment.start,
                    //   children: bookmarkedVerses.map((bookmark) {
                    //     return Text(
                    //       'Verse ${bookmark.verse}',
                    //       style: const TextStyle(fontSize: 14),
                    //     );
                    //   }).toList(),
                    // ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SurahDetailsScreen(
                            surah: {
                              'name': surahName,
                              'verses': bookmarkedVerses
                                  .map((bookmark) => {
                                        'text': bookmark.text,
                                        'verse': bookmark.verse,
                                      })
                                  .toList(),
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
