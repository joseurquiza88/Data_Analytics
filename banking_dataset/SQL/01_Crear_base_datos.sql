
-- 1. Crear la base de datos del proyecto

-- Usamos la base de datos master para crear la base de datos del proyecto. No se requiere ejecutar este script si ya se creó la base de datos con el script01_crear_base_datos.sql.

USE [master];
GO

IF DB_ID(N'banking_database') IS NULL
BEGIN
	CREATE DATABASE [banking_database];
	END;
	GO