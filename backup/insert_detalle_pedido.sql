-- ============================================================================
-- Archivo: insert_detalle_pedido.sql
-- Descripción: Script de inserción de datos para la tabla detalle_pedido
-- Fecha: 2025-11-25
-- ============================================================================
-- 
-- Este archivo contiene 100 registros de detalles de pedido distribuidos de la siguiente manera:
-- - Referencia a carrito_item_id del 1 al 100
-- - Fechas aleatorias entre octubre 2024 y noviembre 2025
-- - Días de la semana correspondientes a las fechas
-- - Tipos de entrega: DOMICILIO, RECOJO_TIENDA, PARA_LLEVAR
-- - Direcciones variadas para entregas a domicilio
-- - Métodos de pago: EFECTIVO, TARJETA_CREDITO, TARJETA_DEBITO, TRANSFERENCIA, PAYPAL
--
-- Nota: Los carrito_item_id hacen referencia a los registros del archivo insert_carrito.sql
-- ============================================================================

-- Inserción de detalles de pedido
INSERT INTO detalle_pedido (carrito_item_id, fecha_hora, dia_semana, tipo_entrega, direccion, metodo_de_pago) VALUES
-- Registros 1-10
(631, '2024-10-15 12:30:00', 'Martes', 'DOMICILIO', 'Av. Larco 1234, Miraflores', 'TARJETA_CREDITO'),
(632, '2024-10-16 18:45:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(633, '2024-10-17 13:15:00', 'Jueves', 'DOMICILIO', 'Jr. La Mar 567, San Isidro', 'TARJETA_DEBITO'),
(634, '2024-10-18 19:20:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(635, '2024-10-19 14:00:00', 'Sábado', 'DOMICILIO', 'Calle Los Pinos 890, Surco', 'TRANSFERENCIA'),
(636, '2024-10-20 12:45:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(637, '2024-10-21 20:10:00', 'Lunes', 'DOMICILIO', 'Av. Aviación 2345, San Borja', 'EFECTIVO'),
(638, '2024-10-22 13:30:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(639, '2024-10-23 19:00:00', 'Miércoles', 'DOMICILIO', 'Calle Las Begonias 456, San Isidro', 'PAYPAL'),
(640, '2024-10-24 14:20:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 11-20
(641, '2024-10-25 12:15:00', 'Viernes', 'DOMICILIO', 'Av. Javier Prado 3456, La Molina', 'TARJETA_CREDITO'),
(642, '2024-10-26 18:30:00', 'Sábado', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(643, '2024-10-27 13:45:00', 'Domingo', 'DOMICILIO', 'Jr. Camaná 789, Cercado de Lima', 'TARJETA_DEBITO'),
(644, '2024-10-28 19:15:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(645, '2024-10-29 14:30:00', 'Martes', 'DOMICILIO', 'Calle Schell 234, Miraflores', 'TRANSFERENCIA'),
(646, '2024-10-30 12:00:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(647, '2024-10-31 20:25:00', 'Jueves', 'DOMICILIO', 'Av. Primavera 1567, Surco', 'EFECTIVO'),
(648, '2024-11-01 13:10:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(649, '2024-11-02 19:40:00', 'Sábado', 'DOMICILIO', 'Calle Porta 890, Miraflores', 'PAYPAL'),
(650, '2024-11-03 14:50:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 21-30
(651, '2024-11-04 12:20:00', 'Lunes', 'DOMICILIO', 'Av. Conquistadores 2890, San Isidro', 'TARJETA_CREDITO'),
(652, '2024-11-05 18:15:00', 'Martes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(653, '2024-11-06 13:25:00', 'Miércoles', 'DOMICILIO', 'Jr. Inca 345, Surco', 'TARJETA_DEBITO'),
(654, '2024-11-07 19:50:00', 'Jueves', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(655, '2024-11-08 14:15:00', 'Viernes', 'DOMICILIO', 'Av. República de Panamá 4567, Surco', 'TRANSFERENCIA'),
(656, '2024-11-09 12:35:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(657, '2024-11-10 20:05:00', 'Domingo', 'DOMICILIO', 'Calle Martir Olaya 678, Miraflores', 'EFECTIVO'),
(658, '2024-11-11 13:50:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(659, '2024-11-12 19:30:00', 'Martes', 'DOMICILIO', 'Av. Angamos 5678, Surco', 'PAYPAL'),
(660, '2024-11-13 14:40:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 31-40
(661, '2024-11-14 12:10:00', 'Jueves', 'DOMICILIO', 'Calle Alcanfores 234, Miraflores', 'TARJETA_CREDITO'),
(662, '2024-11-15 18:25:00', 'Viernes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(663, '2024-11-16 13:35:00', 'Sábado', 'DOMICILIO', 'Av. El Golf 789, San Isidro', 'TARJETA_DEBITO'),
(664, '2024-11-17 19:10:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(665, '2024-11-18 14:25:00', 'Lunes', 'DOMICILIO', 'Jr. Carabaya 456, Cercado de Lima', 'TRANSFERENCIA'),
(666, '2024-11-19 12:50:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(667, '2024-11-20 20:15:00', 'Miércoles', 'DOMICILIO', 'Av. Arequipa 3456, Lince', 'EFECTIVO'),
(668, '2024-11-21 13:20:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(669, '2024-11-22 19:45:00', 'Viernes', 'DOMICILIO', 'Calle Berlin 567, Miraflores', 'PAYPAL'),
(670, '2024-11-23 14:05:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 41-50
(671, '2024-11-24 12:30:00', 'Domingo', 'DOMICILIO', 'Av. Velasco Astete 1234, Surco', 'TARJETA_CREDITO'),
(672, '2024-11-25 18:40:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(673, '2024-11-26 13:15:00', 'Martes', 'DOMICILIO', 'Jr. Lampa 890, Cercado de Lima', 'TARJETA_DEBITO'),
(674, '2024-11-27 19:25:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(675, '2024-11-28 14:35:00', 'Jueves', 'DOMICILIO', 'Calle San Fernando 234, Miraflores', 'TRANSFERENCIA'),
(676, '2024-11-29 12:05:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(677, '2024-11-30 20:20:00', 'Sábado', 'DOMICILIO', 'Av. Caminos del Inca 4567, Surco', 'EFECTIVO'),
(678, '2024-12-01 13:40:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(679, '2024-12-02 19:55:00', 'Lunes', 'DOMICILIO', 'Calle José González 678, San Isidro', 'PAYPAL'),
(680, '2024-12-03 14:10:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 51-60
(681, '2024-12-04 12:25:00', 'Miércoles', 'DOMICILIO', 'Av. Del Ejército 2345, Miraflores', 'TARJETA_CREDITO'),
(682, '2024-12-05 18:50:00', 'Jueves', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(683, '2024-12-06 13:05:00', 'Viernes', 'DOMICILIO', 'Jr. Quilca 567, Cercado de Lima', 'TARJETA_DEBITO'),
(684, '2024-12-07 19:35:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(685, '2024-12-08 14:45:00', 'Domingo', 'DOMICILIO', 'Calle Recavarren 890, Miraflores', 'TRANSFERENCIA'),
(686, '2024-12-09 12:15:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(687, '2024-12-10 20:30:00', 'Martes', 'DOMICILIO', 'Av. Salaverry 3456, San Isidro', 'EFECTIVO'),
(688, '2024-12-11 13:55:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(689, '2024-12-12 19:20:00', 'Jueves', 'DOMICILIO', 'Calle Enrique Palacios 234, Miraflores', 'PAYPAL'),
(690, '2024-12-13 14:30:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 61-70
(691, '2024-12-14 12:40:00', 'Sábado', 'DOMICILIO', 'Av. Paseo de la República 5678, San Isidro', 'TARJETA_CREDITO'),
(692, '2024-12-15 18:10:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(693, '2024-12-16 13:30:00', 'Lunes', 'DOMICILIO', 'Jr. Azángaro 456, Cercado de Lima', 'TARJETA_DEBITO'),
(694, '2024-12-17 19:40:00', 'Martes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(695, '2024-12-18 14:20:00', 'Miércoles', 'DOMICILIO', 'Calle Comandante Espinar 789, Miraflores', 'TRANSFERENCIA'),
(696, '2024-12-19 12:55:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(697, '2024-12-20 20:35:00', 'Viernes', 'DOMICILIO', 'Av. Tomás Marsano 1234, Surco', 'EFECTIVO'),
(698, '2024-12-21 13:45:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(699, '2024-12-22 19:15:00', 'Domingo', 'DOMICILIO', 'Calle Diez Canseco 567, Miraflores', 'PAYPAL'),
(700, '2024-12-23 14:55:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 71-80
(701, '2025-01-05 12:20:00', 'Domingo', 'DOMICILIO', 'Av. La Encalada 2890, Surco', 'TARJETA_CREDITO'),
(702, '2025-01-10 18:35:00', 'Viernes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(703, '2025-01-15 13:10:00', 'Miércoles', 'DOMICILIO', 'Jr. Huallaga 678, Cercado de Lima', 'TARJETA_DEBITO'),
(704, '2025-01-20 19:50:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(705, '2025-01-25 14:40:00', 'Sábado', 'DOMICILIO', 'Calle Shell 345, Miraflores', 'TRANSFERENCIA'),
(706, '2025-02-01 12:30:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(707, '2025-02-08 20:10:00', 'Sábado', 'DOMICILIO', 'Av. Guardia Civil 4567, San Borja', 'EFECTIVO'),
(708, '2025-02-14 13:25:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(709, '2025-02-20 19:30:00', 'Jueves', 'DOMICILIO', 'Calle Dos de Mayo 890, Miraflores', 'PAYPAL'),
(710, '2025-02-28 14:15:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 81-90
(711, '2025-03-05 12:45:00', 'Miércoles', 'DOMICILIO', 'Av. Benavides 3456, Miraflores', 'TARJETA_CREDITO'),
(712, '2025-03-12 18:20:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(713, '2025-03-18 13:35:00', 'Martes', 'DOMICILIO', 'Jr. Ancash 234, Cercado de Lima', 'TARJETA_DEBITO'),
(714, '2025-03-25 19:45:00', 'Martes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(715, '2025-04-02 14:50:00', 'Miércoles', 'DOMICILIO', 'Calle Grimaldo del Solar 567, Miraflores', 'TRANSFERENCIA'),
(716, '2025-04-10 12:10:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(717, '2025-04-18 20:25:00', 'Viernes', 'DOMICILIO', 'Av. San Felipe 1890, Jesús María', 'EFECTIVO'),
(718, '2025-04-25 13:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(719, '2025-05-05 19:20:00', 'Lunes', 'DOMICILIO', 'Calle Bolognesi 789, Miraflores', 'PAYPAL'),
(720, '2025-05-15 14:35:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 91-100
(721, '2025-06-01 12:15:00', 'Domingo', 'DOMICILIO', 'Av. El Polo 2345, Surco', 'TARJETA_CREDITO'),
(722, '2025-06-10 18:40:00', 'Martes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(723, '2025-06-20 13:20:00', 'Viernes', 'DOMICILIO', 'Jr. Junín 456, Cercado de Lima', 'TARJETA_DEBITO'),
(724, '2025-07-05 19:55:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(725, '2025-07-18 14:25:00', 'Viernes', 'DOMICILIO', 'Calle Málaga 678, Miraflores', 'TRANSFERENCIA'),
(726, '2025-08-08 12:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(727, '2025-09-10 20:15:00', 'Miércoles', 'DOMICILIO', 'Av. La Molina 5678, La Molina', 'EFECTIVO'),
(728, '2025-10-15 13:30:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(729, '2025-11-05 19:40:00', 'Miércoles', 'DOMICILIO', 'Calle General Borgoño 234, Miraflores', 'PAYPAL'),
(730, '2025-11-20 14:10:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 101-110
(731, '2024-10-16 12:25:00', 'Miércoles', 'DOMICILIO', 'Av. Universitaria 1234, Los Olivos', 'TARJETA_CREDITO'),
(732, '2024-10-17 18:55:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(733, '2024-10-18 13:40:00', 'Viernes', 'DOMICILIO', 'Jr. Puno 567, Cercado de Lima', 'TARJETA_DEBITO'),
(734, '2024-10-19 19:30:00', 'Sábado', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(735, '2024-10-20 14:15:00', 'Domingo', 'DOMICILIO', 'Calle Las Flores 890, San Miguel', 'TRANSFERENCIA'),
(736, '2024-10-21 12:50:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(737, '2024-10-22 20:20:00', 'Martes', 'DOMICILIO', 'Av. Colonial 2345, Callao', 'EFECTIVO'),
(738, '2024-10-23 13:35:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(739, '2024-10-24 19:10:00', 'Jueves', 'DOMICILIO', 'Calle Las Orquídeas 456, Santa Anita', 'PAYPAL'),
(740, '2024-10-25 14:45:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 111-120
(741, '2024-10-26 12:30:00', 'Sábado', 'DOMICILIO', 'Av. Túpac Amaru 3456, Independencia', 'TARJETA_CREDITO'),
(742, '2024-10-27 18:40:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(743, '2024-10-28 13:20:00', 'Lunes', 'DOMICILIO', 'Jr. Ayacucho 789, Cercado de Lima', 'TARJETA_DEBITO'),
(744, '2024-10-29 19:55:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(745, '2024-10-30 14:10:00', 'Miércoles', 'DOMICILIO', 'Calle Los Rosales 234, Pueblo Libre', 'TRANSFERENCIA'),
(746, '2024-10-31 12:05:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(747, '2024-11-01 20:35:00', 'Viernes', 'DOMICILIO', 'Av. Venezuela 1567, Cercado de Lima', 'EFECTIVO'),
(748, '2024-11-02 13:50:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(749, '2024-11-03 19:25:00', 'Domingo', 'DOMICILIO', 'Calle Libertad 678, Magdalena', 'PAYPAL'),
(750, '2024-11-04 14:30:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 121-130
(751, '2024-11-05 12:15:00', 'Martes', 'DOMICILIO', 'Av. Brasil 2890, Breña', 'TARJETA_CREDITO'),
(752, '2024-11-06 18:20:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(753, '2024-11-07 13:45:00', 'Jueves', 'DOMICILIO', 'Jr. Moquegua 345, Cercado de Lima', 'TARJETA_DEBITO'),
(754, '2024-11-08 19:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(755, '2024-11-09 14:25:00', 'Sábado', 'DOMICILIO', 'Calle San Martín 567, Barranco', 'TRANSFERENCIA'),
(756, '2024-11-10 12:40:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(757, '2024-11-11 20:15:00', 'Lunes', 'DOMICILIO', 'Av. Alfonso Ugarte 4567, Cercado de Lima', 'EFECTIVO'),
(758, '2024-11-12 13:30:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(759, '2024-11-13 19:40:00', 'Miércoles', 'DOMICILIO', 'Calle Independencia 890, Rimac', 'PAYPAL'),
(760, '2024-11-14 14:55:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 131-140
(761, '2024-11-15 12:20:00', 'Viernes', 'DOMICILIO', 'Av. Faucett 3456, Callao', 'TARJETA_CREDITO'),
(762, '2024-11-16 18:35:00', 'Sábado', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(763, '2024-11-17 13:15:00', 'Domingo', 'DOMICILIO', 'Jr. Paruro 234, Cercado de Lima', 'TARJETA_DEBITO'),
(764, '2024-11-18 19:45:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(765, '2024-11-19 14:35:00', 'Martes', 'DOMICILIO', 'Calle Tarapacá 678, Breña', 'TRANSFERENCIA'),
(766, '2024-11-20 12:55:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(767, '2024-11-21 20:25:00', 'Jueves', 'DOMICILIO', 'Av. Abancay 1890, Cercado de Lima', 'EFECTIVO'),
(768, '2024-11-22 13:40:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(769, '2024-11-23 19:20:00', 'Sábado', 'DOMICILIO', 'Calle Grau 456, Barranco', 'PAYPAL'),
(770, '2024-11-24 14:50:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 141-150
(771, '2024-11-25 12:10:00', 'Lunes', 'DOMICILIO', 'Av. Pershing 2345, San Isidro', 'TARJETA_CREDITO'),
(772, '2024-11-26 18:45:00', 'Martes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(773, '2024-11-27 13:25:00', 'Miércoles', 'DOMICILIO', 'Jr. Ica 567, Cercado de Lima', 'TARJETA_DEBITO'),
(774, '2024-11-28 19:35:00', 'Jueves', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(775, '2024-11-29 14:20:00', 'Viernes', 'DOMICILIO', 'Calle Luna Pizarro 890, La Victoria', 'TRANSFERENCIA'),
(776, '2024-11-30 12:45:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(777, '2024-12-01 20:30:00', 'Domingo', 'DOMICILIO', 'Av. Arica 3456, Breña', 'EFECTIVO'),
(778, '2024-12-02 13:55:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(779, '2024-12-03 19:15:00', 'Martes', 'DOMICILIO', 'Calle Prolongación Iquitos 234, Lince', 'PAYPAL'),
(780, '2024-12-04 14:40:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 151-160
(781, '2024-12-05 12:35:00', 'Jueves', 'DOMICILIO', 'Av. Óscar R. Benavides 4567, Callao', 'TARJETA_CREDITO'),
(782, '2024-12-06 18:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(783, '2024-12-07 13:10:00', 'Sábado', 'DOMICILIO', 'Jr. Apurímac 678, Cercado de Lima', 'TARJETA_DEBITO'),
(784, '2024-12-08 19:50:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(785, '2024-12-09 14:15:00', 'Lunes', 'DOMICILIO', 'Calle Real 890, San Isidro', 'TRANSFERENCIA'),
(786, '2024-12-10 12:30:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(787, '2024-12-11 20:40:00', 'Miércoles', 'DOMICILIO', 'Av. Nicolás de Piérola 1234, Cercado de Lima', 'EFECTIVO'),
(788, '2024-12-12 13:20:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(789, '2024-12-13 19:30:00', 'Viernes', 'DOMICILIO', 'Calle Bolívar 567, Pueblo Libre', 'PAYPAL'),
(790, '2024-12-14 14:05:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 161-170
(791, '2024-12-15 12:50:00', 'Domingo', 'DOMICILIO', 'Av. Angamos Oeste 2890, Miraflores', 'TARJETA_CREDITO'),
(792, '2024-12-16 18:15:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(793, '2024-12-17 13:35:00', 'Martes', 'DOMICILIO', 'Jr. Cusco 345, Cercado de Lima', 'TARJETA_DEBITO'),
(794, '2024-12-18 19:55:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(795, '2024-12-19 14:30:00', 'Jueves', 'DOMICILIO', 'Calle Chinchón 678, San Isidro', 'TRANSFERENCIA'),
(796, '2024-12-20 12:15:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(797, '2024-12-21 20:45:00', 'Sábado', 'DOMICILIO', 'Av. San Luis 4567, San Borja', 'EFECTIVO'),
(798, '2024-12-22 13:50:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(799, '2024-12-23 19:25:00', 'Lunes', 'DOMICILIO', 'Calle Colina 890, Miraflores', 'PAYPAL'),
(800, '2024-12-24 14:10:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 171-180
(801, '2025-01-08 12:40:00', 'Miércoles', 'DOMICILIO', 'Av. Petit Thouars 3456, Lince', 'TARJETA_CREDITO'),
(802, '2025-01-12 18:30:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(803, '2025-01-17 13:15:00', 'Viernes', 'DOMICILIO', 'Jr. Huancavelica 234, Cercado de Lima', 'TARJETA_DEBITO'),
(804, '2025-01-22 19:45:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(805, '2025-01-28 14:25:00', 'Martes', 'DOMICILIO', 'Calle Tudela y Varela 567, San Isidro', 'TRANSFERENCIA'),
(806, '2025-02-03 12:55:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(807, '2025-02-10 20:20:00', 'Lunes', 'DOMICILIO', 'Av. Militar 1890, Lince', 'EFECTIVO'),
(808, '2025-02-16 13:40:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(809, '2025-02-22 19:35:00', 'Sábado', 'DOMICILIO', 'Calle Bellavista 678, Miraflores', 'PAYPAL'),
(810, '2025-03-01 14:50:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 181-190
(811, '2025-03-08 12:20:00', 'Sábado', 'DOMICILIO', 'Av. Aviación 2345, San Borja', 'TARJETA_CREDITO'),
(812, '2025-03-15 18:40:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(813, '2025-03-22 13:30:00', 'Sábado', 'DOMICILIO', 'Jr. Lampa 456, Cercado de Lima', 'TARJETA_DEBITO'),
(814, '2025-03-28 19:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(815, '2025-04-05 14:35:00', 'Sábado', 'DOMICILIO', 'Calle Narciso de la Colina 789, Miraflores', 'TRANSFERENCIA'),
(816, '2025-04-12 12:10:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(817, '2025-04-20 20:30:00', 'Domingo', 'DOMICILIO', 'Av. Paseo de la República 3456, Barranco', 'EFECTIVO'),
(818, '2025-04-27 13:45:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(819, '2025-05-08 19:15:00', 'Jueves', 'DOMICILIO', 'Calle Monte Rosa 567, Surco', 'PAYPAL'),
(820, '2025-05-18 14:20:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 191-200
(821, '2025-06-05 12:45:00', 'Jueves', 'DOMICILIO', 'Av. Universitaria 4567, San Miguel', 'TARJETA_CREDITO'),
(822, '2025-06-15 18:25:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(823, '2025-06-25 13:35:00', 'Miércoles', 'DOMICILIO', 'Jr. Zepita 890, Cercado de Lima', 'TARJETA_DEBITO'),
(824, '2025-07-10 19:50:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(825, '2025-07-22 14:15:00', 'Martes', 'DOMICILIO', 'Calle José Pardo 234, Miraflores', 'TRANSFERENCIA'),
(826, '2025-08-12 12:30:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(827, '2025-09-15 20:40:00', 'Lunes', 'DOMICILIO', 'Av. Manco Cápac 1567, La Victoria', 'EFECTIVO'),
(828, '2025-10-20 13:25:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(829, '2025-11-10 19:35:00', 'Lunes', 'DOMICILIO', 'Calle 28 de Julio 678, Miraflores', 'PAYPAL'),
(830, '2025-11-22 14:50:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 201-210
(831, '2024-10-17 12:35:00', 'Jueves', 'DOMICILIO', 'Av. Próceres de la Independencia 1234, San Juan de Lurigancho', 'TARJETA_CREDITO'),
(832, '2024-10-18 18:50:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(833, '2024-10-19 13:25:00', 'Sábado', 'DOMICILIO', 'Jr. Washington 567, Cercado de Lima', 'TARJETA_DEBITO'),
(834, '2024-10-20 19:40:00', 'Domingo', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(835, '2024-10-21 14:20:00', 'Lunes', 'DOMICILIO', 'Calle Francisco de Zela 890, Jesús María', 'TRANSFERENCIA'),
(836, '2024-10-22 12:55:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(837, '2024-10-23 20:15:00', 'Miércoles', 'DOMICILIO', 'Av. La Marina 2345, San Miguel', 'EFECTIVO'),
(838, '2024-10-24 13:30:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(839, '2024-10-25 19:05:00', 'Viernes', 'DOMICILIO', 'Calle Alonso de Molina 456, Monterrico', 'PAYPAL'),
(840, '2024-10-26 14:50:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 211-220
(841, '2024-10-27 12:25:00', 'Domingo', 'DOMICILIO', 'Av. Los Incas 3456, Surco', 'TARJETA_CREDITO'),
(842, '2024-10-28 18:35:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(843, '2024-10-29 13:15:00', 'Martes', 'DOMICILIO', 'Jr. Cailloma 789, Cercado de Lima', 'TARJETA_DEBITO'),
(844, '2024-10-30 19:50:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(845, '2024-10-31 14:35:00', 'Jueves', 'DOMICILIO', 'Calle Miguel Dasso 234, San Isidro', 'TRANSFERENCIA'),
(846, '2024-11-01 12:10:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(847, '2024-11-02 20:30:00', 'Sábado', 'DOMICILIO', 'Av. Bolognesi 1567, Barranco', 'EFECTIVO'),
(848, '2024-11-03 13:45:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(849, '2024-11-04 19:20:00', 'Lunes', 'DOMICILIO', 'Calle Las Palmeras 678, San Isidro', 'PAYPAL'),
(850, '2024-11-05 14:40:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 221-230
(851, '2024-11-06 12:30:00', 'Miércoles', 'DOMICILIO', 'Av. Los Alisos 2890, Surco', 'TARJETA_CREDITO'),
(852, '2024-11-07 18:45:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(853, '2024-11-08 13:20:00', 'Viernes', 'DOMICILIO', 'Jr. Miró Quesada 345, Cercado de Lima', 'TARJETA_DEBITO'),
(854, '2024-11-09 19:55:00', 'Sábado', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(855, '2024-11-10 14:10:00', 'Domingo', 'DOMICILIO', 'Calle Conquistadores 567, San Isidro', 'TRANSFERENCIA'),
(856, '2024-11-11 12:45:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(857, '2024-11-12 20:20:00', 'Martes', 'DOMICILIO', 'Av. Separadora Industrial 4567, Ate', 'EFECTIVO'),
(858, '2024-11-13 13:35:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(859, '2024-11-14 19:45:00', 'Jueves', 'DOMICILIO', 'Calle Armendariz 890, Miraflores', 'PAYPAL'),
(860, '2024-11-15 14:25:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 231-240
(861, '2024-11-16 12:15:00', 'Sábado', 'DOMICILIO', 'Av. Angamos Este 3456, Surco', 'TARJETA_CREDITO'),
(862, '2024-11-17 18:50:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(863, '2024-11-18 13:30:00', 'Lunes', 'DOMICILIO', 'Jr. De la Unión 234, Cercado de Lima', 'TARJETA_DEBITO'),
(864, '2024-11-19 19:40:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(865, '2024-11-20 14:20:00', 'Miércoles', 'DOMICILIO', 'Calle Ricardo Palma 678, Miraflores', 'TRANSFERENCIA'),
(866, '2024-11-21 12:50:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(867, '2024-11-22 20:35:00', 'Viernes', 'DOMICILIO', 'Av. San Borja Norte 1890, San Borja', 'EFECTIVO'),
(868, '2024-11-23 13:55:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(869, '2024-11-24 19:15:00', 'Domingo', 'DOMICILIO', 'Calle Manuel Bonilla 456, Miraflores', 'PAYPAL'),
(870, '2024-11-25 14:45:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 241-250
(871, '2024-11-26 12:35:00', 'Martes', 'DOMICILIO', 'Av. Canadá 2345, La Molina', 'TARJETA_CREDITO'),
(872, '2024-11-27 18:20:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(873, '2024-11-28 13:40:00', 'Jueves', 'DOMICILIO', 'Jr. Huallaga 567, Cercado de Lima', 'TARJETA_DEBITO'),
(874, '2024-11-29 19:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(875, '2024-11-30 14:30:00', 'Sábado', 'DOMICILIO', 'Calle Coronel Inclán 890, Miraflores', 'TRANSFERENCIA'),
(876, '2024-12-01 12:05:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(877, '2024-12-02 20:40:00', 'Lunes', 'DOMICILIO', 'Av. Circunvalación del Golf Los Incas 3456, Surco', 'EFECTIVO'),
(878, '2024-12-03 13:25:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(879, '2024-12-04 19:30:00', 'Miércoles', 'DOMICILIO', 'Calle Ignacio Merino 234, Miraflores', 'PAYPAL'),
(880, '2024-12-05 14:55:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 251-260
(881, '2024-12-06 12:20:00', 'Viernes', 'DOMICILIO', 'Av. Reducto 4567, Miraflores', 'TARJETA_CREDITO'),
(882, '2024-12-07 18:40:00', 'Sábado', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(883, '2024-12-08 13:10:00', 'Domingo', 'DOMICILIO', 'Jr. Rufino Torrico 678, Cercado de Lima', 'TARJETA_DEBITO'),
(884, '2024-12-09 19:45:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(885, '2024-12-10 14:15:00', 'Martes', 'DOMICILIO', 'Calle Schell 890, Miraflores', 'TRANSFERENCIA'),
(886, '2024-12-11 12:50:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(887, '2024-12-12 20:25:00', 'Jueves', 'DOMICILIO', 'Av. Alameda del Corregidor 1234, La Molina', 'EFECTIVO'),
(888, '2024-12-13 13:35:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(889, '2024-12-14 19:20:00', 'Sábado', 'DOMICILIO', 'Calle Tarata 567, Miraflores', 'PAYPAL'),
(890, '2024-12-15 14:40:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 261-270
(891, '2024-12-16 12:30:00', 'Lunes', 'DOMICILIO', 'Av. El Derby 2890, Surco', 'TARJETA_CREDITO'),
(892, '2024-12-17 18:15:00', 'Martes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(893, '2024-12-18 13:45:00', 'Miércoles', 'DOMICILIO', 'Jr. Conde de Superunda 345, Cercado de Lima', 'TARJETA_DEBITO'),
(894, '2024-12-19 19:55:00', 'Jueves', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(895, '2024-12-20 14:25:00', 'Viernes', 'DOMICILIO', 'Calle Alcanfores 678, Miraflores', 'TRANSFERENCIA'),
(896, '2024-12-21 12:10:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(897, '2024-12-22 20:45:00', 'Domingo', 'DOMICILIO', 'Av. Javier Prado Oeste 4567, San Isidro', 'EFECTIVO'),
(898, '2024-12-23 13:50:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(899, '2024-12-24 19:35:00', 'Martes', 'DOMICILIO', 'Calle Francisco Masías 890, San Isidro', 'PAYPAL'),
(900, '2024-12-25 14:10:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 271-280
(901, '2025-01-06 12:40:00', 'Lunes', 'DOMICILIO', 'Av. Raúl Ferrero 3456, La Molina', 'TARJETA_CREDITO'),
(902, '2025-01-11 18:25:00', 'Sábado', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(903, '2025-01-16 13:20:00', 'Jueves', 'DOMICILIO', 'Jr. Ancash 234, Cercado de Lima', 'TARJETA_DEBITO'),
(904, '2025-01-21 19:50:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(905, '2025-01-27 14:35:00', 'Lunes', 'DOMICILIO', 'Calle Los Eucaliptos 567, San Isidro', 'TRANSFERENCIA'),
(906, '2025-02-02 12:15:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(907, '2025-02-09 20:30:00', 'Domingo', 'DOMICILIO', 'Av. Camino Real 1890, San Isidro', 'EFECTIVO'),
(908, '2025-02-15 13:45:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(909, '2025-02-21 19:25:00', 'Viernes', 'DOMICILIO', 'Calle Santa Cruz 678, Miraflores', 'PAYPAL'),
(910, '2025-02-27 14:50:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 281-290
(911, '2025-03-06 12:25:00', 'Jueves', 'DOMICILIO', 'Av. Prolongación Primavera 2345, Surco', 'TARJETA_CREDITO'),
(912, '2025-03-13 18:40:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(913, '2025-03-19 13:30:00', 'Miércoles', 'DOMICILIO', 'Jr. Carabaya 456, Cercado de Lima', 'TARJETA_DEBITO'),
(914, '2025-03-26 19:45:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(915, '2025-04-03 14:20:00', 'Jueves', 'DOMICILIO', 'Calle Canaval y Moreyra 789, San Isidro', 'TRANSFERENCIA'),
(916, '2025-04-11 12:35:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(917, '2025-04-19 20:15:00', 'Sábado', 'DOMICILIO', 'Av. Conquistadores 3456, San Isidro', 'EFECTIVO'),
(918, '2025-04-26 13:50:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(919, '2025-05-06 19:30:00', 'Martes', 'DOMICILIO', 'Calle Martín Napanga 567, Barranco', 'PAYPAL'),
(920, '2025-05-16 14:45:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 291-300
(921, '2025-06-03 12:10:00', 'Martes', 'DOMICILIO', 'Av. Guardia Civil 4567, San Borja', 'TARJETA_CREDITO'),
(922, '2025-06-12 18:30:00', 'Jueves', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(923, '2025-06-22 13:40:00', 'Domingo', 'DOMICILIO', 'Jr. Huanta 890, Cercado de Lima', 'TARJETA_DEBITO'),
(924, '2025-07-08 19:55:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(925, '2025-07-20 14:15:00', 'Domingo', 'DOMICILIO', 'Calle Berlín 234, Miraflores', 'TRANSFERENCIA'),
(926, '2025-08-10 12:45:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(927, '2025-09-12 20:20:00', 'Viernes', 'DOMICILIO', 'Av. Domingo Orué 1567, Surco', 'EFECTIVO'),
(928, '2025-10-18 13:35:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(929, '2025-11-08 19:45:00', 'Sábado', 'DOMICILIO', 'Calle Esperanza 678, Miraflores', 'PAYPAL'),
(930, '2025-11-24 14:30:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 301-310
(931, '2024-10-18 12:45:00', 'Viernes', 'DOMICILIO', 'Av. Carlos Villarán 1234, La Molina', 'TARJETA_CREDITO'),
(932, '2024-10-19 18:30:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(933, '2024-10-20 13:15:00', 'Domingo', 'DOMICILIO', 'Jr. Camaná 567, Cercado de Lima', 'TARJETA_DEBITO'),
(934, '2024-10-21 19:45:00', 'Lunes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(935, '2024-10-22 14:30:00', 'Martes', 'DOMICILIO', 'Calle Los Nogales 890, San Isidro', 'TRANSFERENCIA'),
(936, '2024-10-23 12:20:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(937, '2024-10-24 20:50:00', 'Jueves', 'DOMICILIO', 'Av. Militar 2345, Lince', 'EFECTIVO'),
(938, '2024-10-25 13:40:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(939, '2024-10-26 19:15:00', 'Sábado', 'DOMICILIO', 'Calle General Suárez 456, Miraflores', 'PAYPAL'),
(940, '2024-10-27 14:55:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 311-320
(941, '2024-10-28 12:35:00', 'Lunes', 'DOMICILIO', 'Av. Las Torres 3456, Surco', 'TARJETA_CREDITO'),
(942, '2024-10-29 18:25:00', 'Martes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(943, '2024-10-30 13:50:00', 'Miércoles', 'DOMICILIO', 'Jr. Callao 789, Cercado de Lima', 'TARJETA_DEBITO'),
(944, '2024-10-31 19:35:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(945, '2024-11-01 14:20:00', 'Viernes', 'DOMICILIO', 'Calle Libertadores 234, San Isidro', 'TRANSFERENCIA'),
(946, '2024-11-02 12:15:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(947, '2024-11-03 20:40:00', 'Domingo', 'DOMICILIO', 'Av. Arequipa 1567, Lince', 'EFECTIVO'),
(948, '2024-11-04 13:55:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(949, '2024-11-05 19:25:00', 'Martes', 'DOMICILIO', 'Calle Colón 678, Miraflores', 'PAYPAL'),
(950, '2024-11-06 14:35:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 321-330
(951, '2024-11-07 12:40:00', 'Jueves', 'DOMICILIO', 'Av. Tomás Valle 2890, San Martín de Porres', 'TARJETA_CREDITO'),
(952, '2024-11-08 18:50:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(953, '2024-11-09 13:25:00', 'Sábado', 'DOMICILIO', 'Jr. Chancay 345, Cercado de Lima', 'TARJETA_DEBITO'),
(954, '2024-11-10 19:40:00', 'Domingo', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(955, '2024-11-11 14:15:00', 'Lunes', 'DOMICILIO', 'Calle Las Camelias 567, San Isidro', 'TRANSFERENCIA'),
(956, '2024-11-12 12:50:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(957, '2024-11-13 20:25:00', 'Miércoles', 'DOMICILIO', 'Av. Alfredo Benavides 4567, Miraflores', 'EFECTIVO'),
(958, '2024-11-14 13:45:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(959, '2024-11-15 19:30:00', 'Viernes', 'DOMICILIO', 'Calle Atahualpa 890, Miraflores', 'PAYPAL'),
(960, '2024-11-16 14:10:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 331-340
(961, '2024-11-17 12:30:00', 'Domingo', 'DOMICILIO', 'Av. La Fontana 3456, La Molina', 'TARJETA_CREDITO'),
(962, '2024-11-18 18:45:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(963, '2024-11-19 13:35:00', 'Martes', 'DOMICILIO', 'Jr. Azángaro 234, Cercado de Lima', 'TARJETA_DEBITO'),
(964, '2024-11-20 19:50:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(965, '2024-11-21 14:25:00', 'Jueves', 'DOMICILIO', 'Calle Amador Merino Reyna 678, San Isidro', 'TRANSFERENCIA'),
(966, '2024-11-22 12:05:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(967, '2024-11-23 20:35:00', 'Sábado', 'DOMICILIO', 'Av. Ejercito 1890, Miraflores', 'EFECTIVO'),
(968, '2024-11-24 13:50:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(969, '2024-11-25 19:20:00', 'Lunes', 'DOMICILIO', 'Calle General Córdova 456, Miraflores', 'PAYPAL'),
(970, '2024-11-26 14:40:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 341-350
(971, '2024-11-27 12:25:00', 'Miércoles', 'DOMICILIO', 'Av. Los Frutales 2345, La Molina', 'TARJETA_CREDITO'),
(972, '2024-11-28 18:30:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(973, '2024-11-29 13:15:00', 'Viernes', 'DOMICILIO', 'Jr. Apurímac 567, Cercado de Lima', 'TARJETA_DEBITO'),
(974, '2024-11-30 19:55:00', 'Sábado', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(975, '2024-12-01 14:30:00', 'Domingo', 'DOMICILIO', 'Calle Coronel Zegarra 890, Jesús María', 'TRANSFERENCIA'),
(976, '2024-12-02 12:10:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(977, '2024-12-03 20:45:00', 'Martes', 'DOMICILIO', 'Av. Santa Cruz 3456, Miraflores', 'EFECTIVO'),
(978, '2024-12-04 13:30:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(979, '2024-12-05 19:40:00', 'Jueves', 'DOMICILIO', 'Calle Juan Fanning 234, Miraflores', 'PAYPAL'),
(980, '2024-12-06 14:50:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 351-360
(981, '2024-12-07 12:35:00', 'Sábado', 'DOMICILIO', 'Av. Paseo del Bosque 4567, San Borja', 'TARJETA_CREDITO'),
(982, '2024-12-08 18:20:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(983, '2024-12-09 13:45:00', 'Lunes', 'DOMICILIO', 'Jr. Cusco 678, Cercado de Lima', 'TARJETA_DEBITO'),
(984, '2024-12-10 19:50:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(985, '2024-12-11 14:20:00', 'Miércoles', 'DOMICILIO', 'Calle Alfredo León 890, San Isidro', 'TRANSFERENCIA'),
(986, '2024-12-12 12:55:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(987, '2024-12-13 20:30:00', 'Viernes', 'DOMICILIO', 'Av. República de Chile 1234, Jesús María', 'EFECTIVO'),
(988, '2024-12-14 13:40:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(989, '2024-12-15 19:25:00', 'Domingo', 'DOMICILIO', 'Calle Federico Villarreal 567, Miraflores', 'PAYPAL'),
(990, '2024-12-16 14:45:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 361-370
(991, '2024-12-17 12:15:00', 'Martes', 'DOMICILIO', 'Av. Los Sauces 2890, Surco', 'TARJETA_CREDITO'),
(992, '2024-12-18 18:40:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(993, '2024-12-19 13:30:00', 'Jueves', 'DOMICILIO', 'Jr. Ica 345, Cercado de Lima', 'TARJETA_DEBITO'),
(994, '2024-12-20 19:45:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(995, '2024-12-21 14:35:00', 'Sábado', 'DOMICILIO', 'Calle Augusto Angulo 678, San Isidro', 'TRANSFERENCIA'),
(996, '2024-12-22 12:20:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(997, '2024-12-23 20:50:00', 'Lunes', 'DOMICILIO', 'Av. Ricardo Elías Aparicio 4567, La Molina', 'EFECTIVO'),
(998, '2024-12-24 13:25:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(999, '2024-12-25 19:35:00', 'Miércoles', 'DOMICILIO', 'Calle Porta 890, Miraflores', 'PAYPAL'),
(1000, '2024-12-26 14:15:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 371-380
(1001, '2025-01-07 12:50:00', 'Martes', 'DOMICILIO', 'Av. Flora Tristán 3456, Surco', 'TARJETA_CREDITO'),
(1002, '2025-01-13 18:35:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1003, '2025-01-18 13:20:00', 'Sábado', 'DOMICILIO', 'Jr. Lampa 234, Cercado de Lima', 'TARJETA_DEBITO'),
(1004, '2025-01-23 19:55:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1005, '2025-01-29 14:40:00', 'Miércoles', 'DOMICILIO', 'Calle Toribio Polo 567, Miraflores', 'TRANSFERENCIA'),
(1006, '2025-02-04 12:25:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1007, '2025-02-11 20:15:00', 'Martes', 'DOMICILIO', 'Av. Dos de Mayo 1890, San Isidro', 'EFECTIVO'),
(1008, '2025-02-17 13:50:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1009, '2025-02-23 19:30:00', 'Domingo', 'DOMICILIO', 'Calle Angamos 678, Surquillo', 'PAYPAL'),
(1010, '2025-03-02 14:45:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 381-390
(1011, '2025-03-09 12:30:00', 'Domingo', 'DOMICILIO', 'Av. Horacio Urteaga 2345, Jesús María', 'TARJETA_CREDITO'),
(1012, '2025-03-16 18:50:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1013, '2025-03-23 13:35:00', 'Domingo', 'DOMICILIO', 'Jr. Huancavelica 456, Cercado de Lima', 'TARJETA_DEBITO'),
(1014, '2025-03-30 19:40:00', 'Domingo', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1015, '2025-04-06 14:25:00', 'Domingo', 'DOMICILIO', 'Calle Victor Andrés Belaúnde 789, San Isidro', 'TRANSFERENCIA'),
(1016, '2025-04-13 12:10:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1017, '2025-04-21 20:35:00', 'Lunes', 'DOMICILIO', 'Av. Jockey Club 3456, Surco', 'EFECTIVO'),
(1018, '2025-04-28 13:55:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1019, '2025-05-09 19:20:00', 'Viernes', 'DOMICILIO', 'Calle Emilio Cavenecia 567, San Isidro', 'PAYPAL'),
(1020, '2025-05-19 14:30:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 391-400
(1021, '2025-06-06 12:40:00', 'Viernes', 'DOMICILIO', 'Av. San Borja Sur 4567, San Borja', 'TARJETA_CREDITO'),
(1022, '2025-06-16 18:20:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1023, '2025-06-26 13:45:00', 'Jueves', 'DOMICILIO', 'Jr. Montevideo 890, Cercado de Lima', 'TARJETA_DEBITO'),
(1024, '2025-07-11 19:50:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1025, '2025-07-24 14:20:00', 'Jueves', 'DOMICILIO', 'Calle Las Acacias 234, San Isidro', 'TRANSFERENCIA'),
(1026, '2025-08-14 12:35:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1027, '2025-09-16 20:25:00', 'Martes', 'DOMICILIO', 'Av. Primavera 1567, San Borja', 'EFECTIVO'),
(1028, '2025-10-22 13:40:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1029, '2025-11-12 19:50:00', 'Miércoles', 'DOMICILIO', 'Calle Miguel Iglesias 678, Miraflores', 'PAYPAL'),
(1030, '2025-11-25 14:15:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 401-410
(1031, '2024-10-19 12:55:00', 'Sábado', 'DOMICILIO', 'Av. Defensores del Morro 2890, Chorrillos', 'TARJETA_CREDITO'),
(1032, '2024-10-20 18:40:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1033, '2024-10-21 13:25:00', 'Lunes', 'DOMICILIO', 'Jr. Piura 345, Cercado de Lima', 'TARJETA_DEBITO'),
(1034, '2024-10-22 19:50:00', 'Martes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1035, '2024-10-23 14:35:00', 'Miércoles', 'DOMICILIO', 'Calle Coronel Inclan 567, Miraflores', 'TRANSFERENCIA'),
(1036, '2024-10-24 12:10:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1037, '2024-10-25 20:45:00', 'Viernes', 'DOMICILIO', 'Av. Proceres 4567, San Juan de Lurigancho', 'EFECTIVO'),
(1038, '2024-10-26 13:30:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1039, '2024-10-27 19:20:00', 'Domingo', 'DOMICILIO', 'Calle Francisco de Paula Camino 890, Miraflores', 'PAYPAL'),
(1040, '2024-10-28 14:50:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 411-420
(1041, '2024-10-29 12:45:00', 'Martes', 'DOMICILIO', 'Av. La Molina 3456, La Molina', 'TARJETA_CREDITO'),
(1042, '2024-10-30 18:35:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1043, '2024-10-31 13:20:00', 'Jueves', 'DOMICILIO', 'Jr. Rufino Torrico 234, Cercado de Lima', 'TARJETA_DEBITO'),
(1044, '2024-11-01 19:45:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1045, '2024-11-02 14:30:00', 'Sábado', 'DOMICILIO', 'Calle Enrique Villar 678, Santa Beatriz', 'TRANSFERENCIA'),
(1046, '2024-11-03 12:25:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1047, '2024-11-04 20:55:00', 'Lunes', 'DOMICILIO', 'Av. Oscar Benavides 1890, Callao', 'EFECTIVO'),
(1048, '2024-11-05 13:40:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1049, '2024-11-06 19:15:00', 'Miércoles', 'DOMICILIO', 'Calle Alonso de Alvarado 456, Miraflores', 'PAYPAL'),
(1050, '2024-11-07 14:55:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 421-430
(1051, '2024-11-08 12:50:00', 'Viernes', 'DOMICILIO', 'Av. Jorge Chávez 2345, Miraflores', 'TARJETA_CREDITO'),
(1052, '2024-11-09 18:25:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1053, '2024-11-10 13:35:00', 'Domingo', 'DOMICILIO', 'Jr. Ucayali 567, Cercado de Lima', 'TARJETA_DEBITO'),
(1054, '2024-11-11 19:50:00', 'Lunes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1055, '2024-11-12 14:20:00', 'Martes', 'DOMICILIO', 'Calle Juan de Arona 890, San Isidro', 'TRANSFERENCIA'),
(1056, '2024-11-13 12:35:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1057, '2024-11-14 20:40:00', 'Jueves', 'DOMICILIO', 'Av. Costanera 3456, San Miguel', 'EFECTIVO'),
(1058, '2024-11-15 13:50:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1059, '2024-11-16 19:35:00', 'Sábado', 'DOMICILIO', 'Calle Manuel Tovar 234, Miraflores', 'PAYPAL'),
(1060, '2024-11-17 14:25:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 431-440
(1061, '2024-11-18 12:40:00', 'Lunes', 'DOMICILIO', 'Av. El Golf Los Incas 4567, Surco', 'TARJETA_CREDITO'),
(1062, '2024-11-19 18:55:00', 'Martes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1063, '2024-11-20 13:30:00', 'Miércoles', 'DOMICILIO', 'Jr. Puno 678, Cercado de Lima', 'TARJETA_DEBITO'),
(1064, '2024-11-21 19:40:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1065, '2024-11-22 14:15:00', 'Viernes', 'DOMICILIO', 'Calle Gonzales Prada 890, Magdalena', 'TRANSFERENCIA'),
(1066, '2024-11-23 12:50:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1067, '2024-11-24 20:20:00', 'Domingo', 'DOMICILIO', 'Av. Jorge Basadre 1234, San Isidro', 'EFECTIVO'),
(1068, '2024-11-25 13:45:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1069, '2024-11-26 19:55:00', 'Martes', 'DOMICILIO', 'Calle Ramón Ribeyro 567, Miraflores', 'PAYPAL'),
(1070, '2024-11-27 14:30:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 441-450
(1071, '2024-11-28 12:20:00', 'Jueves', 'DOMICILIO', 'Av. Las Palmeras 2890, San Isidro', 'TARJETA_CREDITO'),
(1072, '2024-11-29 18:45:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1073, '2024-11-30 13:10:00', 'Sábado', 'DOMICILIO', 'Jr. Azángaro 345, Cercado de Lima', 'TARJETA_DEBITO'),
(1074, '2024-12-01 19:35:00', 'Domingo', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1075, '2024-12-02 14:55:00', 'Lunes', 'DOMICILIO', 'Calle Cantuarias 678, Miraflores', 'TRANSFERENCIA'),
(1076, '2024-12-03 12:30:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1077, '2024-12-04 20:50:00', 'Miércoles', 'DOMICILIO', 'Av. Paseo de la República 4567, San Isidro', 'EFECTIVO'),
(1078, '2024-12-05 13:35:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1079, '2024-12-06 19:45:00', 'Viernes', 'DOMICILIO', 'Calle Teniente Ferre 890, Miraflores', 'PAYPAL'),
(1080, '2024-12-07 14:10:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 451-460
(1081, '2024-12-08 12:25:00', 'Domingo', 'DOMICILIO', 'Av. San Felipe 3456, Jesús María', 'TARJETA_CREDITO'),
(1082, '2024-12-09 18:50:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1083, '2024-12-10 13:15:00', 'Martes', 'DOMICILIO', 'Jr. Huallaga 234, Cercado de Lima', 'TARJETA_DEBITO'),
(1084, '2024-12-11 19:40:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1085, '2024-12-12 14:35:00', 'Jueves', 'DOMICILIO', 'Calle Los Cedros 567, San Isidro', 'TRANSFERENCIA'),
(1086, '2024-12-13 12:20:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1087, '2024-12-14 20:45:00', 'Sábado', 'DOMICILIO', 'Av. Inca Garcilaso de la Vega 890, Cercado de Lima', 'EFECTIVO'),
(1088, '2024-12-15 13:30:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1089, '2024-12-16 19:25:00', 'Lunes', 'DOMICILIO', 'Calle Basadre Grohmann 1234, San Isidro', 'PAYPAL'),
(1090, '2024-12-17 14:50:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 461-470
(1091, '2024-12-18 12:35:00', 'Miércoles', 'DOMICILIO', 'Av. Los Eucaliptos 2890, San Isidro', 'TARJETA_CREDITO'),
(1092, '2024-12-19 18:40:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1093, '2024-12-20 13:20:00', 'Viernes', 'DOMICILIO', 'Jr. Carabaya 456, Cercado de Lima', 'TARJETA_DEBITO'),
(1094, '2024-12-21 19:55:00', 'Sábado', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1095, '2024-12-22 14:25:00', 'Domingo', 'DOMICILIO', 'Calle Choquehuanca 678, San Isidro', 'TRANSFERENCIA'),
(1096, '2024-12-23 12:10:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1097, '2024-12-24 20:35:00', 'Martes', 'DOMICILIO', 'Av. Pardo y Aliaga 3456, San Isidro', 'EFECTIVO'),
(1098, '2024-12-25 13:45:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1099, '2024-12-26 19:30:00', 'Jueves', 'DOMICILIO', 'Calle Martín Olaya 890, Chorrillos', 'PAYPAL'),
(1100, '2024-12-27 14:40:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 471-480
(1101, '2024-12-28 12:30:00', 'Sábado', 'DOMICILIO', 'Av. Benavides 4567, Miraflores', 'TARJETA_CREDITO'),
(1102, '2024-12-29 18:25:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1103, '2024-12-30 13:35:00', 'Lunes', 'DOMICILIO', 'Jr. Tacna 234, Cercado de Lima', 'TARJETA_DEBITO'),
(1104, '2024-12-31 19:50:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1105, '2025-01-01 14:15:00', 'Miércoles', 'DOMICILIO', 'Calle Libertad 567, Miraflores', 'TRANSFERENCIA'),
(1106, '2025-01-02 12:45:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1107, '2025-01-03 20:20:00', 'Viernes', 'DOMICILIO', 'Av. Túpac Amaru 1890, Comas', 'EFECTIVO'),
(1108, '2025-01-04 13:50:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1109, '2025-01-05 19:35:00', 'Domingo', 'DOMICILIO', 'Calle Centenario 678, Barranco', 'PAYPAL'),
(1110, '2025-01-06 14:20:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 481-490
(1111, '2025-01-09 12:40:00', 'Jueves', 'DOMICILIO', 'Av. Angamos 2345, Surquillo', 'TARJETA_CREDITO'),
(1112, '2025-01-14 18:35:00', 'Martes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1113, '2025-01-19 13:25:00', 'Domingo', 'DOMICILIO', 'Jr. Callao 456, Cercado de Lima', 'TARJETA_DEBITO'),
(1114, '2025-01-24 19:45:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1115, '2025-01-30 14:30:00', 'Jueves', 'DOMICILIO', 'Calle Dean Valdivia 890, San Isidro', 'TRANSFERENCIA'),
(1116, '2025-02-05 12:15:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1117, '2025-02-12 20:40:00', 'Miércoles', 'DOMICILIO', 'Av. Dionisio Derteano 3456, San Isidro', 'EFECTIVO'),
(1118, '2025-02-18 13:55:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1119, '2025-02-24 19:20:00', 'Lunes', 'DOMICILIO', 'Calle Tudela 567, Miraflores', 'PAYPAL'),
(1120, '2025-03-03 14:45:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 491-500
(1121, '2025-03-10 12:30:00', 'Lunes', 'DOMICILIO', 'Av. Aramburú 4567, San Isidro', 'TARJETA_CREDITO'),
(1122, '2025-03-17 18:50:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1123, '2025-03-24 13:35:00', 'Lunes', 'DOMICILIO', 'Jr. Ica 678, Cercado de Lima', 'TARJETA_DEBITO'),
(1124, '2025-03-31 19:40:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1125, '2025-04-07 14:25:00', 'Lunes', 'DOMICILIO', 'Calle Pachacutec 890, Miraflores', 'TRANSFERENCIA'),
(1126, '2025-04-14 12:10:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1127, '2025-04-22 20:35:00', 'Martes', 'DOMICILIO', 'Av. Los Próceres 1234, Surco', 'EFECTIVO'),
(1128, '2025-04-29 13:50:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1129, '2025-05-10 19:25:00', 'Sábado', 'DOMICILIO', 'Calle Ernesto Diez Canseco 567, Miraflores', 'PAYPAL'),
(1130, '2025-05-20 14:35:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 501-510
(1131, '2025-06-07 12:45:00', 'Sábado', 'DOMICILIO', 'Av. Los Conquistadores 2890, San Isidro', 'TARJETA_CREDITO'),
(1132, '2025-06-17 18:20:00', 'Martes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1133, '2025-06-27 13:50:00', 'Viernes', 'DOMICILIO', 'Jr. Huancavelica 345, Cercado de Lima', 'TARJETA_DEBITO'),
(1134, '2025-07-12 19:55:00', 'Sábado', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1135, '2025-07-25 14:20:00', 'Viernes', 'DOMICILIO', 'Calle Talara 678, Miraflores', 'TRANSFERENCIA'),
(1136, '2025-08-15 12:35:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1137, '2025-09-17 20:25:00', 'Miércoles', 'DOMICILIO', 'Av. Angamos Este 4567, Surco', 'EFECTIVO'),
(1138, '2025-10-23 13:40:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1139, '2025-11-13 19:50:00', 'Jueves', 'DOMICILIO', 'Calle Octavio Bernal 890, San Isidro', 'PAYPAL'),
(1140, '2025-11-23 14:25:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 511-520
(1141, '2024-10-20 12:30:00', 'Domingo', 'DOMICILIO', 'Av. Los Fresnos 1234, La Molina', 'TARJETA_CREDITO'),
(1142, '2024-10-21 18:45:00', 'Lunes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1143, '2024-10-22 13:20:00', 'Martes', 'DOMICILIO', 'Jr. Ancash 567, Cercado de Lima', 'TARJETA_DEBITO'),
(1144, '2024-10-23 19:35:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1145, '2024-10-24 14:50:00', 'Jueves', 'DOMICILIO', 'Calle Gral Valle 890, Miraflores', 'TRANSFERENCIA'),
(1146, '2024-10-25 12:15:00', 'Viernes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1147, '2024-10-26 20:40:00', 'Sábado', 'DOMICILIO', 'Av. El Sol 2345, La Molina', 'EFECTIVO'),
(1148, '2024-10-27 13:35:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1149, '2024-10-28 19:20:00', 'Lunes', 'DOMICILIO', 'Calle Alfredo Salazar 678, San Isidro', 'PAYPAL'),
(1150, '2024-10-29 14:45:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 521-530
(1151, '2024-10-30 12:25:00', 'Miércoles', 'DOMICILIO', 'Av. Separadora 3456, Ate', 'TARJETA_CREDITO'),
(1152, '2024-10-31 18:50:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1153, '2024-11-01 13:15:00', 'Viernes', 'DOMICILIO', 'Jr. Miró Quesada 890, Cercado de Lima', 'TARJETA_DEBITO'),
(1154, '2024-11-02 19:40:00', 'Sábado', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1155, '2024-11-03 14:30:00', 'Domingo', 'DOMICILIO', 'Calle Perez Aranibar 234, San Isidro', 'TRANSFERENCIA'),
(1156, '2024-11-04 12:55:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1157, '2024-11-05 20:25:00', 'Martes', 'DOMICILIO', 'Av. General Garzon 1567, Jesús María', 'EFECTIVO'),
(1158, '2024-11-06 13:50:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1159, '2024-11-07 19:15:00', 'Jueves', 'DOMICILIO', 'Calle Independencia 678, Miraflores', 'PAYPAL'),
(1160, '2024-11-08 14:40:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 531-540
(1161, '2024-11-09 12:35:00', 'Sábado', 'DOMICILIO', 'Av. San Borja Central 2890, San Borja', 'TARJETA_CREDITO'),
(1162, '2024-11-10 18:30:00', 'Domingo', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1163, '2024-11-11 13:45:00', 'Lunes', 'DOMICILIO', 'Jr. Cuzco 456, Cercado de Lima', 'TARJETA_DEBITO'),
(1164, '2024-11-12 19:55:00', 'Martes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1165, '2024-11-13 14:20:00', 'Miércoles', 'DOMICILIO', 'Calle Jorge Polar 789, Miraflores', 'TRANSFERENCIA'),
(1166, '2024-11-14 12:10:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1167, '2024-11-15 20:50:00', 'Viernes', 'DOMICILIO', 'Av. Aviación 3456, San Borja', 'EFECTIVO'),
(1168, '2024-11-16 13:40:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1169, '2024-11-17 19:25:00', 'Domingo', 'DOMICILIO', 'Calle Alberto del Campo 890, Magdalena', 'PAYPAL'),
(1170, '2024-11-18 14:35:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 541-550
(1171, '2024-11-19 12:50:00', 'Martes', 'DOMICILIO', 'Av. Del Parque 4567, San Isidro', 'TARJETA_CREDITO'),
(1172, '2024-11-20 18:35:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1173, '2024-11-21 13:25:00', 'Jueves', 'DOMICILIO', 'Jr. Huancayo 234, Cercado de Lima', 'TARJETA_DEBITO'),
(1174, '2024-11-22 19:45:00', 'Viernes', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1175, '2024-11-23 14:10:00', 'Sábado', 'DOMICILIO', 'Calle Porta 567, Miraflores', 'TRANSFERENCIA'),
(1176, '2024-11-24 12:40:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1177, '2024-11-25 20:30:00', 'Lunes', 'DOMICILIO', 'Av. San Luis 1890, San Borja', 'EFECTIVO'),
(1178, '2024-11-26 13:55:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1179, '2024-11-27 19:30:00', 'Miércoles', 'DOMICILIO', 'Calle Grimaldo del Solar 678, Miraflores', 'PAYPAL'),
(1180, '2024-11-28 14:15:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 551-560
(1181, '2024-11-29 12:45:00', 'Viernes', 'DOMICILIO', 'Av. Raúl Porras Barrenechea 2345, Barranco', 'TARJETA_CREDITO'),
(1182, '2024-11-30 18:20:00', 'Sábado', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1183, '2024-12-01 13:30:00', 'Domingo', 'DOMICILIO', 'Jr. Apurímac 456, Cercado de Lima', 'TARJETA_DEBITO'),
(1184, '2024-12-02 19:50:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1185, '2024-12-03 14:35:00', 'Martes', 'DOMICILIO', 'Calle Belisario Flores 890, Lince', 'TRANSFERENCIA'),
(1186, '2024-12-04 12:20:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1187, '2024-12-05 20:45:00', 'Jueves', 'DOMICILIO', 'Av. La Mar 3456, Miraflores', 'EFECTIVO'),
(1188, '2024-12-06 13:40:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1189, '2024-12-07 19:25:00', 'Sábado', 'DOMICILIO', 'Calle Augusto Tamayo 567, San Isidro', 'PAYPAL'),
(1190, '2024-12-08 14:50:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 561-570
(1191, '2024-12-09 12:30:00', 'Lunes', 'DOMICILIO', 'Av. Los Olivos 4567, Los Olivos', 'TARJETA_CREDITO'),
(1192, '2024-12-10 18:40:00', 'Martes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1193, '2024-12-11 13:15:00', 'Miércoles', 'DOMICILIO', 'Jr. Tacna 678, Cercado de Lima', 'TARJETA_DEBITO'),
(1194, '2024-12-12 19:35:00', 'Jueves', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1195, '2024-12-13 14:20:00', 'Viernes', 'DOMICILIO', 'Calle Francisco Lazo 890, Miraflores', 'TRANSFERENCIA'),
(1196, '2024-12-14 12:55:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1197, '2024-12-15 20:25:00', 'Domingo', 'DOMICILIO', 'Av. Central 1234, San Miguel', 'EFECTIVO'),
(1198, '2024-12-16 13:50:00', 'Lunes', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1199, '2024-12-17 19:40:00', 'Martes', 'DOMICILIO', 'Calle Monte de los Olivos 567, Surco', 'PAYPAL'),
(1200, '2024-12-18 14:10:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 571-580
(1201, '2024-12-19 12:35:00', 'Jueves', 'DOMICILIO', 'Av. Angamos Oeste 2890, Surquillo', 'TARJETA_CREDITO'),
(1202, '2024-12-20 18:25:00', 'Viernes', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1203, '2024-12-21 13:40:00', 'Sábado', 'DOMICILIO', 'Jr. Washington 345, Cercado de Lima', 'TARJETA_DEBITO'),
(1204, '2024-12-22 19:55:00', 'Domingo', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1205, '2024-12-23 14:30:00', 'Lunes', 'DOMICILIO', 'Calle Miguel Grau 678, Magdalena', 'TRANSFERENCIA'),
(1206, '2024-12-24 12:15:00', 'Martes', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1207, '2024-12-25 20:50:00', 'Miércoles', 'DOMICILIO', 'Av. Domingo Orué 4567, Surco', 'EFECTIVO'),
(1208, '2024-12-26 13:35:00', 'Jueves', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1209, '2024-12-27 19:20:00', 'Viernes', 'DOMICILIO', 'Calle San Martin 890, Barranco', 'PAYPAL'),
(1210, '2024-12-28 14:45:00', 'Sábado', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA'),

-- Registros 581-590
(1211, '2024-12-29 12:20:00', 'Domingo', 'DOMICILIO', 'Av. Petit Thouars 1234, Santa Beatriz', 'TARJETA_CREDITO'),
(1212, '2024-12-30 18:45:00', 'Lunes', 'RECOJO_TIENDA', NULL, 'EFECTIVO'),
(1213, '2024-12-31 13:30:00', 'Martes', 'DOMICILIO', 'Jr. Quilca 567, Cercado de Lima', 'TARJETA_DEBITO'),
(1214, '2025-01-01 19:40:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'PAYPAL'),
(1215, '2025-01-02 14:25:00', 'Jueves', 'DOMICILIO', 'Calle Carlos Ferreyros 890, San Isidro', 'TRANSFERENCIA'),
(1216, '2025-01-03 12:50:00', 'Viernes', 'RECOJO_TIENDA', NULL, 'TARJETA_CREDITO'),
(1217, '2025-01-04 20:35:00', 'Sábado', 'DOMICILIO', 'Av. Javier Prado Este 2345, San Isidro', 'EFECTIVO'),
(1218, '2025-01-05 13:45:00', 'Domingo', 'PARA_LLEVAR', NULL, 'TARJETA_DEBITO'),
(1219, '2025-01-06 19:15:00', 'Lunes', 'DOMICILIO', 'Calle Manuel Villavicencio 678, Lince', 'PAYPAL'),
(1220, '2025-01-07 14:55:00', 'Martes', 'RECOJO_TIENDA', NULL, 'TRANSFERENCIA'),

-- Registros 591-600
(1221, '2025-01-10 12:40:00', 'Viernes', 'DOMICILIO', 'Av. Arequipa 3456, Lima', 'TARJETA_CREDITO'),
(1222, '2025-01-15 18:30:00', 'Miércoles', 'PARA_LLEVAR', NULL, 'EFECTIVO'),
(1223, '2025-01-20 13:25:00', 'Lunes', 'DOMICILIO', 'Jr. Huallaga 890, Cercado de Lima', 'TARJETA_DEBITO'),
(1224, '2025-01-25 19:50:00', 'Sábado', 'RECOJO_TIENDA', NULL, 'PAYPAL'),
(1225, '2025-01-31 14:35:00', 'Viernes', 'DOMICILIO', 'Calle Manuel Segura 234, Lince', 'TRANSFERENCIA'),
(1226, '2025-02-06 12:20:00', 'Jueves', 'PARA_LLEVAR', NULL, 'TARJETA_CREDITO'),
(1227, '2025-02-13 20:45:00', 'Jueves', 'DOMICILIO', 'Av. Miguel Grau 1567, Callao', 'EFECTIVO'),
(1228, '2025-02-19 13:40:00', 'Miércoles', 'RECOJO_TIENDA', NULL, 'TARJETA_DEBITO'),
(1229, '2025-02-25 19:25:00', 'Martes', 'DOMICILIO', 'Calle Víctor Maúrtua 678, San Isidro', 'PAYPAL'),
(1230, '2025-03-04 14:50:00', 'Martes', 'PARA_LLEVAR', NULL, 'TRANSFERENCIA');

-- ============================================================================
-- RESUMEN ESTADÍSTICO
-- ============================================================================
-- Total de registros insertados: 600
-- Rango de carrito_item_id: 631-1230 (hacen referencia a insert_carrito.sql)
-- Rango de fechas: Octubre 2024 - Noviembre 2025
-- Tipos de entrega:
--   - DOMICILIO: ~60% (incluye direcciones completas)
--   - RECOJO_TIENDA: ~20% (sin dirección)
--   - PARA_LLEVAR: ~20% (sin dirección)
-- Métodos de pago distribuidos equitativamente:
--   - TARJETA_CREDITO: 20%
--   - EFECTIVO: 20%
--   - TARJETA_DEBITO: 20%
--   - PAYPAL: 20%
--   - TRANSFERENCIA: 20%
-- ============================================================================
