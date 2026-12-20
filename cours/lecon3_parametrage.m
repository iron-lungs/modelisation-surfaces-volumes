%% Leçon 3 : paramétrer, (u, v) -> (x, y, z)
%
% Changement de point de vue : au lieu de calculer z à partir de (x, y),
% on calcule les TROIS coordonnées à partir de deux paramètres (u, v) :
%
%       x = x(u, v),   y = y(u, v),   z = z(u, v)
%
% C'est la grille (u, v) que l'on construit avec meshgrid, et non plus
% une grille (x, y). Le domaine des paramètres peut être n'importe quel
% rectangle, et la surface obtenue peut se refermer et se replier.

%% 3.1 Un seul paramètre donne une courbe
% Le code commenté de SphereForm.m d'origine utilisait theta = psy, c'est-à-dire
% UN seul paramètre t :
%       x = r cos(t) sin(t),   y = r sin(t) sin(t),   z = r cos(t)
% Ce n'est pas une sphère mais une courbe tracée SUR la sphère : la courbe
% de Viviani. L'original la parcourait 10 fois (t de 0 à 20*pi).
r = 2;
t = linspace(0, 2*pi, 400);
xc = r * cos(t) .* sin(t);
yc = r * sin(t) .* sin(t);
zc = r * cos(t);

%% 3.2 Deux paramètres donnent une surface
% La partie active du script d'origine avait trouvé la solution : deux
% angles indépendants, combinés par meshgrid.
%   theta (longitude) dans [0, 2*pi],   phi (latitude) dans [-pi/2, pi/2]
theta = linspace(0, 2*pi, 60);
phi   = linspace(-pi/2, pi/2, 30);
[Theta, Phi] = meshgrid(theta, phi);
Xs = r * cos(Phi) .* cos(Theta);
Ys = r * cos(Phi) .* sin(Theta);
Zs = r * sin(Phi);

fig1 = figure('Name', texte('Leçon 3 : courbe / surface'), 'Tag', 'lecon3_courbe_vs_surface', ...
              'Color', 'w', 'Position', [100 100 1100 440]);
subplot(1, 2, 1);
plot3(xc, yc, zc, 'r', 'LineWidth', 2);
axis equal; grid on; view(-35, 20);
axis([-r r -r r -r r]);
title(texte({'1 paramètre t → une courbe', '(code commenté de l''original)'}));
xlabel('X'); ylabel('Y'); zlabel('Z');

subplot(1, 2, 2);
mesh(Xs, Ys, Zs, 'EdgeColor', [0.7 0.7 0.7], 'FaceColor', 'none');   % faces transparentes
hold on
plot3(xc, yc, zc, 'r', 'LineWidth', 2);
hold off
axis equal; grid on; view(-35, 20);
title(texte({'2 paramètres (θ, φ) → une surface', 'la courbe est dessinée sur la sphère'}));
xlabel('X'); ylabel('Y'); zlabel('Z');

%% 3.3 Une surface de révolution est un profil qui tourne
% La pomme : on décrit d'abord un PROFIL dans le plan (rho, z), avec un
% paramètre v, puis on le fait tourner autour de l'axe z avec un angle u.
%       rho(v) = 4 + 3.8 cos(v)
%       z(v)   = (cos v + sin v - 1)(1 + sin v) ln(1 - pi v / 10) + 7.5 sin v
%       x = rho(v) cos(u),   y = rho(v) sin(u)
% Une équation z = f(x, y) en est incapable, car le profil revient sur
% lui-même : en haut et en bas, plusieurs z existent pour un même rayon.
v = linspace(-pi, pi, 200);
rho = 4 + 3.8 * cos(v);
zProfil = (cos(v) + sin(v) - 1) .* (1 + sin(v)) .* log(1 - pi*v/10) + 7.5*sin(v);

u = linspace(0, 2*pi, 60);
[U, V] = meshgrid(u, linspace(-pi, pi, 60));
Rho = 4 + 3.8 * cos(V);
Xa = Rho .* cos(U);
Ya = Rho .* sin(U);
Za = (cos(V) + sin(V) - 1) .* (1 + sin(V)) .* log(1 - pi*V/10) + 7.5*sin(V);

fig2 = figure('Name', texte('Leçon 3 : révolution'), 'Tag', 'lecon3_revolution_pomme', ...
              'Color', 'w', 'Position', [100 100 1100 440]);
subplot(1, 2, 1);
plot(rho, zProfil, 'Color', [0.75 0.15 0.10], 'LineWidth', 2);
hold on
plot([0 0], ylim, 'k--');
hold off
axis equal; grid on;
xlabel(texte('ρ (distance à l''axe)')); ylabel('z');
title(texte({'Profil : v → (ρ(v), z(v))', 'l''axe de rotation est en pointillé'}));

subplot(1, 2, 2);
surf(Xa, Ya, Za, Za, 'EdgeAlpha', 0.15);
colormap(fig2, [linspace(0.45, 0.85, 64)', linspace(0.65, 0.10, 64)', linspace(0.10, 0.10, 64)']);
axis equal off; view(-30, 20);
camlight headlight; lighting gouraud
title(texte({'Révolution : (u, v) → (ρ cos u, ρ sin u, z)', 'le profil tourne autour de l''axe'}));

%% 3.4 Même équation, autre paramétrage : la Pringles
% On garde z = x^2/a - y^2/b, mais on paramètre le DOMAINE en polaire :
%       x = s cos(t),  y = s sin(t),   s dans [0, R], t dans [0, 2*pi]
% Le bord devient un cercle, comme celui d'une vraie chips.
a = 2; b = 2; R = 1;
[Xc, Yc] = meshgrid(linspace(-R, R, 25));
Zc = Xc.^2/a - Yc.^2/b;
[S, T] = meshgrid(linspace(0, R, 25), linspace(0, 2*pi, 50));
Xd = S .* cos(T);
Yd = S .* sin(T);
Zd = Xd.^2/a - Yd.^2/b;

fig3 = figure('Name', texte('Leçon 3 : domaine'), 'Tag', 'lecon3_pringles_carre_vs_disque', ...
              'Color', 'w', 'Position', [100 100 1100 440]);
subplot(1, 2, 1);
surf(Xc, Yc, Zc, 'EdgeAlpha', 0.3);
axis equal tight; view(-35, 30);
title(texte({'Grille (x, y) : domaine carré', 'bord droit, coins pointus'}));
xlabel('X'); ylabel('Y'); zlabel('Z');

subplot(1, 2, 2);
surf(Xd, Yd, Zd, 'EdgeAlpha', 0.3);
axis equal tight; view(-35, 30);
title(texte({'Grille (s, t) polaire : domaine disque', 'bord circulaire : une chips'}));
xlabel('X'); ylabel('Y'); zlabel('Z');
colormap(fig3, autumn);

%% À retenir
% * Avec un paramètre, on obtient une courbe ; avec deux, une surface.
% * La grille porte sur les paramètres (u, v), et non plus sur (x, y) :
%   la surface peut se refermer (sphère) ou se replier (pomme).
% * Le CHOIX du paramétrage change le résultat, même quand l'équation ne
%   change pas (Pringles carrée ou ronde).
% * Suite : leçon 4, l'effet des paramètres des fonctions de src/.
