bool idghamBilaghunnah(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

    if ((currentCharacter == "ن" ) &&
        (nextCharacter ==  " ")
        && (nextCharacter2 == "ر" || nextCharacter2 ==  "ل" )
    ) {
      return true;
    }

    if ((currentCharacter == "ر" || currentCharacter ==  "ل" )
        && (beforeChar == " " )
        && (beforeChar2 == "ن" )
    ) {
      return true;
    }

    if ((currentCharacter == " " )
        && (nextCharacter == "ر" || nextCharacter ==  "ل" )
        && beforeChar == "ن"
    ) {
      return true;
    }


  }
  return false;
}