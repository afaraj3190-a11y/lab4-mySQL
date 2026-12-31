
USE bibliotheque;

-- Transaction avec ROLLBACK
START TRANSACTION;

INSERT INTO abonne (nom, prenom, email)
VALUES ('Test', 'Rollback', 'rollback.lab4@example.com');

ROLLBACK;

-- Verification : aucune insertion
SELECT * FROM abonne
WHERE email = 'rollback.lab4@example.com';


-- Transaction avec COMMIT
START TRANSACTION;

INSERT INTO abonne (nom, prenom, email)
VALUES ('Test', 'Commit', 'commit.lab4@example.com');

COMMIT;

-- Verification : insertion validee
SELECT * FROM abonne
WHERE email = 'commit.lab4@example.com';
