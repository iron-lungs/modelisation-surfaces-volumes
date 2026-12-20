function generer_figures()
%GENERER_FIGURES  Régénère les images avant/après de docs/images.
%
%   Exécute chaque script original (dossier avant/) puis chaque fonction
%   améliorée (dossier apres/) et enregistre la figure obtenue en PNG.
%   Un script original qui plante est signalé dans la console.
%
%   Usage, depuis la racine du projet :
%       generer_figures

    racine = fileparts(mfilename('fullpath'));
    sortie = fullfile(racine, 'docs', 'images');
    if ~exist(sortie, 'dir'), mkdir(sortie); end

    noms = {'PringlesForm', 'AppleForm', 'SphereForm'};
    anciennesFigures = get(0, 'DefaultFigureVisible');
    set(0, 'DefaultFigureVisible', 'off');
    nettoyage = onCleanup(@() set(0, 'DefaultFigureVisible', anciennesFigures));

    % --- Avant : scripts originaux -------------------------------------
    % Ils commencent par « clear all », qui viderait l'espace de travail
    % de cette fonction : on les exécute donc dans un sous-fonction isolée.
    for k = 1:numel(noms)
        executerScriptOriginal(fullfile(racine, 'avant', [noms{k} '.m']), ...
                               fullfile(sortie, ['avant_' noms{k} '.png']));
    end

    % --- Après : fonctions améliorées ----------------------------------
    ancienChemin = addpath(fullfile(racine, 'apres'));
    restaurer = onCleanup(@() path(ancienChemin));
    for k = 1:numel(noms)
        close all
        feval(noms{k});
        enregistrer(gcf, fullfile(sortie, ['apres_' noms{k} '.png']));
        fprintf('OK      apres/%s\n', noms{k});
    end
    close all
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
        enregistrer(gcf, ctx.png);
        fprintf('OK      avant/%s\n', ctx.nom);
    catch err
        ctx = getappdata(0, 'genfig_ctx');
        fprintf('ERREUR  avant/%s : %s\n', ctx.nom, err.message);
    end
    rmappdata(0, 'genfig_ctx');
end

function enregistrer(fig, fichier)
    set(fig, 'Units', 'pixels', 'Position', [100 100 640 480], ...
             'PaperPositionMode', 'auto', 'InvertHardcopy', 'off');
    print(fig, fichier, '-dpng', '-r100');
end
