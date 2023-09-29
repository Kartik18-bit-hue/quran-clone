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

/// QALQALAH KUBRA ///
bool isQalqalah(String currentCharacter, String beforeCharacter, 
    String nextCharacter, int currentIndex, String verse) {

    // QALQALAH KUBRA
    if (currentIndex == verse.length - 2) {
      String secondLastChar = verse[currentIndex];
      if (secondLastChar == "ق" ||
          secondLastChar == "ط" ||
          secondLastChar == "ب" ||
          secondLastChar == "ج" ||
          secondLastChar == "د"  ||
          //Shaddah
          secondLastChar == "\u0651" ||
          //Kasrah
          secondLastChar =="\u0650" ||
          //Fathah
          secondLastChar =="\u064E" 
             
        ) {
        return true;
      }
    }

    // QALQALAH AKHBAR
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
        currentCharacter =="\u06E1") {
      return true;
    }

    return false;
  }

////////////////
///  ///
////////////////