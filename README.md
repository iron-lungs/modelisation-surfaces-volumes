# Modélisation de surfaces et volumes (MATLAB)

[![Licence : MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
![MATLAB R2017a+](https://img.shields.io/badge/MATLAB-R2017a%2B-orange.svg)

Trois surfaces 3D tracées sous MATLAB : une **chips Pringles** (paraboloïde hyperbolique), une **pomme** (surface de révolution paramétrique) et une **sphère** (coordonnées sphériques).

| Pringles | Pomme | Sphère |
|---|---|---|
| ![Pringles](docs/images/apres_PringlesForm.png) | ![Pomme](docs/images/apres_AppleForm.png) | ![Sphère](docs/images/apres_SphereForm.png) |

Le code se trouve dans [`src/`](src/). Les scripts d'origine sont archivés dans [`archive/original/`](archive/original/), et la section [Avant / après](#avant--après) détaille ce qui a été corrigé.

## Installation

```bash
git clone https://github.com/iron-lungs/modelisation-surfaces-volumes.git
```

Dans MATLAB, à la racine du dépôt :

```matlab
addpath src
```

Testé avec MATLAB R2017a. Aucune toolbox n'est nécessaire.

## Utilisation

```matlab

PringlesForm                 % selle z = x²/2 - y²/2 sur le disque unité
PringlesForm(1, 3, 1, 40)    % autres courbures, maillage plus fin

AppleForm                    % pomme avec pédoncule
AppleForm(100)               % grille 100 x 100

SphereForm                   % sphère unité
SphereForm(2, [1 0 0], 40)   % rayon 2, centrée en (1, 0, 0)

[X, Y, Z] = SphereForm(2);   % récupérer les matrices sans tracer
```

Chaque fonction a une aide intégrée : `help PringlesForm`, `help AppleForm`, `help SphereForm`. `help src` liste les trois fonctions.

| Commande (depuis la racine) | Rôle |
|---|---|
| `run('examples/demo.m')` | démonstration de toutes les surfaces |
| `results = runtests('tests')` | tests unitaires (orientation, rayon, surface fermée, validation des entrées, tracé) |
| `addpath tools`, puis `generer_figures` | régénère les images de `docs/images/` |

## Avant / après

### Pringles : `z = x²/a − y²/b`

| Avant | Après |
|---|---|
| ![avant](docs/images/avant_PringlesForm.png) | ![après](docs/images/apres_PringlesForm.png) |

**Problèmes de la version d'origine**

- **Surface transposée.** La boucle remplissait `z(k,j)` avec `x(k)` sur les lignes, alors que `surf(X,Y,z)` attend `x` sur les colonnes (convention de `meshgrid`). Résultat : la figure montrait `y²/a − x²/b`, soit le signe inverse. On le voit sur l'image : z = +200 en **Y** = 20 au lieu de **X** = 20.
- **Pas de forme de selle.** Le domaine `[0, 20]²` ne couvre qu'un quart de la surface, et on n'y voit pas le col.
- Double boucle `for` là où un calcul vectorisé suffit ; `clear all` en tête de script vide tout l'espace de travail de l'utilisateur.

**Corrections**

- Calcul vectorisé `Z = X.^2/a - Y.^2/b` sur les matrices de `meshgrid` : l'orientation est juste par construction.
- Maillage polaire sur un disque de rayon `R` : le bord est circulaire, comme une vraie chips, et le col apparaît au centre.
- Fonction paramétrable `PringlesForm(a, b, R, n)`, avec des entrées validées et des axes isométriques (`axis equal`).

### Pomme

| Avant | Après |
|---|---|
| ![avant](docs/images/avant_AppleForm.png) | ![après](docs/images/apres_AppleForm.png) |

**Problèmes de la version d'origine**

- **Ce n'était pas une pomme.** Avec `r = √(x² + y²)`, le script calculait `|√c·r^(1/2) + i·√(c)·r| = √c · √(r + r²)`. C'est une surface de révolution en forme d'entonnoir, quasi conique pour `r` grand. Passer par un nombre complexe puis `abs` revient seulement à calculer `√(c·r + c·r²)`.
- Deux doubles boucles, et la matrice `a` grossit à chaque itération faute d'avoir été préallouée.
- Même transposition `x(k)`/`y(j)` que la Pringles (invisible ici parce que la surface est symétrique).

**Corrections**

- Surface paramétrique « apple » classique (Paul Bourke), avec `u ∈ [0, 2π]` et `v ∈ [−π, π]` :
  `x = cos u · (4 + 3,8 cos v)`, `y = sin u · (4 + 3,8 cos v)`,
  `z = (cos v + sin v − 1)(1 + sin v) ln(1 − πv/10) + 7,5 sin v`.
  Ce profil donne les creux caractéristiques en haut et en bas du fruit.
- Ajout d'un pédoncule (`cylinder` incliné), d'un dégradé vert→rouge et d'un éclairage.
- Calcul entièrement vectorisé.

### Sphère

| Avant | Après |
|---|---|
| *Le script plante :*<br>`Undefined function or variable 'Initialization'.` | ![après](docs/images/apres_SphereForm.png) |

**Problèmes de la version d'origine**

- **Erreur de syntaxe.** La ligne `Initialization` n'est pas précédée de `%`. MATLAB la lit comme un appel de fonction, et le script s'arrête là.
- **Fin de script cassée même sans cette ligne.** Le script appelle `meshgrid(x, y)` sur des matrices déjà 2D, puis `mesh(X, Y, z2)` avec `z2`, qui n'est défini que dans du code commenté.
- **Surface non fermée.** `0:.01:2*pi` s'arrête à 6,28 < 2π (petite fente), et `-pi/2:.05:pi/2` n'atteint pas le pôle nord.
- Accent de « sphère » encodé en Latin-1, qui s'affiche `sph�re` ailleurs que sous Windows. Une soixantaine de lignes de code mort commenté.

**Corrections**

- `linspace` garantit les bornes exactes : la surface est fermée.
- Fonction paramétrable `SphereForm(r, centre, n)`. Vérification numérique : l'écart maximal entre la distance au centre et `r` est de 4·10⁻¹⁶.
- `axis equal`, pour que la sphère ne soit plus déformée en ellipsoïde.
- Titre construit avec `char(232)`, ce qui le rend indépendant de l'encodage du fichier.

## Améliorations communes

| Avant | Après |
|---|---|
| Scripts avec `clear all` | Fonctions : aucun effet sur l'espace de travail |
| Paramètres en dur | Paramètres optionnels avec valeurs par défaut |
| Aucune vérification des entrées | `validateattributes` donne des messages d'erreur clairs |
| Boucles `for` imbriquées | Calcul vectorisé |
| Pas de documentation | Aide MATLAB (`help`) avec formules et exemples |
| Tracé obligatoire | `[X,Y,Z] = ...` renvoie les données sans tracer |
| Axes déformés | `axis equal`, éclairage, palette adaptée |

## Structure

```
src/                  fonctions PringlesForm, AppleForm, SphereForm (+ Contents.m)
examples/demo.m       démonstration
tests/testSurfaces.m  tests unitaires (matlab.unittest)
tools/                generer_figures.m : régénère les captures
docs/images/          captures avant / après
archive/original/     scripts d'origine, volontairement non corrigés
```

L'historique git garde aussi l'état initial : le premier commit contient les scripts d'origine.

## Licence

Distribué sous licence [MIT](LICENSE).
