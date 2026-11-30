/*
	¿Qué son los objetos almacenados?
    Cada vez que se va a ejecutar una consulta entre en acción un componente del RDBMS denominado Analizador/Optimizador 
    de consultas, que estudia el plan de ejecución de la consulta, es decir, lo que tiene que hacer para devolver lo 
    que se pide.
    
    Contienen el plan de ejecución ya compilado.
    
    Tipos de objetos almacenados
    1. Funciones
    2. Procedimientos Almacenados
    3. Triggers
    
    Las funciones aceptan entre 0-n argumentos y devuelven un valor.
    Los procedimientos aceptan y devuelven entre 0 y n valores.
*/

-- Procedimiento almacenado
/*Listar los productos de una gama concreta*/
USE jardineria;
DROP PROCEDURE IF EXISTS LISTAR_PRODUCTOS;

DELIMITER $$
CREATE PROCEDURE LISTAR_PRODUCTOS(IN gama_in VARCHAR(50)) 
BEGIN
	SELECT * FROM producto WHERE gama = gama_in;
END $$
DELIMITER ;

SET @gamaProducto = "Frutales";
CALL LISTAR_PRODUCTOS(@gamaProducto);


/*
	Crear un procedimiento para contar los productos de una gama concreta y devolver el resultado
*/
DROP PROCEDURE IF EXISTS CONTAR_PRODUCTOS;

DELIMITER $$
CREATE PROCEDURE CONTAR_PRODUCTOS(IN gama_in VARCHAR(50), OUT total INT)
BEGIN
	SELECT COUNT(*) FROM producto WHERE gama = gama_in
		INTO total;
END$$
DELIMITER ;

CALL CONTAR_PRODUCTOS(@gamaProducto, @total);
SELECT @total;

/*
	Parametros de los procedimientos almacenados
    
     1. Entrada (IN)
     2. Salida (OUT)
     3. Entrada y Salida (INOUT)
*/


-- Creación de nuestra primera función
-- Funcion que devuelve el total de productos de una gama que se recibe como parametro
DROP FUNCTION ContarProductos;
DELIMITER $$
CREATE FUNCTION `ContarProductos` (gama_in VARCHAR(50))
RETURNS INTEGER DETERMINISTIC
BEGIN
	DECLARE total INT UNSIGNED;
	SELECT COUNT(*) FROM producto WHERE gama = gama_in
		INTO total;

RETURN total;
END $$
DELIMITER ;

SELECT ContarProductos("Frutales");