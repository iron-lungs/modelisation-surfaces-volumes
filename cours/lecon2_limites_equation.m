%% Leçon 2 : les limites d'une équation z = f(x, y)
%
% Une équation z = f(x, y) associe UNE SEULE hauteur à chaque point (x, y).
% Elle ne décrit donc que des « graphes de fonctions » : des nappes qui ne
% se replient jamais sur elles-mêmes. Une sphère ne peut pas en être une.
%
% La sphère de rayon R a pour équation (implicite)
%
%       x^2 + y^2 + z^2 = R^2
%
% Pour en tirer z, il faut couper la sphère en deux :
%
%       z = +sqrt(R^2 - x^2 - y^2)   (hémisphère nord)
%       z = -sqrt(R^2 - x^2 - y^2)   (hémisphère sud)
%
% C'est la piste qu'explorait le code commenté de SphereForm.m d'origine.
% Voyons ce qu'elle donne.

%% 2.1 La sphère par l'équation cartésienne
R = 1;
n = 31;
x = linspace(-R, R, n);
[X, Y] = meshgrid(x, x);

sousRacine = R^2 - X.^2 - Y.^2;
horsDisque = sousRacine < 0;          % aucun point réel de la sphère au-dessus
sousRacine(horsDisque) = NaN;         % NaN : surf ne trace rien à cet endroit
Znord = sqrt(sousRacine);
Zsud  = -Znord;

fprintf('%s %.1f %%\n', texte('Points de la grille perdus (hors du disque) :'), ...
        100 * nnz(horsDisque) / numel(horsDisque));
% Ici, 27 % avec 31 x 31 points. Même pour une grille infiniment fine, la
% proportion ne descend pas sous 1 - pi/4, soit 21,5 % (aire du carré hors du
% disque) : au moins un point sur cinq ne sert à rien.

% Les deux nappes devraient se rejoindre en z = 0, à l'équateur. Or le
% dernier point de la grille avant le bord est souvent loin du cercle :
% on mesure la hauteur à laquelle la nappe nord s'arrête.
bord = ~horsDisque & conv2(double(horsDisque), ones(3), 'same') > 0;
fprintf('%s %.2f (%s)\n', texte('Hauteur max où la nappe nord s''arrête :'), ...
        max(Znord(bord)), texte('elle devrait être 0'));

%% 2.2 Comparer avec la sphère paramétrée
% Même nombre de points, mais décrits par deux angles (voir leçon 3).
theta = linspace(0, 2*pi, 2*n);
phi   = linspace(-pi/2, pi/2, n);
[Theta, Phi] = meshgrid(theta, phi);
Xp = R * cos(Phi) .* cos(Theta);
Yp = R * cos(Phi) .* sin(Theta);
Zp = R * sin(Phi);

fig = figure('Name', texte('Leçon 2'), 'Tag', 'lecon2_sphere_cartesienne', ...
             'Color', 'w', 'Position', [100 100 1100 440]);

subplot(1, 2, 1);
surf(X, Y, Znord, 'FaceColor', [0.95 0.55 0.25], 'EdgeAlpha', 0.4);
hold on
surf(X, Y, Zsud,  'FaceColor', [0.30 0.55 0.85], 'EdgeAlpha', 0.4);
hold off
axis equal; view(-20, 8);
title(texte({'Équation : z = ±√(R² − x² − y²)', 'deux nappes, bord en escalier, équateur troué'}));
xlabel('X'); ylabel('Y'); zlabel('Z');

subplot(1, 2, 2);
surf(Xp, Yp, Zp, 'FaceColor', [0.45 0.75 0.45], 'EdgeAlpha', 0.4);
axis equal; view(-20, 8);
title(texte({'Paramétrage : (θ, φ) → (x, y, z)', 'une seule surface, fermée'}));
xlabel('X'); ylabel('Y'); zlabel('Z');

%% À retenir
% * z = f(x, y) donne UN z par point (x, y) : impossible de représenter
%   d'un seul tenant une surface fermée (sphère) ou qui se replie (pomme).
% * La grille (x, y) impose le domaine : un carré, même quand la forme est
%   ronde. D'où le bord en escalier et les points perdus.
% * C'est pour cela que la Pomme d'origine, calculée comme z = f(x, y), ne
%   pouvait être qu'un entonnoir.
% * Suite : leçon 3, décrire la surface par des PARAMÈTRES.
