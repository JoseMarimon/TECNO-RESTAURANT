-- =====================================================
-- INSERCIÓN DE MENÚS - TECNO-RESTAURANT
-- =====================================================
-- Archivo para insertar 15 menús de prueba
-- Categorías: Entradas, Platos Principales, Postres, Bebidas
-- =====================================================

-- Inserción de menús
INSERT INTO menus (nombre_de_plato, descripcion, precio, imagen_url, categoria, calificacion_promedio) VALUES
('Ceviche de Camarón', 'Camarones frescos marinados en limón con cebolla morada, cilantro y ají', 52000, '/images/menu/ceviche_camaron.jpg', 'Entradas', 4.5),
('Ensalada César', 'Lechuga romana, crotones, queso parmesano y aderezo césar cremoso', 38000, '/images/menu/ensalada_cesar.jpg', 'Entradas', 4.2),
('Bruschetta Caprese', 'Pan tostado con tomate, mozzarella fresca, albahaca y aceite de oliva', 40000, '/images/menu/bruschetta.jpg', 'Entradas', 4.3),
('Lomo Saltado', 'Tiras de lomo salteadas con cebolla, tomate y papas fritas, acompañado de arroz', 78000, '/images/menu/lomo_saltado.jpg', 'Platos Principales', 4.8),
('Salmón a la Parrilla', 'Filete de salmón a la parrilla con vegetales asados y salsa de mantequilla', 92000, '/images/menu/salmon_parrilla.jpg', 'Platos Principales', 4.7),
('Pollo al Horno', 'Medio pollo marinado al horno con papas doradas y ensalada fresca', 65000, '/images/menu/pollo_horno.jpg', 'Platos Principales', 4.4),
('Pasta Carbonara', 'Pasta con salsa cremosa de huevo, tocino, queso parmesano y pimienta negra', 59000, '/images/menu/pasta_carbonara.jpg', 'Platos Principales', 4.6),
('Tacos de Pescado', 'Tres tacos de pescado empanizado con col morada, salsa de chipotle y limón', 57000, '/images/menu/tacos_pescado.jpg', 'Platos Principales', 4.5),
('Pizza Margarita', 'Pizza artesanal con salsa de tomate, mozzarella fresca y albahaca', 65000, '/images/menu/pizza_margarita.jpg', 'Platos Principales', 4.3),
('Tiramisú', 'Postre italiano con capas de bizcocho, café, mascarpone y cacao', 31000, '/images/menu/tiramisu.jpg', 'Postres', 4.9),
('Cheesecake de Frutos Rojos', 'Tarta de queso cremosa con coulis de frutos rojos', 33000, '/images/menu/cheesecake.jpg', 'Postres', 4.7),
('Brownie con Helado', 'Brownie de chocolate caliente con helado de vainilla y salsa de chocolate', 29000, '/images/menu/brownie_helado.jpg', 'Postres', 4.6),
('Limonada Natural', 'Limonada fresca recién preparada con hierbabuena', 14000, '/images/menu/limonada.jpg', 'Bebidas', 4.4),
('Smoothie Tropical', 'Batido de mango, piña y maracuyá con yogurt natural', 22000, '/images/menu/smoothie_tropical.jpg', 'Bebidas', 4.5),
('Café Moka', 'Espresso con chocolate, leche vaporizada y crema batida', 18000, '/images/menu/cafe_moka.jpg', 'Bebidas', 4.3);

-- =====================================================
-- RESUMEN DE INSERCIÓN
-- =====================================================
-- Total de menús: 15
-- - Entradas: 3 platos
-- - Platos Principales: 6 platos
-- - Postres: 3 platos
-- - Bebidas: 3 opciones
-- Nota: Precios en pesos colombianos (COP)
-- =====================================================
