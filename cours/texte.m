function s = texte(s)
%TEXTE  Affiche correctement les accents, quelle que soit la version de MATLAB.
%
%   Les fichiers .m de ce dépôt sont encodés en UTF-8. Avant R2020a, MATLAB
%   sous Windows les lit en Windows-1252 : 'é' y devient 'Ã©'. TEXTE détecte
%   ce cas avec une sonde et reconvertit la chaîne. Sinon, il la renvoie telle
%   quelle.
%
%   Exemple :
%       title(texte('Sphère paramétrée'))

    persistent lecture1252
    if isempty(lecture1252)
        sonde = 'é';                     % 1 caractère en UTF-8, 2 en Windows-1252
        lecture1252 = (numel(sonde) == 2);
    end
    if ~lecture1252
        return
    end
    if iscell(s)                         % titres sur plusieurs lignes
        s = cellfun(@texte, s, 'UniformOutput', false);
    else
        s = native2unicode(unicode2native(s, 'windows-1252'), 'UTF-8');
    end
end
