-- =====================================================
-- SCRIPT DE DATOS DE PRUEBA Y CONSULTAS
-- PROYECTO: MarPay - Sistema de Billetera Virtual
-- AUTOR: Rosato, Macarena Ayelén.
-- FECHA: Diciembre 2025
-- VERSIÓN: 2.0
-- DESCRIPCIÓN: Script para insertar datos de prueba y
--              ejecutar consultas de movimientos
-- =====================================================

USE `fintech_marpay_rosato_macarena`;

-- =====================================================
-- 1. INSERCIÓN DE CLIENTES INTERNOS (CVU MarPay)
-- =====================================================

INSERT INTO CLIENTES (cvu_id, titular, cuit_origen, email, telefono, fecha_alta, activo) VALUES
('0000211120001234567890', 'Juan Pérez', '20-12345678-9', 'juan.perez@email.com', '1112345678', '2025-01-15 10:00:00', TRUE),
('0000211120002345678901', 'María González', '27-23456789-3', 'maria.gonzalez@email.com', '1123456789', '2025-02-20 14:30:00', TRUE),
('0000211120003456789012', 'Carlos Rodríguez', '20-34567890-1', 'carlos.rodriguez@email.com', '1134567890', '2025-03-10 09:15:00', TRUE),
('0000211120004567890123', 'Ana Martínez', '27-45678901-5', 'ana.martinez@email.com', '1145678901', '2025-04-05 16:45:00', TRUE),
('0000211120005678901234', 'Pedro López', '20-56789012-7', 'pedro.lopez@email.com', '1156789012', '2025-05-18 11:20:00', TRUE),
('0000211120006789012345', 'Laura Fernández', '27-67890123-9', 'laura.fernandez@email.com', '1167890123', '2025-06-22 13:00:00', TRUE),
('0000211120007890123456', 'Diego Ramírez', '20-78901234-2', 'diego.ramirez@email.com', '1178901234', '2025-07-30 10:30:00', TRUE),
('0000211120008901234567', 'Sofía Torres', '27-89012345-4', 'sofia.torres@email.com', '1189012345', '2025-08-12 15:45:00', TRUE);

-- =====================================================
-- 2. INSERCIÓN DE TRANSACCIONES
-- =====================================================

INSERT INTO TRANSACCIONES (cvu_id, cuit_origen, cvu_origen, tipo, importe, visible, estado_id, id_coelsa, titular, cuit_destino, origen, nota, fecha_hora) VALUES

-- Transferencias entrantes (PI) - Diciembre Semana 1
('0000211120001234567890', '30-71234567-8', '0170001120000001234567', 'PI', 50000.00, TRUE, 2, 'COELSA001234', 'Empresa XYZ SA', '30-71234567-8', '0170001120000001234567', 'Pago de servicios profesionales', '2025-12-01 10:15:00'),
('0000211120002345678901', '33-82345678-9', '0340002220000002345678', 'PI', 35000.00, TRUE, 2, 'COELSA001235', 'Comercio ABC SRL', '33-82345678-9', '0340002220000002345678', 'Cobro de venta', '2025-12-01 11:30:00'),
('0000211120003456789012', '20-93456789-0', '0720003330000003456789', 'PI', 75000.00, TRUE, 2, 'COELSA001236', 'Roberto Silva', '20-93456789-0', '0720003330000003456789', 'Préstamo personal', '2025-12-02 09:45:00'),
('0000211120004567890123', '27-04567890-1', '0150004440000004567890', 'PI', 28000.00, TRUE, 2, 'COELSA001237', 'Patricia Gómez', '27-04567890-1', '0150004440000004567890', 'Devolución anticipo', '2025-12-02 14:20:00'),
('0000211120005678901234', '30-15678901-2', '0290005550000005678901', 'PI', 120000.00, TRUE, 2, 'COELSA001238', 'Tech Solutions SA', '30-15678901-2', '0290005550000005678901', 'Cobro desarrollo software', '2025-12-03 16:00:00'),

-- Transferencias salientes (PO) - Diciembre Semana 1
('0000211120001234567890', '20-12345678-9', '0000211120001234567890', 'PO', 15000.00, TRUE, 2, 'COELSA001239', 'Supermercado Central', '30-26789012-3', '0170006660000006789012', 'Compra supermercado', '2025-12-03 18:30:00'),
('0000211120002345678901', '27-23456789-3', '0000211120002345678901', 'PO', 8500.00, TRUE, 2, 'COELSA001240', 'Farmacia del Pueblo', '33-37890123-4', '0720007770000007890123', 'Compra medicamentos', '2025-12-04 10:15:00'),
('0000211120003456789012', '20-34567890-1', '0000211120003456789012', 'PO', 45000.00, TRUE, 2, 'COELSA001241', 'Inmobiliaria Norte', '30-48901234-5', '0340008880000008901234', 'Pago alquiler diciembre', '2025-12-04 11:45:00'),
('0000211120004567890123', '27-45678901-5', '0000211120004567890123', 'PO', 12000.00, TRUE, 2, 'COELSA001242', 'Gimnasio Fitness Pro', '33-59012345-6', '0150009990000009012345', 'Cuota mensual gimnasio', '2025-12-05 08:00:00'),

-- Transferencias entrantes (PI) - Diciembre Semana 2
('0000211120006789012345', '30-60123456-7', '0290001110000001111111', 'PI', 65000.00, TRUE, 2, 'COELSA001243', 'Marketing Digital SA', '30-60123456-7', '0290001110000001111111', 'Cobro campaña publicitaria', '2025-12-06 14:30:00'),
('0000211120007890123456', '20-71234567-8', '0720002220000002222222', 'PI', 42000.00, TRUE, 2, 'COELSA001244', 'Estudio Contable Pérez', '30-82345678-9', '0170003330000003333333', 'Honorarios profesionales', '2025-12-07 09:15:00'),
('0000211120008901234567', '27-93456789-0', '0340004440000004444444', 'PI', 55000.00, TRUE, 2, 'COELSA001245', 'Restaurante La Esquina', '33-04567890-1', '0150005550000005555555', 'Venta productos', '2025-12-07 12:00:00'),
('0000211120001234567890', '33-15678901-2', '0290006660000006666666', 'PI', 38000.00, TRUE, 2, 'COELSA001246', 'Transportes Rápidos SRL', '33-15678901-2', '0290006660000006666666', 'Pago flete', '2025-12-08 10:30:00'),

-- Transferencias salientes (PO) - Diciembre Semana 2
('0000211120005678901234', '20-56789012-7', '0000211120005678901234', 'PO', 25000.00, TRUE, 2, 'COELSA001247', 'Librería Escolar', '30-26789012-3', '0720007770000007777777', 'Compra material escolar', '2025-12-08 15:45:00'),
('0000211120006789012345', '27-67890123-9', '0000211120006789012345', 'PO', 18500.00, TRUE, 2, 'COELSA001248', 'Clínica Médica Central', '33-37890123-4', '0170008880000008888888', 'Consulta médica especializada', '2025-12-09 11:20:00'),
('0000211120007890123456', '20-78901234-2', '0000211120007890123456', 'PO', 32000.00, TRUE, 2, 'COELSA001249', 'Seguros del Sur', '30-48901234-5', '0340009990000009999999', 'Prima seguro auto', '2025-12-09 16:00:00'),
('0000211120008901234567', '27-89012345-4', '0000211120008901234567', 'PO', 9800.00, TRUE, 2, 'COELSA001250', 'Veterinaria Amigos', '33-59012345-6', '0150001110000001010101', 'Consulta veterinaria', '2025-12-10 09:30:00'),

-- Transferencias entrantes (PI) - Diciembre Semana 3
('0000211120002345678901', '20-12345678-9', '0290002220000002020202', 'PI', 48000.00, TRUE, 2, 'COELSA001251', 'Constructora del Norte', '30-71234567-8', '0720003330000003030303', 'Cobro obra realizada', '2025-12-11 13:15:00'),
('0000211120003456789012', '27-23456789-3', '0170004440000004040404', 'PI', 67000.00, TRUE, 2, 'COELSA001252', 'Diseño Gráfico Creativo', '33-82345678-9', '0340005550000005050505', 'Proyecto diseño completo', '2025-12-12 10:45:00'),
('0000211120004567890123', '30-34567890-1', '0150006660000006060606', 'PI', 52000.00, TRUE, 2, 'COELSA001253', 'Asesoría Legal García', '30-93456789-0', '0290007770000007070707', 'Honorarios legales', '2025-12-13 14:00:00'),
('0000211120005678901234', '20-45678901-5', '0720008880000008080808', 'PI', 39000.00, TRUE, 2, 'COELSA001254', 'Arquitectura Moderna', '20-04567890-1', '0170009990000009090909', 'Planos arquitectónicos', '2025-12-13 16:30:00'),

-- Transferencias salientes (PO) - Diciembre Semana 3
('0000211120001234567890', '20-12345678-9', '0000211120001234567890', 'PO', 22000.00, TRUE, 2, 'COELSA001255', 'Electrodomésticos Hogar', '30-26789012-3', '0340001110000001111222', 'Compra heladera', '2025-12-14 11:00:00'),
('0000211120002345678901', '27-23456789-3', '0000211120002345678901', 'PO', 14500.00, TRUE, 2, 'COELSA001256', 'Mueblería Confort', '33-37890123-4', '0150002220000002222333', 'Compra muebles', '2025-12-14 15:20:00'),
('0000211120003456789012', '20-34567890-1', '0000211120003456789012', 'PO', 35000.00, TRUE, 2, 'COELSA001257', 'Universidad Nacional', '30-48901234-5', '0290003330000003333444', 'Pago cuota universitaria', '2025-12-15 09:45:00'),
('0000211120004567890123', '27-45678901-5', '0000211120004567890123', 'PO', 7800.00, TRUE, 2, 'COELSA001258', 'Streaming Plus', '33-59012345-6', '0720004440000004444555', 'Suscripción streaming', '2025-12-16 08:15:00'),

-- Transferencias entre clientes internos MarPay
('0000211120001234567890', '27-23456789-3', '0000211120002345678901', 'PI', 15000.00, TRUE, 2, 'COELSA001259', 'María González', '27-23456789-3', '0000211120002345678901', 'Pago préstamo', '2025-12-17 10:30:00'),
('0000211120002345678901', '27-23456789-3', '0000211120002345678901', 'PO', 15000.00, TRUE, 2, 'COELSA001260', 'Juan Pérez', '20-12345678-9', '0000211120001234567890', 'Cobro préstamo', '2025-12-17 10:30:00'),

('0000211120003456789012', '27-45678901-5', '0000211120004567890123', 'PI', 8500.00, TRUE, 2, 'COELSA001261', 'Ana Martínez', '27-45678901-5', '0000211120004567890123', 'Regalo cumpleaños', '2025-12-18 14:00:00'),
('0000211120004567890123', '27-45678901-5', '0000211120004567890123', 'PO', 8500.00, TRUE, 2, 'COELSA001262', 'Carlos Rodríguez', '20-34567890-1', '0000211120003456789012', 'Regalo enviado', '2025-12-18 14:00:00'),

('0000211120005678901234', '27-67890123-9', '0000211120006789012345', 'PI', 12000.00, TRUE, 2, 'COELSA001263', 'Laura Fernández', '27-67890123-9', '0000211120006789012345', 'Pago trabajo freelance', '2025-12-19 11:45:00'),
('0000211120006789012345', '27-67890123-9', '0000211120006789012345', 'PO', 12000.00, TRUE, 2, 'COELSA001264', 'Pedro López', '20-56789012-7', '0000211120005678901234', 'Cobro trabajo', '2025-12-19 11:45:00'),

-- Transferencias de la última semana
('0000211120007890123456', '30-71234567-8', '0170001120000001234999', 'PI', 78000.00, TRUE, 2, 'COELSA001265', 'Consultoría Empresarial', '30-71234567-8', '0170001120000001234999', 'Asesoramiento estratégico', '2025-12-20 13:30:00'),
('0000211120008901234567', '20-82345678-9', '0340002220000002345888', 'PI', 45000.00, TRUE, 2, 'COELSA001266', 'Desarrollo Web Pro', '33-82345678-9', '0340002220000002345888', 'Página web corporativa', '2025-12-20 16:00:00'),
('0000211120001234567890', '20-12345678-9', '0000211120001234567890', 'PO', 19500.00, TRUE, 2, 'COELSA001267', 'Tienda Ropa Moderna', '30-26789012-3', '0720003330000003456777', 'Compra ropa', '2025-12-21 10:15:00'),
('0000211120002345678901', '27-23456789-3', '0000211120002345678901', 'PO', 6800.00, TRUE, 2, 'COELSA001268', 'Restaurante Gourmet', '33-37890123-4', '0150004440000004567666', 'Cena familiar', '2025-12-21 20:30:00'),

-- Transacciones de HOY
('0000211120003456789012', '30-93456789-0', '0290005550000005678555', 'PI', 32000.00, TRUE, 2, 'COELSA001269', 'Servicios IT', '30-93456789-0', '0290005550000005678555', 'Soporte técnico mensual', CONCAT(CURDATE(), ' 09:30:00')),
('0000211120004567890123', '20-04567890-1', '0340006660000006789444', 'PI', 25000.00, TRUE, 2, 'COELSA001270', 'Capacitación Online', '30-48901234-5', '0340006660000006789444', 'Curso profesional', CONCAT(CURDATE(), ' 11:15:00')),
('0000211120005678901234', '20-56789012-7', '0000211120005678901234', 'PO', 18000.00, TRUE, 2, 'COELSA001271', 'Gastos Varios', '33-59012345-6', '0150007770000007890333', 'Compras del mes', CONCAT(CURDATE(), ' 14:45:00')),
('0000211120006789012345', '27-67890123-9', '0000211120006789012345', 'PO', 11500.00, TRUE, 2, 'COELSA001272', 'Servicios Públicos', '30-60123456-7', '0290008880000008901222', 'Pago servicios', CONCAT(CURDATE(), ' 16:20:00')),

-- Transacciones PENDIENTES (en proceso)
('0000211120007890123456', '20-71234567-8', '0720009990000009012111', 'PI', 42000.00, TRUE, 1, 'COELSA001273', 'Cliente Corporativo', '30-71234567-8', '0720009990000009012111', 'Pendiente validación', NOW()),
('0000211120008901234567', '27-89012345-4', '0000211120008901234567', 'PO', 9500.00, TRUE, 5, 'COELSA001274', 'Proveedor Varios', '33-82345678-9', '0170001110000001123000', 'En proceso de autorización', NOW()),
('0000211120001234567890', '33-15678901-2', '0340002220000002234000', 'PI', 55000.00, TRUE, 5, 'COELSA001275', 'Empresa Asociada', '33-15678901-2', '0340002220000002234000', 'Aguardando confirmación', NOW());

-- =====================================================
-- 3. CONSULTAS PARA VISUALIZAR MOVIMIENTOS
-- =====================================================

-- -----------------------------------------------------
-- Consulta 1: TODOS los movimientos ordenados por fecha
-- -----------------------------------------------------
SELECT 
    t.id AS 'ID',
    t.cvu_id AS 'CVU Cliente',
    c.titular AS 'Cliente',
    t.cuit_origen AS 'CUIT Origen',
    t.cvu_origen AS 'CVU Origen',
    tt.nombre AS 'Tipo',
    CONCAT('$', FORMAT(t.importe, 2)) AS 'Importe',
    CASE WHEN t.visible = 1 THEN 'Sí' ELSE 'No' END AS 'Visible',
    et.descripcion AS 'Estado',
    t.id_coelsa AS 'ID Coelsa',
    t.titular AS 'Titular',
    t.cuit_destino AS 'CUIT Destino',
    t.origen AS 'Origen',
    t.nota AS 'Nota',
    DATE_FORMAT(t.fecha_hora, '%d/%m/%Y %H:%i:%s') AS 'Fecha/Hora'
FROM TRANSACCIONES t
INNER JOIN CLIENTES c ON t.cvu_id = c.cvu_id
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN ESTADOS_TRANSACCION et ON t.estado_id = et.estado_id
ORDER BY t.fecha_hora DESC;

-- -----------------------------------------------------
-- Consulta 2: Movimientos del día actual (HOY)
-- -----------------------------------------------------
SELECT 
    t.id AS 'ID',
    c.titular AS 'Cliente',
    tt.nombre AS 'Tipo',
    CONCAT('$', FORMAT(t.importe, 2)) AS 'Importe',
    t.titular AS 'Titular Destino/Origen',
    et.descripcion AS 'Estado',
    TIME(t.fecha_hora) AS 'Hora',
    t.nota AS 'Nota'
FROM TRANSACCIONES t
INNER JOIN CLIENTES c ON t.cvu_id = c.cvu_id
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN ESTADOS_TRANSACCION et ON t.estado_id = et.estado_id
WHERE DATE(t.fecha_hora) = CURDATE()
ORDER BY t.fecha_hora DESC;

-- -----------------------------------------------------
-- Consulta 3: Movimientos por cliente específico
-- Cambiar el CVU para ver otro cliente
-- -----------------------------------------------------
SELECT 
    t.id AS 'ID',
    DATE_FORMAT(t.fecha_hora, '%d/%m/%Y %H:%i') AS 'Fecha',
    tt.nombre AS 'Tipo',
    CASE 
        WHEN t.tipo = 'PI' THEN CONCAT('+$', FORMAT(t.importe, 2))
        WHEN t.tipo = 'PO' THEN CONCAT('-$', FORMAT(t.importe, 2))
    END AS 'Movimiento',
    t.titular AS 'Contraparte',
    t.nota AS 'Concepto',
    et.descripcion AS 'Estado'
FROM TRANSACCIONES t
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN ESTADOS_TRANSACCION et ON t.estado_id = et.estado_id
WHERE t.cvu_id = '0000211120001234567890'  -- Cambiar CVU aquí
ORDER BY t.fecha_hora DESC;

-- -----------------------------------------------------
-- Consulta 4: Resumen de clientes con totales
-- -----------------------------------------------------
SELECT 
    c.cvu_id AS 'CVU',
    c.titular AS 'Titular',
    c.cuit_origen AS 'CUIT',
    COUNT(t.id) AS 'Total Operaciones',
    CONCAT('$', FORMAT(SUM(CASE WHEN t.tipo = 'PI' THEN t.importe ELSE 0 END), 2)) AS 'Total Ingresos',
    CONCAT('$', FORMAT(SUM(CASE WHEN t.tipo = 'PO' THEN t.importe ELSE 0 END), 2)) AS 'Total Egresos',
    CONCAT('$', FORMAT(
        SUM(CASE WHEN t.tipo = 'PI' THEN t.importe ELSE 0 END) - 
        SUM(CASE WHEN t.tipo = 'PO' THEN t.importe ELSE 0 END), 2
    )) AS 'Saldo Neto'
FROM CLIENTES c
LEFT JOIN TRANSACCIONES t ON c.cvu_id = t.cvu_id AND t.estado_id = 2
GROUP BY c.cvu_id
ORDER BY (SUM(CASE WHEN t.tipo = 'PI' THEN t.importe ELSE 0 END) - 
          SUM(CASE WHEN t.tipo = 'PO' THEN t.importe ELSE 0 END)) DESC;

-- -----------------------------------------------------
-- Consulta 5: Últimas 10 transacciones procesadas
-- -----------------------------------------------------
SELECT 
    t.id AS 'ID',
    DATE_FORMAT(t.fecha_hora, '%d/%m/%Y %H:%i') AS 'Fecha',
    c.titular AS 'Cliente',
    tt.nombre AS 'Tipo',
    CONCAT('$', FORMAT(t.importe, 2)) AS 'Importe',
    t.titular AS 'Contraparte',
    t.id_coelsa AS 'ID Coelsa'
FROM TRANSACCIONES t
INNER JOIN CLIENTES c ON t.cvu_id = c.cvu_id
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
WHERE t.estado_id = 2  -- Solo procesadas
ORDER BY t.fecha_hora DESC
LIMIT 10;

-- -----------------------------------------------------
-- Consulta 6: Transacciones PENDIENTES o EN PROCESO
-- -----------------------------------------------------
SELECT 
    t.id AS 'ID',
    DATE_FORMAT(t.fecha_hora, '%d/%m/%Y %H:%i:%s') AS 'Fecha/Hora',
    c.titular AS 'Cliente',
    tt.nombre AS 'Tipo',
    CONCAT('$', FORMAT(t.importe, 2)) AS 'Importe',
    t.titular AS 'Contraparte',
    et.descripcion AS 'Estado',
    t.nota AS 'Nota',
    TIMESTAMPDIFF(MINUTE, t.fecha_hora, NOW()) AS 'Minutos Esperando'
FROM TRANSACCIONES t
INNER JOIN CLIENTES c ON t.cvu_id = c.cvu_id
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN ESTADOS_TRANSACCION et ON t.estado_id = et.estado_id
WHERE t.estado_id IN (1, 5)  -- Pendiente o En proceso
ORDER BY t.fecha_hora ASC;

-- -----------------------------------------------------
-- Consulta 7: Volumen operado por tipo (HOY)
-- -----------------------------------------------------
SELECT 
    tt.nombre AS 'Tipo Transacción',
    COUNT(t.id) AS 'Cantidad',
    CONCAT('$', FORMAT(SUM(t.importe), 2)) AS 'Volumen Total',
    CONCAT('$', FORMAT(AVG(t.importe), 2)) AS 'Promedio',
    CONCAT('$', FORMAT(MIN(t.importe), 2)) AS 'Mínimo',
    CONCAT('$', FORMAT(MAX(t.importe), 2)) AS 'Máximo'
FROM TRANSACCIONES t
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
WHERE DATE(t.fecha_hora) = CURDATE()
    AND t.estado_id = 2
GROUP BY tt.tipo_id
ORDER BY SUM(t.importe) DESC;

-- -----------------------------------------------------
-- Consulta 8: Top 5 clientes con más movimientos
-- -----------------------------------------------------
SELECT 
    c.titular AS 'Cliente',
    c.cuit_origen AS 'CUIT',
    COUNT(t.id) AS 'Operaciones',
    CONCAT('$', FORMAT(SUM(t.importe), 2)) AS 'Volumen Total',
    DATE_FORMAT(MAX(t.fecha_hora), '%d/%m/%Y %H:%i') AS 'Última Operación'
FROM CLIENTES c
INNER JOIN TRANSACCIONES t ON c.cvu_id = t.cvu_id
WHERE t.estado_id = 2
GROUP BY c.cvu_id
ORDER BY SUM(t.importe) DESC
LIMIT 5;

-- -----------------------------------------------------
-- Consulta 9: Dashboard ejecutivo - Métricas generales
-- -----------------------------------------------------
SELECT 'Total Clientes Activos' AS 'Métrica', COUNT(*) AS 'Valor'
FROM CLIENTES WHERE activo = TRUE

UNION ALL

SELECT 'Transacciones Hoy', COUNT(*)
FROM TRANSACCIONES
WHERE DATE(fecha_hora) = CURDATE()

UNION ALL

SELECT 'Volumen Operado Hoy', CONCAT('$', FORMAT(SUM(importe), 2))
FROM TRANSACCIONES
WHERE DATE(fecha_hora) = CURDATE() AND estado_id = 2

UNION ALL

SELECT 'Transacciones Pendientes', COUNT(*)
FROM TRANSACCIONES
WHERE estado_id IN (1, 5)

UNION ALL

SELECT 'Volumen Total Mes', CONCAT('$', FORMAT(SUM(importe), 2))
FROM TRANSACCIONES
WHERE MONTH(fecha_hora) = MONTH(CURDATE())
    AND YEAR(fecha_hora) = YEAR(CURDATE())
    AND estado_id = 2;

-- -----------------------------------------------------
-- Consulta 10: Movimientos entre clientes internos
-- -----------------------------------------------------
SELECT 
    t.id AS 'ID',
    DATE_FORMAT(t.fecha_hora, '%d/%m/%Y %H:%i') AS 'Fecha',
    c_origen.titular AS 'Cliente',
    t.cvu_origen AS 'CVU',
    tt.nombre AS 'Tipo',
    CONCAT('$', FORMAT(t.importe, 2)) AS 'Importe',
    t.titular AS 'Cliente',
    t.origen AS 'Origen',
    t.nota AS 'Concepto'
FROM TRANSACCIONES t
INNER JOIN CLIENTES c_origen ON t.cvu_id = c_origen.cvu_id
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN CLIENTES c_destino ON t.origen = c_destino.cvu_id
WHERE t.origen LIKE '0000211120%'  -- CVU MarPay
    AND t.estado_id = 2
ORDER BY t.fecha_hora DESC;

-- =====================================================
-- FIN DEL SCRIPT DE CONSULTAS
-- =====================================================