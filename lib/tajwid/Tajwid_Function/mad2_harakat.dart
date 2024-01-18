import 'package:quran_tajweed3/tajwid/Tajwid_Function/baris_huruf.dart';

//small mim = "ۢ" @ "ۭ"
//small alif = "ٰ"

////////////////
/// MAD ASLI ///
////////////////

bool madAsli(String verse, int currentIndex) {
  if (currentIndex >= 5 && currentIndex < verse.length - 4) {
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
        (nextCharacter4 != harakat)) {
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
        (nextCharacter3 != harakat)) {
      return true;
    }

    if ((currentCharacter == "ا") &&
        (nextCharacter != harakat) &&
        (beforeChar == "ل") &&
        (beforeChar2 == syaddah) &&
        (beforeChar3 == fathah)) {
      return true;
    }

    if ((currentCharacter != harakat) &&
        (beforeChar == "ا") &&
        (beforeChar2 == "ل") &&
        (beforeChar3 == syaddah) &&
        (beforeChar4 == fathah)) {
      return true;
    }

//Mad Asli

    if ((currentCharacter == "ا") &&
        (beforeChar == fathah) &&
        (nextCharacter != harakat &&
            nextCharacter != sukun &&
            nextCharacter != syaddah &&
            nextCharacter != fathah &&
            nextCharacter != kasrah &&
            nextCharacter != dhammah)) {
      return true;
    }

    if ((currentCharacter == "ي") &&
        (beforeChar == kasrah) &&
        (nextCharacter != harakat &&
            nextCharacter != sukun &&
            nextCharacter != syaddah &&
            nextCharacter != fathah &&
            nextCharacter != kasrah &&
            nextCharacter != dhammah)) {
      return true;
    }

    if ((currentCharacter == "و") &&
        (beforeChar == dhammah) &&
        (beforeChar2 != "أ") &&
        (nextCharacter != harakat) &&
        (nextCharacter != syaddah) &&
        (nextCharacter != fathah) &&
        (nextCharacter != kasrah) &&
        (nextCharacter != dhammah)) {
      return true;
    }

    if ((currentCharacter == "ٰ" || currentCharacter == "ٖ") //smal alif
        &&
        (nextCharacter != harakat)) {
      return true;
    }

    if (currentCharacter == "ٰ") {
      return true;
    }

    if ((currentCharacter == "ى") &&
        (beforeChar != tanwinAtas &&
            beforeChar != tanwinBawah &&
            beforeChar != tanwinDepan) &&
        (nextCharacter != "ٰ" || nextCharacter != "ٖ") //smal alif
        &&
        (nextCharacter2 != harakat)) {
      return true;
    }
  }

  return false;
}

bool madAsli2(String verse, int currentIndex) {
  if (currentIndex < verse.length && currentIndex == 2) {
    String thirdFirstChar = verse[currentIndex];

    if (currentIndex + 4 < verse.length) {
      String nextCharacter = verse[currentIndex + 1];
      String nextCharacter2 = verse[currentIndex + 2];
      String nextCharacter3 = verse[currentIndex + 3];
      String nextCharacter4 = verse[currentIndex + 4];

      String beforeChar = verse[currentIndex - 1];

      // Check for the small alif at the first verse
      if (thirdFirstChar == "ٰ") {
        return true;
      }

      if (thirdFirstChar == "ل" &&
          nextCharacter == syaddah &&
          nextCharacter2 == fathah &&
          nextCharacter3 == "ا" &&
          nextCharacter4 != harakat) {
        return true;
      }

      if ((thirdFirstChar == "ي") &&
          (beforeChar == kasrah) &&
          (nextCharacter != harakat &&
              nextCharacter != sukun &&
              nextCharacter != syaddah &&
              nextCharacter != fathah &&
              nextCharacter != kasrah &&
              nextCharacter != dhammah)) {
        return true;
      }
    }
  }

  return false;
}

bool madAsli3(String verse, int currentIndex) {
  if (currentIndex < verse.length && currentIndex == 3) {
    String forthFirstChar = verse[currentIndex];

    if (currentIndex + 3 < verse.length) {
      String beforeChar = verse[currentIndex - 1];
      String nextCharacter = verse[currentIndex + 1];
      String nextCharacter2 = verse[currentIndex + 2];
      String nextCharacter3 = verse[currentIndex + 3];

      if ((forthFirstChar == syaddah) &&
          (beforeChar == "ل") &&
          (nextCharacter == fathah) &&
          (nextCharacter2 == "ا") &&
          (nextCharacter3 != harakat)) {
        return true;
      }
    }
  }

  return false;
}

bool madAsli4(String verse, int currentIndex) {
  if (currentIndex == verse.length - 1) {
    String lastChar = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];

    if ((lastChar == "ٰ" || lastChar == "ٖ") //smal alif
        &&
        (beforeChar == "ى")) {
      return true;
    }

    if ((lastChar == "ى")) {
      return true;
    }
  }
  return false;
}

bool madAsli5(String verse, int currentIndex) {
  if (currentIndex == verse.length - 2) {
    String secondLastChar = verse[currentIndex];

    if (secondLastChar == "ى") {
      return true;
    }
  }
  return false;
}

bool madAsli6(String verse, int currentIndex) {
  if (verse.length != 3) {
    if (currentIndex == verse.length - 3) {
      String thirdLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];

        if (thirdLastChar == "ٰ") //small alif
        {
          return true;
        }

        if ((thirdLastChar == "ى") &&
            (beforeChar == harakat) //smal alif
            &&
            (beforeChar2 == "ٰ" || beforeChar2 == "ٖ")) {
          return true;
        }
      }
    }
  }
  return false;
}

////////////////
/// MAD ARIDH LISSUKUN
////////////////

bool madAridhLissukun(String verse, int currentIndex) {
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
/// MAD BADAL///
////////////////

bool madBadal(String verse, int currentIndex) {
  // if (currentIndex >= 3 && currentIndex < verse.length) {
  //   String currentCharacter = verse[currentIndex];
  //   String beforeChar = verse[currentIndex - 1];
  //   String beforeChar2 = verse[currentIndex - 2];
  //   String nextCharacter = verse[currentIndex + 1];
  //   String nextCharacter2 = verse[currentIndex + 2];
  //   String nextCharacter3 = verse[currentIndex + 3];

  //   if ((currentCharacter == "ا" ||
  //           currentCharacter == "و" ||
  //           currentCharacter == "ي") &&
  //       (nextCharacter != sukun) &&
  //       (beforeChar == fathah ||
  //           beforeChar == kasrah ||
  //           beforeChar == dhammah) &&
  //       (beforeChar2 == "ء")) {
  //     return true;
  //   }

  //   if ((currentCharacter == "ء") &&
  //       (nextCharacter == fathah ||
  //           nextCharacter == kasrah ||
  //           nextCharacter == dhammah) &&
  //       (nextCharacter2 == "ا" ||
  //           nextCharacter2 == "و" ||
  //           nextCharacter2 == "ي") &&
  //       (nextCharacter3 != sukun)) {
  //     return true;
  //   }

  //   if ((currentCharacter == fathah ||
  //           currentCharacter == kasrah ||
  //           currentCharacter == dhammah) &&
  //       (beforeChar == "ء") &&
  //       (nextCharacter == "ا" ||
  //           nextCharacter == "و" ||
  //           nextCharacter == "ي") &&
  //       (nextCharacter2 != sukun)) {
  //     return true;
  //   }
  // }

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

////////////////
/// MAD IWAD ///
////////////////
// bool madIwad2(String verse, int currentIndex) {
//   if (currentIndex == verse.length - 1) {
//     String lastChar = verse[currentIndex];

//       String beforeChar = verse[currentIndex - 1];
//       String beforeChar2 = verse[currentIndex - 2];

//       if ((lastChar == "ا") &&
//           (beforeChar == tanwinAtas) &&
//           (beforeChar2 == "ب" ||
//               beforeChar2 == "ت" ||
//               beforeChar2 == "ث" ||
//               beforeChar2 == "ج" ||
//               beforeChar2 == "ح" ||
//               beforeChar2 == "خ" ||
//               beforeChar2 == "د" ||
//               beforeChar2 == "ذ" ||
//               beforeChar2 == "ر" ||
//               beforeChar2 == "ز" ||
//               beforeChar2 == "س" ||
//               beforeChar2 == "ش" ||
//               beforeChar2 == "ص" ||
//               beforeChar2 == "ض" ||
//               beforeChar2 == "ط" ||
//               beforeChar2 == "ظ" ||
//               beforeChar2 == "ع" ||
//               beforeChar2 == "غ" ||
//               beforeChar2 == "ف" ||
//               beforeChar2 == "ق" ||
//               beforeChar2 == "ك" ||
//               beforeChar2 == "ل" ||
//               beforeChar2 == "م" ||
//               beforeChar2 == "ن" ||
//               beforeChar2 == "ه" ||
//               beforeChar2 == "و" ||
//               beforeChar2 == "ي")) {
//         return true;
//       }
//   }
//   return false;
// }

bool madIwad(String verse, int currentIndex) {
  if (verse.length != 1) {
    if (currentIndex == verse.length - 1) {
      String lastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];

        if ((lastChar == "ا") &&
            (beforeChar == tanwinAtas) &&
            (beforeChar2 == "ب" ||
                beforeChar2 == "ت" ||
                beforeChar2 == "ث" ||
                beforeChar2 == "ج" ||
                beforeChar2 == "ح" ||
                beforeChar2 == "خ" ||
                beforeChar2 == "د" ||
                beforeChar2 == "ذ" ||
                beforeChar2 == "ر" ||
                beforeChar2 == "ز" ||
                beforeChar2 == "س" ||
                beforeChar2 == "ش" ||
                beforeChar2 == "ص" ||
                beforeChar2 == "ض" ||
                beforeChar2 == "ط" ||
                beforeChar2 == "ظ" ||
                beforeChar2 == "ع" ||
                beforeChar2 == "غ" ||
                beforeChar2 == "ف" ||
                beforeChar2 == "ق" ||
                beforeChar2 == "ك" ||
                beforeChar2 == "ل" ||
                beforeChar2 == "م" ||
                beforeChar2 == "ن" ||
                beforeChar2 == "ه" ||
                beforeChar2 == "و" ||
                beforeChar2 == "ي")) {
          return true;
        }
      }
    }
  }

  if (verse.length != 2) {
    if (currentIndex == verse.length - 2) {
      String secondLastChar = verse[currentIndex];

      String nextCharacter = verse[currentIndex + 1];
      String beforeChar = verse[currentIndex - 1];

      if ((secondLastChar == tanwinAtas) &&
          (nextCharacter == "ا") &&
          (beforeChar == "ب" ||
              beforeChar == "ت" ||
              beforeChar == "ث" ||
              beforeChar == "ج" ||
              beforeChar == "ح" ||
              beforeChar == "خ" ||
              beforeChar == "د" ||
              beforeChar == "ذ" ||
              beforeChar == "ر" ||
              beforeChar == "ز" ||
              beforeChar == "س" ||
              beforeChar == "ش" ||
              beforeChar == "ص" ||
              beforeChar == "ض" ||
              beforeChar == "ط" ||
              beforeChar == "ظ" ||
              beforeChar == "ع" ||
              beforeChar == "غ" ||
              beforeChar == "ف" ||
              beforeChar == "ق" ||
              beforeChar == "ك" ||
              beforeChar == "ل" ||
              beforeChar == "م" ||
              beforeChar == "ن" ||
              beforeChar == "ه" ||
              beforeChar == "و" ||
              beforeChar == "ي")) {
        return true;
      }
    }
  }

  if (verse.length != 3) {
    if (currentIndex == verse.length - 3) {
      String thirdLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String nextCharacter = verse[currentIndex + 1];
        String nextCharacter2 = verse[currentIndex + 2];

        if ((thirdLastChar == "ب" ||
                thirdLastChar == "ت" ||
                thirdLastChar == "ث" ||
                thirdLastChar == "ج" ||
                thirdLastChar == "ح" ||
                thirdLastChar == "خ" ||
                thirdLastChar == "د" ||
                thirdLastChar == "ذ" ||
                thirdLastChar == "ر" ||
                thirdLastChar == "ز" ||
                thirdLastChar == "س" ||
                thirdLastChar == "ش" ||
                thirdLastChar == "ص" ||
                thirdLastChar == "ض" ||
                thirdLastChar == "ط" ||
                thirdLastChar == "ظ" ||
                thirdLastChar == "ع" ||
                thirdLastChar == "غ" ||
                thirdLastChar == "ف" ||
                thirdLastChar == "ق" ||
                thirdLastChar == "ك" ||
                thirdLastChar == "ل" ||
                thirdLastChar == "م" ||
                thirdLastChar == "ن" ||
                thirdLastChar == "ه" ||
                thirdLastChar == "و" ||
                thirdLastChar == "ي") &&
            (nextCharacter == tanwinAtas) &&
            (nextCharacter2 == "ا")) {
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

bool madLin(String verse, int currentIndex) {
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

  if (verse.length != 4) {
    if (currentIndex == verse.length - 4) {
      String forthLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String beforeChar = verse[currentIndex - 1];
        String nextChar = verse[currentIndex + 1];

        if ((forthLastChar == "ي" || forthLastChar == "و") &&
            (nextChar == sukun) &&
            (beforeChar == fathah)) {
          return true;
        }

        if ((forthLastChar == sukun) &&
            (nextChar == "ي" || nextChar == "و") &&
            (beforeChar == fathah)) {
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

bool madLin2(String verse, int currentIndex) {
  if (currentIndex >= 5 && currentIndex < verse.length - 4) {
    String currentCharacter = verse[currentIndex];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    // String beforeChar3 = verse[currentIndex - 3];
    // String beforeChar4 = verse[currentIndex - 4];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter3 = verse[currentIndex + 3];
    String nextCharacter4 = verse[currentIndex + 4];

    if ((currentCharacter == sukun) &&
        (beforeChar == "ي" || beforeChar == "و") &&
        (beforeChar2 == fathah)) {
      return true;
    }

    if ((currentCharacter == "ي" || currentCharacter == "و") &&
        (nextCharacter == sukun) &&
        (beforeChar == fathah)) {
      return true;
    }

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

    // if ((currentCharacter == wakafJaiz) &&
    //     (beforeChar3 == sukun) &&
    //     (beforeChar4 == "ي")) {
    //   return true;
    // }
  }
  return false;
}

////////////////
/// MAD SILAH QASIRAH
////////////////

bool madSilahQasirah(String verse, int currentIndex) {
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
        (nextCharacter2 == "ۦ" || nextCharacter2 == "ۥ") && // Madd (small wau)
        (nextCharacter3 != harakat)) {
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
        (nextCharacter2 != harakat)) {
      return true;
    }
  }
  return false;
}

bool madSilahQasirah2(String verse, int currentIndex) {
  if (currentIndex < verse.length && currentIndex == 2) {
    String thirdFirstChar = verse[currentIndex];

    if (currentIndex + 3 < verse.length) {
      String nextCharacter = verse[currentIndex + 1];
      String nextCharacter2 = verse[currentIndex + 2];
      String nextCharacter3 = verse[currentIndex + 3];

      if ((thirdFirstChar == "ه") //Ha Dhamir
          &&
          (nextCharacter == kasrah || nextCharacter == dhammah) &&
          (nextCharacter2 == "ۦ" ||
              nextCharacter2 == "ۥ") && // Madd (small wau)
          (nextCharacter3 != harakat)) {
        return true;
      }
    }
  }
  return false;
}
