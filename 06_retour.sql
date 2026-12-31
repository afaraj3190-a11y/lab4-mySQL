
USE bibliotheque;

DROP PROCEDURE IF EXISTS effectuer_retour;

DELIMITER //

CREATE PROCEDURE effectuer_retour(
    IN p_isbn CHAR(13),
    IN p_email VARCHAR(150)
)
BEGIN
    DECLARE v_emprunt_id INT;
    DECLARE v_ouvrage_id INT;
    DECLARE v_nb INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Recherche de l'emprunt actif
    SELECT COUNT(*) INTO v_nb
    FROM emprunt e
    INNER JOIN ouvrage o ON e.ouvrage_id = o.id
    INNER JOIN abonne a ON e.abonne_id = a.id
    WHERE o.isbn = p_isbn
    AND a.email = p_email
    AND e.date_fin IS NULL;

    IF v_nb = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Aucun emprunt actif trouve';
    END IF;

    SELECT e.id, e.ouvrage_id
    INTO v_emprunt_id, v_ouvrage_id
    FROM emprunt e
    INNER JOIN ouvrage o ON e.ouvrage_id = o.id
    INNER JOIN abonne a ON e.abonne_id = a.id
    WHERE o.isbn = p_isbn
    AND a.email = p_email
    AND e.date_fin IS NULL
    ORDER BY e.id DESC
    LIMIT 1
    FOR UPDATE;

    -- Enregistrement du retour
    UPDATE emprunt
    SET date_fin = CURDATE()
    WHERE id = v_emprunt_id;

    -- Livre disponible
    UPDATE ouvrage
    SET disponible = TRUE
    WHERE id = v_ouvrage_id;

    COMMIT;

END //

DELIMITER ;

-- Execution de la procedure
CALL effectuer_retour(
    '9782070409228',
    'sara.lab4@example.com'
);

-- Verification
SELECT * FROM emprunt;
SELECT * FROM ouvrage;
