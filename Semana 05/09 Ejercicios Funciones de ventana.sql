-- Muestra cada curso con su categoria, precio, promedio de precio de su categoria y la 
-- diferencia entre ambos
-- id_curso, titulo, categoria, precio, promedio_categoria, diferencia
-- AVG() OVER...

SELECT c.id_curso , c.titulo, ca.nombre AS categoria , c.precio  ,
       AVG(c.precio) OVER (PARTITION BY c.id_categoria ) AS promedio_categoria,
       c.precio  - AVG(c.precio) OVER(PARTITION BY c.id_categoria) AS diferencia
FROM cursos c INNER JOIN categorias ca ON c.id_categoria  = ca.id_categoria 


-- Muestra los 3 cursos con mas matriculas de cada categoria e incluye la posicion
-- RANK() OVER(PARTITION BY .... ORDER BY ....)
SELECT * FROM 
(SELECT ca.nombre AS categoria,
		c.titulo ,
		COUNT(m.id_matricula) AS matriculas,
		RANK() OVER(PARTITION BY ca.nombre ORDER BY COUNT(m.id_matricula) DESC) AS posicion
FROM cursos c 
INNER JOIN categorias ca ON c.id_categoria  = ca.id_categoria 
LEFT JOIN matriculas m ON m.id_curso  = c.id_curso 
GROUP BY ca.nombre, c.id_curso, c.titulo) AS t
WHERE t.posicion <= 3
ORDER BY t.categoria, t.posicion