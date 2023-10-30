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
/// THICK RA ///
////////////////

bool thickRa(String verse, int currentIndex) {
  if (currentIndex >= 1 && currentIndex < verse.length - 1) {
    String currentCharacter = verse[currentIndex];
    String nextCharacter = verse[currentIndex + 1];
    String beforeChar = verse[currentIndex - 1];

    if (currentCharacter == "ر" &&
        (nextCharacter == dhammah || nextCharacter == fathah)) {
      return true;
    }

    if ((currentCharacter == dhammah || currentCharacter == fathah) &&
    (beforeChar == "ر")
    ){
      return true;
    }
  }
  return false; // Return the updated value
}
