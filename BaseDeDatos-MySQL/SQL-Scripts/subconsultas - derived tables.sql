
CREATE TEMPORARY TABLE t1 (s1 INT NOT NULL, s2 CHAT(5) NOT NULL, s3 FLOAT NOT NULL);

INSERT INTO t1 VALUES (1, '2', 3.0) (2, '3', 4.0);

table t1;

-- Creación a partir de la tabla temporal t1

SELECT s1, s2, s3 FROM (SELECT s1, s2, s3 FROM t1) AS dt;

-- Con alias
SELECT sb1, sb2, sb23 
FROM (SELECT s1 sb1, s2 sb2, s3 sb3 FROM t1) AS dt
WHERE sb1 > 1;

-- Los campos de la tabla derivada entre parentesis
SELEC Tsb1, sb2, sb3
FROM (SELECT * FROM t1) AS dt(sb1, sb2, sb3);

/*Preparando las condiciones para utilizar una tabla derivada en un tipo de consulta 
 * que no se puede efectuar sin la tabla derivada, o una tabla temporal
 * 
 * Creamos una tabla temporal con registros repetidos*/
CREATE TEMPORARY TABLE t2 (columna1 INT NOT NULL);

INSERT INTO t2 VALUES (2), (2), (2), (4), (4), (5), (5), (5);

TABLE t2;

SELECT AVG(dt.sumatoria_por_columna1) `Promedio de las Sumas Parciales`
FROM (SELECT SUM(columna1) sumatoria_por_columna1 FROM t2 GROUP BY columna1) dt;

