void main() {
  int num = 4000;
  print("$num en Romain : ${arabVersRom(num)}");
  String rom = "MMXXIV";
  print("$rom en Arabe : ${romanVersArab(rom)}"); 
}

String arabVersRom(int Nb) {
  if (Nb <= 0 || Nb > 3999) return "Le nombre doit etre compris entre 1 et 3999";
  
  final Map<int, String> mapping = {
    1000: "M", 900: "CM", 500: "D", 400: "CD",
    100: "C", 90: "XC", 50: "L", 40: "XL",
    10: "X", 9: "IX", 5: "V", 4: "IV", 1: "I"
  };
  
  String reponse = "";
  mapping.forEach((valeur1, symbole) {
    while (Nb >= valeur1) {
      reponse += symbole;
      Nb -= valeur1;
    }
  });
  return reponse;
}

int romanVersArab(String rom) {
  final Map<String, int> valeurs = {
    'I': 1, 'V': 5, 'X': 10, 'L': 50, 'C': 100, 'D': 500, 'M': 1000
  };
  
  int total = 0;
  // ignore: non_constant_identifier_names
  int ValeurPre = 0;
  
  // Parcours inversé pour gérer les soustractions (ex: IV, XC)
  for (int i = rom.length - 1; i >= 0; i--) {
    int valeurActuelle = valeurs[rom[i].toUpperCase()] ?? 0;
    if (valeurActuelle < ValeurPre) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
    ValeurPre = valeurActuelle;
  }
  return total;
}

