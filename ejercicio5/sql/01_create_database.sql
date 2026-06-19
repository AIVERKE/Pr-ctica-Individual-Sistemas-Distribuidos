-- 01_create_database.sql
IF DB_ID('Staging') IS NOT NULL
    DROP DATABASE Staging;
GO

IF DB_ID('DW_Academico') IS NOT NULL
    DROP DATABASE DW_Academico;
GO

CREATE DATABASE Staging;
GO

CREATE DATABASE DW_Academico;
GO

PRINT 'Bases de datos Staging y DW_Academico creadas.';
