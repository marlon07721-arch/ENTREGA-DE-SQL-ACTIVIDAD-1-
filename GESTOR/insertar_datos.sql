-- =====================================================================
--  Archivo  : insertar_datos.sql
--  Objetivo : Cargar datos de prueba
--  Requisito: Ejecutar después de sentencias_crear_tablas.sql
-- =====================================================================

USE gestion_empleados;

-- Departamentos (cada nombre se guarda una única vez)
INSERT INTO Departamentos (ID_Departamento, Nombre_Departamento) VALUES
    (1, 'Recursos Humanos'),
    (2, 'Tecnología'),
    (3, 'Finanzas'),
    (4, 'Ventas'),
    (5, 'Logística');

-- Empleados (referencian al departamento por su ID, no por su nombre)
INSERT INTO Empleados (ID_Empleado, Nombre_Empleado, Cargo, Salario, ID_Departamento) VALUES
    (1001, 'Ana María Gómez',     'Jefe de Talento Humano',  6500000.00, 1),
    (1002, 'Carlos Pérez',        'Analista de Nómina',      3200000.00, 1),
    (1003, 'Laura Martínez',      'Desarrolladora Backend',  5800000.00, 2),
    (1004, 'Juan David Rojas',    'Desarrollador Frontend',  5200000.00, 2),
    (1005, 'Sofía Herrera',       'Administradora de BD',    6000000.00, 2),
    (1006, 'Andrés Castillo',     'Contador',                4100000.00, 3),
    (1007, 'Valentina Ríos',      'Analista Financiera',     3900000.00, 3),
    (1008, 'Miguel Ángel Torres', 'Ejecutivo Comercial',     3000000.00, 4),
    (1009, 'Daniela Suárez',      'Gerente de Ventas',       7200000.00, 4),
    (1010, 'Felipe Ramírez',      'Auxiliar de Bodega',      1800000.00, 5);
