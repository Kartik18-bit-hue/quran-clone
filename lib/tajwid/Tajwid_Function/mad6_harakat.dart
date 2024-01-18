import 'package:quran_tajweed3/tajwid/Tajwid_Function/baris_huruf.dart';
////////////////
/// MAD 6HARAKAT ///
////////////////

////////////////
/// MAD ARIDH LISSUKUN
////////////////

bool madAridhLissukun6Harakat(String verse, int currentIndex) {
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

bool madLin6Harakat(String verse, int currentIndex) {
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
/// Mad Lazim Kalimi Muthaqqal ///
////////////////

bool kalimiMuthaqqal(String verse, int currentIndex) {
  if (currentIndex >= 5 && currentIndex < verse.length - 4) {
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
        (nextCharacter == harakat) &&
        (nextCharacter2 == "ب" ||
            nextCharacter2 == "ت" ||
            nextCharacter2 == "ث" ||
            nextCharacter2 == "ج" ||
            nextCharacter2 == "ح" ||
            nextCharacter2 == "خ" ||
            nextCharacter2 == "د" ||
            nextCharacter2 == "ذ" ||
            nextCharacter2 == "ر" ||
            nextCharacter2 == "ز" ||
            nextCharacter2 == "س" ||
            nextCharacter2 == "ش" ||
            nextCharacter2 == "ص" ||
            nextCharacter2 == "ض" ||
            nextCharacter2 == "ط" ||
            nextCharacter2 == "ظ" ||
            nextCharacter2 == "ع" ||
            nextCharacter2 == "غ" ||
            nextCharacter2 == "ف" ||
            nextCharacter2 == "ق" ||
            nextCharacter2 == "ك" ||
            nextCharacter2 == "ل" ||
            nextCharacter2 == "م" ||
            nextCharacter2 == "ن" ||
            nextCharacter2 == "ه" ||
            nextCharacter2 == "و" ||
            nextCharacter2 == "ي") &&
        (nextCharacter3 == syaddah) &&
        (nextCharacter4 == fathah ||
            nextCharacter4 == kasrah ||
            nextCharacter4 == dhammah)) {
      return true;
    }

    if ((currentCharacter == harakat) &&
        (beforeChar == "ا") &&
        (nextCharacter == "ب" ||
            nextCharacter == "ت" ||
            nextCharacter == "ث" ||
            nextCharacter == "ج" ||
            nextCharacter == "ح" ||
            nextCharacter == "خ" ||
            nextCharacter == "د" ||
            nextCharacter == "ذ" ||
            nextCharacter == "ر" ||
            nextCharacter == "ز" ||
            nextCharacter == "س" ||
            nextCharacter == "ش" ||
            nextCharacter == "ص" ||
            nextCharacter == "ض" ||
            nextCharacter == "ط" ||
            nextCharacter == "ظ" ||
            nextCharacter == "ع" ||
            nextCharacter == "غ" ||
            nextCharacter == "ف" ||
            nextCharacter == "ق" ||
            nextCharacter == "ك" ||
            nextCharacter == "ل" ||
            nextCharacter == "م" ||
            nextCharacter == "ن" ||
            nextCharacter == "ه" ||
            nextCharacter == "و" ||
            nextCharacter == "ي") &&
        (nextCharacter2 == syaddah) &&
        (nextCharacter3 == fathah ||
            nextCharacter3 == kasrah ||
            nextCharacter3 == dhammah)) {
      return true;
    }

    if ((currentCharacter == "ب" ||
            currentCharacter == "ت" ||
            currentCharacter == "ث" ||
            currentCharacter == "ج" ||
            currentCharacter == "ح" ||
            currentCharacter == "خ" ||
            currentCharacter == "د" ||
            currentCharacter == "ذ" ||
            currentCharacter == "ر" ||
            currentCharacter == "ز" ||
            currentCharacter == "س" ||
            currentCharacter == "ش" ||
            currentCharacter == "ص" ||
            currentCharacter == "ض" ||
            currentCharacter == "ط" ||
            currentCharacter == "ظ" ||
            currentCharacter == "ع" ||
            currentCharacter == "غ" ||
            currentCharacter == "ف" ||
            currentCharacter == "ق" ||
            currentCharacter == "ك" ||
            currentCharacter == "ل" ||
            currentCharacter == "م" ||
            currentCharacter == "ن" ||
            currentCharacter == "ه" ||
            currentCharacter == "و" ||
            currentCharacter == "ي") &&
        (nextCharacter == syaddah) &&
        (nextCharacter2 == fathah ||
            nextCharacter2 == kasrah ||
            nextCharacter2 == dhammah) &&
        (beforeChar == harakat) &&
        (beforeChar2 == "ا")) {
      return true;
    }
    if ((currentCharacter == syaddah) &&
        (nextCharacter == fathah ||
            nextCharacter == kasrah ||
            nextCharacter == dhammah) &&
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
            beforeChar == "ي") &&
        (beforeChar2 == harakat) &&
        (beforeChar3 == "ا")) {
      return true;
    }
    if ((currentCharacter == fathah ||
            currentCharacter == kasrah ||
            currentCharacter == dhammah) &&
        (beforeChar == syaddah) &&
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
            beforeChar2 == "ي") &&
        (beforeChar3 == harakat) &&
        (beforeChar4 == "ا")) {
      return true;
    }
  }
  return false;
}

bool kalimiMuthaqqal2(String verse, int currentIndex) {
  if (verse.length != 3) {
    if (currentIndex == verse.length - 3) {
      String thirdLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        //String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];
        String beforeChar3 = verse[currentIndex - 3];
        //String beforeChar4 = verse[currentIndex - 4];

          if ((thirdLastChar == fathah ||
                thirdLastChar == kasrah ||
                thirdLastChar == dhammah) &&
            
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
                beforeChar2 == "ي") &&
            (beforeChar3 == harakat) ) {
          return true;
        }
        
      }
    }
  }

  if (verse.length != 4) {
    if (currentIndex == verse.length - 4) {
      String forthLastChar = verse[currentIndex];

      if (currentIndex + 4 < verse.length) {
        String nextCharacter = verse[currentIndex + 1];
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];
        String beforeChar3 = verse[currentIndex - 3];
        String beforeChar4 = verse[currentIndex - 4];

        if ((forthLastChar == fathah ||
                forthLastChar == kasrah ||
                forthLastChar == dhammah) &&
            (beforeChar == syaddah) &&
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
                beforeChar2 == "ي") &&
            (beforeChar3 == harakat) &&
            (beforeChar4 == "ا")) {
          return true;
        }

        if ((forthLastChar == syaddah) &&
            (nextCharacter == fathah ||
                nextCharacter == kasrah ||
                nextCharacter == dhammah) &&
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
                beforeChar == "ي") &&
            (beforeChar2 == harakat) &&
            (beforeChar3 == "ا")) {
          return true;
        }
      }
    }
  }

if (verse.length != 4) {
    if (currentIndex == verse.length - 4) {
      String forthLastChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        //String nextCharacter = verse[currentIndex + 1];
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];
        //String beforeChar3 = verse[currentIndex - 3];
        //String beforeChar4 = verse[currentIndex - 4];

        if ((forthLastChar == syaddah) &&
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
                beforeChar == "ي") &&
            (beforeChar2 == harakat)) {
          return true;
        }
      }
    }
  }

  if (verse.length != 5) {
    if (currentIndex == verse.length - 5) {
      String fifthLastChar = verse[currentIndex];

      if (currentIndex + 3 < verse.length) {
        String nextCharacter = verse[currentIndex + 1];
        String nextCharacter2 = verse[currentIndex + 2];
        String beforeChar = verse[currentIndex - 1];
        String beforeChar2 = verse[currentIndex - 2];
        String beforeChar3 = verse[currentIndex - 3];

        if ((fifthLastChar == syaddah) &&
            (nextCharacter == fathah ||
                nextCharacter == kasrah ||
                nextCharacter == dhammah) &&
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
                beforeChar == "ي") &&
            (beforeChar2 == harakat) &&
            (beforeChar3 == "ا")) {
          return true;
        }

        if ((fifthLastChar == "ب" ||
                fifthLastChar == "ت" ||
                fifthLastChar == "ث" ||
                fifthLastChar == "ج" ||
                fifthLastChar == "ح" ||
                fifthLastChar == "خ" ||
                fifthLastChar == "د" ||
                fifthLastChar == "ذ" ||
                fifthLastChar == "ر" ||
                fifthLastChar == "ز" ||
                fifthLastChar == "س" ||
                fifthLastChar == "ش" ||
                fifthLastChar == "ص" ||
                fifthLastChar == "ض" ||
                fifthLastChar == "ط" ||
                fifthLastChar == "ظ" ||
                fifthLastChar == "ع" ||
                fifthLastChar == "غ" ||
                fifthLastChar == "ف" ||
                fifthLastChar == "ق" ||
                fifthLastChar == "ك" ||
                fifthLastChar == "ل" ||
                fifthLastChar == "م" ||
                fifthLastChar == "ن" ||
                fifthLastChar == "ه" ||
                fifthLastChar == "و" ||
                fifthLastChar == "ي") &&
            (nextCharacter == syaddah) &&
            (nextCharacter2 == fathah ||
                nextCharacter2 == kasrah ||
                nextCharacter2 == dhammah) &&
            (beforeChar == harakat) &&
            (beforeChar2 == "ا")) {
          return true;
        }
      }
    }
  }

  return false;
}
