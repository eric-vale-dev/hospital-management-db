# 🏥 Hospital Management System Database

Este repositorio contiene el diseño lógico, esquema físico y datos de prueba de una base de datos relacional robusta, creada para gestionar las operaciones integrales de un hospital o clínica médica. Este fue el proyecto integrador de la materia **Bases de Datos para Ingeniería**.

## 📌 Propósito del Proyecto
El objetivo principal es simular la arquitectura de datos de un sistema de salud (HIS - Hospital Information System). El modelo abarca desde la gestión del personal y el registro de pacientes, hasta el control de expedientes clínicos, inventario de farmacia y facturación.

## 🛠️ Tecnologías Utilizadas
* **Gestor de Base de Datos:** MariaDB / MySQL
* **Lenguaje:** SQL (DDL, DML)

## Estructura y Módulos de la Base de Datos
El esquema está dividido en varios módulos funcionales interconectados mediante llaves foráneas para garantizar la integridad referencial:

1. **Módulo de Pacientes y Seguros:** `pacientes`, `direcciones_paciente`, `seguros_medicos`.
2. **Módulo de Personal Médico:** `medicos`, `enfermeros`, `especialidades`, `medicos_especialidades` (Relación N:M), `departamentos`, `turnos`.
3. **Módulo Clínico (Expedientes y Citas):** * `citas` (Agenda que une pacientes y médicos).
   * `historial_medico` (Expediente principal).
   * Relaciones de historiales con `diagnosticos` y `tratamientos`.
4. **Módulo de Farmacia:** `farmacia` (Inventario general), `medicamentos` (Catálogo con precios y stock).
5. **Módulo Administrativo:** `facturas` (Control de pagos asociados a consultas y pacientes).

