USE bibliotheque;

-- =====================================
-- 1. GESTION DE LA CONCURRENCE
-- =====================================

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT *
FROM ouvrage
WHERE id = 1
FOR UPDATE;

COMMIT;


-- =====================================
-- 2. OPTIMISATION DES REQUETES
-- =====================================

-- Création d'un index
CREATE INDEX idx_titre_ouvrage
ON ouvrage(titre);

-- Vérification de l'index
SHOW INDEX FROM ouvrage;

-- Analyse d'une requête
EXPLAIN
SELECT *
FROM ouvrage
WHERE titre = 'Introduction à SQL';

-- Insertion multiple
INSERT INTO auteur (nom)
VALUES
('Auteur Test 1'),
('Auteur Test 2');

-- Mise à jour de plusieurs ouvrages
UPDATE ouvrage
SET disponible = 1
WHERE disponible = 0;


-- =====================================
-- 3. VERIFICATION DES CONTRAINTES
-- =====================================

-- Afficher la structure des tables
SHOW CREATE TABLE auteur;
SHOW CREATE TABLE ouvrage;
SHOW CREATE TABLE abonne;
SHOW CREATE TABLE emprunt;

-- Vérifier les clés étrangères
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'bibliotheque'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Vérifier les relations entre les tables
SELECT *
FROM ouvrage
INNER JOIN auteur
ON ouvrage.auteur_id = auteur.id;

SELECT *
FROM emprunt
INNER JOIN abonne
ON emprunt.abonne_id = abonne.id;