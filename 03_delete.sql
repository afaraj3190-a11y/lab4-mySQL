
USE bibliotheque;

-- Verification avant suppression
SELECT * FROM ouvrage
WHERE isbn = '9782253096344';

-- Suppression des emprunts lies au livre de demonstration
DELETE FROM emprunt
WHERE ouvrage_id = (
    SELECT id FROM ouvrage
    WHERE isbn = '9782253096344'
);

-- Suppression de l'ouvrage
DELETE FROM ouvrage
WHERE isbn = '9782253096344';

-- Verification apres suppression
SELECT * FROM ouvrage;
