use world;

/* Recuperar el país y la población del país que tiene más habitantes, con subconsulta */
SELECT
	Name, Population
FROM 
	country
WHERE
	Population = (SELECT MAX(Population) FROM country)
;

-- Ej 1 19 Nov
SELECT
	ci.Name, co.Name
FROM 
	city ci
INNER JOIN
	country co
ON
	ci.CountryCode = co.Code
WHERE
	ci.Population = (SELECT MAX(population) FROM city)
;


use jardineria;

/*Queremos conocer el nombre del producto mas caro*/
SELECT
	nombre
FROM
	producto
WHERE
	precio_venta = (
		SELECT
			MAX(precio_venta)
		FROM
			producto)
;


use tienda;
/* Subconsulta en la clausula HAVING

Recuperar un listado con todos los nombres de los fabricantes que tienen el mismo número de productos que el fabricante ASUS
*/
SELECT 
	f.nombre 
FROM 
	fabricante f
		JOIN
	producto p
		ON
			f.id = p.id_fabricante
		AND
			f.nombre != 'Asus'
GROUP BY p.id_fabricante
HAVING
	COUNT(*) = (
		SELECT COUNT(*) FROM producto WHERE id_fabricante = (
			SELECT id FROM fabricante WHERE nombre = 'Asus'));


/* Subconsulta en la clausula FROM 

Recuperar el listado de todos los productos que tienen un precio mayor o igual al precio promedio de su mismo fabricante
*/
SELECT nombre, precio, id_fabricante
FROM producto NATURAL JOIN (SELECT AVG(precio) AS promedio, id_fabricante FROM producto GROUP BY id_fabricante) AS promedios
WHERE precio >= promedios.promedio; 

/*Recuperar todos los productos que tienen un precio mayor o igual al producto pas caro del fabricante Asus*/
SELECT nombre, precio FROM producto WHERE precio >= (
	SELECT MAX(precio) FROM producto WHERE id_fabricante = (
			SELECT id FROM fabricante WHERE nombre = 'Asus'));

-- Recuperar el nombre de los fabricantes que tienen productos asociados
SELECT nombre FROM fabricante WHERE id = ANY (SELECT DISTINCT id_fabricante FROM producto);

-- Recuperar clientes que no han realizado ningún pedido
USE jardineria;
SELECT nombre_cliente FROM cliente WHERE codigo_cliente NOT IN (SELECT DISTINCT codigo_cliente FROM pedido);


-- Recuperar los clientes con sus pedidos y el nombre del representante de ventas del cliente
SELECT cliente.nombre_cliente 
FROM 
	cliente 
		NATURAL JOIN 
    pedido 
		JOIN 
	empleado 
    ON cliente.codigo_empleado_rep_ventas = empleado.codigo_empleado;
    
-- clientes que no han realizado ningún pedido
SELECT nombre_cliente FROM cliente WHERE NOT EXISTS (SELECT codigo_cliente FROM pedido WHERE cliente.codigo_cliente = pedido.codigo_cliente);


/*Listado de los productos que tienen un precio mayor o igual a la media de todos los productos de ese mismo fabricante*/
use tienda;
SELECT nombre, precio, id_fabricante
FROM producto prod WHERE EXISTS (
	SELECT * FROM producto WHERE prod.precio>= (
		SELECT AVG(precio) FROM producto p WHERE p.id_fabricante = prod.id_fabricante)
);


/*
 * Otro ejemplo de EXISTS
 * 
 * bbdd ejemplo_exists
 * 
 * Que tipo de tienda está presente en una o más ciudades
 * */
use ejemplo_exists;
table cities_stores ;
SELECT store_type FROM stores WHERE EXISTS
	(SELECT * FROM cities_stores WHERE cities_stores.store_type = stores.store_type)
;

