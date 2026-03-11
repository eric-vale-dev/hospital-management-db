-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 20-05-2024 a las 10:01:50
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `hos pro`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `ID_Cita` int(11) NOT NULL,
  `ID_Paciente` int(11) DEFAULT NULL,
  `ID_Medico` int(11) DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Hora` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`ID_Cita`, `ID_Paciente`, `ID_Medico`, `Fecha`, `Hora`) VALUES
(1, 1, 1, '2024-05-15', '09:00:00'),
(2, 2, 3, '2024-05-16', '10:30:00'),
(3, 3, 2, '2024-05-17', '11:15:00'),
(4, 4, 7, '2024-05-18', '14:00:00'),
(5, 5, 5, '2024-05-18', '14:00:00'),
(6, 6, 9, '2024-05-18', '14:00:00'),
(7, 7, 10, '2024-05-18', '14:00:00'),
(8, 8, 11, '2024-05-19', '15:45:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamentos`
--

CREATE TABLE `departamentos` (
  `Id_Departamento` int(11) NOT NULL,
  `Departamento` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diagnosticos`
--

CREATE TABLE `diagnosticos` (
  `ID_Diagnostico` int(11) NOT NULL,
  `Diagnostico` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `diagnosticos`
--

INSERT INTO `diagnosticos` (`ID_Diagnostico`, `Diagnostico`) VALUES
(1, 'Gripe común'),
(2, 'Fractura de muñeca'),
(3, 'Infección de garganta'),
(4, 'Apendicitis aguda'),
(5, 'Dolor de cabeza crónico'),
(6, 'Infección de oído'),
(7, 'Esguince de tobillo'),
(8, 'Neumonía'),
(9, 'Dolor abdominal'),
(10, 'Dolor lumbar crónico'),
(11, 'Conjuntivitis'),
(12, 'Dolor en el pecho');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direcciones_paciente`
--

CREATE TABLE `direcciones_paciente` (
  `Id_Direccion` int(11) NOT NULL,
  `Id_Paciente` int(11) DEFAULT NULL,
  `Direccion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direcciones_paciente`
--

INSERT INTO `direcciones_paciente` (`Id_Direccion`, `Id_Paciente`, `Direccion`) VALUES
(1, 1, 'Calle Principal 123'),
(2, 2, 'Avenida Central 456'),
(3, 3, 'Plaza Mayor 789'),
(4, 4, 'Calle del Sol 210'),
(5, 5, 'Avenida del Parque 15'),
(6, 6, 'Callejón de la Luna 33'),
(7, 7, 'Ruta del Bosque 55'),
(8, 8, 'Avenida Central 789'),
(9, 9, 'Calle Principal 123'),
(10, 10, 'Avenida Central 456'),
(11, 11, 'Carrera 7 #89-10'),
(12, 12, 'Calle 10 #45-32');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `enfermeros`
--

CREATE TABLE `enfermeros` (
  `Id_Enfermera` int(11) NOT NULL,
  `Nombre` varchar(50) DEFAULT NULL,
  `Apellido` varchar(50) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Departamento` varchar(50) DEFAULT NULL,
  `Turno` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `enfermeros`
--

INSERT INTO `enfermeros` (`Id_Enfermera`, `Nombre`, `Apellido`, `Telefono`, `Departamento`, `Turno`) VALUES
(1, 'Kimberly', 'Arellano', '555-1234', 'Cuidados Intensivos', 'Matutino'),
(2, 'Andre', 'Diaz', '555-5678', 'Quirófano', 'Vespertino'),
(3, 'Guido', 'Martínez', '555-4321', 'Emergencias', 'Vespertino'),
(4, 'Fernando', 'López', '555-8765', 'Pediatria', 'Matutino'),
(5, 'Miguel', 'Salgado', '555-9876', 'Cirugía', 'Vespertino'),
(6, 'Maria', 'Moralez', '1206789', 'Pediatria', 'Nocturno'),
(7, 'German', 'Perez', '9841721', 'Cirugía', 'Diurno'),
(8, 'Laura', 'Bravo', '58265555', 'Urgencias', 'Nocturno');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especialidades`
--

CREATE TABLE `especialidades` (
  `Id_Especialidad` int(11) NOT NULL,
  `Especialidad` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `especialidades`
--

INSERT INTO `especialidades` (`Id_Especialidad`, `Especialidad`) VALUES
(1, 'Cardiología'),
(2, 'Pediatría'),
(3, 'Neurología'),
(4, 'Dermatología'),
(5, 'Ginecología'),
(6, 'Oftalmología'),
(7, 'Oncología'),
(8, 'Ortopedia'),
(9, 'Psiquiatría'),
(10, 'Radiología'),
(11, 'Urología');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturas`
--

CREATE TABLE `facturas` (
  `Id_Factura` int(11) NOT NULL,
  `ID_Paciente` int(11) DEFAULT NULL,
  `ID_Doctor` int(11) DEFAULT NULL,
  `Fecha_Emision` date DEFAULT NULL,
  `Monto_Total` decimal(10,2) DEFAULT NULL,
  `Estado_Pago` varchar(20) DEFAULT NULL,
  `Metodo_Pago` varchar(50) DEFAULT NULL,
  `Detalles_Adicionales` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `facturas`
--

INSERT INTO `facturas` (`Id_Factura`, `ID_Paciente`, `ID_Doctor`, `Fecha_Emision`, `Monto_Total`, `Estado_Pago`, `Metodo_Pago`, `Detalles_Adicionales`) VALUES
(1, 1, 1, '2023-01-10', 150.75, 'Pagado', 'Tarjeta de crédito', 'Consulta de rutina'),
(2, 2, 3, '2023-02-20', 200.50, 'Pendiente', NULL, 'Tratamiento de enfermedad'),
(3, 3, 2, '2023-03-15', 75.25, 'Pagado', 'Efectivo', 'Consulta pediátrica'),
(4, 4, 4, '2023-04-05', 300.00, 'Pagado', 'Transferencia bancaria', 'Cirugía programada'),
(5, 5, 5, '2023-05-12', 50.00, 'Pendiente', NULL, 'Receta de medicamentos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `farmacia`
--

CREATE TABLE `farmacia` (
  `Id_Farmacia` int(11) NOT NULL,
  `Nombre_Medicamento` varchar(100) DEFAULT NULL,
  `Cantidad` int(11) DEFAULT NULL,
  `Fecha_Vencimiento` date DEFAULT NULL,
  `Proveedor` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `farmacia`
--

INSERT INTO `farmacia` (`Id_Farmacia`, `Nombre_Medicamento`, `Cantidad`, `Fecha_Vencimiento`, `Proveedor`) VALUES
(1, 'Paracetamol', 100, '2024-06-30', 'Farmacias Similares'),
(2, 'Ibuprofeno', 80, '2023-12-15', 'Farmacia Guadalajara'),
(3, 'Amoxicilina', 50, '2023-10-20', 'Bayer'),
(4, 'Omeprazol', 60, '2024-08-25', 'Farmacias Fleming'),
(5, 'Diazepam', 30, '2023-09-12', 'F. del Ahorro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_diagnosticos`
--

CREATE TABLE `historial_diagnosticos` (
  `ID_Historial` int(11) NOT NULL,
  `ID_Diagnostico` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_diagnosticos`
--

INSERT INTO `historial_diagnosticos` (`ID_Historial`, `ID_Diagnostico`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_medico`
--

CREATE TABLE `historial_medico` (
  `ID_Historial` int(11) NOT NULL,
  `ID_Paciente` int(11) DEFAULT NULL,
  `ID_Medico` int(11) DEFAULT NULL,
  `Fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_medico`
--

INSERT INTO `historial_medico` (`ID_Historial`, `ID_Paciente`, `ID_Medico`, `Fecha`) VALUES
(1, 1, 11, '2024-05-01'),
(2, 2, 1, '2024-05-02'),
(3, 3, 2, '2024-05-03'),
(4, 4, 4, '2024-05-04'),
(5, 5, 10, '2024-05-05'),
(6, 6, 7, '2024-05-06'),
(7, 7, 6, '2024-05-07'),
(8, 8, 9, '2024-05-08'),
(9, 9, 8, '2024-05-09'),
(10, 10, 5, '2024-05-10'),
(11, 11, 1, '2024-05-11'),
(12, 12, 3, '2024-05-12');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_tratamientos`
--

CREATE TABLE `historial_tratamientos` (
  `ID_Historial` int(11) NOT NULL,
  `ID_Tratamiento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_tratamientos`
--

INSERT INTO `historial_tratamientos` (`ID_Historial`, `ID_Tratamiento`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicamentos`
--

CREATE TABLE `medicamentos` (
  `Id_Medicamento` int(11) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Descripcion` varchar(255) DEFAULT NULL,
  `Stock_Disponible` int(11) DEFAULT NULL,
  `Precio_Unidad` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicamentos`
--

INSERT INTO `medicamentos` (`Id_Medicamento`, `Nombre`, `Descripcion`, `Stock_Disponible`, `Precio_Unidad`) VALUES
(1, 'Paracetamol', 'Analgésico y antipirético', 100, 10.50),
(2, 'Ibuprofeno', 'Antiinflamatorio no esteroideo', 80, 15.75),
(3, 'Amoxicilina', 'Antibiótico de amplio espectro', 50, 20.30),
(4, 'Omeprazol', 'Inhibidor de la bomba de protones', 60, 18.90),
(5, 'Diazepam', 'Ansiolítico y relajante muscular', 30, 25.60);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicos`
--

CREATE TABLE `medicos` (
  `Id_Medico` int(11) NOT NULL,
  `Nombre` varchar(50) DEFAULT NULL,
  `Apellido` varchar(50) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Cedula_Profesional` varchar(20) DEFAULT NULL,
  `Turno` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicos`
--

INSERT INTO `medicos` (`Id_Medico`, `Nombre`, `Apellido`, `Telefono`, `Cedula_Profesional`, `Turno`) VALUES
(1, 'Maximo', 'López', '555-1234', 'MP12345', 'Matutino'),
(2, 'Jaretd', 'González', '555-5678', 'MP67890', 'Vespertino'),
(3, 'Pedro', 'Sanchez', '555-4321', 'MP54321', 'Nocturno'),
(4, 'Lau', 'Hernández', '555-8765', 'MP87654', 'Matutino'),
(5, 'Luis', 'Díaz', '555-9876', 'MP98765', 'Vespertino'),
(6, 'Laura', 'Pérez', '555-2468', 'MP24680', 'Matutino'),
(7, 'Carlos', 'Sánchez', '555-1357', 'MP13579', 'Vespertino'),
(8, 'Sofía', 'Ramírez', '555-3698', 'MP36985', 'Nocturno'),
(9, 'Gabriel', 'Luna', '555-7531', 'MP75319', 'Matutino'),
(10, 'Paulina', 'Torres', '555-8642', 'MP86420', 'Vespertino'),
(11, 'Javier', 'Salgado', '555-9513', 'MP95137', 'Nocturno');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicos_especialidades`
--

CREATE TABLE `medicos_especialidades` (
  `Id_Medico` int(11) NOT NULL,
  `Id_Especialidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicos_especialidades`
--

INSERT INTO `medicos_especialidades` (`Id_Medico`, `Id_Especialidad`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pacientes`
--

CREATE TABLE `pacientes` (
  `Id_Paciente` int(11) NOT NULL,
  `Nombre` varchar(50) DEFAULT NULL,
  `Apellido` varchar(50) DEFAULT NULL,
  `Fecha_Nacimiento` date DEFAULT NULL,
  `Genero` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pacientes`
--

INSERT INTO `pacientes` (`Id_Paciente`, `Nombre`, `Apellido`, `Fecha_Nacimiento`, `Genero`) VALUES
(1, 'Juan', 'Salazar', '1990-05-15', 'Masculino'),
(2, 'María Belen', 'López', '1985-09-20', 'Femenino'),
(3, 'Pedro', 'GJ', '1978-03-10', 'Masculino'),
(4, 'Ana', 'Barbara', '2000-12-03', 'Femenino'),
(5, 'Luis', 'Hernández', '1967-07-25', 'Masculino'),
(6, 'Gustabo', 'García', '1995-02-28', 'Femenino'),
(7, 'Carlos', 'Villaseñor', '1980-11-08', 'Masculino'),
(8, 'María', 'Becerra', '1992-08-25', 'Femenino'),
(9, 'Ana', 'González', '1990-07-15', 'Femenino'),
(10, 'Carlos', 'Martínez', '1985-04-20', 'Masculino'),
(11, 'Laura', 'López', '1978-09-30', 'Femenino'),
(12, 'Javier', 'Rodríguez', '1967-02-25', 'Masculino');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `seguros_medicos`
--

CREATE TABLE `seguros_medicos` (
  `Id_Seguro` int(11) NOT NULL,
  `Nombre_Compañia` varchar(100) DEFAULT NULL,
  `Tipo_Plan` varchar(50) DEFAULT NULL,
  `Fecha_Inicio` date DEFAULT NULL,
  `Fecha_Vencimiento` date DEFAULT NULL,
  `ID_Paciente` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `seguros_medicos`
--

INSERT INTO `seguros_medicos` (`Id_Seguro`, `Nombre_Compañia`, `Tipo_Plan`, `Fecha_Inicio`, `Fecha_Vencimiento`, `ID_Paciente`) VALUES
(1, 'Seguros KPA', 'Plan Básico', '2023-01-01', '2023-12-31', 1),
(2, 'Seguros EVL', 'Plan Completo', '2022-05-15', '2023-05-14', 2),
(3, 'Seguros DEF', 'Plan Familiar', '2023-03-20', '2024-03-19', 3),
(4, 'Seguros CR7', 'Plan Premium', '2022-11-10', '2023-11-09', 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tratamientos`
--

CREATE TABLE `tratamientos` (
  `ID_Tratamiento` int(11) NOT NULL,
  `Tratamiento` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tratamientos`
--

INSERT INTO `tratamientos` (`ID_Tratamiento`, `Tratamiento`) VALUES
(1, 'Descanso y medicación'),
(2, 'Colocación de yeso'),
(3, 'Antibióticos'),
(4, 'Cirugía de emergencia'),
(5, 'Medicación para el dolor'),
(6, 'Gotas para los oídos'),
(7, 'Reposo y terapia física'),
(8, 'Antibióticos y reposo'),
(9, 'Estudios complementarios'),
(10, 'Fisioterapia y analgésicos'),
(11, 'Gotas oculares y reposo ocular'),
(12, 'Exámenes cardiológicos y seguimiento');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turnos`
--

CREATE TABLE `turnos` (
  `Id_Turno` int(11) NOT NULL,
  `Turno` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`ID_Cita`),
  ADD KEY `ID_Paciente` (`ID_Paciente`),
  ADD KEY `ID_Medico` (`ID_Medico`);

--
-- Indices de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  ADD PRIMARY KEY (`Id_Departamento`);

--
-- Indices de la tabla `diagnosticos`
--
ALTER TABLE `diagnosticos`
  ADD PRIMARY KEY (`ID_Diagnostico`);

--
-- Indices de la tabla `direcciones_paciente`
--
ALTER TABLE `direcciones_paciente`
  ADD PRIMARY KEY (`Id_Direccion`),
  ADD KEY `Id_Paciente` (`Id_Paciente`);

--
-- Indices de la tabla `enfermeros`
--
ALTER TABLE `enfermeros`
  ADD PRIMARY KEY (`Id_Enfermera`);

--
-- Indices de la tabla `especialidades`
--
ALTER TABLE `especialidades`
  ADD PRIMARY KEY (`Id_Especialidad`);

--
-- Indices de la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD PRIMARY KEY (`Id_Factura`),
  ADD KEY `ID_Paciente` (`ID_Paciente`),
  ADD KEY `ID_Doctor` (`ID_Doctor`);

--
-- Indices de la tabla `farmacia`
--
ALTER TABLE `farmacia`
  ADD PRIMARY KEY (`Id_Farmacia`);

--
-- Indices de la tabla `historial_diagnosticos`
--
ALTER TABLE `historial_diagnosticos`
  ADD PRIMARY KEY (`ID_Historial`,`ID_Diagnostico`),
  ADD KEY `ID_Diagnostico` (`ID_Diagnostico`);

--
-- Indices de la tabla `historial_medico`
--
ALTER TABLE `historial_medico`
  ADD PRIMARY KEY (`ID_Historial`),
  ADD KEY `ID_Paciente` (`ID_Paciente`),
  ADD KEY `ID_Medico` (`ID_Medico`);

--
-- Indices de la tabla `historial_tratamientos`
--
ALTER TABLE `historial_tratamientos`
  ADD PRIMARY KEY (`ID_Historial`,`ID_Tratamiento`),
  ADD KEY `ID_Tratamiento` (`ID_Tratamiento`);

--
-- Indices de la tabla `medicamentos`
--
ALTER TABLE `medicamentos`
  ADD PRIMARY KEY (`Id_Medicamento`);

--
-- Indices de la tabla `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`Id_Medico`);

--
-- Indices de la tabla `medicos_especialidades`
--
ALTER TABLE `medicos_especialidades`
  ADD PRIMARY KEY (`Id_Medico`,`Id_Especialidad`),
  ADD KEY `Id_Especialidad` (`Id_Especialidad`);

--
-- Indices de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`Id_Paciente`);

--
-- Indices de la tabla `seguros_medicos`
--
ALTER TABLE `seguros_medicos`
  ADD PRIMARY KEY (`Id_Seguro`),
  ADD KEY `ID_Paciente` (`ID_Paciente`);

--
-- Indices de la tabla `tratamientos`
--
ALTER TABLE `tratamientos`
  ADD PRIMARY KEY (`ID_Tratamiento`);

--
-- Indices de la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD PRIMARY KEY (`Id_Turno`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `ID_Cita` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  MODIFY `Id_Departamento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `diagnosticos`
--
ALTER TABLE `diagnosticos`
  MODIFY `ID_Diagnostico` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `direcciones_paciente`
--
ALTER TABLE `direcciones_paciente`
  MODIFY `Id_Direccion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `especialidades`
--
ALTER TABLE `especialidades`
  MODIFY `Id_Especialidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `historial_medico`
--
ALTER TABLE `historial_medico`
  MODIFY `ID_Historial` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `tratamientos`
--
ALTER TABLE `tratamientos`
  MODIFY `ID_Tratamiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `turnos`
--
ALTER TABLE `turnos`
  MODIFY `Id_Turno` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `citas`
--
ALTER TABLE `citas`
  ADD CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`ID_Paciente`) REFERENCES `pacientes` (`Id_Paciente`),
  ADD CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`ID_Medico`) REFERENCES `medicos` (`Id_Medico`);

--
-- Filtros para la tabla `direcciones_paciente`
--
ALTER TABLE `direcciones_paciente`
  ADD CONSTRAINT `direcciones_paciente_ibfk_1` FOREIGN KEY (`Id_Paciente`) REFERENCES `pacientes` (`Id_Paciente`);

--
-- Filtros para la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD CONSTRAINT `facturas_ibfk_1` FOREIGN KEY (`ID_Paciente`) REFERENCES `pacientes` (`Id_Paciente`),
  ADD CONSTRAINT `facturas_ibfk_2` FOREIGN KEY (`ID_Doctor`) REFERENCES `medicos` (`Id_Medico`);

--
-- Filtros para la tabla `historial_diagnosticos`
--
ALTER TABLE `historial_diagnosticos`
  ADD CONSTRAINT `historial_diagnosticos_ibfk_1` FOREIGN KEY (`ID_Historial`) REFERENCES `historial_medico` (`ID_Historial`),
  ADD CONSTRAINT `historial_diagnosticos_ibfk_2` FOREIGN KEY (`ID_Diagnostico`) REFERENCES `diagnosticos` (`ID_Diagnostico`);

--
-- Filtros para la tabla `historial_medico`
--
ALTER TABLE `historial_medico`
  ADD CONSTRAINT `historial_medico_ibfk_1` FOREIGN KEY (`ID_Paciente`) REFERENCES `pacientes` (`Id_Paciente`),
  ADD CONSTRAINT `historial_medico_ibfk_2` FOREIGN KEY (`ID_Medico`) REFERENCES `medicos` (`Id_Medico`);

--
-- Filtros para la tabla `historial_tratamientos`
--
ALTER TABLE `historial_tratamientos`
  ADD CONSTRAINT `historial_tratamientos_ibfk_1` FOREIGN KEY (`ID_Historial`) REFERENCES `historial_medico` (`ID_Historial`),
  ADD CONSTRAINT `historial_tratamientos_ibfk_2` FOREIGN KEY (`ID_Tratamiento`) REFERENCES `tratamientos` (`ID_Tratamiento`);

--
-- Filtros para la tabla `medicos_especialidades`
--
ALTER TABLE `medicos_especialidades`
  ADD CONSTRAINT `medicos_especialidades_ibfk_1` FOREIGN KEY (`Id_Medico`) REFERENCES `medicos` (`Id_Medico`),
  ADD CONSTRAINT `medicos_especialidades_ibfk_2` FOREIGN KEY (`Id_Especialidad`) REFERENCES `especialidades` (`Id_Especialidad`);

--
-- Filtros para la tabla `seguros_medicos`
--
ALTER TABLE `seguros_medicos`
  ADD CONSTRAINT `seguros_medicos_ibfk_1` FOREIGN KEY (`ID_Paciente`) REFERENCES `pacientes` (`Id_Paciente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
