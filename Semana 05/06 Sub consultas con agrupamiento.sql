-- Las subquery pueden ser utilizadas en:
-- WHERE 	Filtrar con un valor o una lista  
-- SELECT	Agregar una columna calculada debe retornar un solo valor por fila
-- FROM 	Usar el resultado como una tabla puede retornar varias columnas


-- WHERE

SELECT c.titulo , c.precio 
FROM cursos AS c
WHERE c.precio > (
	SELECT AVG(c2.precio)
	FROM cursos AS c2 
	-- En la subquery dentro del WHERE se pueden referenciar columnas de la query principal
	WHERE c2.id_categoria = c.id_categoria 
);


SELECT c.titulo , c.precio 
FROM cursos AS c
WHERE c.id_categoria IN (
	SELECT cat.id_categoria 
	FROM categorias AS cat
	WHERE cat.nombre IN ('Música',
	'Negocios',
	'Idiomas')  
);


-- SELECT

-- Listado de todos los estudiantes con la cantidad de matriculas por cada estudiante
SELECT e.id_estudiante , 
		e.nombre , 
		(SELECT COUNT(*) FROM matriculas AS m WHERE m.id_estudiante = e.id_estudiante) AS matriculas,
		(SELECT MAX(m.fecha_matricula ) FROM matriculas AS m WHERE m.id_estudiante = e.id_estudiante ) AS ultima_matricula
FROM estudiantes AS e 
ORDER BY matriculas DESC


-- FROM siempre se debe colocar un alias
SELECT t.ciudad , COUNT(*) AS estudiantes, ROUND(AVG(t.gasto), 2) AS gasto_promedio 
FROM (
	SELECT e.id_estudiante , e.ciudad , SUM(m.precio_pagado ) AS gasto
	FROM estudiantes AS e
		INNER JOIN matriculas AS m ON m.id_estudiante = e.id_estudiante 
	GROUP BY e.id_estudiante , e.ciudad 
) AS t
GROUP BY ciudad

-- Una de las formas mas comunes donde se puede utilizar la subquery es en las condicionales
SELECT COUNT(*)
FROM estudiantes AS e
WHERE EXISTS (
	-- Solamente interesa que exista o no, no interesa jalar las columnas o datos innecesarios
	SELECT 1 
	FROM matriculas AS m
	INNER JOIN cursos AS c ON c.id_curso = m.id_curso 
	INNER JOIN categorias AS cat ON cat.id_categoria = c.id_categoria
	WHERE m.id_estudiante  = e.id_estudiante AND cat.nombre = 'Datos'
);


-- Sub queries
-- Mostrar los instructores que dictan al menos un curso en nivel Avanzado
SELECT i.id_instructor , i.nombre  
FROM instructores AS i
WHERE i.id_instructor  IN (
	SELECT c.id_instructor  
	FROM cursos AS c
	WHERE c.nivel = 'Avanzado'
);

-- Los cursos sin ninguna matricula en noviembre del 2026
SELECT * 
FROM cursos AS c
WHERE NOT EXISTS (
	SELECT 1 
	FROM matriculas
	WHERE id_curso = c.id_curso 
	AND fecha_matricula BETWEEN '2026-11-01' AND '2026-11-30'
)





