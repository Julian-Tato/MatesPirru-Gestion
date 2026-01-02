-- 1. Creamos la base de datos
CREATE DATABASE GestionMatesDB;
GO

-- 2. Usamos la base de datos recién creada
USE GestionMatesDB;
GO

-- 3. Creamos la tabla de Mates (Inventario)
CREATE TABLE Mates (
    Id INT IDENTITY(1,1) PRIMARY KEY, -- El ID se autogenera (1, 2, 3...)
    Nombre VARCHAR(100) NOT NULL,     -- Ej: "Imperial Deluxe"
    Material VARCHAR(50) NULL,        -- Ej: "Calabaza"
    Stock INT NOT NULL DEFAULT 0,     -- Cantidad disponible
    Precio DECIMAL(18, 2) NOT NULL    -- Precio con 2 decimales
);
GO