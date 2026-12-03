# Base de Datos Universidad - Normalización

## Descripción
Este proyecto presenta la normalización de la tabla original `Universidad`, que contenía en un solo lugar la información de estudiantes, cursos, profesores y departamentos.

El objetivo es organizar los datos para reducir la redundancia, evitar problemas al insertar, actualizar o eliminar información y establecer relaciones mediante claves primarias y foráneas.

## Estructura del repositorio

```text
Universidad_Normalizada/
├── README.md
├── diagrama/
│   └── diagrama_ER.mmd
└── sql/
    ├── 01_crear_base_datos.sql
    └── 02_crear_tablas.sql
```

## Tablas creadas

- **Estudiante:** almacena el identificador y el nombre del estudiante.
- **Departamento:** almacena los departamentos de la universidad.
- **Profesor:** almacena el identificador y nombre del profesor, además del departamento al que pertenece.
- **Curso:** almacena el identificador y nombre del curso y el profesor encargado.
- **Matricula:** relaciona estudiantes con cursos. Su clave primaria está formada por `EstudianteID` y `CursoID`.

## Proceso de normalización

### Primera Forma Normal (1FN)
Se revisó la tabla original para que cada columna almacene un solo dato y no existan listas o grupos de valores dentro de una misma celda. Los campos de la tabla original ya estaban definidos como valores individuales, por lo que esta forma se cumple al mantener los atributos atómicos.

### Segunda Forma Normal (2FN)
La relación entre estudiantes y cursos puede tener una clave compuesta por `EstudianteID` y `CursoID`. Se separaron los datos propios del estudiante en la tabla `Estudiante` y los datos propios del curso en la tabla `Curso`. De esta manera, el nombre del estudiante depende de su identificador y el nombre del curso depende de su identificador, no de una parte de la matrícula.

### Tercera Forma Normal (3FN)
Se separó la información del profesor en la tabla `Profesor` y la información del departamento en la tabla `Departamento`. Así, el nombre del profesor y su departamento no se repiten en cada registro de matrícula o curso. La tabla `Curso` solamente guarda el identificador del profesor encargado, y `Profesor` guarda el identificador del departamento.

### Cuarta Forma Normal (4FN)
Se revisó si existían dependencias multivaluadas independientes dentro de las tablas. Con la información entregada en el ejercicio no se identifican datos independientes de ese tipo. Por eso, no fue necesario realizar otra separación. Las entidades y relaciones quedaron distribuidas en tablas independientes.

## Relaciones del modelo

- Un departamento puede tener varios profesores (1:N).
- Un profesor puede estar encargado de varios cursos (1:N).
- Un estudiante puede matricular varios cursos y un curso puede tener varios estudiantes (N:M), relación que se resuelve con la tabla `Matricula`.

## Supuestos utilizados
El enunciado no especifica si un curso puede tener varios profesores ni si un profesor puede pertenecer a varios departamentos. Para construir el modelo se tomó el siguiente supuesto: cada curso tiene un profesor encargado y cada profesor pertenece a un departamento. Si las reglas reales de la universidad son diferentes, el modelo se debe ajustar.

## Cómo ejecutar los archivos SQL
1. Abrir MySQL Workbench o el gestor de base de datos utilizado en clase.
2. Ejecutar primero `sql/01_crear_base_datos.sql`.
3. Ejecutar después `sql/02_crear_tablas.sql`.
4. Revisar que se hayan creado las cinco tablas y sus relaciones.

## Herramientas
- MySQL
- Diagrama entidad-relación en formato Mermaid (`.mmd`)
