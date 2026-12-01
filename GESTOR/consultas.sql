-- =====================================================================
--  Archivo  : consultas.sql
--  Objetivo : Consultas de verificación y operaciones de ejemplo
-- =====================================================================

USE gestion_empleados;

-- 1. Listado completo de empleados con el nombre de su departamento
SELECT  e.ID_Empleado,
        e.Nombre_Empleado,
        e.Cargo,
        e.Salario,
        d.Nombre_Departamento
FROM    Empleados e
JOIN    Departamentos d ON d.ID_Departamento = e.ID_Departamento
ORDER BY d.Nombre_Departamento, e.Nombre_Empleado;

-- 2. Cantidad de empleados y nómina total por departamento
SELECT  d.Nombre_Departamento,
        COUNT(e.ID_Empleado)          AS Total_Empleados,
        COALESCE(SUM(e.Salario), 0)   AS Nomina_Total,
        ROUND(AVG(e.Salario), 2)      AS Salario_Promedio
FROM    Departamentos d
LEFT JOIN Empleados e ON e.ID_Departamento = d.ID_Departamento
GROUP BY d.ID_Departamento, d.Nombre_Departamento
ORDER BY Nomina_Total DESC;

-- 3. Empleados que ganan más que el promedio general
SELECT  Nombre_Empleado, Cargo, Salario
FROM    Empleados
WHERE   Salario > (SELECT AVG(Salario) FROM Empleados)
ORDER BY Salario DESC;

-- 4. Ventaja de la 3FN: renombrar un departamento se hace en UN solo registro
--    y todos los empleados lo ven reflejado automáticamente.
UPDATE Departamentos
SET    Nombre_Departamento = 'Gestión Humana'
WHERE  ID_Departamento = 1;

SELECT e.Nombre_Empleado, d.Nombre_Departamento
FROM   Empleados e
JOIN   Departamentos d ON d.ID_Departamento = e.ID_Departamento
WHERE  d.ID_Departamento = 1;

-- 5. Aumento salarial del 5 % a un departamento
UPDATE Empleados
SET    Salario = ROUND(Salario * 1.05, 2)
WHERE  ID_Departamento = 2;

-- 6. Cambio de departamento de un empleado
UPDATE Empleados
SET    ID_Departamento = 3
WHERE  ID_Empleado = 1010;

-- ---------------------------------------------------------------------
-- PRUEBAS DE INTEGRIDAD (cada sentencia debe FALLAR; están comentadas
-- para que el script se ejecute completo. Descoméntelas una a una).
-- ---------------------------------------------------------------------

-- a) Departamento inexistente -> viola la clave foránea
-- INSERT INTO Empleados (Nombre_Empleado, Cargo, Salario, ID_Departamento)
-- VALUES ('Prueba FK', 'Pasante', 1500000, 99);

-- b) Borrar un departamento que tiene empleados -> ON DELETE RESTRICT
-- DELETE FROM Departamentos WHERE ID_Departamento = 2;

-- c) Salario negativo -> viola CHECK (Salario > 0)
-- INSERT INTO Empleados (Nombre_Empleado, Cargo, Salario, ID_Departamento)
-- VALUES ('Prueba CHECK', 'Pasante', -100, 1);

-- d) Nombre de departamento duplicado -> viola UNIQUE
-- INSERT INTO Departamentos (Nombre_Departamento) VALUES ('Tecnología');
