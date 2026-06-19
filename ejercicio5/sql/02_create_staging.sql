-- 02_create_staging.sql
USE Staging;
GO

CREATE TABLE dbo.Carreras (
    codigo_carrera   VARCHAR(10)  NOT NULL PRIMARY KEY,
    nombre_carrera   VARCHAR(100) NOT NULL,
    facultad         VARCHAR(100) NOT NULL,
    duracion_anios   TINYINT      NOT NULL
);

CREATE TABLE dbo.Docentes (
    codigo_docente   VARCHAR(10)  NOT NULL PRIMARY KEY,
    nombre_docente   VARCHAR(100) NOT NULL,
    especialidad     VARCHAR(100) NOT NULL,
    departamento     VARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Materias (
    codigo_materia   VARCHAR(10)  NOT NULL PRIMARY KEY,
    nombre_materia   VARCHAR(100) NOT NULL,
    creditos         TINYINT      NOT NULL,
    nivel            TINYINT      NOT NULL,
    codigo_docente   VARCHAR(10)  NOT NULL REFERENCES dbo.Docentes(codigo_docente)
);

CREATE TABLE dbo.Estudiantes (
    codigo_estudiante VARCHAR(10)  NOT NULL PRIMARY KEY,
    nombre_estudiante VARCHAR(100) NOT NULL,
    edad              TINYINT      NOT NULL,
    genero            CHAR(1)      NOT NULL CHECK (genero IN ('M', 'F')),
    codigo_carrera    VARCHAR(10)  NOT NULL REFERENCES dbo.Carreras(codigo_carrera)
);

CREATE TABLE dbo.Notas (
    codigo_estudiante VARCHAR(10) NOT NULL REFERENCES dbo.Estudiantes(codigo_estudiante),
    codigo_materia    VARCHAR(10) NOT NULL REFERENCES dbo.Materias(codigo_materia),
    gestion           VARCHAR(10) NOT NULL,
    nota_parcial      DECIMAL(5,2) NOT NULL,
    nota_final        DECIMAL(5,2) NOT NULL,
    fecha_registro    DATE         NOT NULL,
    PRIMARY KEY (codigo_estudiante, codigo_materia, gestion)
);

CREATE TABLE dbo.Asistencias (
    codigo_estudiante VARCHAR(10) NOT NULL REFERENCES dbo.Estudiantes(codigo_estudiante),
    codigo_materia    VARCHAR(10) NOT NULL REFERENCES dbo.Materias(codigo_materia),
    gestion           VARCHAR(10) NOT NULL,
    mes               TINYINT     NOT NULL CHECK (mes BETWEEN 1 AND 12),
    clases_dictadas   TINYINT     NOT NULL,
    clases_asistidas  TINYINT     NOT NULL,
    PRIMARY KEY (codigo_estudiante, codigo_materia, gestion, mes)
);
GO

PRINT 'Tablas staging creadas.';
