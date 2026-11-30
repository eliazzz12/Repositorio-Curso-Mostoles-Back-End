/* 
EJERCICIO # 1 del Viernes 27 de Noviembre.

Crear una funcion que reciba como parametro un fecha y le extraiga el dia de la semana
y muestre un mensaje en dependencia del dia de la semana en cuestion, es decir, muy 
similar al SP case_example
*/
DROP FUNCTION IF EXISTS mensajeFecha;
DELIMITER $$
CREATE FUNCTION `mensajeFecha` (fecha DATE)
RETURNS VARCHAR(50) NO SQL
BEGIN
	DECLARE old_lc_time_names VARCHAR(10);
	DECLARE mensaje VARCHAR(50);
    DECLARE dia VARCHAR(20);
    
	SET old_lc_time_names = @@lc_time_names;
	SET @@lc_time_names = en_GB;
    SET dia = DAYNAME(fecha);
    
    CASE dia
		WHEN "Monday"
			THEN SET mensaje = "El día es lunes";
		WHEN "Tuesday"
			THEN SET mensaje = "El día es martes";
		WHEN "Wednesday"
			THEN SET mensaje = "El día es miercoles";
		WHEN "Thursday"
			THEN SET mensaje = "El día es jueves";
		WHEN "Friday"
			THEN SET mensaje = "El día es viernes!";
		WHEN "Saturday"
			THEN SET mensaje = "El día es sabadito";
		WHEN "Sunday"
			THEN SET mensaje = "El día es domingo";
		ELSE SET mensaje = "Dia desconocido";
	END CASE;
    
    SET @@lc_time_names = old_lc_time_names;

RETURN mensaje;
END $$
DELIMITER ;

SELECT mensajeFecha(DATE('2026-11-28'));


/* Bucles
	1.LOOP
    2.REPEAT
    3.WHILE
    */
use tienda;
DROP PROCEDURE `doiterate`;
DELIMITER $$
CREATE PROCEDURE `doiterate` (p1 INT)
BEGIN
	myloop: LOOP
		SET p1 = p1 + 1;
        if p1 < 10 THEN
			ITERATE myloop;
		END IF;
        LEAVE myloop;
	END LOOP myloop;
    SET @sum = p1;
END $$
DELIMITER ;

CALL `doiterate`(2);
SELECT @sum;

/*
Otro ejemplo de LOOP

Crear un SP que incremente el valor de un contador hasta un valor recibido por parametro
La suma acumulada será un parametro de salida del SP*/
DROP PROCEDURE IF EXISTS `sumLimit`;
DELIMITER $$
CREATE PROCEDURE `sumLimit` (IN limit_ INT, INOUT suma_ INT)
BEGIN
	DECLARE counter INT DEFAULT 0;
	myloop: LOOP
		SET counter = counter + 1;
        if counter >= limit_ THEN
			LEAVE myloop;
		END IF;
	END LOOP myloop;
    SET suma_ = counter;
END $$
DELIMITER ;

SET @tope = 30;
CALL `sumLimit`(@tope, @suma);
SELECT @suma;

/*
REPEAT

*/
DROP PROCEDURE IF EXISTS `sumLimitRepeat`;
DELIMITER $$
CREATE PROCEDURE `sumLimitRepeat` (IN limit_ INT, INOUT suma_ INT)
BEGIN
	DECLARE counter INT DEFAULT 0;
	REPEAT
		SET counter = counter + 1;
	UNTIL counter = limit_
    END REPEAT;

    SET suma_ = counter;
END $$
DELIMITER ;

SET @tope = 35;
CALL `sumLimitRepeat`(@tope, @suma);
SELECT @suma;

-- WHILE
DROP PROCEDURE IF EXISTS `sumLimitWhile`;
DELIMITER $$
CREATE PROCEDURE `sumLimitWhile` (IN limit_ INT, INOUT suma_ INT)
BEGIN
	DECLARE counter INT DEFAULT 0;
	WHILE counter < limit_ DO
		SET counter = counter + 1;
    END WHILE;

    SET suma_ = counter;
END $$
DELIMITER ;

SET @tope = 15;
CALL `sumLimitWhile`(@tope, @suma);
SELECT @suma;
