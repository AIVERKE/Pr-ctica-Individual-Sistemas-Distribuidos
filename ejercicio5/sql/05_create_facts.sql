-- 05_create_facts.sql
USE DW_Academico;
GO

CREATE TABLE dbo.FactNotas (
    SK_FactNotas    INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    SK_Estudiante   INT          NOT NULL REFERENCES dbo.DimEstudiante(SK_Estudiante),
    SK_Materia      INT          NOT NULL REFERENCES dbo.DimMateria(SK_Materia),
    SK_Docente      INT          NOT NULL REFERENCES dbo.DimDocente(SK_Docente),
    SK_Carrera      INT          NOT NULL REFERENCES dbo.DimCarrera(SK_Carrera),
    SK_Tiempo       INT          NOT NULL REFERENCES dbo.DimTiempo(SK_Tiempo),
    nota_parcial    DECIMAL(5,2) NOT NULL,
    nota_final      DECIMAL(5,2) NOT NULL,
    aprobado        BIT          NOT NULL,
    gestion         VARCHAR(10)  NOT NULL,
    fecha_carga     DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT UQ_FactNotas UNIQUE (SK_Estudiante, SK_Materia, gestion)
);

CREATE TABLE dbo.FactAsistencia (
    SK_FactAsistencia INT          NOT NULL PRIMARY KEY IDENTITY(1,1),
    SK_Estudiante     INT          NOT NULL REFERENCES dbo.DimEstudiante(SK_Estudiante),
    SK_Materia        INT          NOT NULL REFERENCES dbo.DimMateria(SK_Materia),
    SK_Tiempo         INT          NOT NULL REFERENCES dbo.DimTiempo(SK_Tiempo),
    clases_dictadas   TINYINT      NOT NULL,
    clases_asistidas  TINYINT      NOT NULL,
    pct_asistencia    DECIMAL(5,2) NOT NULL,
    gestion           VARCHAR(10)  NOT NULL,
    fecha_carga       DATETIME2    NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT UQ_FactAsistencia UNIQUE (SK_Estudiante, SK_Materia, SK_Tiempo, gestion)
);

CREATE INDEX IX_FactNotas_Carrera ON dbo.FactNotas(SK_Carrera);
CREATE INDEX IX_FactNotas_Materia ON dbo.FactNotas(SK_Materia);
CREATE INDEX IX_FactNotas_Tiempo  ON dbo.FactNotas(SK_Tiempo);
CREATE INDEX IX_FactAsistencia_Estudiante ON dbo.FactAsistencia(SK_Estudiante);
GO

PRINT 'Tablas de hechos creadas.';
