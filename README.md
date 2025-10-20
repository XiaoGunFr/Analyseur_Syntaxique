# Projet Analyseur Syntaxique OCaml

## Description

Projet d'analyse syntaxique et lexicale développé en OCaml dans le cadre du cours de Grammaires et Analyse Syntaxique.

Ce projet implémente un analyseur syntaxique avec plusieurs niveaux d'extensions, permettant de parser et d'analyser des expressions selon une grammaire définie.

## Structure du Projet

```
projet-gas-2024/
├── Sans_Extensions/      # Version de base sans extensions
├── Avec_Extension1/      # Version avec première extension
├── Avec_Extension2/      # Version avec deuxième extension
├── Avec_Extension3/      # Version avec troisième extension
└── test/                 # Fichiers de tests
   ├── test.exp
   ├── testE1.exp
   ├── testE2.exp
   ├── testE3.exp
   ├── testM.exp
   └── testVide.exp

```

## Prérequis

- OCaml (version recommandée : 4.12+)
- Dune (système de build)
- Menhir (générateur de parsers)

## Compilation

Pour compiler une version spécifique :

```bash
# Version sans extensions
cd Sans_Extensions
dune build

# Avec Extension 1
cd Avec_Extension1
dune build

# Avec Extension 2
cd Avec_Extension2
dune build

# Avec Extension 3
cd Avec_Extension3
dune build
```

## Utilisation

```bash
# Exécuter le programme
dune exec ./main.exe [fichier_test.exp]

# Exemple
dune exec ./main.exe ../test/test.exp
```

## Fichiers Principaux

Chaque version du projet contient :

- **`ast.ml`** : Définition de l'arbre syntaxique abstrait (AST)
- **`lexer.mll`** : Analyseur lexical (OCamllex)
- **`parser.mly`** : Analyseur syntaxique (Menhir)
- **`main.ml`** : Point d'entrée du programme
- **`dune`** : Configuration de build
- **`dune-project`** : Métadonnées du projet

## Tests

Les fichiers de test sont fournis dans le répertoire `test/` :

- `test.exp` : Test général
- `testE1.exp` : Test pour Extension 1
- `testE2.exp` : Test pour Extension 2
- `testE3.exp` : Test pour Extension 3
- `testM.exp` : Test mixte
- `testVide.exp` : Test avec entrée vide

## Extensions

### Extension 1

Possibilité d’avoir plusieurs affectations qui se suivent sur la même ligne :
X=1,Y=2+4. Ici les affectations sont évaluées comme si elles étaient sur deux lignes qui
se suivent.

### Extension 2

Possibilité d’avoir des instructions de la forme X,Y,Z = 1,2+5,4 avec un
nombre quelconque de variables à gauche du = et le même nombre d’expressions à
droite. Ici, les expressions à droite sont évaluées simultanément. Donc si X vaut 2 et on
fait X,Y = 5,X+1, Y vaudra 3 après. X,Y = 2 déclenche une erreur.

### Extension 3
Instruction SOUSROUTINE "expression" (qui saute vers la ligne donnée
par l’expression) et une instruction RETOURNE (qui revient à la première ligne non vide
après la dernière instruction SOUSROUTINE exécuté).

## Nettoyage

Pour nettoyer les fichiers de build :

```bash
dune clean
```

## Licence

Ce projet est sous licence MIT. Voir le fichier [LICENCE](LICENCE) pour plus de détails.