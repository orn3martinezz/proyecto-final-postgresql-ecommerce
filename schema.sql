-- ============================================================================
-- ARCHIVO 1: schema.sql
-- Descripción: Definición de estructura (DDL) y restricciones de integridad
--              para el Sistema de E-commerce.
-- Orden de ejecución: 1° (Ejecutar sobre una base de datos vacía)
-- ============================================================================

-- 1. Tabla Padre: usuarios (sin dependencias externas)
CREATE TABLE usuarios (
    usuario_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
        CONSTRAINT chk_usuario_email CHECK (email LIKE '%@%.%'),
    telefono VARCHAR(30),
    ciudad VARCHAR(80) NOT NULL,
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabla Padre: productos (sin dependencias externas)
CREATE TABLE productos (
    producto_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
        CONSTRAINT chk_producto_precio CHECK (precio > 0),
    stock INT NOT NULL DEFAULT 0
        CONSTRAINT chk_producto_stock CHECK (stock >= 0),
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

-- 3. Tabla Hija: pedidos (depende de usuarios)
CREATE TABLE pedidos (
    pedido_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente'
        CONSTRAINT chk_pedido_estado CHECK (estado IN ('Pendiente', 'Pagado', 'Enviado', 'Entregado', 'Cancelado')),
    total DECIMAL(12, 2) NOT NULL
        CONSTRAINT chk_pedido_total CHECK (total >= 0),
    CONSTRAINT fk_pedidos_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuarios(usuario_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- 4. Tabla Intermedia: detalle_pedidos (depende de pedidos y productos)
CREATE TABLE detalle_pedidos (
    detalle_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL
        CONSTRAINT chk_detalle_cantidad CHECK (cantidad > 0),
    precio_unitario DECIMAL(10, 2) NOT NULL
        CONSTRAINT chk_detalle_precio CHECK (precio_unitario > 0),
    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY (pedido_id)
        REFERENCES pedidos(pedido_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (producto_id)
        REFERENCES productos(producto_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
