import 'package:quran_tajweed3/surah/Tajwid_Function/baris_huruf.dart';

////////////////
/// IQLAB ///
////////////////

bool iqlabCharacter(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length - 1) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];

    if (currentCharacter == "ب" && 
        (nextCharacter == fathah || nextCharacter == kasrah || nextCharacter == dhammah) &&
    (beforeChar == wakafLazim) &&
    (beforeChar2 == "ن") 
    ) {
      return true;
    }

    if ((currentCharacter == wakafLazim) &&
    (beforeChar == "ن") &&
    (nextCharacter == "ب") &&
    (nextCharacter2 == fathah || nextCharacter2 == kasrah || nextCharacter2 == dhammah)
    ){
      return true;
    }

    if ((currentCharacter == fathah || currentCharacter == kasrah || currentCharacter == dhammah) &&
    (beforeChar == "ب") &&
    (beforeChar2 == wakafLazim) &&
    (beforeChar3 == "ن") 
    ){
      return true;
    }

    if ((currentCharacter == "ن") &&
    (nextCharacter == wakafLazim) &&
    (nextCharacter2 == "ب") &&
    (nextCharacter3 == fathah || nextCharacter3 == kasrah || nextCharacter3 == dhammah) 
    ){
      return true;
    }

  }
  return false; // Return the updated value
}
