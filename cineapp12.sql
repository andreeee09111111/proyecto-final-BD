-- ============================================================
-- PROYECTO FINAL CINEAPP - SCRIPT COMPLETO CON VENTAS
-- ============================================================

-- 1) Crear base de datos
DROP DATABASE IF EXISTS cineapp12;
CREATE DATABASE cineapp12;
USE cineapp12;

-- 2) Tablas principales
CREATE TABLE usuarios (
  id_usuario BIGINT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  ap_paterno VARCHAR(100),
  ap_materno VARCHAR(100),
  email VARCHAR(150) NOT NULL UNIQUE,
  telefono VARCHAR(30),
  password VARCHAR(255) NOT NULL,
  fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE peliculas (
  id_pelicula BIGINT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(200) NOT NULL,
  director VARCHAR(100),
  fecha_estreno DATE,
  clasificacion VARCHAR(10)
);

CREATE TABLE salas (
  id_sala BIGINT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  capacidad INT NOT NULL
);

CREATE TABLE funciones (
  id_funcion BIGINT PRIMARY KEY AUTO_INCREMENT,
  id_pelicula BIGINT NOT NULL,
  id_sala BIGINT NOT NULL,
  fecha DATETIME NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (id_pelicula) REFERENCES peliculas(id_pelicula),
  FOREIGN KEY (id_sala) REFERENCES salas(id_sala)
);

-- TABLA DE VENTAS/COMPRAS (CORREGIDA)
CREATE TABLE compras (
  id_compra BIGINT PRIMARY KEY AUTO_INCREMENT,
  id_usuario BIGINT NOT NULL,
  id_funcion BIGINT NOT NULL,
  cantidad INT NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  canal VARCHAR(20) NOT NULL, -- web, app, taquilla
  fecha_compra DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
  FOREIGN KEY (id_funcion) REFERENCES funciones(id_funcion)
);

CREATE TABLE pagos (
  id_pago BIGINT PRIMARY KEY AUTO_INCREMENT,
  id_compra BIGINT NOT NULL,
  fecha_pago DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  monto DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (id_compra) REFERENCES compras(id_compra)
);

-- Tabla auxiliar para seguimiento de clientes
CREATE TABLE seguimiento_clientes(
  id_seguimiento BIGINT PRIMARY KEY AUTO_INCREMENT,
  id_compra BIGINT NOT NULL,
  id_usuario BIGINT NOT NULL,
  canal VARCHAR(20) NOT NULL,
  nombre_cliente VARCHAR(150) NOT NULL,
  fecha_evento DATETIME NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 3) Datos de ejemplo
INSERT INTO usuarios(nombre, ap_paterno, ap_materno, email, telefono, password)
VALUES
('Juan','Perez','Lopez','juan@example.com','555111222','1234'),
('Maria','Gomez','Santos','maria@example.com','555333444','abcd'),
('Luis','Martinez','Diaz','luis@example.com','555666777','qwerty'),
('Ana','Rodriguez','Garcia','ana@example.com','555888999','pass123'),
('Carlos','Hernandez','Luna','carlos@example.com','555000111','clave456');

INSERT INTO peliculas(titulo,director,fecha_estreno,clasificacion)
VALUES
('Avengers: Endgame','Anthony Russo','2019-04-26','B'),
('Titanic','James Cameron','1997-12-19','B15'),
('Super Mario Bros','Aaron Horvath','2023-04-07','AA'),
('Spider-Man: No Way Home','Jon Watts','2021-12-17','B'),
('The Batman','Matt Reeves','2022-03-04','B15'),
('Avatar: The Way of Water','James Cameron','2022-12-16','B');

INSERT INTO salas(nombre,capacidad) VALUES
('Sala 1 - Premium',120),
('Sala 2 - 3D',100),
('Sala 3 - IMAX',150),
('Sala 4 - Standard',80),
('Sala 5 - VIP',60);

INSERT INTO funciones(id_pelicula,id_sala,fecha,precio) VALUES
(1,1,'2025-10-10 18:00:00',95.00),
(1,1,'2025-10-10 21:00:00',95.00),
(2,2,'2025-10-10 17:30:00',85.00),
(3,3,'2025-10-10 16:00:00',75.00),
(3,3,'2025-10-10 19:00:00',75.00),
(4,4,'2025-10-11 18:30:00',65.00),
(5,5,'2025-10-11 20:00:00',110.00),
(6,1,'2025-10-11 17:00:00',90.00),
(6,2,'2025-10-12 19:30:00',90.00);

-- VENTAS PREDETERMINADAS (20 compras de ejemplo)
INSERT INTO compras(id_usuario,id_funcion,cantidad,total,canal,fecha_compra) VALUES
-- Compras para función 1 (Avengers 18:00)
(1,1,2,190.00,'web','2025-10-01 10:30:00'),
(2,1,3,285.00,'app','2025-10-01 11:00:00'),
(3,1,1,95.00,'taquilla','2025-10-01 15:00:00'),

-- Compras para función 2 (Avengers 21:00)
(4,2,4,380.00,'web','2025-10-02 12:00:00'),
(5,2,2,190.00,'app','2025-10-02 14:30:00'),

-- Compras para función 3 (Titanic 17:30)
(1,3,2,170.00,'taquilla','2025-10-02 16:00:00'),
(3,3,3,255.00,'web','2025-10-03 09:00:00'),

-- Compras para función 4 (Mario Bros 16:00)
(2,4,5,375.00,'app','2025-10-03 11:30:00'),
(4,4,2,150.00,'web','2025-10-03 13:00:00'),

-- Compras para función 5 (Mario Bros 19:00)
(5,5,3,225.00,'taquilla','2025-10-04 10:00:00'),
(1,5,4,300.00,'app','2025-10-04 14:00:00'),

-- Compras para función 6 (Spider-Man 18:30)
(3,6,2,130.00,'web','2025-10-04 16:30:00'),
(2,6,1,65.00,'taquilla','2025-10-05 12:00:00'),

-- Compras para función 7 (The Batman 20:00)
(4,7,2,220.00,'app','2025-10-05 15:00:00'),
(5,7,3,330.00,'web','2025-10-06 10:30:00'),

-- Compras para función 8 (Avatar 17:00)
(1,8,4,360.00,'taquilla','2025-10-06 13:00:00'),
(3,8,2,180.00,'app','2025-10-07 11:00:00'),

-- Compras para función 9 (Avatar 19:30)
(2,9,3,270.00,'web','2025-10-07 14:30:00'),
(4,9,1,90.00,'taquilla','2025-10-08 16:00:00'),
(5,9,2,180.00,'app','2025-10-08 18:00:00');

-- Insertar pagos correspondientes a las compras
INSERT INTO pagos(id_compra, monto)
SELECT id_compra, total FROM compras;

-- ============================================================
-- 4) PROCEDIMIENTOS ALMACENADOS
-- ============================================================

-- Ventas por fecha
DROP PROCEDURE IF EXISTS reporte_ventas_por_fecha;
DELIMITER $$
CREATE PROCEDURE reporte_ventas_por_fecha(IN p_fecha DATE)
BEGIN
  -- Detalle de ventas
  SELECT c.id_compra, u.nombre AS cliente, p.titulo, s.nombre AS sala, 
         c.cantidad, c.total, c.canal, c.fecha_compra
  FROM compras c
  JOIN usuarios u ON u.id_usuario = c.id_usuario
  JOIN funciones f ON f.id_funcion = c.id_funcion
  JOIN peliculas p ON p.id_pelicula = f.id_pelicula
  JOIN salas s ON s.id_sala = f.id_sala
  WHERE DATE(c.fecha_compra) = p_fecha
  ORDER BY c.fecha_compra;

  -- Resumen de ventas
  SELECT p_fecha AS fecha, 
         IFNULL(SUM(total),0) AS total_ventas, 
         COUNT(*) AS n_compras,
         IFNULL(SUM(cantidad),0) AS total_boletos
  FROM compras
  WHERE DATE(fecha_compra) = p_fecha;
END$$
DELIMITER ;

-- Procedimiento para crear nueva venta
DROP PROCEDURE IF EXISTS crear_venta;
DELIMITER $$
CREATE PROCEDURE crear_venta(
  IN p_id_usuario BIGINT,
  IN p_id_funcion BIGINT,
  IN p_cantidad INT,
  IN p_canal VARCHAR(20),
  OUT p_id_compra BIGINT,
  OUT p_mensaje VARCHAR(100)
)
BEGIN
  DECLARE v_precio DECIMAL(10,2);
  DECLARE v_total DECIMAL(10,2);
  DECLARE v_capacidad INT;
  DECLARE v_ocupados INT;
  
  -- Obtener precio de la función
  SELECT precio INTO v_precio FROM funciones WHERE id_funcion = p_id_funcion;
  
  -- Verificar si la función existe
  IF v_precio IS NULL THEN
    SET p_mensaje = 'ERROR: Función no encontrada';
    SET p_id_compra = -1;
  ELSE
    -- Calcular total
    SET v_total = v_precio * p_cantidad;
    
    -- Verificar disponibilidad
    SELECT s.capacidad INTO v_capacidad 
    FROM funciones f 
    JOIN salas s ON f.id_sala = s.id_sala 
    WHERE f.id_funcion = p_id_funcion;
    
    SELECT COALESCE(SUM(cantidad), 0) INTO v_ocupados 
    FROM compras 
    WHERE id_funcion = p_id_funcion;
    
    IF (v_ocupados + p_cantidad) > v_capacidad THEN
      SET p_mensaje = CONCAT('ERROR: No hay suficientes asientos. Disponibles: ', (v_capacidad - v_ocupados));
      SET p_id_compra = -1;
    ELSE
      -- Insertar la compra
      INSERT INTO compras(id_usuario, id_funcion, cantidad, total, canal, fecha_compra)
      VALUES (p_id_usuario, p_id_funcion, p_cantidad, v_total, p_canal, NOW());
      
      SET p_id_compra = LAST_INSERT_ID();
      SET p_mensaje = CONCAT('VENTA EXITOSA: ID ', p_id_compra, ' - Total: $', v_total);
      
      -- Insertar pago automáticamente
      INSERT INTO pagos(id_compra, monto) VALUES (p_id_compra, v_total);
    END IF;
  END IF;
END$$
DELIMITER ;

-- Clientes frecuentes por mes (≥ 3 compras)
DROP PROCEDURE IF EXISTS clientes_frecuentes_mes;
DELIMITER $$
CREATE PROCEDURE clientes_frecuentes_mes(IN p_mes INT)
BEGIN
  SELECT u.id_usuario, 
         CONCAT(u.nombre, ' ', u.ap_paterno) AS nombre_completo, 
         COUNT(c.id_compra) AS compras,
         SUM(c.total) AS total_gastado
  FROM compras c
  JOIN usuarios u ON u.id_usuario = c.id_usuario
  WHERE MONTH(c.fecha_compra) = p_mes
  GROUP BY u.id_usuario, u.nombre, u.ap_paterno
  HAVING COUNT(c.id_compra) >= 3
  ORDER BY compras DESC;
END$$
DELIMITER ;

-- Clientes vigentes por trimestre
DROP PROCEDURE IF EXISTS reporte_clientes_trimestre;
DELIMITER $$
CREATE PROCEDURE reporte_clientes_trimestre(IN p_anio INT, IN p_trimestre INT)
BEGIN
  DECLARE v_ini DATE; 
  DECLARE v_fin DATE;

  IF p_trimestre = 1 THEN
    SET v_ini = STR_TO_DATE(CONCAT(p_anio,'-01-01'),'%Y-%m-%d');
    SET v_fin = STR_TO_DATE(CONCAT(p_anio,'-03-31'),'%Y-%m-%d');
  ELSEIF p_trimestre = 2 THEN
    SET v_ini = STR_TO_DATE(CONCAT(p_anio,'-04-01'),'%Y-%m-%d');
    SET v_fin = STR_TO_DATE(CONCAT(p_anio,'-06-30'),'%Y-%m-%d');
  ELSEIF p_trimestre = 3 THEN
    SET v_ini = STR_TO_DATE(CONCAT(p_anio,'-07-01'),'%Y-%m-%d');
    SET v_fin = STR_TO_DATE(CONCAT(p_anio,'-09-30'),'%Y-%m-%d');
  ELSE
    SET v_ini = STR_TO_DATE(CONCAT(p_anio,'-10-01'),'%Y-%m-%d');
    SET v_fin = STR_TO_DATE(CONCAT(p_anio,'-12-31'),'%Y-%m-%d');
  END IF;

  SELECT u.id_usuario, 
         CONCAT(u.nombre, ' ', u.ap_paterno) AS nombre_completo, 
         u.email,
         SUM(c.cantidad) AS total_boletos,
         SUM(c.total) AS total_gastado,
         COUNT(c.id_compra) AS total_compras
  FROM compras c
  JOIN usuarios u ON u.id_usuario = c.id_usuario
  WHERE c.fecha_compra BETWEEN v_ini AND v_fin
  GROUP BY u.id_usuario, u.nombre, u.ap_paterno, u.email
  ORDER BY total_gastado DESC;
END$$
DELIMITER ;

-- Reporte de disponibilidad por función
DROP PROCEDURE IF EXISTS reporte_disponibilidad;
DELIMITER $$
CREATE PROCEDURE reporte_disponibilidad()
BEGIN
  SELECT f.id_funcion, 
         p.titulo AS pelicula,
         s.nombre AS sala,
         f.fecha,
         f.precio,
         s.capacidad AS capacidad_total,
         (s.capacidad - COALESCE(SUM(c.cantidad), 0)) AS asientos_disponibles,
         CONCAT(ROUND((COALESCE(SUM(c.cantidad), 0) / s.capacidad) * 100, 1), '%') AS ocupacion
  FROM funciones f
  JOIN peliculas p ON p.id_pelicula = f.id_pelicula
  JOIN salas s ON s.id_sala = f.id_sala
  LEFT JOIN compras c ON c.id_funcion = f.id_funcion
  WHERE f.fecha > NOW()
  GROUP BY f.id_funcion, p.titulo, s.nombre, f.fecha, f.precio, s.capacidad
  ORDER BY f.fecha;
END$$
DELIMITER ;

-- Alta de usuario con handler 1062
DROP PROCEDURE IF EXISTS agregar_usuario;
DELIMITER $$
CREATE PROCEDURE agregar_usuario(
  IN p_nombre VARCHAR(100),
  IN p_ap_paterno VARCHAR(100),
  IN p_ap_materno VARCHAR(100),
  IN p_email VARCHAR(150),
  IN p_telefono VARCHAR(30),
  IN p_password VARCHAR(255),
  OUT p_mensaje VARCHAR(30)
)
BEGIN
  DECLARE EXIT HANDLER FOR 1062
  BEGIN
    SET p_mensaje = 'DUPLICADO';
  END;

  INSERT INTO usuarios(nombre, ap_paterno, ap_materno, email, telefono, password, fecha_registro)
  VALUES(p_nombre, p_ap_paterno, p_ap_materno, p_email, p_telefono, p_password, NOW());

  SET p_mensaje = 'OK';
END$$
DELIMITER ;

-- ============================================================
-- 5) TRIGGERS
-- ============================================================

-- Evita duplicar funciones en misma sala y hora
DROP TRIGGER IF EXISTS trg_funciones_no_duplicadas;
DELIMITER $$
CREATE TRIGGER trg_funciones_no_duplicadas
BEFORE INSERT ON funciones
FOR EACH ROW
BEGIN
  IF EXISTS (
    SELECT 1 FROM funciones
    WHERE id_sala = NEW.id_sala AND TIMESTAMP(fecha) = TIMESTAMP(NEW.fecha)
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Función duplicada en la misma sala y hora';
  END IF;
END$$
DELIMITER ;

-- Inserta registro en seguimiento_clientes para compras web/app
DROP TRIGGER IF EXISTS trg_compra_seguimiento;
DELIMITER $$
CREATE TRIGGER trg_compra_seguimiento
AFTER INSERT ON compras
FOR EACH ROW
BEGIN
  IF NEW.canal IN ('web','app') THEN
    INSERT INTO seguimiento_clientes(id_compra,id_usuario,canal,nombre_cliente,fecha_evento)
    SELECT NEW.id_compra, u.id_usuario, NEW.canal, CONCAT(u.nombre, ' ', u.ap_paterno), NEW.fecha_compra
    FROM usuarios u WHERE u.id_usuario = NEW.id_usuario;
  END IF;
END$$
DELIMITER ;

-- Trigger para actualizar el seguimiento cuando se modifica una compra
DROP TRIGGER IF EXISTS trg_actualizar_seguimiento;
DELIMITER $$
CREATE TRIGGER trg_actualizar_seguimiento
AFTER UPDATE ON compras
FOR EACH ROW
BEGIN
  IF NEW.canal IN ('web','app') THEN
    UPDATE seguimiento_clientes 
    SET canal = NEW.canal, fecha_evento = NEW.fecha_compra
    WHERE id_compra = NEW.id_compra;
  END IF;
END$$
DELIMITER ;

-- ============================================================
-- 6) CONSULTAS AVANZADAS (ejemplos para evidencias)
-- ============================================================

-- JOIN múltiple con información completa de compras
SELECT c.id_compra,
       CONCAT(u.nombre, ' ', u.ap_paterno) AS cliente,
       p.titulo AS pelicula,
       s.nombre AS sala,
       f.fecha AS funcion,
       c.cantidad,
       c.total,
       c.canal,
       c.fecha_compra
FROM compras c
JOIN usuarios u ON u.id_usuario = c.id_usuario
JOIN funciones f ON f.id_funcion = c.id_funcion
JOIN peliculas p ON p.id_pelicula = f.id_pelicula
JOIN salas s ON s.id_sala = f.id_sala
ORDER BY c.fecha_compra DESC;

-- UNION de usuarios y empleados (ejemplo)
SELECT nombre AS item, 'usuario' AS tipo, email AS contacto FROM usuarios
UNION
SELECT titulo, 'pelicula', director FROM peliculas;

-- ORDER BY con múltiples criterios
SELECT * FROM usuarios ORDER BY fecha_registro DESC, nombre ASC;

-- GROUP BY con HAVING
SELECT p.titulo,
       COUNT(c.id_compra) AS veces_vendida,
       SUM(c.cantidad) AS total_boletos,
       SUM(c.total) AS recaudacion_total,
       AVG(c.total) AS promedio_venta
FROM compras c
JOIN funciones f ON f.id_funcion = c.id_funcion
JOIN peliculas p ON p.id_pelicula = f.id_pelicula
GROUP BY p.titulo 
HAVING COUNT(c.id_compra) >= 2
ORDER BY recaudacion_total DESC;

-- Consultas con funciones de fecha
SELECT 
  DATE(fecha_compra) AS dia,
  COUNT(*) AS compras_dia,
  SUM(total) AS ingreso_dia,
  SUM(cantidad) AS boletos_dia
FROM compras
WHERE fecha_compra >= DATE_SUB(NOW(), INTERVAL 7 DAY)
GROUP BY DATE(fecha_compra)
ORDER BY dia DESC;

-- ============================================================
-- 7) PRUEBAS Y CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- Verificar datos insertados
SELECT 'Usuarios' AS tabla, COUNT(*) AS total FROM usuarios
UNION SELECT 'Peliculas', COUNT(*) FROM peliculas
UNION SELECT 'Salas', COUNT(*) FROM salas
UNION SELECT 'Funciones', COUNT(*) FROM funciones
UNION SELECT 'Compras', COUNT(*) FROM compras
UNION SELECT 'Pagos', COUNT(*) FROM pagos;

-- Probar procedimiento de ventas
SET @id_compra = 0;
SET @mensaje = '';
CALL crear_venta(1, 1, 2, 'web', @id_compra, @mensaje);
SELECT @id_compra, @mensaje;

-- Probar reportes
CALL reporte_ventas_por_fecha('2025-10-01');
CALL clientes_frecuentes_mes(10);
CALL reporte_clientes_trimestre(2025, 4);
CALL reporte_disponibilidad();

-- Probar alta de usuario
SET @msg='';
CALL agregar_usuario('Pedro','Ramirez','Lopez','pedro@example.com','555000111','clave',@msg);
SELECT @msg AS resultado_alta;

-- Mostrar algunas ventas de ejemplo
SELECT '=== ULTIMAS 5 VENTAS ===' AS info;
SELECT c.id_compra, u.nombre, p.titulo, c.cantidad, c.total, c.canal, c.fecha_compra
FROM compras c
JOIN usuarios u ON u.id_usuario = c.id_usuario
JOIN funciones f ON f.id_funcion = c.id_funcion
JOIN peliculas p ON p.id_pelicula = f.id_pelicula
ORDER BY c.fecha_compra DESC
LIMIT 5;

-- Mostrar disponibilidad actual
SELECT '=== DISPONIBILIDAD ACTUAL ===' AS info;
CALL reporte_disponibilidad();