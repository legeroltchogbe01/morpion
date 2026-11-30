import 'console.dart';
import 'joueur.dart';
import 'plateau.dart';

/// Un joueur qui choisit sa case en la tapant au clavier.
class JoueurHumain extends Joueur {
  final Console console;

  JoueurHumain(super.nom, super.symbole, this.console);

  @override
  int choisirPosition(Plateau plateau) {
    return console.choisirPosition(plateau);
  }
}