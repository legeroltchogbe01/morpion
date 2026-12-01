import 'joueur.dart';
import 'plateau.dart';

/// Le robot : il choisit sa case tout seul.
class JoueurOrdinateur extends Joueur {
  final String symboleAdversaire;

  JoueurOrdinateur(String symbole, this.symboleAdversaire)
      : super('Ordinateur', symbole);

  @override
  int choisirPosition(Plateau plateau) {
    // TODO, dans cet ordre :
    // 1. Si une case me fait gagner, je la joue
    // 2. Si une case fait gagner l'adversaire, je la bloque
    // 3. Si le centre (5) est libre, je le prends
    // 4. Sinon, je joue une case libre au hasard (dart:math -> Random)
    throw UnimplementedError();
  }
}