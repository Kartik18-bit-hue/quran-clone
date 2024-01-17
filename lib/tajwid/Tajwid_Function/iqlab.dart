import 'package:quran_tajweed3/tajwid/Tajwid_Function/baris_huruf.dart';

////////////////
/// IQLAB ///
////////////////

bool iqlabCharacter(String verse, int currentIndex) {
  if (currentIndex >= 4 && currentIndex < verse.length - 1) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String nextCharacter2 = verse[currentIndex + 2];
    String nextCharacter3 = verse[currentIndex + 3];
    String nextCharacter4 = verse[currentIndex + 4];

    String beforeChar = verse[currentIndex - 1];
    String beforeChar2 = verse[currentIndex - 2];
    String beforeChar3 = verse[currentIndex - 3];
    String beforeChar4 = verse[currentIndex - 4];

//Al-Humazah Ayat 4 //At-Takwir Ayat 9 //Al-Mulk Ayat 13 //Hasyr Ayat 10
    if (currentCharacter == "ب" && 
        (nextCharacter == fathah || nextCharacter == kasrah || nextCharacter == dhammah ||
        nextCharacter == tanwinAtas ||  nextCharacter == tanwinDepan||  nextCharacter == tanwinBawah) &&
    (beforeChar == wakafLazim || beforeChar == wakafLazim2) &&
    (beforeChar2 == "ن") 
    ) {
      return true;
    }

    if ((currentCharacter == wakafLazim || currentCharacter == wakafLazim2) &&
    (beforeChar == "ن") &&
    (nextCharacter == "ب") &&
    (nextCharacter2 == fathah || nextCharacter2 == kasrah || nextCharacter2 == dhammah ||
    nextCharacter2 == tanwinAtas || nextCharacter2 == tanwinDepan || nextCharacter2 == tanwinBawah)
    ){
      return true;
    }

    if ((currentCharacter == fathah || currentCharacter == kasrah || currentCharacter == dhammah ||
    currentCharacter == tanwinAtas || currentCharacter == tanwinDepan || currentCharacter == tanwinBawah) &&
    (beforeChar == "ب") &&
    (beforeChar2 == wakafLazim || beforeChar2 == wakafLazim2) &&
    (beforeChar3 == "ن") 
    ){
      return true;
    }

    if ((currentCharacter == "ن") &&
    (nextCharacter == wakafLazim || nextCharacter == wakafLazim2) &&
    (nextCharacter2 == "ب") &&
    (nextCharacter3 == fathah || nextCharacter3 == kasrah || nextCharacter3 == dhammah ||
    nextCharacter3 == tanwinAtas || nextCharacter3 == tanwinDepan || nextCharacter3 == tanwinBawah) 
    ){
      return true;
    }
    
    if ((currentCharacter == "ن") &&
    (nextCharacter == wakafLazim || nextCharacter == wakafLazim2) &&
    (nextCharacter2 == "ب") &&
    (nextCharacter3 == fathah || nextCharacter3 == kasrah || nextCharacter3 == dhammah ||
    nextCharacter3 == tanwinAtas || nextCharacter3 == tanwinDepan || nextCharacter3 == tanwinBawah) 
    ){
      return true;
    }


    //sukun
    if ((currentCharacter == "ن") &&
    (nextCharacter == sukun) &&
    (nextCharacter2 == wakafLazim || nextCharacter2 == wakafLazim2) &&
    (nextCharacter3 == "ب") &&
    (nextCharacter4 == fathah || nextCharacter4 == kasrah || nextCharacter4 == dhammah ||
    nextCharacter4 == tanwinAtas || nextCharacter4 == tanwinDepan || nextCharacter4 == tanwinBawah) 
    ){
      return true;
    }

    if ((currentCharacter == sukun) &&
    (nextCharacter == "ن") &&
    (nextCharacter2 == wakafLazim || nextCharacter2 == wakafLazim2) &&
    (nextCharacter3 == "ب") &&
    (nextCharacter4 == fathah || nextCharacter4 == kasrah || nextCharacter4 == dhammah ||
    nextCharacter4 == tanwinAtas || nextCharacter4 == tanwinDepan || nextCharacter4 == tanwinBawah) 
    ){
      return true;
    }

    if ((currentCharacter == wakafLazim || currentCharacter == wakafLazim2) &&
    (beforeChar == sukun) &&
    (beforeChar2 == "ن") &&
    (nextCharacter == "ب") &&
    (nextCharacter2 == fathah || nextCharacter2 == kasrah || nextCharacter2 == dhammah ||
    nextCharacter2 == tanwinAtas || nextCharacter2 == tanwinDepan || nextCharacter2 == tanwinBawah)
    ){
      return true;
    }


    if (currentCharacter == "ب" && 
        (nextCharacter == fathah || nextCharacter == kasrah || nextCharacter == dhammah ||
        nextCharacter == tanwinAtas ||  nextCharacter == tanwinDepan||  nextCharacter == tanwinBawah) &&
    (beforeChar == wakafLazim || beforeChar == wakafLazim2) &&
    (beforeChar2 == sukun) &&
    (beforeChar3 == "ن") 
    ) {
      return true;
    }

    if ((currentCharacter == fathah || currentCharacter == kasrah || currentCharacter == dhammah ||
    currentCharacter == tanwinAtas || currentCharacter == tanwinDepan || currentCharacter == tanwinBawah) &&
    (beforeChar == "ب") &&
    (beforeChar2 == wakafLazim || beforeChar2 == wakafLazim2) &&
    (beforeChar3 == sukun) &&
    (beforeChar4 == "ن") 
    ){
      return true;
    }


//Al-Alaq Ayat 15
    if ((currentCharacter == wakafLazim || currentCharacter == wakafLazim2) &&
    (nextCharacter == "ا") &&
    (nextCharacter2 == " ") &&
    (nextCharacter3 == "ب") &&
    (nextCharacter4 == fathah || nextCharacter4 == kasrah || nextCharacter4 == dhammah ||
    nextCharacter4 == tanwinAtas || nextCharacter4 == tanwinDepan || nextCharacter4 == tanwinBawah) 
    ){
      return true;
    }

    if ((currentCharacter == "ا") &&
    (nextCharacter == " ") &&
    (nextCharacter2 == "ب") &&
    (nextCharacter3 == fathah || nextCharacter3 == kasrah || nextCharacter3 == dhammah ||
    nextCharacter3 == tanwinAtas || nextCharacter3 == tanwinDepan || nextCharacter3 == tanwinBawah) &&
    (beforeChar == wakafLazim || beforeChar == wakafLazim2)
    ){
      return true;
    }

    if ((currentCharacter == "ب") &&
    (beforeChar == " ") &&
    (beforeChar2 == "ا") &&
    (beforeChar3 == wakafLazim || beforeChar3 == wakafLazim2) &&
    (nextCharacter == fathah || nextCharacter == kasrah || nextCharacter == dhammah ||
    nextCharacter == tanwinAtas || nextCharacter == tanwinDepan || nextCharacter == tanwinBawah) 
    ){
      return true;
    }

    if ((currentCharacter == fathah || currentCharacter == kasrah || currentCharacter == dhammah ||
    currentCharacter == tanwinAtas || currentCharacter == tanwinDepan || currentCharacter == tanwinBawah) &&
    (beforeChar == "ب") &&
    (beforeChar2 == " ") &&
    (beforeChar3 == "ا") &&
    (beforeChar4 == wakafLazim || beforeChar4 == wakafLazim2)
     
    ){
      return true;
    }

//Al-Balad Ayat 2 
    if ((currentCharacter == wakafLazim || currentCharacter == wakafLazim2) &&
    (nextCharacter == " ") &&
    (nextCharacter2 == "ب") &&
    (nextCharacter3 == fathah || nextCharacter3 == kasrah || nextCharacter3 == dhammah) 
    ){
      return true;
    }

    if ((currentCharacter == "ب") &&
    (beforeChar == " ") &&
    (beforeChar2 == wakafLazim || beforeChar2 == wakafLazim2) &&
    (nextCharacter == fathah || nextCharacter == kasrah || nextCharacter == dhammah) 
    ){
      return true;
    }

    if ((currentCharacter == fathah || currentCharacter == kasrah || currentCharacter == dhammah) &&
    (beforeChar == "ب") &&
    (beforeChar2 == " ") &&
    (beforeChar3 == wakafLazim || beforeChar3 == wakafLazim2)
     
    ){
      return true;
    }

    
//Al-Bayyinah Ayat 4 // Yaasin 52 //Al-Mulk Ayat 11
    if ((currentCharacter == wakafLazim || currentCharacter == wakafLazim2) &&
    (nextCharacter == " ") &&
    (nextCharacter2 == "ب") &&
    (nextCharacter3 == fathah || nextCharacter3 == kasrah || nextCharacter3 == dhammah) &&
    (beforeChar == "ن")
    ){
      return true;
    }

    if ((currentCharacter == "ب") &&
    (beforeChar == " ") &&
    (beforeChar2 == wakafLazim || beforeChar2 == wakafLazim2) &&
    (beforeChar3 == "ن") &&
    (nextCharacter == fathah || nextCharacter == kasrah || nextCharacter == dhammah) 
    ){
      return true;
    }

    if ((currentCharacter == fathah || currentCharacter == kasrah || currentCharacter == dhammah) &&
    (beforeChar == "ب") &&
    (beforeChar2 == " ") &&
    (beforeChar3 == wakafLazim || beforeChar3 == wakafLazim2) &&
    (beforeChar4 == "ن") 
     
    ){
      return true;
    }

        if ((currentCharacter == "ن") &&
    (nextCharacter == wakafLazim || nextCharacter == wakafLazim2) &&
    (nextCharacter2 == " ") &&
    (nextCharacter3 == "ب") &&
    (nextCharacter4 == fathah || nextCharacter4 == kasrah || nextCharacter4 == dhammah)
    ){
      return true;
    }

  }
  return false; // Return the updated value
}
