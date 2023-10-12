////////////////
/// THICK RA ///
////////////////

// bool isThickRaCharacter(
//     String currentCharacter, String nextCharacter, String beforeCharacter) {
//   // Check if the current character is "ر" and the next character is either dhommah ("\u064F") or fathah ("\u064E") and if beforeCharacter is dhommah ("\u064F") or fathah ("\u064E").
//   return currentCharacter == "ر" &&
//       (nextCharacter == "\u064F" || nextCharacter == "\u064E") &&
//       (beforeCharacter == "\u064F" || beforeCharacter == "\u064E");
// }

bool isThickRaCharacter(
  String currentCharacter, String nextCharacter, String beforeCharacter) {
  if (currentCharacter == "ر" && (nextCharacter == "\u064F" || nextCharacter == "\u064E")) {
    return true;
  }

  if (beforeCharacter == "ر" && (currentCharacter == "\u064F" || currentCharacter == "\u064E")) {
    return true;
  }

  return false;
}


////////////////
/// QALQALAH ///
////////////////

bool isQalqalah1(String currentCharacter, String beforeCharacter,
    String nextCharacter, int currentIndex, String verse) {
 
  // QALQALAH KUBRA(HURUF) 
  if (currentIndex == verse.length - 2) {
    String secondLastChar = verse[currentIndex];
    if (secondLastChar == "ق" ||
        secondLastChar == "ط" ||
        secondLastChar == "ب" ||
        secondLastChar == "ج" ||
        secondLastChar == "د" ||

// QALQALAH AKHBAR(TANDA)
        //Shaddah
        secondLastChar == "\u0651" ||
        //Kasrah
        secondLastChar == "\u0650" ||
        //Fathah
        secondLastChar == "\u064E") {
      return true;
    }
  }

  // QALQALAH AKHBAR(HURUF)
  if (currentIndex == verse.length - 3) {
    String thirdLastChar = verse[currentIndex];

    if (thirdLastChar == "ق" ||
        thirdLastChar == "ط" ||
        thirdLastChar == "ب" ||
        thirdLastChar == "ج" ||
        thirdLastChar == "د") {
      return true;
    }
  }

  return false;
}

bool isQalqalah2(int currentIndex, String verse) {
  if (currentIndex == verse.length - 1) {
    // Handle Qalqalah for the last character.
    String secondLastChar = verse[verse.length - 2];

    // QALQALAH KUBRA(TANDA)
    if (secondLastChar == "ق" ||
        secondLastChar == "ط" ||
        secondLastChar == "ب" ||
        secondLastChar == "ج" ||
        secondLastChar == "د" ||

    // QALQALAH AKHBAR(TANDA)
        //Shaddah
        secondLastChar == "\u0651" ||
        //Kasrah
        secondLastChar == "\u0650" ||
        //Fathah
        secondLastChar == "\u064E") {
      return true;
    }
  }
  return false;
}

bool isQalqalahSughra(String currentCharacter, String beforeCharacter,
    String nextCharacter, int currentIndex, String verse) {
 
  //QALQALAH SUGHRA
  //TANDA MATTI = "ۡ"
  if ((currentCharacter == "ق" ||
          currentCharacter == "ط" ||
          currentCharacter == "ب" ||
          currentCharacter == "ج" ||
          currentCharacter == "د") &&
      nextCharacter == "\u06E1") {
    return true;
  }

  if ((beforeCharacter == "ق" ||
          beforeCharacter == "ط" ||
          beforeCharacter == "ب" ||
          beforeCharacter == "ج" ||
          beforeCharacter == "د") &&
      currentCharacter == "\u06E1") {
    return true;
  }

  return false;
}

////////////////
///  ///
////////////////

////////////////
/// IKHFA ///
////////////////

bool isIkhfaHakiki(String currentCharacter, String nextCharacter, int currentIndex,String verse ) {
  List<String> ikhfaHakikiTriggerLetters = ["ت", "ث","ج", "د", "ذ","ز","س","ش","ص","ض", "ط", "ظ","ف","ق","ك"];


  if ((currentCharacter == "ن" || currentCharacter == "ً" || currentCharacter == "ٍ" || currentCharacter == "ٌ") &&
      (ikhfaHakikiTriggerLetters.contains(nextCharacter) || nextCharacter == "ٍ" || nextCharacter == "ٌ")) {
    return true;
  }
  return false;
}


/////////////////////////
/// IDGHAM BILAGHUNNAH  ///
////////////////

bool idghamBilaghunnah(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

    if ((currentCharacter == "ن" ) &&
        (nextCharacter ==  " ") && (nextCharacter2 == "ر" || nextCharacter2 ==  "ل" )
    ) {
      return true;
    }

    if ((currentCharacter == "ر" || currentCharacter ==  "ل" )  &&
        (beforeChar == " " ) &&

        (beforeChar2 == "ن" )
    ) {
      return true;
    }

    if ((currentCharacter == " " ) &&

        (nextCharacter == "ر" || nextCharacter ==  "ل" ) &&
        beforeChar == "ن"
    ) {
      return true;
    }
  }

  return false;
}





