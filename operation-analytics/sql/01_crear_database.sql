/*
    Paso 1: crear la base de datos del proyecto.
*/

-- Usamos la base de datos master para crear la base de datos del proyecto. 


USE [master];
GO

IF DB_ID(N'EcommerceOperations') IS NULL
BEGIN
    CREATE DATABASE [EcommerceOperations];
END;
GO

--  Comprobar que esta creado
SELECT name
FROM sys.databases
WHERE name = 'EcommerceOperations';