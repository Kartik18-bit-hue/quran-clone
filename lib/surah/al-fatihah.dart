import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;

class alfatihah extends StatefulWidget {
  const alfatihah({Key? key}) : super(key: key);

  @override
  State<alfatihah> createState() => _alfatihahState();
}

class _alfatihahState extends State<alfatihah> {
  get quran => null;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        body: Container(
          decoration:  BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter,end: const Alignment(0.0,0.8), colors: [Colors.grey.shade400,Colors.grey.shade800,Colors.black])),
          child:  Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              children: [
                const SizedBox(height: 16,),
                const Row(children: [SizedBox(width: 16,),Text("Surah", style: TextStyle(color: Color.fromARGB(255, 35, 66, 71),fontSize: 30),)],),
                const SizedBox(height: 16,),
                const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("Al-fatihah", style: TextStyle(color: Colors.white,fontSize: 17),),Text("part 1", style: TextStyle(color: Colors.white),)],),
                const SizedBox(height: 80,),
                Row(children: [SizedBox(
                  width: MediaQuery.of(context).size.width*0.9,
                    child: Image.asset('assets/images/alfatihahHeader.jpeg'))],),
                const SizedBox(height: 36,),
                Text(quran.getVerse(1, 1,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23),),
                Text(quran.getVerse(1, 2,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23),),
                Text(quran.getVerse(1, 3,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23),),
                Text(quran.getVerse(1, 4,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23),),
                Text(quran.getVerse(1, 5,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23),),
                Text(quran.getVerse(1, 6,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23),),
                Center(child: Text(quran.getVerse(1, 7,verseEndSymbol: true),style: const TextStyle(color: Colors.white, fontSize: 23, ),textAlign: TextAlign.center,)),
                const SizedBox(height: 120,),
                const Text('1', style: TextStyle(color: Colors.white),)


              ],
            ),
          ),
        ),
      ),
    );
  }
}
