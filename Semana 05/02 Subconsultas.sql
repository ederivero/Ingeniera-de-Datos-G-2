

-- Que libros cuestan mas que el promedio > Calcula el promedio > Filtra los productos
SELECT * FROM libros WHERE precio > (
	SELECT AVG(precio)  FROM libros ) ;


-- Tipos de sub consultas
-- Tipo Escalar: Devuelve una fila y una columa se usa para el WHERE o SELECT y en operadores de comparacion (<, <=, >, >=, =)
SELECT * FROM libros WHERE precio > (
	SELECT AVG(precio)  FROM libros ) ;

-- Tipo De Lista: Varias filas pero una columna, se usa en el WHERE pero si el operados es un IN
SELECT * FROM socios WHERE socio_id IN
(SELECT DISTINCT s.referido_por  FROM socios s )

-- Tipo de Tabla: Variabas filas y varias columnas se usa en el FROM
SELECT r.nombre FROM (SELECT * FROM socios s ) AS r


-- Otra forma de utilizar una sub consulta es el uso de EXISTS y NOT EXISTS
-- EXISTS devuelve verdadero si la subconsulta devuelve al menos 1 fila. No importa el contenido por eso casi siempre se usa 
-- SELECT 1

-- Todos los prestamos que tienen socio
SELECT * FROM prestamos p WHERE EXISTS
(SELECT 1 FROM socios AS s WHERE s.socio_id = p.socio_id );

-- Todos los prestamos que no tienen socio
SELECT * FROM prestamos p WHERE NOT EXISTS
(SELECT 1 FROM socios AS s WHERE s.socio_id = p.socio_id );

-- No siempre es bueno hacer el uso de inner join cuando solamente queremos ver si existe o no el registro en la otra tabla
SELECT * FROM prestamos p INNER JOIN socios AS s ON s.socio_id = p.socio_id;




