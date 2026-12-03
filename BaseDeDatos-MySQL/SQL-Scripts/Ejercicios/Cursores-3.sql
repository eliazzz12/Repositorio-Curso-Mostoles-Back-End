/*
Escribe un procedimiento llamado crear_lista_emails_alumnos que devuelva la lista de
emails de la tabla alumnos separados por un punto y coma.
Ejemplo: juan@iescelia.org;maria@iescelia.org;pepe@iescelia.org;lucia@iescelia.org
*/

USE cursores;

DROP PROCEDURE IF EXISTS crear_lista_emails_alumnos;
DELIMITER $$
CREATE PROCEDURE crear_lista_emails_alumnos(OUT lista TEXT)
BEGIN
	DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE email_ VARCHAR(50);
    DECLARE c CURSOR FOR SELECT email FROM alumnos WHERE email IS NOT NULL;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    SET lista = "";
    
	OPEN c;
    
	REPEAT
		FETCH c INTO email_;
		
		IF NOT done THEN
			SET lista = CONCAT(lista, ";", email_);
		END IF;
	UNTIL done
    END REPEAT;
    
    SET lista = SUBSTRING(lista, 2);

    CLOSE c;
END$$
DELIMITER ;


CALL crear_lista_emails_alumnos(@lista_emails);
SELECT @lista_emails;