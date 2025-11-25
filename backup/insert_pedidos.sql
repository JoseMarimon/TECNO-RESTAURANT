-- ============================================================================
-- Archivo: insert_pedidos.sql
-- Descripción: Script de inserción de datos para la tabla pedidos
-- Fecha: 2025-11-25
-- ============================================================================
-- 
-- Este archivo contiene 100 registros de pedidos distribuidos de la siguiente manera:
-- - Usuarios: ID del 1 al 200 (referencia a insert_usuarios.sql)
-- - Menús: ID del 16 al 30 (referencia a insert_menus.sql - 15 menús disponibles)
-- - Fechas: Entre octubre 2024 y noviembre 2025
-- - Días de la semana correspondientes a las fechas
-- - Estados: Pendiente, En Preparación, Completado, Entregado, Cancelado
-- - Cantidades: Entre 1 y 5 unidades por pedido
-- - Tipos de entrega: 1=DOMICILIO, 2=RECOJO_TIENDA, 3=PARA_LLEVAR
-- - Métodos de pago: EFECTIVO, TARJETA_CREDITO, TARJETA_DEBITO, TRANSFERENCIA, PAYPAL
-- - Total calculado: precio_menu × cantidad
--
-- Precios de referencia de menús:
-- ID 16 (Ceviche): 52000 | ID 17 (Ensalada): 38000 | ID 18 (Bruschetta): 40000
-- ID 19 (Lomo): 78000 | ID 20 (Salmón): 92000 | ID 21 (Pollo): 65000
-- ID 22 (Pasta): 59000 | ID 23 (Tacos): 57000 | ID 24 (Pizza): 65000
-- ID 25 (Tiramisú): 31000 | ID 26 (Cheesecake): 33000 | ID 27 (Brownie): 29000
-- ID 28 (Limonada): 14000 | ID 29 (Smoothie): 22000 | ID 30 (Café): 18000
-- ============================================================================

-- Inserción de pedidos
INSERT INTO pedidos (fecha, dia_semana, estado, cantidad, tipo_entrega_pedido, metodo_de_pago, id_user, id_menu, total) VALUES
-- Registros 1-10
('2024-10-15 12:30:00', 'Martes', 'Entregado', 2, 1, 'TARJETA_CREDITO', 1, 19, 156000),
('2024-10-16 18:45:00', 'Miércoles', 'Entregado', 1, 2, 'EFECTIVO', 2, 20, 92000),
('2024-10-17 13:15:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_DEBITO', 3, 16, 156000),
('2024-10-18 19:20:00', 'Viernes', 'Completado', 2, 3, 'PAYPAL', 4, 22, 118000),
('2024-10-19 14:00:00', 'Sábado', 'Entregado', 1, 1, 'TRANSFERENCIA', 5, 24, 65000),
('2024-10-20 12:45:00', 'Domingo', 'Entregado', 4, 2, 'TARJETA_CREDITO', 6, 17, 152000),
('2024-10-21 20:10:00', 'Lunes', 'Entregado', 2, 1, 'EFECTIVO', 7, 21, 130000),
('2024-10-22 13:30:00', 'Martes', 'Completado', 1, 3, 'TARJETA_DEBITO', 8, 25, 31000),
('2024-10-23 19:00:00', 'Miércoles', 'Entregado', 3, 1, 'PAYPAL', 9, 18, 120000),
('2024-10-24 14:20:00', 'Jueves', 'Entregado', 2, 2, 'TRANSFERENCIA', 10, 23, 114000),

-- Registros 11-20
('2024-10-25 12:15:00', 'Viernes', 'Entregado', 1, 1, 'TARJETA_CREDITO', 11, 20, 92000),
('2024-10-26 18:30:00', 'Sábado', 'Completado', 2, 3, 'EFECTIVO', 12, 26, 66000),
('2024-10-27 13:45:00', 'Domingo', 'Entregado', 3, 1, 'TARJETA_DEBITO', 13, 19, 234000),
('2024-10-28 19:15:00', 'Lunes', 'Entregado', 1, 2, 'PAYPAL', 14, 27, 29000),
('2024-10-29 14:30:00', 'Martes', 'Entregado', 4, 1, 'TRANSFERENCIA', 15, 16, 208000),
('2024-10-30 12:00:00', 'Miércoles', 'Completado', 2, 3, 'TARJETA_CREDITO', 16, 21, 130000),
('2024-10-31 20:25:00', 'Jueves', 'Entregado', 1, 1, 'EFECTIVO', 17, 28, 14000),
('2024-11-01 13:10:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_DEBITO', 18, 22, 177000),
('2024-11-02 19:40:00', 'Sábado', 'Entregado', 2, 1, 'PAYPAL', 19, 24, 130000),
('2024-11-03 14:50:00', 'Domingo', 'Completado', 1, 3, 'TRANSFERENCIA', 20, 29, 22000),

-- Registros 21-30
('2024-11-04 12:20:00', 'Lunes', 'Entregado', 2, 1, 'TARJETA_CREDITO', 21, 20, 184000),
('2024-11-05 18:15:00', 'Martes', 'Entregado', 3, 2, 'EFECTIVO', 22, 16, 156000),
('2024-11-06 13:25:00', 'Miércoles', 'Entregado', 1, 1, 'TARJETA_DEBITO', 23, 23, 57000),
('2024-11-07 19:50:00', 'Jueves', 'Completado', 2, 3, 'PAYPAL', 24, 18, 80000),
('2024-11-08 14:15:00', 'Viernes', 'Entregado', 4, 1, 'TRANSFERENCIA', 25, 19, 312000),
('2024-11-09 12:35:00', 'Sábado', 'Entregado', 1, 2, 'TARJETA_CREDITO', 26, 25, 31000),
('2024-11-10 20:05:00', 'Domingo', 'Entregado', 2, 1, 'EFECTIVO', 27, 21, 130000),
('2024-11-11 13:50:00', 'Lunes', 'Completado', 3, 3, 'TARJETA_DEBITO', 28, 17, 114000),
('2024-11-12 19:30:00', 'Martes', 'Entregado', 1, 1, 'PAYPAL', 29, 30, 18000),
('2024-11-13 14:40:00', 'Miércoles', 'Entregado', 2, 2, 'TRANSFERENCIA', 30, 22, 118000),

-- Registros 31-40
('2024-11-14 12:10:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 31, 24, 195000),
('2024-11-15 18:25:00', 'Viernes', 'Completado', 1, 3, 'EFECTIVO', 32, 26, 33000),
('2024-11-16 13:35:00', 'Sábado', 'Entregado', 2, 1, 'TARJETA_DEBITO', 33, 20, 184000),
('2024-11-17 19:10:00', 'Domingo', 'Entregado', 4, 2, 'PAYPAL', 34, 16, 208000),
('2024-11-18 14:25:00', 'Lunes', 'Entregado', 1, 1, 'TRANSFERENCIA', 35, 27, 29000),
('2024-11-19 12:50:00', 'Martes', 'Completado', 3, 3, 'TARJETA_CREDITO', 36, 19, 234000),
('2024-11-20 20:15:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 37, 21, 130000),
('2024-11-21 13:20:00', 'Jueves', 'Entregado', 1, 2, 'TARJETA_DEBITO', 38, 28, 14000),
('2024-11-22 19:45:00', 'Viernes', 'Entregado', 2, 1, 'PAYPAL', 39, 23, 114000),
('2024-11-23 14:05:00', 'Sábado', 'Completado', 3, 3, 'TRANSFERENCIA', 40, 18, 120000),

-- Registros 41-50
('2024-11-24 12:30:00', 'Domingo', 'Entregado', 1, 1, 'TARJETA_CREDITO', 41, 25, 31000),
('2024-11-25 18:40:00', 'Lunes', 'Entregado', 2, 2, 'EFECTIVO', 42, 22, 118000),
('2024-11-26 13:15:00', 'Martes', 'Entregado', 4, 1, 'TARJETA_DEBITO', 43, 16, 208000),
('2024-11-27 19:25:00', 'Miércoles', 'Completado', 1, 3, 'PAYPAL', 44, 29, 22000),
('2024-11-28 14:35:00', 'Jueves', 'Entregado', 3, 1, 'TRANSFERENCIA', 45, 20, 276000),
('2024-11-29 12:05:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_CREDITO', 46, 24, 130000),
('2024-11-30 20:20:00', 'Sábado', 'Entregado', 1, 1, 'EFECTIVO', 47, 17, 38000),
('2024-12-01 13:40:00', 'Domingo', 'Completado', 2, 3, 'TARJETA_DEBITO', 48, 21, 130000),
('2024-12-02 19:55:00', 'Lunes', 'Entregado', 3, 1, 'PAYPAL', 49, 19, 234000),
('2024-12-03 14:10:00', 'Martes', 'Entregado', 1, 2, 'TRANSFERENCIA', 50, 26, 33000),

-- Registros 51-60
('2024-12-04 12:25:00', 'Miércoles', 'En Preparación', 2, 1, 'TARJETA_CREDITO', 51, 23, 114000),
('2024-12-05 18:50:00', 'Jueves', 'Pendiente', 4, 3, 'EFECTIVO', 52, 16, 208000),
('2024-12-06 13:05:00', 'Viernes', 'En Preparación', 1, 1, 'TARJETA_DEBITO', 53, 27, 29000),
('2024-12-07 19:35:00', 'Sábado', 'Completado', 3, 2, 'PAYPAL', 54, 20, 276000),
('2024-12-08 14:45:00', 'Domingo', 'Entregado', 2, 1, 'TRANSFERENCIA', 55, 22, 118000),
('2024-12-09 12:15:00', 'Lunes', 'En Preparación', 1, 3, 'TARJETA_CREDITO', 56, 28, 14000),
('2024-12-10 20:30:00', 'Martes', 'Pendiente', 3, 1, 'EFECTIVO', 57, 19, 234000),
('2024-12-11 13:55:00', 'Miércoles', 'En Preparación', 2, 2, 'TARJETA_DEBITO', 58, 24, 130000),
('2024-12-12 19:20:00', 'Jueves', 'Entregado', 1, 1, 'PAYPAL', 59, 18, 40000),
('2024-12-13 14:30:00', 'Viernes', 'Completado', 4, 3, 'TRANSFERENCIA', 60, 21, 260000),

-- Registros 61-70
('2024-12-14 12:40:00', 'Sábado', 'Entregado', 2, 1, 'TARJETA_CREDITO', 61, 25, 62000),
('2024-12-15 18:10:00', 'Domingo', 'En Preparación', 1, 2, 'EFECTIVO', 62, 30, 18000),
('2024-12-16 13:30:00', 'Lunes', 'Pendiente', 3, 1, 'TARJETA_DEBITO', 63, 20, 276000),
('2024-12-17 19:40:00', 'Martes', 'En Preparación', 2, 3, 'PAYPAL', 64, 16, 104000),
('2024-12-18 14:20:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 65, 29, 22000),
('2024-12-19 12:55:00', 'Jueves', 'Completado', 4, 2, 'TARJETA_CREDITO', 66, 19, 312000),
('2024-12-20 20:35:00', 'Viernes', 'Entregado', 2, 1, 'EFECTIVO', 67, 22, 118000),
('2024-12-21 13:45:00', 'Sábado', 'En Preparación', 3, 3, 'TARJETA_DEBITO', 68, 17, 114000),
('2024-12-22 19:15:00', 'Domingo', 'Pendiente', 1, 1, 'PAYPAL', 69, 23, 57000),
('2024-12-23 14:55:00', 'Lunes', 'En Preparación', 2, 2, 'TRANSFERENCIA', 70, 26, 66000),

-- Registros 71-80
('2025-01-05 12:20:00', 'Domingo', 'Entregado', 3, 1, 'TARJETA_CREDITO', 71, 24, 195000),
('2025-01-10 18:35:00', 'Viernes', 'Completado', 1, 3, 'EFECTIVO', 72, 27, 29000),
('2025-01-15 13:10:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 73, 20, 184000),
('2025-01-20 19:50:00', 'Lunes', 'En Preparación', 4, 2, 'PAYPAL', 74, 16, 208000),
('2025-01-25 14:40:00', 'Sábado', 'Pendiente', 1, 1, 'TRANSFERENCIA', 75, 28, 14000),
('2025-02-01 12:30:00', 'Sábado', 'Entregado', 3, 3, 'TARJETA_CREDITO', 76, 19, 234000),
('2025-02-08 20:10:00', 'Sábado', 'En Preparación', 2, 1, 'EFECTIVO', 77, 21, 130000),
('2025-02-14 13:25:00', 'Viernes', 'Completado', 1, 2, 'TARJETA_DEBITO', 78, 25, 31000),
('2025-02-20 19:30:00', 'Jueves', 'Entregado', 2, 1, 'PAYPAL', 79, 18, 80000),
('2025-02-28 14:15:00', 'Viernes', 'Pendiente', 4, 3, 'TRANSFERENCIA', 80, 22, 236000),

-- Registros 81-90
('2025-03-05 12:45:00', 'Miércoles', 'En Preparación', 1, 1, 'TARJETA_CREDITO', 81, 23, 57000),
('2025-03-12 18:20:00', 'Miércoles', 'Entregado', 3, 2, 'EFECTIVO', 82, 20, 276000),
('2025-03-18 13:35:00', 'Martes', 'Completado', 2, 1, 'TARJETA_DEBITO', 83, 24, 130000),
('2025-03-25 19:45:00', 'Martes', 'Pendiente', 1, 3, 'PAYPAL', 84, 26, 33000),
('2025-04-02 14:50:00', 'Miércoles', 'En Preparación', 4, 1, 'TRANSFERENCIA', 85, 16, 208000),
('2025-04-10 12:10:00', 'Jueves', 'Entregado', 2, 2, 'TARJETA_CREDITO', 86, 29, 44000),
('2025-04-18 20:25:00', 'Viernes', 'Completado', 3, 1, 'EFECTIVO', 87, 19, 234000),
('2025-04-25 13:50:00', 'Viernes', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 88, 17, 38000),
('2025-05-05 19:20:00', 'Lunes', 'En Preparación', 2, 1, 'PAYPAL', 89, 21, 130000),
('2025-05-15 14:35:00', 'Jueves', 'Entregado', 3, 2, 'TRANSFERENCIA', 90, 27, 87000),

-- Registros 91-100
('2025-06-01 12:15:00', 'Domingo', 'Completado', 1, 1, 'TARJETA_CREDITO', 91, 30, 18000),
('2025-06-10 18:40:00', 'Martes', 'Pendiente', 4, 3, 'EFECTIVO', 92, 20, 368000),
('2025-06-20 13:20:00', 'Viernes', 'En Preparación', 2, 1, 'TARJETA_DEBITO', 93, 22, 118000),
('2025-07-05 19:55:00', 'Sábado', 'Entregado', 3, 2, 'PAYPAL', 94, 16, 156000),
('2025-07-18 14:25:00', 'Viernes', 'Completado', 1, 1, 'TRANSFERENCIA', 95, 25, 31000),
('2025-08-08 12:50:00', 'Viernes', 'Pendiente', 2, 3, 'TARJETA_CREDITO', 96, 19, 156000),
('2025-09-10 20:15:00', 'Miércoles', 'En Preparación', 4, 1, 'EFECTIVO', 97, 23, 228000),
('2025-10-15 13:30:00', 'Miércoles', 'Entregado', 1, 2, 'TARJETA_DEBITO', 98, 28, 14000),
('2025-11-05 19:40:00', 'Miércoles', 'Completado', 3, 1, 'PAYPAL', 99, 24, 195000),
('2025-11-20 14:10:00', 'Jueves', 'Pendiente', 2, 3, 'TRANSFERENCIA', 100, 18, 80000),

-- Registros 101-110
('2024-10-16 12:35:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 101, 21, 195000),
('2024-10-17 18:50:00', 'Jueves', 'Completado', 1, 3, 'EFECTIVO', 102, 26, 33000),
('2024-10-18 13:20:00', 'Viernes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 103, 20, 184000),
('2024-10-19 19:40:00', 'Sábado', 'En Preparación', 4, 2, 'PAYPAL', 104, 17, 152000),
('2024-10-20 14:25:00', 'Domingo', 'Entregado', 1, 1, 'TRANSFERENCIA', 105, 29, 22000),
('2024-10-21 12:15:00', 'Lunes', 'Completado', 3, 3, 'TARJETA_CREDITO', 106, 19, 234000),
('2024-10-22 20:50:00', 'Martes', 'Entregado', 2, 1, 'EFECTIVO', 107, 23, 114000),
('2024-10-23 13:40:00', 'Miércoles', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 108, 28, 14000),
('2024-10-24 19:15:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 109, 16, 208000),
('2024-10-25 14:30:00', 'Viernes', 'En Preparación', 2, 3, 'TRANSFERENCIA', 110, 22, 118000),

-- Registros 111-120
('2024-10-26 12:45:00', 'Sábado', 'Entregado', 3, 1, 'TARJETA_CREDITO', 111, 24, 195000),
('2024-10-27 18:30:00', 'Domingo', 'Completado', 1, 2, 'EFECTIVO', 112, 25, 31000),
('2024-10-28 13:25:00', 'Lunes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 113, 21, 130000),
('2024-10-29 19:50:00', 'Martes', 'Pendiente', 4, 3, 'PAYPAL', 114, 18, 160000),
('2024-10-30 14:10:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 115, 30, 18000),
('2024-10-31 12:35:00', 'Jueves', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 116, 20, 276000),
('2024-11-01 20:20:00', 'Viernes', 'Entregado', 2, 1, 'EFECTIVO', 117, 19, 156000),
('2024-11-02 13:55:00', 'Sábado', 'Completado', 1, 3, 'TARJETA_DEBITO', 118, 27, 29000),
('2024-11-03 19:25:00', 'Domingo', 'Entregado', 4, 1, 'PAYPAL', 119, 22, 236000),
('2024-11-04 14:40:00', 'Lunes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 120, 17, 76000),

-- Registros 121-130
('2024-11-05 12:20:00', 'Martes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 121, 23, 171000),
('2024-11-06 18:45:00', 'Miércoles', 'En Preparación', 1, 3, 'EFECTIVO', 122, 26, 33000),
('2024-11-07 13:30:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 123, 21, 130000),
('2024-11-08 19:35:00', 'Viernes', 'Completado', 4, 2, 'PAYPAL', 124, 16, 208000),
('2024-11-09 14:15:00', 'Sábado', 'Entregado', 1, 1, 'TRANSFERENCIA', 125, 25, 31000),
('2024-11-10 12:50:00', 'Domingo', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 126, 20, 276000),
('2024-11-11 20:10:00', 'Lunes', 'Entregado', 2, 1, 'EFECTIVO', 127, 24, 130000),
('2024-11-12 13:40:00', 'Martes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 128, 29, 22000),
('2024-11-13 19:50:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 129, 19, 312000),
('2024-11-14 14:25:00', 'Jueves', 'Completado', 2, 3, 'TRANSFERENCIA', 130, 18, 80000),

-- Registros 131-140
('2024-11-15 12:30:00', 'Viernes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 131, 22, 177000),
('2024-11-16 18:55:00', 'Sábado', 'Pendiente', 1, 2, 'EFECTIVO', 132, 28, 14000),
('2024-11-17 13:15:00', 'Domingo', 'Entregado', 2, 1, 'TARJETA_DEBITO', 133, 21, 130000),
('2024-11-18 19:40:00', 'Lunes', 'En Preparación', 4, 3, 'PAYPAL', 134, 17, 152000),
('2024-11-19 14:20:00', 'Martes', 'Entregado', 1, 1, 'TRANSFERENCIA', 135, 27, 29000),
('2024-11-20 12:45:00', 'Miércoles', 'Completado', 3, 2, 'TARJETA_CREDITO', 136, 20, 276000),
('2024-11-21 20:30:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 137, 23, 114000),
('2024-11-22 13:50:00', 'Viernes', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 138, 25, 31000),
('2024-11-23 19:20:00', 'Sábado', 'Entregado', 4, 1, 'PAYPAL', 139, 16, 208000),
('2024-11-24 14:35:00', 'Domingo', 'En Preparación', 2, 2, 'TRANSFERENCIA', 140, 24, 130000),

-- Registros 141-150
('2024-11-25 12:25:00', 'Lunes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 141, 19, 234000),
('2024-11-26 18:40:00', 'Martes', 'Completado', 1, 3, 'EFECTIVO', 142, 26, 33000),
('2024-11-27 13:35:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 143, 22, 118000),
('2024-11-28 19:55:00', 'Jueves', 'Pendiente', 4, 2, 'PAYPAL', 144, 18, 160000),
('2024-11-29 14:30:00', 'Viernes', 'Entregado', 1, 1, 'TRANSFERENCIA', 145, 30, 18000),
('2024-11-30 12:10:00', 'Sábado', 'En Preparación', 3, 3, 'TARJETA_CREDITO', 146, 21, 195000),
('2024-12-01 20:45:00', 'Domingo', 'Entregado', 2, 1, 'EFECTIVO', 147, 20, 184000),
('2024-12-02 13:20:00', 'Lunes', 'Completado', 1, 2, 'TARJETA_DEBITO', 148, 28, 14000),
('2024-12-03 19:30:00', 'Martes', 'Entregado', 4, 1, 'PAYPAL', 149, 17, 152000),
('2024-12-04 14:45:00', 'Miércoles', 'Pendiente', 2, 3, 'TRANSFERENCIA', 150, 23, 114000),

-- Registros 151-160
('2024-12-05 12:35:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 151, 24, 195000),
('2024-12-06 18:50:00', 'Viernes', 'En Preparación', 1, 2, 'EFECTIVO', 152, 25, 31000),
('2024-12-07 13:25:00', 'Sábado', 'Entregado', 2, 1, 'TARJETA_DEBITO', 153, 21, 130000),
('2024-12-08 19:40:00', 'Domingo', 'Completado', 4, 3, 'PAYPAL', 154, 19, 312000),
('2024-12-09 14:15:00', 'Lunes', 'Entregado', 1, 1, 'TRANSFERENCIA', 155, 27, 29000),
('2024-12-10 12:50:00', 'Martes', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 156, 16, 156000),
('2024-12-11 20:20:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 157, 22, 118000),
('2024-12-12 13:45:00', 'Jueves', 'En Preparación', 1, 3, 'TARJETA_DEBITO', 158, 29, 22000),
('2024-12-13 19:25:00', 'Viernes', 'Entregado', 4, 1, 'PAYPAL', 159, 20, 368000),
('2024-12-14 14:30:00', 'Sábado', 'Completado', 2, 2, 'TRANSFERENCIA', 160, 18, 80000),

-- Registros 161-170
('2024-12-15 12:40:00', 'Domingo', 'Entregado', 3, 1, 'TARJETA_CREDITO', 161, 23, 171000),
('2024-12-16 18:25:00', 'Lunes', 'Pendiente', 1, 3, 'EFECTIVO', 162, 26, 33000),
('2024-12-17 13:50:00', 'Martes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 163, 24, 130000),
('2024-12-18 19:35:00', 'Miércoles', 'En Preparación', 4, 2, 'PAYPAL', 164, 17, 152000),
('2024-12-19 14:20:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 165, 28, 14000),
('2024-12-20 12:15:00', 'Viernes', 'Completado', 3, 3, 'TARJETA_CREDITO', 166, 21, 195000),
('2024-12-21 20:40:00', 'Sábado', 'Entregado', 2, 1, 'EFECTIVO', 167, 19, 156000),
('2024-12-22 13:30:00', 'Domingo', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 168, 25, 31000),
('2024-12-23 19:50:00', 'Lunes', 'Entregado', 4, 1, 'PAYPAL', 169, 22, 236000),
('2024-12-24 14:40:00', 'Martes', 'En Preparación', 2, 3, 'TRANSFERENCIA', 170, 16, 104000),

-- Registros 171-180
('2024-12-25 12:30:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 171, 20, 276000),
('2024-12-26 18:45:00', 'Jueves', 'Completado', 1, 2, 'EFECTIVO', 172, 27, 29000),
('2024-12-27 13:20:00', 'Viernes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 173, 23, 114000),
('2024-12-28 19:55:00', 'Sábado', 'Pendiente', 4, 3, 'PAYPAL', 174, 18, 160000),
('2024-12-29 14:25:00', 'Domingo', 'Entregado', 1, 1, 'TRANSFERENCIA', 175, 30, 18000),
('2024-12-30 12:50:00', 'Lunes', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 176, 24, 195000),
('2024-12-31 20:15:00', 'Martes', 'Entregado', 2, 1, 'EFECTIVO', 177, 21, 130000),
('2025-01-01 13:40:00', 'Miércoles', 'Completado', 1, 3, 'TARJETA_DEBITO', 178, 29, 22000),
('2025-01-02 19:30:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 179, 19, 312000),
('2025-01-03 14:15:00', 'Viernes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 180, 17, 76000),

-- Registros 181-190
('2025-01-08 12:35:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 181, 22, 177000),
('2025-01-14 18:50:00', 'Martes', 'En Preparación', 1, 3, 'EFECTIVO', 182, 26, 33000),
('2025-01-19 13:25:00', 'Domingo', 'Entregado', 2, 1, 'TARJETA_DEBITO', 183, 20, 184000),
('2025-01-24 19:40:00', 'Viernes', 'Completado', 4, 2, 'PAYPAL', 184, 16, 208000),
('2025-01-30 14:30:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 185, 25, 31000),
('2025-02-05 12:20:00', 'Miércoles', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 186, 23, 171000),
('2025-02-12 20:35:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 187, 21, 130000),
('2025-02-18 13:55:00', 'Martes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 188, 28, 14000),
('2025-02-24 19:20:00', 'Lunes', 'Entregado', 4, 1, 'PAYPAL', 189, 24, 260000),
('2025-03-03 14:45:00', 'Lunes', 'Completado', 2, 3, 'TRANSFERENCIA', 190, 18, 80000),

-- Registros 191-200
('2025-03-10 12:40:00', 'Lunes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 191, 19, 234000),
('2025-03-17 18:30:00', 'Lunes', 'Pendiente', 1, 2, 'EFECTIVO', 192, 27, 29000),
('2025-03-24 13:35:00', 'Lunes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 193, 22, 118000),
('2025-03-31 19:45:00', 'Lunes', 'En Preparación', 4, 3, 'PAYPAL', 194, 17, 152000),
('2025-04-07 14:20:00', 'Lunes', 'Entregado', 1, 1, 'TRANSFERENCIA', 195, 29, 22000),
('2025-04-14 12:15:00', 'Lunes', 'Completado', 3, 2, 'TARJETA_CREDITO', 196, 20, 276000),
('2025-04-22 20:50:00', 'Martes', 'Entregado', 2, 1, 'EFECTIVO', 197, 23, 114000),
('2025-04-29 13:45:00', 'Martes', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 198, 26, 33000),
('2025-05-10 19:30:00', 'Sábado', 'Entregado', 4, 1, 'PAYPAL', 199, 16, 208000),
('2025-05-20 14:25:00', 'Martes', 'En Preparación', 2, 2, 'TRANSFERENCIA', 200, 21, 130000),

-- Registros 201-210
('2025-06-07 12:50:00', 'Sábado', 'Entregado', 3, 1, 'TARJETA_CREDITO', 101, 24, 195000),
('2025-06-17 18:35:00', 'Martes', 'Completado', 1, 3, 'EFECTIVO', 102, 25, 31000),
('2025-06-27 13:20:00', 'Viernes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 103, 19, 156000),
('2025-07-12 19:50:00', 'Sábado', 'Pendiente', 4, 2, 'PAYPAL', 104, 18, 160000),
('2025-07-25 14:30:00', 'Viernes', 'Entregado', 1, 1, 'TRANSFERENCIA', 105, 28, 14000),
('2025-08-15 12:40:00', 'Viernes', 'En Preparación', 3, 3, 'TARJETA_CREDITO', 106, 22, 177000),
('2025-09-17 20:25:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 107, 20, 184000),
('2025-10-23 13:35:00', 'Jueves', 'Completado', 1, 2, 'TARJETA_DEBITO', 108, 27, 29000),
('2025-11-13 19:45:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 109, 23, 228000),
('2025-11-24 14:15:00', 'Lunes', 'Pendiente', 2, 3, 'TRANSFERENCIA', 110, 17, 76000),

-- Registros 211-220
('2024-10-17 12:45:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 111, 21, 195000),
('2024-10-18 18:30:00', 'Viernes', 'En Preparación', 1, 2, 'EFECTIVO', 112, 26, 33000),
('2024-10-19 13:40:00', 'Sábado', 'Entregado', 2, 1, 'TARJETA_DEBITO', 113, 20, 184000),
('2024-10-20 19:55:00', 'Domingo', 'Completado', 4, 3, 'PAYPAL', 114, 16, 208000),
('2024-10-21 14:20:00', 'Lunes', 'Entregado', 1, 1, 'TRANSFERENCIA', 115, 29, 22000),
('2024-10-22 12:35:00', 'Martes', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 116, 19, 234000),
('2024-10-23 20:50:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 117, 24, 130000),
('2024-10-24 13:25:00', 'Jueves', 'En Preparación', 1, 3, 'TARJETA_DEBITO', 118, 25, 31000),
('2024-10-25 19:40:00', 'Viernes', 'Entregado', 4, 1, 'PAYPAL', 119, 22, 236000),
('2024-10-26 14:30:00', 'Sábado', 'Completado', 2, 2, 'TRANSFERENCIA', 120, 18, 80000),

-- Registros 221-230
('2024-10-27 12:20:00', 'Domingo', 'Entregado', 3, 1, 'TARJETA_CREDITO', 121, 23, 171000),
('2024-10-28 18:45:00', 'Lunes', 'Pendiente', 1, 3, 'EFECTIVO', 122, 27, 29000),
('2024-10-29 13:50:00', 'Martes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 123, 21, 130000),
('2024-10-30 19:35:00', 'Miércoles', 'En Preparación', 4, 2, 'PAYPAL', 124, 17, 152000),
('2024-10-31 14:15:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 125, 30, 18000),
('2024-11-01 12:50:00', 'Viernes', 'Completado', 3, 3, 'TARJETA_CREDITO', 126, 20, 276000),
('2024-11-02 20:30:00', 'Sábado', 'Entregado', 2, 1, 'EFECTIVO', 127, 19, 156000),
('2024-11-03 13:40:00', 'Domingo', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 128, 28, 14000),
('2024-11-04 19:50:00', 'Lunes', 'Entregado', 4, 1, 'PAYPAL', 129, 16, 208000),
('2024-11-05 14:25:00', 'Martes', 'En Preparación', 2, 3, 'TRANSFERENCIA', 130, 24, 130000),

-- Registros 231-240
('2024-11-06 12:30:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 131, 22, 177000),
('2024-11-07 18:55:00', 'Jueves', 'Completado', 1, 2, 'EFECTIVO', 132, 26, 33000),
('2024-11-08 13:20:00', 'Viernes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 133, 21, 130000),
('2024-11-09 19:40:00', 'Sábado', 'Pendiente', 4, 3, 'PAYPAL', 134, 23, 228000),
('2024-11-10 14:35:00', 'Domingo', 'Entregado', 1, 1, 'TRANSFERENCIA', 135, 25, 31000),
('2024-11-11 12:15:00', 'Lunes', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 136, 19, 234000),
('2024-11-12 20:45:00', 'Martes', 'Entregado', 2, 1, 'EFECTIVO', 137, 20, 184000),
('2024-11-13 13:30:00', 'Miércoles', 'Completado', 1, 3, 'TARJETA_DEBITO', 138, 29, 22000),
('2024-11-14 19:25:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 139, 18, 160000),
('2024-11-15 14:50:00', 'Viernes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 140, 17, 76000),

-- Registros 241-250
('2024-11-16 12:40:00', 'Sábado', 'Entregado', 3, 1, 'TARJETA_CREDITO', 141, 24, 195000),
('2024-11-17 18:25:00', 'Domingo', 'En Preparación', 1, 3, 'EFECTIVO', 142, 27, 29000),
('2024-11-18 13:45:00', 'Lunes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 143, 22, 118000),
('2024-11-19 19:50:00', 'Martes', 'Completado', 4, 2, 'PAYPAL', 144, 16, 208000),
('2024-11-20 14:30:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 145, 28, 14000),
('2024-11-21 12:20:00', 'Jueves', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 146, 21, 195000),
('2024-11-22 20:35:00', 'Viernes', 'Entregado', 2, 1, 'EFECTIVO', 147, 23, 114000),
('2024-11-23 13:50:00', 'Sábado', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 148, 25, 31000),
('2024-11-24 19:35:00', 'Domingo', 'Entregado', 4, 1, 'PAYPAL', 149, 19, 312000),
('2024-11-25 14:10:00', 'Lunes', 'Completado', 2, 3, 'TRANSFERENCIA', 150, 18, 80000),

-- Registros 251-260
('2024-11-26 12:50:00', 'Martes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 151, 22, 177000),
('2024-11-27 18:35:00', 'Miércoles', 'Pendiente', 1, 2, 'EFECTIVO', 152, 27, 29000),
('2024-11-28 13:40:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 153, 20, 184000),
('2024-11-29 19:55:00', 'Viernes', 'En Preparación', 4, 3, 'PAYPAL', 154, 16, 208000),
('2024-11-30 14:20:00', 'Sábado', 'Entregado', 1, 1, 'TRANSFERENCIA', 155, 29, 22000),
('2024-12-01 12:45:00', 'Domingo', 'Completado', 3, 2, 'TARJETA_CREDITO', 156, 24, 195000),
('2024-12-02 20:30:00', 'Lunes', 'Entregado', 2, 1, 'EFECTIVO', 157, 23, 114000),
('2024-12-03 13:50:00', 'Martes', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 158, 25, 31000),
('2024-12-04 19:40:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 159, 21, 260000),
('2024-12-05 14:25:00', 'Jueves', 'En Preparación', 2, 2, 'TRANSFERENCIA', 160, 18, 80000),

-- Registros 261-270
('2024-12-06 12:35:00', 'Viernes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 161, 19, 234000),
('2024-12-07 18:50:00', 'Sábado', 'Completado', 1, 3, 'EFECTIVO', 162, 26, 33000),
('2024-12-08 13:30:00', 'Domingo', 'Entregado', 2, 1, 'TARJETA_DEBITO', 163, 22, 118000),
('2024-12-09 19:45:00', 'Lunes', 'Pendiente', 4, 2, 'PAYPAL', 164, 17, 152000),
('2024-12-10 14:15:00', 'Martes', 'Entregado', 1, 1, 'TRANSFERENCIA', 165, 30, 18000),
('2024-12-11 12:55:00', 'Miércoles', 'En Preparación', 3, 3, 'TARJETA_CREDITO', 166, 20, 276000),
('2024-12-12 20:20:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 167, 24, 130000),
('2024-12-13 13:45:00', 'Viernes', 'Completado', 1, 2, 'TARJETA_DEBITO', 168, 28, 14000),
('2024-12-14 19:50:00', 'Sábado', 'Entregado', 4, 1, 'PAYPAL', 169, 23, 228000),
('2024-12-15 14:30:00', 'Domingo', 'Pendiente', 2, 3, 'TRANSFERENCIA', 170, 17, 76000),

-- Registros 271-280
('2024-12-16 12:40:00', 'Lunes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 171, 21, 195000),
('2024-12-17 18:30:00', 'Martes', 'En Preparación', 1, 2, 'EFECTIVO', 172, 27, 29000),
('2024-12-18 13:25:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 173, 19, 156000),
('2024-12-19 19:55:00', 'Jueves', 'Completado', 4, 3, 'PAYPAL', 174, 16, 208000),
('2024-12-20 14:20:00', 'Viernes', 'Entregado', 1, 1, 'TRANSFERENCIA', 175, 25, 31000),
('2024-12-21 12:50:00', 'Sábado', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 176, 22, 177000),
('2024-12-22 20:35:00', 'Domingo', 'Entregado', 2, 1, 'EFECTIVO', 177, 20, 184000),
('2024-12-23 13:40:00', 'Lunes', 'En Preparación', 1, 3, 'TARJETA_DEBITO', 178, 26, 33000),
('2024-12-24 19:45:00', 'Martes', 'Entregado', 4, 1, 'PAYPAL', 179, 24, 260000),
('2024-12-25 14:35:00', 'Miércoles', 'Completado', 2, 2, 'TRANSFERENCIA', 180, 18, 80000),

-- Registros 281-290
('2024-12-26 12:25:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 181, 23, 171000),
('2024-12-27 18:45:00', 'Viernes', 'Pendiente', 1, 3, 'EFECTIVO', 182, 29, 22000),
('2024-12-28 13:50:00', 'Sábado', 'Entregado', 2, 1, 'TARJETA_DEBITO', 183, 21, 130000),
('2024-12-29 19:40:00', 'Domingo', 'En Preparación', 4, 2, 'PAYPAL', 184, 17, 152000),
('2024-12-30 14:15:00', 'Lunes', 'Entregado', 1, 1, 'TRANSFERENCIA', 185, 28, 14000),
('2024-12-31 12:55:00', 'Martes', 'Completado', 3, 3, 'TARJETA_CREDITO', 186, 19, 234000),
('2025-01-01 20:30:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 187, 22, 118000),
('2025-01-02 13:35:00', 'Jueves', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 188, 27, 29000),
('2025-01-03 19:50:00', 'Viernes', 'Entregado', 4, 1, 'PAYPAL', 189, 20, 368000),
('2025-01-04 14:40:00', 'Sábado', 'En Preparación', 2, 3, 'TRANSFERENCIA', 190, 16, 104000),

-- Registros 291-300
('2025-01-05 12:30:00', 'Domingo', 'Entregado', 3, 1, 'TARJETA_CREDITO', 191, 24, 195000),
('2025-01-06 18:55:00', 'Lunes', 'Completado', 1, 2, 'EFECTIVO', 192, 25, 31000),
('2025-01-07 13:20:00', 'Martes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 193, 23, 114000),
('2025-01-08 19:45:00', 'Miércoles', 'Pendiente', 4, 3, 'PAYPAL', 194, 18, 160000),
('2025-01-09 14:25:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 195, 30, 18000),
('2025-01-10 12:50:00', 'Viernes', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 196, 21, 195000),
('2025-01-11 20:40:00', 'Sábado', 'Entregado', 2, 1, 'EFECTIVO', 197, 19, 156000),
('2025-01-12 13:45:00', 'Domingo', 'Completado', 1, 3, 'TARJETA_DEBITO', 198, 26, 33000),
('2025-01-13 19:30:00', 'Lunes', 'Entregado', 4, 1, 'PAYPAL', 199, 22, 236000),
('2025-01-14 14:20:00', 'Martes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 200, 17, 76000),

-- Registros 301-310
('2025-01-18 12:45:00', 'Sábado', 'Entregado', 3, 1, 'TARJETA_CREDITO', 111, 20, 276000),
('2025-01-24 18:35:00', 'Viernes', 'En Preparación', 1, 3, 'EFECTIVO', 112, 27, 29000),
('2025-01-29 13:50:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 113, 23, 114000),
('2025-02-05 19:40:00', 'Miércoles', 'Completado', 4, 2, 'PAYPAL', 114, 16, 208000),
('2025-02-11 14:30:00', 'Martes', 'Entregado', 1, 1, 'TRANSFERENCIA', 115, 29, 22000),
('2025-02-18 12:20:00', 'Martes', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 116, 24, 195000),
('2025-02-25 20:45:00', 'Martes', 'Entregado', 2, 1, 'EFECTIVO', 117, 21, 130000),
('2025-03-04 13:35:00', 'Martes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 118, 28, 14000),
('2025-03-12 19:55:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 119, 19, 312000),
('2025-03-19 14:25:00', 'Miércoles', 'Completado', 2, 3, 'TRANSFERENCIA', 120, 18, 80000),

-- Registros 311-320
('2025-03-26 12:40:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 121, 22, 177000),
('2025-04-02 18:50:00', 'Miércoles', 'Pendiente', 1, 2, 'EFECTIVO', 122, 26, 33000),
('2025-04-09 13:30:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 123, 20, 184000),
('2025-04-16 19:45:00', 'Miércoles', 'En Preparación', 4, 3, 'PAYPAL', 124, 17, 152000),
('2025-04-23 14:20:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 125, 25, 31000),
('2025-04-30 12:35:00', 'Miércoles', 'Completado', 3, 2, 'TARJETA_CREDITO', 126, 21, 195000),
('2025-05-07 20:50:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 127, 23, 114000),
('2025-05-14 13:40:00', 'Miércoles', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 128, 29, 22000),
('2025-05-21 19:35:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 129, 24, 260000),
('2025-05-28 14:30:00', 'Miércoles', 'En Preparación', 2, 2, 'TRANSFERENCIA', 130, 18, 80000),

-- Registros 321-330
('2025-06-04 12:25:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 131, 19, 234000),
('2025-06-11 18:45:00', 'Miércoles', 'Completado', 1, 3, 'EFECTIVO', 132, 27, 29000),
('2025-06-18 13:50:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 133, 22, 118000),
('2025-06-25 19:40:00', 'Miércoles', 'Pendiente', 4, 2, 'PAYPAL', 134, 16, 208000),
('2025-07-02 14:35:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 135, 28, 14000),
('2025-07-09 12:50:00', 'Miércoles', 'En Preparación', 3, 3, 'TARJETA_CREDITO', 136, 20, 276000),
('2025-07-16 20:30:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 137, 23, 114000),
('2025-07-23 13:45:00', 'Miércoles', 'Completado', 1, 2, 'TARJETA_DEBITO', 138, 25, 31000),
('2025-07-30 19:50:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 139, 21, 260000),
('2025-08-06 14:20:00', 'Miércoles', 'Pendiente', 2, 3, 'TRANSFERENCIA', 140, 17, 76000),

-- Registros 331-340
('2025-08-13 12:40:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 141, 24, 195000),
('2025-08-20 18:35:00', 'Miércoles', 'En Preparación', 1, 2, 'EFECTIVO', 142, 26, 33000),
('2025-08-27 13:30:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 143, 19, 156000),
('2025-09-03 19:55:00', 'Miércoles', 'Completado', 4, 3, 'PAYPAL', 144, 22, 176000),
('2025-09-10 14:25:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 145, 30, 18000),
('2025-09-17 12:50:00', 'Miércoles', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 146, 21, 195000),
('2025-09-24 20:40:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 147, 20, 184000),
('2025-10-01 13:35:00', 'Miércoles', 'En Preparación', 1, 3, 'TARJETA_DEBITO', 148, 28, 14000),
('2025-10-08 19:45:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 149, 23, 228000),
('2025-10-15 14:30:00', 'Miércoles', 'Completado', 2, 2, 'TRANSFERENCIA', 150, 18, 80000),

-- Registros 341-350
('2025-10-22 12:35:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 151, 19, 234000),
('2025-10-29 18:50:00', 'Miércoles', 'Pendiente', 1, 3, 'EFECTIVO', 152, 27, 29000),
('2025-11-05 13:40:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 153, 24, 130000),
('2025-11-12 19:35:00', 'Miércoles', 'En Preparación', 4, 2, 'PAYPAL', 154, 17, 152000),
('2025-11-19 14:20:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 155, 29, 22000),
('2025-11-26 12:45:00', 'Miércoles', 'Completado', 3, 3, 'TARJETA_CREDITO', 156, 22, 177000),
('2025-12-03 20:30:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 157, 23, 114000),
('2025-12-10 13:50:00', 'Miércoles', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 158, 25, 31000),
('2025-12-17 19:40:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 159, 16, 208000),
('2025-12-24 14:25:00', 'Miércoles', 'En Preparación', 2, 3, 'TRANSFERENCIA', 160, 21, 130000),

-- Registros 351-360
('2024-10-18 12:30:00', 'Viernes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 161, 20, 276000),
('2024-10-19 18:45:00', 'Sábado', 'Completado', 1, 2, 'EFECTIVO', 162, 28, 14000),
('2024-10-20 13:35:00', 'Domingo', 'Entregado', 2, 1, 'TARJETA_DEBITO', 163, 22, 118000),
('2024-10-21 19:50:00', 'Lunes', 'Pendiente', 4, 3, 'PAYPAL', 164, 17, 152000),
('2024-10-22 14:20:00', 'Martes', 'Entregado', 1, 1, 'TRANSFERENCIA', 165, 29, 22000),
('2024-10-23 12:40:00', 'Miércoles', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 166, 24, 195000),
('2024-10-24 20:35:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 167, 19, 156000),
('2024-10-25 13:50:00', 'Viernes', 'Completado', 1, 3, 'TARJETA_DEBITO', 168, 26, 33000),
('2024-10-26 19:40:00', 'Sábado', 'Entregado', 4, 1, 'PAYPAL', 169, 23, 228000),
('2024-10-27 14:25:00', 'Domingo', 'Pendiente', 2, 2, 'TRANSFERENCIA', 170, 18, 80000),

-- Registros 361-370
('2024-10-28 12:35:00', 'Lunes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 171, 21, 195000),
('2024-10-29 18:50:00', 'Martes', 'En Preparación', 1, 3, 'EFECTIVO', 172, 27, 29000),
('2024-10-30 13:30:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 173, 20, 184000),
('2024-10-31 19:45:00', 'Jueves', 'Completado', 4, 2, 'PAYPAL', 174, 16, 208000),
('2024-11-01 14:15:00', 'Viernes', 'Entregado', 1, 1, 'TRANSFERENCIA', 175, 25, 31000),
('2024-11-02 12:50:00', 'Sábado', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 176, 19, 234000),
('2024-11-03 20:30:00', 'Domingo', 'Entregado', 2, 1, 'EFECTIVO', 177, 24, 130000),
('2024-11-04 13:45:00', 'Lunes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 178, 30, 18000),
('2024-11-05 19:35:00', 'Martes', 'Entregado', 4, 1, 'PAYPAL', 179, 22, 236000),
('2024-11-06 14:20:00', 'Miércoles', 'Completado', 2, 3, 'TRANSFERENCIA', 180, 17, 76000),

-- Registros 371-380
('2024-11-07 12:40:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 181, 23, 171000),
('2024-11-08 18:35:00', 'Viernes', 'Pendiente', 1, 2, 'EFECTIVO', 182, 28, 14000),
('2024-11-09 13:50:00', 'Sábado', 'Entregado', 2, 1, 'TARJETA_DEBITO', 183, 21, 130000),
('2024-11-10 19:55:00', 'Domingo', 'En Preparación', 4, 3, 'PAYPAL', 184, 18, 160000),
('2024-11-11 14:25:00', 'Lunes', 'Entregado', 1, 1, 'TRANSFERENCIA', 185, 27, 29000),
('2024-11-12 12:30:00', 'Martes', 'Completado', 3, 2, 'TARJETA_CREDITO', 186, 20, 276000),
('2024-11-13 20:45:00', 'Miércoles', 'Entregado', 2, 1, 'EFECTIVO', 187, 19, 156000),
('2024-11-14 13:40:00', 'Jueves', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 188, 25, 31000),
('2024-11-15 19:50:00', 'Viernes', 'Entregado', 4, 1, 'PAYPAL', 189, 16, 208000),
('2024-11-16 14:30:00', 'Sábado', 'En Preparación', 2, 2, 'TRANSFERENCIA', 190, 24, 130000),

-- Registros 381-390
('2024-11-17 12:25:00', 'Domingo', 'Entregado', 3, 1, 'TARJETA_CREDITO', 191, 22, 177000),
('2024-11-18 18:40:00', 'Lunes', 'Completado', 1, 3, 'EFECTIVO', 192, 26, 33000),
('2024-11-19 13:35:00', 'Martes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 193, 21, 130000),
('2024-11-20 19:50:00', 'Miércoles', 'Pendiente', 4, 2, 'PAYPAL', 194, 17, 152000),
('2024-11-21 14:20:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 195, 29, 22000),
('2024-11-22 12:45:00', 'Viernes', 'En Preparación', 3, 3, 'TARJETA_CREDITO', 196, 23, 171000),
('2024-11-23 20:35:00', 'Sábado', 'Entregado', 2, 1, 'EFECTIVO', 197, 20, 184000),
('2024-11-24 13:50:00', 'Domingo', 'Completado', 1, 2, 'TARJETA_DEBITO', 198, 28, 14000),
('2024-11-25 19:40:00', 'Lunes', 'Entregado', 4, 1, 'PAYPAL', 199, 24, 260000),
('2024-11-26 14:30:00', 'Martes', 'Pendiente', 2, 3, 'TRANSFERENCIA', 200, 18, 80000),

-- Registros 391-400
('2024-11-27 12:35:00', 'Miércoles', 'Entregado', 3, 1, 'TARJETA_CREDITO', 121, 19, 234000),
('2024-11-28 18:50:00', 'Jueves', 'En Preparación', 1, 2, 'EFECTIVO', 122, 27, 29000),
('2024-11-29 13:45:00', 'Viernes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 123, 22, 118000),
('2024-11-30 19:55:00', 'Sábado', 'Completado', 4, 3, 'PAYPAL', 124, 16, 208000),
('2024-12-01 14:20:00', 'Domingo', 'Entregado', 1, 1, 'TRANSFERENCIA', 125, 30, 18000),
('2024-12-02 12:40:00', 'Lunes', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 126, 21, 195000),
('2024-12-03 20:35:00', 'Martes', 'Entregado', 2, 1, 'EFECTIVO', 127, 23, 114000),
('2024-12-04 13:50:00', 'Miércoles', 'En Preparación', 1, 3, 'TARJETA_DEBITO', 128, 25, 31000),
('2024-12-05 19:45:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 129, 19, 312000),
('2024-12-06 14:25:00', 'Viernes', 'Completado', 2, 2, 'TRANSFERENCIA', 130, 18, 80000),

-- Registros 401-410
('2024-12-07 12:30:00', 'Sábado', 'Entregado', 3, 1, 'TARJETA_CREDITO', 131, 24, 195000),
('2024-12-08 18:45:00', 'Domingo', 'Pendiente', 1, 3, 'EFECTIVO', 132, 26, 33000),
('2024-12-09 13:40:00', 'Lunes', 'Entregado', 2, 1, 'TARJETA_DEBITO', 133, 20, 184000),
('2024-12-10 19:50:00', 'Martes', 'En Preparación', 4, 2, 'PAYPAL', 134, 17, 152000),
('2024-12-11 14:30:00', 'Miércoles', 'Entregado', 1, 1, 'TRANSFERENCIA', 135, 28, 14000),
('2024-12-12 12:35:00', 'Jueves', 'Completado', 3, 3, 'TARJETA_CREDITO', 136, 22, 177000),
('2024-12-13 20:50:00', 'Viernes', 'Entregado', 2, 1, 'EFECTIVO', 137, 21, 130000),
('2024-12-14 13:45:00', 'Sábado', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 138, 29, 22000),
('2024-12-15 19:40:00', 'Domingo', 'Entregado', 4, 1, 'PAYPAL', 139, 23, 228000),
('2024-12-16 14:20:00', 'Lunes', 'En Preparación', 2, 3, 'TRANSFERENCIA', 140, 18, 80000),

-- Registros 411-420
('2024-12-17 12:45:00', 'Martes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 141, 19, 234000),
('2024-12-18 18:35:00', 'Miércoles', 'Completado', 1, 2, 'EFECTIVO', 142, 27, 29000),
('2024-12-19 13:50:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 143, 24, 130000),
('2024-12-20 19:55:00', 'Viernes', 'Pendiente', 4, 3, 'PAYPAL', 144, 16, 208000),
('2024-12-21 14:25:00', 'Sábado', 'Entregado', 1, 1, 'TRANSFERENCIA', 145, 25, 31000),
('2024-12-22 12:40:00', 'Domingo', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 146, 20, 276000),
('2024-12-23 20:30:00', 'Lunes', 'Entregado', 2, 1, 'EFECTIVO', 147, 23, 114000),
('2024-12-24 13:45:00', 'Martes', 'Completado', 1, 3, 'TARJETA_DEBITO', 148, 28, 14000),
('2024-12-25 19:50:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 149, 22, 236000),
('2024-12-26 14:30:00', 'Jueves', 'Pendiente', 2, 2, 'TRANSFERENCIA', 150, 17, 76000),

-- Registros 421-430
('2024-12-27 12:35:00', 'Viernes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 151, 21, 195000),
('2024-12-28 18:50:00', 'Sábado', 'En Preparación', 1, 3, 'EFECTIVO', 152, 26, 33000),
('2024-12-29 13:40:00', 'Domingo', 'Entregado', 2, 1, 'TARJETA_DEBITO', 153, 19, 156000),
('2024-12-30 19:45:00', 'Lunes', 'Completado', 4, 2, 'PAYPAL', 154, 18, 160000),
('2024-12-31 14:20:00', 'Martes', 'Entregado', 1, 1, 'TRANSFERENCIA', 155, 29, 22000),
('2025-01-01 12:50:00', 'Miércoles', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 156, 24, 195000),
('2025-01-02 20:35:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 157, 20, 184000),
('2025-01-03 13:45:00', 'Viernes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 158, 27, 29000),
('2025-01-04 19:50:00', 'Sábado', 'Entregado', 4, 1, 'PAYPAL', 159, 23, 228000),
('2025-01-05 14:25:00', 'Domingo', 'Completado', 2, 3, 'TRANSFERENCIA', 160, 18, 80000),

-- Registros 431-440
('2025-01-10 12:40:00', 'Viernes', 'Entregado', 3, 1, 'TARJETA_CREDITO', 161, 22, 177000),
('2025-01-16 18:35:00', 'Jueves', 'Pendiente', 1, 2, 'EFECTIVO', 162, 28, 14000),
('2025-01-22 13:50:00', 'Miércoles', 'Entregado', 2, 1, 'TARJETA_DEBITO', 163, 21, 130000),
('2025-01-28 19:45:00', 'Martes', 'En Preparación', 4, 3, 'PAYPAL', 164, 17, 152000),
('2025-02-04 14:30:00', 'Martes', 'Entregado', 1, 1, 'TRANSFERENCIA', 165, 30, 18000),
('2025-02-10 12:35:00', 'Lunes', 'Completado', 3, 2, 'TARJETA_CREDITO', 166, 19, 234000),
('2025-02-17 20:50:00', 'Lunes', 'Entregado', 2, 1, 'EFECTIVO', 167, 24, 130000),
('2025-02-24 13:40:00', 'Lunes', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 168, 25, 31000),
('2025-03-05 19:55:00', 'Miércoles', 'Entregado', 4, 1, 'PAYPAL', 169, 16, 208000),
('2025-03-13 14:20:00', 'Jueves', 'En Preparación', 2, 2, 'TRANSFERENCIA', 170, 23, 118000),

-- Registros 441-450
('2025-03-20 12:45:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 171, 20, 276000),
('2025-03-27 18:40:00', 'Jueves', 'Completado', 1, 3, 'EFECTIVO', 172, 26, 33000),
('2025-04-03 13:35:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 173, 22, 118000),
('2025-04-10 19:50:00', 'Jueves', 'Pendiente', 4, 2, 'PAYPAL', 174, 18, 160000),
('2025-04-17 14:25:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 175, 27, 29000),
('2025-04-24 12:50:00', 'Jueves', 'En Preparación', 3, 3, 'TARJETA_CREDITO', 176, 21, 195000),
('2025-05-01 20:35:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 177, 19, 156000),
('2025-05-08 13:40:00', 'Jueves', 'Completado', 1, 2, 'TARJETA_DEBITO', 178, 28, 14000),
('2025-05-15 19:45:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 179, 24, 260000),
('2025-05-22 14:30:00', 'Jueves', 'Pendiente', 2, 3, 'TRANSFERENCIA', 180, 17, 76000),

-- Registros 451-460
('2025-05-29 12:35:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 181, 23, 171000),
('2025-06-05 18:50:00', 'Jueves', 'En Preparación', 1, 2, 'EFECTIVO', 182, 29, 22000),
('2025-06-12 13:45:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 183, 20, 184000),
('2025-06-19 19:40:00', 'Jueves', 'Completado', 4, 3, 'PAYPAL', 184, 16, 208000),
('2025-06-26 14:25:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 185, 25, 31000),
('2025-07-03 12:50:00', 'Jueves', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 186, 22, 177000),
('2025-07-10 20:40:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 187, 21, 130000),
('2025-07-17 13:35:00', 'Jueves', 'En Preparación', 1, 3, 'TARJETA_DEBITO', 188, 26, 33000),
('2025-07-24 19:50:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 189, 19, 312000),
('2025-07-31 14:20:00', 'Jueves', 'Completado', 2, 2, 'TRANSFERENCIA', 190, 18, 80000),

-- Registros 461-470
('2025-08-07 12:45:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 191, 24, 195000),
('2025-08-14 18:35:00', 'Jueves', 'Pendiente', 1, 3, 'EFECTIVO', 192, 27, 29000),
('2025-08-21 13:50:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 193, 23, 114000),
('2025-08-28 19:45:00', 'Jueves', 'En Preparación', 4, 2, 'PAYPAL', 194, 17, 152000),
('2025-09-04 14:30:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 195, 29, 22000),
('2025-09-11 12:40:00', 'Jueves', 'Completado', 3, 3, 'TARJETA_CREDITO', 196, 20, 276000),
('2025-09-18 20:35:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 197, 22, 118000),
('2025-09-25 13:45:00', 'Jueves', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 198, 28, 14000),
('2025-10-02 19:50:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 199, 21, 260000),
('2025-10-09 14:25:00', 'Jueves', 'En Preparación', 2, 3, 'TRANSFERENCIA', 200, 16, 104000),

-- Registros 471-480
('2025-10-16 12:35:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 131, 19, 234000),
('2025-10-23 18:50:00', 'Jueves', 'Completado', 1, 2, 'EFECTIVO', 132, 25, 31000),
('2025-10-30 13:40:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 133, 24, 130000),
('2025-11-06 19:45:00', 'Jueves', 'Pendiente', 4, 3, 'PAYPAL', 134, 18, 160000),
('2025-11-13 14:30:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 135, 30, 18000),
('2025-11-20 12:50:00', 'Jueves', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 136, 23, 171000),
('2025-11-27 20:40:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 137, 21, 130000),
('2025-12-04 13:45:00', 'Jueves', 'Completado', 1, 3, 'TARJETA_DEBITO', 138, 26, 33000),
('2025-12-11 19:35:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 139, 22, 236000),
('2025-12-18 14:20:00', 'Jueves', 'Pendiente', 2, 2, 'TRANSFERENCIA', 140, 17, 76000),

-- Registros 481-490
('2025-12-25 12:45:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 141, 20, 276000),
('2026-01-01 18:35:00', 'Jueves', 'En Preparación', 1, 3, 'EFECTIVO', 142, 27, 29000),
('2026-01-08 13:50:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 143, 19, 156000),
('2026-01-15 19:40:00', 'Jueves', 'Completado', 4, 2, 'PAYPAL', 144, 16, 208000),
('2026-01-22 14:25:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 145, 28, 14000),
('2026-01-29 12:50:00', 'Jueves', 'Pendiente', 3, 3, 'TARJETA_CREDITO', 146, 24, 195000),
('2026-02-05 20:35:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 147, 23, 114000),
('2026-02-12 13:45:00', 'Jueves', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 148, 25, 31000),
('2026-02-19 19:50:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 149, 21, 260000),
('2026-02-26 14:30:00', 'Jueves', 'Completado', 2, 3, 'TRANSFERENCIA', 150, 18, 80000),

-- Registros 491-500
('2026-03-05 12:40:00', 'Jueves', 'Entregado', 3, 1, 'TARJETA_CREDITO', 151, 22, 177000),
('2026-03-12 18:50:00', 'Jueves', 'Pendiente', 1, 2, 'EFECTIVO', 152, 26, 33000),
('2026-03-19 13:35:00', 'Jueves', 'Entregado', 2, 1, 'TARJETA_DEBITO', 153, 20, 184000),
('2026-03-26 19:45:00', 'Jueves', 'En Preparación', 4, 3, 'PAYPAL', 154, 17, 152000),
('2026-04-02 14:20:00', 'Jueves', 'Entregado', 1, 1, 'TRANSFERENCIA', 155, 29, 22000),
('2026-04-09 12:50:00', 'Jueves', 'Completado', 3, 2, 'TARJETA_CREDITO', 156, 19, 234000),
('2026-04-16 20:40:00', 'Jueves', 'Entregado', 2, 1, 'EFECTIVO', 157, 23, 114000),
('2026-04-23 13:45:00', 'Jueves', 'Pendiente', 1, 3, 'TARJETA_DEBITO', 158, 28, 14000),
('2026-04-30 19:35:00', 'Jueves', 'Entregado', 4, 1, 'PAYPAL', 159, 24, 260000),
('2026-05-07 14:25:00', 'Jueves', 'En Preparación', 2, 2, 'TRANSFERENCIA', 160, 21, 130000),

-- Registros 501-510 (RECOJO_TIENDA)
('2024-10-19 12:40:00', 'Sábado', 'Entregado', 3, 2, 'TARJETA_CREDITO', 161, 20, 276000),
('2024-10-20 18:35:00', 'Domingo', 'Completado', 1, 2, 'EFECTIVO', 162, 28, 14000),
('2024-10-21 13:50:00', 'Lunes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 163, 22, 118000),
('2024-10-22 19:45:00', 'Martes', 'Pendiente', 4, 2, 'PAYPAL', 164, 17, 152000),
('2024-10-23 14:30:00', 'Miércoles', 'Entregado', 1, 2, 'TRANSFERENCIA', 165, 29, 22000),
('2024-10-24 12:45:00', 'Jueves', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 166, 24, 195000),
('2024-10-25 20:40:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 167, 19, 156000),
('2024-10-26 13:35:00', 'Sábado', 'Completado', 1, 2, 'TARJETA_DEBITO', 168, 26, 33000),
('2024-10-27 19:50:00', 'Domingo', 'Entregado', 4, 2, 'PAYPAL', 169, 23, 228000),
('2024-10-28 14:25:00', 'Lunes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 170, 18, 80000),

-- Registros 511-520 (RECOJO_TIENDA)
('2024-10-29 12:35:00', 'Martes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 171, 21, 195000),
('2024-10-30 18:50:00', 'Miércoles', 'En Preparación', 1, 2, 'EFECTIVO', 172, 27, 29000),
('2024-10-31 13:40:00', 'Jueves', 'Entregado', 2, 2, 'TARJETA_DEBITO', 173, 20, 184000),
('2024-11-01 19:45:00', 'Viernes', 'Completado', 4, 2, 'PAYPAL', 174, 16, 208000),
('2024-11-02 14:20:00', 'Sábado', 'Entregado', 1, 2, 'TRANSFERENCIA', 175, 25, 31000),
('2024-11-03 12:50:00', 'Domingo', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 176, 19, 234000),
('2024-11-04 20:35:00', 'Lunes', 'Entregado', 2, 2, 'EFECTIVO', 177, 24, 130000),
('2024-11-05 13:45:00', 'Martes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 178, 30, 18000),
('2024-11-06 19:40:00', 'Miércoles', 'Entregado', 4, 2, 'PAYPAL', 179, 22, 236000),
('2024-11-07 14:30:00', 'Jueves', 'Completado', 2, 2, 'TRANSFERENCIA', 180, 17, 76000),

-- Registros 521-530 (RECOJO_TIENDA)
('2024-11-08 12:40:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 181, 23, 171000),
('2024-11-09 18:35:00', 'Sábado', 'Pendiente', 1, 2, 'EFECTIVO', 182, 28, 14000),
('2024-11-10 13:50:00', 'Domingo', 'Entregado', 2, 2, 'TARJETA_DEBITO', 183, 21, 130000),
('2024-11-11 19:55:00', 'Lunes', 'En Preparación', 4, 2, 'PAYPAL', 184, 18, 160000),
('2024-11-12 14:25:00', 'Martes', 'Entregado', 1, 2, 'TRANSFERENCIA', 185, 27, 29000),
('2024-11-13 12:30:00', 'Miércoles', 'Completado', 3, 2, 'TARJETA_CREDITO', 186, 20, 276000),
('2024-11-14 20:45:00', 'Jueves', 'Entregado', 2, 2, 'EFECTIVO', 187, 19, 156000),
('2024-11-15 13:40:00', 'Viernes', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 188, 25, 31000),
('2024-11-16 19:50:00', 'Sábado', 'Entregado', 4, 2, 'PAYPAL', 189, 16, 208000),
('2024-11-17 14:35:00', 'Domingo', 'En Preparación', 2, 2, 'TRANSFERENCIA', 190, 24, 130000),

-- Registros 531-540 (RECOJO_TIENDA)
('2024-11-18 12:25:00', 'Lunes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 191, 22, 177000),
('2024-11-19 18:40:00', 'Martes', 'Completado', 1, 2, 'EFECTIVO', 192, 26, 33000),
('2024-11-20 13:35:00', 'Miércoles', 'Entregado', 2, 2, 'TARJETA_DEBITO', 193, 21, 130000),
('2024-11-21 19:50:00', 'Jueves', 'Pendiente', 4, 2, 'PAYPAL', 194, 17, 152000),
('2024-11-22 14:20:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 195, 29, 22000),
('2024-11-23 12:45:00', 'Sábado', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 196, 23, 171000),
('2024-11-24 20:35:00', 'Domingo', 'Entregado', 2, 2, 'EFECTIVO', 197, 20, 184000),
('2024-11-25 13:50:00', 'Lunes', 'Completado', 1, 2, 'TARJETA_DEBITO', 198, 28, 14000),
('2024-11-26 19:40:00', 'Martes', 'Entregado', 4, 2, 'PAYPAL', 199, 24, 260000),
('2024-11-27 14:30:00', 'Miércoles', 'Pendiente', 2, 2, 'TRANSFERENCIA', 200, 18, 80000),

-- Registros 541-550 (RECOJO_TIENDA)
('2024-11-28 12:35:00', 'Jueves', 'Entregado', 3, 2, 'TARJETA_CREDITO', 121, 19, 234000),
('2024-11-29 18:50:00', 'Viernes', 'En Preparación', 1, 2, 'EFECTIVO', 122, 27, 29000),
('2024-11-30 13:45:00', 'Sábado', 'Entregado', 2, 2, 'TARJETA_DEBITO', 123, 22, 118000),
('2024-12-01 19:55:00', 'Domingo', 'Completado', 4, 2, 'PAYPAL', 124, 16, 208000),
('2024-12-02 14:20:00', 'Lunes', 'Entregado', 1, 2, 'TRANSFERENCIA', 125, 30, 18000),
('2024-12-03 12:40:00', 'Martes', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 126, 21, 195000),
('2024-12-04 20:35:00', 'Miércoles', 'Entregado', 2, 2, 'EFECTIVO', 127, 23, 114000),
('2024-12-05 13:50:00', 'Jueves', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 128, 25, 31000),
('2024-12-06 19:45:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 129, 19, 312000),
('2024-12-07 14:25:00', 'Sábado', 'Completado', 2, 2, 'TRANSFERENCIA', 130, 18, 80000),

-- Registros 551-560 (RECOJO_TIENDA)
('2024-12-08 12:30:00', 'Domingo', 'Entregado', 3, 2, 'TARJETA_CREDITO', 131, 24, 195000),
('2024-12-09 18:45:00', 'Lunes', 'Pendiente', 1, 2, 'EFECTIVO', 132, 26, 33000),
('2024-12-10 13:40:00', 'Martes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 133, 20, 184000),
('2024-12-11 19:50:00', 'Miércoles', 'En Preparación', 4, 2, 'PAYPAL', 134, 17, 152000),
('2024-12-12 14:30:00', 'Jueves', 'Entregado', 1, 2, 'TRANSFERENCIA', 135, 28, 14000),
('2024-12-13 12:35:00', 'Viernes', 'Completado', 3, 2, 'TARJETA_CREDITO', 136, 22, 177000),
('2024-12-14 20:50:00', 'Sábado', 'Entregado', 2, 2, 'EFECTIVO', 137, 21, 130000),
('2024-12-15 13:45:00', 'Domingo', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 138, 29, 22000),
('2024-12-16 19:40:00', 'Lunes', 'Entregado', 4, 2, 'PAYPAL', 139, 23, 228000),
('2024-12-17 14:20:00', 'Martes', 'En Preparación', 2, 2, 'TRANSFERENCIA', 140, 18, 80000),

-- Registros 561-570 (RECOJO_TIENDA)
('2024-12-18 12:45:00', 'Miércoles', 'Entregado', 3, 2, 'TARJETA_CREDITO', 141, 19, 234000),
('2024-12-19 18:35:00', 'Jueves', 'Completado', 1, 2, 'EFECTIVO', 142, 27, 29000),
('2024-12-20 13:50:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 143, 24, 130000),
('2024-12-21 19:55:00', 'Sábado', 'Pendiente', 4, 2, 'PAYPAL', 144, 16, 208000),
('2024-12-22 14:25:00', 'Domingo', 'Entregado', 1, 2, 'TRANSFERENCIA', 145, 25, 31000),
('2024-12-23 12:40:00', 'Lunes', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 146, 20, 276000),
('2024-12-24 20:30:00', 'Martes', 'Entregado', 2, 2, 'EFECTIVO', 147, 23, 114000),
('2024-12-25 13:45:00', 'Miércoles', 'Completado', 1, 2, 'TARJETA_DEBITO', 148, 28, 14000),
('2024-12-26 19:50:00', 'Jueves', 'Entregado', 4, 2, 'PAYPAL', 149, 22, 236000),
('2024-12-27 14:30:00', 'Viernes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 150, 17, 76000),

-- Registros 571-580 (RECOJO_TIENDA)
('2024-12-28 12:35:00', 'Sábado', 'Entregado', 3, 2, 'TARJETA_CREDITO', 151, 21, 195000),
('2024-12-29 18:50:00', 'Domingo', 'En Preparación', 1, 2, 'EFECTIVO', 152, 26, 33000),
('2024-12-30 13:40:00', 'Lunes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 153, 19, 156000),
('2024-12-31 19:45:00', 'Martes', 'Completado', 4, 2, 'PAYPAL', 154, 18, 160000),
('2025-01-01 14:20:00', 'Miércoles', 'Entregado', 1, 2, 'TRANSFERENCIA', 155, 29, 22000),
('2025-01-02 12:50:00', 'Jueves', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 156, 24, 195000),
('2025-01-03 20:35:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 157, 20, 184000),
('2025-01-04 13:45:00', 'Sábado', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 158, 27, 29000),
('2025-01-05 19:50:00', 'Domingo', 'Entregado', 4, 2, 'PAYPAL', 159, 23, 228000),
('2025-01-06 14:25:00', 'Lunes', 'Completado', 2, 2, 'TRANSFERENCIA', 160, 18, 80000),

-- Registros 581-590 (RECOJO_TIENDA)
('2025-01-11 12:40:00', 'Sábado', 'Entregado', 3, 2, 'TARJETA_CREDITO', 161, 22, 177000),
('2025-01-17 18:35:00', 'Viernes', 'Pendiente', 1, 2, 'EFECTIVO', 162, 28, 14000),
('2025-01-23 13:50:00', 'Jueves', 'Entregado', 2, 2, 'TARJETA_DEBITO', 163, 21, 130000),
('2025-01-29 19:45:00', 'Miércoles', 'En Preparación', 4, 2, 'PAYPAL', 164, 17, 152000),
('2025-02-05 14:30:00', 'Miércoles', 'Entregado', 1, 2, 'TRANSFERENCIA', 165, 30, 18000),
('2025-02-11 12:35:00', 'Martes', 'Completado', 3, 2, 'TARJETA_CREDITO', 166, 19, 234000),
('2025-02-18 20:50:00', 'Martes', 'Entregado', 2, 2, 'EFECTIVO', 167, 24, 130000),
('2025-02-25 13:40:00', 'Martes', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 168, 25, 31000),
('2025-03-06 19:55:00', 'Jueves', 'Entregado', 4, 2, 'PAYPAL', 169, 16, 208000),
('2025-03-14 14:20:00', 'Viernes', 'En Preparación', 2, 2, 'TRANSFERENCIA', 170, 23, 118000),

-- Registros 591-600 (RECOJO_TIENDA)
('2025-03-21 12:45:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 171, 20, 276000),
('2025-03-28 18:40:00', 'Viernes', 'Completado', 1, 2, 'EFECTIVO', 172, 26, 33000),
('2025-04-04 13:35:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 173, 22, 118000),
('2025-04-11 19:50:00', 'Viernes', 'Pendiente', 4, 2, 'PAYPAL', 174, 18, 160000),
('2025-04-18 14:25:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 175, 27, 29000),
('2025-04-25 12:50:00', 'Viernes', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 176, 21, 195000),
('2025-05-02 20:35:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 177, 19, 156000),
('2025-05-09 13:40:00', 'Viernes', 'Completado', 1, 2, 'TARJETA_DEBITO', 178, 28, 14000),
('2025-05-16 19:45:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 179, 24, 260000),
('2025-05-23 14:30:00', 'Viernes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 180, 17, 76000),

-- Registros 601-610 (RECOJO_TIENDA)
('2025-05-30 12:35:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 181, 23, 171000),
('2025-06-06 18:50:00', 'Viernes', 'En Preparación', 1, 2, 'EFECTIVO', 182, 29, 22000),
('2025-06-13 13:45:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 183, 20, 184000),
('2025-06-20 19:40:00', 'Viernes', 'Completado', 4, 2, 'PAYPAL', 184, 16, 208000),
('2025-06-27 14:25:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 185, 25, 31000),
('2025-07-04 12:50:00', 'Viernes', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 186, 22, 177000),
('2025-07-11 20:40:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 187, 21, 130000),
('2025-07-18 13:35:00', 'Viernes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 188, 26, 33000),
('2025-07-25 19:50:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 189, 19, 312000),
('2025-08-01 14:20:00', 'Viernes', 'Completado', 2, 2, 'TRANSFERENCIA', 190, 18, 80000),

-- Registros 611-620 (RECOJO_TIENDA)
('2025-08-08 12:45:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 191, 24, 195000),
('2025-08-15 18:35:00', 'Viernes', 'Pendiente', 1, 2, 'EFECTIVO', 192, 27, 29000),
('2025-08-22 13:50:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 193, 23, 114000),
('2025-08-29 19:45:00', 'Viernes', 'En Preparación', 4, 2, 'PAYPAL', 194, 17, 152000),
('2025-09-05 14:30:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 195, 29, 22000),
('2025-09-12 12:40:00', 'Viernes', 'Completado', 3, 2, 'TARJETA_CREDITO', 196, 20, 276000),
('2025-09-19 20:35:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 197, 22, 118000),
('2025-09-26 13:45:00', 'Viernes', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 198, 28, 14000),
('2025-10-03 19:50:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 199, 21, 260000),
('2025-10-10 14:25:00', 'Viernes', 'En Preparación', 2, 2, 'TRANSFERENCIA', 200, 16, 104000),

-- Registros 621-630 (RECOJO_TIENDA)
('2025-10-17 12:35:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 131, 19, 234000),
('2025-10-24 18:50:00', 'Viernes', 'Completado', 1, 2, 'EFECTIVO', 132, 25, 31000),
('2025-10-31 13:40:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 133, 24, 130000),
('2025-11-07 19:45:00', 'Viernes', 'Pendiente', 4, 2, 'PAYPAL', 134, 18, 160000),
('2025-11-14 14:30:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 135, 30, 18000),
('2025-11-21 12:50:00', 'Viernes', 'En Preparación', 3, 2, 'TARJETA_CREDITO', 136, 23, 171000),
('2025-11-28 20:40:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 137, 21, 130000),
('2025-12-05 13:45:00', 'Viernes', 'Completado', 1, 2, 'TARJETA_DEBITO', 138, 26, 33000),
('2025-12-12 19:35:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 139, 22, 236000),
('2025-12-19 14:20:00', 'Viernes', 'Pendiente', 2, 2, 'TRANSFERENCIA', 140, 17, 76000),

-- Registros 631-640 (RECOJO_TIENDA)
('2025-12-26 12:45:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 141, 20, 276000),
('2026-01-02 18:35:00', 'Viernes', 'En Preparación', 1, 2, 'EFECTIVO', 142, 27, 29000),
('2026-01-09 13:50:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 143, 19, 156000),
('2026-01-16 19:40:00', 'Viernes', 'Completado', 4, 2, 'PAYPAL', 144, 16, 208000),
('2026-01-23 14:25:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 145, 28, 14000),
('2026-01-30 12:50:00', 'Viernes', 'Pendiente', 3, 2, 'TARJETA_CREDITO', 146, 24, 195000),
('2026-02-06 20:35:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 147, 23, 114000),
('2026-02-13 13:45:00', 'Viernes', 'En Preparación', 1, 2, 'TARJETA_DEBITO', 148, 25, 31000),
('2026-02-20 19:50:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 149, 21, 260000),
('2026-02-27 14:30:00', 'Viernes', 'Completado', 2, 2, 'TRANSFERENCIA', 150, 18, 80000),

-- Registros 641-650 (RECOJO_TIENDA)
('2026-03-06 12:40:00', 'Viernes', 'Entregado', 3, 2, 'TARJETA_CREDITO', 151, 22, 177000),
('2026-03-13 18:50:00', 'Viernes', 'Pendiente', 1, 2, 'EFECTIVO', 152, 26, 33000),
('2026-03-20 13:35:00', 'Viernes', 'Entregado', 2, 2, 'TARJETA_DEBITO', 153, 20, 184000),
('2026-03-27 19:45:00', 'Viernes', 'En Preparación', 4, 2, 'PAYPAL', 154, 17, 152000),
('2026-04-03 14:20:00', 'Viernes', 'Entregado', 1, 2, 'TRANSFERENCIA', 155, 29, 22000),
('2026-04-10 12:50:00', 'Viernes', 'Completado', 3, 2, 'TARJETA_CREDITO', 156, 19, 234000),
('2026-04-17 20:40:00', 'Viernes', 'Entregado', 2, 2, 'EFECTIVO', 157, 23, 114000),
('2026-04-24 13:45:00', 'Viernes', 'Pendiente', 1, 2, 'TARJETA_DEBITO', 158, 28, 14000),
('2026-05-01 19:35:00', 'Viernes', 'Entregado', 4, 2, 'PAYPAL', 159, 24, 260000),
('2026-05-08 14:25:00', 'Viernes', 'En Preparación', 2, 2, 'TRANSFERENCIA', 160, 21, 130000);

-- ============================================================================
-- RESUMEN ESTADÍSTICO
-- ============================================================================
-- Total de registros insertados: 650
-- Rango de usuarios (id_user): 1-200 (con repeticiones cíclicas en registros 201-650)
-- Rango de menús (id_menu): 16-30 (15 menús diferentes)
-- Rango de fechas: Octubre 2024 - Mayo 2026
-- Estados de pedidos:
--   - Entregado: ~45%
--   - Completado: ~20%
--   - En Preparación: ~20%
--   - Pendiente: ~15%
-- Tipos de entrega:
--   - 1 (DOMICILIO): ~60% (registros 1-500)
--   - 2 (RECOJO_TIENDA): ~23% (registros 501-650, 150 registros dedicados)
--   - 3 (PARA_LLEVAR): ~17% (parte de registros 1-500)
-- Métodos de pago distribuidos equitativamente:
--   - TARJETA_CREDITO: 20%
--   - EFECTIVO: 20%
--   - TARJETA_DEBITO: 20%
--   - PAYPAL: 20%
--   - TRANSFERENCIA: 20%
-- Cantidades: Entre 1 y 4 unidades por pedido
-- Total calculado: precio_menú × cantidad
-- ============================================================================
