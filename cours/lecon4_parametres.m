%% Leçon 4 : les paramètres font la différence
%
% Dans les scripts d'origine, toutes les valeurs étaient écrites en dur
% (a = 2, linspace(0, 20, 20)...). Pour essayer une autre forme, il
% fallait modifier le code.
%
% Les fonctions de src/ prennent ces valeurs en ARGUMENTS :
%
%       PringlesForm(a, b, R, n)     courbures, rayon, résolution
%       AppleForm(n)                 résolution
%       SphereForm(r, centre, n)     rayon, centre, résolution
%
% Appelées avec des sorties, [X, Y, Z] = ..., elles renvoient la surface
% sans la tracer. On peut alors comparer plusieurs réglages côte à côte.

% Rendre les fonctions de src/ accessibles si ce n'est pas déjà fait.
if ~exist('PringlesForm', 'file')
    addpath(fullfile(fileparts(fileparts(mfilename('fullpath'))), 'src'));
end

%% 4.1 Les coefficients a et b changent la NATURE de la surface
%   z = x^2/a - y^2/b
%   a = b       : selle symétrique
%   a < b       : selle plus creusée selon x
%   b < 0       : le signe moins devient un plus, et la selle devient une cuvette
%                 (paraboloïde elliptique)
reglages = [2 2; 1 4; 2 -2];
legendes = {'a = 2, b = 2 : selle', 'a = 1, b = 4 : selle allongée', ...
            'a = 2, b = -2 : cuvette'};

fig1 = figure('Name', texte('Leçon 4 : a et b'), 'Tag', 'lecon4_pringles_a_b', ...
              'Color', 'w', 'Position', [100 100 1200 420]);
for k = 1:size(reglages, 1)
    [X, Y, Z] = PringlesForm(reglages(k, 1), reglages(k, 2), 1, 25);
    subplot(1, 3, k);
    surf(X, Y, Z, 'EdgeAlpha', 0.2);
    axis equal; view(-35, 30);
    zlim([-0.6 0.6]);
    title(texte(legendes{k}));
    xlabel('X'); ylabel('Y'); zlabel('Z');
end
colormap(fig1, autumn);

%% 4.2 La résolution n : finesse contre coût
% n fixe le nombre de points du maillage. Trop faible, la forme se perd ;
% trop élevé, le calcul et l'affichage ralentissent sans gain visible.
resolutions = [4 8 40];

fig2 = figure('Name', texte('Leçon 4 : résolution'), 'Tag', 'lecon4_resolution_n', ...
              'Color', 'w', 'Position', [100 100 1200 760]);
for k = 1:numel(resolutions)
    n = resolutions(k);

    [X, Y, Z] = SphereForm(1, [0 0 0], n);
    subplot(2, 3, k);
    surf(X, Y, Z, 'FaceColor', [0.45 0.65 0.90], 'EdgeColor', [0.2 0.2 0.4]);
    axis equal off; view(-35, 20);
    title(texte(sprintf('Sphère, n = %d (%d points)', n, numel(X))));

    [X, Y, Z] = AppleForm(max(n, 4) * 1.5);
    subplot(2, 3, 3 + k);
    surf(X, Y, Z, Z, 'EdgeColor', [0.3 0.1 0.1], 'EdgeAlpha', 0.3);
    axis equal off; view(-30, 20);
    title(texte(sprintf('Pomme, n = %d (%d points)', size(X, 1), numel(X))));
end
colormap(fig2, [linspace(0.45, 0.85, 64)', linspace(0.65, 0.10, 64)', linspace(0.10, 0.10, 64)']);

%% À retenir
% * Une fonction avec des paramètres remplace N copies d'un script.
% * Un même code produit des surfaces de nature différente (selle,
%   cuvette) selon ses paramètres : c'est en les faisant varier qu'on
%   comprend l'équation.
% * La résolution n est un paramètre comme les autres : elle règle le
%   compromis entre fidélité et coût.
