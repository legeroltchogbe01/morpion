import 'joueur.dart';
import 'plateau.dart';

/// Applique les règles du jeu. Elle ne sait pas si les joueurs
/// sont humains ou ordinateurs : elle appelle juste choisirPosition().
class Partie {
  final Joueur joueur1;
  final Joueur joueur2;
  final Plateau plateau = Plateau();
  late Joueur joueurCourant;

  Partie(this.joueur1, this.joueur2) {
    joueurCourant = joueur1;
  }

  /// Le joueur courant choisit une case et on essaie de la jouer.
  /// Renvoie false si le coup est refusé (case occupée ou invalide).
  bool jouerTour() {
    throw UnimplementedError(); // TODO
  }

  /// Passe la main à l'autre joueur.
  void changerJoueur() {
    throw UnimplementedError(); // TODO
  }

  /// Vrai si quelqu'un a gagné ou si le plateau est plein.
  bool estTerminee() {
    throw UnimplementedError(); // TODO
  }

  /// Le gagnant de la manche, ou null en cas de match nul.
  Joueur? gagnant() {
    throw UnimplementedError(); // TODO
  }

  /// Vide le plateau ; le joueur qui n'a pas commencé commence.
  void nouvelleManche() {
    throw UnimplementedError(); // TODO
  }
}
