# Modélisation de surfaces et volumes (MATLAB)

[![Licence : MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
![MATLAB R2017a+](https://img.shields.io/badge/MATLAB-R2017a%2B-orange.svg)

Comment tracer une chips, une pomme ou une sphère en 3D sous MATLAB ? Ce dépôt suit un apprentissage réel. Au début, je partais d'**équations** $`z = f(x, y)`$. J'ai fini par décrire les surfaces par des **paramètres**. Les scripts du début sont conservés, à côté de leurs versions corrigées et de quatre leçons qui expliquent le passage de l'un à l'autre.

| Pringles | Pomme | Sphère |
|---|---|---|
| ![Pringles](docs/images/apres_PringlesForm.png) | ![Pomme](docs/images/apres_AppleForm.png) | ![Sphère](docs/images/apres_SphereForm.png) |

## L'idée en une phrase

**Avant**, je choisissais une équation $`z = f(x, y)`$ et je la calculais sur une grille de points $`(x, y)`$. **Maintenant**, je décris chaque surface par un paramétrage : deux paramètres $`(u, v)`$ donnent les trois coordonnées.

```math
\underbrace{\;z = f(x, y)\;}_{\text{avant}}
\qquad \longrightarrow \qquad
\underbrace{\;(u, v) \longmapsto \big(x(u, v),\; y(u, v),\; z(u, v)\big)\;}_{\text{après}}
```

Ce sont les paramètres qui font la différence : ceux du paramétrage, qui décident quelles formes sont possibles, et ceux des fonctions, qui permettent de les explorer.

## Les faits, avant / après

| | Avant ([`archive/original/`](archive/original/)) | Après ([`src/`](src/), [`cours/`](cours/)) |
|---|---|---|
| Description de la surface | équation $`z = f(x, y)`$ | paramétrage $`(u, v) \mapsto \big(x(u, v),\, y(u, v),\, z(u, v)\big)`$ |
| Ce que l'on maille | une grille $`(x, y)`$, donc toujours un carré | la grille des paramètres : angles, rayon, profil |
| Formes possibles | une seule hauteur $`z`$ par point $`(x, y)`$ | surfaces fermées (sphère) ou repliées (pomme) |
| Pringles | quart de selle, transposé (signe inversé) | selle complète sur un disque |
| Pomme | entonnoir $`z = \sqrt{c}\,\sqrt{r + r^2}`$, avec $`r = \sqrt{x^2 + y^2}`$ | pomme (profil de révolution) |
| Sphère | le script plante | sphère fermée, exacte à $`4 \times 10^{-16}`$ près |
| Réglages | constantes écrites en dur | arguments `a, b, R, n, r, centre` |
| Calcul | doubles boucles `for` | une ligne vectorisée |

Le détail script par script, avec les captures et les bugs corrigés, se trouve dans [docs/avant-apres.md](docs/avant-apres.md).

## Le parcours en 4 leçons

Chaque leçon est un script MATLAB découpé en sections (`%%`), à exécuter pas à pas. Les commentaires du script portent l'explication.

### Leçon 1 : le point de départ, une équation cartésienne

[`cours/lecon1_equation_cartesienne.m`](cours/lecon1_equation_cartesienne.m)

La Pringles est une selle de cheval (paraboloïde hyperbolique) :

```math
z = \frac{x^2}{a} - \frac{y^2}{b}
```

![Leçon 1](docs/images/lecon1_transposition.png)

- Avec `meshgrid`, cette équation se calcule en une ligne de MATLAB : `Z = X.^2/a - Y.^2/b`.
- **Le piège des scripts d'origine** : la double boucle remplissait `z(k, j)` avec `x(k)` en indice de **ligne**. `meshgrid` met `x` sur les **colonnes**. La boucle calculait donc exactement la transposée de la surface (écart nul avec `Z.'`), et la selle apparaissait retournée.

### Leçon 2 : ce qu'une équation ne peut pas faire

[`cours/lecon2_limites_equation.m`](cours/lecon2_limites_equation.m)

Une équation $`z = f(x, y)`$ donne **une seule** hauteur par point $`(x, y)`$. Une sphère en demande deux : pour en tirer $`z`$, il faut la couper en deux nappes.

```math
x^2 + y^2 + z^2 = R^2
\quad \Longrightarrow \quad
z = \pm \sqrt{R^2 - x^2 - y^2}
```

À comparer avec le paramétrage par la longitude $`\theta`$ et la latitude $`\varphi`$, qui décrit la sphère d'un seul tenant :

```math
(\theta, \varphi) \longmapsto \big(R\cos\varphi\cos\theta,\; R\cos\varphi\sin\theta,\; R\sin\varphi\big),
\qquad \theta \in [0, 2\pi], \quad \varphi \in \left[-\tfrac{\pi}{2}, \tfrac{\pi}{2}\right]
```

![Leçon 2](docs/images/lecon2_sphere_cartesienne.png)

- La grille $`(x, y)`$ reste carrée. Avec $`31 \times 31`$ points, 27 % des points tombent hors du disque et ne servent à rien. Le bord est en escalier, et la nappe nord s'arrête jusqu'à 0,42 au-dessus de l'équateur au lieu de 0.
- C'est aussi pourquoi la pomme d'origine, calculée comme $`z = f(x, y)`$, ne pouvait être qu'un entonnoir.

### Leçon 3 : paramétrer

[`cours/lecon3_parametrage.m`](cours/lecon3_parametrage.m)

**Un** paramètre donne une **courbe**, **deux** donnent une **surface**. Le code commenté de la sphère d'origine partait bien de deux angles $`\theta`$ et $`\psi`$, mais leur donnait les mêmes valeurs (`theta = psy`). Il ne restait donc qu'un seul paramètre $`t`$ :

```math
\begin{aligned}
x &= r\cos\theta\,\sin\psi \\
y &= r\sin\theta\,\sin\psi \\
z &= r\cos\psi
\end{aligned}
\qquad \xrightarrow{\quad \theta \,=\, \psi \,=\, t \quad} \qquad
\begin{aligned}
x &= r\cos t\,\sin t \\
y &= r\sin^2 t \\
z &= r\cos t
\end{aligned}
```

Le résultat n'est pas une sphère, mais une courbe tracée **sur** la sphère : la courbe de Viviani. L'original la parcourait 10 fois, avec $`t \in [0, 20\pi]`$.

![Leçon 3 : courbe et surface](docs/images/lecon3_courbe_vs_surface.png)

**Une surface de révolution est un profil qui tourne.** On décrit d'abord le profil de la pomme dans le plan $`(\rho, z)`$ avec un paramètre $`v`$, puis on le fait tourner d'un angle $`u`$ autour de l'axe vertical :

```math
\begin{aligned}
\text{profil :} \quad & \rho(v) = 4 + 3{,}8\cos v \\
& z(v) = (\cos v + \sin v - 1)\,(1 + \sin v)\,\ln\!\left(1 - \frac{\pi v}{10}\right) + 7{,}5\,\sin v \\[4pt]
\text{révolution :} \quad & (u, v) \longmapsto \big(\rho(v)\cos u,\; \rho(v)\sin u,\; z(v)\big),
\qquad u \in [0, 2\pi], \quad v \in [-\pi, \pi]
\end{aligned}
```

![Leçon 3 : révolution](docs/images/lecon3_revolution_pomme.png)

- Le profil revient sur lui-même : en haut et en bas, plusieurs valeurs de $`z`$ correspondent au même rayon $`\rho`$. Aucune équation $`z = f(x, y)`$ ne peut le décrire.

Le **choix du paramétrage** change le résultat, même quand l'équation ne change pas. La même selle, paramétrée en coordonnées polaires, prend le bord circulaire d'une vraie chips :

```math
(s, t) \longmapsto \left(s\cos t,\; s\sin t,\; \frac{(s\cos t)^2}{a} - \frac{(s\sin t)^2}{b}\right),
\qquad s \in [0, R], \quad t \in [0, 2\pi]
```

![Leçon 3 : domaine](docs/images/lecon3_pringles_carre_vs_disque.png)

### Leçon 4 : les paramètres font la différence

[`cours/lecon4_parametres.m`](cours/lecon4_parametres.m)

![Leçon 4 : a et b](docs/images/lecon4_pringles_a_b.png)

- Les fonctions de `src/` prennent leurs réglages en arguments. Un seul signe change la **nature** de la surface : quand $`b < 0`$, la selle devient une cuvette (paraboloïde elliptique).

```math
b < 0 : \qquad z = \frac{x^2}{a} - \frac{y^2}{b} = \frac{x^2}{a} + \frac{y^2}{|b|}
```

![Leçon 4 : résolution](docs/images/lecon4_resolution_n.png)

- La résolution `n` est un paramètre comme les autres : elle arbitre entre la fidélité de la forme et le coût du calcul.

## Ce que racontait déjà le script d'origine de la sphère

Le fichier [`archive/original/SphereForm.m`](archive/original/SphereForm.m) garde, du bas vers le haut, la trace des trois étapes du parcours :

| Où, dans le fichier | Approche | Résultat |
|---|---|---|
| en bas, commenté deux fois (`% %`) | grille $`(x, y)`$, calcul à partir de $`R^2 - (x - a)^2 - (y - b)^2`$ | abandonné |
| au milieu, commenté (`%`) | un seul paramètre : $`\theta = \psi`$ (`theta = psy`) | une courbe, pas une surface (leçon 3) |
| en haut, actif | deux paramètres : `meshgrid(theta, phi)` | la bonne idée, mais le script plante sur une ligne `Initialization` non commentée et sur un reste de l'essai cartésien (`mesh(X, Y, z2)`) |

## Démarrer

```bash
git clone https://github.com/iron-lungs/modelisation-surfaces-volumes.git
```

Dans MATLAB, à la racine du dépôt :

```matlab
addpath src

PringlesForm                 % selle z = x²/2 − y²/2 sur le disque unité
PringlesForm(2, -2, 1, 40)   % b < 0 : cuvette
AppleForm(100)               % pomme, grille 100 x 100
SphereForm(2, [1 0 0], 40)   % rayon 2, centrée en (1, 0, 0)
[X, Y, Z] = SphereForm(2);   % récupérer les matrices sans tracer
```

| Commande (depuis la racine) | Rôle |
|---|---|
| `cd cours`, puis `lecon1_equation_cartesienne` | lancer une leçon (de 1 à 4) |
| `run('examples/demo.m')` | démonstration rapide des trois surfaces |
| `results = runtests('tests')` | tests unitaires (surfaces et faits énoncés dans les leçons) |
| `addpath tools`, puis `generer_figures` | régénérer toutes les images de `docs/images/` |

Chaque fonction a sa propre aide : `help PringlesForm`, `help AppleForm`, `help SphereForm`. `help src` liste les trois.

Testé avec MATLAB R2017a, sans toolbox. Deux remarques :

- **Accents.** Les fichiers sont en UTF-8. À partir de R2020a, tout s'affiche correctement. Avant, l'éditeur affiche mal les accents des commentaires, mais `cours/texte.m` corrige automatiquement ceux des figures et de la console.
- **Plantage graphique** (`Illegal instruction`, erreur OpenGL). Lancez `opengl software` avant les leçons, ou démarrez MATLAB avec `-softwareopengl`.

## Structure

```
cours/                les 4 leçons + texte.m (accents)
src/                  fonctions PringlesForm, AppleForm, SphereForm (+ Contents.m)
examples/demo.m       démonstration rapide
tests/testSurfaces.m  tests unitaires (matlab.unittest)
tools/                generer_figures.m : régénère docs/images/
docs/                 avant-apres.md (détail des corrections) + images/
archive/original/     scripts d'origine, volontairement non corrigés
```

Le premier commit de l'historique git contient aussi l'état initial du projet.

## Licence

Distribué sous licence [MIT](LICENSE).
