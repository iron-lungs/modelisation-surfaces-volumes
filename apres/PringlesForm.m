function [X, Y, Z] = PringlesForm(a, b, R, n)
%PRINGLESFORM  Chips Pringles : paraboloïde hyperbolique découpé sur un disque.
%
%   PRINGLESFORM() trace la surface avec les paramètres par défaut.
%   PRINGLESFORM(a, b, R, n) trace la surface
%
%           z = x^2 / a - y^2 / b ,   avec  x^2 + y^2 <= R^2
%
%   a, b : coefficients de courbure (a = b donne une selle symétrique)
%   R    : rayon du disque de découpe (bord circulaire de la chips)
%   n    : nombre de points dans la direction radiale
%
%   [X, Y, Z] = PRINGLESFORM(...) renvoie les matrices de la surface
%   sans rien tracer.
%
%   Exemple :
%       PringlesForm(2, 2, 1, 30)   % selle symétrique
%       PringlesForm(1, 3, 1, 30)   % selle plus creusée selon x
%
%   Voir aussi SURF, MESHGRID.

    if nargin < 1 || isempty(a), a = 2;  end
    if nargin < 2 || isempty(b), b = 2;  end
    if nargin < 3 || isempty(R), R = 1;  end
    if nargin < 4 || isempty(n), n = 30; end
    validateattributes(a, {'numeric'}, {'scalar', 'nonzero', 'finite'}, mfilename, 'a', 1);
    validateattributes(b, {'numeric'}, {'scalar', 'nonzero', 'finite'}, mfilename, 'b', 2);
    validateattributes(R, {'numeric'}, {'scalar', 'positive', 'finite'}, mfilename, 'R', 3);
    validateattributes(n, {'numeric'}, {'scalar', 'integer', '>=', 2}, mfilename, 'n', 4);

    % Maillage polaire : le bord de la chips est un cercle, pas un carré.
    r     = linspace(0, R, n);
    theta = linspace(0, 2*pi, 2*n);
    [Rg, Tg] = meshgrid(r, theta);
    X = Rg .* cos(Tg);
    Y = Rg .* sin(Tg);

    % Calcul vectorisé (pas de boucle), cohérent avec l'orientation de X et Y.
    Z = X.^2 / a - Y.^2 / b;

    if nargout > 0
        return
    end

    figure('Name', 'Pringles', 'Color', 'w');
    surf(X, Y, Z, 'EdgeAlpha', 0.12);
    colormap(gca, autumn);
    axis equal tight
    grid on
    view(-35, 30);
    camlight headlight
    lighting gouraud
    xlabel('X'); ylabel('Y'); zlabel('Z');
    title(sprintf('Pringles : z = x^2/%g - y^2/%g', a, b));

    clear X Y Z   % rien n'est affiché dans la console si appelé sans sortie
end
