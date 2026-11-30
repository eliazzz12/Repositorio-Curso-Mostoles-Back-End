-- Ejemplo 1. Continue handler
CREATE SCHEMA TEST;
USE test;
CREATE TABLE t (s1 INT PRIMARY KEY);

DROP PROCEDURE IF EXISTS handlerDemo;

DELIMITER $$
CREATE PROCEDURE handlerDemo()
BEGIN
	DECLARE claveDuplicada CONDITION FOR SQLSTATE '23000';
	DECLARE CONTINUE HANDLER FOR claveDuplicada
		SET @x = 1;
    SET @x = 0;
    INSERT INTO t VALUES(1);
    SET @x = 2;
    INSERT INTO t VALUES (1);
    
END $$
DELIMITER ;

CALL handlerDemo();
SELECT @x;

-- Ejemplo 2. Exit handler
DROP PROCEDURE IF EXISTS handlerDemo2;
TRUNCATE TABLE t;
DELIMITER $$
CREATE PROCEDURE handlerDemo2()
BEGIN
	DECLARE EXIT HANDLER FOR SQLSTATE '23000' SET @x = 1;
    SET @x = 0;
    INSERT INTO t VALUES(1);
    SET @x = 2;
    INSERT INTO t VALUES (1);
    SET @x = 3;
END $$
DELIMITER ;

CALL handlerDemo2();
SELECT @x;

/* Ejercicio 2
Modificar el SP anterior para salir y no hacer absolutamente nada*/
DROP PROCEDURE IF EXISTS handlerDemo3;
TRUNCATE TABLE t;
DELIMITER $$
CREATE PROCEDURE handlerDemo3()
BEGIN
	DECLARE EXIT HANDLER FOR SQLSTATE '23000' BEGIN END;
    SET @x = 0;
    INSERT INTO t VALUES(1);
    SET @x = 2;
    INSERT INTO t VALUES (1);
    SET @x = 3;
END $$
DELIMITER ;

CALL handlerDemo3();
SELECT @x;