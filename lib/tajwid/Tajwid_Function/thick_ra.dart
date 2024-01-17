import 'package:quran_tajweed3/tajwid/Tajwid_Function/baris_huruf.dart';

////////////////
/// THICK RA ///
////////////////

bool raTebal(String verse, int currentIndex) {
  if (currentIndex >= 1 && currentIndex < verse.length - 1) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];

    if (currentCharacter == "ر" &&
        (nextCharacter == dhammah || nextCharacter == fathah)) {
      return true;
    }

    if ((currentCharacter == dhammah || currentCharacter == fathah) &&
    (beforeChar == "ر")
    ){
      return true;
    }
  }
  return false; // Return the updated value
}

bool nipisRa(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length - 1) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String nextCharacter2 = verse[currentIndex + 2];
    if ((currentCharacter == "ر" ) &&
        (beforeChar == kasrah) && nextCharacter == sukun
    ){
      return true;

    } if ((currentCharacter == sukun ) &&
        (beforeChar == "ر")&& (beforeChar2 == kasrah)&&
        (nextCharacter !="خ" && nextCharacter !="ص"&& nextCharacter !="ض" &&
            nextCharacter !="غ" && nextCharacter !="ط " && nextCharacter !="ق" &&
            nextCharacter !="ز" )

    ){
      return true;
    }if ((currentCharacter == kasrah ) &&
        (nextCharacter == "ر" ) && nextCharacter2 == sukun
    ){
      return true;

    }

  }
  return false; // Return the updated value
}