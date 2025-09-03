
IF DB_ID('examenfinal') IS NULL
BEGIN
  CREATE DATABASE examenfinal;
END
GO
USE examenfinal;
GO

IF OBJECT_ID('dbo.GestionarAgentes','P') IS NOT NULL DROP PROC dbo.GestionarAgentes;
IF OBJECT_ID('dbo.Ventas','U') IS NOT NULL DROP TABLE dbo.Ventas;
IF OBJECT_ID('dbo.Casas','U')  IS NOT NULL DROP TABLE dbo.Casas;
IF OBJECT_ID('dbo.Clientes','U') IS NOT NULL DROP TABLE dbo.Clientes;
IF OBJECT_ID('dbo.Agentes','U') IS NOT NULL DROP TABLE dbo.Agentes;
GO

CREATE TABLE dbo.Agentes (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre   VARCHAR(50)  NOT NULL,
    Email    VARCHAR(100) NULL,
    Telefono VARCHAR(20)  NULL
);
GO

CREATE TABLE dbo.Clientes (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre   VARCHAR(50)  NOT NULL,
    Email    VARCHAR(100) NULL,
    Telefono VARCHAR(20)  NULL
);
GO

CREATE TABLE dbo.Casas (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Direccion VARCHAR(100) NOT NULL,
    Ciudad    VARCHAR(50)  NOT NULL,
    Precio    DECIMAL(10, 2) NOT NULL
);
GO

CREATE TABLE dbo.Ventas (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    ID_Agente  INT NOT NULL,
    ID_Cliente INT NOT NULL,
    ID_Casa    INT NOT NULL,
    Fecha DATE NOT NULL,
    CONSTRAINT FK_Ventas_Agente  FOREIGN KEY (ID_Agente)  REFERENCES dbo.Agentes(ID),
    CONSTRAINT FK_Ventas_Cliente FOREIGN KEY (ID_Cliente) REFERENCES dbo.Clientes(ID),
    CONSTRAINT FK_Ventas_Casa    FOREIGN KEY (ID_Casa)    REFERENCES dbo.Casas(ID)
);
GO

INSERT INTO dbo.Agentes (Nombre, Email, Telefono) VALUES
('Juan Pérez',  'juan@example.com',  '123-456-7890'),
('María López', 'maria@example.com', '987-654-3210'),
('Carlos González','carlos@example.com','456-789-0123');

INSERT INTO dbo.Clientes (Nombre, Email, Telefono) VALUES
('Laura Martínez', 'laura@example.com', '111-222-3333'),
('Pedro Rodríguez','pedro@example.com', '444-555-6666'),
('Ana García',     'ana@example.com',   '777-888-9999');

INSERT INTO dbo.Casas (Direccion, Ciudad, Precio) VALUES
('Calle 123',   'Madrid',    250000.00),
('Avenida 456', 'Barcelona', 300000.00),
('Calle 789',   'Valencia',  200000.00);

INSERT INTO dbo.Ventas (ID_Agente, ID_Cliente, ID_Casa, Fecha) VALUES
(1, 2, 1, '2024-04-01'),
(2, 3, 2, '2024-04-03'),
(3, 1, 3, '2024-04-05');
GO

CREATE OR ALTER PROCEDURE dbo.GestionarAgentes
    @accion NVARCHAR(10),
    @agente_id INT = NULL,
    @agente_nombre NVARCHAR(50) = NULL,
    @agente_email NVARCHAR(100) = NULL,
    @agente_telefono NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @accion = 'agregar'
    BEGIN
        INSERT INTO dbo.Agentes (Nombre, Email, Telefono)
        VALUES (@agente_nombre, @agente_email, @agente_telefono);
        SELECT SCOPE_IDENTITY() AS NuevoId;
        RETURN;
    END

    IF @accion = 'borrar'
    BEGIN
        DELETE FROM dbo.Agentes WHERE ID = @agente_id;
        RETURN;
    END

    IF @accion = 'modificar'
    BEGIN
        UPDATE dbo.Agentes
        SET Nombre = @agente_nombre,
            Email = @agente_email,
            Telefono = @agente_telefono
        WHERE ID = @agente_id;
        RETURN;
    END

    IF @accion = 'consultar'
    BEGIN
        SELECT ID, Nombre, Email, Telefono
        FROM dbo.Agentes
        ORDER BY ID;
        RETURN;
    END

    SELECT 'Acción no válida' AS Mensaje;
END
GO

EXEC dbo.GestionarAgentes 'agregar', NULL, 'Nuevo Agente', 'nuevo@example.com', '123-456-7890';
EXEC dbo.GestionarAgentes 'borrar', 4;
EXEC dbo.GestionarAgentes 'modificar', 1, 'Juan Pérez Modificado', 'juan@example.com','123-456-7890';
EXEC dbo.GestionarAgentes 'consultar';
GO

SELECT * FROM dbo.Agentes;
SELECT * FROM dbo.Clientes;
SELECT * FROM dbo.Casas;
SELECT * FROM dbo.Ventas;