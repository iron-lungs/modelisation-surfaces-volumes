function [X, Y, Z] = SphereForm(r, centre, n)
%SPHEREFORM  Sphère paramétrée en coordonnées sphériques.
%
%   SPHEREFORM() trace la sphère unité centrée à l'origine.
%   SPHEREFORM(r, centre, n) trace la sphère de rayon r centrée en
%   centre = [x0 y0 z0], avec n points en latitude (2n en longitude).
%
%       x = x0 + r cos(phi) cos(theta)
%       y = y0 + r cos(phi) sin(theta)      theta dans [0, 2*pi]
%       z = z0 + r sin(phi)                 phi   dans [-pi/2, pi/2]
%
%   [X, Y, Z] = SPHEREFORM(...) renvoie les matrices de la surface
%   sans rien tracer.
%
%   Exemple :
%       SphereForm(2, [1 0 0], 40)
%
%   Voir aussi SPHERE, MESH.

    if nargin < 1 || isempty(r),      r = 1;          end
    if nargin < 2 || isempty(centre), centre = [0 0 0]; end
    if nargin < 3 || isempty(n),      n = 30;         end
    validateattributes(r,      {'numeric'}, {'scalar', 'positive', 'finite'}, mfilename, 'r', 1);
    validateattributes(centre, {'numeric'}, {'vector', 'numel', 3, 'finite'}, mfilename, 'centre', 2);
    validateattributes(n,      {'numeric'}, {'scalar', 'integer', '>=', 3}, mfilename, 'n', 3);

    % linspace garantit que les bornes 2*pi et pi/2 sont atteintes :
    % la surface est fermée (pas de fente ni de trou aux pôles).
    theta = linspace(0, 2*pi, 2*n);
    phi   = linspace(-pi/2, pi/2, n);
    [Theta, Phi] = meshgrid(theta, phi);

    X = centre(1) + r * cos(Phi) .* cos(Theta);
    Y = centre(2) + r * cos(Phi) .* sin(Theta);
    Z = centre(3) + r * sin(Phi);

    if nargout > 0
        return
    end

    figure('Name', 'Sphere', 'Color', 'w');
    mesh(X, Y, Z);
    colormap(gca, parula);
    axis equal
    grid on
    view(-35, 25);
    xlabel('X'); ylabel('Y'); zlabel('Z');
    % char(232) = « è » : évite les problèmes d'encodage du fichier source.
    title(sprintf('Sph%cre : r = %g, centre = (%g, %g, %g)', char(232), r, centre));

    clear X Y Z
end
