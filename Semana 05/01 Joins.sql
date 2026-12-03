CREATE TABLE socios (
	socio_id 		SERIAL PRIMARY KEY,
	nombre			VARCHAR(50) NOT NULL,
	ciudad 			VARCHAR(50),
	-- Es una manera de hacer la relacion recursiva entre si misma
	-- Esta relaciones a si mismo se usa para la obtencion de informacion de otro registro en la misma tabla
	referido_por	INT REFERENCES socios(socio_id)
);

CREATE TABLE autores (
	autor_id		SERIAL PRIMARY KEY,
	nombre			VARCHAR(50) NOT NULL,
	nacionalidad	VARCHAR(50)
);

CREATE TABLE libros (
	libro_id		SERIAL PRIMARY KEY,
	titulo 			VARCHAR(100) NOT NULL,
	anio			INT,
	precio			NUMERIC(10,2) NOT NULL,
	autor_id		INT REFERENCES autores(autor_id)
);

CREATE TABLE prestamos (
	prestamo_id		SERIAL PRIMARY KEY,
	socio_id		INT,
	fecha_prestamo	DATE NOT NULL,
	CONSTRAINT fk_socio_id FOREIGN KEY (socio_id) REFERENCES socios(socio_id)
);


CREATE TABLE detalle_prestamo (
	detalle_id 		SERIAL PRIMARY KEY,
	prestamo_id 	INT NOT NULL REFERENCES prestamos(prestamo_id),
	libro_id 		INT NOT NULL,
	ejemplares		INT NOT NULL,
	FOREIGN KEY (libro_id) REFERENCES libros(libro_id),
	UNIQUE (prestamo_id, libro_id)
);




INSERT INTO socios ( nombre, ciudad, referido_por) VALUES
('Ana',    'Arequipa', NULL),
('Luis',   'Lima',     1),
('Rosa',   'Cusco',    1),
('Carlos', 'Arequipa', 2);

INSERT INTO autores ( nombre, nacionalidad) VALUES
('Gabriel García Márquez', 'Colombiana'),
('Mario Vargas Llosa',     'Peruana'),
('Julio Cortázar',         'Argentina'),
('Ricardo Palma',          'Peruana'),
('Jorge Luis Borges',      'Argentina');

INSERT INTO libros (titulo, anio, precio, autor_id) VALUES
('Cien años de soledad',        1967, 45.00, 1),
('La ciudad y los perros',      1963, 38.00, 2),
('Rayuela',                     1963, 42.00, 3),
('Conversación en La Catedral', 1969, 50.00, 2),
('Ficciones',                   1944, 30.00, 5);

INSERT INTO prestamos (socio_id, fecha_prestamo) VALUES
(1,    '2026-01-10'),
(1,    '2026-02-15'),
(2,    '2026-02-20'),
(3,    '2026-03-05'),
(NULL, '2026-03-07');

INSERT INTO detalle_prestamo (prestamo_id, libro_id, ejemplares) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 1),
(4, 1, 1),
(4, 2, 1);


-- INNER JOIN 
-- Devuelve solo las filas que tengan coincidencia en ambas tablas
-- Carlos no tiene prestamos
-- El prestamo #5 no tiene socio, se podria decir que el prestamo fue para la sala
SELECT * 
FROM socios AS s INNER JOIN prestamos AS p ON p.socio_id = s.socio_id ;


-- LEFT JOIN
-- Devuelve todas las filas de la tabla izq y agrega NULL si no hay coincidencia con la tabla derecha
SELECT * 
FROM socios AS s LEFT JOIN prestamos AS p ON p.socio_id = s.socio_id ;

-- RIGHT JOIN
-- Devuelve todas las filas de la tabla der y agrega NULL si no hay coincidencia con la tabla izq
SELECT * 
FROM socios AS s RIGHT JOIN prestamos AS p ON p.socio_id = s.socio_id ;

-- FULL OUTER JOIN
SELECT * 
FROM socios AS s FULL OUTER JOIN prestamos AS p ON p.socio_id = s.socio_id ;


-- Hay algunos joins que se usan en base a los requerimientos 
-- CROSS JOIN
-- Genera un producto cartesiano
-- 1 - 3
--   x
-- 2 - 4 
-- Combina cada fila de la tabla izquierda con cada fila de la tabla derecha. NO USA CONDICION ON
SELECT *
FROM socios AS s CROSS JOIN libros AS l;
-- Al final la resultante siempre sera la multiplicacion de la cantidad de registros de la tabla A por la B
-- El CROSS JOIN se usa para generar combinaciones. por ejemplo: crear una lista de libros por socio para una campaña navideña
-- La forma implicia 'FROM socios, libros' produce el mismo resultado
SELECT *
FROM socios AS s , libros AS l;


-- SELF JOIN
-- Une una tabla consimo misma pero se debe usar alias distintos para cada copia
SELECT * FROM socios AS s LEFT JOIN socios AS r ON r.socio_id = s.referido_por ;
-- Estamos viendo todos los socios y quienes los refirieron y con el uso de INNER o LEFT o RIGHT podemos obtener escenarios
-- diferentes



-- USING y NATURAL JOIN
-- USING simplifica la condicion. Funciona cuando ambas columnas tienen el mismo nombre
SELECT * 
FROM detalle_prestamo AS dp JOIN libros AS l USING (libro_id);

-- NATURAL JOIN une automaticamente todas las columnas con el mismo nombre. EVITENLO A TODA COSTA porque nos puede dar
-- una mala jugada
SELECT * 
FROM detalle_prestamo AS dp NATURAL JOIN libros AS l ;




-- ANTI JOIN
-- Usa LEFT o RIGHT join con IS NULL para encontrar filas sin relacion
SELECT * 
FROM socios AS s LEFT JOIN prestamos AS p ON p.socio_id = s.socio_id 
WHERE p.prestamo_id  IS NULL;



-- Se puede colocar mas condicionales en el ON
SELECT * 
FROM socios AS s LEFT JOIN prestamos AS p ON p.socio_id = s.socio_id AND p.fecha_prestamo >= '2026-02-01';


SELECT * 
FROM socios AS s LEFT JOIN prestamos AS p ON p.socio_id = s.socio_id 
WHERE p.fecha_prestamo >= '2026-02-01';

-- en el WHERE descarta las filas con NULL. El LEFT JOIN se ciomporta como INNER JOIN.
-- En la version en la cual se agregar condicionales en el join el filtro va en el ON y por ende se muestra los registro
-- aun asi esten NULL

-- OUTER APPLY hace una sub consulta con otra tabla y no importa si tienen relacion alguna ya que si logra encontrar alguna 
-- informacion necesaria retornara el registro
-- OUTER APPLY solamente funciona en MSSQL 
--SELECT * 
--FROM socios AS s
--OUTER APPLY (
--	SELECT TOP 1 * FROM prestamos AS p WHERE p.socio_id = s.socio_id
--	ORDER BY p.fecha_prestamo DESC
--) AS u;


-- En Postgresql lamentablemente no existe el OUTER APPLY sino que se genera a raiz de un LEFT JOIN LATERAL porque
-- el left siempre mostrara los registros de la izq y en este caso si existe coincidencia con la derecha (subconsulta)
-- devolvera el registro de la derecha
SELECT * 
FROM socios AS s
LEFT JOIN LATERAL (
	SELECT * FROM prestamos AS p WHERE p.socio_id = s.socio_id
	ORDER BY p.fecha_prestamo DESC
	LIMIT 1
) AS u ON TRUE;



SELECT r.nombre  FROM 
(SELECT socio_id, nombre FROM socios) AS r;



