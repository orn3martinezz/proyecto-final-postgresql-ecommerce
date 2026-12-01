-- ============================================================================
-- ARCHIVO 3: queries.sql
-- Descripción: Consultas analíticas avanzadas (DQL) del proyecto.
-- Orden de ejecución: 3° (Ejecutar después de schema.sql y data.sql)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- CONSULTA 1: Detalle consolidado de ventas (INNER JOIN múltiple)
-- Pregunta de negocio: ¿Cuál es el detalle completo de cada ítem vendido,
-- vinculando el pedido, el cliente, su ciudad, el producto y el subtotal?
-- ----------------------------------------------------------------------------
SELECT
    p.pedido_id,
    p.fecha_pedido,
    u.nombre || ' ' || u.apellido AS cliente,
    u.ciudad,
    pr.nombre AS producto,
    pr.categoria,
    dp.cantidad,
    dp.precio_unitario,
    (dp.cantidad * dp.precio_unitario) AS subtotal_linea,
    p.estado
FROM pedidos AS p
INNER JOIN usuarios AS u
    ON p.usuario_id = u.usuario_id
INNER JOIN detalle_pedidos AS dp
    ON p.pedido_id = dp.pedido_id
INNER JOIN productos AS pr
    ON dp.producto_id = pr.producto_id
ORDER BY p.pedido_id ASC, dp.detalle_id ASC;

-- ----------------------------------------------------------------------------
-- CONSULTA 2: Usuarios registrados sin pedidos (LEFT JOIN)
-- Pregunta de negocio: ¿Qué clientes registrados aún no realizaron ninguna
-- compra para enviarles una campaña de bienvenida con descuento?
-- ----------------------------------------------------------------------------
SELECT
    u.usuario_id,
    u.nombre,
    u.apellido,
    u.email,
    u.ciudad,
    u.fecha_registro
FROM usuarios AS u
LEFT JOIN pedidos AS p
    ON u.usuario_id = p.usuario_id
WHERE p.pedido_id IS NULL
ORDER BY u.usuario_id ASC;

-- ----------------------------------------------------------------------------
-- CONSULTA 3: Métricas comerciales por categoría (GROUP BY + Agregaciones)
-- Pregunta de negocio: ¿Cuántos pedidos distintos, unidades vendidas,
-- ingresos totales y promedio por línea genera cada categoría de producto?
-- ----------------------------------------------------------------------------
SELECT
    pr.categoria,
    COUNT(DISTINCT dp.pedido_id) AS pedidos_con_categoria,
    SUM(dp.cantidad) AS total_unidades_vendidas,
    SUM(dp.cantidad * dp.precio_unitario) AS ingresos_totales,
    ROUND(AVG(dp.cantidad * dp.precio_unitario), 2) AS promedio_por_linea
FROM productos AS pr
INNER JOIN detalle_pedidos AS dp
    ON pr.producto_id = dp.producto_id
GROUP BY pr.categoria
ORDER BY ingresos_totales DESC;

-- ----------------------------------------------------------------------------
-- CONSULTA 4: Segmentación de clientes VIP (CTE con WITH)
-- Pregunta de negocio: ¿Qué clientes tienen un gasto acumulado superior al
-- gasto promedio general de todos los compradores?
-- ----------------------------------------------------------------------------
WITH gasto_por_cliente AS (
    SELECT
        u.usuario_id,
        u.nombre || ' ' || u.apellido AS cliente,
        u.ciudad,
        COUNT(p.pedido_id) AS cantidad_pedidos,
        SUM(p.total) AS gasto_total
    FROM usuarios AS u
    INNER JOIN pedidos AS p
        ON u.usuario_id = p.usuario_id
    GROUP BY u.usuario_id, u.nombre, u.apellido, u.ciudad
)
SELECT
    g.usuario_id,
    g.cliente,
    g.ciudad,
    g.cantidad_pedidos,
    g.gasto_total,
    ROUND((SELECT AVG(gasto_total) FROM gasto_por_cliente), 2) AS promedio_gasto_clientes
FROM gasto_por_cliente AS g
WHERE g.gasto_total > (SELECT AVG(gasto_total) FROM gasto_por_cliente)
ORDER BY g.gasto_total DESC;

-- ----------------------------------------------------------------------------
-- CONSULTA 5: Ranking Top 3 de productos más vendidos (ORDER BY + LIMIT)
-- Pregunta de negocio: ¿Cuáles son los 3 productos más demandados por
-- unidades vendidas e ingresos generados para priorizar reposición?
-- ----------------------------------------------------------------------------
SELECT
    pr.producto_id,
    pr.nombre AS producto,
    pr.categoria,
    pr.stock AS stock_actual,
    SUM(dp.cantidad) AS unidades_vendidas,
    SUM(dp.cantidad * dp.precio_unitario) AS ingresos_generados
FROM productos AS pr
INNER JOIN detalle_pedidos AS dp
    ON pr.producto_id = dp.producto_id
GROUP BY pr.producto_id, pr.nombre, pr.categoria, pr.stock
ORDER BY unidades_vendidas DESC, ingresos_generados DESC
LIMIT 3;
