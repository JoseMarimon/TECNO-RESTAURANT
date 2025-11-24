-- =====================================================
-- SCHEMA DE BASE DE DATOS - TECNO-RESTAURANT
-- =====================================================
-- Generado automáticamente desde las entidades JPA
-- Base de datos: PostgreSQL 17.6
-- =====================================================

-- Eliminar tablas existentes (en orden inverso de dependencias)
DROP TABLE IF EXISTS calificacion CASCADE;
DROP TABLE IF EXISTS carrito_item CASCADE;
DROP TABLE IF EXISTS detalle_pedido CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS reservas CASCADE;
DROP TABLE IF EXISTS mesas CASCADE;
DROP TABLE IF EXISTS prediccion CASCADE;
DROP TABLE IF EXISTS menus CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;

-- =====================================================
-- TABLA: usuarios
-- =====================================================
CREATE TABLE usuarios (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(15) NOT NULL,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    edad INTEGER NOT NULL,
    sexo VARCHAR(30) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    tipo_rol VARCHAR(50) NOT NULL
);

-- Índices para usuarios
CREATE INDEX idx_username ON usuarios(username);
CREATE INDEX idx_correo ON usuarios(correo);
CREATE INDEX idx_activo ON usuarios(activo);
CREATE INDEX idx_tipo_rol ON usuarios(tipo_rol);

-- =====================================================
-- TABLA: menus
-- =====================================================
CREATE TABLE menus (
    id BIGSERIAL PRIMARY KEY,
    nombre_de_plato VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    precio DOUBLE PRECISION NOT NULL,
    imagen_url VARCHAR(255),
    categoria VARCHAR(100),
    calificacion_promedio DOUBLE PRECISION DEFAULT 0.0
);

-- Índices para menus
CREATE INDEX idx_categoria ON menus(categoria);
CREATE INDEX idx_precio ON menus(precio);
CREATE INDEX idx_calificacion ON menus(calificacion_promedio);

-- =====================================================
-- TABLA: mesas
-- =====================================================
CREATE TABLE mesas (
    id_mesa BIGSERIAL PRIMARY KEY,
    numero_mesa INTEGER NOT NULL UNIQUE,
    capacidad INTEGER NOT NULL,
    disponible BOOLEAN NOT NULL,
    seccion VARCHAR(50) NOT NULL,
    precio DOUBLE PRECISION NOT NULL,
    CONSTRAINT chk_seccion CHECK (seccion IN ('ZONA_A', 'ZONA_B', 'ZONA_C'))
);

-- Índices para mesas
CREATE INDEX idx_disponible ON mesas(disponible);
CREATE INDEX idx_seccion ON mesas(seccion);
CREATE INDEX idx_capacidad ON mesas(capacidad);

-- =====================================================
-- TABLA: reservas
-- =====================================================
CREATE TABLE reservas (
    id BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    fecha_reserva DATE NOT NULL,
    check_in DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    numero_personas INTEGER NOT NULL,
    mesa_id BIGINT,
    precio DOUBLE PRECISION NOT NULL,
    telefono VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    estado_reserva VARCHAR(50) NOT NULL DEFAULT 'no pagada',
    motivo VARCHAR(255),
    restricciones VARCHAR(255),
    metodo_de_pago VARCHAR(50) NOT NULL,
    cancelada BOOLEAN NOT NULL DEFAULT FALSE,
    cliente_recurrente BOOLEAN NOT NULL DEFAULT FALSE,
    anticipacion BIGINT NOT NULL,
    probabilidad_cancelacion VARCHAR(255),
    CONSTRAINT fk_reservas_mesa FOREIGN KEY (mesa_id) REFERENCES mesas(id_mesa) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_metodo_pago CHECK (metodo_de_pago IN ('EFECTIVO', 'TARJETA_CREDITO', 'TARJETA_DEBITO', 'TRANSFERENCIA', 'PAYPAL')),
    CONSTRAINT chk_estado_reserva CHECK (estado_reserva IN ('pagada', 'no pagada'))
);

-- Índices para reservas
CREATE INDEX idx_fecha_reserva ON reservas(fecha_reserva);
CREATE INDEX idx_check_in ON reservas(check_in);
CREATE INDEX idx_estado_reserva ON reservas(estado_reserva);
CREATE INDEX idx_cancelada ON reservas(cancelada);
CREATE INDEX idx_mesa_id ON reservas(mesa_id);
CREATE INDEX idx_metodo_pago ON reservas(metodo_de_pago);
CREATE INDEX idx_cliente_recurrente ON reservas(cliente_recurrente);

-- =====================================================
-- TABLA: carrito_item
-- =====================================================
CREATE TABLE carrito_item (
    id BIGSERIAL PRIMARY KEY,
    usuario_id BIGINT,
    menu_id BIGINT,
    cantidad INTEGER,
    subtotal DOUBLE PRECISION,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_carrito_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_carrito_menu FOREIGN KEY (menu_id) REFERENCES menus(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Índices para carrito_item
CREATE INDEX idx_carrito_usuario_id ON carrito_item(usuario_id);
CREATE INDEX idx_carrito_menu_id ON carrito_item(menu_id);
CREATE INDEX idx_carrito_activo ON carrito_item(activo);

-- =====================================================
-- TABLA: detalle_pedido
-- =====================================================
CREATE TABLE detalle_pedido (
    id BIGSERIAL PRIMARY KEY,
    carrito_item_id BIGINT,
    fecha_hora TIMESTAMP,
    dia_semana VARCHAR(50),
    tipo_entrega VARCHAR(50),
    direccion VARCHAR(255),
    metodo_de_pago VARCHAR(50),
    CONSTRAINT fk_detalle_carrito FOREIGN KEY (carrito_item_id) REFERENCES carrito_item(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_detalle_metodo_pago CHECK (metodo_de_pago IN ('EFECTIVO', 'TARJETA_CREDITO', 'TARJETA_DEBITO', 'TRANSFERENCIA', 'PAYPAL'))
);

-- Índices para detalle_pedido
CREATE INDEX idx_detalle_fecha_hora ON detalle_pedido(fecha_hora);
CREATE INDEX idx_detalle_tipo_entrega ON detalle_pedido(tipo_entrega);
CREATE INDEX idx_detalle_dia_semana ON detalle_pedido(dia_semana);
CREATE INDEX idx_detalle_metodo_pago ON detalle_pedido(metodo_de_pago);

-- =====================================================
-- TABLA: pedidos
-- =====================================================
CREATE TABLE pedidos (
    id_pedido BIGSERIAL PRIMARY KEY,
    fecha TIMESTAMP NOT NULL,
    dia_semana VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL DEFAULT 'Pendiente',
    cantidad INTEGER NOT NULL,
    tipo_entrega_pedido INTEGER NOT NULL,
    metodo_de_pago VARCHAR(50),
    id_user BIGINT NOT NULL,
    id_menu BIGINT NOT NULL,
    total DOUBLE PRECISION NOT NULL,
    CONSTRAINT fk_pedidos_usuario FOREIGN KEY (id_user) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pedidos_menu FOREIGN KEY (id_menu) REFERENCES menus(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_pedido_metodo_pago CHECK (metodo_de_pago IN ('EFECTIVO', 'TARJETA_CREDITO', 'TARJETA_DEBITO', 'TRANSFERENCIA', 'PAYPAL'))
);

-- Índices para pedidos
CREATE INDEX idx_pedidos_fecha ON pedidos(fecha);
CREATE INDEX idx_pedidos_estado ON pedidos(estado);
CREATE INDEX idx_pedidos_id_user ON pedidos(id_user);
CREATE INDEX idx_pedidos_id_menu ON pedidos(id_menu);
CREATE INDEX idx_pedidos_dia_semana ON pedidos(dia_semana);
CREATE INDEX idx_pedidos_metodo_pago ON pedidos(metodo_de_pago);

-- =====================================================
-- TABLA: calificacion
-- =====================================================
CREATE TABLE calificacion (
    id BIGSERIAL PRIMARY KEY,
    menu_id BIGINT,
    usuario_id BIGINT,
    estrellas INTEGER NOT NULL,
    CONSTRAINT fk_calificacion_menu FOREIGN KEY (menu_id) REFERENCES menus(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_calificacion_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_estrellas CHECK (estrellas BETWEEN 1 AND 5),
    CONSTRAINT unique_user_menu_rating UNIQUE (usuario_id, menu_id)
);

-- Índices para calificacion
CREATE INDEX idx_calificacion_menu_id ON calificacion(menu_id);
CREATE INDEX idx_calificacion_usuario_id ON calificacion(usuario_id);
CREATE INDEX idx_calificacion_estrellas ON calificacion(estrellas);

-- =====================================================
-- TABLA: prediccion
-- =====================================================
CREATE TABLE prediccion (
    id BIGSERIAL PRIMARY KEY,
    numero_personas INTEGER,
    metodo_pago VARCHAR(50),
    cliente_recurrente BOOLEAN,
    anticipacion INTEGER,
    dia_semana VARCHAR(50),
    estado_reserva VARCHAR(50),
    fecha TIMESTAMP,
    probabilidad_cancelacion DOUBLE PRECISION
);

-- Índices para prediccion
CREATE INDEX idx_prediccion_fecha ON prediccion(fecha);
CREATE INDEX idx_prediccion_estado_reserva ON prediccion(estado_reserva);
CREATE INDEX idx_prediccion_dia_semana ON prediccion(dia_semana);

-- =====================================================
-- ÍNDICES COMPUESTOS PARA OPTIMIZACIÓN DE CONSULTAS
-- =====================================================

-- Índices compuestos para reservas
CREATE INDEX idx_reservas_fecha_mesa ON reservas(fecha_reserva, mesa_id);
CREATE INDEX idx_reservas_checkin_mesa ON reservas(check_in, mesa_id);
CREATE INDEX idx_reservas_estado_fecha ON reservas(estado_reserva, fecha_reserva);

-- Índices compuestos para pedidos
CREATE INDEX idx_pedidos_usuario_fecha ON pedidos(id_user, fecha);
CREATE INDEX idx_pedidos_estado_fecha ON pedidos(estado, fecha);

-- Índices compuestos para carrito
CREATE INDEX idx_carrito_usuario_activo ON carrito_item(usuario_id, activo);

-- Índices compuestos para mesas
CREATE INDEX idx_mesas_disponible_capacidad ON mesas(disponible, capacidad);

-- =====================================================
-- COMENTARIOS DE TABLAS Y COLUMNAS
-- =====================================================

COMMENT ON TABLE usuarios IS 'Tabla que almacena la información de los usuarios del sistema';
COMMENT ON TABLE menus IS 'Tabla que almacena el catálogo de platos del restaurante';
COMMENT ON TABLE mesas IS 'Tabla que almacena la información de las mesas del restaurante';
COMMENT ON TABLE reservas IS 'Tabla que almacena las reservas de mesas realizadas por los clientes';
COMMENT ON TABLE carrito_item IS 'Tabla que almacena los items del carrito de compras de cada usuario';
COMMENT ON TABLE detalle_pedido IS 'Tabla que almacena los detalles específicos de cada pedido';
COMMENT ON TABLE pedidos IS 'Tabla que almacena los pedidos realizados por los usuarios';
COMMENT ON TABLE calificacion IS 'Tabla que almacena las calificaciones de los usuarios sobre los platos';
COMMENT ON TABLE prediccion IS 'Tabla que almacena las predicciones de cancelación de reservas';

-- =====================================================
-- FIN DEL SCHEMA
-- =====================================================
