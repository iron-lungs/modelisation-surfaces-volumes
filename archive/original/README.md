# Scripts d'origine (archive)

Ces trois scripts sont la version initiale du projet. Ils sont gardés **volontairement sans correction** pour servir de point de comparaison avec les fonctions de [`src/`](../../src/).

Ils contiennent des bugs connus, décrits dans la section « Avant / après » du [README principal](../../README.md#avant--après) :

- `PringlesForm.m` trace une surface transposée (signe inversé) sur un seul quart du domaine.
- `AppleForm.m` trace un entonnoir, pas une pomme.
- `SphereForm.m` s'arrête sur une erreur (`Undefined function or variable 'Initialization'`).

`SphereForm.m` est encodé en Latin-1 (ISO-8859-1) : ses accents s'affichent mal sur GitHub.

Ne les ajoutez pas au chemin MATLAB en même temps que `src/`, car les noms de fichiers sont identiques. Pour régénérer leurs captures, utilisez `tools/generer_figures.m`.
