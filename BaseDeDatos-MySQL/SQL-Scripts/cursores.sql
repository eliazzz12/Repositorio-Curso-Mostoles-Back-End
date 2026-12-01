DROP DATABASE IF EXISTS test_cursores;
CREATE DATABASE test_cursores;
USE test_cursores;

CREATE TABLE t1 (
	id INT UNSIGNED PRIMARY KEY,
    data VARCHAR(16)
);

CREATE TABLE t2 (
	i INT UNSIGNED 
);

CREATE TABLE t3 (
	data VARCHAR(16),
    i INT UNSIGNED
);

INSERT INTO t1 VALUES (1, 'A'), (2, 'B');
INSERT INTO t2 VALUES (10), (20);
/* LOOP
DROP PROCEDURE IF EXISTS cursordemo1;
DELIMITER $$
CREATE PROCEDURE cursordemo1()
BEGIN
	DECLARE done BOOLEAN DEFAULT FALSE;
	DECLARE a CHAR(16);
    DECLARE b, c INT;
    DECLARE cur1 CURSOR FOR 
		SELECT id, data FROM test_cursores.t1;
	DECLARE cur2 CURSOR FOR 
		SELECT i FROM test_cursores.t2;
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN cur1;
    OPEN cur2;
    
    read_loop : LOOP
		FETCH cur1 INTO b, a;
        FETCH cur2 INTO c;
        
        IF done THEN
			LEAVE read_loop;
		END IF;
        
        INSERT INTO test_cursores.t3 VALUES (a,b);

    END LOOP read_loop;
    
    CLOSE cur1;
    CLOSE cur2;
END $$
DELIMITER ;

CALL cursordemo1();
SELECT * FROM test_cursores.t3;
*/

/* WHILE
DROP PROCEDURE IF EXISTS cursordemo2;
DELIMITER $$
CREATE PROCEDURE cursordemo2()
BEGIN
	DECLARE done BOOLEAN DEFAULT FALSE;
	DECLARE a CHAR(16);
    DECLARE b, c INT;
    DECLARE cur1 CURSOR FOR 
		SELECT id, data FROM test_cursores.t1;
	DECLARE cur2 CURSOR FOR 
		SELECT i FROM test_cursores.t2;
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN cur1;
    OPEN cur2;
    
    WHILE NOT done DO
		FETCH cur1 INTO b, a;
        FETCH cur2 INTO c;
        IF NOT done THEN       
			INSERT INTO test_cursores.t3 VALUES (a,b);
		END IF;
    END WHILE;
    
    CLOSE cur1;
    CLOSE cur2;
END $$
DELIMITER ;

CALL cursordemo2();
SELECT * FROM test_cursores.t3;

*/

/* REPEAT
DROP PROCEDURE IF EXISTS cursordemo3;
DELIMITER $$
CREATE PROCEDURE cursordemo3()
BEGIN
	DECLARE done BOOLEAN DEFAULT FALSE;
	DECLARE a CHAR(16);
    DECLARE b, c INT;
    DECLARE cur1 CURSOR FOR 
		SELECT id, data FROM test_cursores.t1;
	DECLARE cur2 CURSOR FOR 
		SELECT i FROM test_cursores.t2;
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN cur1;
    OPEN cur2;
    
    REPEAT
		FETCH cur1 INTO b, a;
        FETCH cur2 INTO c;
               
		IF NOT done THEN       
			INSERT INTO test_cursores.t3 VALUES (a,b);
		END IF;
	UNTIL done
    END REPEAT;
    
    CLOSE cur1;
    CLOSE cur2;
END $$
DELIMITER ;

CALL cursordemo3();
SELECT * FROM test_cursores.t3;
*/

