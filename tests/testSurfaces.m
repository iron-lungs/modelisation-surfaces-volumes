function tests = testSurfaces
%TESTSURFACES  Tests unitaires des fonctions de src/.
%
%   Depuis la racine du projet :
%       results = runtests('tests')

    tests = functiontests(localfunctions);
end

%% Préparation -----------------------------------------------------------

function setupOnce(testCase)
    racine = fileparts(fileparts(mfilename('fullpath')));
    testCase.TestData.ancienChemin = addpath(fullfile(racine, 'src'));
    testCase.TestData.visibilite = get(0, 'DefaultFigureVisible');
    set(0, 'DefaultFigureVisible', 'off');
end

function teardownOnce(testCase)
    path(testCase.TestData.ancienChemin);
    set(0, 'DefaultFigureVisible', testCase.TestData.visibilite);
end

%% Pringles --------------------------------------------------------------

function testPringlesOrientation(testCase)
    % Le bug d'origine : surface transposée (signe inversé).
    % Le point (x, y) = (1, 0) doit donner z = 1^2/2 = +0.5.
    [X, Y, Z] = PringlesForm(2, 2, 1, 30);
    idx = find(abs(X - 1) < 1e-12 & abs(Y) < 1e-12, 1);
    verifyNotEmpty(testCase, idx);
    verifyEqual(testCase, Z(idx), 0.5, 'AbsTol', 1e-12);
    verifyEqual(testCase, Z, X.^2/2 - Y.^2/2, 'AbsTol', 1e-12);
end

function testPringlesDomaineCirculaire(testCase)
    R = 3;
    [X, Y] = PringlesForm(2, 2, R, 20);
    verifyEqual(testCase, max(hypot(X(:), Y(:))), R, 'AbsTol', 1e-12);
end

function testPringlesEntreeInvalide(testCase)
    verifyError(testCase, @() PringlesForm(0), 'MATLAB:PringlesForm:expectedNonZero');
end

%% Pomme -----------------------------------------------------------------

function testPommeTailleEtValeursFinies(testCase)
    n = 25;
    [X, Y, Z] = AppleForm(n);
    verifySize(testCase, X, [n n]);
    verifySize(testCase, Y, [n n]);
    verifySize(testCase, Z, [n n]);
    verifyTrue(testCase, all(isfinite([X(:); Y(:); Z(:)])));
end

%% Sphère ----------------------------------------------------------------

function testSphereRayon(testCase)
    r = 2; c = [1 -2 0.5];
    [X, Y, Z] = SphereForm(r, c, 20);
    d = sqrt((X - c(1)).^2 + (Y - c(2)).^2 + (Z - c(3)).^2);
    verifyEqual(testCase, d, r * ones(size(d)), 'AbsTol', 1e-12);
end

function testSphereFermee(testCase)
    % Le bug d'origine : fente en longitude et pôle nord non atteint.
    [X, Y, Z] = SphereForm();
    verifyEqual(testCase, X(:, 1), X(:, end), 'AbsTol', 1e-12);
    verifyEqual(testCase, Y(:, 1), Y(:, end), 'AbsTol', 1e-12);
    verifyEqual(testCase, max(Z(:)),  1, 'AbsTol', 1e-12);
    verifyEqual(testCase, min(Z(:)), -1, 'AbsTol', 1e-12);
end

function testSphereEntreeInvalide(testCase)
    verifyError(testCase, @() SphereForm(1, [0 0]), 'MATLAB:SphereForm:incorrectNumel');
end

%% Tracé -----------------------------------------------------------------

function testTraceSansSortie(testCase)
    fonctions = {@PringlesForm, @AppleForm, @SphereForm};
    for k = 1:numel(fonctions)
        nAvant = numel(findall(0, 'Type', 'figure'));
        fonctions{k}();
        fig = gcf;
        addTeardown(testCase, @close, fig);
        verifyEqual(testCase, numel(findall(0, 'Type', 'figure')), nAvant + 1, ...
                    func2str(fonctions{k}));
    end
end
