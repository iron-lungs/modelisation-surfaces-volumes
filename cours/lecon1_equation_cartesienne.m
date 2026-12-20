%% Leçon 1 : le point de départ, une équation z = f(x, y)
%
% Première approche, celle des scripts d'origine : on choisit une équation
% qui donne la hauteur z en fonction de x et y, on construit une grille de
% points (x, y), puis on calcule z en chaque point.
%
% Exemple : la Pringles, une selle de cheval (paraboloïde hyperbolique)
%
%       z = x^2/a - y^2/b
%
% L'approche est simple et naturelle, mais elle cache un piège :
% l'orientation de la grille.

%% 1.1 Construire la grille avec meshgrid
a = 2;
b = 2;
x = linspace(-20, 20, 21);
y = linspace(-20, 20, 21);

% meshgrid renvoie deux matrices de même taille.
%   X(i, j) = x(j) : x varie le long des COLONNES
%   Y(i, j) = y(i) : y varie le long des LIGNES
[X, Y] = meshgrid(x, y);

% Calcul vectorisé : une seule ligne, sans boucle, et l'orientation est
% juste par construction, puisque Z(i, j) est calculé à partir de X(i, j)
% et Y(i, j).
Z = X.^2/a - Y.^2/b;

%% 1.2 Le piège : la double boucle des scripts d'origine
% Les scripts d'origine remplissaient z(k, j) avec x(k), donc x sur les
% LIGNES. C'est l'inverse de la convention de meshgrid, alors que surf(X, Y, z)
% suppose la convention de meshgrid.
zBoucle = zeros(numel(x), numel(y));
for k = 1:numel(x)
    for j = 1:numel(y)
        zBoucle(k, j) = x(k)^2/a - y(j)^2/b;
    end
end

fprintf('%s %g\n', texte('Écart boucle / meshgrid            :'), max(abs(zBoucle(:) - Z(:))));
fprintf('%s %g\n', texte('Écart boucle / transposée de meshgrid :'), max(abs(zBoucle(:) - reshape(Z.', [], 1))));
% Le second écart est nul : la boucle calcule la TRANSPOSÉE de la bonne
% surface. Avec a = b, cela revient à tracer -z, c'est-à-dire la selle
% retournée.

%% 1.3 Voir la différence
% Le point (x, y) = (20, 0) doit être en haut : z = 20^2/2 = +200.
fig = figure('Name', texte('Leçon 1'), 'Tag', 'lecon1_transposition', ...
             'Color', 'w', 'Position', [100 100 1100 440]);

subplot(1, 2, 1);
surf(X, Y, zBoucle, 'EdgeAlpha', 0.3);
hold on
% surf place zBoucle(i, j) en (X(i, j), Y(i, j)) : la valeur DESSINÉE
% en (20, 0) est donc zBoucle(ligne y = 0, colonne x = 20).
plot3(20, 0, zBoucle(y == 0, x == 20), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 8);
hold off
title(texte({'Boucle d''origine : z(k, j) avec x(k)', 'en (20, 0) : z = -200, surface transposée'}));
xlabel('X'); ylabel('Y'); zlabel('Z'); view(-35, 30); axis tight

subplot(1, 2, 2);
surf(X, Y, Z, 'EdgeAlpha', 0.3);
hold on
plot3(20, 0, Z(y == 0, x == 20), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 8);
hold off
title(texte({'meshgrid + calcul vectorisé', 'en (20, 0) : z = +200, correct'}));
xlabel('X'); ylabel('Y'); zlabel('Z'); view(-35, 30); axis tight

colormap(fig, parula);

%% À retenir
% * Une équation z = f(x, y) se calcule en une ligne sur les matrices de
%   meshgrid : Z = f(X, Y).
% * Une double boucle avec x(k) en indice de ligne transpose la surface.
%   Sur une figure symétrique, l'erreur ne se voit même pas : c'était le
%   cas de la Pomme d'origine.
% * Suite : leçon 2, ce qu'une équation z = f(x, y) ne PEUT PAS représenter.
