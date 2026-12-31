
USE bibliotheque;

DROP PROCEDURE IF EXISTS effectuer_emprunt;

DELIMITER //

CREATE PROCEDURE effectuer_emprunt(
    IN p_isbn CHAR(13),
    IN p_email VARCHAR(150)
)
BEGIN
    DECLARE v_ouvrage_id INT;
    DECLARE v_abonne_id INT;
    DECLARE v_disponible BOOLEAN;
    DECLARE v_nb_emprunts INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Verification de l'ouvrage
    SELECT COUNT(*) INTO v_nb_emprunts
    FROM ouvrage
    WHERE isbn = p_isbn;

    IF v_nb_emprunts = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ouvrage inexistant';
    END IF;

    SELECT id, disponible
    INTO v_ouvrage_id, v_disponible
    FROM ouvrage
    WHERE isbn = p_isbn
    FOR UPDATE;

    IF v_disponible = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ouvrage non disponible';
    END IF;

    -- Verification de l'abonne
    SELECT COUNT(*) INTO v_nb_emprunts
    FROM abonne
    WHERE email = p_email;

    IF v_nb_emprunts = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Abonne inexistant';
    END IF;

    SELECT id INTO v_abonne_id
    FROM abonne
    WHERE email = p_email;

    -- Verification de la limite des emprunts
    SELECT COUNT(*) INTO v_nb_emprunts
    FROM emprunt
    WHERE abonne_id = v_abonne_id
    AND date_fin IS NULL;

    IF v_nb_emprunts >= 5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Limite de 5 emprunts atteinte';
    END IF;

    -- Mise a jour de la disponibilite
    UPDATE ouvrage
    SET disponible = FALSE
    WHERE id = v_ouvrage_id;

    -- Enregistrement de l'emprunt
    INSERT INTO emprunt (
        abonne_id,
        ouvrage_id,
        date_debut,
        date_fin
    )
    VALUES (
        v_abonne_id,
        v_ouvrage_id,
        CURDATE(),
        NULL
    );

    COMMIT;

END //

DELIMITER ;

-- Execution de la procedure
CALL effectuer_emprunt(
    '9782070409228',
    'sara.lab4@example.com'
);

-- Verification
SELECT * FROM emprunt;
SELECT * FROM ouvrage;
