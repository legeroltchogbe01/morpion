import 'package:morpion/console.dart';
import 'package:morpion/joueur.dart';
import 'package:morpion/joueur_humain.dart';
import 'package:morpion/joueur_ordinateur.dart';
import 'package:morpion/partie.dart';

void main() {
  final console = Console();
  console.afficherTitre();

  final mode = console.afficherMenu();
  final joueur1 = JoueurHumain(console.demanderNom(1), 'X', console);
  final Joueur joueur2;
  if (mode == 1) {
    joueur2 = JoueurHumain(console.demanderNom(2), 'O', console);
  } else {
    joueur2 = JoueurOrdinateur('O', 'X');
  }
  final partie = Partie(joueur1, joueur2);
  while (true) {
    while (true) {
      // la grille
      console.afficherPlateau(partie.plateau);
      //choisir une case par le joueur
      final coupValide = partie.jouerTour();
      //on reprends si le choix est la mauvaise case
      if (!coupValide) {
        console.afficherMessage('La case est invalide, réessaie.');
        continue;
      }
      //dès que la partie fini on sort de la boucle
      if (partie.estTerminee()) {
        if (partie.estTerminee()) {
          console.afficherPlateau(partie.plateau);
          final gagnant = partie.gagnant();
          if (gagnant != null) {
            gagnant.gagnerPoint();
            console.afficherMessage(
              'Félicitation ${gagnant.nom}, vous avez gagné !',
            );
          } else {
            console.afficherMessage('Match nul !');
          }
        }
        break;
      }
      //sinon passe le tour à l'adversaire
      partie.changerJoueur();
    }
    console.afficherScores(joueur1, joueur2);
    if (console.demanderRejouer()) {
      partie.nouvelleManche();
    } else {
      console.afficherMessage('Merci d\'avoir joué, au revoir!');
      break;
    }
  }
}
