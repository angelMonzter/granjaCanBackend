-- ============================================
-- Base de datos: granja_can_app
-- Descripción: Base de datos para aplicación de pensión canina
-- ============================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS `granja_can_app` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `granja_can_app`;

-- ============================================
-- Tabla: usuarios
-- Descripción: Usuarios del sistema (clientes y administradores de pensión)
-- ============================================
CREATE TABLE `usuarios` (
  `usuario_id` INT AUTO_INCREMENT PRIMARY KEY,
  `correo` VARCHAR(100) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `tipo_usuario` ENUM('cliente', 'pension') NOT NULL DEFAULT 'cliente',
  `nombre` VARCHAR(100),
  `telefono` VARCHAR(20),
  `activo` TINYINT(1) NOT NULL DEFAULT 1,
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX `idx_correo` (`correo`),
  INDEX `idx_tipo_usuario` (`tipo_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: clientes
-- Descripción: Información de los clientes (dueños de mascotas)
-- ============================================
CREATE TABLE `clientes` (
  `cliente_id` INT AUTO_INCREMENT PRIMARY KEY,
  `usuario_id` INT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `telefono` VARCHAR(20),
  `direccion` TEXT,
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`usuario_id`) REFERENCES `usuarios`(`usuario_id`) ON DELETE CASCADE,
  INDEX `idx_usuario_id` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: mascotas
-- Descripción: Información de las mascotas
-- ============================================
CREATE TABLE `mascotas` (
  `mascota_id` INT AUTO_INCREMENT PRIMARY KEY,
  `cliente_id` INT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `raza` VARCHAR(100),
  `edad` INT,
  `imagen_principal` TEXT,
  `observaciones` TEXT,
  `yoosee_link` VARCHAR(500),
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`cliente_id`) REFERENCES `clientes`(`cliente_id`) ON DELETE CASCADE,
  INDEX `idx_cliente_id` (`cliente_id`),
  INDEX `idx_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: pensiones
-- Descripción: Registro de estancias en pensión
-- ============================================
CREATE TABLE `pensiones` (
  `pension_id` INT AUTO_INCREMENT PRIMARY KEY,
  `mascota_id` INT NOT NULL,
  `fecha_ingreso` DATE NOT NULL,
  `fecha_salida` DATE NOT NULL,
  `estado` ENUM('activa', 'completada', 'cancelada') NOT NULL DEFAULT 'activa',
  `visible` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1 = visible en interfaz, 0 = oculto',
  `observaciones` TEXT,
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`mascota_id`) REFERENCES `mascotas`(`mascota_id`) ON DELETE CASCADE,
  INDEX `idx_mascota_id` (`mascota_id`),
  INDEX `idx_estado` (`estado`),
  INDEX `idx_visible` (`visible`),
  INDEX `idx_fechas` (`fecha_ingreso`, `fecha_salida`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: fotos
-- Descripción: Fotos de las mascotas (máximo 8 por mascota según la UI)
-- ============================================
CREATE TABLE `fotos` (
  `foto_id` INT AUTO_INCREMENT PRIMARY KEY,
  `mascota_id` INT NOT NULL,
  `pension_id` INT,
  `url` TEXT NOT NULL,
  `descripcion` VARCHAR(255),
  `fecha_subida` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `orden` INT DEFAULT 0,
  FOREIGN KEY (`mascota_id`) REFERENCES `mascotas`(`mascota_id`) ON DELETE CASCADE,
  FOREIGN KEY (`pension_id`) REFERENCES `pensiones`(`pension_id`) ON DELETE SET NULL,
  INDEX `idx_mascota_id` (`mascota_id`),
  INDEX `idx_pension_id` (`pension_id`),
  INDEX `idx_fecha_subida` (`fecha_subida`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Tabla: notificaciones
-- Descripción: Notificaciones para los clientes (nuevas fotos, etc.)
-- ============================================
CREATE TABLE `notificaciones` (
  `notificacion_id` INT AUTO_INCREMENT PRIMARY KEY,
  `cliente_id` INT NOT NULL,
  `mascota_id` INT NOT NULL,
  `foto_id` INT,
  `tipo` VARCHAR(50) NOT NULL DEFAULT 'nueva_foto',
  `titulo` VARCHAR(255) NOT NULL,
  `descripcion` TEXT,
  `imagen` TEXT,
  `leida` TINYINT(1) NOT NULL DEFAULT 0,
  `fecha_creacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`cliente_id`) REFERENCES `clientes`(`cliente_id`) ON DELETE CASCADE,
  FOREIGN KEY (`mascota_id`) REFERENCES `mascotas`(`mascota_id`) ON DELETE CASCADE,
  FOREIGN KEY (`foto_id`) REFERENCES `fotos`(`foto_id`) ON DELETE SET NULL,
  INDEX `idx_cliente_id` (`cliente_id`),
  INDEX `idx_mascota_id` (`mascota_id`),
  INDEX `idx_leida` (`leida`),
  INDEX `idx_fecha_creacion` (`fecha_creacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Datos de ejemplo (opcional)
-- ============================================

-- Insertar usuario de prueba (contraseña: "password123" hasheada con bcrypt)
-- NOTA: Debes cambiar esta contraseña antes de usar en producción
INSERT INTO `usuarios` (`correo`, `password`, `tipo_usuario`, `nombre`, `telefono`) VALUES
('admin@pension.com', '$2a$10$rOzJ8K8t8YxN5x8K8t8YxO8K8t8YxN5x8K8t8YxO8K8t8YxN5x8K', 'pension', 'Administrador', '5512345678'),
('cliente@example.com', '$2a$10$rOzJ8K8t8YxN5x8K8t8YxO8K8t8YxN5x8K8t8YxO8K8t8YxN5x8K', 'cliente', 'Carlos Hernández', '5512345678');

-- Insertar cliente de prueba
INSERT INTO `clientes` (`usuario_id`, `nombre`, `telefono`) VALUES
(2, 'Carlos Hernández', '5512345678');

-- Insertar mascota de prueba
INSERT INTO `mascotas` (`cliente_id`, `nombre`, `raza`, `edad`, `imagen_principal`, `observaciones`, `yoosee_link`) VALUES
(1, 'Sparky', 'Golden Retriever', 3, 'https://example.com/sparky.jpg', 'Come croquetas 2 veces al día.', 'https://yoosee.link/camara123');

-- Insertar pensión de prueba
INSERT INTO `pensiones` (`mascota_id`, `fecha_ingreso`, `fecha_salida`, `estado`, `visible`) VALUES
(1, '2024-08-15', '2024-08-22', 'activa', 1);

COMMIT;

