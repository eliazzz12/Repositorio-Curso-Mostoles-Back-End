-- Fecha actual
SELECT CURRENT_DATE;

-- Añadir dias a una fecha
SELECT ADDDATE(CURRENT_DATE, 31);

-- El nombre del dia
SELECT DAYNAME(CURRENT_DATE);

/* Cambio de idioma para los nombres de los días de la semana y de los meses*/
SELECT @@lc_time_names;
SET @@lc_time_names = en_US;

/* Utilizando jardineria:
 Recuperar los pedidos que se han efectuado en los últimos 5 dias del mes*/
use jardineria;
-- Comparando con >=
SELECT * FROM pedido WHERE fecha_pedido >= DATE_SUB(LAST_DAY(fecha_pedido), INTERVAL 5 DAY);

-- Utilizando BETWEEN
SELECT * FROM pedido WHERE fecha_pedido BETWEEN DATE_SUB(LAST_DAY(fecha_pedido), INTERVAL 5 DAY) AND LAST_DAY(fecha_pedido);

-- Utilizando la función DATEDIFF()
SELECT * FROM pedido WHERE DATEDIFF(LAST_DAY(fecha_pedido), fecha_pedido) <= 5;

