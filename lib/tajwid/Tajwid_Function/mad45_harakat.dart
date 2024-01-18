import 'package:quran_tajweed3/tajwid/Tajwid_Function/baris_huruf.dart';
////////////////
/// MAD 4-5 HARAKAT ///
////////////////

////////////////
/// MAD ARIDH LISSUKUN
////////////////

bool madAridhLissukun4Harakat(String verse, int currentIndex) {
  if (verse.length != 3) {
    if (currentIndex == verse.length - 3) {
      String thirdLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];

        if ((thirdLastChar == "ي") && (beforeChar == kasrah)) {
          return true;
        }

        if ((thirdLastChar == "و") && (beforeChar == dhammah)) {
          return true;
        }

        if ((thirdLastChar == "ا") && (beforeChar == fathah)) {
          return true;
        }
      }
    }
  }
  return false;
}

////////////////
/// MAD LIN ///
////////////////

bool madLin4Harakat(String verse, int currentIndex) {
  if (verse.length != 3) {
    if (currentIndex == verse.length - 3) {
      String thirdLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];

        if ((thirdLastChar == sukun) &&
            (beforeChar == "ي" || beforeChar == "و") &&
            (beforeChar2 == fathah)) {
          return true;
        }
      }
    }
  }

  if (verse.length >= 4) {
    if (currentIndex >= 3 && currentIndex == verse.length - 4) {
      String forthLastChar = verse[currentIndex];

      if (currentIndex - 1 >= 0 && currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];
        String nextChar = verse[currentIndex + 1];

        if ((forthLastChar == "ي" || forthLastChar == "و") &&
            (nextChar == sukun) &&
            (beforeChar == fathah)) {
          return true;
        }

        if ((forthLastChar == sukun) &&
            (beforeChar == "ي" || beforeChar == "و") &&
            (beforeChar2 == fathah)) {
          return true;
        }
      }
    }
  }


  if (verse.length != 5) {
    if (currentIndex == verse.length - 5) {
      String fifthLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];
        String nextChar = verse[currentIndex + 1];

        if ((fifthLastChar == "ي" || fifthLastChar == "و") &&
            (nextChar == sukun) &&
            (beforeChar == fathah)) {
          return true;
        }
        

      }
    }
  }

  return false;
}

////////////////
/// MAD JAIZ MUNFASIL ///
////////////////


bool madJaizMunfasil(String verse, int currentIndex) {
  if (currentIndex >= 5 && currentIndex < verse.length -4) {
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
        (beforeChar4 == "ا")) {
      return true;
    }
  }
  return false;
}

bool madJaizMunfasil2(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];

    if ((currentCharacter == "ي") &&

        ///u0648 is waw
        nextCharacter == harakat) {
      return true;
    }

    if ((currentCharacter == harakat) && beforeChar == "ي") //small alif
    {
      return true;
    }
  }
  return false;
}

bool madJaizMunfasil3(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String beforeChar = verse[currentIndex - 1];

    if ((currentCharacter == "و") &&
        nextCharacter == harakat &&
        (nextCharacter2 == "ا" || nextCharacter2 == "ء")) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (nextCharacter == "ا" || nextCharacter == "ء") &&
        beforeChar == "و") {
      return true;
    }
  }
  return false;
}

////////////////
/// MAD WAIB MUTASSIL ///
////////////////

bool madWajibMuttasil(String verse, int currentIndex) {
  if (currentIndex >= 4 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];

    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];

    if ((currentCharacter == "ا") &&
        nextCharacter == harakat &&
        (nextCharacter2 == "ء") &&
        (nextCharacter3 == tanwinDepan ||
            nextCharacter3 == tanwinAtas ||
            nextCharacter3 == tanwinBawah)) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        beforeChar == "ا" &&
        (nextCharacter == "ﺀ") &&
        (nextCharacter2 == tanwinDepan ||
            nextCharacter2 == tanwinAtas ||
            nextCharacter2 == tanwinBawah)) {
      return true;
    }

    if ((currentCharacter == "ء") &&
        (nextCharacter == tanwinDepan ||
            nextCharacter == tanwinAtas ||
            nextCharacter == tanwinBawah) &&
        beforeChar == harakat &&
        (beforeChar2 == "ا")) {
      return true;
    }

    if ((currentCharacter == tanwinDepan ||
            currentCharacter == tanwinAtas ||
            currentCharacter == tanwinBawah) &&
        (beforeChar == "ء") &&
        beforeChar2 == harakat &&
        (beforeChar3 == "ا")) {
      return true;
    }

    //Lam Alif + hamzah + harakat
    if ((currentCharacter == "ل") &&
        (nextCharacter == sukun || nextCharacter == kasrah) &&
        (nextCharacter2 == "أ") &&
        (nextCharacter3 == harakat)) {
      return true;
    }

    if ((currentCharacter == sukun || currentCharacter == kasrah) &&
        (beforeChar == "ل") &&
        (nextCharacter == "أ") &&
        (nextCharacter2 == harakat)) {
      return true;
    }

    if ((currentCharacter == "أ") &&
        (nextCharacter == harakat) &&
        (beforeChar == sukun || beforeChar == kasrah) &&
        (beforeChar2 == "ل")) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (beforeChar == "أ") &&
        (beforeChar2 == sukun || beforeChar2 == kasrah) &&
        (beforeChar3 == "ل")) {
      return true;
    }
  }
  return false;
}

bool madWajibMuttasil2(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

//smal alif = "ٰ"
    if ((currentCharacter == "ٰ") //small alif
        &&
        nextCharacter == harakat) {
      return true;
    }

    if ((currentCharacter == harakat) && (beforeChar == "ٰ") //small alif

        ) {
      return true;
    }

    if ((currentCharacter == "ٰ") //small alif
        &&
        nextCharacter == harakat &&
        (beforeChar == "ى")) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (beforeChar == "ٰ") //small alif
        &&
        (beforeChar2 == "ى")) {
      return true;
    }

    if ((currentCharacter == "ى") &&
            (nextCharacter == "ٰ") &&
            (nextCharacter2 == harakat) //small alif

        ) {
      return true;
    }

    if ((currentCharacter == "ا") &&
        (nextCharacter == harakat) &&
        (nextCharacter2 == "ئ")) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (beforeChar == "ا") &&
        (nextCharacter == "ئ")) {
      return true;
    }
  }
  return false;
}

bool madWajibMuttasil3(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];

    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

    if ((currentCharacter == "ا") &&
        (nextCharacter == harakat) &&
        nextCharacter2 == "ء" &&
        beforeChar == fathah) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (nextCharacter == "ء") &&
        beforeChar == "ا" &&
        beforeChar2 == fathah) {
      return true;
    }

    if ((currentCharacter == "ا") &&
        (nextCharacter == harakat) &&
        (nextCharacter2 == " ") &&
        (nextCharacter3 == "ء" ||
            nextCharacter3 == "أ" ||
            nextCharacter3 == "ﺇ") &&
        beforeChar == fathah) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (nextCharacter == " ") &&
        (nextCharacter2 == "ء" ||
            nextCharacter2 == "أ" ||
            nextCharacter2 == "ﺇ") &&
        beforeChar == "ا" &&
        beforeChar2 == fathah) {
      return true;
    }
  }
  return false;
}

bool madWajibMuttasil4(String verse, int currentIndex) {
  if (currentIndex < verse.length && currentIndex == 1) {
    String secondFirstChar = verse[currentIndex];

    // Check for the small alif at the first verse
    if (secondFirstChar == "ٰ") {
      return true;
    }
  }

  return false;
}

bool madWajibMuttasil5(String verse, int currentIndex) {
  if (verse.length != 3) {
    if (currentIndex < verse.length && currentIndex == 2) {
      String thirdFirstChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String nextCharacter = verse[currentIndex + 1];

        if ((thirdFirstChar == harakat) && (nextCharacter == "ء")) {
          return true;
        }
      }
    }
  }

  return false;
}

////////////////
/// MAD SILAH TAWILAH ///
////////////////


bool madSilahTawilah(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];

    String beforeChar = verse[currentIndex - 1];

// ya kecil = "ۦ"
    if ((currentCharacter == "ۦ") // ya kecil
        &&
        nextCharacter == harakat) {
      return true;
    }

    if ((currentCharacter == harakat) && beforeChar == "ۦ") // ya kecil
    {
      return true;
    }
  }
  return false;
}

bool madSilahTawilah2(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];

    if ((currentCharacter == dhammah) &&
        beforeChar == "ه" &&
        nextCharacter == smallWaw &&
        nextCharacter2 == harakat) {
      return true;
    }

    if ((currentCharacter == "ه") &&
        nextCharacter == dhammah &&
        nextCharacter2 == smallWaw &&
        nextCharacter3 == harakat) {
      return true;
    }
    if ((currentCharacter == smallWaw) &&
        beforeChar == dhammah &&
        beforeChar2 == "ه" &&
        nextCharacter == harakat) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        beforeChar == smallWaw &&
        beforeChar2 == dhammah &&
        beforeChar3 == "ه") {
      return true;
    }
  }
  return false;
}
