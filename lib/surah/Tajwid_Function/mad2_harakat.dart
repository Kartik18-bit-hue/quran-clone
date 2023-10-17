////////////////
/// TANDA @ BARIS
////////////////

const String sukun = "\u06E1"; //tanda mati @ sukun
const String syaddah = "\u0651"; //syaddah @ sabdu
const String wakfu = "\u06D7"; //small qaf lam
const String wakafJaiz = "\u06DA"; //small jim
const String harakat = "ٓ"; //harakat
//small mim = "ۢ" @ "ۭ"
//small alif = "ٰ"

const String fathah = "\u064E"; //baris atas
const String kasrah = "\u0650"; //baris bawah
const String dhammah = "\u064F"; //baris depan

const String tanwinBawah = "\u064D"; //baris bawah (tanwin)
const String tanwinDepan = "\u064C"; //baris depan (tanwin)
const String tanwinAtas = "\u064B"; //baris atas (tanwin)

////////////////
/// MAD 2 HARAKAT ///
////////////////

bool isMadAsli(String verse, int currentIndex) {
  if (currentIndex >= 4 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];
    String beforeChar4 = verse[currentIndex - 4];

    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String nextCharacter4 = verse[currentIndex + 4];


//small alif
    if ((currentCharacter == "ا") &&
        (beforeChar == fathah) &&
        (nextCharacter != "ٓ")) {
      return true;
    }

//Lam Alif
    if ((currentCharacter == fathah) &&
        (beforeChar == "ل") &&
        (nextCharacter == "ا") &&
        (nextCharacter2 != harakat)) {
      return true;
    }

    if ((currentCharacter == "ل") &&
        (nextCharacter == fathah) &&
        (nextCharacter2 == "ا") &&
        (nextCharacter3 != harakat)) {
      return true;
    }

//Lam Alif + syaddah
    if ((currentCharacter == "ل") &&
        (nextCharacter == syaddah) &&
        (nextCharacter2 == fathah) &&
        (nextCharacter3 == "ا") &&
        (nextCharacter4 != harakat) 
        ) {
      return true;
    }

    if ((currentCharacter == fathah) &&
        (beforeChar == syaddah) &&
        (beforeChar2 == "ل") &&
        (nextCharacter == "ا") &&
        (nextCharacter2 != harakat)) {
      return true;
    }

    if ((currentCharacter == syaddah) &&
        (beforeChar == "ل") &&
        (nextCharacter == fathah) &&
        (nextCharacter2 == "ا") &&
        (nextCharacter3 != harakat)
        ) {
      return true;
    }

    if ((currentCharacter == "ا") &&
        (nextCharacter != harakat) &&
        (beforeChar == "ل") &&
        (beforeChar2 == syaddah) &&
        (beforeChar3 == fathah) 
        ) {
      return true;
    }

     if ((currentCharacter != harakat) &&
        (beforeChar == "ا") &&
        (beforeChar2 == "ل") &&
        (beforeChar3 == syaddah) &&
        (beforeChar4 == fathah) 
        ) {
      return true;
    }

//Mad Asli

    if ((currentCharacter == "ا") &&
        (beforeChar == fathah) &&
        (nextCharacter != harakat && nextCharacter != sukun && nextCharacter != syaddah && nextCharacter != fathah && nextCharacter != kasrah && nextCharacter != dhammah)) {
      return true;
    }

     if ((currentCharacter == "ي") &&
        (beforeChar == kasrah) &&
        (nextCharacter != harakat && nextCharacter != sukun && nextCharacter != syaddah && nextCharacter != fathah && nextCharacter != kasrah && nextCharacter != dhammah )) {
      return true;
    }

    if ((currentCharacter == "و") &&
      (beforeChar == dhammah) &&
      (beforeChar2 != "أ") &&
      (nextCharacter != harakat) && (nextCharacter != syaddah) && (nextCharacter != fathah) && (nextCharacter != kasrah) && (nextCharacter != dhammah)) {
    return true;
    }

    if ((currentCharacter == "ٰ" || currentCharacter == "ٖ" ) //smal alif 
            &&
            (nextCharacter != harakat) 

        ) {
      return true;
    }

     if (currentCharacter == "ٰ") {
      return true;
    }
  }

  return false;
}

bool isMadAsli2(int currentIndex, String verse) {
    if (currentIndex < verse.length && currentIndex == 2) {
    String thirdFirstChar = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
  
  //small alif at the first verse
    if (thirdFirstChar == "ٰ") {
      return true;
    }

    // if ((thirdFirstChar == "و") &&
    //     (beforeChar == dhammah) &&
    //   (nextCharacter != harakat) && (nextCharacter != sukun) && (nextCharacter != syaddah) && (nextCharacter != fathah) && (nextCharacter != kasrah) && (nextCharacter != dhammah)
    //     ) {
    //   return true;
    // }

  }

  return false;
}

bool isMadAsli3(int currentIndex, String verse) {

    if (currentIndex == verse.length - 3) {
    String thirdLastChar = verse[currentIndex];

    if (thirdLastChar ==  "ٰ") //small alif
    {
      return true;
    }
  }
  return false;
}

bool isMadAridhLissukun(int currentIndex, String verse) {
  if (currentIndex == verse.length - 3) {
    String thirdLastChar = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];

    if ((thirdLastChar == "ي") && (beforeChar == kasrah)) {
      return true;
    }

    if ((thirdLastChar == "و") && (beforeChar == dhammah)) {
      return true;
    }
  }
  return false;
}

bool isMadBadal(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];

    if ((currentCharacter == "ا" ||
            currentCharacter == "و" ||
            currentCharacter == "ي") &&
        (nextCharacter != sukun) &&
        (beforeChar == fathah ||
            beforeChar == kasrah ||
            beforeChar == dhammah) &&
        (beforeChar2 == "ء")) {
      return true;
    }

    if ((currentCharacter == "ء") &&
        (nextCharacter == fathah ||
            nextCharacter == kasrah ||
            nextCharacter == dhammah) &&
        (nextCharacter2 == "ا" ||
            nextCharacter2 == "و" ||
            nextCharacter2 == "ي") &&
        (nextCharacter3 != sukun)) {
      return true;
    }

    // if ((currentCharacter == "أ" || currentCharacter == "إ") &&
    //     (nextCharacter == fathah ||
    //         nextCharacter == kasrah ||
    //         nextCharacter == dhammah)) {
    //   return true;
    // }

    // if ((currentCharacter == fathah ||
    //         currentCharacter == kasrah ||
    //         currentCharacter == dhammah) &&
    //     (beforeChar == "أ" || beforeChar == "إ")) {
    //   return true;
    // }
  }

  return false;
}


// bool isMadBadal2(int currentIndex, String verse) {

//   if (currentIndex < verse.length && currentIndex == 0) {
//     String firstChar = verse[currentIndex];
//     String nextCharacter = verse[currentIndex + 1];
//     String nextCharacter2 = verse[currentIndex + 2];

//     if ((firstChar == "أ" || firstChar == "إ") &&
//         (nextCharacter == fathah ||
//             nextCharacter == kasrah ||
//             nextCharacter == dhammah) &&
//             (nextCharacter2 == "و")
//             ) {
//       return true;
//     }
//   }

//   if (currentIndex < verse.length && currentIndex == 1) {
//     String secondFirstChar = verse[currentIndex];
//     String beforeChar = verse[currentIndex - 1];
//     String nextCharacter = verse[currentIndex + 1];

//     if ((secondFirstChar == fathah ||
//             secondFirstChar == kasrah ||
//             secondFirstChar == dhammah) &&
//         (beforeChar == "أ" || beforeChar == "إ") && 
//         (nextCharacter == "و")) {
//       return true;
//     }
//   }

//   return false;
// }



bool isMadIwad(int currentIndex, String verse) {
  if (currentIndex == verse.length - 1) {
    String lastChar = verse[currentIndex];
    String secondLastChar = verse[currentIndex - 1];

    if ((lastChar == "ا") &&
        (secondLastChar == fathah ||
            secondLastChar == tanwinDepan ||
            secondLastChar == tanwinBawah ||
            secondLastChar == tanwinAtas)) {
      return true;
    }
  }
  return false;
}

bool isMadLin(int currentIndex, String verse) {
  if (currentIndex == verse.length - 3) {
    String thirdLastChar = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];

    if ((thirdLastChar == sukun) && (beforeChar == "ي" || beforeChar == "و")) {
      return true;
    }

    if ((thirdLastChar == "ا")) {
      return true;
    }
  }

  if (currentIndex == verse.length - 4) {
    String forthLastChar = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];

    if ((forthLastChar == "ي" || forthLastChar == "و") &&
        (nextCharacter == sukun)) {
      return true;
    }

    if ((forthLastChar == sukun) && (beforeChar == "ي" || beforeChar == "و")) {
      return true;
    }
  }

  if (currentIndex == verse.length - 5) {
    String fifthLastChar = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];

    if ((fifthLastChar == "ي" || fifthLastChar == "و") &&
        (nextCharacter == sukun)) {
      return true;
    }
  }

  return false;
}

bool isMadLin2(String verse, int currentIndex) {
  if (currentIndex >= 4 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar3 = verse[currentIndex - 3];
    String beforeChar4 = verse[currentIndex - 4];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter3 = verse[currentIndex + 3];
    String nextCharacter4 = verse[currentIndex + 4];

    if ((currentCharacter == "ي") &&
        (nextCharacter == sukun) &&
        (nextCharacter4 == wakafJaiz)) {
      return true;
    }

    if ((currentCharacter == sukun) &&
        (beforeChar == "ي") &&
        (nextCharacter3 == wakafJaiz)) {
      return true;
    }

    if ((currentCharacter == wakafJaiz) &&
        (beforeChar3 == sukun) &&
        (beforeChar4 == "ي")) {
      return true;
    }
  }
  return false;
}

bool isMadSilahQasirah(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];

    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];


    if ((currentCharacter == "ه") //Ha Dhamir
            &&
            (nextCharacter == kasrah || nextCharacter == dhammah) &&
            (nextCharacter2 == "ۦ" || 
            nextCharacter2 == "ۥ") && // Madd (small wau)
            (nextCharacter3 != harakat)
        ) {
      return true;
    }

    if ((currentCharacter == "ۦ" || currentCharacter == "ۥ") &&
        (nextCharacter != harakat) &&
        (beforeChar == kasrah || beforeChar == dhammah) &&
        (beforeChar2 == "ه")) {
      return true;
    }

    if ((currentCharacter == kasrah || currentCharacter == dhammah) &&
        (beforeChar == "ه") &&
        (nextCharacter == "ۦ" || nextCharacter == "ۥ") &&
        (nextCharacter2 != harakat)
        ) {
      return true;
    }
  }
  return false;
}
