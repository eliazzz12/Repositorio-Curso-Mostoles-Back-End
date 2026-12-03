/*
Transacciones en SP - Ejercicio # 1
Crea una base de datos llamada cine que contenga dos tablas con las siguientes columnas.
Tabla cuentas:
	● id_cuenta: entero sin signo (clave primaria).
	● saldo: real sin signo.
	Tabla entradas:
	● id_butaca: entero sin signo (clave primaria).
	● nif: cadena de 9 caracteres.
Una vez creada la base de datos y las tablas deberá crear un procedimiento llamado
comprar_entrada con las siguientes características.
El procedimiento recibe 3 parámetros de entrada (nif, id_cuenta, id_butaca) y devolverá
como salida un parámetro llamado error que tendrá un valor igual a 0 si la compra de la
entrada se ha podido realizar con éxito y un valor igual a 1 en caso contrario.
El procedimiento de compra realiza los siguientes pasos:
	1. Inicia una transacción.
	2. Actualiza la columna saldo de la tabla cuentas cobrando 5 euros a la cuenta con el
	id_cuenta adecuado.
	3. Inserta una fila en la tabla entradas indicando la butaca (id_butaca) que acaba
	de comprar el usuario (nif).
	4. Comprueba si ha ocurrido algún error en las operaciones anteriores. Si no ocurre
	ningún error entonces aplica un COMMIT a la transacción y si ha ocurrido algún
	error aplica un ROLLBACK.
Deberá manejar los siguientes errores que puedan ocurrir durante el proceso.
ERROR 1264 (Out of range value)
ERROR 1062 (Duplicate entry for PRIMARY KEY)
Preguntas:
	1. ¿Qué ocurre cuando intentamos comprar una entrada y le pasamos como parámetro
	un número de cuenta que no existe en la tabla cuentas?
	2. ¿Ocurre algún error o podemos comprar la entrada?
En caso de que exista algún error, ¿cómo podríamos resolverlo?.
*/
DROP SCHEMA IF EXISTS cine;
CREATE SCHEMA cine;
USE cine;

CREATE TABLE cuentas(
	id_cuenta INT UNSIGNED PRIMARY KEY,
    saldo REAL UNSIGNED
);
CREATE TABLE entradas(
	id_butaca INT UNSIGNED PRIMARY KEY,
    nif VARCHAR(9)
);

INSERT INTO cuentas VALUES (1, 100.00);
INSERT INTO cuentas VALUES (2, 3.00);
INSERT INTO cuentas VALUES (3, 50.00);
INSERT INTO cuentas VALUES (4, 1000.00);


DELIMITER $$
CREATE PROCEDURE comprar_entrada(IN nif VARCHAR(9), IN id_cuenta INT UNSIGNED, IN id_butaca INT UNSIGNED, OUT error INT)
BEGIN
    DECLARE precio REAL DEFAULT 5.00;
    DECLARE pagada BOOLEAN DEFAULT FALSE;
    DECLARE EXIT HANDLER FOR 1264 
		BEGIN 
			ROLLBACK;
            SET error = 1;
        END;
	DECLARE EXIT HANDLER FOR 1062 
		BEGIN 
			ROLLBACK;
			SET error = 1;
        END;
    
    SET error = 0;
    START TRANSACTION;
    
    UPDATE cuentas SET saldo = saldo - precio WHERE cuentas.id_cuenta = id_cuenta;
    
    IF (ROW_COUNT()=1) THEN
		SET pagada = TRUE;
    END IF;
    
    INSERT INTO entradas (id_butaca, nif) VALUES (id_butaca, nif);
    
    IF NOT pagada THEN
		ROLLBACK;
        SET error = 1;
	ELSE
		COMMIT;
    END IF;
	
END $$
DELIMITER ;

CALL comprar_entrada("123123123", 1, 1, @error);
SELECT @error AS 'Resultado compra 1';

CALL comprar_entrada("444555666", 1, 1, @error);
SELECT @error AS 'Resultado compra 2. Butaca duplicada';

CALL comprar_entrada("111222333", 2, 2, @error);
SELECT @error AS 'Resultado compra 3. Saldo insuficiente';

table entradas;
table cuentas;