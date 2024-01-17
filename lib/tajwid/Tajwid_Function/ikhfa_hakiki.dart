import 'package:quran_tajweed3/tajwid/Tajwid_Function/baris_huruf.dart';

bool ikhfaHakiki(String verse, int currentIndex) {
  if (currentIndex >= 3 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    // String nextCharacter4 = verse[currentIndex + 4];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];
    // String beforeChar4 = verse[currentIndex - 4];

    if ((currentCharacter == "ن" ||
            currentCharacter == tanwinAtas ||
            currentCharacter == tanwinBawah ||
            currentCharacter == tanwinDepan) &&
        (nextCharacter == " ") &&
        (nextCharacter2 == "ت" ||
            nextCharacter2 == "ث" ||
            nextCharacter2 == "ج" ||
            nextCharacter2 == "د" ||
            nextCharacter2 == "ذ" ||
            nextCharacter2 == "ز" ||
            nextCharacter2 == "س" ||
            nextCharacter2 == "ش" ||
            nextCharacter2 == "ص" ||
            nextCharacter2 == "ض" ||
            nextCharacter2 == "ط" ||
            nextCharacter2 == "ظ" ||
            nextCharacter2 == "ف" ||
            nextCharacter2 == "ق" ||
            nextCharacter2 == "ك") &&
        (nextCharacter3 == fathah ||
            nextCharacter3 == kasrah ||
            nextCharacter3 == dhammah)) {
      return true;
    }
    if ((currentCharacter == fathah ||
            currentCharacter == kasrah ||
            currentCharacter == dhammah) &&
        (beforeChar == "ت" ||
            beforeChar == "ث" ||
            beforeChar == "ج" ||
            beforeChar == "د" ||
            beforeChar == "ذ" ||
            beforeChar == "ز" ||
            beforeChar == "س" ||
            beforeChar == "ش" ||
            beforeChar == "ص" ||
            beforeChar == "ض" ||
            beforeChar == "ط" ||
            beforeChar == "ظ" ||
            beforeChar == "ف" ||
            beforeChar == "ق" ||
            beforeChar == "ك") &&
        (beforeChar2 == " ") &&
        (beforeChar3 == "ن" ||
            beforeChar3 == tanwinAtas ||
            beforeChar3 == tanwinBawah ||
            beforeChar3 == tanwinDepan)) {
      return true;
    }

    if ((currentCharacter == " ") &&
        (nextCharacter == "ت" ||
            nextCharacter == "ث" ||
            nextCharacter == "ج" ||
            nextCharacter == "د" ||
            nextCharacter == "ذ" ||
            nextCharacter == "ز" ||
            nextCharacter == "س" ||
            nextCharacter == "ش" ||
            nextCharacter == "ص" ||
            nextCharacter == "ض" ||
            nextCharacter == "ط" ||
            nextCharacter == "ظ" ||
            nextCharacter == "ف" ||
            nextCharacter == "ق" ||
            nextCharacter == "ك") &&
        (nextCharacter2 == fathah ||
            nextCharacter2 == kasrah ||
            nextCharacter2 == dhammah) &&
        (beforeChar == "ن" ||
            beforeChar == tanwinAtas ||
            beforeChar == tanwinBawah ||
            beforeChar == tanwinDepan)) {
      return true;
    }

    if ((currentCharacter == "ت" ||
            currentCharacter == "ث" ||
            currentCharacter == "ج" ||
            currentCharacter == "د" ||
            currentCharacter == "ذ" ||
            currentCharacter == "ز" ||
            currentCharacter == "س" ||
            currentCharacter == "ش" ||
            currentCharacter == "ص" ||
            currentCharacter == "ض" ||
            currentCharacter == "ط" ||
            currentCharacter == "ظ" ||
            currentCharacter == "ف" ||
            currentCharacter == "ق" ||
            currentCharacter == "ك") &&
        (nextCharacter == fathah ||
            nextCharacter == kasrah ||
            nextCharacter == dhammah) &&
        (beforeChar == " ") &&
        (beforeChar2 == "ن" ||
            beforeChar2 == tanwinAtas ||
            beforeChar2 == tanwinBawah ||
            beforeChar2 == tanwinDepan)) {
      return true;
    }
  }
  return false;
}

bool ikhfaHakiki2(String verse, int currentIndex) {
  if (verse.length != 3) {
    if (currentIndex < verse.length && currentIndex == 2) {
      String thirdFirstChar = verse[currentIndex];

      if (currentIndex + 2 < verse.length) {
        String nextCharacter = verse[currentIndex + 1];
        String nextCharacter2 = verse[currentIndex + 2];

        if ((thirdFirstChar == "ن") &&
            (nextCharacter == " ") &&
            (nextCharacter2 == "ش")) {
          return true;
        }
      }
    }
  }
  return false;
}

bool ikhfaHakiki3(String verse, int currentIndex) {
  if (currentIndex >= 2 && currentIndex < verse.length) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    //String nextCharacter3 = verse[currentIndex + 3];
    //String nextCharacter4 = verse[currentIndex + 4];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    //String beforeChar3 = verse[currentIndex - 3];
    //String beforeChar4 = verse[currentIndex - 4];

    if ((currentCharacter == "ن" ||
            currentCharacter == tanwinAtas ||
            currentCharacter == tanwinBawah ||
            currentCharacter == tanwinDepan) &&
        (nextCharacter == "ت" ||
            nextCharacter == "ث" ||
            nextCharacter == "ج" ||
            nextCharacter == "د" ||
            nextCharacter == "ذ" ||
            nextCharacter == "ز" ||
            nextCharacter == "س" ||
            nextCharacter == "ش" ||
            nextCharacter == "ص" ||
            nextCharacter == "ض" ||
            nextCharacter == "ط" ||
            nextCharacter == "ظ" ||
            nextCharacter == "ف" ||
            nextCharacter == "ق" ||
            nextCharacter == "ك") &&
        (nextCharacter2 == fathah ||
            nextCharacter2 == kasrah ||
            nextCharacter2 == dhammah)) {
      return true;
    }
    if ((currentCharacter == fathah ||
            currentCharacter == kasrah ||
            currentCharacter == dhammah) &&
        (beforeChar == "ت" ||
            beforeChar == "ث" ||
            beforeChar == "ج" ||
            beforeChar == "د" ||
            beforeChar == "ذ" ||
            beforeChar == "ز" ||
            beforeChar == "س" ||
            beforeChar == "ش" ||
            beforeChar == "ص" ||
            beforeChar == "ض" ||
            beforeChar == "ط" ||
            beforeChar == "ظ" ||
            beforeChar == "ف" ||
            beforeChar == "ق" ||
            beforeChar == "ك") &&
        (beforeChar2 == "ن" ||
            beforeChar2 == tanwinAtas ||
            beforeChar2 == tanwinBawah ||
            beforeChar2 == tanwinDepan)) {
      return true;
    }

    if ((currentCharacter == "ت" ||
            currentCharacter == "ث" ||
            currentCharacter == "ج" ||
            currentCharacter == "د" ||
            currentCharacter == "ذ" ||
            currentCharacter == "ز" ||
            currentCharacter == "س" ||
            currentCharacter == "ش" ||
            currentCharacter == "ص" ||
            currentCharacter == "ض" ||
            currentCharacter == "ط" ||
            currentCharacter == "ظ" ||
            currentCharacter == "ف" ||
            currentCharacter == "ق" ||
            currentCharacter == "ك") &&
        (nextCharacter == fathah ||
            nextCharacter == kasrah ||
            nextCharacter == dhammah) &&
        (beforeChar == "ن" ||
            beforeChar == tanwinAtas ||
            beforeChar == tanwinBawah ||
            beforeChar == tanwinDepan)) {
      return true;
    }
  }
  return false;
}








































// const String fathah = "\u064E"; //baris atas
// const String kasrah = "\u0650"; //baris bawah
// const String dhammah = "\u064F"; //baris depan
// const String syaddah = "\u0651"; //syaddah @ sabdu
// const String tanwinBawah = "\u064D"; //baris bawah (tanwin)
// const String tanwinDepan = "\u064C"; //baris depan (tanwin)
// const String tanwinAtas = "\u064B"; //baris atas (tanwin)
//
// bool ikhfaHakiki (String verse, int currentIndex ) {
//   if (currentIndex >= 4 && currentIndex < verse.length) {
//     String currentCharacter = verse[currentIndex];
//     String nextCharacter = verse[currentIndex + 1];
//     String nextCharacter2 = verse[currentIndex + 2];
//     String nextCharacter3 = verse[currentIndex + 3];
//     String nextCharacter4 = verse[currentIndex + 4];
//     String beforeChar = verse[currentIndex - 1];
//     String beforeChar2 = verse[currentIndex - 2];
//     String beforeChar3 = verse[currentIndex - 3];
//     String beforeChar4 = verse[currentIndex - 4];
//
//     if ((currentCharacter == "ن" ||
//         currentCharacter == tanwinAtas ||
//         currentCharacter == tanwinBawah ||
//         currentCharacter == tanwinDepan) &&
//         (nextCharacter == " ") &&
//         (nextCharacter2 == "ت" || nextCharacter2 == "ث" ||
//             nextCharacter2 == "ج" || nextCharacter2 == "د" ||
//             nextCharacter2 == "ذ" || nextCharacter2 == "ز" ||
//             nextCharacter2 == "س" || nextCharacter2 == "ش" ||
//             nextCharacter2 == "ص" || nextCharacter2 == "ض" ||
//             nextCharacter2 == "ط" || nextCharacter2 == "ظ" ||
//             nextCharacter2 == "ف" || nextCharacter2 == "ق" ||
//             nextCharacter2 == "ك") &&
//         (nextCharacter3 == syaddah) &&
//         (nextCharacter4 == fathah ||
//             nextCharacter4 == kasrah ||
//             nextCharacter4 == dhammah)
//
//     ) {
//       return true;
//     }
//
//     if ((currentCharacter == fathah || currentCharacter == kasrah ||
//         currentCharacter == dhammah) &&
//         (beforeChar == syaddah) &&
//         (beforeChar2 == "ت" || beforeChar2 == "ث" || beforeChar2 == "ج" ||
//             beforeChar2 == "د" ||
//             beforeChar2 == "ذ" || beforeChar2 == "ز" || beforeChar2 == "س" ||
//             beforeChar2 == "ش" ||
//             beforeChar2 == "ص" || beforeChar2 == "ض" || beforeChar2 == "ط" ||
//             beforeChar2 == "ظ" ||
//             beforeChar2 == "ف" || beforeChar2 == "ق" || beforeChar2 == "ك") &&
//         (beforeChar3 == " ") &&
//         (beforeChar4 == "ن" ||
//             beforeChar4 == tanwinAtas ||
//             beforeChar4 == tanwinBawah ||
//             beforeChar4 == tanwinDepan)
//     ) {
//       return true;
//     }
//
//
//     if ((currentCharacter == " ") &&
//         (nextCharacter == "ت" || nextCharacter == "ث" || nextCharacter == "ج" ||
//             nextCharacter == "د" ||
//             nextCharacter == "ذ" || nextCharacter == "ز" ||
//             nextCharacter == "س" || nextCharacter == "ش" ||
//             nextCharacter == "ص" || nextCharacter == "ض" ||
//             nextCharacter == "ط" || nextCharacter == "ظ" ||
//             nextCharacter == "ف" || nextCharacter == "ق" ||
//             nextCharacter == "ك") &&
//         (nextCharacter2 == syaddah) &&
//         (nextCharacter3 == fathah ||
//             nextCharacter3 == kasrah ||
//             nextCharacter3 == dhammah) &&
//         (beforeChar == "ن" ||
//             beforeChar == tanwinAtas ||
//             beforeChar == tanwinBawah ||
//             beforeChar == tanwinDepan)
//     ) {
//       return true;
//     }
//
//     if ((currentCharacter == "ت" || currentCharacter == "ث" ||
//         currentCharacter == "ج" || currentCharacter == "د" ||
//         currentCharacter == "ذ" || currentCharacter == "ز" ||
//         currentCharacter == "س" || currentCharacter == "ش" ||
//         currentCharacter == "ص" || currentCharacter == "ض" ||
//         currentCharacter == "ط" || currentCharacter == "ظ" ||
//         currentCharacter == "ف" || currentCharacter == "ق" ||
//         currentCharacter == "ك") &&
//         (nextCharacter == syaddah) &&
//         (nextCharacter2 == fathah ||
//             nextCharacter2 == kasrah ||
//             nextCharacter2 == dhammah) &&
//         (beforeChar == " ") &&
//         (beforeChar2 == "ن" ||
//             beforeChar2 == tanwinAtas ||
//             beforeChar2 == tanwinBawah ||
//             beforeChar2 == tanwinDepan)
//
//
//     ) {
//       return true;
//     }
//
//     if ((currentCharacter == syaddah) &&
//         (nextCharacter == fathah ||
//             nextCharacter == kasrah ||
//             nextCharacter == dhammah) &&
//         (beforeChar == "ت" || beforeChar == "ث" || beforeChar == "ج" ||
//             beforeChar == "د" ||
//             beforeChar == "ذ" || beforeChar == "ز" || beforeChar == "س" ||
//             beforeChar == "ش" ||
//             beforeChar == "ص" || beforeChar == "ض" || beforeChar == "ط" ||
//             beforeChar == "ظ" ||
//             beforeChar == "ف" || beforeChar == "ق" || beforeChar == "ك") &&
//         (beforeChar2 == " ") &&
//         (beforeChar3 == "ن" ||
//             beforeChar3 == tanwinAtas ||
//             beforeChar3 == tanwinBawah ||
//             beforeChar3 == tanwinDepan)
//
//
//     ) {
//       return true;
//     }
//     if ((currentCharacter == "ن" ||
//         currentCharacter == tanwinAtas ||
//         currentCharacter == tanwinBawah ||
//         currentCharacter == tanwinDepan) &&
//         (nextCharacter == "ت" || nextCharacter == "ث" ||
//             nextCharacter == "ج" || nextCharacter == "د" ||
//             nextCharacter == "ذ" || nextCharacter == "ز" ||
//             nextCharacter == "س" || nextCharacter == "ش" ||
//             nextCharacter == "ص" || nextCharacter == "ض" ||
//             nextCharacter == "ط" || nextCharacter == "ظ" ||
//             nextCharacter == "ف" || nextCharacter == "ق" ||
//             nextCharacter == "ك") &&
//         (nextCharacter2 == syaddah) &&
//         (nextCharacter3 == fathah ||
//             nextCharacter3 == kasrah ||
//             nextCharacter3 == dhammah)
//
//     ) {
//       return true;
//     }
//     if ((currentCharacter == fathah || currentCharacter == kasrah ||
//         currentCharacter == dhammah) &&
//         (beforeChar == syaddah) &&
//         (beforeChar2 == "ت" || beforeChar2 == "ث" || beforeChar2 == "ج" ||
//             beforeChar2 == "د" ||
//             beforeChar2 == "ذ" || beforeChar2 == "ز" || beforeChar2 == "س" ||
//             beforeChar2 == "ش" ||
//             beforeChar2 == "ص" || beforeChar2 == "ض" || beforeChar2 == "ط" ||
//             beforeChar2 == "ظ" ||
//             beforeChar2 == "ف" || beforeChar2 == "ق" || beforeChar2 == "ك") &&
//         (beforeChar3 == "ن" ||
//             beforeChar3 == tanwinAtas ||
//             beforeChar3 == tanwinBawah ||
//             beforeChar3 == tanwinDepan)
//     ) {
//       return true;
//     }
//
//     if ((currentCharacter == "ت" || currentCharacter == "ث" ||
//         currentCharacter == "ج" || currentCharacter == "د" ||
//         currentCharacter == "ذ" || currentCharacter == "ز" ||
//         currentCharacter == "س" || currentCharacter == "ش" ||
//         currentCharacter == "ص" || currentCharacter == "ض" ||
//         currentCharacter == "ط" || currentCharacter == "ظ" ||
//         currentCharacter == "ف" || currentCharacter == "ق" ||
//         currentCharacter == "ك") &&
//         (nextCharacter == syaddah) &&
//         (nextCharacter2 == fathah ||
//             nextCharacter2 == kasrah ||
//             nextCharacter2 == dhammah) &&
//         (beforeChar == " ") &&
//         (beforeChar2 == "ن" ||
//             beforeChar2 == tanwinAtas ||
//             beforeChar2 == tanwinBawah ||
//             beforeChar2 == tanwinDepan)
//
//
//     ) {
//       return true;
//     }
//
//     if ((currentCharacter == "ت" || currentCharacter == "ث" ||
//         currentCharacter == "ج" || currentCharacter == "د" ||
//         currentCharacter == "ذ" || currentCharacter == "ز" ||
//         currentCharacter == "س" || currentCharacter == "ش" ||
//         currentCharacter == "ص" || currentCharacter == "ض" ||
//         currentCharacter == "ط" || currentCharacter == "ظ" ||
//         currentCharacter == "ف" || currentCharacter == "ق" ||
//         currentCharacter == "ك") &&
//         (nextCharacter == syaddah) &&
//         (nextCharacter2 == fathah ||
//             nextCharacter2 == kasrah ||
//             nextCharacter2 == dhammah) &&
//         (beforeChar == "ن" ||
//             beforeChar == tanwinAtas ||
//             beforeChar == tanwinBawah ||
//             beforeChar == tanwinDepan)
//
//     ) {
//       return true;
//     }
//
//     if ((currentCharacter == syaddah) &&
//         (nextCharacter == fathah ||
//             nextCharacter == kasrah ||
//             nextCharacter == dhammah) &&
//         (beforeChar == "ت" || beforeChar == "ث" || beforeChar == "ج" ||
//             beforeChar == "د" ||
//             beforeChar == "ذ" || beforeChar == "ز" || beforeChar == "س" ||
//             beforeChar == "ش" ||
//             beforeChar == "ص" || beforeChar == "ض" || beforeChar == "ط" ||
//             beforeChar == "ظ" ||
//             beforeChar == "ف" || beforeChar == "ق" || beforeChar == "ك") &&
//         (beforeChar2 == "ن" ||
//             beforeChar2 == tanwinAtas ||
//             beforeChar2 == tanwinBawah ||
//             beforeChar2 == tanwinDepan)
//
//
//     ) {
//       return true;
//     }
//
//   }
//   return false;
//}

