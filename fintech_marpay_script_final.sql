-- =====================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS
-- PROYECTO: MarPay - Sistema de Billetera Virtual
-- AUTOR: Rosato, Macarena Ayelén.
-- FECHA: Diciembre 2025
-- VERSIÓN: 2.0
-- DESCRIPCIÓN: Script para crear la estructura completa
--              de la base de datos de MarPay, fintech de
--              billetera virtual digital.
-- =====================================================

-- =====================================================
-- 1. ELIMINACIÓN Y CREACIÓN DE LA BASE DE DATOS
-- =====================================================

DROP DATABASE IF EXISTS `fintech_marpay_rosato_macarena`;
CREATE DATABASE `fintech_marpay_rosato_macarena`;

USE `fintech_marpay_rosato_macarena`;

-- =====================================================
-- 2. CREACIÓN DE TABLAS DE CATÁLOGO
-- =====================================================

-- -----------------------------------------------------
-- Tabla: TIPOS_TRANSACCION
-- Descripción: Define los tipos de transacciones
--              permitidas en la plataforma
-- -----------------------------------------------------
CREATE TABLE TIPOS_TRANSACCION (
    tipo_id VARCHAR(2) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(200),
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_activo (activo)
);

-- -----------------------------------------------------
-- Tabla: ESTADOS_TRANSACCION
-- Descripción: Define los estados posibles de una
--              transacción
-- -----------------------------------------------------
CREATE TABLE ESTADOS_TRANSACCION (
    estado_id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    descripcion VARCHAR(100) NOT NULL,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_codigo (codigo)
);

-- =====================================================
-- 3. CREACIÓN DE TABLAS PRINCIPALES
-- =====================================================

-- -----------------------------------------------------
-- Tabla: CLIENTES
-- Descripción: Almacena información de los clientes
--              internos de MarPay
-- -----------------------------------------------------
CREATE TABLE CLIENTES (
    cvu_id VARCHAR(22) PRIMARY KEY,
    titular VARCHAR(200) NOT NULL,
    cuit_origen VARCHAR(13) NOT NULL UNIQUE,
    email VARCHAR(150),
    telefono VARCHAR(20),
    fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    
    INDEX idx_cuit (cuit_origen),
    INDEX idx_titular (titular),
    INDEX idx_activo (activo)
);

-- -----------------------------------------------------
-- Tabla: TRANSACCIONES
-- Descripción: Registro de todas las transacciones
--              realizadas en la plataforma
-- -----------------------------------------------------
CREATE TABLE TRANSACCIONES (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cvu_id VARCHAR(22) NOT NULL,
    cuit_origen VARCHAR(13) NOT NULL,
    cvu_origen VARCHAR(22) NOT NULL,
    tipo VARCHAR(2) NOT NULL,
    importe DECIMAL(15,2) NOT NULL,
    visible BOOLEAN NOT NULL DEFAULT TRUE,
    estado_id INT NOT NULL,
    id_coelsa VARCHAR(50),
    titular VARCHAR(200) NOT NULL,
    cuit_destino VARCHAR(13),
    origen VARCHAR(22),
    nota VARCHAR(500),
    fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    -- Claves foráneas
    FOREIGN KEY (cvu_id) REFERENCES CLIENTES(cvu_id),
    FOREIGN KEY (tipo) REFERENCES TIPOS_TRANSACCION(tipo_id),
    FOREIGN KEY (estado_id) REFERENCES ESTADOS_TRANSACCION(estado_id),
    
    -- Restricciones de negocio
    CHECK (importe > 0),
    
    -- Índices para optimización de consultas
    INDEX idx_cvu_id (cvu_id),
    INDEX idx_tipo (tipo),
    INDEX idx_estado (estado_id),
    INDEX idx_fecha_hora (fecha_hora),
    INDEX idx_cuit_origen (cuit_origen),
    INDEX idx_cuit_destino (cuit_destino),
    INDEX idx_visible (visible),
    INDEX idx_importe (importe)
);

-- =====================================================
-- 4. INSERCIÓN DE DATOS INICIALES (CATÁLOGOS)
-- =====================================================

-- Tipos de transacción
INSERT INTO TIPOS_TRANSACCION (tipo_id, nombre, descripcion, activo) VALUES
('PI', 'Transferencia entrante', 'Transferencia recibida de otra cuenta', TRUE),
('PO', 'Transferencia saliente', 'Transferencia enviada a otra cuenta', TRUE);

-- Estados de transacción
INSERT INTO ESTADOS_TRANSACCION (codigo, descripcion) VALUES
('PENDIENTE', 'Transacción pendiente de procesamiento'),
('PROCESADA', 'Transacción procesada exitosamente'),
('RECHAZADA', 'Transacción rechazada'),
('REVERSADA', 'Transacción reversada'),
('EN_PROCESO', 'Transacción en proceso de validación');

-- =====================================================
-- 5. VISTAS ÚTILES PARA CONSULTAS
-- =====================================================

-- Vista: Información completa de clientes con resumen
CREATE VIEW v_clientes_resumen AS
SELECT 
    c.cvu_id,
    c.titular,
    c.cuit_origen,
    c.email,
    c.fecha_alta,
    c.activo,
    COUNT(t.id) AS total_transacciones,
    SUM(CASE WHEN t.tipo = 'PI' THEN t.importe ELSE 0 END) AS total_ingresos,
    SUM(CASE WHEN t.tipo = 'PO' THEN t.importe ELSE 0 END) AS total_egresos,
    MAX(t.fecha_hora) AS ultima_transaccion
FROM CLIENTES c
LEFT JOIN TRANSACCIONES t ON c.cvu_id = t.cvu_id
GROUP BY c.cvu_id;

-- Vista: Transacciones completas con información detallada
CREATE VIEW v_transacciones_completo AS
SELECT 
    t.id,
    t.cvu_id,
    c.titular AS cliente_titular,
    t.cuit_origen,
    t.cvu_origen,
    tt.nombre AS tipo_transaccion,
    CONCAT('$', FORMAT(t.importe, 2)) AS importe_formateado,
    t.importe,
    t.visible,
    et.descripcion AS estado_descripcion,
    t.id_coelsa,
    t.titular AS titular_destino,
    t.cuit_destino,
    t.origen,
    t.nota,
    DATE_FORMAT(t.fecha_hora, '%d/%m/%Y %H:%i:%s') AS fecha_hora_formateada,
    t.fecha_hora
FROM TRANSACCIONES t
INNER JOIN CLIENTES c ON t.cvu_id = c.cvu_id
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN ESTADOS_TRANSACCION et ON t.estado_id = et.estado_id;

-- Vista: Movimientos diarios resumidos
CREATE VIEW v_movimientos_diarios AS
SELECT 
    DATE(t.fecha_hora) AS fecha,
    tt.nombre AS tipo_movimiento,
    COUNT(t.id) AS cantidad_operaciones,
    SUM(t.importe) AS volumen_total,
    AVG(t.importe) AS promedio_importe,
    MIN(t.importe) AS importe_minimo,
    MAX(t.importe) AS importe_maximo
FROM TRANSACCIONES t
INNER JOIN TIPOS_TRANSACCION tt ON t.tipo = tt.tipo_id
INNER JOIN ESTADOS_TRANSACCION et ON t.estado_id = et.estado_id
WHERE et.codigo = 'PROCESADA'
GROUP BY DATE(t.fecha_hora), tt.nombre
ORDER BY fecha DESC, tt.nombre;

-- =====================================================
-- FIN DEL SCRIPT
-- =====================================================