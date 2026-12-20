function generer_figures()
%GENERER_FIGURES  Régénère toutes les images de docs/images.
%
%   1. Exécute chaque script original (archive/original/) : avant_*.png
%      Un script original qui plante est signalé dans la console.
%   2. Appelle chaque fonction améliorée (src/) : apres_*.png
%   3. Exécute les leçons (cours/) et enregistre chaque figure sous le nom
%      de son 'Tag' : lecon*.png
%
%   Usage, depuis la racine du projet :
%       addpath tools
%       generer_figures

    racine = fileparts(fileparts(mfilename('fullpath')));   % parent de tools/
    sortie = fullfile(racine, 'docs', 'images');
    if ~exist(sortie, 'dir'), mkdir(sortie); end

    noms = {'PringlesForm', 'AppleForm', 'SphereForm'};
    anciennesFigures = get(0, 'DefaultFigureVisible');
    set(0, 'DefaultFigureVisible', 'off');
    nettoyage = onCleanup(@() set(0, 'DefaultFigureVisible', anciennesFigures));

    % --- Avant : scripts originaux -------------------------------------
    % Ils commencent par « clear all », qui viderait l'espace de travail
    % de cette fonction : on les exécute donc dans une sous-fonction isolée.
    for k = 1:numel(noms)
        executerScriptOriginal(fullfile(racine, 'archive', 'original', [noms{k} '.m']), ...
                               fullfile(sortie, ['avant_' noms{k} '.png']));
    end

    % --- Après : fonctions améliorées ----------------------------------
    ancienChemin = addpath(fullfile(racine, 'src'));
    restaurer = onCleanup(@() path(ancienChemin));
    for k = 1:numel(noms)
        close all
        feval(noms{k});
        enregistrer(gcf, fullfile(sortie, ['apres_' noms{k} '.png']), [640 480]);
        fprintf('OK      src/%s\n', noms{k});
    end

    % --- Leçons ----------------------------------------------------------
    lecons = dir(fullfile(racine, 'cours', 'lecon*.m'));
    for k = 1:numel(lecons)
        close all
        executerLecon(fullfile(lecons(k).folder, lecons(k).name));
        figs = findall(0, 'Type', 'figure', '-regexp', 'Tag', '^lecon');
        for f = figs(:)'
            pos = get(f, 'Position');
            enregistrer(f, fullfile(sortie, [get(f, 'Tag') '.png']), pos(3:4));
            fprintf('OK      cours/%s -> %s.png\n', lecons(k).name, get(f, 'Tag'));
        end
    end
    close all
end

function executerLecon(script)
    % Espace de travail isolé : les variables de la leçon restent ici.
    run(script);
end

function executerScriptOriginal(script, fichierPng)
    % « clear all » efface aussi les variables locales de cette fonction :
    % le contexte est donc rangé dans l'appdata de la racine graphique (0),
    % qui survit au clear.
    close all
    [~, nom] = fileparts(script);
    setappdata(0, 'genfig_ctx', struct('nom', nom, 'png', fichierPng));
    try
        run(script);
        ctx = getappdata(0, 'genfig_ctx');
        enregistrer(gcf, ctx.png, [640 480]);
        fprintf('OK      archive/original/%s\n', ctx.nom);
    catch err
        ctx = getappdata(0, 'genfig_ctx');
        fprintf('ERREUR  archive/original/%s : %s\n', ctx.nom, err.message);
    end
    rmappdata(0, 'genfig_ctx');
end

function enregistrer(fig, fichier, taille)
    set(fig, 'Units', 'pixels', 'Position', [100 100 taille], ...
             'PaperPositionMode', 'auto', 'InvertHardcopy', 'off');
    print(fig, fichier, '-dpng', '-r100');
end
