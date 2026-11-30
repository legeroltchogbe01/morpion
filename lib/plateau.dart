/// La grille 3x3. Les cases sont numérotées de 1 à 9 pour le joueur :
///  1 | 2 | 3
///  4 | 5 | 6
///  7 | 8 | 9
/// En interne, on utilise une liste de 9 éléments (indices 0 à 8).
class Plateau {
  final List<String> _cases = List.filled(9, ' ');
  
  static const List<List<int>> _alignements = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8], // lignes
  [0, 3, 6], [1, 4, 7], [2, 5, 8], // colonnes
  [0, 4, 8], [2, 4, 6],            // diagonales
];

  /// Renvoie le symbole présent à une position (1 à 9) : 'X', 'O' ou ' '.
  String symboleEn(int position) {
    return _cases[position - 1]; 
  }

  /// Vrai si la position est entre 1 et 9 ET que la case est vide.
  bool estCaseLibre(int position) {
    if (position < 1 || position > 9) {
      return false;
    }
    return _cases[position - 1] == ' '; 
  }

  /// Place le symbole si la case est libre. Renvoie false sinon.
  bool placerSymbole(int position, String symbole) {
    if (!estCaseLibre(position)) {
      return false;
    }
    _cases[position - 1] = symbole;
    return true; 
  }

  /// Vrai si plus aucune case n'est vide (sert à détecter le match nul).
  bool estPlein() {
    return !_cases.contains(' '); 
  }

  /// Vrai si le symbole est aligné 3 fois (3 lignes, 3 colonnes, 2 diagonales).
  bool aGagne(String symbole) {
    for (final a in _alignements) {
      if (_cases[a[0]] == symbole &&
          _cases[a[1]] == symbole &&
          _cases[a[2]] == symbole) {
        return true;
      }
    }
    return false; 
  }

  /// Liste des positions encore libres, par exemple [1, 4, 9].
  List<int> casesLibres() {
    final libres = <int>[];
    for (int position = 1; position <= 9; position++) {
      if (_cases[position - 1] == ' ') {
        libres.add(position);
      }
    }
    return libres; 
  }

  /// Vrai si jouer ce symbole à cette position ferait gagner.
  /// Ne modifie PAS le plateau (utilisé par l'ordinateur).
  bool coupGagnant(int position, String symbole) {
     if (!estCaseLibre(position)) {
      return false;
    }
    // On teste : je place, je vérifie, puis je remets la case vide.
    _cases[position - 1] = symbole;
    final gagne = aGagne(symbole);
    _cases[position - 1] = ' ';
    return gagne; 
  }

  /// Remet toutes les cases à vide pour une nouvelle manche.
  void vider() {
    _cases.fillRange(0, _cases.length, ' '); 
  }
}