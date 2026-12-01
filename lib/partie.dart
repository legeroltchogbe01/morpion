import 'joueur.dart';
import 'plateau.dart';

/// Applique les règles du jeu, sans gérer l'affichage ni la saisie.
class Partie {
  final Joueur joueur1;
  final Joueur joueur2;
  final Plateau plateau = Plateau();

  late Joueur joueurCourant;
  late Joueur _joueurQuiCommence;

  Partie(this.joueur1, this.joueur2) {
    _joueurQuiCommence = joueur1;
    joueurCourant = _joueurQuiCommence;
  }

  /// Demande au joueur courant de choisir une case et essaie de la jouer.
  /// Renvoie false si la partie est terminée ou si le coup est refusé.
  bool jouerTour() {
    if (estTerminee()) return false;

    final position = joueurCourant.choisirPosition(plateau);

    return plateau.placerSymbole(position, joueurCourant.symbole);
  }

  /// Passe la main à l'autre joueur, si la partie n'est pas terminée.
  void changerJoueur() {
    if (estTerminee()) return;

    joueurCourant = identical(joueurCourant, joueur1) ? joueur2 : joueur1;
  }

  /// Vrai si un joueur a gagné ou si le plateau est plein.
  bool estTerminee() {
    return gagnant() != null || plateau.estPlein();
  }

  /// Renvoie le gagnant de la manche, ou null s'il n'y en a pas.
  Joueur? gagnant() {
    if (plateau.aGagne(joueur1.symbole)) return joueur1;
    if (plateau.aGagne(joueur2.symbole)) return joueur2;
    return null;
  }

  /// Vide le plateau et fait commencer l'autre joueur à la manche suivante.
  /// Les scores sont conservés.
  void nouvelleManche() {
    plateau.vider();

    _joueurQuiCommence = identical(_joueurQuiCommence, joueur1)
        ? joueur2
        : joueur1;

    joueurCourant = _joueurQuiCommence;
  }
}
