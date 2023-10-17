////////////////
/// MAD 4-5 HARAKAT ///
////////////////

// harakat = "ٓ"
const String dhammah = "\u064F"; //baris depan
const String fathah = "\u064E"; //baris atas
const String tanwinDepan = "\u064C";
//u/0653 tanda dengung
const String harakat ="ٓ";

bool MadJaizMunfasil(String verse, int currentIndex) {
  if (currentIndex >= 4 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String nextCharacter4 = verse[currentIndex + 4];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];
    String beforeChar4 = verse[currentIndex - 4];


    if ((currentCharacter == "ا") &&
        nextCharacter == harakat &&
        nextCharacter2 == " " &&
        (nextCharacter3 == "أ" || nextCharacter3 == "ﺇ") &&
        nextCharacter4 == dhammah) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (beforeChar == "ا") &&
        nextCharacter == " " &&
        (nextCharacter2 == "أ" || nextCharacter2 == "ﺇ") &&
        nextCharacter3 == dhammah) {
      return true;
    }

    if ((currentCharacter == "أ" || currentCharacter == "ﺇ") &&
        nextCharacter == dhammah &&
        (beforeChar == " ") &&
        beforeChar2 == harakat &&
        (beforeChar3 == "ا")) {
      return true;
    }

    if ((currentCharacter == " ") && 
        (nextCharacter == "أ" || nextCharacter == "ﺇ") &&
        nextCharacter2 == dhammah &&
        (beforeChar == harakat) &&
        (beforeChar2 == "ا")) {
      return true;
    }

    if ((currentCharacter == dhammah) && 
        (beforeChar == "أ" || beforeChar == "ﺇ") && 
        beforeChar2 == " " && 
        (beforeChar3 == harakat) &&
        (beforeChar4 == "ا") 
        ) {
      return true;
    }
  }
  return false;
}

bool MadJaizMunfasil2(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];

    if ((currentCharacter == "ي") &&

        ///u0648 is waw
        nextCharacter == "ٓ") {
      return true;
    }

    if ((currentCharacter == "ٓ") && beforeChar == "ي") //small alif
    {
      return true;
    }
  }
  return false;
}

bool MadJaizMunfasil3(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String beforeChar = verse[currentIndex - 1];

    if ((currentCharacter == "و") &&
        nextCharacter == "ٓ" &&
        (nextCharacter2 == "ا")) {
      return true;
    }

    if ((currentCharacter == "ٓ") &&
        nextCharacter == "ا" &&
        beforeChar == "و") {
      return true;
    }
  }
  return false;
}

///////////////////////////////////////////////////////////////////////////////
const String kasrah = "\u0650"; //baris bawah
const String smallya ="\u06E6";

bool MadWajibMuttasil(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

    if ((currentCharacter == "ا") &&
        nextCharacter == harakat &&
        (nextCharacter2 == "ء")) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        beforeChar == "ا" &&
        (nextCharacter == "ﺀ")) {
      return true;
    }

    if ((currentCharacter == "ء") &&
        beforeChar == harakat &&
        (beforeChar2 == "ا")) {
      return true;
    }
  }
  return false;
}

bool MadWajibMuttasil2(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];

//smal alif = "ٰ"

    if ((currentCharacter == "ٰ") && //small alif0 d
        nextCharacter == "ٓ") {
      return true;
    }

    if ((currentCharacter == "ٓ") && beforeChar == "ٰ") //small alif
    {
      return true;
    }
  }
  return false;
}

bool MadWajibMuttasil3(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

    if ((currentCharacter == "ا") &&
      (nextCharacter == harakat) &&
        beforeChar == fathah &&
        beforeChar2 == "ء") {
      return true;
    }

if ((currentCharacter == harakat) &&
      (nextCharacter == "ء") &&
        beforeChar == "ا" &&
        beforeChar2 == fathah) {
      return true;
    }

  }
  return false;
}

/////////////////////////////////////////////////////////////////


bool MadSilahTawilah(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];

    String beforeChar = verse[currentIndex - 1];

// harakat = "ٓ"
// ya kecil = "ۦ"
    if ((currentCharacter == "ۦ") // ya kecil
    && nextCharacter == "ٓ") //harakat
    {
      return true;
    }

    if ((currentCharacter == "ٓ") //harakat
    && beforeChar == "ۦ") // ya kecil
    {
      return true;
    }
  }
  return false;
}







                                