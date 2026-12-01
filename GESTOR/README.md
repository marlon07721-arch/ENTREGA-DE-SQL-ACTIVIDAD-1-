# Base de datos: Gestión de Empleados (3FN)

Diseño e implementación de una base de datos relacional para gestionar la información de los empleados de una organización. El modelo está normalizado hasta la **Tercera Forma Normal (3FN)** para evitar redundancias y anomalías de inserción, actualización y borrado.

---

## 1. Enunciado de la actividad

> **Actividad:** Diseñar una base de datos para gestionar información de empleados. Cada empleado tiene un número de identificación, nombre, cargo, salario y departamento. El objetivo es asegurar que la base de datos esté en Tercera Forma Normal (3FN) para evitar redundancias y mantener una organización eficiente de los datos.
>
> **Paso a paso:**
>
> 1. **Crea la Tabla de Departamentos:** Crea una tabla llamada `Departamentos` que almacenará información sobre los departamentos. Asegúrate de incluir campos como `ID_Departamento` (clave primaria) y `Nombre_Departamento`.
> 2. **Crea la Tabla de Empleados:** Crea una tabla llamada `Empleados` que representará a cada empleado. Asegúrate de incluir campos como `ID_Empleado` (clave primaria), `Nombre_Empleado`, `Cargo`, `Salario`, y `ID_Departamento` (clave foránea).
>
> **Resultado esperado:** Se debe entregar los archivos necesarios para la creación y ejecución de la base de datos, unido de la documentación y diagramas requeridos.

---

## 2. Cumplimiento del enunciado

| # | Requisito del enunciado | Cómo se cumple | Dónde |
|---|---|---|---|
| 1 | Datos del empleado: identificación, nombre, cargo, salario y departamento | Columnas `ID_Empleado`, `Nombre_Empleado`, `Cargo`, `Salario` e `ID_Departamento` | `sentencias_crear_tablas.sql` |
| 2 | Base de datos en **3FN** | El departamento se separa en su propia tabla y se elimina la dependencia transitiva | Sección 5 de este documento |
| 3 | **Paso 1:** tabla `Departamentos` con `ID_Departamento` (PK) y `Nombre_Departamento` | `ID_Departamento INT AUTO_INCREMENT PRIMARY KEY`, `Nombre_Departamento VARCHAR(100) NOT NULL UNIQUE` | `sentencias_crear_tablas.sql` (bloque *PASO 1*) |
| 4 | **Paso 2:** tabla `Empleados` con `ID_Empleado` (PK), `Nombre_Empleado`, `Cargo`, `Salario` e `ID_Departamento` (FK) | Clave primaria `ID_Empleado` y clave foránea `fk_empleado_departamento` → `Departamentos(ID_Departamento)` | `sentencias_crear_tablas.sql` (bloque *PASO 2*) |
| 5 | Evitar redundancias | El nombre de cada departamento se guarda una sola vez; los empleados lo referencian por su ID | Secciones 5 y 8.2 |
| 6 | Archivos para la **creación** de la base de datos | Script DDL que crea la base `gestion_empleados` y sus tablas | `sentencias_crear_tablas.sql` |
| 7 | Archivos para la **ejecución** de la base de datos | Datos de prueba, consultas y pruebas de integridad | `complementos/insertar_datos.sql`, `complementos/consultas.sql` |
| 8 | **Diagramas** requeridos | Diagrama entidad-relación (imagen y modelo de Workbench) y modelo relacional | `diagrama_e-r.png`, `diagrama_e-r.mwb`, `diagrama_e-r1.mwb`, `complementos/modelo_relacional.png` |
| 9 | **Documentación** | Este documento: normalización, diccionario de datos, instrucciones y pruebas | `README.md` |

---

## 3. Contenido de la entrega

```
entrega_gestion_empleados/
├── sentencias_crear_tablas.sql   ← Crea la BD, las tablas, claves y restricciones
├── diagrama_e-r.mwb              ← Modelo de MySQL Workbench (tablas + diagrama EER)
├── diagrama_e-r1.mwb             ← Copia del modelo de MySQL Workbench
├── diagrama_e-r.png              ← Diagrama Entidad-Relación (imagen)
├── README.md                     ← Este documento (documentación técnica)
└── complementos/
    ├── insertar_datos.sql        ← Datos de prueba (5 departamentos, 10 empleados)
    ├── consultas.sql             ← Consultas, actualizaciones y pruebas de integridad
    ├── modelo_relacional.png     ← Modelo relacional (tablas, tipos y claves)
    ├── modelo_er.mmd             ← Fuente editable del diagrama ER (Mermaid)
    └── modelo_relacional.dot     ← Fuente editable del modelo relacional (Graphviz)
```

---

## 4. Requisitos y ejecución

**Motor:** MySQL 8.0 o superior / MariaDB 10.5 o superior (también funciona en XAMPP, WAMP o MySQL Workbench).

> Se requiere MySQL **8.0.16+** para que la restricción `CHECK` se aplique; en versiones anteriores se ignora sin generar error.

### Opción A — Línea de comandos

```bash
mysql -u root -p < sentencias_crear_tablas.sql
mysql -u root -p < complementos/insertar_datos.sql
mysql -u root -p < complementos/consultas.sql
```

### Opción B — Abrir el modelo en MySQL Workbench

Abrir `diagrama_e-r.mwb` con **File → Open Model**. Se ven las tablas en la pestaña *EER Diagram*. Desde ahí también se puede crear la base con **Database → Forward Engineer**.

### Opción C — MySQL Workbench / phpMyAdmin (scripts)

1. Abrir `sentencias_crear_tablas.sql` y ejecutarlo completo (⚡).
2. Abrir y ejecutar `complementos/insertar_datos.sql`.
3. Abrir y ejecutar `complementos/consultas.sql` para ver los resultados.

> ⚠️ El script `sentencias_crear_tablas.sql` inicia con `DROP DATABASE IF EXISTS gestion_empleados`, por lo que borra y recrea la base cada vez que se ejecuta.

---

## 5. Análisis de normalización

### 5.1 Punto de partida: tabla sin normalizar

Si toda la información se guardara en una sola tabla, se vería así:

| ID_Empleado | Nombre_Empleado | Cargo | Salario | Departamento |
|---|---|---|---|---|
| 1003 | Laura Martínez | Desarrolladora Backend | 5.800.000 | Tecnología |
| 1004 | Juan David Rojas | Desarrollador Frontend | 5.200.000 | Tecnología |
| 1005 | Sofía Herrera | Administradora de BD | 6.000.000 | Tecnologia |

**Problemas (anomalías):**

| Anomalía | Ejemplo |
|---|---|
| **Redundancia** | "Tecnología" se repite en cada empleado del departamento. |
| **Inconsistencia** | Se escribió "Tecnologia" (sin tilde) en un registro: ahora parecen dos departamentos distintos. |
| **Actualización** | Renombrar el departamento obliga a modificar *todas* las filas de sus empleados. |
| **Inserción** | No se puede registrar un departamento nuevo hasta que tenga al menos un empleado. |
| **Borrado** | Si se elimina el único empleado de "Logística", se pierde también el departamento. |

### 5.2 Primera Forma Normal (1FN)

> Todos los atributos son atómicos, no hay grupos repetitivos y cada fila se identifica por una clave primaria.

✅ Cada campo guarda un solo valor (un nombre, un cargo, un salario, un departamento) y `ID_Empleado` identifica cada fila de forma única.

### 5.3 Segunda Forma Normal (2FN)

> Cumple 1FN y todo atributo no clave depende de la **clave primaria completa** (sin dependencias parciales).

✅ La clave primaria es simple (`ID_Empleado`), así que no pueden existir dependencias parciales.

### 5.4 Tercera Forma Normal (3FN)

> Cumple 2FN y **ningún atributo no clave depende de otro atributo no clave** (sin dependencias transitivas).

❌ En la tabla original existe la dependencia transitiva:

```
ID_Empleado  →  ID_Departamento  →  Nombre_Departamento
```

El nombre del departamento no describe al empleado, sino al departamento.

✅ **Solución:** se separa en dos tablas.

```
Departamentos ( ID_Departamento PK, Nombre_Departamento )
Empleados     ( ID_Empleado PK, Nombre_Empleado, Cargo, Salario, ID_Departamento FK )
```

**Dependencias funcionales resultantes:**

| Tabla | Dependencia funcional |
|---|---|
| Departamentos | `ID_Departamento → Nombre_Departamento` |
| Empleados | `ID_Empleado → Nombre_Empleado, Cargo, Salario, ID_Departamento` |

En ambas tablas, cada atributo no clave depende **solo de la clave primaria**: el modelo está en 3FN.

> **Nota sobre `Cargo` y `Salario`:** el salario se guarda por empleado porque dos personas con el mismo cargo pueden ganar distinto (antigüedad, negociación). Por eso `Salario` depende del empleado y no del cargo, y no hay dependencia transitiva. Si la organización manejara un **salario fijo por cargo**, habría que crear una tabla `Cargos (ID_Cargo, Nombre_Cargo, Salario_Base)` para mantener la 3FN.

---

## 6. Diagramas

### 6.1 Diagrama Entidad-Relación

![Diagrama ER](diagrama_e-r.png)

**Relación:** `Departamentos (1) ──< (N) Empleados`

- Un departamento **tiene** cero o muchos empleados.
- Un empleado **pertenece** a uno y solo un departamento.

### 6.2 Modelo relacional

![Modelo relacional](complementos/modelo_relacional.png)

---

## 7. Diccionario de datos

### Tabla `Departamentos`

| Campo | Tipo | Nulo | Clave | Restricciones | Descripción |
|---|---|---|---|---|---|
| ID_Departamento | INT | No | PK | AUTO_INCREMENT | Identificador único del departamento |
| Nombre_Departamento | VARCHAR(100) | No | UK | UNIQUE | Nombre del departamento (no se puede repetir) |

### Tabla `Empleados`

| Campo | Tipo | Nulo | Clave | Restricciones | Descripción |
|---|---|---|---|---|---|
| ID_Empleado | INT | No | PK | AUTO_INCREMENT | Número de identificación del empleado |
| Nombre_Empleado | VARCHAR(150) | No | — | — | Nombre completo |
| Cargo | VARCHAR(100) | No | — | — | Puesto que ocupa |
| Salario | DECIMAL(12,2) | No | — | CHECK (Salario > 0) | Salario mensual en pesos |
| ID_Departamento | INT | No | FK | → Departamentos(ID_Departamento) | Departamento al que pertenece |

### Decisiones de diseño

| Decisión | Justificación |
|---|---|
| `DECIMAL(12,2)` para el salario | Evita los errores de redondeo de `FLOAT`/`DOUBLE` en valores monetarios. |
| `UNIQUE` en `Nombre_Departamento` | Impide crear dos veces el mismo departamento. |
| `ON DELETE RESTRICT` | No permite borrar un departamento que todavía tiene empleados. |
| `ON UPDATE CASCADE` | Si cambia el ID de un departamento, se actualiza en sus empleados. |
| Índice `idx_empleados_departamento` | Acelera los `JOIN` y filtros por departamento. |
| Motor `InnoDB` y `utf8mb4` | InnoDB aplica las claves foráneas; utf8mb4 soporta tildes y la ñ. |

---

## 8. Pruebas realizadas

Los scripts se ejecutaron en **MariaDB 10.11** sin errores.

### 8.1 Resultado: nómina por departamento (consulta 2)

| Nombre_Departamento | Total_Empleados | Nomina_Total | Salario_Promedio |
|---|---|---|---|
| Tecnología | 3 | 17.000.000,00 | 5.666.666,67 |
| Ventas | 2 | 10.200.000,00 | 5.100.000,00 |
| Recursos Humanos | 2 | 9.700.000,00 | 4.850.000,00 |
| Finanzas | 2 | 8.000.000,00 | 4.000.000,00 |
| Logística | 1 | 1.800.000,00 | 1.800.000,00 |

### 8.2 Ventaja de la 3FN comprobada (consulta 4)

Al renombrar "Recursos Humanos" a "Gestión Humana" con **un solo `UPDATE`** sobre `Departamentos`, los dos empleados del departamento ven el nombre nuevo de inmediato, sin modificar la tabla `Empleados`.

### 8.3 Pruebas de integridad

| # | Prueba | Resultado esperado | Resultado obtenido |
|---|---|---|---|
| a | Insertar empleado con departamento 99 (inexistente) | Rechazo por FK | ✅ `ERROR 1452` – foreign key constraint fails |
| b | Borrar el departamento 2, que tiene empleados | Rechazo por RESTRICT | ✅ `ERROR 1451` – cannot delete a parent row |
| c | Insertar empleado con salario −100 | Rechazo por CHECK | ✅ `ERROR 4025` – CONSTRAINT `chk_salario_positivo` failed |
| d | Insertar departamento "Tecnología" duplicado | Rechazo por UNIQUE | ✅ `ERROR 1062` – Duplicate entry |

---

## 9. Conclusión

Separar los departamentos en su propia tabla elimina la dependencia transitiva `ID_Empleado → ID_Departamento → Nombre_Departamento` y deja el modelo en **3FN**. Así, cada dato se guarda una sola vez y un cambio se hace en un único lugar. Las claves foráneas y las restricciones `CHECK` y `UNIQUE` garantizan que los datos se mantengan consistentes.
