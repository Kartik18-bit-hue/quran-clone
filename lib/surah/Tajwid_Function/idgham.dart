const String fathah = "\u064E"; //baris atas
const String kasrah = "\u0650"; //baris bawah
const String dhammah = "\u064F"; //baris depan
const String syaddah = "\u0651"; //syaddah @ sabdu
const String tanwinBawah = "\u064D"; //baris bawah (tanwin)
const String tanwinDepan = "\u064C"; //baris depan (tanwin)
const String tanwinAtas = "\u064B"; //baris atas (tanwin)

////////////////////////////
/// IDGHAM BILAGHUNNAH ///
///////////////////////////


bool idghamBilaghunnah(String verse, int currentIndex) {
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



    if ((currentCharacter == "ن" ||
        currentCharacter == tanwinAtas ||
        currentCharacter == tanwinBawah ||
        currentCharacter == tanwinDepan) &&
        (nextCharacter ==  " ") &&
        (nextCharacter2 == "و" || nextCharacter2 == "ي" || nextCharacter2 == "ن" || nextCharacter2 == "ﻡ" ) &&
        (nextCharacter3 == syaddah) &&
        (nextCharacter4 == fathah ||
            nextCharacter4 == kasrah ||
            nextCharacter4 == dhammah )

    ) {
      return true;
    }
    if ((currentCharacter == fathah ||
        currentCharacter ==  kasrah ||
        currentCharacter == dhammah )
        && (beforeChar == syaddah )
        && (beforeChar2 == "ر" || beforeChar2 ==  "ل" )
        && (beforeChar3 == " " )
        && (beforeChar4 == "ن" || beforeChar4 == tanwinAtas || beforeChar4 == tanwinBawah
            || beforeChar4 == tanwinDepan)
    ) {
      return true;
    }
    if ((currentCharacter == " " )
        && (nextCharacter == "ر" || nextCharacter ==  "ل" )
        && (nextCharacter2 == syaddah )
        && (nextCharacter3 == fathah || nextCharacter3 ==  kasrah ||
            nextCharacter3 == dhammah)
        && (beforeChar == "ن" || beforeChar == tanwinAtas || beforeChar == tanwinBawah
            || beforeChar == tanwinDepan)
    ) {
      return true;

    }
    if ((currentCharacter ==  syaddah )
        && (nextCharacter == fathah ||
            nextCharacter == kasrah ||
            nextCharacter == dhammah )
        && (beforeChar == "ر" || beforeChar ==  "ل" )
        && (beforeChar2 == " ")
        && (beforeChar3 == "ن" || beforeChar3 == tanwinAtas || beforeChar3 == tanwinBawah
            || beforeChar3 == tanwinDepan)
    ) {
      return true;
    }
    if ((currentCharacter == "ر" || currentCharacter ==  "ل" )
        && (nextCharacter == syaddah )
        && (nextCharacter2 == fathah ||
            nextCharacter2 == kasrah ||
            nextCharacter2 == dhammah)
        && (beforeChar == " ")
        && (beforeChar2 == "ن" || beforeChar2 == tanwinAtas || beforeChar2 == tanwinBawah
            || beforeChar2 == tanwinDepan)
    ) {
      return true;
    }
  }
  return false;
}

////////////////////////////
/// IDGHAM MAALGHUNNAH ///
///////////////////////////


bool idghamMaalghunnah(String verse, int currentIndex) {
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



    if ((currentCharacter == "ن" ||
        currentCharacter == tanwinAtas ||
        currentCharacter == tanwinBawah ||
        currentCharacter == tanwinDepan) &&
        (nextCharacter ==  " ") &&
        (nextCharacter2 == "و" ||
            nextCharacter2 == "ي" || nextCharacter2 == "ن" || nextCharacter2 == "ﻡ" ) &&
        (nextCharacter3 == syaddah) &&
        (nextCharacter4 == fathah ||
            nextCharacter4 == kasrah ||
            nextCharacter4 == dhammah )

    ) {
      return true;
    }
    if ((currentCharacter == fathah ||
        currentCharacter ==  kasrah ||
        currentCharacter == dhammah )
        && (beforeChar == syaddah )
        && (beforeChar2 == "و" || beforeChar2 == "ي" || beforeChar2 == "ن" || beforeChar2 == "ﻡ" )
        && (beforeChar3 == " " )
        && (beforeChar4 == "ن" || beforeChar4 == tanwinAtas || beforeChar4 == tanwinBawah
            || beforeChar4 == tanwinDepan)
    ) {
      return true;
    }
    if ((currentCharacter == " " )
        && (beforeChar == "و" ||
            beforeChar2 == "ي" || beforeChar2 == "ن" || beforeChar2 == "ﻡ" )
        && (nextCharacter2 == syaddah )
        && (nextCharacter3 == fathah || nextCharacter3 ==  kasrah ||
            nextCharacter3 == dhammah)
        && (beforeChar == "ن" || beforeChar == tanwinAtas || beforeChar == tanwinBawah
            || beforeChar == tanwinDepan)
    ) {
      return true;

    }
    if ((currentCharacter ==  syaddah )
        && (nextCharacter == fathah ||
            nextCharacter == kasrah ||
            nextCharacter == dhammah )
        && (beforeChar == "و" ||
            beforeChar == "ي" || beforeChar == "ن" || beforeChar == "ﻡ" )
        && (beforeChar2 == " ")
        && (beforeChar3 == "ن" || beforeChar3 == tanwinAtas || beforeChar3 == tanwinBawah
            || beforeChar3 == tanwinDepan)
    ) {
      return true;
    }
    if ((currentCharacter == "و" ||
        currentCharacter == "ي" || currentCharacter == "ن" || currentCharacter == "ﻡ" )
        && (nextCharacter == syaddah )
        && (nextCharacter2 == fathah ||
            nextCharacter2 == kasrah ||
            nextCharacter2 == dhammah)
        && (beforeChar == " ")
        && (beforeChar2 == "ن" || beforeChar2 == tanwinAtas || beforeChar2 == tanwinBawah
            || beforeChar2 == tanwinDepan)
    ) {
      return true;
    }
  }
  return false;
}