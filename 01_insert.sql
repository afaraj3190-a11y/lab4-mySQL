
USE bibliotheque;

-- Insertion d'un auteur
INSERT INTO auteur (nom, prenom, date_naissance)
SELECT 'Hugo', 'Victor', '1802-02-26'
WHERE NOT EXISTS (
    SELECT 1 FROM auteur
    WHERE nom = 'Hugo' AND prenom = 'Victor'
);

-- Recuperation de l'identifiant de l'auteur
SET @auteur_id = (
    SELECT id FROM auteur
    WHERE nom = 'Hugo' AND prenom = 'Victor'
    LIMIT 1
);

-- Insertion multiple des ouvrages
INSERT INTO ouvrage (titre, isbn, disponible, auteur_id)
SELECT 'Les Miserables', '9782070409228', TRUE, @auteur_id
WHERE NOT EXISTS (
    SELECT 1 FROM ouvrage WHERE isbn = '9782070409228'
);

INSERT INTO ouvrage (titre, isbn, disponible, auteur_id)
SELECT 'Notre Dame de Paris', '9782253096344', TRUE, @auteur_id
WHERE NOT EXISTS (
    SELECT 1 FROM ouvrage WHERE isbn = '9782253096344'
);

-- Insertion d'un abonne
INSERT INTO abonne (nom, prenom, email)
SELECT 'Alami', 'Sara', 'sara.lab4@example.com'
WHERE NOT EXISTS (
    SELECT 1 FROM abonne
    WHERE email = 'sara.lab4@example.com'
);

-- Verification
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
