-- 06_etl_load.sql
USE DW_Academico;
GO

PRINT '=== Inicio ETL: Staging -> DW_Academico ===';

-- DimCarrera
MERGE dbo.DimCarrera AS dest
USING Staging.dbo.Carreras AS src
ON dest.codigo_carrera = src.codigo_carrera
WHEN MATCHED THEN
    UPDATE SET nombre_carrera = src.nombre_carrera,
               facultad = src.facultad,
               duracion_anios = src.duracion_anios,
               fecha_carga = SYSUTCDATETIME()
WHEN NOT MATCHED THEN
    INSERT (codigo_carrera, nombre_carrera, facultad, duracion_anios)
    VALUES (src.codigo_carrera, src.nombre_carrera, src.facultad, src.duracion_anios);
PRINT 'DimCarrera: ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' filas procesadas.';

-- DimDocente
MERGE dbo.DimDocente AS dest
USING Staging.dbo.Docentes AS src
ON dest.codigo_docente = src.codigo_docente
WHEN MATCHED THEN
    UPDATE SET nombre_docente = src.nombre_docente,
               especialidad = src.especialidad,
               departamento = src.departamento,
               fecha_carga = SYSUTCDATETIME()
WHEN NOT MATCHED THEN
    INSERT (codigo_docente, nombre_docente, especialidad, departamento)
    VALUES (src.codigo_docente, src.nombre_docente, src.especialidad, src.departamento);
PRINT 'DimDocente: ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' filas procesadas.';

-- DimMateria
MERGE dbo.DimMateria AS dest
USING (
    SELECT m.codigo_materia, m.nombre_materia, m.creditos, m.nivel, d.SK_Docente
    FROM Staging.dbo.Materias m
    INNER JOIN dbo.DimDocente d ON d.codigo_docente = m.codigo_docente
) AS src
ON dest.codigo_materia = src.codigo_materia
WHEN MATCHED THEN
    UPDATE SET nombre_materia = src.nombre_materia,
               creditos = src.creditos,
               nivel = src.nivel,
               SK_Docente = src.SK_Docente,
               fecha_carga = SYSUTCDATETIME()
WHEN NOT MATCHED THEN
    INSERT (codigo_materia, nombre_materia, creditos, nivel, SK_Docente)
    VALUES (src.codigo_materia, src.nombre_materia, src.creditos, src.nivel, src.SK_Docente);
PRINT 'DimMateria: ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' filas procesadas.';

-- DimEstudiante
MERGE dbo.DimEstudiante AS dest
USING (
    SELECT e.codigo_estudiante, e.nombre_estudiante, e.edad, e.genero, c.SK_Carrera
    FROM Staging.dbo.Estudiantes e
    INNER JOIN dbo.DimCarrera c ON c.codigo_carrera = e.codigo_carrera
) AS src
ON dest.codigo_estudiante = src.codigo_estudiante
WHEN MATCHED THEN
    UPDATE SET nombre_estudiante = src.nombre_estudiante,
               edad = src.edad,
               genero = src.genero,
               SK_Carrera = src.SK_Carrera,
               fecha_carga = SYSUTCDATETIME()
WHEN NOT MATCHED THEN
    INSERT (codigo_estudiante, nombre_estudiante, edad, genero, SK_Carrera)
    VALUES (src.codigo_estudiante, src.nombre_estudiante, src.edad, src.genero, src.SK_Carrera);
PRINT 'DimEstudiante: ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' filas procesadas.';

-- FactNotas
INSERT INTO dbo.FactNotas (
    SK_Estudiante, SK_Materia, SK_Docente, SK_Carrera, SK_Tiempo,
    nota_parcial, nota_final, aprobado, gestion
)
SELECT
    est.SK_Estudiante,
    mat.SK_Materia,
    doc.SK_Docente,
    car.SK_Carrera,
    t.SK_Tiempo,
    n.nota_parcial,
    n.nota_final,
    CASE WHEN n.nota_final >= 51 THEN 1 ELSE 0 END,
    n.gestion
FROM Staging.dbo.Notas n
INNER JOIN dbo.DimEstudiante est ON est.codigo_estudiante = n.codigo_estudiante
INNER JOIN dbo.DimMateria mat ON mat.codigo_materia = n.codigo_materia
INNER JOIN dbo.DimDocente doc ON doc.SK_Docente = mat.SK_Docente
INNER JOIN dbo.DimCarrera car ON car.SK_Carrera = est.SK_Carrera
INNER JOIN dbo.DimTiempo t ON t.fecha = n.fecha_registro
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.FactNotas f
    WHERE f.SK_Estudiante = est.SK_Estudiante
      AND f.SK_Materia = mat.SK_Materia
      AND f.gestion = n.gestion
);
PRINT 'FactNotas: ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' filas insertadas.';

-- FactAsistencia
INSERT INTO dbo.FactAsistencia (
    SK_Estudiante, SK_Materia, SK_Tiempo,
    clases_dictadas, clases_asistidas, pct_asistencia, gestion
)
SELECT
    est.SK_Estudiante,
    mat.SK_Materia,
    t.SK_Tiempo,
    a.clases_dictadas,
    a.clases_asistidas,
    CAST(a.clases_asistidas * 100.0 / NULLIF(a.clases_dictadas, 0) AS DECIMAL(5,2)),
    a.gestion
FROM Staging.dbo.Asistencias a
INNER JOIN dbo.DimEstudiante est ON est.codigo_estudiante = a.codigo_estudiante
INNER JOIN dbo.DimMateria mat ON mat.codigo_materia = a.codigo_materia
INNER JOIN dbo.DimTiempo t ON t.fecha = DATEFROMPARTS(
    CAST(SUBSTRING(a.gestion, 1, 4) AS INT),
    a.mes,
    1
)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.FactAsistencia f
    WHERE f.SK_Estudiante = est.SK_Estudiante
      AND f.SK_Materia = mat.SK_Materia
      AND f.SK_Tiempo = t.SK_Tiempo
      AND f.gestion = a.gestion
);
PRINT 'FactAsistencia: ' + CAST(@@ROWCOUNT AS VARCHAR(10)) + ' filas insertadas.';

-- Resumen de conteos
SELECT 'DimCarrera' AS tabla, COUNT(*) AS filas FROM dbo.DimCarrera
UNION ALL SELECT 'DimDocente', COUNT(*) FROM dbo.DimDocente
UNION ALL SELECT 'DimMateria', COUNT(*) FROM dbo.DimMateria
UNION ALL SELECT 'DimEstudiante', COUNT(*) FROM dbo.DimEstudiante
UNION ALL SELECT 'DimTiempo', COUNT(*) FROM dbo.DimTiempo
UNION ALL SELECT 'FactNotas', COUNT(*) FROM dbo.FactNotas
UNION ALL SELECT 'FactAsistencia', COUNT(*) FROM dbo.FactAsistencia;

PRINT '=== ETL completado ===';
GO
