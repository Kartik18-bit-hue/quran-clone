////////////////
/// THICK RA ///
////////////////

// bool isThickRaCharacter(
//     String currentCharacter, String nextCharacter, String beforeCharacter) {
//   // Check if the current character is "ر" and the next character is either dhommah ("\u064F") or fathah ("\u064E") and if beforeCharacter is dhommah ("\u064F") or fathah ("\u064E").
//   return currentCharacter == "ر" &&
//       (nextCharacter == "\u064F" || nextCharacter == "\u064E") &&
//       (beforeCharacter == "\u064F" || beforeCharacter == "\u064E");
// }

bool isThickRaCharacter(
  String currentCharacter, String nextCharacter, String beforeCharacter) {
  if (currentCharacter == "ر" && (nextCharacter == "\u064F" || nextCharacter == "\u064E")) {
    return true;
  }

  if (beforeCharacter == "ر" && (currentCharacter == "\u064F" || currentCharacter == "\u064E")) {
    return true;
  }

  return false;
}
////////////////
/// TANDA @ BARIS 
////////////////

const String sukun = "\u06E1"; //tanda mati @ sukun
const String syaddah = "\u0651"; //syaddah @ sabdu
const String wakfu = "\u06D7"; //small qaf lam
const String wakafJaiz = "\u06DA"; //small jim
//small mim = "ۢ" @ "ۭ"

const String fathah = "\u064E"; //baris atas
const String kasrah = "\u0650"; //baris bawah
const String dhammah = "\u064F"; //baris depan

const String tanwinBawah = "\u064D"; //baris bawah (tanwin)
const String tanwinDepan = "\u064C"; //baris depan (tanwin)

////////////////
/// QALQALAH ///
////////////////

bool isQalqalahAkbarTengah(String verse, int currentIndex) {
  if(currentIndex >= 3 && currentIndex < verse.length){
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3  = verse[currentIndex + 3];
    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];

  //Wakfu
    if (((currentCharacter == "ق" ||currentCharacter == "ط" ||currentCharacter == "ب" || currentCharacter == "ج" ||currentCharacter == "د") &&
      nextCharacter == syaddah && nextCharacter2 == kasrah && (nextCharacter3 == wakfu )) ){
      return true;
    }

    if ((currentCharacter == wakfu) &&
      beforeChar == kasrah && beforeChar2 == syaddah && (beforeChar3 == "ق" ||beforeChar3 == "ط" ||beforeChar3 == "ب" || beforeChar3 == "ج" ||beforeChar3 == "د") ){
      return true;
    }

    if ((currentCharacter == kasrah) && beforeChar == syaddah && 
      (beforeChar2 == "ق" ||beforeChar2 == "ط" ||beforeChar2 == "ب" || beforeChar2 == "ج" ||beforeChar2 == "د") &&
      (nextCharacter == wakfu) ){
      return true;
    }

      if (currentCharacter == syaddah && 
      (beforeChar == "ق" ||beforeChar == "ط" ||beforeChar == "ب" || beforeChar == "ج" ||beforeChar == "د")&&
      nextCharacter == kasrah && (nextCharacter2 ==  wakfu)){
      return true;
    }

  //Wakaf Jaiz with syaddah
    if (((currentCharacter == "ق" ||currentCharacter == "ط" ||currentCharacter == "ب" || currentCharacter == "ج" ||currentCharacter == "د") &&
      nextCharacter == syaddah && nextCharacter2 == kasrah && (nextCharacter3 == wakafJaiz )) ){
      return true;
    }

    if ((currentCharacter == wakafJaiz) &&
      beforeChar == kasrah && beforeChar2 == syaddah && (beforeChar3 == "ق" ||beforeChar3 == "ط" ||beforeChar3 == "ب" || beforeChar3 == "ج" ||beforeChar3 == "د") ){
      return true;
    }

    if (currentCharacter == kasrah && beforeChar == syaddah &&
      (beforeChar2 == "ق" ||beforeChar2 == "ط" ||beforeChar2 == "ب" || beforeChar2 == "ج" ||beforeChar2 == "د") &&
      (nextCharacter == wakafJaiz ) ){
      return true;
    }

    if (currentCharacter == syaddah && 
      (beforeChar == "ق" ||beforeChar == "ط" ||beforeChar == "ب" || beforeChar == "ج" ||beforeChar == "د")&&
      nextCharacter == kasrah && (nextCharacter2 ==  wakafJaiz)){
      return true;
    }

  //Wakaf Jaiz without syaddah
    if (((currentCharacter == "ق" ||currentCharacter == "ط" ||currentCharacter == "ب" || currentCharacter == "ج" ||currentCharacter == "د") &&
      (nextCharacter == kasrah || nextCharacter == dhammah) && (nextCharacter2 == wakafJaiz )) ){
      return true;
    }

    if ((currentCharacter == wakafJaiz) &&
      (beforeChar == kasrah || beforeChar == dhammah) &&
       (beforeChar2 == "ق" ||beforeChar2 == "ط" ||beforeChar2 == "ب" || beforeChar2 == "ج" ||beforeChar2 == "د") ){
      return true;
    }

    if ((currentCharacter == kasrah || currentCharacter == dhammah ) && 
      (beforeChar == "ق" ||beforeChar == "ط" ||beforeChar == "ب" || beforeChar == "ج" ||beforeChar == "د") &&
      (nextCharacter == wakafJaiz ) ){
      return true;
    }


  }
  return false;
}


bool isQalqalahKubra(int currentIndex, String verse) {
  if (currentIndex == verse.length - 1) {
    // Handle Qalqalah for the last character.
    String lastChar = verse[currentIndex];
    String secondLastChar = verse[currentIndex - 1 ];

    if (
        (lastChar == kasrah ||
        lastChar == fathah ||
        lastChar == dhammah ||
        lastChar == sukun ||
        lastChar == tanwinBawah ||
        lastChar ==  tanwinDepan ||
        //small mim
        lastChar ==  "ۢ"  ||
        lastChar == "ۭ" ) &&
         (secondLastChar == "ق" ||
        secondLastChar == "ط" ||
        secondLastChar == "ب" ||
        secondLastChar == "ج" ||
        secondLastChar == "د" ||
        secondLastChar == kasrah ||
        secondLastChar == dhammah ||
        secondLastChar == tanwinDepan ||
        secondLastChar == tanwinBawah)
        ) {
      return true;
    }
  }

  if (currentIndex == verse.length - 2) {
     String secondLastChar = verse[currentIndex];
     String nextchar = verse[currentIndex + 1];
     
        if ((secondLastChar == "ق" ||
          secondLastChar == "ط" ||
          secondLastChar == "ب" ||
          secondLastChar == "ج" ||
          secondLastChar == "د" ||
          secondLastChar == kasrah ||
          secondLastChar == fathah ||
          secondLastChar == dhammah ||
          secondLastChar == tanwinBawah ||
          secondLastChar == tanwinDepan ) &&
        (nextchar == kasrah ||
        nextchar == fathah ||
        nextchar == dhammah ||
        nextchar == tanwinBawah ||
        nextchar ==  tanwinDepan ||
        //small mim
        nextchar ==  "ۢ"||
        nextchar == "ۭ" ||
        nextchar == "۩") 
        ) {
    return true;
    }
  }

    if (currentIndex == verse.length - 3) {
     String thirdLastChar = verse[currentIndex];
     String secondLastChar = verse[currentIndex + 1];

        if ((thirdLastChar == "ق" ||
          thirdLastChar == "ط" ||
          thirdLastChar == "ب" ||
          thirdLastChar == "ج" ||
          thirdLastChar == "د") && 
        (secondLastChar == kasrah ||
        secondLastChar == fathah ||
        secondLastChar == dhammah ||
        secondLastChar == tanwinBawah ||
        secondLastChar == tanwinDepan )
          ) {
    return true;
    }
  }
  return false;
}

bool isQalqalahAkbar(int currentIndex, String verse) {
 if (currentIndex == verse.length - 1) {
    String lastChar = verse[currentIndex];
    String secondLastChar = verse[currentIndex - 1];
    if (
        (lastChar == syaddah ||
        lastChar == kasrah ||
        lastChar == fathah ||
        lastChar == dhammah ||
        lastChar == tanwinBawah ) 
        &&
        (secondLastChar == syaddah)
     
    ) {
        return true;
    }
  }

if (currentIndex == verse.length - 2) {
    String secondLastChar = verse[currentIndex];
    if (secondLastChar == syaddah
    ) {
      return true;
    }
  } 

if (currentIndex == verse.length - 3) {
    String thirdLastChar = verse[currentIndex];
       String secondLastChar = verse[currentIndex + 1];

    if ((thirdLastChar == "ق" ||
        thirdLastChar == "ط" ||
        thirdLastChar == "ب" ||
        thirdLastChar == "ج" ||
        thirdLastChar == "د")  &&
        (secondLastChar == syaddah) 
        
      ) {
      return true;
    }
  }

return false; 
}

bool isQalqalahSughra(String currentCharacter, String beforeCharacter,
    String nextCharacter, int currentIndex, String verse) {

  if ((currentCharacter == "ق" ||
          currentCharacter == "ط" ||
          currentCharacter == "ب" ||
          currentCharacter == "ج" ||
          currentCharacter == "د") &&
      nextCharacter == sukun) {
    return true;
  }

  if ((beforeCharacter == "ق" ||
          beforeCharacter == "ط" ||
          beforeCharacter == "ب" ||
          beforeCharacter == "ج" ||
          beforeCharacter == "د") &&
      currentCharacter == sukun) {
    return true;
  }

  return false;
}

////////////////
///  ///
////////////////