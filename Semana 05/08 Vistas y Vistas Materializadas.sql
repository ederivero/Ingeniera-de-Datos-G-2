-- Vistas
-- Una vista guarda una consulta con un nombre en la cual se pueden usar varias tablas PERO no guarda
-- datos. Cada vez que se consulta la vista el motor de BD ejecuta la consulta guardada

CREATE VIEW v_resumen_cursos AS
SELECT c.id_curso , 
		c.titulo , 
		ca.nombre AS categoria, 
		i.nombre AS instructor,
		c.nivel,
		c.precio,
		COUNT(m.id_matricula) AS matriculas,
		-- COALESCE pondra un valor si el valor es NULL
		-- en SQLSERVER usamos ISNULL
		COALESCE(SUM(m.precio_pagado), 0) AS ingresos
FROM cursos c 
INNER JOIN categorias ca ON ca.id_categoria = c.id_categoria 
INNER JOIN instructores i ON i.id_instructor  = c.id_instructor 
LEFT JOIN matriculas m  ON m.id_curso = c.id_curso 
GROUP BY c.id_curso , c.titulo , ca.nombre , i.nombre ,c.nivel , c.precio ;


-- Ahora para usar la vista simplemente la llamamos como si fuera una tabla
SELECT * FROM v_resumen_cursos
WHERE precio < 200


-- Vistas Materializadas
-- Una vista materializada guarda el resultado es mas rapida de leer y sus datos no cambian
-- hasta que se actualice

CREATE MATERIALIZED VIEW mv_ingresos_mes AS
SELECT date_trunc('month', m.fecha_matricula)::date AS mes,
		COUNT(*) AS matriculas,
		SUM(m.precio_pagado) AS ingresos
FROM matriculas m 
-- En el group by podemos o bien indicar otra vez la funcion de agregacion que estamos usando
-- o podemos colocar la posicion de la columna en el select
GROUP BY 1;



SELECT * FROM mv_ingresos_mes;
-- Si queremos actualizar la vista materializa entonces 
REFRESH MATERIALIZED VIEW mv_ingresos_mes;


