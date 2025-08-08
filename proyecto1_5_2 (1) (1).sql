-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-07-2025 a las 07:52:55
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `proyecto1.5.2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `cedula` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono_fijo` varchar(20) DEFAULT NULL,
  `celular` varchar(20) NOT NULL,
  `correo_principal` varchar(100) NOT NULL,
  `correo_alternativo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`cedula`, `nombre`, `telefono_fijo`, `celular`, `correo_principal`, `correo_alternativo`) VALUES
('01234567', 'Lucía Ramírez', '600-000-0000', '300-000-0000', 'lucia.ramirez@email.com', NULL),
('10026', 'santiago', '5454', '4545', 'miguel123@gmail.com', ''),
('1002653064', 'Santiago', '3125788754', '3125787645454', 'sadsad@gmail.com', ''),
('1111', 'santiago', '312', '3123', 'miguel12@gmail.com', ''),
('11223344', 'Roberto Silva', '601-112-2334', '300-112-2334', 'roberto.silva@email.com', 'roberto.alt@email.com'),
('12345678', 'Juan Pérez', '601-111-1111', '300-111-1111', 'juan.perez@email.com', 'juan.alt@email.com'),
('22334455', 'Patricia Vargas', NULL, '300-223-3445', 'patricia.vargas@email.com', NULL),
('23456789', 'María González', '602-222-2222', '300-222-2222', 'maria.gonzalez@email.com', NULL),
('33445566', 'Andrés Castillo', '603-334-4556', '300-334-4556', 'andres.castillo@email.com', 'andres.personal@email.com'),
('34567890', 'Carlos Rodríguez', NULL, '300-333-3333', 'carlos.rodriguez@email.com', 'carlos.work@email.com'),
('44556677', 'Valentina Ruiz', '604-445-5667', '300-445-5667', 'valentina.ruiz@email.com', NULL),
('45678901', 'Ana Martínez', '604-444-4444', '300-444-4444', 'ana.martinez@email.com', NULL),
('55667788', 'Sebastián Mendoza', NULL, '300-556-6778', 'sebastian.mendoza@email.com', 'sebastian.work@email.com'),
('56789012', 'Luis Hernández', '605-555-5555', '300-555-5555', 'luis.hernandez@email.com', 'luis.personal@email.com'),
('67890123', 'Carmen López', NULL, '300-666-6666', 'carmen.lopez@email.com', NULL),
('78901234', 'Pedro Sánchez', '607-777-7777', '300-777-7777', 'pedro.sanchez@email.com', 'pedro.alt@email.com'),
('89012345', 'Sofía Morales', '608-888-8888', '300-888-8888', 'sofia.morales@email.com', NULL),
('90123456', 'Diego Torres', NULL, '300-999-9999', 'diego.torres@email.com', 'diego.work@email.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `despacho`
--

CREATE TABLE `despacho` (
  `id_despacho` int(11) NOT NULL,
  `numero_pedido` int(11) NOT NULL,
  `fecha_despacho` date NOT NULL,
  `id_empleado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `despacho`
--

INSERT INTO `despacho` (`id_despacho`, `numero_pedido`, `fecha_despacho`, `id_empleado`) VALUES
(62, 1, '2024-01-16', 161),
(63, 2, '2024-01-17', 162),
(64, 3, '2024-01-18', 163),
(65, 4, '2024-01-19', 164),
(66, 5, '2024-01-20', 165),
(67, 6, '2024-01-21', 166),
(69, 8, '2024-01-23', 168),
(70, 9, '2024-01-24', 169),
(71, 10, '2024-01-25', 170),
(72, 11, '2024-01-26', 171),
(73, 12, '2024-01-27', 172),
(74, 13, '2024-01-28', 173),
(75, 14, '2024-01-29', 174),
(76, 15, '2024-01-30', 175),
(78, 17, '2024-02-03', 177),
(79, 18, '2024-02-04', 178),
(80, 19, '2024-02-05', 179),
(81, 20, '2024-02-06', 180),
(82, 21, '2024-02-07', 181),
(83, 22, '2024-02-08', 182),
(84, 23, '2024-02-09', 183),
(85, 24, '2024-02-10', 184),
(86, 25, '2024-02-11', 185),
(87, 26, '2024-02-12', 161),
(88, 27, '2024-02-13', 162),
(89, 28, '2024-02-14', 163),
(90, 29, '2024-02-15', 164),
(91, 30, '2024-02-16', 165);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_despacho`
--

CREATE TABLE `detalle_despacho` (
  `id_despacho` int(11) NOT NULL,
  `referencia_producto` varchar(50) NOT NULL,
  `nit_tienda` varchar(20) NOT NULL,
  `cantidad_despachada` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_despacho`
--

INSERT INTO `detalle_despacho` (`id_despacho`, `referencia_producto`, `nit_tienda`, `cantidad_despachada`) VALUES
(62, 'LAPTOP001', '900123456-1', 1),
(62, 'MOUSE001', '900123456-1', 1),
(63, 'CAM001', '900234567-2', 2),
(63, 'JEAN001', '900234567-2', 2),
(64, 'COLLAR001', '900012345-0', 1),
(64, 'JUGUETE001', '900012345-0', 2),
(65, 'TABLET001', '900123456-1', 1),
(65, 'TECLADO001', '900123456-1', 1),
(66, 'MAQUILLAJE001', '900223344-2', 2),
(66, 'PERFUME001', '900223344-2', 1),
(66, 'SHAMPOO001', '900223344-2', 3),
(67, 'ACEITE001', '900112233-1', 4),
(67, 'FILTRO001', '900112233-1', 3),
(67, 'LLANTA001', '900112233-1', 2),
(69, 'ESMALTE001', '900223344-2', 5),
(69, 'MASCARILLA001', '900223344-2', 2),
(70, 'BATERIA001', '900112233-1', 1),
(70, 'BUJIA001', '900112233-1', 4),
(71, 'ARENA001', '900012345-0', 10),
(71, 'TRANSPORTADORA001', '900012345-0', 2),
(72, 'MONITOR001', '900123456-1', 1),
(72, 'TECLADO001', '900123456-1', 1),
(73, 'CHAQ001', '900234567-2', 1),
(73, 'JEAN001', '900234567-2', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `numero_pedido` int(11) NOT NULL,
  `referencia_producto` varchar(50) NOT NULL,
  `nit_tienda` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `valor_unitario` decimal(12,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`numero_pedido`, `referencia_producto`, `nit_tienda`, `cantidad`, `valor_unitario`, `subtotal`) VALUES
(1, 'LAPTOP001', '900123456-1', 1, 2500000.00, 2500000.00),
(1, 'MOUSE001', '900123456-1', 1, 45000.00, 45000.00),
(2, 'CAM001', '900234567-2', 2, 85000.00, 170000.00),
(2, 'JEAN001', '900234567-2', 1, 95000.00, 95000.00),
(3, 'COLLAR001', '900012345-0', 1, 25000.00, 25000.00),
(3, 'JUGUETE001', '900012345-0', 2, 15000.00, 30000.00),
(4, 'TABLET001', '900123456-1', 1, 800000.00, 800000.00),
(4, 'TECLADO001', '900123456-1', 1, 120000.00, 120000.00),
(5, 'MAQUILLAJE001', '900223344-2', 3, 45000.00, 135000.00),
(5, 'PERFUME001', '900223344-2', 1, 180000.00, 180000.00),
(6, 'ACEITE001', '900112233-1', 2, 35000.00, 70000.00),
(6, 'LLANTA001', '900112233-1', 1, 250000.00, 250000.00),
(8, 'MONITOR001', '900123456-1', 1, 650000.00, 650000.00),
(8, 'MOUSE001', '900123456-1', 2, 45000.00, 90000.00),
(9, 'VEST001', '900234567-2', 1, 120000.00, 120000.00),
(9, 'ZAP001', '900234567-2', 1, 180000.00, 180000.00),
(10, 'ESMALTE001', '900223344-2', 4, 12000.00, 48000.00),
(10, 'SHAMPOO001', '900223344-2', 2, 25000.00, 50000.00),
(11, 'BATERIA001', '900112233-1', 1, 280000.00, 280000.00),
(11, 'FILTRO001', '900112233-1', 3, 25000.00, 75000.00),
(12, 'TABLET001', '900123456-1', 1, 800000.00, 800000.00),
(12, 'TECLADO001', '900123456-1', 1, 120000.00, 120000.00),
(13, 'ARENA001', '900012345-0', 10, 8000.00, 80000.00),
(13, 'TRANSPORTADORA001', '900012345-0', 2, 50000.00, 100000.00),
(14, 'CHAQ001', '900234567-2', 1, 150000.00, 150000.00),
(14, 'JEAN001', '900234567-2', 2, 95000.00, 190000.00),
(15, 'LAPTOP001', '900123456-1', 1, 2500000.00, 2500000.00),
(15, 'MONITOR001', '900123456-1', 1, 650000.00, 650000.00),
(64, '111', '900012345-0', 5, 1000.00, 5000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direccion`
--

CREATE TABLE `direccion` (
  `id_direccion` int(11) NOT NULL,
  `calle_carrera` varchar(100) NOT NULL,
  `numero` varchar(20) NOT NULL,
  `barrio` varchar(100) NOT NULL,
  `ciudad` varchar(100) NOT NULL,
  `departamento` varchar(100) NOT NULL,
  `cedula_cliente` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direccion`
--

INSERT INTO `direccion` (`id_direccion`, `calle_carrera`, `numero`, `barrio`, `ciudad`, `departamento`, `cedula_cliente`) VALUES
(1, 'Calle 10', '20-30', 'La Candelaria', 'Bogotá', 'Cundinamarca', '01234567'),
(2, 'Carrera 5', '40-50', 'El Poblado', 'Medellín', 'Antioquia', '12345678'),
(3, 'Avenida 3', '60-70', 'Granada', 'Cali', 'Valle del Cauca', '11223344'),
(4, 'Calle 80', '10-15', 'Almacentro', 'Barranquilla', 'Atlántico', '23456789'),
(5, 'Carrera 7', '25-35', 'Bocagrande', 'Cartagena', 'Bolívar', '22334455'),
(6, 'Avenida 1', '90-100', 'Cabecera', 'Bucaramanga', 'Santander', '34567890'),
(7, 'Calle 50', '30-40', 'Centro', 'Pereira', 'Risaralda', '33445566'),
(8, 'Carrera 10', '60-80', 'Rodadero', 'Santa Marta', 'Magdalena', '45678901'),
(9, 'Avenida 5', '70-90', 'La Pola', 'Ibagué', 'Tolima', '44556677'),
(10, 'Calle 100', '5-10', 'Palogrande', 'Manizales', 'Caldas', '56789012'),
(31, 'Calle 10', '20-30', 'Centro', 'Manizales', 'Caldas', '12345678'),
(32, 'Carrera 25', '15-45', 'La Enea', 'Manizales', 'Caldas', '12345678'),
(33, 'Avenida 12', '30-40', 'Chapinero', 'Bogotá', 'Cundinamarca', '23456789'),
(34, 'Calle 85', '25-35', 'Zona Rosa', 'Bogotá', 'Cundinamarca', '23456789'),
(35, 'Carrera 70', '45-55', 'Laureles', 'Medellín', 'Antioquia', '34567890'),
(36, 'Calle 30', '12-22', 'El Poblado', 'Medellín', 'Antioquia', '34567890'),
(37, 'Avenida 6', '80-90', 'San Fernando', 'Cali', 'Valle del Cauca', '45678901'),
(38, 'Calle 15', '60-70', 'Granada', 'Cali', 'Valle del Cauca', '45678901'),
(39, 'Carrera 40', '25-35', 'El Prado', 'Barranquilla', 'Atlántico', '56789012'),
(40, 'Calle 50', '40-50', 'Riomar', 'Barranquilla', 'Atlántico', '56789012'),
(41, 'Avenida 30', '15-25', 'Cabecera', 'Bucaramanga', 'Santander', '67890123'),
(42, 'Calle 20', '35-45', 'Cacique', 'Bucaramanga', 'Santander', '67890123'),
(43, 'Carrera 15', '50-60', 'Versalles', 'Manizales', 'Caldas', '78901234'),
(44, 'Calle 40', '20-30', 'Palermo', 'Manizales', 'Caldas', '78901234'),
(45, 'Avenida 25', '70-80', 'Normandía', 'Bogotá', 'Cundinamarca', '89012345'),
(46, 'Calle 60', '30-40', 'Teusaquillo', 'Bogotá', 'Cundinamarca', '89012345'),
(47, 'Carrera 50', '45-55', 'Estadio', 'Medellín', 'Antioquia', '90123456'),
(48, 'Calle 35', '60-70', 'Conquistadores', 'Medellín', 'Antioquia', '90123456'),
(49, 'Avenida 10', '25-35', 'Juanambu', 'Cali', 'Valle del Cauca', '01234567'),
(50, 'Calle 25', '40-50', 'Santa Teresita', 'Cali', 'Valle del Cauca', '01234567'),
(51, 'Carrera 35', '15-25', 'Alto Prado', 'Barranquilla', 'Atlántico', '11223344'),
(52, 'Calle 45', '50-60', 'Villa Country', 'Barranquilla', 'Atlántico', '11223344'),
(53, 'Avenida 20', '30-40', 'García Rovira', 'Bucaramanga', 'Santander', '22334455'),
(54, 'Calle 55', '25-35', 'Sotomayor', 'Bucaramanga', 'Santander', '22334455'),
(55, 'Carrera 25', '40-50', 'Milán', 'Manizales', 'Caldas', '33445566'),
(56, 'Calle 30', '55-65', 'Sultana', 'Manizales', 'Caldas', '33445566'),
(57, 'Avenida 15', '20-30', 'Usaquén', 'Bogotá', 'Cundinamarca', '44556677'),
(58, 'Calle 70', '45-55', 'Chicó', 'Bogotá', 'Cundinamarca', '44556677'),
(59, 'Carrera 60', '35-45', 'Castilla', 'Medellín', 'Antioquia', '55667788'),
(60, 'Calle 25', '50-60', 'Robledo', 'Medellín', 'Antioquia', '55667788'),
(61, 'Calle 10', '20-30', 'Centro', 'Manizales', 'Caldas', '12345678'),
(62, 'Carrera 25', '15-45', 'La Enea', 'Manizales', 'Caldas', '12345678'),
(63, 'Avenida 12', '30-40', 'Chapinero', 'Bogotá', 'Cundinamarca', '23456789'),
(64, 'Calle 85', '25-35', 'Zona Rosa', 'Bogotá', 'Cundinamarca', '23456789'),
(65, 'Carrera 70', '45-55', 'Laureles', 'Medellín', 'Antioquia', '34567890'),
(66, 'Calle 30', '12-22', 'El Poblado', 'Medellín', 'Antioquia', '34567890'),
(67, 'Avenida 6', '80-90', 'San Fernando', 'Cali', 'Valle del Cauca', '45678901'),
(68, 'Calle 15', '60-70', 'Granada', 'Cali', 'Valle del Cauca', '45678901'),
(69, 'Carrera 40', '25-35', 'El Prado', 'Barranquilla', 'Atlántico', '56789012'),
(70, 'Calle 50', '40-50', 'Riomar', 'Barranquilla', 'Atlántico', '56789012'),
(71, 'Avenida 30', '15-25', 'Cabecera', 'Bucaramanga', 'Santander', '67890123'),
(72, 'Calle 20', '35-45', 'Cacique', 'Bucaramanga', 'Santander', '67890123'),
(73, 'Carrera 10', '12-34', 'Suba', 'Bogotá', 'Cundinamarca', '78901234'),
(74, 'Calle 60', '45-55', 'Chicó', 'Bogotá', 'Cundinamarca', '78901234'),
(75, 'Carrera 50', '23-45', 'Santa Mónica', 'Cali', 'Valle del Cauca', '89012345'),
(76, 'Calle 70', '50-60', 'Versalles', 'Cali', 'Valle del Cauca', '89012345'),
(77, 'Avenida 9', '14-28', 'La Candelaria', 'Bogotá', 'Cundinamarca', '90123456'),
(78, 'Calle 33', '60-77', 'Niza', 'Bogotá', 'Cundinamarca', '90123456'),
(79, 'Carrera 8', '18-22', 'Manrique', 'Medellín', 'Antioquia', '01234567'),
(80, 'Calle 40', '10-15', 'Aranjuez', 'Medellín', 'Antioquia', '01234567'),
(81, 'Carrera 35', '17-30', 'Villa Pilar', 'Manizales', 'Caldas', '11223344'),
(82, 'Calle 55', '34-45', 'Fátima', 'Manizales', 'Caldas', '11223344'),
(83, 'Carrera 28', '11-22', 'Poblado', 'Medellín', 'Antioquia', '22334455'),
(84, 'Calle 12', '23-34', 'Guayabal', 'Medellín', 'Antioquia', '22334455'),
(85, 'Carrera 41', '56-67', 'Kennedy', 'Bogotá', 'Cundinamarca', '33445566'),
(86, 'Calle 88', '33-44', 'Fontibón', 'Bogotá', 'Cundinamarca', '33445566'),
(87, 'Carrera 22', '19-25', 'San Vicente', 'Barranquilla', 'Atlántico', '44556677'),
(88, 'Calle 48', '12-17', 'Rebolo', 'Barranquilla', 'Atlántico', '44556677'),
(89, 'Carrera 13', '29-39', 'Villa del Rosario', 'Cúcuta', 'Norte de Santander', '55667788'),
(90, 'Calle 25', '10-18', 'La Playa', 'Cúcuta', 'Norte de Santander', '55667788');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `id_empleado` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `nit_tienda` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`id_empleado`, `nombre`, `nit_tienda`) VALUES
(161, 'Carlos Empleado', '900123456-1'),
(162, 'Ana Empleada', '900123456-1'),
(163, 'Luis Trabajador', '900234567-2'),
(164, 'María Vendedora', '900234567-2'),
(165, 'Pedro Despachador', '900345678-3'),
(166, 'Carmen Auxiliar', '900345678-3'),
(167, 'Juan Operario', '900901234-9'),
(168, 'Sofía Asistente', '900901234-9'),
(169, 'Diego Encargado', '900567890-5'),
(170, 'Lucía Colaboradora', '900567890-5'),
(171, 'Roberto Supervisor', '900678901-6'),
(172, 'Patricia Coordinadora', '900678901-6'),
(173, 'Andrés Especialista', '900789012-7'),
(174, 'Valentina Técnica', '900789012-7'),
(175, 'Sebastián Jefe', '900890123-8'),
(176, 'Isabella Gerente', '900890123-8'),
(177, 'Mateo Consultor', '900223344-2'),
(178, 'Valentina Especialista', '900223344-2'),
(179, 'Santiago Asesor', '900334455-3'),
(180, 'Mariana Consejera', '900334455-3'),
(181, 'Tomás Coordinador', '900445566-4'),
(182, 'Antonia Supervisora', '900445566-4'),
(183, 'Joaquín Encargado', '900556677-5'),
(184, 'Esperanza Auxiliar', '900556677-5'),
(185, 'Felipe Ejecutivo', '900112233-1'),
(186, 'Daniela Representante', '900112233-1'),
(187, 'Gabriela Administradora', '900012345-0'),
(188, 'Nicolás Director', '900012345-0');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `numero_pedido` int(11) NOT NULL,
  `fecha_pedido` date NOT NULL,
  `cedula_cliente` varchar(20) NOT NULL,
  `id_direccion_entrega` int(11) NOT NULL,
  `total_pedido` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`numero_pedido`, `fecha_pedido`, `cedula_cliente`, `id_direccion_entrega`, `total_pedido`) VALUES
(1, '2023-01-01', '01234567', 1, 1500000.00),
(2, '2023-01-05', '12345678', 2, 750000.00),
(3, '2023-01-10', '11223344', 3, 320000.00),
(4, '2023-01-15', '23456789', 4, 980000.00),
(5, '2023-01-20', '22334455', 5, 450000.00),
(6, '2023-01-25', '34567890', 6, 1250000.00),
(8, '2023-02-05', '45678901', 8, 2100000.00),
(9, '2023-02-10', '44556677', 9, 540000.00),
(10, '2023-02-15', '56789012', 10, 870000.00),
(11, '2023-02-20', '01234567', 1, 390000.00),
(12, '2023-02-25', '12345678', 2, 1560000.00),
(13, '2023-03-01', '11223344', 3, 720000.00),
(14, '2023-03-05', '23456789', 4, 1800000.00),
(15, '2023-03-10', '22334455', 5, 630000.00),
(16, '2023-03-15', '34567890', 6, 290000.00),
(17, '2023-03-20', '33445566', 7, 1100000.00),
(18, '2023-03-25', '45678901', 8, 820000.00),
(19, '2023-04-01', '44556677', 9, 470000.00),
(20, '2023-04-05', '56789012', 10, 1350000.00),
(21, '2023-04-10', '01234567', 1, 580000.00),
(22, '2023-04-15', '12345678', 2, 920000.00),
(23, '2023-04-20', '11223344', 3, 310000.00),
(24, '2023-04-25', '23456789', 4, 1650000.00),
(25, '2023-05-01', '22334455', 5, 740000.00),
(26, '2023-05-05', '34567890', 6, 430000.00),
(27, '2023-05-10', '33445566', 7, 1280000.00),
(28, '2023-05-15', '45678901', 8, 670000.00),
(29, '2023-05-20', '44556677', 9, 1950000.00),
(30, '2023-05-25', '56789012', 10, 520000.00),
(31, '2023-06-01', '01234567', 1, 890000.00),
(32, '2023-06-05', '12345678', 2, 380000.00),
(33, '2023-06-10', '11223344', 3, 1420000.00),
(34, '2023-06-15', '23456789', 4, 610000.00),
(35, '2023-06-20', '22334455', 5, 1780000.00),
(36, '2023-06-25', '34567890', 6, 490000.00),
(37, '2023-07-01', '33445566', 7, 1120000.00),
(38, '2023-07-05', '45678901', 8, 760000.00),
(39, '2023-07-10', '44556677', 9, 330000.00),
(40, '2023-07-15', '56789012', 10, 1540000.00),
(41, '2023-07-20', '01234567', 1, 710000.00),
(42, '2023-07-25', '12345678', 2, 420000.00),
(43, '2023-08-01', '11223344', 3, 1360000.00),
(44, '2023-08-05', '23456789', 4, 830000.00),
(45, '2023-08-10', '22334455', 5, 270000.00),
(46, '2023-08-15', '34567890', 6, 980000.00),
(47, '2023-08-20', '33445566', 7, 510000.00),
(48, '2023-08-25', '45678901', 8, 1620000.00),
(49, '2023-09-01', '44556677', 9, 690000.00),
(50, '2023-09-05', '56789012', 10, 1840000.00),
(64, '2025-07-10', '1111', 2, 50000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `referencia` varchar(50) NOT NULL,
  `nit_tienda` varchar(20) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `linea_producto` varchar(100) NOT NULL,
  `peso` decimal(10,2) NOT NULL,
  `detalles` text DEFAULT NULL,
  `precio` decimal(12,2) NOT NULL,
  `tiempo_garantia` int(11) NOT NULL,
  `costo_compra` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`referencia`, `nit_tienda`, `descripcion`, `linea_producto`, `peso`, `detalles`, `precio`, `tiempo_garantia`, `costo_compra`) VALUES
('111', '900012345-0', 'Prueba1', 'Azul', 1111.00, 'dsadasdsa', 1111.00, 11, 111.00),
('123123', '900112233-1', 'dsadsa', '45', 1231.00, 'asdas', 12312312.00, 56, 12323.00),
('ABONO001', '900556677-5', 'Abono Orgánico 5kg', 'Fertilizantes', 5.00, 'Compost natural', 35000.00, 0, 25000.00),
('ACEITE001', '900112233-1', 'Aceite Motor 10W-40', 'Lubricantes', 1.00, 'Botella 1 litro', 35000.00, 24, 25000.00),
('ALIMENTO001', '900012345-0', 'Alimento Perro Adulto', 'Alimentación', 2.00, 'Saco 2kg, sabor pollo', 45000.00, 12, 32000.00),
('ANALGESICO001', '900901234-9', 'Ibuprofeno 400mg', 'Analgésicos', 0.05, 'Caja 20 tabletas', 12000.00, 24, 8000.00),
('ARENA001', '900012345-0', 'Arena Gato 5kg', 'Higiene', 5.00, 'Aglomerante, control olores', 35000.00, 12, 25000.00),
('BALON001', '900890123-8', 'Balón Fútbol Profesional', 'Fútbol', 0.45, 'Cuero sintético, FIFA approved', 75000.00, 3, 50000.00),
('BATERIA001', '900112233-1', 'Batería Carro 12V', 'Eléctricos', 8.00, '55Ah, libre mantenimiento', 320000.00, 12, 240000.00),
('BATIDORA001', '900445566-4', 'Batidora Eléctrica', 'Electrodomésticos', 1.80, '5 velocidades, 300W', 95000.00, 12, 70000.00),
('BICI001', '900890123-8', 'Bicicleta Montaña', 'Ciclismo', 15.00, 'Aluminio, 21 velocidades', 850000.00, 12, 600000.00),
('BOLSO001', '900789012-7', 'Bolso Mujer Elegante', 'Accesorios', 0.35, 'Cuero sintético, varios compartimentos', 180000.00, 6, 120000.00),
('BUFANDA001', '900789012-7', 'Bufanda Invierno', 'Accesorios', 0.18, 'Lana, varios colores', 45000.00, 3, 30000.00),
('BUJIA001', '900112233-1', 'Bujías Iridium Set 4', 'Encendido', 0.15, 'Larga duración', 85000.00, 12, 65000.00),
('CALC001', '900567890-5', 'Calculadora Científica', 'Útiles', 0.20, 'Casio, 252 funciones', 85000.00, 12, 60000.00),
('CAM001', '900234567-2', 'Camisa Formal Hombre', 'Ropa Hombre', 0.25, 'Algodón, tallas S-XL', 85000.00, 3, 50000.00),
('CAMA001', '900345678-3', 'Cama Queen Size', 'Muebles', 35.00, 'Madera pino, incluye cabecero', 650000.00, 12, 450000.00),
('CARRO001', '900890123-8', 'Carro Control Remoto', 'Vehículos', 0.80, 'Batería recargable, 4x4', 150000.00, 6, 100000.00),
('CASCO001', '900890123-8', 'Casco Ciclismo', 'Protección', 0.40, 'Policarbonato, ajustable', 95000.00, 12, 65000.00),
('CEMENTO001', '900334455-3', 'Cemento Gris 50kg', 'Materiales Básicos', 50.00, 'Uso general construcción', 22000.00, 0, 18000.00),
('CHAQ001', '900234567-2', 'Chaqueta Impermeable', 'Ropa Exterior', 0.55, 'Nylon, resistente al agua', 200000.00, 12, 140000.00),
('CINTURON001', '900789012-7', 'Cinturón Cuero', 'Accesorios', 0.25, 'Cuero genuino, hebilla metálica', 65000.00, 6, 45000.00),
('COJIN001', '900345678-3', 'Cojín Decorativo', 'Decoración', 0.30, 'Relleno plumas, funda lavable', 25000.00, 3, 15000.00),
('COLLAR001', '900012345-0', 'Collar Perro Mediano', 'Accesorios', 0.10, 'Nylon resistente', 25000.00, 6, 18000.00),
('CREMA001', '900901234-9', 'Crema Hidratante', 'Cuidado Personal', 0.15, 'Tubo 100ml', 35000.00, 24, 25000.00),
('CUAD001', '900567890-5', 'Cuaderno Universitario', 'Papelería', 0.25, '100 hojas, rayado', 8000.00, 0, 5000.00),
('CUCHILLO001', '900445566-4', 'Set Cuchillos Chef', 'Cuchillería', 1.20, '5 piezas, acero carbono', 120000.00, 6, 85000.00),
('DICCIONARIO001', '900567890-5', 'Diccionario Español', 'Referencia', 1.20, 'RAE, 2500 páginas', 95000.00, 0, 65000.00),
('ESMALTE001', '900223344-2', 'Esmalte Uñas', 'Manicure', 0.05, 'Secado rápido', 12000.00, 6, 8000.00),
('FILTRO001', '900112233-1', 'Filtro Aire Motor', 'Filtros', 0.20, 'Compatible múltiples marcas', 45000.00, 12, 30000.00),
('GORRA001', '900789012-7', 'Gorra Baseball', 'Accesorios', 0.12, 'Algodón, ajustable', 35000.00, 3, 25000.00),
('JARABE001', '900901234-9', 'Jarabe para la Tos', 'Jarabes', 0.25, 'Frasco 120ml', 18000.00, 24, 12000.00),
('JEAN001', '900234567-2', 'Jeans Clásicos', 'Ropa Unisex', 0.45, 'Denim, corte recto', 95000.00, 6, 65000.00),
('JUGUETE001', '900012345-0', 'Juguete Gato Ratón', 'Juguetes', 0.05, 'Peluche con catnip', 15000.00, 3, 10000.00),
('LADRILLO001', '900334455-3', 'Ladrillo Tolete', 'Mampostería', 2.50, 'Arcilla cocida, estándar', 800.00, 0, 600.00),
('LAMP001', '900345678-3', 'Lámpara de Mesa', 'Iluminación', 1.50, 'Base cerámica, pantalla tela', 85000.00, 6, 55000.00),
('LAPTOP001', '900123456-1', 'Laptop HP Pavilion 15.6\"', 'Computadores', 2.50, 'Intel i5, 8GB RAM, 256GB SSD', 2500000.00, 12, 2000000.00),
('LEGO001', '900890123-8', 'Set Lego Ciudad', 'Construcción', 1.20, '500 piezas, edad 6+', 180000.00, 0, 130000.00),
('LIBRO001', '900567890-5', 'Voy a ganar bases de datos', 'Literatura', 0.35, 'García Márquez, tapa dura', 45000.00, 0, 30000.00),
('LICUA001', '900678901-6', 'Licuadora 5 Velocidades', 'Pequeños electrodomésticos', 2.50, 'Vaso vidrio 1.5L', 150000.00, 6, 100000.00),
('LLANTA001', '900112233-1', 'Llanta R15 185/65', 'Llantas', 7.50, 'Radial, nueva', 180000.00, 24, 140000.00),
('MACETA001', '900556677-5', 'Maceta Cerámica 30cm', 'Contenedores', 1.50, 'Con plato drenaje', 45000.00, 0, 32000.00),
('MANGUERA001', '900556677-5', 'Manguera Riego 20m', 'Herramientas', 2.00, 'Resistente UV', 65000.00, 12, 45000.00),
('MAPA001', '900567890-5', 'Atlas Mundial', 'Referencia', 0.80, 'Actualizado 2024', 65000.00, 0, 45000.00),
('MAQUILLAJE001', '900223344-2', 'Base Líquida', 'Maquillaje', 0.08, 'Cobertura natural', 45000.00, 12, 32000.00),
('MASCARILLA001', '900223344-2', 'Mascarilla Facial', 'Cuidado Facial', 0.12, 'Hidratante, 10 unidades', 35000.00, 12, 25000.00),
('MESA001', '900345678-3', 'Mesa de Comedor', 'Muebles', 25.00, 'Madera roble, 6 puestos', 800000.00, 12, 550000.00),
('MICRO001', '900678901-6', 'Microondas 20L', 'Electrodomésticos', 12.00, '700W, digital', 280000.00, 12, 200000.00),
('MONITOR001', '900123456-1', 'Monitor LG 24 pulgadas', 'Monitores', 3.20, 'Full HD, IPS', 450000.00, 12, 350000.00),
('MOUSE001', '900123456-1', 'Mouse Logitech Inalámbrico', 'Accesorios', 0.15, 'Ergonómico, 1600 DPI', 45000.00, 6, 30000.00),
('MUÑECA001', '900890123-8', 'Muñeca Barbie', 'Muñecas', 0.25, 'Incluye accesorios', 85000.00, 3, 55000.00),
('NEVERA001', '900678901-6', 'Nevera No Frost 300L', 'Electrodomésticos', 65.00, 'Eficiencia energética A+', 1800000.00, 24, 1400000.00),
('OLLA001', '900445566-4', 'Olla Presión 6L', 'Utensilios', 2.50, 'Acero inoxidable', 150000.00, 12, 110000.00),
('PELUCHE001', '900890123-8', 'Oso Peluche Grande', 'Peluches', 0.60, '50cm altura, suave', 65000.00, 3, 45000.00),
('PERFUME001', '900223344-2', 'Perfume Mujer 100ml', 'Fragancias', 0.15, 'Fragancia floral', 180000.00, 24, 130000.00),
('PESA001', '900890123-8', 'Set Pesas Ajustables', 'Fitness', 8.00, '2-20kg por mancuerna', 320000.00, 6, 220000.00),
('PINTURA001', '900334455-3', 'Pintura Vinílica 4L', 'Pinturas', 4.00, 'Blanco, interior', 65000.00, 12, 45000.00),
('PLANCHA001', '900678901-6', 'Plancha Vapor', 'Pequeños electrodomésticos', 1.20, 'Suela cerámica', 85000.00, 6, 60000.00),
('PLANTA001', '900556677-5', 'Planta Rosa Roja', 'Plantas', 0.50, 'Maceta 15cm', 25000.00, 0, 18000.00),
('PUZZLE001', '900890123-8', 'Puzzle 1000 Piezas', 'Didácticos', 0.45, 'Paisaje natural', 35000.00, 0, 25000.00),
('RAQUETA001', '900890123-8', 'Raqueta Tenis', 'Tenis', 0.35, 'Grafito, peso 295g', 180000.00, 6, 120000.00),
('RELOJ001', '900789012-7', 'Reloj Deportivo', 'Accesorios', 0.15, 'Resistente al agua, cronómetro', 120000.00, 12, 80000.00),
('SARTEN001', '900445566-4', 'Sartén Antiadherente', 'Utensilios', 0.80, 'Teflón, 28cm diámetro', 85000.00, 6, 60000.00),
('SEMILLA001', '900556677-5', 'Semillas Tomate', 'Semillas', 0.01, 'Paquete 50 semillas', 8000.00, 12, 5000.00),
('SHAMPOO001', '900223344-2', 'Shampoo Cabello Graso', 'Cuidado Capilar', 0.30, 'Frasco 400ml', 25000.00, 12, 18000.00),
('SOFA001', '900345678-3', 'Sofá 3 Puestos', 'Muebles', 45.00, 'Tapizado en tela, estructura madera', 1200000.00, 24, 800000.00),
('TABLA001', '900445566-4', 'Tabla Cortar Bambú', 'Utensilios', 0.60, '35x25cm, antibacterial', 45000.00, 0, 32000.00),
('TABLET001', '900123456-1', 'Tablet Samsung Galaxy Tab A', 'Tabletas', 0.50, '10.1 pulgadas, 32GB', 800000.00, 12, 650000.00),
('TALADRO001', '900334455-3', 'Taladro Percutor', 'Herramientas', 2.00, '650W, incluye brocas', 180000.00, 12, 140000.00),
('TECLADO001', '900123456-1', 'Teclado Mecánico RGB', 'Accesorios', 0.80, 'Switches azules, iluminación', 180000.00, 6, 140000.00),
('TERMOMETRO001', '900901234-9', 'Termómetro Digital', 'Instrumentos', 0.08, 'Lectura rápida', 45000.00, 12, 30000.00),
('TRANSPORTADORA001', '900012345-0', 'Transportadora Mascotas', 'Transporte', 1.50, 'Plástico resistente, pequeña', 85000.00, 12, 60000.00),
('TUBO001', '900334455-3', 'Tubo PVC 4 pulgadas', 'Plomería', 1.20, 'Longitud 6 metros', 35000.00, 0, 25000.00),
('VENTILADOR001', '900678901-6', 'Ventilador de Techo', 'Ventilación', 4.50, '3 velocidades, control remoto', 220000.00, 12, 160000.00),
('VEST001', '900234567-2', 'Vestido Casual Mujer', 'Ropa Mujer', 0.30, 'Poliéster, varios colores', 120000.00, 3, 80000.00),
('VITAMINA001', '900901234-9', 'Vitamina C 500mg', 'Vitaminas', 0.10, 'Frasco 60 tabletas', 25000.00, 36, 18000.00),
('ZAP001', '900234567-2', 'Zapatos Deportivos', 'Calzado', 0.60, 'Cuero sintético, tallas 35-44', 150000.00, 6, 100000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tienda`
--

CREATE TABLE `tienda` (
  `nit` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `correo_electronico` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tienda`
--

INSERT INTO `tienda` (`nit`, `nombre`, `direccion`, `telefono`, `correo_electronico`) VALUES
('900012345-0', 'Mascotas Amor', 'Avenida 19 #40-50', '600-123-4567', 'mascotas@amor.com'),
('900112233-1', 'Autos Repuestos', 'Zona Industrial', '601-234-5679', 'repuestos@autos.com'),
('900123456-1', 'TecnoMundo', 'Calle 50 #12-34', '601-234-5678', 'ventas@tecnomundo.com'),
('900223344-2', 'Belleza Total', 'Centro Comercial Norte', '602-345-6780', 'belleza@total.com'),
('900234567-2', 'Moda & Estilo', 'Carrera 15 #25-67', '602-345-6789', 'info@modaestilo.com'),
('900334455-3', 'Construcción Pro', 'Calle 100 #80-90', '603-456-7891', 'materiales@construccion.com'),
('900345678-3', 'Hogar Feliz', 'Avenida 68 #45-89', '603-456-7890', 'contacto@hogarfeliz.com'),
('900445566-4', 'Cocina Gourmet', 'Carrera 50 #60-70', '604-567-8902', 'cocina@gourmet.com'),
('900456789-4', 'Deportes Extremos', 'Calle 80 #30-12', '604-567-8901', 'ventas@deportesextremos.com'),
('900556677-5', 'Jardín Verde', 'Avenida Circunvalar', '605-678-9013', 'plantas@jardin.com'),
('900567890-5', 'Librería Sabiduría', 'Carrera 7 #12-45', '605-678-9012', 'libros@sabiduria.com'),
('900678901-6', 'Electro Hogar', 'Calle 127 #20-30', '606-789-0123', 'servicio@electrohogar.com'),
('900789012-7', 'Fashion Store', 'Centro Comercial Plaza', '607-890-1234', 'moda@fashionstore.com'),
('900890123-8', 'Juguetes Diversión', 'Calle 45 #67-89', '608-901-2345', 'juguetes@diversion.com'),
('900901234-9', 'Farmacia Salud', 'Carrera 30 #15-25', '609-012-3456', 'farmacia@salud.com');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_clientes_frecuentes`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_clientes_frecuentes` (
`cedula` varchar(20)
,`nombre` varchar(100)
,`cantidad_pedidos` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_clientes_por_ciudad`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_clientes_por_ciudad` (
`ciudad` varchar(100)
,`cantidad_clientes` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_despacho_por_empleado`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_despacho_por_empleado` (
`id_empleado` int(11)
,`nombre_empleado` varchar(100)
,`total_despachado` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_eficiencia_despachos`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_eficiencia_despachos` (
`nit` varchar(20)
,`nombre` varchar(100)
,`dias_promedio_despacho` decimal(10,4)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_fechas_pedido`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_fechas_pedido` (
`numero_pedido` int(11)
,`fecha_pedido` date
,`cedula_cliente` varchar(20)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ganancias_por_ciudad`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ganancias_por_ciudad` (
`ciudad` varchar(100)
,`utilidad_total` decimal(45,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ganancias_por_cliente`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ganancias_por_cliente` (
`cedula` varchar(20)
,`nombre` varchar(100)
,`ganancia_total` decimal(45,2)
,`ganancia_promedio_por_pedido` decimal(27,6)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_pedidos_pendientes`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_pedidos_pendientes` (
`numero_pedido` int(11)
,`fecha_pedido` date
,`cliente` varchar(100)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_pedidos_por_rango_valor`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_pedidos_por_rango_valor` (
`rango_valor` varchar(14)
,`cantidad_pedidos` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_pedidos_por_tienda`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_pedidos_por_tienda` (
`nit` varchar(20)
,`nombre` varchar(100)
,`pedidos_participa` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_sin_ventas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_sin_ventas` (
`referencia` varchar(50)
,`descripcion` varchar(200)
,`nit_tienda` varchar(20)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_top_ventas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_top_ventas` (
`referencia` varchar(50)
,`descripcion` varchar(200)
,`cantidad_total` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_utilidad_unitaria`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_utilidad_unitaria` (
`referencia` varchar(50)
,`descripcion` varchar(200)
,`utilidad_unitaria` decimal(13,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_tiendas_eficientes`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_tiendas_eficientes` (
`nit` varchar(20)
,`nombre` varchar(100)
,`promedio_dias` decimal(10,4)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_utilidad_por_pedido`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_utilidad_por_pedido` (
`numero_pedido` int(11)
,`total_venta` decimal(37,2)
,`total_costo` decimal(44,2)
,`utilidad` decimal(45,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_por_ciudad`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_por_ciudad` (
`ciudad` varchar(100)
,`total_ventas` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_por_linea_producto`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_por_linea_producto` (
`linea_producto` varchar(100)
,`total_ventas` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_por_periodo`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_por_periodo` (
`periodo` varchar(7)
,`total_ventas` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_por_producto`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_por_producto` (
`referencia_producto` varchar(50)
,`descripcion` varchar(200)
,`total_vendido` decimal(32,0)
,`ingresos` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_por_tienda`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_por_tienda` (
`nit_tienda` varchar(20)
,`nombre_tienda` varchar(100)
,`total_ventas` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_clientes_frecuentes`
--
DROP TABLE IF EXISTS `vista_clientes_frecuentes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_clientes_frecuentes`  AS SELECT `c`.`cedula` AS `cedula`, `c`.`nombre` AS `nombre`, count(`ped`.`numero_pedido`) AS `cantidad_pedidos` FROM (`cliente` `c` join `pedido` `ped` on(`c`.`cedula` = `ped`.`cedula_cliente`)) GROUP BY `c`.`cedula`, `c`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_clientes_por_ciudad`
--
DROP TABLE IF EXISTS `vista_clientes_por_ciudad`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_clientes_por_ciudad`  AS SELECT `d`.`ciudad` AS `ciudad`, count(distinct `c`.`cedula`) AS `cantidad_clientes` FROM (`direccion` `d` join `cliente` `c` on(`d`.`cedula_cliente` = `c`.`cedula`)) GROUP BY `d`.`ciudad` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_despacho_por_empleado`
--
DROP TABLE IF EXISTS `vista_despacho_por_empleado`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_despacho_por_empleado`  AS SELECT `e`.`id_empleado` AS `id_empleado`, `e`.`nombre` AS `nombre_empleado`, sum(`dp`.`subtotal`) AS `total_despachado` FROM (((`empleado` `e` join `despacho` `d` on(`e`.`id_empleado` = `d`.`id_empleado`)) join `detalle_despacho` `dd` on(`d`.`id_despacho` = `dd`.`id_despacho`)) join `detalle_pedido` `dp` on(`d`.`numero_pedido` = `dp`.`numero_pedido` and `dp`.`referencia_producto` = `dd`.`referencia_producto` and `dp`.`nit_tienda` = `dd`.`nit_tienda`)) GROUP BY `e`.`id_empleado`, `e`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_eficiencia_despachos`
--
DROP TABLE IF EXISTS `vista_eficiencia_despachos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_eficiencia_despachos`  AS SELECT `t`.`nit` AS `nit`, `t`.`nombre` AS `nombre`, avg(to_days(`d`.`fecha_despacho`) - to_days(`p`.`fecha_pedido`)) AS `dias_promedio_despacho` FROM ((((`despacho` `d` join `pedido` `p` on(`d`.`numero_pedido` = `p`.`numero_pedido`)) join `detalle_despacho` `dd` on(`d`.`id_despacho` = `dd`.`id_despacho`)) join `producto` `pr` on(`dd`.`referencia_producto` = `pr`.`referencia` and `dd`.`nit_tienda` = `pr`.`nit_tienda`)) join `tienda` `t` on(`pr`.`nit_tienda` = `t`.`nit`)) GROUP BY `t`.`nit`, `t`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_fechas_pedido`
--
DROP TABLE IF EXISTS `vista_fechas_pedido`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_fechas_pedido`  AS SELECT `pedido`.`numero_pedido` AS `numero_pedido`, `pedido`.`fecha_pedido` AS `fecha_pedido`, `pedido`.`cedula_cliente` AS `cedula_cliente` FROM `pedido` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ganancias_por_ciudad`
--
DROP TABLE IF EXISTS `vista_ganancias_por_ciudad`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ganancias_por_ciudad`  AS SELECT `d`.`ciudad` AS `ciudad`, sum(`dp`.`subtotal` - `dp`.`cantidad` * `p`.`costo_compra`) AS `utilidad_total` FROM (((`pedido` `ped` join `direccion` `d` on(`ped`.`id_direccion_entrega` = `d`.`id_direccion`)) join `detalle_pedido` `dp` on(`ped`.`numero_pedido` = `dp`.`numero_pedido`)) join `producto` `p` on(`dp`.`referencia_producto` = `p`.`referencia` and `dp`.`nit_tienda` = `p`.`nit_tienda`)) GROUP BY `d`.`ciudad` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ganancias_por_cliente`
--
DROP TABLE IF EXISTS `vista_ganancias_por_cliente`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ganancias_por_cliente`  AS SELECT `c`.`cedula` AS `cedula`, `c`.`nombre` AS `nombre`, sum(`dp`.`subtotal` - `dp`.`cantidad` * `p`.`costo_compra`) AS `ganancia_total`, avg(`dp`.`subtotal` - `dp`.`cantidad` * `p`.`costo_compra`) AS `ganancia_promedio_por_pedido` FROM (((`cliente` `c` join `pedido` `ped` on(`c`.`cedula` = `ped`.`cedula_cliente`)) join `detalle_pedido` `dp` on(`ped`.`numero_pedido` = `dp`.`numero_pedido`)) join `producto` `p` on(`dp`.`referencia_producto` = `p`.`referencia` and `dp`.`nit_tienda` = `p`.`nit_tienda`)) GROUP BY `c`.`cedula`, `c`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_pedidos_pendientes`
--
DROP TABLE IF EXISTS `vista_pedidos_pendientes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_pedidos_pendientes`  AS SELECT `p`.`numero_pedido` AS `numero_pedido`, `p`.`fecha_pedido` AS `fecha_pedido`, `c`.`nombre` AS `cliente` FROM ((`pedido` `p` join `cliente` `c` on(`p`.`cedula_cliente` = `c`.`cedula`)) left join `despacho` `d` on(`p`.`numero_pedido` = `d`.`numero_pedido`)) WHERE `d`.`id_despacho` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_pedidos_por_rango_valor`
--
DROP TABLE IF EXISTS `vista_pedidos_por_rango_valor`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_pedidos_por_rango_valor`  AS SELECT CASE WHEN `pedido`.`total_pedido` < 100000 THEN 'Menos de $100K' WHEN `pedido`.`total_pedido` between 100000 and 500000 THEN '$100K - $500K' ELSE 'Más de $500K' END AS `rango_valor`, count(0) AS `cantidad_pedidos` FROM `pedido` GROUP BY CASE WHEN `pedido`.`total_pedido` < 100000 THEN 'Menos de $100K' WHEN `pedido`.`total_pedido` between 100000 and 500000 THEN '$100K - $500K' ELSE 'Más de $500K' END ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_pedidos_por_tienda`
--
DROP TABLE IF EXISTS `vista_pedidos_por_tienda`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_pedidos_por_tienda`  AS SELECT `t`.`nit` AS `nit`, `t`.`nombre` AS `nombre`, count(distinct `dp`.`numero_pedido`) AS `pedidos_participa` FROM ((`tienda` `t` join `producto` `p` on(`t`.`nit` = `p`.`nit_tienda`)) join `detalle_pedido` `dp` on(`p`.`referencia` = `dp`.`referencia_producto` and `p`.`nit_tienda` = `dp`.`nit_tienda`)) GROUP BY `t`.`nit`, `t`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_sin_ventas`
--
DROP TABLE IF EXISTS `vista_productos_sin_ventas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_sin_ventas`  AS SELECT `p`.`referencia` AS `referencia`, `p`.`descripcion` AS `descripcion`, `p`.`nit_tienda` AS `nit_tienda` FROM (`producto` `p` left join `detalle_pedido` `dp` on(`p`.`referencia` = `dp`.`referencia_producto` and `p`.`nit_tienda` = `dp`.`nit_tienda`)) WHERE `dp`.`numero_pedido` is null ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_top_ventas`
--
DROP TABLE IF EXISTS `vista_productos_top_ventas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_top_ventas`  AS SELECT `p`.`referencia` AS `referencia`, `p`.`descripcion` AS `descripcion`, sum(`dp`.`cantidad`) AS `cantidad_total` FROM (`detalle_pedido` `dp` join `producto` `p` on(`dp`.`referencia_producto` = `p`.`referencia` and `dp`.`nit_tienda` = `p`.`nit_tienda`)) GROUP BY `p`.`referencia`, `p`.`descripcion` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_utilidad_unitaria`
--
DROP TABLE IF EXISTS `vista_productos_utilidad_unitaria`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_utilidad_unitaria`  AS SELECT `producto`.`referencia` AS `referencia`, `producto`.`descripcion` AS `descripcion`, `producto`.`precio`- `producto`.`costo_compra` AS `utilidad_unitaria` FROM `producto` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_tiendas_eficientes`
--
DROP TABLE IF EXISTS `vista_tiendas_eficientes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_tiendas_eficientes`  AS SELECT `t`.`nit` AS `nit`, `t`.`nombre` AS `nombre`, avg(to_days(`d`.`fecha_despacho`) - to_days(`p`.`fecha_pedido`)) AS `promedio_dias` FROM ((((`despacho` `d` join `pedido` `p` on(`d`.`numero_pedido` = `p`.`numero_pedido`)) join `detalle_despacho` `dd` on(`d`.`id_despacho` = `dd`.`id_despacho`)) join `producto` `pr` on(`dd`.`referencia_producto` = `pr`.`referencia` and `dd`.`nit_tienda` = `pr`.`nit_tienda`)) join `tienda` `t` on(`pr`.`nit_tienda` = `t`.`nit`)) GROUP BY `t`.`nit`, `t`.`nombre` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_utilidad_por_pedido`
--
DROP TABLE IF EXISTS `vista_utilidad_por_pedido`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_utilidad_por_pedido`  AS SELECT `dp`.`numero_pedido` AS `numero_pedido`, sum(`dp`.`subtotal`) AS `total_venta`, sum(`dp`.`cantidad` * `p`.`costo_compra`) AS `total_costo`, sum(`dp`.`subtotal` - `dp`.`cantidad` * `p`.`costo_compra`) AS `utilidad` FROM (`detalle_pedido` `dp` join `producto` `p` on(`dp`.`referencia_producto` = `p`.`referencia` and `dp`.`nit_tienda` = `p`.`nit_tienda`)) GROUP BY `dp`.`numero_pedido` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_por_ciudad`
--
DROP TABLE IF EXISTS `vista_ventas_por_ciudad`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_por_ciudad`  AS SELECT `d`.`ciudad` AS `ciudad`, sum(`dp`.`subtotal`) AS `total_ventas` FROM ((`pedido` `ped` join `direccion` `d` on(`ped`.`id_direccion_entrega` = `d`.`id_direccion`)) join `detalle_pedido` `dp` on(`ped`.`numero_pedido` = `dp`.`numero_pedido`)) GROUP BY `d`.`ciudad` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_por_linea_producto`
--
DROP TABLE IF EXISTS `vista_ventas_por_linea_producto`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_por_linea_producto`  AS SELECT `p`.`linea_producto` AS `linea_producto`, sum(`dp`.`subtotal`) AS `total_ventas` FROM (`producto` `p` join `detalle_pedido` `dp` on(`p`.`referencia` = `dp`.`referencia_producto` and `p`.`nit_tienda` = `dp`.`nit_tienda`)) GROUP BY `p`.`linea_producto` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_por_periodo`
--
DROP TABLE IF EXISTS `vista_ventas_por_periodo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_por_periodo`  AS SELECT date_format(`ped`.`fecha_pedido`,'%Y-%m') AS `periodo`, sum(`dp`.`subtotal`) AS `total_ventas` FROM (`pedido` `ped` join `detalle_pedido` `dp` on(`ped`.`numero_pedido` = `dp`.`numero_pedido`)) GROUP BY date_format(`ped`.`fecha_pedido`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_por_producto`
--
DROP TABLE IF EXISTS `vista_ventas_por_producto`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_por_producto`  AS SELECT `dp`.`referencia_producto` AS `referencia_producto`, `p`.`descripcion` AS `descripcion`, sum(`dp`.`cantidad`) AS `total_vendido`, sum(`dp`.`subtotal`) AS `ingresos` FROM (`detalle_pedido` `dp` join `producto` `p` on(`dp`.`referencia_producto` = `p`.`referencia` and `dp`.`nit_tienda` = `p`.`nit_tienda`)) GROUP BY `dp`.`referencia_producto`, `p`.`descripcion` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_por_tienda`
--
DROP TABLE IF EXISTS `vista_ventas_por_tienda`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_por_tienda`  AS SELECT `p`.`nit_tienda` AS `nit_tienda`, `t`.`nombre` AS `nombre_tienda`, sum(`dp`.`subtotal`) AS `total_ventas` FROM ((`detalle_pedido` `dp` join `producto` `p` on(`dp`.`referencia_producto` = `p`.`referencia` and `dp`.`nit_tienda` = `p`.`nit_tienda`)) join `tienda` `t` on(`p`.`nit_tienda` = `t`.`nit`)) GROUP BY `p`.`nit_tienda`, `t`.`nombre` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`cedula`),
  ADD UNIQUE KEY `celular` (`celular`),
  ADD UNIQUE KEY `correo_principal` (`correo_principal`);

--
-- Indices de la tabla `despacho`
--
ALTER TABLE `despacho`
  ADD PRIMARY KEY (`id_despacho`),
  ADD KEY `numero_pedido` (`numero_pedido`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- Indices de la tabla `detalle_despacho`
--
ALTER TABLE `detalle_despacho`
  ADD PRIMARY KEY (`id_despacho`,`referencia_producto`,`nit_tienda`),
  ADD KEY `referencia_producto` (`referencia_producto`,`nit_tienda`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`numero_pedido`,`referencia_producto`,`nit_tienda`),
  ADD KEY `referencia_producto` (`referencia_producto`,`nit_tienda`);

--
-- Indices de la tabla `direccion`
--
ALTER TABLE `direccion`
  ADD PRIMARY KEY (`id_direccion`),
  ADD KEY `cedula_cliente` (`cedula_cliente`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`id_empleado`),
  ADD KEY `nit_tienda` (`nit_tienda`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`numero_pedido`),
  ADD KEY `cedula_cliente` (`cedula_cliente`),
  ADD KEY `id_direccion_entrega` (`id_direccion_entrega`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`referencia`,`nit_tienda`),
  ADD KEY `nit_tienda` (`nit_tienda`);

--
-- Indices de la tabla `tienda`
--
ALTER TABLE `tienda`
  ADD PRIMARY KEY (`nit`),
  ADD UNIQUE KEY `correo_electronico` (`correo_electronico`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `despacho`
--
ALTER TABLE `despacho`
  MODIFY `id_despacho` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT de la tabla `direccion`
--
ALTER TABLE `direccion`
  MODIFY `id_direccion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=189;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `numero_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `despacho`
--
ALTER TABLE `despacho`
  ADD CONSTRAINT `despacho_ibfk_1` FOREIGN KEY (`numero_pedido`) REFERENCES `pedido` (`numero_pedido`) ON DELETE CASCADE,
  ADD CONSTRAINT `despacho_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_despacho`
--
ALTER TABLE `detalle_despacho`
  ADD CONSTRAINT `detalle_despacho_ibfk_1` FOREIGN KEY (`id_despacho`) REFERENCES `despacho` (`id_despacho`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_despacho_ibfk_2` FOREIGN KEY (`referencia_producto`,`nit_tienda`) REFERENCES `producto` (`referencia`, `nit_tienda`) ON DELETE CASCADE;

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`numero_pedido`) REFERENCES `pedido` (`numero_pedido`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`referencia_producto`,`nit_tienda`) REFERENCES `producto` (`referencia`, `nit_tienda`) ON DELETE CASCADE;

--
-- Filtros para la tabla `direccion`
--
ALTER TABLE `direccion`
  ADD CONSTRAINT `direccion_ibfk_1` FOREIGN KEY (`cedula_cliente`) REFERENCES `cliente` (`cedula`) ON DELETE CASCADE;

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`nit_tienda`) REFERENCES `tienda` (`nit`) ON DELETE CASCADE;

--
-- Filtros para la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`cedula_cliente`) REFERENCES `cliente` (`cedula`) ON DELETE CASCADE,
  ADD CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_direccion_entrega`) REFERENCES `direccion` (`id_direccion`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`nit_tienda`) REFERENCES `tienda` (`nit`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
