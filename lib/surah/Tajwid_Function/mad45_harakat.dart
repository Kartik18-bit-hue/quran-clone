////////////////
/// MAD 4-5 HARAKAT ///
////////////////

// harakat = "ٓ"
const String dhammah = "\u064F"; //baris depan
const String fathah = "\u064E"; //baris atas
const String tanwinDepan = "\u064C";

bool madJaizMunfasil(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];

    if ((currentCharacter == "ٓ") &&
        nextCharacter == " " &&
        (nextCharacter2 == "أ") &&
        nextCharacter3 == dhammah) {
      return true;
    }

    if ((currentCharacter == "أ") &&
        nextCharacter == dhammah &&
        beforeChar == " " &&
        (beforeChar2 == "ٓ")) {
      return true;
    }

    if ((currentCharacter == " ") &&
        nextCharacter == "أ" &&
        nextCharacter2 == dhammah &&
        (beforeChar == "ٓ")) {
      return true;
    }

    if ((currentCharacter == dhammah) &&
        beforeChar == "أ" &&
        beforeChar2 == " " &&
        (beforeChar3 == "ٓ")) {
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

// harakat = "ٓ"
    if ((currentCharacter == "ٓ") && beforeChar == "ا") {
      return true;
    }

    if ((currentCharacter == "ا") && nextCharacter == "ٓ") {
      return true;
    }
  }
  return false;
}

bool madWajibMuttasil(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];


 if ((currentCharacter == "ا") &&
        nextCharacter == "ٓ" &&
        (nextCharacter2 == "ﺀ") &&
        nextCharacter3 == tanwinDepan) {
      return true;
    }

    if ((currentCharacter == "ٓ") &&
        beforeChar == "ا" &&
        (nextCharacter == "ﺀ") &&
        nextCharacter2 == tanwinDepan) {
      return true;
    }

    if ((currentCharacter == "ﺀ") &&
        nextCharacter == tanwinDepan &&
        beforeChar == "ا" &&
        (beforeChar2 == "ٓ")) {
      return true;
    }
    if ((currentCharacter == tanwinDepan) &&
        beforeChar == "ﺀ" &&
        beforeChar2 == "ا" &&
        (beforeChar3 == "ٓ")) {
      return true;
    }

  }
  return false;
}



















///bool isAlifSakinah(String char, int num) {
 // if (char == 'ﺂ' || char == 'ﺁ') {
  //  return true;}}

//bool isHamzah(String char) {
 // List<String> chars = ['ﺀ', 'ﺇ', 'ﺃ', 'ﺃ', 'ﺆ', 'ﵕ', 'ﴣ', 'ﺉ', 'ﺀ'];

 // if (chars.contains(char)) {
 //   return true;
 // } else {
    // check home for hamzah case
 //   if (char == 'ﴢ') {
 //     return true;
 //   } else {
 //     return false;
 //   }
 // }
//}

//bool isYa(String char) {
 // List<String> chars = ['ﻳ', 'ﻴ'];

 // if (chars.contains(char)) {
 //   return true;
 // } else {
 //   return false;
  //}
//}

//bool isWaw(String char) {
 // List<String> chars = ['ﻭ', 'ﻮ'];

//  if (chars.contains(char)) {
 //   return true;
 // } else {
 //   return false;
//  }
//}

//bool isAlif(String char) {
 // List<String> chars = ['ﺍ'       , 'ﺎ', 'ﵐ', '﮳', '﮴', 'ﻰ', 'ﻯ'      ];

 // if (chars.contains(char)) {
 //   return true;
 // } else {
 //   return false;
 // }
//}
