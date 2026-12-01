-- =====================================================================
--  Proyecto : Base de datos de Gestión de Empleados
--  Archivo  : sentencias_crear_tablas.sql
--  Motor    : MySQL 8.0+ / MariaDB 10.5+
--  Objetivo : Crear la base de datos y las tablas normalizadas en 3FN
--
--  Actividad: Diseñar una base de datos para gestionar información de
--             empleados (identificación, nombre, cargo, salario y
--             departamento) en Tercera Forma Normal (3FN) para evitar
--             redundancias y mantener una organización eficiente.
--
--  Paso 1   : Crear la tabla Departamentos
--             (ID_Departamento PK, Nombre_Departamento)
--  Paso 2   : Crear la tabla Empleados
--             (ID_Empleado PK, Nombre_Empleado, Cargo, Salario,
--              ID_Departamento FK)
-- =====================================================================

DROP DATABASE IF EXISTS gestion_empleados;

CREATE DATABASE gestion_empleados
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE gestion_empleados;

-- ---------------------------------------------------------------------
-- PASO 1. Tabla Departamentos
-- Almacena cada departamento UNA sola vez. El nombre del departamento
-- depende únicamente de su clave primaria (ID_Departamento).
-- ---------------------------------------------------------------------
CREATE TABLE Departamentos (
    ID_Departamento     INT           NOT NULL AUTO_INCREMENT,
    Nombre_Departamento VARCHAR(100)  NOT NULL,

    CONSTRAINT pk_departamentos        PRIMARY KEY (ID_Departamento),
    CONSTRAINT uq_nombre_departamento  UNIQUE (Nombre_Departamento)
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- PASO 2. Tabla Empleados
-- Cada empleado referencia a su departamento mediante una clave foránea,
-- en lugar de repetir el nombre del departamento (evita la dependencia
-- transitiva ID_Empleado -> ID_Departamento -> Nombre_Departamento).
-- ---------------------------------------------------------------------
CREATE TABLE Empleados (
    ID_Empleado      INT            NOT NULL AUTO_INCREMENT,
    Nombre_Empleado  VARCHAR(150)   NOT NULL,
    Cargo            VARCHAR(100)   NOT NULL,
    Salario          DECIMAL(12,2)  NOT NULL,
    ID_Departamento  INT            NOT NULL,

    CONSTRAINT pk_empleados          PRIMARY KEY (ID_Empleado),
    CONSTRAINT chk_salario_positivo  CHECK (Salario > 0),
    CONSTRAINT fk_empleado_departamento
        FOREIGN KEY (ID_Departamento)
        REFERENCES Departamentos (ID_Departamento)
        ON UPDATE CASCADE
        ON DELETE RESTRICT          -- No se puede borrar un departamento con empleados
) ENGINE = InnoDB;

-- Índice para acelerar las consultas y JOIN por departamento
CREATE INDEX idx_empleados_departamento ON Empleados (ID_Departamento);
