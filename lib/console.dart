import 'dart:io';

import 'joueur.dart';
import 'plateau.dart';

/// SEULE classe qui utilise print() et stdin.
class Console {
  void afficherTitre() {
    print('\n----MORPION----');
  }

  /// Affiche : 1 = Humain vs Humain, 2 = Humain vs Ordinateur.
  /// Renvoie 1 ou 2 (redemande si la saisie est mauvaise).
  int afficherMenu() {
    while (true) {
      print('1. Player VS Player');
      print('2. Player VS Machine');
      stdout.write('Choix: ');
      final choice = stdin.readLineSync()?.trim();
      if (choice == '1') return 1;
      if (choice == '2') return 2;
      print('Choix invalide : Tapez 1 ou 2');
    }
  }

  /// Demande le nom du joueur n° [numero].
  String demanderNom(int numero) {
    while (true) {
      stdout.write('Nom du joueur $numero: ');
      final nom = stdin.readLineSync()?.trim();
      if (nom != null && nom.isNotEmpty) return nom;
      print('Le nom ne peut pas être vide.');
    }
  }

  /// Dessine la grille ; les cases vides affichent leur numéro.
  void afficherPlateau(Plateau plateau) {
    // Pour une case vide (' '), on affiche son numéro ; sinon X ou O
    String c(int position) {
      final symbole = plateau.symboleEn(position);
      return symbole.trim().isEmpty ? '$position' : symbole;
    }

    print('');
    print(' ${c(1)} | ${c(2)} | ${c(3)} ');
    print('---+---+---');
    print(' ${c(4)} | ${c(5)} | ${c(6)} ');
    print('---+---+---');
    print(' ${c(7)} | ${c(8)} | ${c(9)} ');
    print('');
  }

  /// Redemande tant que la saisie n'est pas un chiffre de 1 à 9.
  int demanderPosition(Joueur joueur) {
    while (true) {
      stdout.write('${joueur.nom} (${joueur.symbole}), case (1-9) : ');
      final n = int.tryParse(stdin.readLineSync() ?? '');
      if (n != null && n >= 1 && n <= 9) return n;
      print('Saisie invalide: Entrez un chiffre entre 1 et 9');
    }
  }

  void afficherMessage(String message) {
    print(message);
  }

  void afficherScores(Joueur j1, Joueur j2) {
    print('++++Score++++');
    print('${j1.nom} : ${j1.score} | ${j2.nom} : ${j2.score}');
  }

  /// Renvoie true si l'utilisateur tape 'o'.
  bool demanderRejouer() {
    stdout.write('Rejouer ?(o/n): ');
    return stdin.readLineSync()?.trim().toLowerCase() == 'o';
  }
}
