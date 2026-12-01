-- ============================================================================
-- ARCHIVO 2: data.sql
-- Descripción: Carga inicial de datos de prueba (DML) coherentes entre sí.
-- Orden de ejecución: 2° (Ejecutar después de schema.sql)
-- ============================================================================

-- 1. Carga de clientes en la tabla usuarios (IDs generados: 1 al 5)
INSERT INTO usuarios (nombre, apellido, email, telefono, ciudad) VALUES
    ('Lucía', 'Fernández', 'lucia.fernandez@email.com', '+54 11 4521-8890', 'Buenos Aires'),
    ('Mateo', 'Gómez', 'mateo.gomez@email.com', '+54 351 612-3344', 'Córdoba'),
    ('Sofía', 'Rodríguez', 'sofia.rodriguez@email.com', '+54 341 598-7712', 'Rosario'),
    ('Julián', 'Pérez', 'julian.perez@email.com', '+54 261 489-1102', 'Mendoza'),
    ('Valentina', 'Sosa', 'valentina.sosa@email.com', '+54 223 514-9087', 'Mar del Plata');

-- 2. Carga de catálogo en la tabla productos (IDs generados: 1 al 5)
INSERT INTO productos (nombre, categoria, precio, stock) VALUES
    ('Teclado Mecánico RGB Switch Red', 'Periféricos', 85000.00, 25),
    ('Mouse Inalámbrico Gamer Pro', 'Periféricos', 45000.00, 40),
    ('Auriculares Surround 7.1 USB', 'Audio', 62000.00, 18),
    ('Monitor Curvo 27 Pulgadas 165Hz', 'Monitores', 320000.00, 10),
    ('Pad Mouse XL Antideslizante', 'Accesorios', 18000.00, 50);

-- 3. Carga de órdenes en la tabla pedidos (IDs generados: 1 al 5)
INSERT INTO pedidos (usuario_id, fecha_pedido, estado, total) VALUES
    (1, '2026-11-10 14:30:00', 'Entregado', 130000.00),
    (2, '2026-11-12 10:15:00', 'Enviado', 320000.00),
    (3, '2026-11-15 18:45:00', 'Pagado', 142000.00),
    (1, '2026-11-20 09:20:00', 'Entregado', 36000.00),
    (4, '2026-11-28 21:05:00', 'Pendiente', 45000.00);

-- 4. Carga de líneas de detalle en detalle_pedidos (IDs generados: 1 al 7)
INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario) VALUES
    (1, 1, 1, 85000.00),
    (1, 2, 1, 45000.00),
    (2, 4, 1, 320000.00),
    (3, 3, 2, 62000.00),
    (3, 5, 1, 18000.00),
    (4, 5, 2, 18000.00),
    (5, 2, 1, 45000.00);
