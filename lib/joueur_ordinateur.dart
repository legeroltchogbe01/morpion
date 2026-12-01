import 'dart:math';

import 'joueur.dart';
import 'plateau.dart';

/// Le robot : il choisit sa case tout seul.
class JoueurOrdinateur extends Joueur {
  final String symboleAdversaire;
  final Random _hasard = Random();

  JoueurOrdinateur(String symbole, this.symboleAdversaire)
    : super('Ordinateur', symbole);

  @override
  int choisirPosition(Plateau plateau) {
    final libres = plateau.casesLibres();
    // 1. Si une case me fait gagner, je la joue
    for (final position in libres) {
      if (plateau.coupGagnant(position, symbole)) {
        return position;
      }
    }
    // 2. Si une case fait gagner l'adversaire, je la bloque
    for (final position in libres) {
      if (plateau.coupGagnant(position, symboleAdversaire)) {
        return position;
      }
    }
    // 3. Si le centre (5) est libre, je le prends
    if (plateau.estCaseLibre(5)) {
      return 5;
    }
    // 4. Sinon, je joue une case libre au hasard (dart:math -> Random)
    return libres[_hasard.nextInt(libres.length)];
  }
}
