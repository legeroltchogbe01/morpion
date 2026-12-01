# Morpion en Dart (console)

Jeu de morpion (tic-tac-toe) qui se joue dans le terminal, écrit en Dart en programmation orientée objet.
Projet réalisé en groupe dans le cadre du TP de développement mobile.

## Fonctionnalités

- Deux modes de jeu :
  - **Humain contre Humain**, à deux sur le même ordinateur ;
  - **Humain contre Ordinateur**.
- Grille 3x3 numérotée de 1 à 9 : les cases libres affichent leur numéro.
- Saisies vérifiées : choix du menu, nom vide, case hors de 1 à 9 ou déjà occupée.
- Détection de la victoire (lignes, colonnes, diagonales) et du match nul.
- Scores conservés d'une manche à l'autre, et le joueur qui commence alterne à chaque manche.

## Lancer le jeu

Prérequis : Git et Dart 3.14 ou plus récent (Dart est fourni avec Flutter). Vérifiez avec `dart --version`.

```bash
git clone https://github.com/legeroltchogbe01/morpion.git
cd morpion
dart pub get
dart run
```

## Comment jouer

1. Choisissez le mode : `1` (Humain contre Humain) ou `2` (Humain contre Ordinateur).
2. Entrez le nom du ou des joueurs. Le joueur 1 a les **X**, le joueur 2 ou l'ordinateur a les **O**.
3. À votre tour, tapez le numéro de la case (1 à 9) puis Entrée :

```
 1 | 2 | 3
---+---+---
 4 | 5 | 6
---+---+---
 7 | 8 | 9
```

4. Le premier qui aligne trois symboles gagne la manche et marque un point. Si la grille est pleine sans alignement, c'est un match nul.
5. En fin de manche, tapez `o` pour rejouer ou `n` pour quitter.

## Organisation du code

```
bin/
  morpion.dart            Point d'entrée : menu, création des joueurs, boucle des manches
lib/
  joueur.dart             Classe abstraite Joueur : nom, symbole, score
  joueur_humain.dart      JoueurHumain : choisit sa case au clavier
  joueur_ordinateur.dart  JoueurOrdinateur : choisit sa case tout seul
  plateau.dart            Plateau : la grille 3x3 et la détection des alignements
  partie.dart             Partie : les règles (tour, changement de joueur, fin, nouvelle manche)
  console.dart            Console : tout l'affichage et la lecture du clavier
```

## Notions de POO utilisées

- **Classe abstraite** : `Joueur` déclare la méthode `choisirPosition(Plateau plateau)` sans l'écrire.
- **Héritage** : `JoueurHumain` et `JoueurOrdinateur` héritent de `Joueur`.
- **Polymorphisme** : `Partie` appelle `joueurCourant.choisirPosition(plateau)` sans savoir si c'est un humain ou l'ordinateur. Chaque classe répond à sa façon.
- **Encapsulation** : la grille (`_cases`) et le score (`_score`) sont privés, et on y accède seulement par des méthodes (`placerSymbole`, `gagnerPoint`…).
- **Séparation des responsabilités** : `Console` est la seule classe qui utilise `print` et `stdin`. `Plateau` et `Partie` ne contiennent que la logique du jeu.

## Stratégie de l'ordinateur

À chaque tour, l'ordinateur choisit dans cet ordre :

1. **Gagner** : s'il peut compléter un alignement, il joue cette case.
2. **Bloquer** : si l'adversaire peut gagner au prochain coup, il prend la case.
3. **Prendre le centre** (case 5) s'il est libre.
4. Sinon, jouer une **case libre au hasard**.

## Répartition du travail

| Membre | GitHub | Travail réalisé |
|---|---|---|
| Doris HOUNSINOU | dorishounsinou-beep | `plateau.dart`, `joueur.dart`, `joueur_humain.dart` |
| Holmes | draculakgx-wq | `partie.dart` |
| Maëva | Maeva417 | `console.dart` |
| Légérol TCHOGBE | legeroltchogbe01 | `joueur_ordinateur.dart`, `bin/morpion.dart`, création du dépôt, relecture des Pull Requests et intégration finale |

Holmes n'ayant pas de PC pendant le projet, son code a été poussé par Légérol. Les commits restent à son nom.

## Méthode de travail

- Un squelette commun des classes a d'abord été poussé sur `main`, pour que tout le monde utilise les mêmes noms de méthodes.
- Chaque membre a travaillé sur sa propre branche, puis a ouvert une Pull Request vers `main`.
- Avant chaque fusion, le code a été vérifié avec `dart analyze` et mis en forme avec `dart format`.

## Remarque

Sous Windows, certains terminaux affichent mal les lettres accentuées tapées au clavier (par exemple `Akpé` devient `AkpÃ©`). Cela vient de l'encodage du terminal, pas du jeu. Préférez des noms sans accent.
