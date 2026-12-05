-- 1. Crear la bd llamada delivery_ya
-- Crear las tablas y sus datos
-- Consulta 1: Restaurantes sobre el promedio de ventas
-- Que restaurantes venden mas que el promedio de todos los restaurantes?
-- Pasos: 
-- 1. Calcular las ventas de cada restaurante en una subconsulta en FROM
-- 2. Unir restaurantes, zonas y pedidos. incluir los restaurantes sin pedidos
-- 3. Calcular el promedio general en otra subconsulta y unirla con CROSS JOIN
-- 4. Filtrar los restaurantes con ventas mayores al promedio
-- 5. Mostrar la diferencia entre las ventas y el promedio
-- 6. Ordenar por ventas de mayor a menor
-- Regla: El promedio usa los 24 restaurantes. Un restaurante sin pedidos vende 0


-- Consulta 2: Top 3 de restaurantes por zona
-- Cuales son los 3 restaurantes con mas pedidos en cada zona
-- Columnas: zona, posicion, restaurante, pedidos (cantidad), ventas (cantidad)

-- Consulta 3: Evolucion mensual de ventas
-- Como cambian las ventas de un mes a otro? Cuanto se acumula al año?
-- Utilizar LAG, LEAD y SUM

-- Consulta 4: Clientes en riesgo de abandono
-- Que clientes frecuentes dejaron de comprar? Marketing contacte a los 10 primeros clientes
-- Columnas: prioridad, cliente, zona, pedidos, gasto_total, ultimo_pedido
-- Utilizar RANK() con OVER

-- Consulta 5: Desepeño de repartidores por vehiculo
-- Que repartidores entregan mas rapido que el promedio?
-- Columnas: repartidor, vehiculo, entregas, minutos_promedio, promedio_global
-- Utilizar DENSE_RANK() Dejar en posicion_vehiculo en NULL si el repartidor no tiene entregas usando CASE



-- Consulta