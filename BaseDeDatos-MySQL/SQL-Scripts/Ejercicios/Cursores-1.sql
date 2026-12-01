/*
Escribe las sentencias SQL necesarias para crear una base de datos llamada cursores, una
tabla llamada alumnos y 4 sentencias de inserción para inicializar la tabla. La tabla alumnos
está formada por las siguientes columnas:
● id (entero sin signo y clave primaria)
● nombre (cadena de caracteres)
● apellido1 (cadena de caracteres)
● apellido2 (cadena de caracteres
● fecha_nacimiento (fecha)
Una vez creada la tabla se decide añadir una nueva columna a la tabla llamada edad que
será un valor calculado a partir de la columna fecha_nacimiento. Escriba la sentencia SQL
necesaria para modificar la tabla y añadir la nueva columna.
Escriba una función llamada calcular_edad que reciba una fecha y devuelva el número de
años que han pasado desde la fecha actual hasta la fecha pasada como parámetro:
Función: calcular_edad
Entrada: Fecha
Salida: Número de años (entero)
Ahora escriba un procedimiento que permita calcular la edad de todos los alumnmos que ya
existen en la tabla. Para esto será necesario crear un procedimiento llamado
actualizar_columna_edad que calcule la edad de cada alumno y actualice la tabla. Este
procedimiento hará uso de la función calcular_edad que hemos creado en el paso anterior.*/
DROP SCHEMA IF EXISTS cursores;
CREATE SCHEMA cursores;
USE cursores;
CREATE TABLE alumnos (
	id INT UNSIGNED PRIMARY KEY,
    nombre VARCHAR(20),
    apellido1 VARCHAR(20),
    apellido2 VARCHAR(20),
    fecha_nacimiento DATE
);
INSERT INTO alumnos (id, nombre, apellido1, apellido2, fecha_nacimiento) VALUES 
	(1, "Elias", "Martin", "Gonzalez", '1996-07-07'),
	(2, "Lucia", "Gomez", "Perez", '2000-01-01'),
	(3, "Mario", "Muñoz", "Medina", '2016-12-01'),
	(4, "Penelope", "Van Pell", NULL, '1980-04-05');

ALTER TABLE alumnos ADD COLUMN edad INT UNSIGNED;

DELIMITER $$
CREATE FUNCTION calcular_edad(fecha_nacimiento DATE)
RETURNS INT NO SQL
BEGIN
	DECLARE edad INT;
    
    SET edad = TRUNCATE((DATEDIFF(CURRENT_DATE(), fecha_nacimiento)) / 365 , 0);
    
    RETURN edad;
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE actualizar_columna_edad()
BEGIN
	DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE id_ INT UNSIGNED;
    DECLARE birth_date DATE;
	DECLARE c CURSOR FOR SELECT id, fecha_nacimiento FROM alumnos;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN c;
    
	REPEAT
		FETCH c INTO id_, birth_date;
		
		IF NOT done THEN    
			SELECT id_, birth_date, calcular_edad(birth_date);
			UPDATE alumnos SET edad = calcular_edad(birth_date) WHERE id = id_;
		END IF;
	UNTIL done
    END REPEAT;
    
    CLOSE c;
END $$
DELIMITER ;


CALL actualizar_columna_edad();
TABLE alumnos;