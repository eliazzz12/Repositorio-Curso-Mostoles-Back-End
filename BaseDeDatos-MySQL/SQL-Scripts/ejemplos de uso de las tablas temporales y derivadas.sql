/*
bbdd empresa

Eliminar los telefonos correspondientes a un empleado concreto
*/
USE empresa;

START TRANSACTION;
DELETE FROM telefonos WHERE id_empleado = 7;

ROLLBACK;

/*
En caso de que las restricciones de la bbdd requieran el uso de PK en las sentencias de modificación de datos se pueden hacer varias cosas
1. Crear una tabla temporal con los ids necesarios
2. Utilizar una tabla derivada

Variante #2 

Utilizando una derived table (tabla derivada)
*/
DELETE telefonos FROM telefonos
	JOIN (SELECT id FROM telefonos) dt
		ON telefonos.id = dt.id
WHERE telefonos.empleado_id = 7;

DROP SCHEMA IF EXISTS pruebas;
create schema pruebas;
use pruebas;
CREATE TEMPORARY TABLE t1 (c1 int not null, c2 int not null, c3 int not null);
CREATE TEMPORARY TABLE t2 (c1 int not null, c2 int not null, c3 int not null);

INSERT INTO t1 VALUES (1,2,3),(2,2,2),(3,3,3);
INSERT INTO t2 VALUES (2,2,2),(3,3,3),(4,4,4),(5,5,5);

SELECT c1, c2, c3 FROM t2 WHERE row(c1,c2,c3) IN (SELECT c1,c2,c3 FROM t1);

/*Creación de tablas temporales a partir de tablas existentes

Por ejemplo de la bd world vamos a usar la tabla country.
*/
use world;

CREATE TEMPORARY TABLE t3 SELECT Code, Name, Continent, Region, SurfaceArea, IndepYear, Population FROM country;
ALTER TABLE t3 ADD CONSTRAINT pk_t3 PRIMARY KEY (Code);
describe t3;
DROP TABLE t6;

/* Ejercicio 1 Martes 24 de Nov
	Crear t4 con Code, Name, Continent, Region, SurfaceArea, IndepYear y Population.
    Hacer que el campo Code sea PK.
    
	Crear una tabla temporal t5 a partir de la tabla countrylanguage
	Crear t6 con los paises de menos de 4 lenguas
    Eliminar de t4 los paises con menos de 4 lenguas oficiales
    
*/
START TRANSACTION;
CREATE TEMPORARY TABLE t4 SELECT Code, Name, Continent, Region, SurfaceArea, IndepYear, Population FROM country;
ALTER TABLE t4 ADD CONSTRAINT pk_t4 PRIMARY KEY (Code);

CREATE TEMPORARY TABLE t5 SELECT * FROM countrylanguage;

-- Con restricciones en WHERE
CREATE TEMPORARY TABLE t6
SELECT DISTINCT Code
FROM t4
WHERE 
	Code NOT IN (
			SELECT CountryCode
			FROM countrylanguage 
			WHERE IsOfficial = TRUE 
			GROUP BY CountryCode
			)
    OR 
		Code NOT IN(SELECT CountryCode FROM countrylanguage)
    OR
		4 > (SELECT COUNT(CountryCode) FROM countrylanguage WHERE t4.Code = countrylanguage.CountryCode AND IsOfficial = TRUE GROUP BY CountryCode)
;

-- Con restricciones por LEFT JOIN
CREATE TEMPORARY TABLE t6 ;
SELECT Code
FROM
	country
	LEFT JOIN
		countrylanguage
    ON Code = CountryCode
    AND IsOfficial = TRUE
GROUP BY Code
HAVING COUNT(language) < 4
;

table t6;
drop table t6;

DELETE FROM t4 WHERE Code IN (SELECT Code FROM t6) LIMIT 1000000;
table t4;
table t5;
SELECT * FROM t4 JOIN t5 ON Code = CountryCode WHERE Code NOT IN (SELECT CountryCode FROM t6);

SELECT * FROM t4 WHERE Code NOT IN (SELECT Code FROM t6);

SELECT * FROM countrylanguage;

SELECT Code FROM country WHERE Code NOT IN(SELECT CountryCode FROM countrylanguage);

-- COMMIT;
-- ROLLBACK;

-- Idiomas oficiales por pais
SELECT CountryCode, COUNT(IsOfficial) AS `Idiomas Oficiales` 
FROM countrylanguage 
WHERE IsOfficial = TRUE 
GROUP BY CountryCode
ORDER BY `Idiomas Oficiales` DESC;

-- Buscando paises sin idioma oficial
SELECT CountryCode 
FROM countrylanguage 
WHERE CountryCode NOT IN (
	SELECT CountryCode
	FROM countrylanguage 
	WHERE IsOfficial = TRUE 
	GROUP BY CountryCode
    )
GROUP BY CountryCode;

(SELECT CountryCode, Language, IsOfficial AS `Idiomas` FROM countrylanguage WHERE CountryCode IN(SELECT Code FROM t4 WHERE Code NOT IN (SELECT CountryCode FROM t6)) ORDER BY CountryCode, IsOfficial);












