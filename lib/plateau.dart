/// La grille 3x3. Les cases sont numérotées de 1 à 9 pour le joueur :
///  1 | 2 | 3
///  4 | 5 | 6
///  7 | 8 | 9
/// En interne, on utilise une liste de 9 éléments (indices 0 à 8).
class Plateau {
  final List<String> _cases = List.filled(9, ' ');

  /// Renvoie le symbole présent à une position (1 à 9) : 'X', 'O' ou ' '.
  String symboleEn(int position) {
    throw UnimplementedError(); // TODO
  }

  /// Vrai si la position est entre 1 et 9 ET que la case est vide.
  bool estCaseLibre(int position) {
    throw UnimplementedError(); // TODO
  }

  /// Place le symbole si la case est libre. Renvoie false sinon.
  bool placerSymbole(int position, String symbole) {
    throw UnimplementedError(); // TODO
  }

  /// Vrai si plus aucune case n'est vide (sert à détecter le match nul).
  bool estPlein() {
    throw UnimplementedError(); // TODO
  }

  /// Vrai si le symbole est aligné 3 fois (3 lignes, 3 colonnes, 2 diagonales).
  bool aGagne(String symbole) {
    throw UnimplementedError(); // TODO
  }

  /// Liste des positions encore libres, par exemple [1, 4, 9].
  List<int> casesLibres() {
    throw UnimplementedError(); // TODO
  }

  /// Vrai si jouer ce symbole à cette position ferait gagner.
  /// Ne modifie PAS le plateau (utilisé par l'ordinateur).
  bool coupGagnant(int position, String symbole) {
    throw UnimplementedError(); // TODO
  }

  /// Remet toutes les cases à vide pour une nouvelle manche.
  void vider() {
    throw UnimplementedError(); // TODO
  }
}
