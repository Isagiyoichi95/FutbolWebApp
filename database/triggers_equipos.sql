USE football;

DELIMITER $$

-- Control del máximo de equipos al insertar
CREATE TRIGGER comprobar_max_equipos_insert
BEFORE INSERT ON equipo
FOR EACH ROW
BEGIN
    DECLARE v_equipos INT;
    DECLARE v_maximo INT;

    SELECT COUNT(*)
    INTO v_equipos
    FROM equipo
    WHERE LigaID = NEW.LigaID;

    SELECT EquiposMax
    INTO v_maximo
    FROM liga
    WHERE ID = NEW.LigaID;

    IF v_equipos >= v_maximo THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La liga ya ha alcanzado su numero maximo de equipos';
    END IF;
END$$

-- Control del máximo al cambiar un equipo de liga
CREATE TRIGGER comprobar_max_equipos_update
BEFORE UPDATE ON equipo
FOR EACH ROW
BEGIN
    DECLARE v_equipos INT;
    DECLARE v_maximo INT;

    IF NEW.LigaID <> OLD.LigaID THEN

        SELECT COUNT(*)
        INTO v_equipos
        FROM equipo
        WHERE LigaID = NEW.LigaID;

        SELECT EquiposMax
        INTO v_maximo
        FROM liga
        WHERE ID = NEW.LigaID;

        IF v_equipos >= v_maximo THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La liga de destino ya ha alcanzado su numero maximo de equipos';
        END IF;

    END IF;
END$$

DELIMITER ;