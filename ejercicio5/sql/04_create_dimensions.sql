-- 04_create_dimensions.sql
USE DW_Academico;
GO

CREATE TABLE dbo.DimTiempo (
    SK_Tiempo    INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    fecha        DATE         NOT NULL UNIQUE,
    anio         SMALLINT     NOT NULL,
    semestre     VARCHAR(10)  NOT NULL,
    mes          TINYINT      NOT NULL,
    nombre_mes   VARCHAR(20)  NOT NULL,
    gestion      VARCHAR(10)  NOT NULL,
    fecha_carga  DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.DimCarrera (
    SK_Carrera       INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    codigo_carrera   VARCHAR(10)  NOT NULL UNIQUE,
    nombre_carrera   VARCHAR(100) NOT NULL,
    facultad         VARCHAR(100) NOT NULL,
    duracion_anios   TINYINT      NOT NULL,
    fecha_carga      DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.DimDocente (
    SK_Docente       INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    codigo_docente   VARCHAR(10)  NOT NULL UNIQUE,
    nombre_docente   VARCHAR(100) NOT NULL,
    especialidad     VARCHAR(100) NOT NULL,
    departamento     VARCHAR(100) NOT NULL,
    fecha_carga      DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.DimMateria (
    SK_Materia       INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    codigo_materia   VARCHAR(10)  NOT NULL UNIQUE,
    nombre_materia   VARCHAR(100) NOT NULL,
    creditos         TINYINT      NOT NULL,
    nivel            TINYINT      NOT NULL,
    SK_Docente       INT          NOT NULL REFERENCES dbo.DimDocente(SK_Docente),
    fecha_carga      DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME()
);

CREATE TABLE dbo.DimEstudiante (
    SK_Estudiante     INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    codigo_estudiante VARCHAR(10)  NOT NULL UNIQUE,
    nombre_estudiante VARCHAR(100) NOT NULL,
    edad              TINYINT      NOT NULL,
    genero            CHAR(1)      NOT NULL,
    SK_Carrera        INT          NOT NULL REFERENCES dbo.DimCarrera(SK_Carrera),
    fecha_carga       DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

-- Poblar DimTiempo: fechas clave 2024-2026
DECLARE @fecha DATE = '2024-01-01';
WHILE @fecha <= '2026-12-31'
BEGIN
    INSERT INTO dbo.DimTiempo (fecha, anio, semestre, mes, nombre_mes, gestion)
    VALUES (
        @fecha,
        YEAR(@fecha),
        CASE WHEN MONTH(@fecha) <= 6 THEN 'I' ELSE 'II' END,
        MONTH(@fecha),
        DATENAME(MONTH, @fecha),
        CAST(YEAR(@fecha) AS VARCHAR(4)) + '-' +
            CASE WHEN MONTH(@fecha) <= 6 THEN 'I' ELSE 'II' END
    );
    SET @fecha = DATEADD(DAY, 1, @fecha);
END;
GO

PRINT 'Dimensiones creadas. DimTiempo poblada.';
