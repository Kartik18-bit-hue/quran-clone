////////////////
/// THICK RA ///
////////////////

bool isThickRaCharacter(
    String currentCharacter, String nextCharacter, String beforeCharacter) {
  if (currentCharacter == "ر" &&
      (nextCharacter == "\u064F" || nextCharacter == "\u064E")) {
    return true;
  }

  if (beforeCharacter == "ر" &&
      (currentCharacter == "\u064F" || currentCharacter == "\u064E")) {
    return true;
  }

  return false;
}
