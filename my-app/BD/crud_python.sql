-- ============================================================
-- Base de datos: crud_python
-- Convertido de MySQL 8.0 a SQL Server
-- ============================================================

-- Crear base de datos
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'crud_python')
    CREATE DATABASE crud_python;
GO

USE crud_python;
GO

-- ============================================================
-- Tabla: tbl_empleados
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'tbl_empleados')
CREATE TABLE tbl_empleados (
    id_empleado        INT           NOT NULL IDENTITY(1,1),
    nombre_empleado    VARCHAR(50)   DEFAULT NULL,
    apellido_empleado  VARCHAR(50)   DEFAULT NULL,
    sexo_empleado      INT           DEFAULT NULL,
    telefono_empleado  VARCHAR(50)   DEFAULT NULL,
    email_empleado     VARCHAR(50)   DEFAULT NULL,
    profesion_empleado VARCHAR(50)   DEFAULT NULL,
    foto_empleado      NVARCHAR(MAX) DEFAULT NULL,
    salario_empleado   BIGINT        DEFAULT NULL,
    fecha_registro     DATETIME      DEFAULT GETDATE(),
    CONSTRAINT PK_tbl_empleados PRIMARY KEY (id_empleado)
);
GO

SET IDENTITY_INSERT tbl_empleados ON;
INSERT INTO tbl_empleados (id_empleado, nombre_empleado, apellido_empleado, sexo_empleado,
    telefono_empleado, email_empleado, profesion_empleado, foto_empleado,
    salario_empleado, fecha_registro)
VALUES
(4, 'Urian',     'Viera',  1, '54544454',  'programadorphp2017@gmail.com', 'Ingeniero de Sistemas', 'fda30f83ebbc4fb1a2ce2609b2b1e34c6614c1dff6e44460b9ba27ed5bb8e927.png', 3500000, CONVERT(DATETIME, '2023-08-23 17:04:49', 120)),
(5, 'Brenda',    'Viera',  2, '323543543', 'brenda@gmail.com',             'Dev',                   '22c055aeec314572a0046ec50b84f21719270dac6ea34c91b8380ac289fff9e5.png',  1200000, CONVERT(DATETIME, '2023-08-23 17:05:34', 120)),
(6, 'Alejandro', 'Torres', 1, '324242342', 'alejandro@gmail.com',          'Tecnico',               '7b84aceb56534d27aa2e8b727a245dca9f60156a070a47c491ff2d21da1742e5.png',  2100,    CONVERT(DATETIME, '2023-08-23 17:06:13', 120)),
(7, 'Karla',     'Ramos',  2, '345678',    'karla@gmail.com',              'Ingeniera',             '248cc9c38cfb494bb2300d7cbf4a3b317522f295338b4639a8e025e6b203291c.png',  2300,    CONVERT(DATETIME, '2023-08-23 17:07:28', 120));
SET IDENTITY_INSERT tbl_empleados OFF;
GO

-- ============================================================
-- Tabla: users
-- ============================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'users')
CREATE TABLE users (
    id           INT           NOT NULL IDENTITY(1,1),
    name_surname VARCHAR(100)  NOT NULL,
    email_user   VARCHAR(50)   NOT NULL,
    pass_user    NVARCHAR(MAX) NOT NULL,
    created_user DATETIME      NOT NULL DEFAULT GETDATE(),
    CONSTRAINT PK_users PRIMARY KEY (id)
);
GO

SET IDENTITY_INSERT users ON;
INSERT INTO users (id, name_surname, email_user, pass_user, created_user)
VALUES
(1, 'Urian', 'dev@gmail.com',  'scrypt:32768:8:1$ZXqvqovbXYQZdrAB$66758083429739f4f8985992b22cb89fb58c04b99010858e7fb26f73078a23dd3e16019a17bf881108d582a91a635d2c21d26d80da1612c2d9c9bbb9b06452dc', CONVERT(DATETIME, '2023-07-21 20:10:01', 120)),
(2, 'demo',  'demo@gmail.com', 'scrypt:32768:8:1$Yl2tGU1Ru1Q4Jrzq$d88a0ded538dcfc3a01c8ebf4ea77700576203f6a7cc765f04627464c6047bdcf8eaad84ca3cf0bb5ed058d2dff8ee7a0ba690803538764bedc3ba6173ac6a8a',  CONVERT(DATETIME, '2023-07-21 20:29:28', 120));
SET IDENTITY_INSERT users OFF;
GO