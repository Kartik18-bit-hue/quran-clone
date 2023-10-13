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

