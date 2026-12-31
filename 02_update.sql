
USE bibliotheque;

-- Verification avant modification
SELECT * FROM ouvrage
WHERE isbn = '9782070409228';

-- Update simple
UPDATE ouvrage
SET disponible = FALSE
WHERE isbn = '9782070409228';

-- Update avec calcul
UPDATE emprunt
SET date_fin = DATE_ADD(CURDATE(), INTERVAL 7 DAY)
WHERE date_fin IS NULL
AND date_debut < CURDATE();

-- Update multi-tables
UPDATE ouvrage o
SET o.disponible = FALSE
WHERE EXISTS (
    SELECT 1
    FROM emprunt e
    WHERE e.ouvrage_id = o.id
    AND e.date_fin IS NULL
);

-- Verification apres modification
SELECT * FROM ouvrage;
SELECT * FROM emprunt;
