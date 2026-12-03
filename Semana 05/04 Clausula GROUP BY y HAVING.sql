-- Funcion de Agregacion que sirve para poder hacer operaciones en las consultas SQL
-- COUNT(col) CONTABILIZAR los valores que no sean NULOS, si se pone * contara todo el registro en si
-- SUM(col) SOLO ACEPTA Columnas numericas porque realiza la sumatoria de los contenidos
-- AVG(col) SOLO ACEPTA columnas numericas para que realice el promedio de los valores
-- SUM, AVG, MAX, MIN, COUNT ignoran los NULL
-- https://www.postgresql.org/docs/9.5/functions-aggregate.html
-- https://www.postgresql.org/docs/8.1/functions-math.html
SELECT 	COUNT(*) AS filas , 
		COUNT(nota_final) AS filas_con_nota,
		COUNT(DISTINCT id_estudiante) AS estudiantes,
		COUNT(DISTINCT id_curso ) AS cursos,
		SUM(precio_pagado) AS total,
		ROUND(AVG(precio_pagado), 2) AS promedio_pagado,
		AVG(precio_pagado) AS promedio_pagado_sin_redondeo,
		MIN(precio_pagado) AS minimo_pagado,
		MAX(precio_pagado) AS maximo_pagado
FROM matriculas;

-- Si al usar una funcion de agregacion tambien usaremos una columna nos vemos en la obligacion de agrupar
-- para que la funcion de agregacion funcione en grupos
SELECT m.id_curso, COUNT(*) 
FROM matriculas AS m
GROUP BY m.id_curso ;

-- Cantidad de Matriculas que tengo por ciudad 
-- Piura 		500
-- Cajamarca 	400
-- Lima 		100
SELECT e.ciudad , COUNT(*) 
FROM matriculas AS m INNER JOIN estudiantes AS e ON m.id_estudiante = e.id_estudiante
GROUP BY e.ciudad 

-- Si queremos limitar la informacion a un determinado numero de registros > LIMIT 
-- Si queremos hacer paginacion y saltarnos los n primeros registros > OFFSET
SELECT e.ciudad , COUNT(*) AS cantidad_matriculados
FROM matriculas AS m INNER JOIN estudiantes AS e ON m.id_estudiante = e.id_estudiante
GROUP BY e.ciudad 
ORDER BY cantidad_matriculados DESC
LIMIT 1 -- Obtienes los n registros
OFFSET 0 -- Saltas los n primeros registros


-- Cantidad de Matriculas que tengo por ciudad y cuanto eh recaudado por cada ciudad
SELECT e.ciudad , COUNT(*) AS cantidad_matriculados, SUM(m.precio_pagado) AS ingresos
FROM matriculas AS m INNER JOIN estudiantes AS e ON m.id_estudiante = e.id_estudiante
GROUP BY e.ciudad 

-- REGLA DE ORO: Toda columna del SELECT que no es una funcion de agregacion VA SIEMPRE en el group by

-- Total de cursos dictados por nombre de categoria y nivel de categoria
-- Retornar 20 filas 
-- Datos Avanzados  3 15
-- Datos Basicos 	1 5 

SELECT cat.nombre , c.nivel, COUNT(*)
FROM cursos AS c 
	INNER JOIN categorias AS cat ON c.id_categoria = cat.id_categoria 
	INNER JOIN matriculas AS m ON m.id_curso = c.id_curso   
GROUP BY cat.nombre , c.nivel 


-- En el WHERE solo van filas normales (fecha, nombre, etc)
-- Si se quiere filtrar por funciones de agregacion se debe usar el HAVING 
SELECT e.ciudad , COUNT(*) AS matriculas
FROM matriculas AS m
INNER JOIN estudiantes AS e ON e.id_estudiante = m.id_estudiante 
WHERE e.ciudad  = 'Arequipa'
GROUP BY e.ciudad
HAVING COUNT(*) > 100 
















