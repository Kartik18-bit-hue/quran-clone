import 'dart:convert' show json;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../const.dart';
import 'surah_details.dart';

class SurahListScreen extends StatefulWidget {
  @override
  _SurahListScreenState createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  List<Map<String, dynamic>> surahData = [];
  List<Map<String, dynamic>> filteredSurahData = [];
  final List<String> arabic = [
    'الفَاتِحَة',
    'البَقَرَة',
    'آل عِمرَان',
    'النِّسَاء',
    'المَائدة',
    'الأنعَام',
    'الأعرَاف',
    'الأنفَال',
    'التوبَة',
    'يُونس',
    'هُود',
    'يُوسُف',
    'الرَّعْد',
    'إبراهِيم',
    'الحِجْر',
    'النَّحْل',
    'الإسْرَاء',
    'الكهْف',
    'مَريَم',
    'طه',
    'الأنبيَاء',
    'الحَج',
    'المُؤمنون',
    'النُّور',
    'الفُرْقان',
    'الشُّعَرَاء',
    'النَّمْل',
    'القَصَص',
    'العَنكبوت',
    'الرُّوم',
    'لقمَان',
    'السَّجدَة',
    'الأحزَاب',
    'سَبَأ',
    'فَاطِر',
    'يس',
    'الصَّافات',
    'ص',
    'الزُّمَر',
    'غَافِر',
    'فُصِّلَتْ',
    'الشُّورَى',
    'الزُّخْرُف',
    'الدُّخان',
    'الجاثِية',
    'الأحقاف',
    'مُحَمّد',
    'الفَتْح',
    'الحُجُرات',
    'ق',
    'الذَّاريَات',
    'الطُّور',
    'النَّجْم',
    'القَمَر',
    'الرَّحمن',
    'الواقِعَة',
    'الحَديد',
    'المُجادَلة',
    'الحَشْر',
    'المُمتَحَنة',
    'الصَّف',
    'الجُّمُعة',
    'المُنافِقُون',
    'التَّغابُن',
    'الطَّلاق',
    'التَّحْريم',
    'المُلْك',
    'القَلـََم',
    'الحَاقّـَة',
    'المَعارِج',
    'نُوح',
    'الجِنّ',
    'المُزَّمّـِل',
    'المُدَّثــِّر',
    'القِيامَة',
    'الإنسان',
    'المُرسَلات',
    'النـَّبأ',
    'النـّازِعات',
    'عَبَس',
    'التـَّكْوير',
    'الإنفِطار',
    'المُطـَفِّفين',
    'الإنشِقاق',
    'البُروج',
    'الطّارق',
    'الأعلی',
    'الغاشِيَة',
    'الفَجْر',
    'البَـلـَد',
    'الشــَّمْس',
    'اللـَّيل',
    'الضُّحی',
    'الشَّرْح',
    'التـِّين',
    'العَلـَق',
    'القـَدر',
    'البَيِّنَة',
    'الزلزَلة',
    'العَادِيات',
    'القارِعَة',
    'التَكاثـُر',
    'العَصْر',
    'الهُمَزَة',
    'الفِيل',
    'قـُرَيْش',
    'المَاعُون',
    'الكَوْثَر',
    'الكَافِرُون',
    'النـَّصر',
    'المَسَد',
    'الإخْلَاص',
    'الفَلَق',
    'النَّاس',
  ];

  Future<void> _loadSurahData() async {
    final jsonString = await rootBundle.loadString('assets/json/surahs.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      surahData = jsonData.cast<Map<String, dynamic>>();
      filteredSurahData = surahData; // Initialize filtered data
    });
  }

  @override
  void initState() {
    super.initState();
    _loadSurahData();
  }

  void _filterSurahs(String query) {
    setState(() {
      filteredSurahData = surahData.where((surah) {
        final surahName = surah['name'].toString().toLowerCase();
        return surahName.contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              primaryColor,
              secondaryColor,
            ],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            elevation: 0,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.transparent,
            title: Text(
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: tertiaryColor,
                  fontSize: 30,
                ),
                "Quran"),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  onChanged: _filterSurahs,
                  style: TextStyle(color: quaternaryColor), // Text when search
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: quinaryColor,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.black), // Set the border color to black
                      borderRadius: BorderRadius.circular(16),
                    ),
                    hintText: 'Search',
                    hintStyle:
                        const TextStyle(fontSize: 20.0, color: quaternaryColor),
                    prefixIcon: Container(
                      padding: const EdgeInsets.only(left: 20),
                      child: const Icon(
                        color: quaternaryColor,
                        size: 40,
                        Icons.search,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListView.builder(
                    itemCount: filteredSurahData.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        children: [
                          ListTile(
                            title: Text(
                              filteredSurahData[index]['name'],
                              style:
                                  TextStyle(fontSize: 20, color: Colors.white),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SurahDetailsScreen(
                                    surah: filteredSurahData[index],
                                    verseIndex: 0,
                                    surahIndex: index + 1,
                                  ),
                                ),
                              );
                            },
                            trailing: Text(
                              arabic[index],
                              style: TextStyle(
                                  fontSize: 30, color: quaternaryColor),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
