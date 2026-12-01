import 'plateau.dart';

/// Classe ABSTRAITE : on ne crée jamais un "Joueur" directement,
/// seulement un JoueurHumain ou un JoueurOrdinateur.
abstract class Joueur {
  final String nom;
  final String symbole; // 'X' ou 'O'
  int _score = 0;

  Joueur(this.nom, this.symbole);

  int get score => _score;

  void gagnerPoint() {
    throw UnimplementedError(); // TODO
  }

  void reinitialiserScore() {
    throw UnimplementedError(); // TODO
  }

  /// Méthode abstraite : chaque type de joueur choisit sa case à sa façon.
  /// C'est ici qu'intervient le POLYMORPHISME.
  int choisirPosition(Plateau plateau);

  @override
  String toString() => '$nom ($symbole) - $_score pt(s)';
}
