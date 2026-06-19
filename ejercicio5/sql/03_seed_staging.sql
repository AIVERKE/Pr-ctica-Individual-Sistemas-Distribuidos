-- 03_seed_staging.sql
USE Staging;
GO

INSERT INTO dbo.Carreras (codigo_carrera, nombre_carrera, facultad, duracion_anios) VALUES
('SIS', 'Ingenieria de Sistemas', 'Ciencia y Tecnologia', 5),
('INF', 'Informatica', 'Ciencia y Tecnologia', 4),
('ADM', 'Administracion de Empresas', 'Ciencias Economicas', 4),
('CON', 'Contaduria Publica', 'Ciencias Economicas', 4);

INSERT INTO dbo.Docentes (codigo_docente, nombre_docente, especialidad, departamento) VALUES
('D001', 'Dr. Carlos Mendoza', 'Sistemas Distribuidos', 'Ingenieria de Sistemas'),
('D002', 'Mg. Ana Torres', 'Bases de Datos', 'Ingenieria de Sistemas'),
('D003', 'Dr. Luis Rios', 'Redes de Computadoras', 'Ingenieria de Sistemas'),
('D004', 'Lic. Maria Vega', 'Administracion', 'Ciencias Economicas');

INSERT INTO dbo.Materias (codigo_materia, nombre_materia, creditos, nivel, codigo_docente) VALUES
('SIS371', 'Sistemas Distribuidos', 4, 5, 'D001'),
('SIS301', 'Bases de Datos II', 4, 4, 'D002'),
('SIS201', 'Redes I', 3, 3, 'D003'),
('ADM101', 'Introduccion a la Administracion', 3, 1, 'D004'),
('SIS101', 'Programacion I', 4, 1, 'D001');

INSERT INTO dbo.Estudiantes (codigo_estudiante, nombre_estudiante, edad, genero, codigo_carrera) VALUES
('E001', 'Diego Gutierrez', 22, 'M', 'SIS'),
('E002', 'Laura Fernandez', 21, 'F', 'SIS'),
('E003', 'Pedro Salazar', 23, 'M', 'SIS'),
('E004', 'Carmen Lopez', 20, 'F', 'INF'),
('E005', 'Jorge Mamani', 24, 'M', 'INF'),
('E006', 'Sofia Quispe', 22, 'F', 'ADM'),
('E007', 'Ricardo Paco', 21, 'M', 'ADM'),
('E008', 'Valeria Cruz', 23, 'F', 'CON'),
('E009', 'Marcos Rojas', 22, 'M', 'SIS'),
('E010', 'Elena Vargas', 20, 'F', 'INF');

INSERT INTO dbo.Notas (codigo_estudiante, codigo_materia, gestion, nota_parcial, nota_final, fecha_registro) VALUES
('E001', 'SIS371', '2025-I', 65.00, 72.00, '2025-06-15'),
('E002', 'SIS371', '2025-I', 58.00, 68.00, '2025-06-15'),
('E003', 'SIS371', '2025-I', 45.00, 48.00, '2025-06-15'),
('E001', 'SIS301', '2025-I', 70.00, 75.00, '2025-06-20'),
('E002', 'SIS301', '2025-I', 62.00, 66.00, '2025-06-20'),
('E004', 'SIS201', '2025-I', 55.00, 60.00, '2025-06-18'),
('E005', 'SIS201', '2025-I', 40.00, 42.00, '2025-06-18'),
('E006', 'ADM101', '2025-I', 75.00, 80.00, '2025-06-10'),
('E007', 'ADM101', '2025-I', 68.00, 71.00, '2025-06-10'),
('E008', 'ADM101', '2025-I', 50.00, 52.00, '2025-06-10'),
('E009', 'SIS371', '2025-I', 80.00, 85.00, '2025-06-15'),
('E010', 'SIS101', '2025-I', 72.00, 78.00, '2025-06-12'),
('E001', 'SIS371', '2024-II', 60.00, 65.00, '2024-12-10'),
('E003', 'SIS301', '2024-II', 55.00, 58.00, '2024-12-15'),
('E005', 'SIS101', '2024-II', 48.00, 50.00, '2024-12-08');

INSERT INTO dbo.Asistencias (codigo_estudiante, codigo_materia, gestion, mes, clases_dictadas, clases_asistidas) VALUES
('E001', 'SIS371', '2025-I', 3, 8, 8),
('E001', 'SIS371', '2025-I', 4, 8, 7),
('E002', 'SIS371', '2025-I', 3, 8, 7),
('E002', 'SIS371', '2025-I', 4, 8, 6),
('E003', 'SIS371', '2025-I', 3, 8, 4),
('E003', 'SIS371', '2025-I', 4, 8, 3),
('E001', 'SIS301', '2025-I', 3, 8, 8),
('E004', 'SIS201', '2025-I', 3, 8, 6),
('E005', 'SIS201', '2025-I', 3, 8, 3),
('E006', 'ADM101', '2025-I', 2, 8, 8),
('E009', 'SIS371', '2025-I', 3, 8, 8),
('E009', 'SIS371', '2025-I', 4, 8, 8),
('E010', 'SIS101', '2025-I', 2, 8, 7);
GO

PRINT 'Datos de staging cargados.';
