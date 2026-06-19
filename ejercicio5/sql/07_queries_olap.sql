-- 07_queries_olap.sql
USE DW_Academico;
GO

PRINT '=== Consulta 1: Promedio de notas por carrera y gestion ===';
SELECT
    c.nombre_carrera,
    f.gestion,
    COUNT(*) AS total_notas,
    ROUND(AVG(f.nota_final), 2) AS promedio_nota_final
FROM dbo.FactNotas f
INNER JOIN dbo.DimCarrera c ON c.SK_Carrera = f.SK_Carrera
GROUP BY c.nombre_carrera, f.gestion
ORDER BY f.gestion, promedio_nota_final DESC;
GO

PRINT '=== Consulta 2: Tasa de aprobacion por materia (mas reprobados) ===';
SELECT TOP 10
    m.nombre_materia,
    COUNT(*) AS total_estudiantes,
    SUM(CASE WHEN f.aprobado = 1 THEN 1 ELSE 0 END) AS aprobados,
    SUM(CASE WHEN f.aprobado = 0 THEN 1 ELSE 0 END) AS reprobados,
    ROUND(SUM(CASE WHEN f.aprobado = 1 THEN 1.0 ELSE 0 END) * 100 / COUNT(*), 2) AS tasa_aprobacion_pct
FROM dbo.FactNotas f
INNER JOIN dbo.DimMateria m ON m.SK_Materia = f.SK_Materia
GROUP BY m.nombre_materia
ORDER BY reprobados DESC, tasa_aprobacion_pct ASC;
GO

PRINT '=== Consulta 3: Asistencia promedio vs nota final por carrera ===';
SELECT
    c.nombre_carrera,
    ROUND(AVG(a.pct_asistencia), 2) AS asistencia_promedio,
    ROUND(AVG(f.nota_final), 2) AS nota_final_promedio
FROM dbo.FactAsistencia a
INNER JOIN dbo.DimEstudiante e ON e.SK_Estudiante = a.SK_Estudiante
INNER JOIN dbo.DimCarrera c ON c.SK_Carrera = e.SK_Carrera
INNER JOIN dbo.FactNotas f ON f.SK_Estudiante = a.SK_Estudiante
    AND f.SK_Materia = a.SK_Materia
    AND f.gestion = a.gestion
GROUP BY c.nombre_carrera
ORDER BY nota_final_promedio DESC;
GO

PRINT '=== Consulta 4: Rendimiento por docente ===';
SELECT
    d.nombre_docente,
    d.departamento,
    COUNT(DISTINCT f.SK_Materia) AS materias_impartidas,
    COUNT(*) AS total_calificaciones,
    ROUND(AVG(f.nota_final), 2) AS promedio_notas
FROM dbo.FactNotas f
INNER JOIN dbo.DimDocente d ON d.SK_Docente = f.SK_Docente
GROUP BY d.nombre_docente, d.departamento
ORDER BY promedio_notas DESC;
GO

PRINT '=== Consulta 5: Evolucion semestral por facultad ===';
SELECT
    c.facultad,
    f.gestion,
    COUNT(DISTINCT f.SK_Estudiante) AS estudiantes_evaluados,
    ROUND(AVG(f.nota_final), 2) AS promedio_facultad
FROM dbo.FactNotas f
INNER JOIN dbo.DimCarrera c ON c.SK_Carrera = f.SK_Carrera
GROUP BY c.facultad, f.gestion
ORDER BY c.facultad, f.gestion;
GO
