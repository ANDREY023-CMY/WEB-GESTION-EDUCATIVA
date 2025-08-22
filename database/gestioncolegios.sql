-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-08-2025 a las 17:55:00
-- Versión del servidor: 10.4.11-MariaDB
-- Versión de PHP: 7.4.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gestioncolegios`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ano`
--

CREATE TABLE `ano` (
  `id_ano` int(11) NOT NULL,
  `nombre` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `ano`
--

INSERT INTO `ano` (`id_ano`, `nombre`) VALUES
(1, 2020),
(2, 2021),
(3, 2022),
(4, 2023),
(5, 2024),
(6, 2025),
(7, 2026),
(8, 2027),
(9, 2028),
(10, 2029),
(11, 2030);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignacion_grupo`
--

CREATE TABLE `asignacion_grupo` (
  `id_asignacion` int(11) NOT NULL,
  `id_estudiante` int(11) NOT NULL,
  `id_grupo` int(11) NOT NULL,
  `id_grado` varchar(50) NOT NULL,
  `id_ano` year(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colegio`
--

CREATE TABLE `colegio` (
  `id_colegio` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `sector` enum('publico','privado') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `colegio`
--

INSERT INTO `colegio` (`id_colegio`, `nombre`, `sector`) VALUES
(1, 'Colegio San José', 'publico'),
(2, 'Colegio El Roble', 'privado'),
(3, 'Instituto Central', 'publico'),
(4, 'Liceo Moderno', 'privado'),
(5, 'Colegio Nacional', 'publico');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `docente`
--

CREATE TABLE `docente` (
  `id_docente` int(11) NOT NULL,
  `Nombres` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `docente`
--

INSERT INTO `docente` (`id_docente`, `Nombres`) VALUES
(21, 'Ana Martínez Gómez'),
(22, 'Carlos Rodríguez Torres'),
(23, 'Lucía Fernández Rivas'),
(24, 'Juan García Pérez'),
(25, 'María López Herrera'),
(26, 'José Ramírez Díaz'),
(27, 'Paula Moreno Suárez'),
(28, 'Andrés Castro Mejía'),
(29, 'Laura Gutiérrez Acosta'),
(30, 'Felipe Vargas Salazar');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `docente_colegio`
--

CREATE TABLE `docente_colegio` (
  `id` int(11) NOT NULL,
  `id_docente` int(11) NOT NULL,
  `id_colegio` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `docente_colegio`
--

INSERT INTO `docente_colegio` (`id`, `id_docente`, `id_colegio`) VALUES
(1, 26, 4),
(2, 23, 1),
(3, 27, 3),
(4, 29, 5),
(5, 29, 3),
(6, 25, 3),
(7, 28, 2),
(8, 28, 3),
(9, 22, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `id_estudiante` int(11) NOT NULL,
  `Nombres` varchar(50) NOT NULL,
  `Apellidos` varchar(50) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `id_colegio` varchar(50) NOT NULL,
  `id_grado` int(50) NOT NULL,
  `id_ano` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `estudiante`
--

INSERT INTO `estudiante` (`id_estudiante`, `Nombres`, `Apellidos`, `fecha_nacimiento`, `id_colegio`, `id_grado`, `id_ano`) VALUES
(1, 'juan', 'martimnez', '2025-06-16', '3', 0, 4),
(2, 'juan', 'martimnez', '2025-06-16', '1', 4, 3),
(5, 'juan', 'martimnez', '2025-06-16', '1', 4, 3),
(6, 'juan', 'martimnez', '2025-06-16', '1', 4, 3),
(7, 'juan', 'martimnez', '2025-06-16', '1', 4, 3),
(10, 'juan', 'martimnez', '2025-06-16', '1', 4, 3),
(8789, 'juan', 'martimnez', '2025-06-02', '2', 5, 6),
(123455, 'juan', 'martimnez', '2025-06-02', '2', 5, 6),
(878996, 'juan', 'martimnez', '2025-06-02', '2', 5, 6),
(1234567, 'juandiego', 'isac', '2025-06-01', '2', 2, 1),
(1426754, 'dalia', 'ramiresz', '2020-06-04', '3', 2, 8),
(4567887, 'andrey', 'martinez', '2019-05-14', '1', 5, 7),
(5466775, 'juan', 'martimnez', '2025-06-25', '1', 5, 3),
(8789965, 'juan', 'martimnez', '2025-06-02', '2', 5, 6),
(12345533, 'juan', 'martimnez', '2025-06-09', '5', 1, 4),
(52266118, 'claudia', 'vega', '2025-06-10', '3', 2, 3),
(80987906, 'duvan', 'vega', '2025-06-27', '2', 7, 6),
(325645645, 'dalia', 'martimnez', '2025-06-11', '5', 4, 7),
(985669874, 'queency', 'maria', '2025-05-07', '1', 1, 1),
(1010044400, 'andrey', 'martinez vega', '2025-06-20', '5', 1, 7),
(1010044459, 'juan', 'martimnez', '5200-02-15', '5', 1, 9),
(2147483647, 'juan', 'martimnez', '2025-06-02', '2', 5, 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grado`
--

CREATE TABLE `grado` (
  `id_grado` int(11) NOT NULL,
  `nombre_grado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `grado`
--

INSERT INTO `grado` (`id_grado`, `nombre_grado`) VALUES
(1, 'QUINTO'),
(2, 'SEXTO'),
(3, 'SEPTIMO'),
(4, 'OCTAVO'),
(5, 'NOVENO'),
(6, 'DECIMO'),
(7, 'UNDECIMO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupo`
--

CREATE TABLE `grupo` (
  `id_grupo` int(11) NOT NULL,
  `id_grado` int(11) NOT NULL,
  `id_colegio` int(11) NOT NULL,
  `id_ano` year(4) NOT NULL,
  `nombre_grupo` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `ano`
--
ALTER TABLE `ano`
  ADD PRIMARY KEY (`id_ano`);

--
-- Indices de la tabla `asignacion_grupo`
--
ALTER TABLE `asignacion_grupo`
  ADD PRIMARY KEY (`id_asignacion`),
  ADD KEY `id_estudiante` (`id_estudiante`),
  ADD KEY `id_grupo` (`id_grupo`),
  ADD KEY `id_grado` (`id_grado`),
  ADD KEY `id_ano` (`id_ano`);

--
-- Indices de la tabla `colegio`
--
ALTER TABLE `colegio`
  ADD PRIMARY KEY (`id_colegio`);

--
-- Indices de la tabla `docente`
--
ALTER TABLE `docente`
  ADD PRIMARY KEY (`id_docente`);

--
-- Indices de la tabla `docente_colegio`
--
ALTER TABLE `docente_colegio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_docente` (`id_docente`),
  ADD KEY `id_colegio` (`id_colegio`);

--
-- Indices de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`id_estudiante`),
  ADD KEY `id_colegio` (`id_colegio`),
  ADD KEY `id_grado` (`id_grado`),
  ADD KEY `id_ano` (`id_ano`);

--
-- Indices de la tabla `grado`
--
ALTER TABLE `grado`
  ADD PRIMARY KEY (`id_grado`);

--
-- Indices de la tabla `grupo`
--
ALTER TABLE `grupo`
  ADD PRIMARY KEY (`id_grupo`),
  ADD KEY `id_colegio` (`id_colegio`),
  ADD KEY `id_grado` (`id_grado`),
  ADD KEY `id_ano` (`id_ano`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `ano`
--
ALTER TABLE `ano`
  MODIFY `id_ano` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `asignacion_grupo`
--
ALTER TABLE `asignacion_grupo`
  MODIFY `id_asignacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `colegio`
--
ALTER TABLE `colegio`
  MODIFY `id_colegio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `docente`
--
ALTER TABLE `docente`
  MODIFY `id_docente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de la tabla `docente_colegio`
--
ALTER TABLE `docente_colegio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  MODIFY `id_estudiante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2147483648;

--
-- AUTO_INCREMENT de la tabla `grado`
--
ALTER TABLE `grado`
  MODIFY `id_grado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `grupo`
--
ALTER TABLE `grupo`
  MODIFY `id_grupo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignacion_grupo`
--
ALTER TABLE `asignacion_grupo`
  ADD CONSTRAINT `asignacion_grupo_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `asignacion_grupo_ibfk_2` FOREIGN KEY (`id_grupo`) REFERENCES `grupo` (`id_grupo`);

--
-- Filtros para la tabla `docente_colegio`
--
ALTER TABLE `docente_colegio`
  ADD CONSTRAINT `docente_colegio_ibfk_1` FOREIGN KEY (`id_docente`) REFERENCES `docente` (`id_docente`),
  ADD CONSTRAINT `docente_colegio_ibfk_2` FOREIGN KEY (`id_colegio`) REFERENCES `colegio` (`id_colegio`);

--
-- Filtros para la tabla `grupo`
--
ALTER TABLE `grupo`
  ADD CONSTRAINT `grupo_ibfk_1` FOREIGN KEY (`id_grado`) REFERENCES `grado` (`id_grado`),
  ADD CONSTRAINT `grupo_ibfk_2` FOREIGN KEY (`id_colegio`) REFERENCES `colegio` (`id_colegio`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
