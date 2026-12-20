function [X, Y, Z] = AppleForm(n)
%APPLEFORM  Pomme : surface de révolution paramétrique avec pédoncule.
%
%   APPLEFORM() trace une pomme.
%   APPLEFORM(n) utilise une grille de n x n points (défaut : 60).
%
%   La surface est définie, pour u dans [0, 2*pi] et v dans [-pi, pi], par
%
%       x = cos(u) * (4 + 3.8 cos(v))
%       y = sin(u) * (4 + 3.8 cos(v))
%       z = (cos(v) + sin(v) - 1) * (1 + sin(v)) * log(1 - pi*v/10) + 7.5 sin(v)
%
%   (surface « apple » classique, cf. Paul Bourke). Le profil méridien
%   produit les deux creux caractéristiques en haut et en bas du fruit.
%
%   [X, Y, Z] = APPLEFORM(...) renvoie les matrices de la surface
%   sans rien tracer.
%
%   Voir aussi SURF, CYLINDER.

    if nargin < 1 || isempty(n), n = 60; end
    validateattributes(n, {'numeric'}, {'scalar', 'integer', '>=', 4}, mfilename, 'n', 1);

    u = linspace(0, 2*pi, n);
    v = linspace(-pi, pi, n);
    [U, V] = meshgrid(u, v);

    rho = 4 + 3.8 * cos(V);               % rayon du profil de révolution
    X = cos(U) .* rho;
    Y = sin(U) .* rho;
    Z = (cos(V) + sin(V) - 1) .* (1 + sin(V)) .* log(1 - pi*V/10) + 7.5*sin(V);

    if nargout > 0
        return
    end

    figure('Name', 'Pomme', 'Color', 'w');
    hold on

    % Fruit : couleur dépendant de la hauteur (vert en bas -> rouge en haut).
    surf(X, Y, Z, Z, 'EdgeColor', 'none');
    colormap(gca, [linspace(0.45, 0.85, 64)', linspace(0.65, 0.10, 64)', linspace(0.10, 0.10, 64)']);

    % Pédoncule : petit cylindre légèrement incliné planté dans le creux supérieur.
    zTop = Z(end, 1);                     % point sur l'axe en v = pi
    [xs, ys, zs] = cylinder(0.15, 12);
    zs = zTop - 1 + 3 * zs;
    xs = xs + 0.25 * (zs - zTop + 1);     % inclinaison
    surf(xs, ys, zs, 'FaceColor', [0.40 0.25 0.10], 'EdgeColor', 'none');

    hold off
    axis equal tight off
    view(-30, 20);
    camlight headlight
    lighting gouraud
    material dull
    title('Pomme');

    clear X Y Z
end
