# Scripts d'origine (archive)

Ces trois scripts sont la version initiale du projet. Ils sont gardés **volontairement sans correction** pour servir de point de comparaison avec les fonctions de [`src/`](../../src/).

Ils reposent sur des équations `z = f(x, y)` calculées sur une grille `(x, y)`. Le [README principal](../../README.md) explique pourquoi cette approche atteint ses limites, et [docs/avant-apres.md](../../docs/avant-apres.md) détaille leurs bugs connus :

- `PringlesForm.m` trace une surface transposée (signe inversé) sur un seul quart du domaine.
- `AppleForm.m` trace un entonnoir, pas une pomme.
- `SphereForm.m` s'arrête sur une erreur (`Undefined function or variable 'Initialization'`).

`SphereForm.m` est encodé en Latin-1 (ISO-8859-1) : ses accents s'affichent mal sur GitHub.

Ne les ajoutez pas au chemin MATLAB en même temps que `src/`, car les noms de fichiers sont identiques. Pour régénérer leurs captures, utilisez `tools/generer_figures.m`.
