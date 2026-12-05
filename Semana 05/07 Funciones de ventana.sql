SELECT AVG(c.precio) FROM cursos c;

SELECT c.id_categoria, AVG(c.precio) 
FROM cursos c
GROUP BY c.id_categoria ;

-- Cualquier funcion de agregacion y otras funciones se puede usar el OVER() define la ventana
-- Al poner OVER() significa que la ventana es toda la tabla. podemos usar PARTITION BY para crear una
-- ventana por grupo
SELECT c.id_categoria, c.titulo, AVG(c.precio) OVER()
FROM cursos c;


-- Que el OVER() puede ayudar a generar la agrupacion sin la necesidad de hacer un GROUP BY
SELECT c.id_categoria, c.titulo, AVG(c.precio) OVER(PARTITION BY c.id_categoria)
FROM cursos c;
-- Con el OVER() evitamos agrupar los datos y obtener solo el resumen sino que hacemos la agrupacion
-- antes del procesamiento y luego obtenemos la informacion agregando el valor agrupado previamente
-- Una funcion de ventana calcula sobre un grupo de filas y conserva todas las filas.
-- Mientras que el GROUP BY devuelve una fila por grupo, una ventana devuelve la misma cantidad de
-- filas que la tabla


-- Las siguientes funciones de ventana que vamos a ver aceptan aparte del PARTITION BY tbn se puede
-- usar el ORDER BY y esto sirve para poder hacer los calculos siguiendo un orden diferente al orden
-- de la clausula
-- ROW_NUMBER() Asigna numeros distintos a cada registro de la consulta
-- CABE ACLARAR QUE ESTAS FUNCIONES DE VENTANA LOS VALORES SE CALCULAR CUANDO SE REALIZA LA CONSULTA
-- ASI QUE NO SE PUEDE HACER CONDICIONALES DE ESTOS VALORES
-- Si quiero usar la funcion de ventana para poder hacer condiciones tengo que hacerlo en una sub-query
SELECT c.id_curso , c.titulo , c.precio, ROW_NUMBER() OVER(ORDER BY precio DESC) AS orden_precio
FROM cursos c 
ORDER BY c.id_curso  ASC

SELECT * FROM (
SELECT c.id_curso , c.titulo , c.precio, ROW_NUMBER() OVER(ORDER BY precio DESC) AS orden_precio
FROM cursos c 
) AS r
WHERE r.orden_precio  < 3
ORDER BY r.id_curso  ASC


-- RANK() Repite el numero si es que los datos son iguales de ordenamiento o agrupamiento
SELECT c.id_curso , c.titulo , c.precio, RANK() OVER(ORDER BY precio DESC) AS orden_precio
FROM cursos c 
--ORDER BY c.id_curso  ASC

-- DENSE_RANK() Repite el numero y no salta si es que hay dos o mas coincidencias
SELECT c.id_curso , c.titulo , c.precio, DENSE_RANK() OVER(ORDER BY precio DESC) AS orden_precio
FROM cursos c 

SELECT c.id_curso , 
		c.titulo , 
		c.precio, 
		ROW_NUMBER() OVER(ORDER BY precio DESC) AS row_number,
		RANK() OVER(ORDER BY precio DESC) AS rank, 
		DENSE_RANK() OVER(ORDER BY precio DESC) AS dense_rank
FROM cursos c 


-- LAG() LEAD()
-- LAG lee el valor de la fila anterior y LEAD lee el valor de la fila siguiente. OBLIGATORIAMENTE
-- ambas necesitan ORDER BY DENTRO DEL OVER

SELECT t.mes, t.matriculas, t.ingresos,
		LAG(ingresos) OVER (ORDER BY mes ASC) AS ingresos_mes_anterior,
		LEAD(ingresos) OVER (ORDER BY mes ASC) AS ingresos_mes_posterior
FROM 
(
	SELECT date_trunc('month', m.fecha_matricula)::date AS mes, 
		COUNT(*) AS matriculas,
		SUM(m.precio_pagado) AS ingresos 
	FROM matriculas m
	GROUP BY date_trunc('month', m.fecha_matricula)::date 
) AS t













