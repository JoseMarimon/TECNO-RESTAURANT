-- =====================================================
-- INSERCIÓN DE MESAS - TECNO-RESTAURANT
-- =====================================================
-- Archivo para insertar 40 mesas de prueba
-- Secciones: ZONA_A, ZONA_B, ZONA_C
-- Disponibilidad: Mayoría en false (ocupadas)
-- =====================================================

-- Inserción de mesas
INSERT INTO mesas (numero_mesa, capacidad, disponible, seccion, precio) VALUES
(1, 2, FALSE, 'ZONA_A', 60000),
(2, 2, FALSE, 'ZONA_A', 60000),
(3, 4, TRUE, 'ZONA_A', 100000),
(4, 4, FALSE, 'ZONA_A', 100000),
(5, 6, FALSE, 'ZONA_A', 140000),
(6, 2, FALSE, 'ZONA_A', 60000),
(7, 4, FALSE, 'ZONA_A', 100000),
(8, 8, TRUE, 'ZONA_A', 200000),
(9, 2, FALSE, 'ZONA_A', 60000),
(10, 4, FALSE, 'ZONA_A', 100000),
(11, 2, FALSE, 'ZONA_B', 80000),
(12, 2, TRUE, 'ZONA_B', 80000),
(13, 4, FALSE, 'ZONA_B', 120000),
(14, 4, FALSE, 'ZONA_B', 120000),
(15, 6, FALSE, 'ZONA_B', 160000),
(16, 2, FALSE, 'ZONA_B', 80000),
(17, 4, FALSE, 'ZONA_B', 120000),
(18, 6, TRUE, 'ZONA_B', 160000),
(19, 8, FALSE, 'ZONA_B', 220000),
(20, 2, FALSE, 'ZONA_B', 80000),
(21, 4, FALSE, 'ZONA_B', 120000),
(22, 2, FALSE, 'ZONA_B', 80000),
(23, 6, FALSE, 'ZONA_B', 160000),
(24, 4, TRUE, 'ZONA_B', 120000),
(25, 2, FALSE, 'ZONA_C', 100000),
(26, 2, FALSE, 'ZONA_C', 100000),
(27, 4, FALSE, 'ZONA_C', 140000),
(28, 4, TRUE, 'ZONA_C', 140000),
(29, 6, FALSE, 'ZONA_C', 180000),
(30, 8, FALSE, 'ZONA_C', 240000),
(31, 2, FALSE, 'ZONA_C', 100000),
(32, 4, FALSE, 'ZONA_C', 140000),
(33, 6, FALSE, 'ZONA_C', 180000),
(34, 2, TRUE, 'ZONA_C', 100000),
(35, 4, FALSE, 'ZONA_C', 140000),
(36, 8, FALSE, 'ZONA_C', 240000),
(37, 2, FALSE, 'ZONA_C', 100000),
(38, 4, FALSE, 'ZONA_C', 140000),
(39, 6, TRUE, 'ZONA_C', 180000),
(40, 10, FALSE, 'ZONA_C', 300000);

-- =====================================================
-- RESUMEN DE INSERCIÓN
-- =====================================================
-- Total de mesas: 40
-- - ZONA_A: 10 mesas (2 disponibles, 8 ocupadas)
-- - ZONA_B: 14 mesas (3 disponibles, 11 ocupadas)
-- - ZONA_C: 16 mesas (3 disponibles, 13 ocupadas)
-- Total disponibles: 8 mesas (20%)
-- Total ocupadas: 32 mesas (80%)
-- Capacidades: 2, 4, 6, 8 y 10 personas
-- =====================================================
