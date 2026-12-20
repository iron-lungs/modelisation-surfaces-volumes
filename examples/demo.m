%DEMO  Démonstration des surfaces de la boîte à outils.
%
%   Lancer depuis n'importe quel dossier :
%       run('examples/demo.m')     % depuis la racine du projet

racine = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(racine, 'src'));

%% Pringles : paramètres par défaut, puis selle plus creusée selon x
PringlesForm
PringlesForm(1, 3, 1, 40)

%% Pomme
AppleForm

%% Sphère de rayon 2 centrée en (1, 0, 0)
SphereForm(2, [1 0 0], 40)

%% Récupérer les données sans tracer, pour un calcul personnalisé
[X, Y, Z] = SphereForm(2);
fprintf('Sphère : %d x %d points, rayon max = %.3f\n', ...
        size(X, 1), size(X, 2), max(sqrt(X(:).^2 + Y(:).^2 + Z(:).^2)));
